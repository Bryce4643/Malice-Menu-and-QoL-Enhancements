// The exact code of modhost/vehicles.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Tells whether an object has the component looked up by a stored hash.
.ifndef FROM_C_is_entity_vehicle_component
	.section .text.is_entity_vehicle_component,"ax",@progbits
	.globl is_entity_vehicle_component
	.type is_entity_vehicle_component,@function
is_entity_vehicle_component:
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L17351
	push rbp
	mov rbp, rsp
	mov esi, dword ptr [rip + int_21d208]
	call resolve_object_of_type
	test rax, rax
	setne al
	pop rbp
	ret
.L17351:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_entity_vehicle_component, . - is_entity_vehicle_component
.endif

// Returns a value of the component found on an object, or 0.
.ifndef FROM_C_get_vehicle_component_value
	.section .text.get_vehicle_component_value,"ax",@progbits
	.globl get_vehicle_component_value
	.type get_vehicle_component_value,@function
get_vehicle_component_value:
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L1739d
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov esi, dword ptr [rip + int_21d208]
	call resolve_object_of_type
	test rax, rax
	je .L173a0
	add rax, 32
	lea rdi, [rbp - 8]
	mov edx, 8
	mov rsi, rax
	call memcpy_import
	mov rax, qword ptr [rbp - 8]
	jmp .L173a2
.L1739d:
	xor eax, eax
	ret
.L173a0:
	xor eax, eax
.L173a2:
	add rsp, 16
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_vehicle_component_value, . - get_vehicle_component_value
.endif

// Unsure: searches a list for a key and returns it with its index.
.ifndef FROM_C_find_vehicle_model_entry
	.section .text.find_vehicle_model_entry,"ax",@progbits
	.globl find_vehicle_model_entry
	.type find_vehicle_model_entry,@function
find_vehicle_model_entry:
	mov rax, rsi
	mov rsi, qword ptr [rip + vehicles_long_21d210]
	test rsi, rsi
	je .L17423
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov rbx, rdi
	mov qword ptr [rbp - 64], rax
	add rsi, 4
	lea rdi, [rbp - 152]
	mov edx, 4
	call memcpy_import
	xor eax, eax
	test rbx, rbx
	je .L175c7
	mov ecx, dword ptr [rbp - 152]
	test ecx, ecx
	je .L175c7
	mov rsi, qword ptr [rip + vehicles_long_21d210]
	add rsi, 8
	mov rax, rbx
	shr rax, 32
	je .L17426
	mov rax, rbx
	xor edx, edx
	div rcx
	jmp .L1742c
.L17423:
	xor eax, eax
	ret
.L17426:
	mov eax, ebx
	xor edx, edx
	div ecx
.L1742c:
	imul rax, rdx, 88
	add rsi, rax
	lea rdi, [rbp - 152]
	mov edx, 88
	call memcpy_import
	cmp dword ptr [rbp - 148], 0
	je .L175c5
	xor r13d, r13d
	lea r14, [rbp - 48]
	xor r12d, r12d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L17460:
	mov rsi, qword ptr [rbp - 144]
	add rsi, r13
	mov edx, 8
	mov rdi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 148]
	cmp qword ptr [rbp - 48], rbx
	je .L1748f
	inc r12
	add r13, 8
	cmp r12, rax
	jb .L17460
.L1748f:
	cmp eax, r12d
	jbe .L175c5
	mov esi, r12d
	shl rsi, 2
	add rsi, qword ptr [rbp - 128]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r14d, dword ptr [rbp - 48]
	mov qword ptr [rbp - 56], r14
	and r14d, 4194303
	cmp dword ptr [rbp - 116], 0
	je .L17512
	lea rbx, [rbp - 48]
	mov r13d, 4194303
	xor r12d, r12d
	xor r15d, r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L174e0:
	mov rsi, qword ptr [rbp - 112]
	add rsi, r12
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	and eax, r13d
	cmp eax, r14d
	je .L175c5
	inc r15
	mov eax, dword ptr [rbp - 116]
	add r12, 4
	cmp r15, rax
	jb .L174e0
.L17512:
	mov rsi, qword ptr [rip + vehicles_long_21d218]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rip + vehicles_long_21d220]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	xor eax, eax
	cmp r14d, 4194303
	je .L175c7
	test rbx, rbx
	je .L175c7
	mov r13, qword ptr [rbp - 48]
	test r13, r13
	je .L175c7
	mov eax, r14d
	shr eax, 3
	add rbx, rax
	lea rdi, [rbp - 48]
	mov edx, 1
	mov rsi, rbx
	call memcpy_import
	movzx eax, byte ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	and ecx, 7
	bt eax, ecx
	jae .L175c5
	mov rax, qword ptr [rbp - 64]
	test rax, rax
	je .L1758f
	mov dword ptr [rax], r14d
.L1758f:
	mov ebx, r14d
	mov rsi, qword ptr [rip + vehicles_long_21d228]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov esi, dword ptr [rbp - 48]
	imul rsi, rbx
	add rsi, r13
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	jmp .L175c7
.L175c5:
	xor eax, eax
.L175c7:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_vehicle_model_entry, . - find_vehicle_model_entry
.endif

// Returns the game vehicle object of a handle.
.ifndef FROM_C_get_vehicle_by_handle
	.section .text.get_vehicle_by_handle,"ax",@progbits
	.globl get_vehicle_by_handle
	.type get_vehicle_by_handle,@function
get_vehicle_by_handle:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .L175f7
	mov rax, qword ptr [rip + vehicles_long_21d250]
	test rax, rax
	je .L175f7
	pop rbp
	jmp rax
.L175f7:
	xor eax, eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size get_vehicle_by_handle, . - get_vehicle_by_handle
.endif

// Unsure: resolves a vehicle handle and passes a data buffer to a game function.
.ifndef FROM_C_apply_vehicle_data_buffer
	.section .text.apply_vehicle_data_buffer,"ax",@progbits
	.globl apply_vehicle_data_buffer
	.type apply_vehicle_data_buffer,@function
apply_vehicle_data_buffer:
	test edi, edi
	je .L17698
	mov rax, qword ptr [rip + vehicles_long_21d250]
	test rax, rax
	je .L17698
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, ecx
	mov ebx, edx
	mov r14, rsi
	mov r13d, edi
	call rax
	test rax, rax
	je .L1768a
	mov r12, rax
	mov edi, r13d
	call qword ptr [rip + vehicles_long_21d248]
	test ebx, ebx
	je .L1768a
	test r14, r14
	je .L1768a
	test rax, rax
	je .L1768a
	mov r13, qword ptr [rip + vehicles_long_21d258]
	test r15b, r15b
	jne .L17678
	add rax, 42
	lea rdi, [rbp - 41]
	mov edx, 1
	mov rsi, rax
	call memcpy_import
	movzx r15d, byte ptr [rbp - 41]
.L17678:
	movzx ecx, r15b
	mov rdi, r12
	mov rsi, r14
	mov edx, ebx
	xor r8d, r8d
	call r13
.L1768a:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L17698:
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size apply_vehicle_data_buffer, . - apply_vehicle_data_buffer
.endif

// Unsure: calls a game function on a vehicle with two numbers.
.ifndef FROM_C_set_vehicle_part_value
	.section .text.set_vehicle_part_value,"ax",@progbits
	.globl set_vehicle_part_value
	.type set_vehicle_part_value,@function
set_vehicle_part_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test edi, edi
	je .L176e4
	mov rax, qword ptr [rip + vehicles_long_21d250]
	test rax, rax
	je .L176e4
	mov ebx, edx
	mov r14d, esi
	mov r15d, edi
	call rax
	test rax, rax
	je .L176e4
	mov rax, qword ptr [rip + vehicles_long_21d260]
	mov edi, r15d
	mov esi, r14d
	mov edx, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp rax
.L176e4:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size set_vehicle_part_value, . - set_vehicle_part_value
.endif

// Unsure: clears a three-value record and lets the game fill it.
.ifndef FROM_C_read_vehicle_vector_value
	.section .text.read_vehicle_vector_value,"ax",@progbits
	.globl read_vehicle_vector_value
	.type read_vehicle_vector_value,@function
read_vehicle_vector_value:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi], 0
	mov dword ptr [rdi + 8], 0
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L17716
	mov rax, qword ptr [rip + vehicles_long_21d268]
	pop rbp
	jmp rax
.L17716:
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_vehicle_vector_value, . - read_vehicle_vector_value
.endif

// Unsure: passes a copied three-value record to a game function.
.ifndef FROM_C_apply_vehicle_vector_value
	.section .text.apply_vehicle_vector_value,"ax",@progbits
	.globl apply_vehicle_vector_value
	.type apply_vehicle_vector_value,@function
apply_vehicle_vector_value:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov eax, dword ptr [rdi + 8]
	mov dword ptr [rbp - 8], eax
	mov rax, qword ptr [rdi]
	mov qword ptr [rbp - 16], rax
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L1774b
	lea rdi, [rbp - 16]
	call qword ptr [rip + vehicles_long_21d270]
	jmp .L1774d
.L1774b:
	xor eax, eax
.L1774d:
	add rsp, 16
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size apply_vehicle_vector_value, . - apply_vehicle_vector_value
.endif

// Unsure: runs a many-argument game test with a position and returns yes or no.
.ifndef FROM_C_test_vehicle_at_position
	.section .text.test_vehicle_at_position,"ax",@progbits
	.globl test_vehicle_at_position
	.type test_vehicle_at_position,@function
test_vehicle_at_position:
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L177db
	push rbp
	mov rbp, rsp
	sub rsp, 160
	mov eax, dword ptr [rdi + 8]
	mov dword ptr [rbp - 8], eax
	mov rax, qword ptr [rdi]
	mov qword ptr [rbp - 16], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmm0, xmmword ptr [rbp - 48]
	movaps xmm1, xmmword ptr [rbp - 32]
	movups xmmword ptr [rsp + 48], xmm1
	movups xmmword ptr [rsp + 32], xmm0
	movaps xmm0, xmmword ptr [rbp - 80]
	movaps xmm1, xmmword ptr [rbp - 64]
	movups xmmword ptr [rsp + 16], xmm1
	movups xmmword ptr [rsp], xmm0
	lea rdi, [rbp - 16]
	lea rdx, [rbp - 96]
	xor esi, esi
	call qword ptr [rip + vehicles_long_21d278]
	test rax, rax
	setne al
	add rsp, 160
	pop rbp
	ret
.L177db:
	xor eax, eax
	ret
	.byte 0x66,0x90
	.size test_vehicle_at_position, . - test_vehicle_at_position
.endif

// Unsure: clears a three-value record and lets another game function fill it.
.ifndef FROM_C_read_vehicle_second_vector
	.section .text.read_vehicle_second_vector,"ax",@progbits
	.globl read_vehicle_second_vector
	.type read_vehicle_second_vector,@function
read_vehicle_second_vector:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi], 0
	mov dword ptr [rdi + 8], 0
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L17806
	mov rax, qword ptr [rip + vehicles_long_21d230]
	pop rbp
	jmp rax
.L17806:
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_vehicle_second_vector, . - read_vehicle_second_vector
.endif

// Unsure: forwards a lookup on a vehicle to a game function.
.ifndef FROM_C_get_vehicle_vector_lookup
	.section .text.get_vehicle_vector_lookup,"ax",@progbits
	.globl get_vehicle_vector_lookup
	.type get_vehicle_vector_lookup,@function
get_vehicle_vector_lookup:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	lea rdi, [rbp - 24]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	add rbx, 8
	lea rdi, [rbp - 12]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L1785b
	mov rdi, qword ptr [rbp - 24]
	mov esi, dword ptr [rbp - 12]
	call qword ptr [rip + vehicles_long_21d238]
	jmp .L1785d
.L1785b:
	xor eax, eax
.L1785d:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_vehicle_vector_lookup, . - get_vehicle_vector_lookup
.endif

// Unsure: finds a vehicle component and starts a game action with many arguments.
.ifndef FROM_C_start_vehicle_game_action
	.section .text.start_vehicle_game_action,"ax",@progbits
	.globl start_vehicle_game_action
	.type start_vehicle_game_action,@function
start_vehicle_game_action:
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L1798a
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov rbx, rcx
	mov r15d, edx
	mov r12, rsi
	mov esi, dword ptr [rip + int_21d208]
	call resolve_object_of_type
	test rax, rax
	je .L17976
	mov r14, rax
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	lea r13, [r12 + 8]
	lea rdi, [rbp - 44]
	mov edx, 4
	mov rsi, r13
	call memcpy_import
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L17976
	mov rdi, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 44]
	call qword ptr [rip + vehicles_long_21d238]
	test rax, rax
	je .L17976
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	lea rdi, [rbp - 44]
	mov edx, 4
	mov rsi, r13
	call memcpy_import
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov rsi, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 44]
	movzx ecx, r15b
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmm0, xmmword ptr [rbp - 96]
	movaps xmm1, xmmword ptr [rbp - 80]
	movups xmmword ptr [rsp + 56], xmm1
	movups xmmword ptr [rsp + 40], xmm0
	movaps xmm0, xmmword ptr [rbp - 128]
	movaps xmm1, xmmword ptr [rbp - 112]
	movups xmmword ptr [rsp + 24], xmm1
	movups xmmword ptr [rsp + 8], xmm0
	mov qword ptr [rsp], 0
	mov rdi, r14
	xor r8d, r8d
	mov r9, rbx
	call qword ptr [rip + vehicles_long_21d240]
	jmp .L17978
.L17976:
	xor eax, eax
.L17978:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1798a:
	xor eax, eax
	ret
	nop dword ptr [rax]
	.size start_vehicle_game_action, . - start_vehicle_game_action
.endif

// Collects up to a given count of matching entries from a vehicle's list.
.ifndef FROM_C_list_vehicle_extra_entries
	.section .text.list_vehicle_extra_entries,"ax",@progbits
	.globl list_vehicle_extra_entries
	.type list_vehicle_extra_entries,@function
list_vehicle_extra_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov dword ptr [rbp - 60], edx
	mov qword ptr [rbp - 72], rsi
	call get_vehicle_entry_container
	test rax, rax
	je .L17aaa
	lea rsi, [rax + 32]
	lea rdi, [rbp - 56]
	mov edx, 8
	mov r12, rax
	call memcpy_import
	mov r15, qword ptr [rbp - 56]
	lea rsi, [r12 + 104]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 80], rax
	add r12, 80
	lea rdi, [rbp - 56]
	mov edx, 4
	mov rsi, r12
	call memcpy_import
	mov edx, dword ptr [rbp - 56]
	lea ecx, [rdx - 1]
	xor r14d, r14d
	cmp ecx, 4095
	ja .L17ab0
	xor r14d, r14d
	mov ebx, 1
	lea rdi, [rbp - 56]
	mov qword ptr [rbp - 88], rdx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L17a30:
	mov edx, 12
	mov rsi, r15
	mov r12, rdi
	call memcpy_import
	mov r13, qword ptr [rbp - 56]
	mov rax, r13
	shr rax, 32
	cmp eax, 770636509
	jne .L17a88
	mov eax, dword ptr [rbp - 48]
	shr eax, 16
	mov rcx, qword ptr [rbp - 80]
	lea rsi, [rcx + 4*rax]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	cmp r14d, dword ptr [rbp - 60]
	jge .L17a85
	mov esi, dword ptr [rbp - 56]
	movsxd rcx, r14d
	mov rdx, qword ptr [rbp - 72]
	mov dword ptr [rdx + 8*rcx], r13d
	mov dword ptr [rdx + 8*rcx + 4], esi
.L17a85:
	inc r14d
.L17a88:
	mov rdx, qword ptr [rbp - 88]
	cmp edx, 4096
	ja .L17ab0
	lea rcx, [rbx + 1]
	add r15, 12
	cmp rbx, rdx
	mov rbx, rcx
	lea rdi, [rbp - 56]
	jb .L17a30
	jmp .L17ab0
.L17aaa:
	mov r14d, 4294967295
.L17ab0:
	mov eax, r14d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size list_vehicle_extra_entries, . - list_vehicle_extra_entries
.endif

// Returns the list object of a vehicle component when present.
.ifndef FROM_C_get_vehicle_entry_container
	.section .text.get_vehicle_entry_container,"ax",@progbits
	.globl get_vehicle_entry_container
	.type get_vehicle_entry_container,@function
get_vehicle_entry_container:
	xor eax, eax
	cmp qword ptr [rip + vehicles_long_21d2d8], 0
	je .L17c1d
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L17c1d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov esi, dword ptr [rip + int_21d208]
	call resolve_object_of_type
	test rax, rax
	je .L17c11
	add rax, 216
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, rax
	call memcpy_import
	mov r14, qword ptr [rbp - 32]
	lea rax, [r14 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L17c11
	mov rsi, qword ptr [rip + vehicles_long_21d2e0]
	lea rdi, [rbp - 32]
	mov edx, 1
	call memcpy_import
	movzx eax, byte ptr [rbp - 32]
	lea rsi, [r14 + rax]
	add rsi, 192
	lea rdi, [rbp - 32]
	mov edx, 1
	call memcpy_import
	movzx eax, byte ptr [rbp - 32]
	cmp rax, 255
	je .L17c11
	movabs rbx, 140737488289792
	lea rsi, [r14 + 8*rax]
	add rsi, 16
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 32]
	lea rax, [r14 - 65536]
	cmp rax, rbx
	jae .L17c11
	lea rsi, [r14 + 240]
	lea rdi, [rbp - 32]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 32], 1
	jne .L17c11
	lea rsi, [r14 + 32]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov r15, -65536
	mov rax, qword ptr [rbp - 32]
	add rax, r15
	cmp rax, rbx
	jae .L17c11
	lea rsi, [r14 + 104]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	add r15, qword ptr [rbp - 32]
	xor eax, eax
	cmp r15, rbx
	cmovb rax, r14
	jmp .L17c13
.L17c11:
	xor eax, eax
.L17c13:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
.L17c1d:
	ret
	.byte 0x66,0x90
	.size get_vehicle_entry_container, . - get_vehicle_entry_container
.endif

// Finds one entry of a vehicle list by id and returns its value.
.ifndef FROM_C_read_vehicle_entry_value
	.section .text.read_vehicle_entry_value,"ax",@progbits
	.globl read_vehicle_entry_value
	.type read_vehicle_entry_value,@function
read_vehicle_entry_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rdx
	mov dword ptr [rbp - 60], esi
	call get_vehicle_entry_container
	test rax, rax
	je .L17d0f
	lea rsi, [rax + 32]
	lea rdi, [rbp - 56]
	mov edx, 8
	mov r12, rax
	call memcpy_import
	mov r15, qword ptr [rbp - 56]
	lea rsi, [r12 + 104]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 80], rax
	add r12, 80
	lea rdi, [rbp - 56]
	mov edx, 4
	mov rsi, r12
	call memcpy_import
	mov ebx, dword ptr [rbp - 56]
	lea eax, [rbx - 1]
	cmp eax, 4095
	ja .L17d0f
	mov qword ptr [rbp - 72], r14
	mov r14d, 1
	lea r12, [rbp - 56]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L17cb0:
	mov edx, 12
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	mov r13, qword ptr [rbp - 56]
	mov rax, r13
	shr rax, 32
	cmp eax, 770636509
	jne .L17cf3
	mov eax, dword ptr [rbp - 48]
	shr eax, 16
	mov rcx, qword ptr [rbp - 80]
	lea rsi, [rcx + 4*rax]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	cmp r13d, dword ptr [rbp - 60]
	je .L17d20
.L17cf3:
	xor eax, eax
	cmp ebx, 4096
	ja .L17d11
	lea rcx, [r14 + 1]
	add r15, 12
	cmp r14, rbx
	mov r14, rcx
	jb .L17cb0
	jmp .L17d11
.L17d0f:
	xor eax, eax
.L17d11:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L17d20:
	movss xmm0, dword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 72]
	movss dword ptr [rax], xmm0
	mov al, 1
	jmp .L17d11
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_vehicle_entry_value, . - read_vehicle_entry_value
.endif

// Writes a value to a vehicle list entry and checks that it took.
.ifndef FROM_C_set_vehicle_entry_value
	.section .text.set_vehicle_entry_value,"ax",@progbits
	.globl set_vehicle_entry_value
	.type set_vehicle_entry_value,@function
set_vehicle_entry_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	movss dword ptr [rbp - 32], xmm0
	mov ebx, esi
	mov r14, rdi
	lea rdx, [rbp - 36]
	call read_vehicle_entry_value
	test al, al
	je .L17dd9
	mov rdi, r14
	call get_vehicle_entry_container
	mov r15, rax
	mov rdi, rax
	mov esi, ebx
	movss xmm0, dword ptr [rbp - 32]
	call qword ptr [rip + vehicles_long_21d2d8]
	add r15, 241
	lea rdi, [rbp - 25]
	mov edx, 1
	mov rsi, r15
	call memcpy_import
	cmp byte ptr [rbp - 25], 0
	je .L17ddd
	lea rdx, [rbp - 36]
	mov rdi, r14
	mov esi, ebx
	call read_vehicle_entry_value
	test al, al
	je .L17dd9
	movss xmm0, dword ptr [rbp - 36]
	movaps xmm2, xmm0
	movss xmm3, dword ptr [rbp - 32]
	subss xmm2, xmm3
	movss xmm1, dword ptr [rip + int_16ca18]
	ucomiss xmm1, xmm2
	jbe .L17dd9
	subss xmm3, xmm0
	ucomiss xmm1, xmm3
	seta al
	jmp .L17ddf
.L17dd9:
	xor eax, eax
	jmp .L17ddf
.L17ddd:
	mov al, 1
.L17ddf:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size set_vehicle_entry_value, . - set_vehicle_entry_value
.endif

// Asks the game for a value and a flag for a small index.
.ifndef FROM_C_get_vehicle_state_flag
	.section .text.get_vehicle_state_flag,"ax",@progbits
	.globl get_vehicle_state_flag
	.type get_vehicle_state_flag,@function
get_vehicle_state_flag:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov dword ptr [rbp - 16], 4294967295
	mov byte ptr [rbp - 9], 0
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L17e20
	movzx edx, dil
	lea rdi, [rbp - 16]
	lea rsi, [rbp - 9]
	call qword ptr [rip + vehicles_long_21d280]
.L17e20:
	test rbx, rbx
	je .L17e2b
	movzx eax, byte ptr [rbp - 9]
	mov byte ptr [rbx], al
.L17e2b:
	mov eax, dword ptr [rbp - 16]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_vehicle_state_flag, . - get_vehicle_state_flag
.endif

// Calls a game function on a vehicle component with an index and flag.
.ifndef FROM_C_set_vehicle_indexed_flag
	.section .text.set_vehicle_indexed_flag,"ax",@progbits
	.globl set_vehicle_indexed_flag
	.type set_vehicle_indexed_flag,@function
set_vehicle_indexed_flag:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L17e7c
	mov r14d, edx
	mov ebx, esi
	mov esi, dword ptr [rip + int_21d208]
	call resolve_object_of_type
	test rax, rax
	je .L17e7c
	mov rcx, qword ptr [rip + vehicles_long_21d288]
	movzx edx, r14b
	mov rdi, rax
	mov esi, ebx
	pop rbx
	pop r14
	pop rbp
	jmp rcx
.L17e7c:
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_vehicle_indexed_flag, . - set_vehicle_indexed_flag
.endif

// Unsure: calls a game function with a vehicle component and a data value.
.ifndef FROM_C_attach_vehicle_component_action
	.section .text.attach_vehicle_component_action,"ax",@progbits
	.globl attach_vehicle_component_action
	.type attach_vehicle_component_action,@function
attach_vehicle_component_action:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L17edb
	mov rbx, rdx
	mov r14d, edi
	mov eax, dword ptr [rip + int_21d208]
	mov rdi, rsi
	mov esi, eax
	call resolve_object_of_type
	test rax, rax
	je .L17edb
	mov r11, qword ptr [rip + vehicles_long_21d298]
	mov edi, r14d
	mov rsi, rax
	mov rdx, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	pop rbx
	pop r14
	pop rbp
	jmp r11
.L17edb:
	pop rbx
	pop r14
	pop rbp
	ret
	.size attach_vehicle_component_action, . - attach_vehicle_component_action
.endif

// Unsure: builds a game request for a vehicle component and submits it.
.ifndef FROM_C_create_vehicle_effect_action
	.section .text.create_vehicle_effect_action,"ax",@progbits
	.globl create_vehicle_effect_action
	.type create_vehicle_effect_action,@function
create_vehicle_effect_action:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov dword ptr [rbp - 72], edi
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L17ff2
	mov dword ptr [rbp - 68], edx
	mov r12d, edi
	mov eax, dword ptr [rip + int_21d208]
	mov rdi, rsi
	mov esi, eax
	call resolve_object_of_type
	test rax, rax
	je .L17ff2
	mov rbx, rax
	mov rsi, qword ptr [rip + vehicles_long_21d2d0]
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 64]
	test r14, r14
	je .L17ff2
	lea rdi, [rbp - 64]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov r15, qword ptr [rbp - 64]
	lea rsi, [r14 + 32]
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 64]
	add r14, 8
	lea rdi, [rbp - 64]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	xor eax, eax
	sub rbx, r15
	jb .L17ff4
	test r15, r15
	je .L17ff4
	test r13, r13
	je .L17ff4
	mov ecx, dword ptr [rbp - 64]
	test ecx, ecx
	je .L17ff4
	mov rax, rbx
	shr rax, 32
	je .L17fb7
	mov rax, rbx
	xor edx, edx
	div rcx
	mov rbx, rax
	jmp .L17fbf
.L17fb7:
	mov eax, ebx
	xor edx, edx
	div ecx
	mov ebx, eax
.L17fbf:
	and ebx, 131071
	lea rsi, [4*rbx]
	add rsi, r13
	lea r14, [rbp - 64]
	mov edx, 4
	mov rdi, r14
	call memcpy_import
	mov eax, 4294836224
	and eax, dword ptr [rbp - 64]
	or eax, ebx
	cmp eax, 131071
	jne .L18006
.L17ff2:
	xor eax, eax
.L17ff4:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L18006:
	mov dword ptr [rbp - 64], eax
	mov edi, r12d
	mov dword ptr [rbp - 60], r12d
	mov eax, dword ptr [rbp - 68]
	mov byte ptr [rbp - 56], al
	mov word ptr [rbp - 55], 0
	mov byte ptr [rbp - 53], 0
	mov qword ptr [rbp - 52], 0
	mov rax, qword ptr [rip + vehicles_long_21d2c8]
	mov qword ptr [rbp - 136], r14
	movups xmm0, xmmword ptr [rip + vehicles_block_21d2a8]
	movups xmmword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 112], rax
	lea rcx, [rbp - 72]
	mov qword ptr [rbp - 104], rcx
	movups xmm0, xmmword ptr [rip + vehicles_block_21d2b8]
	movups xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 80], rax
	movups xmm0, xmmword ptr [rbp - 104]
	movups xmm1, xmmword ptr [rbp - 88]
	movups xmmword ptr [rsp + 48], xmm1
	movups xmmword ptr [rsp + 32], xmm0
	movups xmm0, xmmword ptr [rbp - 136]
	movups xmm1, xmmword ptr [rbp - 120]
	movups xmmword ptr [rsp + 16], xmm1
	movups xmmword ptr [rsp], xmm0
	mov esi, 1
	call qword ptr [rip + vehicles_long_21d2a0]
	jmp .L17ff4
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size create_vehicle_effect_action, . - create_vehicle_effect_action
.endif

// Unsure: calls a game function with a 16-bit id and type 6.
.ifndef FROM_C_start_game_task_by_id
	.section .text.start_game_task_by_id,"ax",@progbits
	.globl start_game_task_by_id
	.type start_game_task_by_id,@function
start_game_task_by_id:
	cmp di, -1
	je .L180f9
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L180f9
	push rbp
	mov rbp, rsp
	sub rsp, 128
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 16], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movups xmmword ptr [rsp + 48], xmm0
	movups xmmword ptr [rsp + 32], xmm0
	movups xmmword ptr [rsp + 16], xmm0
	movaps xmm0, xmmword ptr [rbp - 32]
	movups xmmword ptr [rsp], xmm0
	mov esi, 6
	call qword ptr [rip + vehicles_long_21d2a0]
	add rsp, 128
	pop rbp
	ret
.L180f9:
	xor eax, eax
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size start_game_task_by_id, . - start_game_task_by_id
.endif

// Unsure: calls a game function when the id is valid.
.ifndef FROM_C_stop_game_task_by_id
	.section .text.stop_game_task_by_id,"ax",@progbits
	.globl stop_game_task_by_id
	.type stop_game_task_by_id,@function
stop_game_task_by_id:
	push rbp
	mov rbp, rsp
	cmp di, -1
	je .L1811b
	cmp qword ptr [rip + vehicles_long_21d250], 0
	je .L1811b
	pop rbp
	jmp qword ptr [rip + vehicles_long_21d290]
.L1811b:
	pop rbp
	ret
	int3
	int3
	int3
	.size stop_game_task_by_id, . - stop_game_task_by_id
.endif

// Builds and orders the catalogue of vehicle parts, kits and colours.
.ifndef FROM_C_build_vehicle_part_catalogue
	.section .text.build_vehicle_part_catalogue,"ax",@progbits
	.globl build_vehicle_part_catalogue
	.type build_vehicle_part_catalogue,@function
build_vehicle_part_catalogue:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	cmp qword ptr [rip + long_2d96b8], 0
	je .L5c376
	call get_part_catalogue_count
	test rax, rax
	je .L5c265
	cmp rax, qword ptr [rip + vehicles_long_2db720]
	je .L5c265
	mov qword ptr [rip + vehicles_long_2db720], rax
	xor edi, edi
	xor esi, esi
	call list_part_catalogue_records
	mov esi, eax
	test eax, eax
	je .L5c257
	mov r12d, esi
	lea r14, [4*r12 + 127]
	mov r13, r14
	and r13, -128
	mov rax, r12
	shl rax, 7
	mov qword ptr [rbp - 64], rax
	lea rbx, [rax + r13]
	add rbx, 128
	lea rax, [r12 + 2*r12]
	lea rdi, [rbx + 8*rax]
	mov dword ptr [rbp - 44], esi
	call malloc
	mov esi, dword ptr [rbp - 44]
	test rax, rax
	je .L5c257
	mov r15, rax
	mov rdi, rax
	xor esi, esi
	mov rdx, rbx
	call memset
	mov qword ptr [rbp - 56], rbx
	lea rdi, [r15 + rbx]
	mov esi, dword ptr [rbp - 44]
	call list_part_catalogue_records
	mov rax, r15
	sub rax, -128
	neg r12
	mov rcx, qword ptr [rbp - 64]
	add rcx, r13
	add rcx, 144
	add r13, 160
	and r14d, -128
	sub r14d, -128
	mov edx, 32
.L5c1d7:
	mov rsi, qword ptr [r15 + rcx - 8]
	mov qword ptr [r15 + r13 - 16], rsi
	mov sil, byte ptr [r15 + rcx]
	mov byte ptr [r15 + r13 - 7], sil
	mov esi, dword ptr [r15 + rcx - 16]
	mov dword ptr [r15 + r13], esi
	mov dword ptr [r15 + 4*rdx], r14d
	lea rsi, [r12 + rdx]
	inc rsi
	inc rdx
	sub r13, -128
	add rcx, 24
	sub r14d, -128
	cmp rsi, 32
	jne .L5c1d7
	mov esi, dword ptr [rbp - 44]
	mov dword ptr [rip + vehicles_int_2db73c], esi
	lea rcx, [rip + vehicles_data_2db728]
	mov qword ptr [rip + vehicles_long_2db740], rax
	mov rax, qword ptr [rip + long_2d96b8]
	mov qword ptr [rax + 179846840], rcx
	mov qword ptr [rax + 179846848], r15
	mov rdx, qword ptr [rbp - 56]
	shr rdx, 10
	lea rdi, [rip + aCatalogueOfVeh]
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L5c265
.L5c257:
	lea rdi, [rip + aNoCatalogueOfV]
	xor eax, eax
	call write_log_line_cc1cc
.L5c265:
	call get_weather_watch_target
	test rax, rax
	je .L5c2bb
	mov rcx, qword ptr [rip + long_2d96b8]
	xor edx, edx
	lea rsi, [rip + data_2d96d0]
.L5c27f:
	mov edi, dword ptr [rcx + rdx + 179593536]
	cmp edi, dword ptr [rdx + rsi]
	je .L5c29e
	mov edi, dword ptr [rcx + rdx + 179593536]
	mov dword ptr [rax + rdx], edi
	mov edi, dword ptr [rcx + rdx + 179593536]
	jmp .L5c2a8
.L5c29e:
	mov edi, dword ptr [rax + rdx]
	mov dword ptr [rcx + rdx + 179593536], edi
.L5c2a8:
	mov dword ptr [rdx + rsi], edi
	lea rdi, [rdx + 4]
	cmp rdx, 1036
	mov rdx, rdi
	jb .L5c27f
.L5c2bb:
	call get_game_heap_start
	mov rbx, rax
	call get_game_heap_length
	mov rcx, qword ptr [rip + long_2d96b8]
	mov qword ptr [rcx + 180150648], rbx
	mov rcx, qword ptr [rip + long_2d96b8]
	mov qword ptr [rcx + 180150704], rax
	lea r14, [rip + vehicles_data_2db750]
	xor r15d, r15d
	lea r12, [rip + vehicles_data_19e240]
	lea rbx, [rbp - 96]
.L5c2f9:
	mov edi, dword ptr [r12 + 8*r15]
	mov rsi, rbx
	call get_catalogue_pool_info
	test al, al
	je .L5c337
	mov rcx, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 88]
	mov esi, dword ptr [rbp - 72]
	mov qword ptr [r14], rcx
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [r14 + 8], rcx
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 16], xmm0
	mov qword ptr [r14 + 32], 0
	mov qword ptr [r14 + 40], rdx
	mov dword ptr [r14 + 48], esi
.L5c337:
	test al, al
	mov eax, 0
	cmovne rax, r14
	mov rcx, qword ptr [rip + long_2d96b8]
	mov edx, dword ptr [r12 + 8*r15 + 4]
	mov qword ptr [rcx + rdx], rax
	inc r15
	add r14, 56
	cmp r15, 3
	jne .L5c2f9
	lea rdi, [rbp - 96]
	call get_player_index_and_object
	mov rcx, qword ptr [rip + long_2d96b8]
	mov qword ptr [rcx + 179662392], rax
.L5c376:
	call install_enlarged_catalogues
	test al, al
	je .L5c39d
	call get_catalogue_states
	mov ecx, edx
	mov rdx, rax
	shr rdx, 32
	lea rdi, [rip + aCataloguesInOr]
	mov esi, eax
	xor eax, eax
	call write_log_line_cc1cc
.L5c39d:
	cmp byte ptr [rip + byte_2d9ae0], 1
	jne .L5c3d4
	call get_mod_tick_count
	mov ecx, eax
	sub ecx, dword ptr [rip + int_2d9ae4]
	cmp ecx, 60001
	jb .L5c3c4
	mov byte ptr [rip + byte_2d9ae0], 0
	jmp .L5c3d4
.L5c3c4:
	sub eax, dword ptr [rip + int_2d9ae8]
	cmp eax, 10
	jb .L5c3d4
	call inside_5bd3d
.L5c3d4:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_vehicle_part_catalogue, . - build_vehicle_part_catalogue
.endif

// Spawns a vehicle at a position.
.ifndef FROM_C_spawnVehicle
	.section .text.spawnVehicle,"ax",@progbits
	.globl spawnVehicle
	.type spawnVehicle,@function
spawnVehicle:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rsi, r9
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	mov rdi, rcx
	call spawn_model_with_heading
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size spawnVehicle, . - spawnVehicle
.endif

// Copies the ids of a vehicle's parts.
.ifndef FROM_C_getVehicleParts
	.section .text.getVehicleParts,"ax",@progbits
	.globl getVehicleParts
	.type getVehicleParts,@function
getVehicleParts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	mov r15d, r8d
	mov rbx, rdx
	movups xmm0, xmmword ptr [rcx]
	lea rdi, [rbp - 240]
	movaps xmmword ptr [rdi], xmm0
	call is_handle_of_type
	lea r14, [rip + vehicles_data_360470]
	lea rsi, [rbp - 216]
	mov edi, eax
	mov rdx, r14
	mov ecx, 1024
	call list_vehicle_parts
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .L6b272
	mov eax, dword ptr [rbp - 212]
	test r15d, r15d
	jle .L6b272
	test rbx, rbx
	je .L6b272
	test eax, eax
	je .L6b272
	cmp eax, r15d
	cmovb r15d, eax
	shl r15, 3
	lea rcx, [r15 + 2*r15]
	xor edx, edx
.L6b25e:
	mov r8d, dword ptr [rdx + r14]
	mov dword ptr [rbx], r8d
	add rdx, 24
	add rbx, 4
	cmp rcx, rdx
	jne .L6b25e
.L6b272:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size getVehicleParts, . - getVehicleParts
.endif

// Adds a part to a vehicle.
.ifndef FROM_C_addVehiclePart
	.section .text.addVehiclePart,"ax",@progbits
	.globl addVehiclePart
	.type addVehiclePart,@function
addVehiclePart:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	mov ebx, edx
	movups xmm0, xmmword ptr [rcx]
	lea rdi, [rbp - 208]
	movaps xmmword ptr [rdi], xmm0
	call is_handle_of_type
	mov edi, eax
	mov esi, ebx
	call add_vehicle_part
	movzx eax, al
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size addVehiclePart, . - addVehiclePart
.endif

// Removes a part from a vehicle.
.ifndef FROM_C_removeVehiclePart
	.section .text.removeVehiclePart,"ax",@progbits
	.globl removeVehiclePart
	.type removeVehiclePart,@function
removeVehiclePart:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	mov ebx, edx
	movups xmm0, xmmword ptr [rcx]
	lea rdi, [rbp - 208]
	movaps xmmword ptr [rdi], xmm0
	call is_handle_of_type
	mov edi, eax
	mov esi, ebx
	call remove_vehicle_part
	movzx eax, al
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size removeVehiclePart, . - removeVehiclePart
.endif

// Tells whether a part fits a vehicle.
.ifndef FROM_C_vehicleModFits
	.section .text.vehicleModFits,"ax",@progbits
	.globl vehicleModFits
	.type vehicleModFits,@function
vehicleModFits:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	mov ebx, edx
	movups xmm0, xmmword ptr [rcx]
	lea rdi, [rbp - 208]
	movaps xmmword ptr [rdi], xmm0
	call is_handle_of_type
	mov edi, eax
	mov esi, ebx
	call does_vehicle_mod_fit
	movzx eax, al
	dec eax
	or eax, 1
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	lea rax, [rip + get_camera_view_mode]
	jmp inside_434d7
	lea rax, [rip + set_camera_view_mode]
	jmp inside_434d7
	.globl inside_6b4f6
inside_6b4f6:
	test rsi, rsi
	je inside_6b58b
	.size vehicleModFits, . - vehicleModFits
.endif

// Compares a name with vehiclePartValue.
.ifndef FROM_C_is_not_part_value_name
	.section .text.is_not_part_value_name,"ax",@progbits
	.globl is_not_part_value_name
	.type is_not_part_value_name,@function
is_not_part_value_name:
	push rbp
	mov rbp, rsp
	lea rsi, [rip + aVehiclepartval]
	call strcmp
	test eax, eax
	setne al
	pop rbp
	ret
	lea rax, [rip + find_nearest_paint_color]
	jmp inside_434d7
	.size is_not_part_value_name, . - is_not_part_value_name
.endif

// Finds the nearest paint and puts it on a vehicle.
.ifndef FROM_C_vehiclePaintNearest
	.section .text.vehiclePaintNearest,"ax",@progbits
	.globl vehiclePaintNearest
	.type vehiclePaintNearest,@function
vehiclePaintNearest:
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
	mov rbx, r9
	mov esi, r8d
	mov edi, edx
	mov rax, qword ptr [rbp + 48]
	mov r8, qword ptr [rbp + 56]
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 224], xmm0
	lea rdx, [rbp - 196]
	mov rcx, rax
	call find_nearest_paint_color
	xor r14d, r14d
	test eax, eax
	je .L6d833
	test rbx, rbx
	je .L6d80d
	mov eax, dword ptr [rbp - 196]
	mov dword ptr [rbx], eax
.L6d80d:
	call is_on_script_thread
	test al, al
	je .L6d833
	lea rdi, [rbp - 224]
	call is_handle_of_type
	mov esi, dword ptr [rbp - 196]
	mov edi, eax
	call add_vehicle_part
	movzx r14d, al
.L6d833:
	mov eax, r14d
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
	.size vehiclePaintNearest, . - vehiclePaintNearest
.endif

// Sets how traffic reacts to a vehicle's siren through a native.
.ifndef FROM_C_vehicleSirenTraffic
	.section .text.vehicleSirenTraffic,"ax",@progbits
	.globl vehicleSirenTraffic
	.type vehicleSirenTraffic,@function
vehicleSirenTraffic:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 208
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
	mov ebx, edx
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 208], xmm0
	xor r14d, r14d
	call is_on_script_thread
	test al, al
	je .L6d932
	lea rdi, [rbp - 208]
	call is_handle_of_type
	test eax, eax
	je .L6d932
	xor eax, eax
	test ebx, ebx
	setne al
	movaps xmm0, xmmword ptr [rbp - 208]
	lea rsi, [rbp - 240]
	movaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], 0
	movabs rdi, 3545342505035524277
	mov edx, 3
	call call_game_native
	mov r14d, 1
.L6d932:
	mov eax, r14d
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
	add rsp, 208
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	int3
	lea rax, [rip + return_zero_third]
	jmp inside_434d7
	.size vehicleSirenTraffic, . - vehicleSirenTraffic
.endif

// Picks the palette colour closest to a given one.
.ifndef FROM_C_find_nearest_paint_color
	.section .text.find_nearest_paint_color,"ax",@progbits
	.globl find_nearest_paint_color
	.type find_nearest_paint_color,@function
find_nearest_paint_color:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rcx
	mov r12d, edi
	lea ecx, [r12 - 6]
	xor eax, eax
	cmp ecx, -5
	jb .L6da7f
	mov r15, rdx
	mov qword ptr [rbp - 56], r8
	mov edi, esi
	call convert_color_to_perceptual
	movaps xmmword ptr [rbp - 80], xmm0
	movss dword ptr [rbp - 44], xmm1
	dec r12d
	shl r12, 4
	lea rax, [rip + vehicles_pointer_1eaf20]
	mov ecx, dword ptr [r12 + rax + 8]
	mov r13, qword ptr [r12 + rax]
	cmp ecx, 2
	mov ebx, 1
	cmovge ebx, ecx
	xorps xmm0, xmm0
	xor r12d, r12d
.L6d9f2:
	movss dword ptr [rbp - 48], xmm0
	mov edi, dword ptr [r13 + 4]
	call convert_color_to_perceptual
	subps xmm0, xmmword ptr [rbp - 80]
	subss xmm1, dword ptr [rbp - 44]
	movaps xmm2, xmm0
	mulps xmm2, xmm0
	movshdup xmm2, xmm2
	mulss xmm0, xmm0
	addss xmm0, xmm2
	mulss xmm1, xmm1
	addss xmm1, xmm0
	movss xmm0, dword ptr [rbp - 48]
	test r12, r12
	sete al
	ucomiss xmm0, xmm1
	seta cl
	or cl, al
	test cl, cl
	jne .L6da3d
	movaps xmm1, xmm0
.L6da3d:
	cmovne r12, r13
	add r13, 8
	movaps xmm0, xmm1
	dec rbx
	jne .L6d9f2
	test r15, r15
	je .L6da59
	mov eax, dword ptr [r12]
	mov dword ptr [r15], eax
.L6da59:
	test r14, r14
	mov rcx, qword ptr [rbp - 56]
	je .L6da6a
	mov eax, dword ptr [r12 + 4]
	mov dword ptr [r14], eax
.L6da6a:
	mov eax, 1
	test rcx, rcx
	je .L6da7f
	xorps xmm0, xmm0
	sqrtss xmm0, xmm1
	movss dword ptr [rcx], xmm0
.L6da7f:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_nearest_paint_color, . - find_nearest_paint_color
.endif

// Keeps changed handling applied and restores it for gone vehicles.
.ifndef FROM_C_maintain_vehicle_handling_changes
	.section .text.maintain_vehicle_handling_changes,"ax",@progbits
	.globl maintain_vehicle_handling_changes
	.type maintain_vehicle_handling_changes,@function
maintain_vehicle_handling_changes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r15d, dword ptr [rip + vehicles_int_36a070]
	test r15d, r15d
	jle .L778a8
	lea rax, [r15 + 4*r15]
	shl rax, 4
	lea r12, [rip + vehicles_data_36a080]
	lea r13, [rax + r12]
	add r13, -36
.L7771c:
	lea rax, [r15 - 1]
	mov qword ptr [rbp - 64], rax
	lea r14, [rax + 4*rax]
	shl r14, 4
	lea rbx, [r12 + r14]
	mov rdi, qword ptr [r14 + r12]
	mov rsi, qword ptr [r14 + r12 + 8]
	call check_entity_exists
	test al, al
	je .L7785f
	mov esi, dword ptr [r14 + r12 + 16]
	mov qword ptr [rbp - 56], rbx
	mov rdi, rbx
	mov edx, 1
	lea rcx, [rbp - 144]
	call read_vehicle_handling_field
	test al, al
	je .L77896
	mov rax, r12
	mov r12, qword ptr [rbp - 144]
	cmp r12, qword ptr [r14 + rax + 24]
	je .L777dd
	lea rbx, [rip + vehicles_data_36a080]
	mov rdi, qword ptr [r14 + rbx + 32]
	test rdi, rdi
	je .L777ab
	lea rax, [r14 + rbx]
	add rax, 32
	mov qword ptr [rbp - 48], rax
	xor esi, esi
	call clear_object_override_slot
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax], 0
.L777ab:
	lea rcx, [r14 + rbx]
	add rcx, 24
	mov qword ptr [rcx], r12
	mov eax, dword ptr [rbp - 72]
	mov dword ptr [rcx + 16], eax
	test eax, eax
	jle .L777dd
	xor ecx, ecx
.L777c2:
	mov rdx, qword ptr [rbp + 8*rcx - 136]
	movss xmm0, dword ptr [rdx]
	movss dword ptr [r13 + 4*rcx], xmm0
	inc rcx
	cmp rax, rcx
	jne .L777c2
.L777dd:
	lea r12, [rip + vehicles_data_36a080]
	lea rcx, [r14 + r12]
	add rcx, 16
	mov al, 1
	cmp dword ptr [rcx], 1271239883
	jne .L777ff
	cmp qword ptr [r14 + r12 + 32], 0
	setne al
.L777ff:
	mov ecx, dword ptr [rbp - 72]
	test ecx, ecx
	jle .L77838
	lea rdx, [r14 + r12]
	add rdx, 20
	xor esi, esi
.L77810:
	test al, 1
	je .L7782e
	mov rax, qword ptr [rbp + 8*rsi - 136]
	movss xmm0, dword ptr [rdx]
	cmpeqss xmm0, dword ptr [rax]
	movd eax, xmm0
	and eax, 1
	jmp .L77830
.L7782e:
	xor eax, eax
.L77830:
	inc rsi
	cmp rcx, rsi
	jne .L77810
.L77838:
	test al, al
	jne .L77896
	lea rcx, [r14 + r12]
	add rcx, 20
	mov rdi, qword ptr [rbp - 56]
	mov rsi, rdi
	lea rdx, [rbp - 144]
	mov r8d, 1
	call write_vehicle_handling_value
	jmp .L77896
.L7785f:
	mov rdi, qword ptr [r14 + r12 + 32]
	test rdi, rdi
	je .L77870
	xor esi, esi
	call clear_object_override_slot
.L77870:
	movsxd rax, dword ptr [rip + vehicles_int_36a070]
	dec rax
	mov dword ptr [rip + vehicles_int_36a070], eax
	lea rsi, [rax + 4*rax]
	shl rsi, 4
	add rsi, r12
	mov ecx, 10
	mov rdi, rbx
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
.L77896:
	add r13, -80
	cmp r15, 1
	mov r15, qword ptr [rbp - 64]
	jg .L7771c
.L778a8:
	xor ebx, ebx
	lea r14, [rip + vehicles_data_369870]
.L778b1:
	mov rdi, qword ptr [rbx + r14]
	test rdi, rdi
	je .L778c1
	mov rsi, qword ptr [rbx + r14 + 8]
	jmp .L778cb
.L778c1:
	mov rsi, qword ptr [rbx + r14 + 8]
	test rsi, rsi
	je .L778e8
.L778cb:
	call check_entity_exists
	test al, al
	jne .L778e8
	lea rax, [r14 + rbx]
	xorps xmm0, xmm0
	movaps xmmword ptr [rax], xmm0
	call get_game_tick_time
	mov dword ptr [rbx + r14 + 24], eax
.L778e8:
	add rbx, 32
	cmp rbx, 2048
	jne .L778b1
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size maintain_vehicle_handling_changes, . - maintain_vehicle_handling_changes
.endif

// Reads one handling value of a vehicle.
.ifndef FROM_C_vehicleHandlingGet
	.section .text.vehicleHandlingGet,"ax",@progbits
	.globl vehicleHandlingGet
	.type vehicleHandlingGet,@function
vehicleHandlingGet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 264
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
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 224], xmm0
	xor r15d, r15d
	test r8, r8
	je .L779e3
	mov rbx, r8
	mov r14d, edx
	call is_on_script_thread
	test al, al
	je .L779e3
	lea rdi, [rbp - 224]
	xor r15d, r15d
	lea rcx, [rbp - 304]
	mov esi, r14d
	xor edx, edx
	call read_vehicle_handling_field
	test al, al
	je .L779e3
	cmp r14d, 4148443603
	jne .L779b4
	mov rax, qword ptr [rbp - 304]
	test rax, rax
	js .L779c1
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	jmp .L779d9
.L779b4:
	mov rax, qword ptr [rbp - 296]
	movss xmm0, dword ptr [rax]
	jmp .L779d9
.L779c1:
	mov rcx, rax
	shr rcx
	and eax, 1
	or rax, rcx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	addss xmm0, xmm0
.L779d9:
	movss dword ptr [rbx], xmm0
	mov r15d, 1
.L779e3:
	mov eax, r15d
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
	add rsp, 264
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size vehicleHandlingGet, . - vehicleHandlingGet
.endif

// Changes one handling value and remembers the change.
.ifndef FROM_C_vehicleHandlingSet
	.section .text.vehicleHandlingSet,"ax",@progbits
	.globl vehicleHandlingSet
	.type vehicleHandlingSet,@function
vehicleHandlingSet:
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
	mov ebx, edx
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 256], xmm0
	movss dword ptr [rbp - 232], xmm2
	mov edi, edx
	movss dword ptr [rbp - 228], xmm2
	movaps xmm0, xmm2
	call check_handling_value_range
	xor r12d, r12d
	test al, al
	je .L77ce2
	call is_on_script_thread
	test al, al
	je .L77ce2
	lea rdi, [rbp - 256]
	lea rcx, [rbp - 336]
	mov esi, ebx
	mov edx, 1
	call read_vehicle_handling_field
	test al, al
	je .L77ce2
	movsxd rcx, dword ptr [rip + vehicles_int_36a070]
	mov edx, ecx
	test rcx, rcx
	jle .L77b41
	mov r8, qword ptr [rbp - 256]
	mov r9, qword ptr [rbp - 248]
	lea r10, [rip + vehicles_data_36a090]
	xor eax, eax
.L77b13:
	cmp dword ptr [r10], ebx
	jne .L77b24
	cmp qword ptr [r10 - 16], r8
	jne .L77b24
	cmp qword ptr [r10 - 8], r9
	je .L77b32
.L77b24:
	inc rax
	add r10, 80
	cmp rdx, rax
	jne .L77b13
	mov eax, edx
.L77b32:
	xor r12d, r12d
	cmp eax, 256
	jne .L77b43
	jmp .L77ce2
.L77b41:
	xor eax, eax
.L77b43:
	cmp eax, edx
	jne .L77beb
	lea edx, [rcx + 1]
	mov dword ptr [rip + vehicles_int_36a070], edx
	lea r8, [rcx + 4*rcx]
	shl r8, 4
	lea rdx, [rip + vehicles_data_36a080]
	movaps xmm0, xmmword ptr [rbp - 256]
	movaps xmmword ptr [r8 + rdx], xmm0
	mov dword ptr [r8 + rdx + 16], ebx
	movss xmm0, dword ptr [rbp - 228]
	movss dword ptr [r8 + rdx + 20], xmm0
	mov ecx, ecx
	xorps xmm0, xmm0
	movups xmmword ptr [r8 + rdx + 24], xmm0
	movups xmmword ptr [r8 + rdx + 40], xmm0
	movups xmmword ptr [r8 + rdx + 56], xmm0
	mov dword ptr [r8 + rdx + 72], 0
	mov r9, qword ptr [rbp - 336]
	lea r8, [rcx + 4*rcx]
	shl r8, 4
	mov qword ptr [r8 + rdx + 24], r9
	mov ecx, dword ptr [rbp - 264]
	mov dword ptr [r8 + rdx + 40], ecx
	test ecx, ecx
	jle .L77beb
	add rdx, r8
	add rdx, 44
	xor r8d, r8d
.L77bd0:
	mov r9, qword ptr [rbp + 8*r8 - 328]
	movss xmm0, dword ptr [r9]
	movss dword ptr [rdx + 4*r8], xmm0
	inc r8
	cmp rcx, r8
	jne .L77bd0
.L77beb:
	mov eax, eax
	lea r13, [rax + 4*rax]
	shl r13, 4
	lea r14, [rip + vehicles_data_36a080]
	lea r15, [r14 + r13]
	movss xmm0, dword ptr [rbp - 228]
	movss dword ptr [r13 + r14 + 20], xmm0
	lea rdi, [rbp - 256]
	lea rdx, [rbp - 336]
	lea rcx, [rbp - 232]
	mov r12d, 1
	mov rsi, r15
	mov r8d, 1
	call write_vehicle_handling_value
	cmp ebx, 1271239883
	jne .L77ce2
	cmp qword ptr [r13 + r14 + 32], 0
	jne .L77ce2
	mov eax, dword ptr [rbp - 264]
	test eax, eax
	jle .L77cb6
	lea rcx, [r14 + r13]
	add rcx, 44
	mov edx, dword ptr [rcx - 28]
	xor r8d, r8d
	movss xmm0, dword ptr [rip + int_16c594]
.L77c70:
	movss xmm1, dword ptr [rcx + 4*r8]
	mov r9, qword ptr [rbp + 8*r8 - 328]
	movss dword ptr [r9], xmm1
	cmp edx, 1313905421
	je .L77c9b
	cmp edx, 1271239883
	jne .L77cae
	mov r10d, 4
	jmp .L77ca1
.L77c9b:
	mov r10d, 1
.L77ca1:
	movaps xmm2, xmm0
	divss xmm2, xmm1
	movss dword ptr [r9 + 4*r10], xmm2
.L77cae:
	inc r8
	cmp rax, r8
	jne .L77c70
.L77cb6:
	movsxd rax, dword ptr [rip + vehicles_int_36a070]
	dec rax
	mov dword ptr [rip + vehicles_int_36a070], eax
	lea rax, [rax + 4*rax]
	shl rax, 4
	add r14, rax
	mov ecx, 10
	mov rdi, r15
	mov rsi, r14
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	xor r12d, r12d
.L77ce2:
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
	.size vehicleHandlingSet, . - vehicleHandlingSet
.endif

// Restores the original handling values.
.ifndef FROM_C_vehicleHandlingReset
	.section .text.vehicleHandlingReset,"ax",@progbits
	.globl vehicleHandlingReset
	.type vehicleHandlingReset,@function
vehicleHandlingReset:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 296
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
	mov rax, qword ptr [rcx]
	mov rcx, qword ptr [rcx + 8]
	mov qword ptr [rbp - 248], rax
	mov qword ptr [rbp - 240], rcx
	or rax, rcx
	sete byte ptr [rbp - 225]
	call is_on_script_thread
	test al, al
	je .L77fdb
	mov ecx, dword ptr [rip + vehicles_int_36a070]
	test ecx, ecx
	jle .L77f33
	lea rax, [rcx + 4*rcx]
	shl rax, 4
	lea rbx, [rip + vehicles_data_36a080]
	lea r12, [rax + rbx]
	add r12, -36
.L77de5:
	mov rdx, rcx
	dec rcx
	lea r13, [rcx + 4*rcx]
	shl r13, 4
	lea r14, [rbx + r13]
	mov rdi, qword ptr [r13 + rbx]
	cmp byte ptr [rbp - 225], 0
	je .L77e0b
	mov rsi, qword ptr [r14 + 8]
	jmp .L77e2c
.L77e0b:
	cmp rdi, qword ptr [rbp - 248]
	jne .L77f25
	mov rax, qword ptr [rbp - 240]
	mov rsi, rax
	cmp qword ptr [r14 + 8], rax
	jne .L77f25
.L77e2c:
	mov qword ptr [rbp - 256], rdx
	mov qword ptr [rbp - 264], rcx
	call check_entity_exists
	mov rcx, rbx
	mov r15d, eax
	mov rdi, qword ptr [r13 + rbx + 32]
	test rdi, rdi
	je .L77e58
	movzx esi, r15b
	call clear_object_override_slot
.L77e58:
	test r15b, r15b
	je .L77ef1
	mov esi, dword ptr [r13 + rbx + 16]
	mov rdi, r14
	xor edx, edx
	lea rcx, [rbp - 344]
	call read_vehicle_handling_field
	test al, al
	je .L77ef1
	mov rax, qword ptr [rbp - 344]
	cmp rax, qword ptr [r13 + rbx + 24]
	jne .L77ef1
	mov eax, dword ptr [rbp - 272]
	cmp eax, dword ptr [r13 + rbx + 40]
	jne .L77ef1
	test eax, eax
	jle .L77ef1
	lea rcx, [rbx + r13]
	add rcx, 16
	mov ecx, dword ptr [rcx]
	xor edx, edx
.L77ea6:
	movss xmm0, dword ptr [r12 + 4*rdx]
	mov r8, qword ptr [rbp + 8*rdx - 336]
	movss dword ptr [r8], xmm0
	cmp ecx, 1313905421
	je .L77ed1
	cmp ecx, 1271239883
	jne .L77ee9
	mov r9d, 4
	jmp .L77ed7
.L77ed1:
	mov r9d, 1
.L77ed7:
	movss xmm1, dword ptr [rip + int_16c594]
	divss xmm1, xmm0
	movss dword ptr [r8 + 4*r9], xmm1
.L77ee9:
	inc rdx
	cmp rax, rdx
	jne .L77ea6
.L77ef1:
	movsxd rax, dword ptr [rip + vehicles_int_36a070]
	dec rax
	mov dword ptr [rip + vehicles_int_36a070], eax
	lea rsi, [rax + 4*rax]
	shl rsi, 4
	add rsi, rbx
	mov ecx, 10
	mov rdi, r14
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov rcx, qword ptr [rbp - 264]
	mov rdx, qword ptr [rbp - 256]
.L77f25:
	add r12, -80
	cmp rdx, 1
	jg .L77de5
.L77f33:
	xor r12d, r12d
	lea r13, [rip + vehicles_data_369870]
	lea rbx, [rbp - 344]
.L77f44:
	mov rax, qword ptr [r12 + r13]
	test rax, rax
	jne .L77f55
	cmp qword ptr [r12 + r13 + 8], 0
	je .L77fca
.L77f55:
	cmp byte ptr [rbp - 225], 0
	jne .L77f75
	cmp rax, qword ptr [rbp - 248]
	jne .L77fca
	mov rax, qword ptr [rbp - 240]
	cmp qword ptr [r12 + r13 + 8], rax
	jne .L77fca
.L77f75:
	lea r14, [r12 + r13]
	mov rdi, r14
	mov rsi, rbx
	call get_script_object_model
	test rax, rax
	je .L77fb9
	mov edi, dword ptr [rbp - 344]
	call get_weapon_owner_part
	test rax, rax
	je .L77fb9
	mov r15, rax
	mov edi, dword ptr [rbp - 344]
	call do_nothing_stub
	test rax, rax
	je .L77fca
	mov rcx, qword ptr [r15]
	cmp rcx, qword ptr [r12 + r13 + 16]
	jne .L77fb9
	mov qword ptr [r15], rax
.L77fb9:
	xorps xmm0, xmm0
	movaps xmmword ptr [r14], xmm0
	call get_game_tick_time
	mov dword ptr [r12 + r13 + 24], eax
.L77fca:
	add r12, 32
	cmp r12, 2048
	jne .L77f44
.L77fdb:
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
	add rsp, 296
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
	.size vehicleHandlingReset, . - vehicleHandlingReset
.endif

// Returns data about a vehicle's wheels.
.ifndef FROM_C_vehicleWheels
	.section .text.vehicleWheels,"ax",@progbits
	.globl vehicleWheels
	.type vehicleWheels,@function
vehicleWheels:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 248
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
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 224], xmm0
	mov r14d, 4294967295
	test r8d, r8d
	js .L7814f
	mov r15d, r8d
	mov rbx, rdx
	test rdx, rdx
	jne .L780b0
	test r15d, r15d
	jne .L7814f
.L780b0:
	call is_on_script_thread
	test al, al
	je .L7814f
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 288]
	call collect_child_objects
	mov r14d, eax
	cmp eax, r15d
	cmovl r15d, eax
	test r15d, r15d
	jle .L7814f
	mov eax, r15d
	add rbx, 16
	xor ecx, ecx
.L780e8:
	mov rdx, qword ptr [rbp + 8*rcx - 288]
	mov r8, qword ptr [rdx + 4488]
	test r8, r8
	je .L7810a
	movss xmm0, dword ptr [r8 + 8]
	movss xmm1, dword ptr [r8 + 20]
	jmp .L78110
.L7810a:
	xorps xmm1, xmm1
	xorps xmm0, xmm0
.L78110:
	movss xmm2, dword ptr [rdx + 2684]
	movss xmm3, dword ptr [rdx + 3004]
	movzx edx, byte ptr [rdx + 4504]
	shr edx, 4
	and edx, 1
	movss dword ptr [rbx - 16], xmm2
	movss dword ptr [rbx - 12], xmm1
	movss dword ptr [rbx - 8], xmm3
	movss dword ptr [rbx - 4], xmm0
	mov dword ptr [rbx], edx
	inc rcx
	add rbx, 20
	cmp rax, rcx
	jne .L780e8
.L7814f:
	mov eax, r14d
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
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size vehicleWheels, . - vehicleWheels
.endif

// Sets a pedal value of a vehicle.
.ifndef FROM_C_vehiclePedal
	.section .text.vehiclePedal,"ax",@progbits
	.globl vehiclePedal
	.type vehiclePedal,@function
vehiclePedal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	mov r14d, r9d
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 240], xmm0
	lea eax, [r14 - 1]
	xor ebx, ebx
	cmp eax, 199
	ja .L78279
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, xmm2
	jb .L78279
	mov r15d, edx
	cmp edx, 1
	ja .L78279
	xorps xmm0, xmm0
	ucomiss xmm2, xmm0
	jb .L78279
	movss dword ptr [rbp - 212], xmm2
	call is_on_script_thread
	test al, al
	je .L78279
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 216]
	call get_script_object_model
	test rax, rax
	je .L78279
	mov edi, dword ptr [rbp - 216]
	mov eax, r15d
	lea rcx, [rip + vehicles_data_16d170]
	mov esi, dword ptr [rcx + 4*rax]
	movss xmm0, dword ptr [rbp - 212]
	mov edx, r14d
	call apply_object_value_by_handle
	movzx ebx, al
.L78279:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size vehiclePedal, . - vehiclePedal
.endif

// Reads the number plate text.
.ifndef FROM_C_vehiclePlateGet
	.section .text.vehiclePlateGet,"ax",@progbits
	.globl vehiclePlateGet
	.type vehiclePlateGet,@function
vehiclePlateGet:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 224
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
	mov rbx, rdx
	movdqu xmm0, xmmword ptr [rcx]
	movdqa xmmword ptr [rbp - 224], xmm0
	test rdx, rdx
	je .L78332
	test r8d, r8d
	jle .L78332
	mov byte ptr [rbx], 0
.L78332:
	xor r14d, r14d
	test rbx, rbx
	je .L78435
	cmp r8d, 9
	jl .L78435
	call is_on_script_thread
	test al, al
	je .L78435
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 196]
	call get_script_object_model
	test rax, rax
	je .L78435
	mov edi, dword ptr [rbp - 196]
	lea rsi, [rbp - 256]
	call list_entity_bones_info
	test al, al
	je .L78435
	lea rdi, [rbp - 256]
	mov rsi, rbx
	call release_entity_info_record
	movq xmm0, qword ptr [rbx]
	pxor xmm1, xmm1
	pcmpeqb xmm1, xmm0
	movd eax, xmm1
	test al, 1
	je .L783b1
	mov byte ptr [rbx], 32
.L783b1:
	pextrb eax, xmm1, 1
	test al, 1
	je .L783bf
	mov byte ptr [rbx + 1], 32
.L783bf:
	pxor xmm1, xmm1
	pcmpeqb xmm1, xmm0
	pextrb eax, xmm1, 2
	test al, 1
	je .L783d5
	mov byte ptr [rbx + 2], 32
.L783d5:
	pextrb eax, xmm1, 3
	test al, 1
	je .L783e3
	mov byte ptr [rbx + 3], 32
.L783e3:
	pxor xmm1, xmm1
	pcmpeqb xmm1, xmm0
	pextrb eax, xmm1, 4
	test al, 1
	je .L783f9
	mov byte ptr [rbx + 4], 32
.L783f9:
	pextrb eax, xmm1, 5
	test al, 1
	je .L78407
	mov byte ptr [rbx + 5], 32
.L78407:
	pxor xmm1, xmm1
	pcmpeqb xmm0, xmm1
	pextrb eax, xmm0, 6
	test al, 1
	je .L7841d
	mov byte ptr [rbx + 6], 32
.L7841d:
	pextrb eax, xmm0, 7
	test al, 1
	je .L7842b
	mov byte ptr [rbx + 7], 32
.L7842b:
	mov byte ptr [rbx + 8], 0
	mov r14d, 1
.L78435:
	mov eax, r14d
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
	add rsp, 224
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size vehiclePlateGet, . - vehiclePlateGet
.endif

// Writes the number plate text.
.ifndef FROM_C_vehiclePlateSet
	.section .text.vehiclePlateSet,"ax",@progbits
	.globl vehiclePlateSet
	.type vehiclePlateSet,@function
vehiclePlateSet:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 264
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
	mov rdi, rdx
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 224], xmm0
	lea rsi, [rbp - 204]
	call check_plate_text
	xor ebx, ebx
	test al, al
	je .L78615
	call is_on_script_thread
	test al, al
	je .L78615
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 196]
	call get_script_object_model
	test rax, rax
	je .L78615
	mov edi, dword ptr [rbp - 196]
	lea rsi, [rbp - 256]
	call list_entity_bones_info
	test al, al
	je .L78615
	cmp qword ptr [rbp - 248], 0
	je .L785fb
	mov edi, dword ptr [rbp - 196]
	mov esi, 2787289408
	call find_vehicle_part_in_slot
	test eax, eax
	je .L785cb
	movaps xmm0, xmmword ptr [rbp - 224]
	lea rsi, [rbp - 288]
	movaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 0
	movabs rdi, 7096512241337233863
	mov edx, 2
	call call_game_native
	mov ebx, 5
.L78586:
	xor edi, edi
	call give_mods_frame_turn
	add ebx, -1
	setb cl
	test al, al
	je .L7859b
	test cl, cl
	jne .L78586
.L7859b:
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 196]
	call get_script_object_model
	xor ebx, ebx
	test rax, rax
	je .L78615
	mov edi, dword ptr [rbp - 196]
	lea rsi, [rbp - 256]
	call list_entity_bones_info
	test al, al
	je .L78615
.L785cb:
	cmp qword ptr [rbp - 248], 0
	je .L785fb
	movzx esi, byte ptr [rbp - 232]
	movzx edx, byte ptr [rbp - 231]
	movzx ecx, byte ptr [rbp - 230]
	lea rdi, [rbp - 204]
	call encode_plate_characters
	mov rdx, rax
	jmp .L785fd
.L785fb:
	xor edx, edx
.L785fd:
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 204]
	call copy_entity_info_values
	mov ebx, 1
.L78615:
	mov eax, ebx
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
	add rsp, 264
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size vehiclePlateSet, . - vehiclePlateSet
.endif

// Collects the addresses and value of a handling field.
.ifndef FROM_C_read_vehicle_handling_field
	.section .text.read_vehicle_handling_field,"ax",@progbits
	.globl read_vehicle_handling_field
	.type read_vehicle_handling_field,@function
read_vehicle_handling_field:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rbx, rcx
	mov r13d, edx
	mov r15d, esi
	mov r14, rdi
	mov word ptr [rbp - 42], 0
	lea rsi, [rbp - 48]
	call get_script_object_model
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 48], xmm0
	movups xmmword ptr [rbx + 64], xmm0
	test rax, rax
	je .L78a8d
	mov r12, rax
	lea rsi, [rbp - 42]
	mov edi, r15d
	call find_handling_field_offset
	dec eax
	cmp eax, 5
	ja .L78a8d
	lea rcx, [rip + jpt_786D2]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov edi, dword ptr [rbp - 48]
	mov esi, 16
	call get_object_from_handle
	test rax, rax
	je .L78a8d
	mov rcx, qword ptr [rax + 56]
	cmp rcx, 65536
	jb .L78a8d
	mov edx, dword ptr [rax + 64]
	lea eax, [rdx - 17]
	cmp eax, -15
	jb .L78a8d
	movss xmm0, dword ptr [rcx]
	xor eax, eax
	xorps xmm1, xmm1
	ucomiss xmm1, xmm0
	jbe .L78a8f
	ucomiss xmm0, dword ptr [rip + vehicles_int_16c85c]
	jbe .L78a8f
	movss xmm0, dword ptr [rcx + 4]
	xor eax, eax
	ucomiss xmm0, xmm1
	jbe .L78a8f
	movss xmm1, dword ptr [rip + int_16c9f0]
	ucomiss xmm1, xmm0
	jbe .L78a8f
	cmp r15d, 4148443603
	jne .L78a7c
	mov qword ptr [rbx], rdx
	jmp .L78a78
	lea rsi, [rbp - 128]
	mov rdi, r14
	call collect_child_objects
	mov ecx, eax
	test eax, eax
	setg dl
	jle .L787ce
	mov esi, ecx
	xor edi, edi
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rip + int_16c5b0]
.L78783:
	mov rax, qword ptr [rbp + 8*rdi - 128]
	lea r8, [rax + 2824]
	mov qword ptr [rbx + 8*rdi + 8], r8
	movss xmm2, dword ptr [rax + 2824]
	movaps xmm3, xmm2
	subss xmm3, xmm2
	xor eax, eax
	ucomiss xmm3, xmm0
	jne .L78a8f
	jp .L78a8f
	ucomiss xmm2, xmm0
	jbe .L78a8f
	ucomiss xmm1, xmm2
	jbe .L78a8f
	inc rdi
	cmp rsi, rdi
	jne .L78783
.L787ce:
	test ecx, ecx
	je .L789e6
	mov rax, qword ptr [rbp - 128]
	jmp .L789e8
	mov edi, dword ptr [rbp - 48]
	call get_weapon_owner_part
	test rax, rax
	je .L78a8d
	mov r15, qword ptr [rax]
	test r13b, r13b
	je .L78a46
	mov esi, 16
	lea r13, [rip + vehicles_data_369870]
.L78808:
	mov rcx, qword ptr [rsi + r13]
	test rcx, rcx
	setne dl
	cmp rcx, r15
	sete cl
	and cl, dl
	jne .L7882c
	lea rdx, [rsi + 32]
	cmp rsi, 2032
	mov rsi, rdx
	jne .L78808
.L7882c:
	test cl, cl
	jne .L78a46
	mov qword ptr [rbp - 56], rax
	xor edx, edx
	xor r12d, r12d
.L7883d:
	mov rax, qword ptr [r12 + r13]
	mov rcx, qword ptr [r12 + r13 + 8]
	cmp rax, qword ptr [r14]
	jne .L78855
	cmp rcx, qword ptr [r14 + 8]
	je .L789f5
.L78855:
	test rdx, rdx
	jne .L78880
	or rax, rcx
	jne .L7887e
	cmp qword ptr [r12 + r13 + 16], 0
	je .L78878
	call get_game_tick_time
	sub eax, dword ptr [r12 + r13 + 24]
	cmp eax, 1001
	jb .L7887e
.L78878:
	lea rdx, [r12 + r13]
	jmp .L78880
.L7887e:
	xor edx, edx
.L78880:
	add r12, 32
	cmp r12, 2048
	jne .L7883d
	test rdx, rdx
	jne .L789fb
	jmp .L78a8d
	mov edi, dword ptr [rbp - 48]
	movzx esi, r13b
	call read_object_component_pointer
	test rax, rax
	je .L78a8d
	mov r14, rax
	mov r15d, 4
	lea r12, [rip + vehicles_data_1a0460]
.L788c0:
	mov edi, dword ptr [r15 + r12 - 4]
	movzx eax, word ptr [r15 + r12]
	movss xmm0, dword ptr [r14 + rax]
	call check_handling_value_range
	test al, al
	je .L78a8d
	add r15, 8
	cmp r15, 60
	jne .L788c0
	movss xmm0, dword ptr [r14 + 8]
	mulss xmm0, dword ptr [r14 + 12]
	xor eax, eax
	ucomiss xmm0, dword ptr [rip + vehicles_int_16c9c4]
	jbe .L78a8f
	movss xmm1, dword ptr [rip + vehicles_int_16c960]
	ucomiss xmm1, xmm0
	jbe .L78a8f
	movzx eax, word ptr [rbp - 42]
	mov rcx, r14
	add rcx, rax
	mov qword ptr [rbx], r14
	mov qword ptr [rbx + 8], rcx
	jmp .L78a59
	mov rdi, r12
	call check_object_self_pointer
	test rax, rax
	je .L78a8d
	mov r14, rax
	movss xmm0, dword ptr [rax + 76]
	movaps xmm1, xmm0
	subss xmm1, xmm0
	xorps xmm2, xmm2
	ucomiss xmm1, xmm2
	jne .L78a8d
	jp .L78a8d
	xor eax, eax
	ucomiss xmm0, dword ptr [rip + int_16c594]
	jbe .L78a8f
	movss xmm1, dword ptr [rip + int_16c820]
	ucomiss xmm1, xmm0
	jbe .L78a8f
	movss xmm0, dword ptr [r14 + 92]
	xor eax, eax
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jbe .L78a8f
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm0
	jbe .L78a8f
	xor eax, eax
	cmp r15d, 66118232
	setne al
	cmp r15d, 1271239883
	lea rax, [4*rax + 100]
	mov r12d, 76
	cmovne r12, rax
	movss xmm0, dword ptr [r14 + r12]
	mov edi, r15d
	call check_handling_value_range
	test al, al
	je .L78a8d
	mov rax, r14
	add rax, r12
	mov qword ptr [rbx], r14
	jmp .L78a55
.L789e6:
	xor eax, eax
.L789e8:
	mov qword ptr [rbx], rax
	mov dword ptr [rbx + 72], ecx
	mov eax, edx
	jmp .L78a8f
.L789f5:
	add r13, r12
	mov rdx, r13
.L789fb:
	mov rdi, qword ptr [rdx + 16]
	test rdi, rdi
	jne .L78a21
	mov edi, 256
	mov r12, rdx
	call malloc
	mov rdx, r12
	mov rdi, rax
	mov qword ptr [r12 + 16], rax
	test rax, rax
	je .L78a8d
.L78a21:
	mov r12, rdx
	mov edx, 248
	mov rsi, r15
	call memcpy_import
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [r12], xmm0
	mov r15, qword ptr [r12 + 16]
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax], r15
.L78a46:
	test r15, r15
	je .L78a8d
	movzx eax, word ptr [rbp - 42]
	add rax, r15
	mov qword ptr [rbx], r15
.L78a55:
	mov qword ptr [rbx + 8], rax
.L78a59:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 48], xmm0
	mov qword ptr [rbx + 64], 0
	mov qword ptr [rbx + 72], 1
.L78a78:
	mov al, 1
	jmp .L78a8f
.L78a7c:
	movzx eax, word ptr [rbp - 42]
	cmp edx, eax
	jbe .L78a8d
	lea rax, [rcx + 4*rax]
	mov qword ptr [rbx], rcx
	jmp .L78a55
.L78a8d:
	xor eax, eax
.L78a8f:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_vehicle_handling_field, . - read_vehicle_handling_field
.endif

// Maps a handling name hash to an offset and kind.
.ifndef FROM_C_find_handling_field_offset
	.section .text.find_handling_field_offset,"ax",@progbits
	.globl find_handling_field_offset
	.type find_handling_field_offset,@function
find_handling_field_offset:
	push rbp
	mov rbp, rsp
	mov eax, 4
	lea rcx, [rip + vehicles_data_1a0330]
.L78aae:
	cmp dword ptr [rax + rcx - 4], edi
	je .L78af3
	add rax, 8
	cmp rax, 308
	jne .L78aae
	mov eax, 4
	lea rcx, [rip + vehicles_data_1a0460]
.L78acc:
	cmp dword ptr [rax + rcx - 4], edi
	je .L78b01
	add rax, 8
	cmp rax, 60
	jne .L78acc
	cmp edi, 1873613400
	je .L78b0f
	cmp edi, 4148443603
	jne .L78b16
	mov eax, 4
	jmp .L78b29
.L78af3:
	movzx eax, word ptr [rax + rcx]
	mov word ptr [rsi], ax
	mov eax, 1
	jmp .L78b29
.L78b01:
	movzx eax, word ptr [rax + rcx]
	mov word ptr [rsi], ax
	mov eax, 2
	jmp .L78b29
.L78b0f:
	mov eax, 3
	jmp .L78b29
.L78b16:
	lea eax, [rdi - 439709425]
	cmp eax, 15
	ja .L78b2b
	mov word ptr [rsi], ax
	mov eax, 5
.L78b29:
	pop rbp
	ret
.L78b2b:
	mov eax, 6
	cmp edi, 2772350738
	je .L78b29
	cmp edi, 66118232
	je .L78b29
	cmp edi, 1271239883
	je .L78b29
	xor eax, eax
	jmp .L78b29
	.size find_handling_field_offset, . - find_handling_field_offset
.endif

// Tells whether a value is allowed for a handling field.
.ifndef FROM_C_check_handling_value_range
	.section .text.check_handling_value_range,"ax",@progbits
	.globl check_handling_value_range
	.type check_handling_value_range,@function
check_handling_value_range:
	push rbp
	mov rbp, rsp
	movaps xmm1, xmm0
	subss xmm1, xmm0
	xorps xmm2, xmm2
	ucomiss xmm1, xmm2
	jne .L78b61
	jnp .L78b68
.L78b61:
	xor eax, eax
	jmp .L78c64
.L78b68:
	cmp edi, 66118231
	jle .L78ba1
	cmp edi, 1313905420
	jg .L78bed
	cmp edi, 66118232
	je .L78c0f
	cmp edi, 1271239883
	jne .L78bb9
	movss xmm1, dword ptr [rip + int_16c820]
	movss xmm2, dword ptr [rip + int_16c594]
	jmp .L78c55
.L78ba1:
	cmp edi, 2163188167
	je .L78c19
	cmp edi, 2772350738
	je .L78c0f
	cmp edi, 3727722052
	je .L78bfd
.L78bb9:
	lea eax, [rdi - 439709425]
	cmp eax, 15
	ja .L78c2d
	movss xmm1, dword ptr [rip + vehicles_int_16c85c]
	cmpltps xmm1, xmm0
	cmpneqps xmm2, xmm0
	andps xmm2, xmm1
	movss xmm1, dword ptr [rip + int_16c9f0]
	ucomiss xmm1, xmm0
	movd ecx, xmm2
	seta al
	and al, cl
	jmp .L78c64
.L78bed:
	cmp edi, 1313905421
	je .L78c23
	cmp edi, 1525013817
	jne .L78bb9
.L78bfd:
	movss xmm1, dword ptr [rip + int_16c594]
	cmpleps xmm2, xmm0
	cmpleps xmm0, xmm1
	jmp .L78c5d
.L78c0f:
	movss xmm1, dword ptr [rip + int_16c9f4]
	jmp .L78c55
.L78c19:
	movss xmm1, dword ptr [rip + int_16c578]
	jmp .L78c55
.L78c23:
	movss xmm1, dword ptr [rip + vehicles_int_16ca58]
	jmp .L78c55
.L78c2d:
	cmp edi, 839080190
	jle .L78c68
	cmp edi, 839080191
	je .L78c4d
	cmp edi, 1873613400
	je .L78c4d
	cmp edi, 1770479753
	jne .L78c7c
.L78c4d:
	movss xmm1, dword ptr [rip + int_16c5b0]
.L78c55:
	cmpltps xmm2, xmm0
	cmpltps xmm0, xmm1
.L78c5d:
	andps xmm0, xmm2
	movd eax, xmm0
.L78c64:
	and al, 1
	pop rbp
	ret
.L78c68:
	cmp edi, 4148443603
	je .L78b61
	cmp edi, 380259026
	je .L78c4d
.L78c7c:
	mov al, 1
	jmp .L78c64
	.size check_handling_value_range, . - check_handling_value_range
.endif

// Writes a handling value to all of its places.
.ifndef FROM_C_write_vehicle_handling_value
	.section .text.write_vehicle_handling_value,"ax",@progbits
	.globl write_vehicle_handling_value
	.type write_vehicle_handling_value,@function
write_vehicle_handling_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, rcx
	mov rbx, rsi
	mov eax, dword ptr [rdx + 72]
	mov ecx, dword ptr [rsi + 16]
	test eax, eax
	jle .L78cf5
	xor esi, esi
	movss xmm0, dword ptr [rip + int_16c594]
.L78ca5:
	test r8b, r8b
	mov r9d, 0
	cmove r9, rsi
	movss xmm1, dword ptr [r14 + 4*r9]
	mov r9, qword ptr [rdx + 8*rsi + 8]
	movss dword ptr [r9], xmm1
	cmp ecx, 1313905421
	je .L78cda
	cmp ecx, 1271239883
	jne .L78ced
	mov r10d, 4
	jmp .L78ce0
.L78cda:
	mov r10d, 1
.L78ce0:
	movaps xmm2, xmm0
	divss xmm2, xmm1
	movss dword ptr [r9 + 4*r10], xmm2
.L78ced:
	inc rsi
	cmp rax, rsi
	jne .L78ca5
.L78cf5:
	cmp ecx, 1271239883
	jne .L78d1c
	test r8b, r8b
	je .L78d1c
	lea rsi, [rbp - 20]
	call get_script_object_model
	movss xmm0, dword ptr [r14]
	mov rdi, rax
	call set_object_float_value
	mov qword ptr [rbx + 32], rax
.L78d1c:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size write_vehicle_handling_value, . - write_vehicle_handling_value
.endif

// Validates and upper-cases a plate text of up to 8 characters.
.ifndef FROM_C_check_plate_text
	.section .text.check_plate_text,"ax",@progbits
	.globl check_plate_text
	.type check_plate_text,@function
check_plate_text:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L78d79
	mov al, byte ptr [rdi]
	xor ebx, ebx
.L78d34:
	test al, al
	je .L78d70
	lea ecx, [rax - 97]
	lea edx, [rax - 32]
	cmp cl, 26
	movzx ecx, al
	movzx eax, dl
	cmovae eax, ecx
	cmp rbx, 8
	je .L78d9b
	lea ecx, [rax - 65]
	cmp cl, 26
	jb .L78d64
	cmp al, 32
	je .L78d64
	lea ecx, [rax - 48]
	cmp cl, 9
	ja .L78d9b
.L78d64:
	mov byte ptr [rsi + rbx], al
	mov al, byte ptr [rdi + rbx + 1]
	inc rbx
	jmp .L78d34
.L78d70:
	mov al, 1
	cmp ebx, 7
	jbe .L78d7b
	jmp .L78d9d
.L78d79:
	xor ebx, ebx
.L78d7b:
	mov eax, ebx
	add rsi, rax
	mov edx, 8
	sub edx, ebx
	mov rdi, rsi
	mov esi, 32
	call memset
	test ebx, ebx
	setne al
	jmp .L78d9d
.L78d9b:
	xor eax, eax
.L78d9d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size check_plate_text, . - check_plate_text
.endif

// Packs plate characters into the game's 64-bit form.
.ifndef FROM_C_encode_plate_characters
	.section .text.encode_plate_characters,"ax",@progbits
	.globl encode_plate_characters
	.type encode_plate_characters,@function
encode_plate_characters:
	push rbp
	mov rbp, rsp
	add sil, -48
	add dl, -65
	xor r8d, r8d
	movzx r9d, cl
	xor eax, eax
.L78db8:
	mov cl, byte ptr [rdi]
	lea r10d, [rcx - 65]
	cmp r10b, 25
	ja .L78dc8
	add cl, dl
	jmp .L78dda
.L78dc8:
	lea r10d, [rsi + rcx]
	add cl, -48
	cmp cl, 10
	movzx ecx, r10b
	cmovae ecx, r9d
.L78dda:
	movzx r10d, cl
	mov ecx, r8d
	xor cl, 24
	shl r10, cl
	or rax, r10
	add r8, 8
	inc rdi
	cmp r8, 64
	jne .L78db8
	pop rbp
	ret
	.size encode_plate_characters, . - encode_plate_characters
.endif

// Restores any swapped catalogues, then stores new slot addresses.
.ifndef FROM_C_set_catalogue_slots
	.section .text.set_catalogue_slots,"ax",@progbits
	.globl set_catalogue_slots
	.type set_catalogue_slots,@function
set_catalogue_slots:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rcx, qword ptr [rip + vehicles_block_3f4b90]
	test rcx, rcx
	je .L109ae3
	mov rdx, qword ptr [rip + vehicles_block_3f4c80]
	lea rax, [rip + vehicles_block_3f4b60]
	lock
	cmpxchg qword ptr [rdx], rcx
	mov qword ptr [rip + vehicles_block_3f4b90], 0
.L109ae3:
	mov rcx, qword ptr [rip + vehicles_block_3f4c00]
	test rcx, rcx
	je .L109b0d
	mov rdx, qword ptr [rip + vehicles_data_3f4c88]
	lea rax, [rip + vehicles_block_3f4bd0]
	lock
	cmpxchg qword ptr [rdx], rcx
	mov qword ptr [rip + vehicles_block_3f4c00], 0
.L109b0d:
	mov rcx, qword ptr [rip + vehicles_block_3f4c70]
	test rcx, rcx
	je .L109b37
	mov rdx, qword ptr [rip + vehicles_block_3f4c90]
	lea rax, [rip + vehicles_block_3f4c40]
	lock
	cmpxchg qword ptr [rdx], rcx
	mov qword ptr [rip + vehicles_block_3f4c70], 0
.L109b37:
	mov rdi, qword ptr [rip + vehicles_long_3f4b48]
	test rdi, rdi
	je .L109b49
	call qword ptr [rip + vehicles_long_3f4cb8]
.L109b49:
	xorps xmm0, xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4b90], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4b80], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4b70], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4b60], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4b50], xmm0
	movaps xmmword ptr [rip + vehicles_data_3f4b40], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4b30], xmm0
	mov rdi, qword ptr [rip + vehicles_long_3f4bb8]
	test rdi, rdi
	je .L109b92
	call qword ptr [rip + vehicles_long_3f4cb8]
	xorps xmm0, xmm0
.L109b92:
	movaps xmmword ptr [rip + vehicles_block_3f4c00], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4bf0], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4be0], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4bd0], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4bc0], xmm0
	movaps xmmword ptr [rip + vehicles_data_3f4bb0], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4ba0], xmm0
	mov rdi, qword ptr [rip + vehicles_long_3f4c28]
	test rdi, rdi
	je .L109bd5
	call qword ptr [rip + vehicles_long_3f4cb8]
.L109bd5:
	xorps xmm0, xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4c70], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4c60], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4c50], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4c40], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4c30], xmm0
	movaps xmmword ptr [rip + vehicles_data_3f4c20], xmm0
	movaps xmmword ptr [rip + vehicles_block_3f4c10], xmm0
	movups xmm0, xmmword ptr [rbx]
	movups xmm1, xmmword ptr [rbx + 16]
	movups xmmword ptr [rip + vehicles_block_3f4c80], xmm0
	movups xmmword ptr [rip + vehicles_block_3f4c90], xmm1
	mov qword ptr [rip + vehicles_long_3f4ca0], 0
	mov dword ptr [rip + vehicles_int_3f4ca8], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size set_catalogue_slots, . - set_catalogue_slots
.endif

// Puts the game's original three catalogue pointers back.
.ifndef FROM_C_restore_game_catalogues
	.section .text.restore_game_catalogues,"ax",@progbits
	.globl restore_game_catalogues
	.type restore_game_catalogues,@function
restore_game_catalogues:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rip + vehicles_block_3f4b90]
	test rcx, rcx
	je .L109c6e
	mov rdx, qword ptr [rip + vehicles_block_3f4c80]
	lea rax, [rip + vehicles_block_3f4b60]
	lock
	cmpxchg qword ptr [rdx], rcx
	mov qword ptr [rip + vehicles_block_3f4b90], 0
.L109c6e:
	mov rcx, qword ptr [rip + vehicles_block_3f4c00]
	test rcx, rcx
	je .L109c98
	mov rdx, qword ptr [rip + vehicles_data_3f4c88]
	lea rax, [rip + vehicles_block_3f4bd0]
	lock
	cmpxchg qword ptr [rdx], rcx
	mov qword ptr [rip + vehicles_block_3f4c00], 0
.L109c98:
	mov rcx, qword ptr [rip + vehicles_block_3f4c70]
	test rcx, rcx
	je .L109cc2
	mov rdx, qword ptr [rip + vehicles_block_3f4c90]
	lea rax, [rip + vehicles_block_3f4c40]
	lock
	cmpxchg qword ptr [rdx], rcx
	mov qword ptr [rip + vehicles_block_3f4c70], 0
.L109cc2:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size restore_game_catalogues, . - restore_game_catalogues
.endif

// Stores the allocate and free functions for catalogue copies.
.ifndef FROM_C_set_catalogue_allocator
	.section .text.set_catalogue_allocator,"ax",@progbits
	.globl set_catalogue_allocator
	.type set_catalogue_allocator,@function
set_catalogue_allocator:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + vehicles_long_3f4cb0], rdi
	mov qword ptr [rip + vehicles_long_3f4cb8], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_catalogue_allocator, . - set_catalogue_allocator
.endif

// Builds sorted copies of parts, kits and colours catalogues with additions and swaps them in.
.ifndef FROM_C_install_enlarged_catalogues
	.section .text.install_enlarged_catalogues,"ax",@progbits
	.globl install_enlarged_catalogues
	.type install_enlarged_catalogues,@function
install_enlarged_catalogues:
	xor eax, eax
	cmp qword ptr [rip + vehicles_long_3f4cb0], 0
	je .L10a292
	cmp qword ptr [rip + vehicles_long_3f4cb8], 0
	je .L10a292
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	xor ebx, ebx
	lea r14, [rip + vehicles_block_3f4b30]
	lea r8, [rbp - 48]
	xor eax, eax
	mov qword ptr [rbp - 88], rax
	jmp .L109d75
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L109d40:
	lea rax, [r12 + r14]
	add rax, 24
	mov qword ptr [rax], 0
	mov word ptr [r12 + r14 + 32], 0
	mov dword ptr [r12 + r14 + 20], 0
	mov qword ptr [r13], 0
.L109d68:
	inc rbx
	cmp rbx, 3
	je .L10a27e
.L109d75:
	imul r12, rbx, 112
	lea r13, [r14 + r12]
	lea rax, [rip + vehicles_block_3f4c80]
	mov rsi, qword ptr [rax + 8*rbx]
	test rsi, rsi
	je .L109f30
	mov r9, qword ptr [r12 + r14 + 96]
	test r9, r9
	jne .L109db0
	mov edx, 8
	mov rdi, r8
	call memcpy_import
	lea r8, [rbp - 48]
	mov r9, qword ptr [rbp - 48]
.L109db0:
	lea rax, [r9 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L109f30
	lea rsi, [r9 + 24]
	mov edx, 8
	mov rdi, r8
	mov qword ptr [rbp - 80], r9
	call memcpy_import
	mov r15, r14
	mov r14, qword ptr [rbp - 48]
	mov rsi, qword ptr [rip + vehicles_data_3f4c98]
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 96], rax
	mov rax, qword ptr [rbp - 80]
	lea rsi, [rax + 20]
	mov edx, 4
	lea rdi, [rbp - 48]
	call memcpy_import
	mov rsi, qword ptr [rbp - 80]
	mov rdx, r14
	mov r14, r15
	lea r8, [rbp - 48]
	lea rax, [rdx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L109f30
	mov rax, qword ptr [rbp - 96]
	add rax, -65536
	cmp rax, rcx
	jae .L109f30
	mov ecx, dword ptr [rbp - 48]
	lea eax, [rcx - 1]
	cmp eax, 262144
	jae .L109f30
	cmp qword ptr [r13], rsi
	jne .L109f4d
	cmp qword ptr [r12 + r14 + 8], rdx
	jne .L109f4d
	cmp dword ptr [r12 + r14 + 16], ecx
	jne .L109f4d
	cmp byte ptr [r12 + r14 + 32], 0
	jne .L109d68
	mov eax, dword ptr [r12 + r14 + 20]
	inc eax
	mov dword ptr [r12 + r14 + 20], eax
	cmp eax, 60
	jb .L109d68
	mov qword ptr [rbp - 112], rdx
	lea rax, [r12 + r14]
	add rax, 32
	mov byte ptr [rax], 1
	lea rdi, [8*rcx]
	mov r13, rcx
	call qword ptr [rip + vehicles_long_3f4cb0]
	mov r15, rax
	mov qword ptr [rbp - 72], r13
	lea rdi, [4*r13]
	call qword ptr [rip + vehicles_long_3f4cb0]
	mov r11, r15
	mov rdi, rax
	test r15, r15
	setne al
	test rdi, rdi
	setne r13b
	and r13b, al
	cmp r13b, 1
	jne .L10a015
	mov qword ptr [rbp - 104], rdi
	mov byte ptr [rbp - 49], r13b
	add qword ptr [rbp - 96], 28
	xor r13d, r13d
	mov rsi, qword ptr [rbp - 112]
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	lea rdi, [rbp - 48]
	mov qword ptr [rbp - 120], r11
	jmp .L109fdf
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L109f30:
	mov rdi, qword ptr [r12 + r14 + 24]
	test rdi, rdi
	je .L109d40
	call qword ptr [rip + vehicles_long_3f4cb8]
	lea r8, [rbp - 48]
	jmp .L109d40
.L109f4d:
	mov rdi, qword ptr [r12 + r14 + 24]
	test rdi, rdi
	je .L109f76
	mov r14, rdx
	mov qword ptr [rbp - 72], rcx
	call qword ptr [rip + vehicles_long_3f4cb8]
	mov rcx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 80]
	mov rdx, r14
	mov r14, r15
	lea r8, [rbp - 48]
.L109f76:
	lea rax, [r12 + r14]
	add rax, 24
	mov qword ptr [rax], 0
	mov word ptr [r12 + r14 + 32], 0
	mov dword ptr [r12 + r14 + 20], 0
	mov qword ptr [r13], rsi
	mov qword ptr [r12 + r14 + 8], rdx
	mov dword ptr [r12 + r14 + 16], ecx
	jmp .L109d68
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L109fb0:
	mov rcx, qword ptr [rbp - 64]
	or cl, r15b
	mov qword ptr [rbp - 64], rcx
	shl rax, 32
	add rax, r13
	mov r11, qword ptr [rbp - 120]
	mov qword ptr [r11 + 8*r13], rax
	inc r13
	mov rsi, qword ptr [rbp - 128]
	add rsi, 4
	cmp qword ptr [rbp - 72], r13
	lea rdi, [rbp - 48]
	je .L10a03d
.L109fdf:
	mov edx, 4
	mov qword ptr [rbp - 128], rsi
	call memcpy_import
	mov esi, dword ptr [rbp - 48]
	mov eax, 0
	test rsi, rsi
	sete r15b
	je .L109fb0
	add rsi, qword ptr [rbp - 96]
	mov edx, 4
	lea rdi, [rbp - 48]
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	jmp .L109fb0
.L10a015:
	test r11, r11
	je .L10a029
	mov r15, rdi
	mov rdi, r11
	call qword ptr [rip + vehicles_long_3f4cb8]
	mov rdi, r15
.L10a029:
	test rdi, rdi
	je .L10a1d8
	call qword ptr [rip + vehicles_long_3f4cb8]
	jmp .L10a1d8
.L10a03d:
	mov r10, qword ptr [rbp - 72]
	cmp r10d, 2
	jb .L10a0ec
	mov eax, r10d
	shr eax
	jmp .L10a05d
.L10a052:
	mov r8, rsi
.L10a055:
	mov qword ptr [r11 + 8*r8], rcx
	test eax, eax
	je .L10a0ce
.L10a05d:
	mov esi, eax
	lea eax, [rsi - 1]
	mov rcx, qword ptr [r11 + 8*rax]
	lea edx, [2*rsi - 1]
	mov r8, rax
	cmp edx, r10d
	jae .L10a055
	lea edi, [2*rsi - 2]
	mov esi, eax
	.byte 0x66,0x90
.L10a080:
	add edi, 2
	cmp edi, r10d
	jae .L10a0a0
	mov r8d, edi
	mov r8, qword ptr [r11 + 8*r8]
	mov r9d, edx
	cmp r8, qword ptr [r11 + 8*r9]
	ja .L10a09a
	mov edi, edx
.L10a09a:
	mov r9d, edi
	jmp .L10a0a3
	nop
.L10a0a0:
	mov r9d, edx
.L10a0a3:
	mov r8d, r9d
	mov rdx, qword ptr [r11 + 8*r8]
	mov esi, esi
	cmp rdx, rcx
	jbe .L10a052
	mov qword ptr [r11 + 8*rsi], rdx
	lea edi, [r9 + r9]
	lea edx, [2*r9 + 1]
	mov esi, r9d
	cmp edx, r10d
	jb .L10a080
	.byte 0xe9,0x87,0xff,0xff,0xff
.L10a0ce:
	lea rax, [r10 - 1]
	mov rcx, qword ptr [r11]
	mov rdx, qword ptr [r11 + 8*r10 - 8]
	mov qword ptr [r11], rdx
	mov qword ptr [r11 + 8*r10 - 8], rcx
	cmp rax, 2
	jae .L10a218
.L10a0ec:
	mov rax, qword ptr [rbp - 64]
	xor al, 1
	mov qword ptr [rbp - 64], rax
	cmp r10, 1
	adc r10, 0
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10a110:
	mov rax, qword ptr [r11 + 8*r13]
	mov eax, eax
	mov rcx, qword ptr [rbp - 112]
	lea rsi, [rcx + 4*rax]
	mov edx, 4
	lea rdi, [rbp - 48]
	mov r15, r10
	call memcpy_import
	mov r11, qword ptr [rbp - 120]
	mov r10, r15
	mov eax, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 104]
	mov dword ptr [rcx + 4*r13], eax
	inc r13
	cmp r15, r13
	jne .L10a110
	mov r15, qword ptr [rbp - 64]
	and r15b, 1
	mov rdi, r11
	call qword ptr [rip + vehicles_long_3f4cb8]
	mov r13, qword ptr [rbp - 104]
	mov qword ptr [r12 + r14 + 24], r13
	mov byte ptr [r12 + r14 + 33], r15b
	lea rdi, [r12 + r14]
	add rdi, 48
	mov edx, 48
	mov rsi, qword ptr [rbp - 80]
	call memcpy_import
	mov qword ptr [rbp - 48], r13
	lea rdi, [r12 + r14]
	add rdi, 72
	mov edx, 8
	lea r15, [rbp - 48]
	mov rsi, r15
	call memcpy_import
	mov byte ptr [rbp - 48], 1
	lea rdi, [r12 + r14]
	add rdi, 80
	mov edx, 1
	mov rsi, r15
	call memcpy_import
	mov byte ptr [rbp - 48], 0
	lea rdi, [r12 + r14]
	add rdi, 81
	mov edx, 1
	mov rsi, r15
	call memcpy_import
	inc dword ptr [rip + vehicles_long_3f4ca0]
	movzx r13d, byte ptr [rbp - 49]
.L10a1d8:
	or r13b, byte ptr [rbp - 88]
	and r13b, 1
	mov eax, r13d
	mov qword ptr [rbp - 88], rax
	lea r8, [rbp - 48]
	jmp .L109d68
.L10a1f0:
	mov r8, rdx
.L10a1f3:
	mov qword ptr [r11 + 8*r8], rcx
	mov rcx, qword ptr [r11]
	mov rdx, qword ptr [r11 + 8*rax - 8]
	mov qword ptr [r11], rdx
	mov qword ptr [r11 + 8*rax - 8], rcx
	lea rcx, [rax - 1]
	mov rax, rcx
	cmp rcx, 1
	jbe .L10a0ec
.L10a218:
	mov rcx, qword ptr [r11]
	xor esi, esi
	mov edi, 1
	xor edx, edx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10a230:
	add esi, 2
	cmp rax, rsi
	jbe .L10a250
	mov r8, qword ptr [r11 + 8*rsi]
	mov r9d, edi
	cmp r8, qword ptr [r11 + 8*r9]
	ja .L10a247
	mov esi, edi
.L10a247:
	mov r9d, esi
	jmp .L10a253
	.byte 0x0f,0x1f,0x40,0x00
.L10a250:
	mov r9d, edi
.L10a253:
	mov r8d, r9d
	mov rsi, qword ptr [r11 + 8*r8]
	mov edx, edx
	cmp rsi, rcx
	jbe .L10a1f0
	mov qword ptr [r11 + 8*rdx], rsi
	lea esi, [r9 + r9]
	lea edi, [2*r9 + 1]
	mov edx, r9d
	cmp rax, rdi
	ja .L10a230
	jmp .L10a1f3
.L10a27e:
	mov rax, qword ptr [rbp - 88]
	and al, 1
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L10a292:
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size install_enlarged_catalogues, . - install_enlarged_catalogues
.endif

// Reads a catalogue's data address and count and checks the count.
.ifndef FROM_C_read_catalogue_header
	.section .text.read_catalogue_header,"ax",@progbits
	.globl read_catalogue_header
	.type read_catalogue_header,@function
read_catalogue_header:
	test rdi, rdi
	je .L10a2c6
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov rsi, rdi
	cmp qword ptr [rip + vehicles_block_3f4c80], rdi
	jne .L10a2c9
	xor eax, eax
	jmp .L10a2e9
.L10a2c6:
	xor eax, eax
	ret
.L10a2c9:
	mov eax, 1
	cmp qword ptr [rip + vehicles_data_3f4c88], rsi
	je .L10a2e9
	mov eax, 2
	cmp qword ptr [rip + vehicles_block_3f4c90], rsi
	jne .L10a3a9
.L10a2e9:
	imul rax, rax, 112
	lea rcx, [rip + vehicles_block_3f4b30]
	mov r14, qword ptr [rax + rcx + 96]
	test r14, r14
	jne .L10a310
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
.L10a310:
	lea rax, [r14 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L10a3a9
	movabs r15, 140737488289792
	lea rsi, [r14 + 24]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	mov rsi, qword ptr [rip + vehicles_data_3f4c98]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	add r14, 20
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov ecx, dword ptr [rbp - 48]
	mov qword ptr [rbx], r12
	mov qword ptr [rbx + 8], r13
	mov dword ptr [rbx + 16], ecx
	add r12, -65536
	xor eax, eax
	cmp r12, r15
	jae .L10a3ab
	add r13, -65536
	cmp r13, r15
	jae .L10a3ab
	dec ecx
	cmp ecx, 262144
	setb al
	jmp .L10a3ab
.L10a3a9:
	xor eax, eax
.L10a3ab:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size read_catalogue_header, . - read_catalogue_header
.endif

// Looks up a record by name hash in a vehicle catalogue.
.ifndef FROM_C_find_catalogue_record
	.section .text.find_catalogue_record,"ax",@progbits
	.globl find_catalogue_record
	.type find_catalogue_record,@function
find_catalogue_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	test rdi, rdi
	je .L10a5b7
	mov ebx, esi
	mov rsi, rdi
	cmp qword ptr [rip + vehicles_block_3f4c80], rdi
	jne .L10a3ec
	xor eax, eax
	jmp .L10a40c
.L10a3ec:
	mov eax, 1
	cmp qword ptr [rip + vehicles_data_3f4c88], rsi
	je .L10a40c
	mov eax, 2
	cmp qword ptr [rip + vehicles_block_3f4c90], rsi
	jne .L10a5b7
.L10a40c:
	test ebx, ebx
	je .L10a5b7
	imul rax, rax, 112
	lea rcx, [rip + vehicles_block_3f4b30]
	mov qword ptr [rbp - 72], rax
	mov r15, qword ptr [rax + rcx + 96]
	test r15, r15
	jne .L10a43f
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 64]
.L10a43f:
	lea rax, [r15 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L10a5b7
	movabs r13, 140737488289792
	lea rsi, [r15 + 24]
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 64]
	mov rsi, qword ptr [rip + vehicles_data_3f4c98]
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 64]
	lea rsi, [r15 + 20]
	lea rdi, [rbp - 64]
	mov edx, 4
	call memcpy_import
	mov rdx, r13
	mov r13d, dword ptr [rbp - 64]
	mov qword ptr [rbp - 96], r14
	mov qword ptr [rbp - 88], r12
	mov dword ptr [rbp - 80], r13d
	lea rcx, [r14 - 65536]
	xor eax, eax
	cmp rcx, rdx
	jae .L10a5b9
	lea rcx, [r12 - 65536]
	cmp rcx, rdx
	jae .L10a5b9
	lea ecx, [r13 - 1]
	cmp ecx, 262143
	ja .L10a5b9
	mov rdx, qword ptr [rbp - 72]
	lea rsi, [rip + vehicles_block_3f4b30]
	mov rax, qword ptr [rdx + rsi + 24]
	test rax, rax
	je .L10a528
	lea rcx, [rsi + rdx]
	cmp qword ptr [rcx], r15
	jne .L10a528
	cmp qword ptr [rdx + rsi + 8], r14
	jne .L10a528
	cmp dword ptr [rdx + rsi + 16], r13d
	jne .L10a528
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], r12
	mov dword ptr [rbp - 48], r13d
	lea rdi, [rbp - 64]
	jmp .L10a5cc
.L10a528:
	lea rsi, [r15 + 32]
	lea rdi, [rbp - 64]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 64], 1
	jne .L10a55b
	add r15, 33
	lea rdi, [rbp - 64]
	mov edx, 1
	mov rsi, r15
	call memcpy_import
	cmp byte ptr [rbp - 64], 1
	jne .L10a5c8
.L10a55b:
	mov dword ptr [rbp - 72], ebx
	mov rbx, r12
	inc dword ptr [rip + vehicles_int_3f4ca8]
	lea r15, [rbp - 64]
	jmp .L10a579
	nop dword ptr [rax]
.L10a570:
	add r14, 4
	dec r13
	je .L10a5b7
.L10a579:
	mov edx, 4
	mov rdi, r15
	mov rsi, r14
	call memcpy_import
	mov r12d, dword ptr [rbp - 64]
	test r12, r12
	je .L10a570
	lea rsi, [rbx + r12]
	add rsi, 28
	mov edx, 4
	mov rdi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 72]
	cmp dword ptr [rbp - 64], eax
	jne .L10a570
	add rbx, r12
	mov rax, rbx
	jmp .L10a5b9
.L10a5b7:
	xor eax, eax
.L10a5b9:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L10a5c8:
	lea rdi, [rbp - 96]
.L10a5cc:
	mov esi, ebx
	call search_catalogue_index
	jmp .L10a5b9
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_catalogue_record, . - find_catalogue_record
.endif

// Searches a catalogue's sorted index for a hash and returns the record.
.ifndef FROM_C_search_catalogue_index
	.section .text.search_catalogue_index,"ax",@progbits
	.globl search_catalogue_index
	.type search_catalogue_index,@function
search_catalogue_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov dword ptr [rbp - 48], esi
	mov r13d, dword ptr [rdi + 16]
	xor ebx, ebx
	test r13d, r13d
	je .L10a6be
	mov r14, rdi
	lea r12, [rbp - 44]
	jmp .L10a63f
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L10a610:
	mov rcx, qword ptr [r14 + 8]
	lea rsi, [rax + rcx]
	add rsi, 28
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
.L10a62c:
	cmp eax, dword ptr [rbp - 48]
	cmovae r13d, r15d
	lea eax, [r15 + 1]
	cmovb ebx, eax
	cmp ebx, r13d
	jae .L10a66f
.L10a63f:
	mov r15d, r13d
	sub r15d, ebx
	shr r15d
	add r15d, ebx
	lea rsi, [4*r15]
	add rsi, qword ptr [r14]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	test rax, rax
	jne .L10a610
	xor eax, eax
	jmp .L10a62c
.L10a66f:
	cmp ebx, dword ptr [r14 + 16]
	jae .L10a6bc
	mov esi, ebx
	shl rsi, 2
	add rsi, qword ptr [r14]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov ebx, dword ptr [rbp - 44]
	test rbx, rbx
	je .L10a6bc
	mov rax, qword ptr [r14 + 8]
	lea rsi, [rbx + rax]
	add rsi, 28
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	cmp dword ptr [rbp - 44], eax
	jne .L10a6bc
	add rbx, qword ptr [r14 + 8]
	jmp .L10a6be
.L10a6bc:
	xor ebx, ebx
.L10a6be:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size search_catalogue_index, . - search_catalogue_index
.endif

// Checks that a catalogue slot still holds the expected data.
.ifndef FROM_C_is_catalogue_copy_in_place
	.section .text.is_catalogue_copy_in_place,"ax",@progbits
	.globl is_catalogue_copy_in_place
	.type is_catalogue_copy_in_place,@function
is_catalogue_copy_in_place:
	test rdi, rdi
	je .L10a827
	mov rsi, rdi
	cmp qword ptr [rip + vehicles_block_3f4c80], rdi
	jne .L10a6e9
	xor eax, eax
	jmp .L10a709
.L10a6e9:
	mov eax, 1
	cmp qword ptr [rip + vehicles_data_3f4c88], rsi
	je .L10a709
	mov eax, 2
	cmp qword ptr [rip + vehicles_block_3f4c90], rsi
	jne .L10a827
.L10a709:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	imul r14, rax, 112
	lea rax, [rip + vehicles_block_3f4b30]
	mov rbx, qword ptr [r14 + rax + 96]
	test rbx, rbx
	jne .L10a73e
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
.L10a73e:
	lea rax, [rbx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L10a82a
	movabs r13, 140737488289792
	lea rsi, [rbx + 24]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	mov rsi, qword ptr [rip + vehicles_data_3f4c98]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r15, -65536
	add r15, qword ptr [rbp - 48]
	lea rsi, [rbx + 20]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	lea rcx, [r12 - 65536]
	xor eax, eax
	cmp rcx, r13
	jae .L10a82c
	cmp r15, r13
	jae .L10a82c
	mov ecx, dword ptr [rbp - 48]
	lea edx, [rcx - 1]
	cmp edx, 262143
	lea rdx, [rip + vehicles_block_3f4b30]
	ja .L10a82c
	cmp qword ptr [r14 + rdx + 24], 0
	je .L10a7f1
	lea rax, [rdx + r14]
	cmp qword ptr [rax], rbx
	jne .L10a7f1
	cmp qword ptr [r14 + rdx + 8], r12
	jne .L10a7f1
	mov al, 1
	cmp dword ptr [r14 + rdx + 16], ecx
	je .L10a82c
.L10a7f1:
	lea rsi, [rbx + 32]
	lea rdi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 48], 1
	jne .L10a82a
	add rbx, 33
	lea rdi, [rbp - 48]
	mov edx, 1
	mov rsi, rbx
	call memcpy_import
	cmp byte ptr [rbp - 48], 1
	setne al
	jmp .L10a82c
.L10a827:
	xor eax, eax
	ret
.L10a82a:
	xor eax, eax
.L10a82c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size is_catalogue_copy_in_place, . - is_catalogue_copy_in_place
.endif

// Swaps our catalogue copies back in where the game replaced them.
.ifndef FROM_C_reapply_catalogue_copies
	.section .text.reapply_catalogue_copies,"ax",@progbits
	.globl reapply_catalogue_copies
	.type reapply_catalogue_copies,@function
reapply_catalogue_copies:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	lea r12, [rip + vehicles_block_3f4b90]
	lea r13, [rip + vehicles_block_3f4b60]
	xor r14d, r14d
	lea rbx, [rip + vehicles_block_3f4c80]
	lea rdi, [rbp - 48]
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	jmp .L10a896
.L10a875:
	mov rdi, r15
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10a880:
	add r14, 8
	add r12, 112
	add r13, 112
	cmp r14, 24
	je .L10aa09
.L10a896:
	cmp byte ptr [r12 - 63], 0
	je .L10a880
	cmp qword ptr [r12], 0
	jne .L10a880
	mov rsi, qword ptr [r14 + rbx]
	mov edx, 8
	mov r15, rdi
	call memcpy_import
	mov rdx, qword ptr [rbp - 48]
	lea rax, [rdx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L10a875
	lea rsi, [rdx + 24]
	mov qword ptr [rbp - 56], rdx
	mov edx, 8
	mov rdi, r15
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 72], rax
	mov rsi, qword ptr [rip + vehicles_data_3f4c98]
	mov edx, 8
	mov rdi, r15
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
	mov rax, -65536
	add rbx, rax
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rax + 20]
	mov edx, 4
	mov rdi, r15
	call memcpy_import
	mov rdx, qword ptr [rbp - 72]
	lea rax, [rdx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L10a9ed
	mov rax, rcx
	cmp rbx, rcx
	lea rdi, [rbp - 48]
	jae .L10a9fd
	mov eax, dword ptr [rbp - 48]
	lea ecx, [rax - 1]
	cmp ecx, 262143
	lea rbx, [rip + vehicles_block_3f4c80]
	ja .L10a880
	mov rcx, qword ptr [rbp - 56]
	cmp qword ptr [r12 - 96], rcx
	jne .L10a880
	cmp qword ptr [r12 - 88], rdx
	jne .L10a880
	cmp dword ptr [r12 - 80], eax
	jne .L10a880
	lea rsi, [rcx + 32]
	mov edx, 1
	mov r15, rdi
	call memcpy_import
	cmp byte ptr [rbp - 48], 1
	jne .L10a875
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rax + 33]
	mov edx, 1
	mov rdi, r15
	call memcpy_import
	cmp byte ptr [rbp - 48], 1
	mov rdi, r15
	jne .L10a880
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [r12], rax
	mov rax, qword ptr [r14 + rbx]
	mov qword ptr [rax], r13
	inc dword ptr [rip + vehicles_data_3f4ca4]
	mov al, 1
	mov qword ptr [rbp - 64], rax
	jmp .L10a880
.L10a9ed:
	lea rbx, [rip + vehicles_block_3f4c80]
	lea rdi, [rbp - 48]
	jmp .L10a880
.L10a9fd:
	lea rbx, [rip + vehicles_block_3f4c80]
	jmp .L10a880
.L10aa09:
	mov rax, qword ptr [rbp - 64]
	and al, 1
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size reapply_catalogue_copies, . - reapply_catalogue_copies
.endif

// Returns one stored catalogue value.
.ifndef FROM_C_get_catalogue_status_value
	.section .text.get_catalogue_status_value,"ax",@progbits
	.globl get_catalogue_status_value
	.type get_catalogue_status_value,@function
get_catalogue_status_value:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + vehicles_long_3f4ca0]
	mov edx, dword ptr [rip + vehicles_int_3f4ca8]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_catalogue_status_value, . - get_catalogue_status_value
.endif

// Returns whether a slot holds our copy, the game's data or neither.
.ifndef FROM_C_get_catalogue_slot_state
	.section .text.get_catalogue_slot_state,"ax",@progbits
	.globl get_catalogue_slot_state
	.type get_catalogue_slot_state,@function
get_catalogue_slot_state:
	test rdi, rdi
	je .L10aa55
	mov rsi, rdi
	cmp qword ptr [rip + vehicles_block_3f4c80], rdi
	jne .L10aa58
	xor ecx, ecx
	jmp .L10aa76
.L10aa55:
	xor eax, eax
.L10aa57:
	ret
.L10aa58:
	mov ecx, 1
	cmp qword ptr [rip + vehicles_data_3f4c88], rsi
	je .L10aa76
	xor eax, eax
	mov ecx, 2
	cmp qword ptr [rip + vehicles_block_3f4c90], rsi
	jne .L10aa57
.L10aa76:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	imul rax, rcx, 112
	lea rcx, [rip + vehicles_block_3f4b30]
	mov rbx, qword ptr [rax + rcx + 96]
	test rbx, rbx
	jne .L10aaa6
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 24]
.L10aaa6:
	lea rcx, [rbx - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L10aaf9
	lea rsi, [rbx + 32]
	lea rdi, [rbp - 9]
	mov edx, 1
	call memcpy_import
	mov eax, 3
	cmp byte ptr [rbp - 9], 1
	jne .L10aaf9
	add rbx, 33
	lea rdi, [rbp - 10]
	mov edx, 1
	mov rsi, rbx
	call memcpy_import
	xor eax, eax
	cmp byte ptr [rbp - 10], 1
	sete al
	inc eax
.L10aaf9:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_catalogue_slot_state, . - get_catalogue_slot_state
.endif

// Creates a vehicle through the script function and holds a reference to it.
.ifndef FROM_C_create_vehicle_object
	.section .text.create_vehicle_object,"ax",@progbits
	.globl create_vehicle_object
	.type create_vehicle_object,@function
create_vehicle_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov rbx, rdx
	mov r15, rsi
	mov r12, rdi
	movss dword ptr [rbp - 48], xmm0
	movabs rdi, -5665466559949570158
	mov rsi, rdx
	call begin_object_creation
	test eax, eax
	je .L10e9b2
	mov r14d, eax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	lea r13, [rbp - 112]
	lea rdi, [rbp - 128]
	mov qword ptr [rbp - 160], r12
	movabs rax, -4294967296
	mov qword ptr [rbp - 136], rax
	mov edx, 12
	mov rsi, r15
	call memcpy_import
	lea rsi, [rbp - 48]
	mov edx, 4
	mov rdi, r13
	call memcpy_import
	mov qword ptr [rbp - 104], 65792
	mov dword ptr [rbp - 44], 3212836864
	lea rdi, [rbp - 76]
	lea rsi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov eax, r14d
	mov qword ptr [rbp - 56], rax
	movabs rdi, -1629013160384071757
	call begin_native_call_context
	mov rdi, qword ptr [rbp - 160]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 152]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 144]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 136]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 128]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 120]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 112]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 104]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 96]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 88]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 80]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 72]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 64]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 56]
	call add_native_call_argument
	call run_prepared_native_handler
	mov rdi, qword ptr [rax]
	mov rsi, rbx
	call finish_object_creation
	jmp .L10e9b4
.L10e9b2:
	xor eax, eax
.L10e9b4:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size create_vehicle_object, . - create_vehicle_object
.endif

// From a hooked script call records a vehicle placed with a near-zero vector.
.ifndef FROM_C_record_still_vehicle
	.section .text.record_still_vehicle,"ax",@progbits
	.globl record_still_vehicle
	.type record_still_vehicle,@function
record_still_vehicle:
	movabs rax, -7968786865830083452
	cmp rdi, rax
	jne .L11dc87
	cmp rdx, 4
	jb .L11dc87
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rsi
	add rsi, 16
	lea rdi, [rbp - 20]
	mov edx, 12
	call memcpy_import
	movss xmm0, dword ptr [rbp - 20]
	movss xmm1, dword ptr [rbp - 16]
	mulss xmm1, xmm1
	mulss xmm0, xmm0
	addss xmm0, xmm1
	movss xmm1, dword ptr [rbp - 12]
	mulss xmm1, xmm1
	addss xmm1, xmm0
	movss xmm0, dword ptr [rip + int_16c7d8]
	ucomiss xmm0, xmm1
	ja .L11dc81
	call get_elapsed_milliseconds
	movsxd rcx, dword ptr [rip + vehicles_int_488740]
	test rcx, rcx
	jle .L11dc46
	mov edx, ecx
	mov rsi, qword ptr [rbx]
	lea rdi, [8*rdx]
	lea r8, [rdi + 4*rdi]
	xor edi, edi
	lea r9, [rip + vehicles_data_488750]
	jmp .L11dc29
	.byte 0x0f,0x1f,0x40,0x00
.L11dc20:
	add rdi, 40
	cmp r8, rdi
	je .L11dc41
.L11dc29:
	cmp qword ptr [rdi + r9], rsi
	jne .L11dc20
	mov r10, qword ptr [rdi + r9 + 8]
	cmp r10, qword ptr [rbx + 8]
	jne .L11dc20
	mov dword ptr [rdi + r9 + 32], eax
	jmp .L11dc81
.L11dc41:
	cmp edx, 31
	jg .L11dc81
.L11dc46:
	lea edx, [rcx + 1]
	mov dword ptr [rip + vehicles_int_488740], edx
	lea rcx, [rcx + 4*rcx]
	lea rdx, [rip + vehicles_data_488750]
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [rdx + 8*rcx], xmm0
	mov qword ptr [rdx + 8*rcx + 16], 0
	mov dword ptr [rdx + 8*rcx + 24], 0
	mov dword ptr [rdx + 8*rcx + 28], eax
	mov dword ptr [rdx + 8*rcx + 32], eax
	mov word ptr [rdx + 8*rcx + 36], 0
.L11dc81:
	add rsp, 24
	pop rbx
	pop rbp
.L11dc87:
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size record_still_vehicle, . - record_still_vehicle
.endif

// Logs recorded vehicles that started moving or still stand with physics on.
.ifndef FROM_C_check_still_vehicles
	.section .text.check_still_vehicles,"ax",@progbits
	.globl check_still_vehicles
	.type check_still_vehicles,@function
check_still_vehicles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	call get_elapsed_milliseconds
	cmp dword ptr [rip + vehicles_int_488740], 0
	jle .L11dfa1
	mov ebx, eax
	lea r13, [rip + vehicles_data_488750]
	xor r12d, r12d
	jmp .L11dd0b
.L11dcc1:
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax], 0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11dcd0:
	movsxd rax, dword ptr [rip + vehicles_int_488740]
	dec rax
	mov dword ptr [rip + vehicles_int_488740], eax
	lea rcx, [rax + 4*rax]
	mov rdx, qword ptr [r13 + 8*rcx + 32]
	mov qword ptr [r14 + 32], rdx
	movups xmm0, xmmword ptr [r13 + 8*rcx]
	movups xmm1, xmmword ptr [r13 + 8*rcx + 16]
	movups xmmword ptr [r14 + 16], xmm1
	movups xmmword ptr [r14], xmm0
	cmp r12d, eax
	jge .L11dfa1
.L11dd0b:
	movsxd rax, r12d
	lea r15, [rax + 4*rax]
	lea r14, [8*r15]
	add r14, r13
	mov eax, ebx
	sub eax, dword ptr [r13 + 8*r15 + 32]
	cmp eax, 1500
	ja .L11dcd0
	movabs rdi, -3318896154311907052
	call begin_native_call_context
	mov rdi, qword ptr [r14]
	call add_native_call_argument
	mov rdi, qword ptr [r14 + 8]
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L11dcd0
	cmp byte ptr [rax], 0
	je .L11dcd0
	cmp byte ptr [r13 + 8*r15 + 37], 0
	je .L11de5e
	mov eax, ebx
	sub eax, dword ptr [r13 + 8*r15 + 28]
	cmp eax, 200
	jb .L11df8f
	movabs rdi, 7810943464322015481
	call begin_native_call_context
	mov rdi, qword ptr [r14]
	call add_native_call_argument
	mov rdi, qword ptr [r14 + 8]
	call add_native_call_argument
	xor edi, edi
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L11df8f
	mov edx, 12
	lea rdi, [rbp - 60]
	mov rsi, rax
	call memcpy_import
	movss xmm0, dword ptr [rbp - 60]
	movss xmm1, dword ptr [rbp - 56]
	subss xmm0, dword ptr [r13 + 8*r15 + 16]
	mulss xmm0, xmm0
	addss xmm0, dword ptr [rip + int_16c598]
	subss xmm1, dword ptr [r13 + 8*r15 + 20]
	mulss xmm1, xmm1
	addss xmm1, xmm0
	movss xmm0, dword ptr [rbp - 52]
	subss xmm0, dword ptr [r13 + 8*r15 + 24]
	mulss xmm0, xmm0
	addss xmm0, xmm1
	ucomiss xmm0, dword ptr [rip + vehicles_int_16c90c]
	movzx eax, byte ptr [r13 + 8*r15 + 36]
	jbe .L11defd
	test al, al
	je .L11dcd0
	mov eax, dword ptr [rip + vehicles_int_488c50]
	cmp eax, 19
	jg .L11dcd0
	inc eax
	mov dword ptr [rip + vehicles_int_488c50], eax
	mov rcx, qword ptr [r14 + 8]
	mov esi, 96
	lea r15, [rbp - 160]
	mov rdi, r15
	lea rdx, [rip + aVehiclesLlxS]
	lea r8, [rip + aStoodStillAndM]
	jmp .L11df39
.L11de5e:
	lea rax, [8*r15 + 37]
	add rax, r13
	mov qword ptr [rbp - 48], rax
	movabs rdi, -6903152143299603189
	call begin_native_call_context
	mov rdi, qword ptr [r14]
	call add_native_call_argument
	mov rdi, qword ptr [r14 + 8]
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L11dcc1
	cmp byte ptr [rax], 0
	je .L11dcc1
	movabs rdi, 7810943464322015481
	call begin_native_call_context
	mov rdi, qword ptr [r14]
	call add_native_call_argument
	mov rdi, qword ptr [r14 + 8]
	call add_native_call_argument
	xor edi, edi
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L11dcc1
	lea rdi, [8*r15 + 16]
	add rdi, r13
	mov edx, 12
	mov rsi, rax
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax], 1
	jmp .L11df8f
.L11defd:
	test al, al
	je .L11df4d
	mov eax, dword ptr [rip + vehicles_int_488c50]
	cmp eax, 19
	jg .L11dcd0
	inc eax
	mov dword ptr [rip + vehicles_int_488c50], eax
	mov rcx, qword ptr [r14 + 8]
	mov esi, 96
	lea r15, [rbp - 160]
	mov rdi, r15
	lea rdx, [rip + aVehiclesLlxS]
	lea r8, [rip + aStillStandsWit]
.L11df39:
	xor eax, eax
	call measure_text_length_import
	mov rdi, r15
	call write_log_line
	jmp .L11dcd0
.L11df4d:
	lea r15, [8*r15 + 28]
	add r15, r13
	movabs rdi, 2758100720042977400
	call begin_native_call_context
	mov rdi, qword ptr [r14]
	call add_native_call_argument
	mov rdi, qword ptr [r14 + 8]
	call add_native_call_argument
	mov edi, 1
	call add_native_call_argument
	call run_prepared_native_handler
	mov byte ptr [r15 + 8], 1
	mov dword ptr [r15], ebx
.L11df8f:
	inc r12d
	mov eax, dword ptr [rip + vehicles_int_488740]
	cmp r12d, eax
	jl .L11dd0b
.L11dfa1:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size check_still_vehicles, . - check_still_vehicles
.endif

// Rearranges the found addresses and sets the catalogue slots.
.ifndef FROM_C_apply_catalogue_addresses
	.section .text.apply_catalogue_addresses,"ax",@progbits
	.globl apply_catalogue_addresses
	.type apply_catalogue_addresses,@function
apply_catalogue_addresses:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rdi, [rip + long_4891f0]
	mov edx, 136
	mov rsi, rbx
	call memcpy_import
	movups xmm0, xmmword ptr [rbx + 72]
	movaps xmmword ptr [rbp - 48], xmm0
	movdqu xmm0, xmmword ptr [rbx + 88]
	pshufd xmm0, xmm0, 78
	movdqa xmmword ptr [rbp - 32], xmm0
	lea rdi, [rbp - 48]
	call set_catalogue_slots
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size apply_catalogue_addresses, . - apply_catalogue_addresses
.endif

// Writes the parts fitted to a vehicle into records.
.ifndef FROM_C_list_vehicle_parts
	.section .text.list_vehicle_parts,"ax",@progbits
	.globl list_vehicle_parts
	.type list_vehicle_parts,@function
list_vehicle_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	xor r14d, r14d
	test edi, edi
	je .L11f171
	mov rax, qword ptr [rip + vehicles_long_489200]
	test rax, rax
	je .L11f171
	mov rbx, rdx
	mov r13, rsi
	mov r15d, ecx
	call rax
	mov r14, rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .L11f16e
	lea rsi, [r14 + 772]
	lea rdi, [rbp - 64]
	mov edx, 4
	call memcpy_import
	mov r12d, dword ptr [rbp - 64]
	lea rsi, [r14 + 776]
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	cmp r12d, 1024
	ja .L11f16e
	mov rdx, qword ptr [rbp - 64]
	test r12d, r12d
	je .L11f183
	movabs rax, 140737488289792
	lea rcx, [rdx - 65536]
	cmp rcx, rax
	jb .L11f183
.L11f16e:
	xor r14d, r14d
.L11f171:
	mov eax, r14d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11f183:
	mov qword ptr [rbp - 72], rdx
	add r14, 736
	lea rdi, [rbp - 64]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [r13], eax
	mov dword ptr [r13 + 4], r12d
	cmp r12d, r15d
	cmovb r15d, r12d
	mov r14b, 1
	test r15d, r15d
	je .L11f171
	mov eax, r15d
	shl rax, 3
	mov qword ptr [rbp - 80], rax
	xor r12d, r12d
	lea r15, [rbp - 64]
	mov r13, qword ptr [rbp - 72]
	nop
.L11f1d0:
	mov esi, r12d
	and esi, -8
	add rsi, r13
	mov edx, 8
	mov rdi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r15
	call read_part_record_header
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 16], rax
	movups xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rbx], xmm0
	add r12, 8
	add rbx, 24
	cmp qword ptr [rbp - 80], r12
	jne .L11f1d0
	jmp .L11f171
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size list_vehicle_parts, . - list_vehicle_parts
.endif

// Returns the part of a vehicle in a given slot hash.
.ifndef FROM_C_find_vehicle_part_in_slot
	.section .text.find_vehicle_part_in_slot,"ax",@progbits
	.globl find_vehicle_part_in_slot
	.type find_vehicle_part_in_slot,@function
find_vehicle_part_in_slot:
	xor eax, eax
	test esi, esi
	je .L11f308
	test edi, edi
	je .L11f308
	mov rcx, qword ptr [rip + vehicles_long_489200]
	test rcx, rcx
	je .L11f308
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov ebx, esi
	call rcx
	lea rcx, [rax - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .L11f2fa
	lea rsi, [rax + 772]
	lea rdi, [rbp - 56]
	mov edx, 4
	mov r14, rax
	call memcpy_import
	mov r12d, dword ptr [rbp - 56]
	add r14, 776
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	lea eax, [r12 - 1]
	cmp eax, 1023
	ja .L11f2fa
	movabs rax, 140737488289792
	mov r14, qword ptr [rbp - 56]
	lea rcx, [r14 - 65536]
	cmp rcx, rax
	jae .L11f2fa
	lea r15, [rbp - 56]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L11f2d0:
	mov edx, 8
	mov rdi, r15
	mov rsi, r14
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r15
	call read_part_record_header
	cmp dword ptr [rbp - 52], ebx
	je .L11f309
	add r14, 8
	dec r12
	jne .L11f2d0
.L11f2fa:
	xor eax, eax
.L11f2fc:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L11f308:
	ret
.L11f309:
	mov eax, dword ptr [rbp - 56]
	jmp .L11f2fc
	.byte 0x66,0x90
	.size find_vehicle_part_in_slot, . - find_vehicle_part_in_slot
.endif

// Looks up a part and calls the game's add function with it.
.ifndef FROM_C_fit_vehicle_part
	.section .text.fit_vehicle_part,"ax",@progbits
	.globl fit_vehicle_part
	.type fit_vehicle_part,@function
fit_vehicle_part:
	cmp qword ptr [rip + vehicles_long_489228], 0
	je .L11f408
	xor eax, eax
	test edi, edi
	je .L11f40a
	mov r8, qword ptr [rip + vehicles_long_489200]
	test r8, r8
	je .L11f40a
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15d, esi
	mov r12d, ecx
	mov ebx, edx
	call r8
	mov r14, rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .L11f40b
	lea rsi, [r14 + 772]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r13d, dword ptr [rbp - 48]
	lea rsi, [r14 + 776]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	cmp r13d, 1024
	ja .L11f40b
	test r13d, r13d
	je .L11f3c3
	movabs rax, 140737488289792
	mov rcx, qword ptr [rbp - 56]
	add rcx, -65536
	cmp rcx, rax
	jae .L11f40b
.L11f3c3:
	mov rdi, qword ptr [rip + vehicles_long_489238]
	mov esi, r15d
	call find_catalogue_record
	test rax, rax
	je .L11f40b
	mov r15, rax
	lea rsi, [rax + 25]
	lea rdi, [rbp - 41]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 41], 1
	jne .L11f40b
	movzx ecx, r12b
	mov rdi, r14
	mov rsi, r15
	mov edx, ebx
	call qword ptr [rip + vehicles_long_489228]
	mov al, 1
	jmp .L11f40d
.L11f408:
	xor eax, eax
.L11f40a:
	ret
.L11f40b:
	xor eax, eax
.L11f40d:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size fit_vehicle_part, . - fit_vehicle_part
.endif

// Checks the arguments and forwards to part removal.
.ifndef FROM_C_remove_slot_part_checked
	.section .text.remove_slot_part_checked,"ax",@progbits
	.globl remove_slot_part_checked
	.type remove_slot_part_checked,@function
remove_slot_part_checked:
	cmp qword ptr [rip + vehicles_long_489230], 0
	je inside_11f50e
	xor eax, eax
	test edi, edi
	je inside_11f510
	mov rcx, qword ptr [rip + vehicles_long_489200]
	test rcx, rcx
	je inside_11f510
	.size remove_slot_part_checked, . - remove_slot_part_checked
.endif

// Calls the game's removal function for a slot after checking the catalogue.
.ifndef FROM_C_remove_vehicle_slot_part
	.section .text.remove_vehicle_slot_part,"ax",@progbits
	.globl remove_vehicle_slot_part
	.type remove_vehicle_slot_part,@function
remove_vehicle_slot_part:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r14d, esi
	mov ebx, edx
	call rcx
	mov r15, rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .L11f511
	lea rsi, [r15 + 772]
	lea rdi, [rbp - 40]
	mov edx, 4
	call memcpy_import
	mov r12d, dword ptr [rbp - 40]
	lea rsi, [r15 + 776]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	cmp r12d, 1024
	ja .L11f511
	test r12d, r12d
	je .L11f4cd
	movabs rax, 140737488289792
	mov rcx, qword ptr [rbp - 48]
	add rcx, -65536
	cmp rcx, rax
	jae .L11f511
.L11f4cd:
	mov rdi, qword ptr [rip + vehicles_long_489238]
	mov esi, r14d
	call find_catalogue_record
	test rax, rax
	je .L11f511
	add rax, 25
	lea rdi, [rbp - 33]
	mov edx, 1
	mov rsi, rax
	call memcpy_import
	cmp byte ptr [rbp - 33], 1
	jne .L11f511
	mov rdi, r15
	mov esi, r14d
	mov edx, ebx
	call qword ptr [rip + vehicles_long_489230]
	mov al, 1
	jmp .L11f513
	.globl inside_11f50e
inside_11f50e:
	xor eax, eax
	.globl inside_11f510
inside_11f510:
	ret
.L11f511:
	xor eax, eax
.L11f513:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_vehicle_slot_part, . - remove_vehicle_slot_part
.endif

// Fits a part to a vehicle, first handling parts that conflict.
.ifndef FROM_C_add_vehicle_part
	.section .text.add_vehicle_part,"ax",@progbits
	.globl add_vehicle_part
	.type add_vehicle_part,@function
add_vehicle_part:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 9256
	cmp qword ptr [rip + vehicles_long_489228], 0
	je .L11f5d3
	xor ebx, ebx
	test edi, edi
	je .L11f5d5
	mov rax, qword ptr [rip + vehicles_long_489200]
	test rax, rax
	je .L11f5d5
	mov ebx, esi
	call rax
	mov r14, rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .L11f5d3
	lea rsi, [r14 + 772]
	lea rdi, [rbp - 9296]
	mov edx, 4
	call memcpy_import
	mov r13d, dword ptr [rbp - 9296]
	lea rsi, [r14 + 776]
	lea rdi, [rbp - 9296]
	mov edx, 8
	call memcpy_import
	cmp r13, 1024
	ja .L11f5d3
	movabs rcx, 140737488289792
	mov r15, qword ptr [rbp - 9296]
	test r13, r13
	je .L11f5e9
	lea rax, [r15 - 65536]
	cmp rax, rcx
	jb .L11f5e9
.L11f5d3:
	xor ebx, ebx
.L11f5d5:
	mov eax, ebx
	add rsp, 9256
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11f5e9:
	mov rdi, qword ptr [rip + vehicles_long_489238]
	mov esi, ebx
	call find_catalogue_record
	xor ebx, ebx
	test rax, rax
	je .L11f5d5
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 64], rax
	mov rsi, rax
	add rsi, 25
	lea rdi, [rbp - 9296]
	mov edx, 1
	call memcpy_import
	movzx eax, byte ptr [rbp - 9296]
	mov byte ptr [rbp - 41], al
	mov dword ptr [rbp - 80], 0
	test r13, r13
	je .L11f6d5
	xor ebx, ebx
	xor r14d, r14d
	jmp .L11f652
.L11f63f:
	mov r14d, 1024
.L11f645:
	add r15, 8
	dec r13
	je .L11f6d5
.L11f652:
	mov edx, 8
	lea rdi, [rbp - 56]
	mov rsi, r15
	call memcpy_import
	mov r12, qword ptr [rbp - 56]
	lea rax, [r12 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L11f645
	cmp r14d, 1024
	je .L11f63f
	add r12, 25
	mov edx, 1
	lea rdi, [rbp - 56]
	mov rsi, r12
	call memcpy_import
	cmp byte ptr [rbp - 56], 1
	je .L11f645
	mov eax, r14d
	mov qword ptr [rbp + 8*rax - 9296], r12
	movzx ecx, byte ptr [r12]
	mov byte ptr [rbp + rax - 1104], cl
	mov eax, dword ptr [rbp - 80]
	lea ebx, [rax + 1]
	mov dword ptr [rbp - 80], ebx
	mov rax, qword ptr [rbp + 8*rax - 9296]
	mov byte ptr [rax], 1
	mov r14d, ebx
	jmp .L11f645
.L11f6d5:
	xor ecx, ecx
	cmp byte ptr [rbp - 41], 1
	sete cl
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 64]
	xor edx, edx
	call qword ptr [rip + vehicles_long_489228]
	test ebx, ebx
	je .L11f7d6
	mov eax, ebx
	mov ecx, ebx
	and ecx, 3
	je .L11f71f
	nop
.L11f700:
	dec rax
	mov dword ptr [rbp - 80], eax
	mov edx, eax
	movzx esi, byte ptr [rbp + rdx - 1104]
	mov rdx, qword ptr [rbp + 8*rdx - 9296]
	mov byte ptr [rdx], sil
	dec ecx
	jne .L11f700
.L11f71f:
	cmp ebx, 4
	jb .L11f7d6
	lea ecx, [rax - 4]
	lea edx, [rax - 3]
	lea esi, [rax - 2]
	lea edi, [rax - 1]
	xor r8d, r8d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11f740:
	lea r9d, [rax + r8]
	dec r9d
	lea r10d, [rdi + r8]
	mov dword ptr [rbp - 80], r10d
	movzx r10d, byte ptr [rbp + r9 - 1104]
	mov r9, qword ptr [rbp + 8*r9 - 9296]
	mov byte ptr [r9], r10b
	lea r9d, [rax + r8 - 2]
	lea r10d, [rsi + r8]
	mov dword ptr [rbp - 80], r10d
	movzx r10d, byte ptr [rbp + r9 - 1104]
	mov r9, qword ptr [rbp + 8*r9 - 9296]
	mov byte ptr [r9], r10b
	lea r9d, [rax + r8 - 3]
	lea r10d, [rdx + r8]
	mov dword ptr [rbp - 80], r10d
	movzx r10d, byte ptr [rbp + r9 - 1104]
	mov r9, qword ptr [rbp + 8*r9 - 9296]
	mov byte ptr [r9], r10b
	lea r9d, [rax + r8 - 4]
	lea r10d, [rcx + r8]
	mov dword ptr [rbp - 80], r10d
	movzx r10d, byte ptr [rbp + r9 - 1104]
	mov r9, qword ptr [rbp + 8*r9 - 9296]
	mov byte ptr [r9], r10b
	add r8, -4
	mov r9d, eax
	add r9d, r8d
	jne .L11f740
.L11f7d6:
	mov bl, 1
	jmp .L11f5d5
	nop dword ptr [rax]
	.size add_vehicle_part, . - add_vehicle_part
.endif

// Removes a part from a vehicle with a temporary flag change.
.ifndef FROM_C_remove_vehicle_part
	.section .text.remove_vehicle_part,"ax",@progbits
	.globl remove_vehicle_part
	.type remove_vehicle_part,@function
remove_vehicle_part:
	cmp qword ptr [rip + vehicles_long_489230], 0
	je .L11f8d4
	xor eax, eax
	test edi, edi
	je .L11f8d6
	mov rcx, qword ptr [rip + vehicles_long_489200]
	test rcx, rcx
	je .L11f8d6
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov ebx, esi
	call rcx
	mov r14, rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .L11f8d7
	lea rsi, [r14 + 772]
	lea rdi, [rbp - 40]
	mov edx, 4
	call memcpy_import
	mov r15d, dword ptr [rbp - 40]
	lea rsi, [r14 + 776]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	cmp r15d, 1024
	ja .L11f8d7
	movabs r12, 140737488289792
	test r15d, r15d
	je .L11f889
	mov rax, qword ptr [rbp - 48]
	add rax, -65536
	cmp rax, r12
	jae .L11f8d7
.L11f889:
	mov rdi, qword ptr [rip + vehicles_long_489238]
	mov esi, ebx
	call find_catalogue_record
	test rax, rax
	je .L11f8d7
	mov r15, rax
	add rax, -65536
	cmp rax, r12
	jae .L11f8c5
	add r15, 25
	lea rdi, [rbp - 33]
	mov edx, 1
	mov rsi, r15
	call memcpy_import
	cmp byte ptr [rbp - 33], 1
	jne .L11f8e6
.L11f8c5:
	mov rdi, r14
	mov esi, ebx
	xor edx, edx
	call qword ptr [rip + vehicles_long_489230]
	jmp .L11f8fe
.L11f8d4:
	xor eax, eax
.L11f8d6:
	ret
.L11f8d7:
	xor eax, eax
.L11f8d9:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L11f8e6:
	movzx r12d, byte ptr [r15]
	mov byte ptr [r15], 1
	mov rdi, r14
	mov esi, ebx
	xor edx, edx
	call qword ptr [rip + vehicles_long_489230]
	mov byte ptr [r15], r12b
.L11f8fe:
	mov al, 1
	jmp .L11f8d9
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size remove_vehicle_part, . - remove_vehicle_part
.endif

// Tells whether a part fits a vehicle by comparing the catalogue lists.
.ifndef FROM_C_does_vehicle_mod_fit
	.section .text.does_vehicle_mod_fit,"ax",@progbits
	.globl does_vehicle_mod_fit
	.type does_vehicle_mod_fit,@function
does_vehicle_mod_fit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov ebx, edi
	mov dword ptr [rbp - 80], esi
	mov rdi, qword ptr [rip + vehicles_long_489238]
	call find_catalogue_record
	test rax, rax
	je .L11f958
	lea rsi, [rax + 25]
	lea rdi, [rbp - 72]
	mov edx, 1
	mov r14, rax
	call memcpy_import
	xor esi, esi
	cmp byte ptr [rbp - 72], 1
	cmove rsi, r14
	jmp .L11f95a
.L11f958:
	xor esi, esi
.L11f95a:
	lea rdi, [rbp - 72]
	call read_part_record_header
	mov eax, dword ptr [rbp - 68]
	mov dword ptr [rbp - 76], eax
	test eax, eax
	je .L11fa1e
	mov edi, ebx
	call find_vehicle_kit_record
	test rax, rax
	je .L11fa1e
	mov r14, rax
	mov byte ptr [rbp - 41], 0
	lea rax, [rbp - 41]
	mov qword ptr [rbp - 104], rax
	lea rax, [rbp - 76]
	mov qword ptr [rbp - 96], rax
	lea rax, [rbp - 80]
	mov qword ptr [rbp - 88], rax
	lea rsi, [r14 + 80]
	lea rdi, [rbp - 72]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 112], r14
	lea rsi, [r14 + 76]
	lea rdi, [rbp - 72]
	mov edx, 4
	call memcpy_import
	mov esi, dword ptr [rbp - 72]
	cmp rsi, 4097
	setae cl
	movabs rax, -140737488355328
	lea rdx, [rbx + rax]
	or rax, 65536
	cmp rdx, rax
	setb al
	or al, cl
	mov ecx, 0
	cmove rcx, rbx
	mov qword ptr [rbp - 120], rcx
	mov qword ptr [rbp - 128], rsi
	test rsi, rsi
	je .L11fbb9
	test al, al
	jne .L11fbb9
	xor ebx, ebx
	jmp .L11fabd
.L11fa1e:
	xor eax, eax
	jmp .L11fc40
.L11fa25:
	lea rsi, [r15 + 48]
	mov edx, 8
	lea r12, [rbp - 72]
	mov rdi, r12
	call memcpy_import
	mov r14, qword ptr [rbp - 72]
	add r15, 44
	mov edx, 4
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 72]
	lea rcx, [r14 - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	setb cl
	cmp eax, 4097
	setb dl
	test cl, dl
	mov ecx, 0
	cmove r14, rcx
	cmove eax, ecx
	mov qword ptr [rbp - 72], r14
	mov dword ptr [rbp - 64], eax
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rsp + 16], rax
	movups xmm0, xmmword ptr [rbp - 104]
	movups xmmword ptr [rsp], xmm0
	mov rdi, r12
	call check_part_in_kit
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11fab0:
	inc rbx
	cmp rbx, qword ptr [rbp - 128]
	je .L11fbb9
.L11fabd:
	lea esi, [8*rbx]
	add rsi, qword ptr [rbp - 120]
	mov edx, 8
	lea rdi, [rbp - 72]
	call memcpy_import
	mov r15, qword ptr [rbp - 72]
	lea rax, [r15 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L11fab0
	lea rsi, [r15 + 16]
	mov edx, 8
	lea rdi, [rbp - 72]
	call memcpy_import
	mov r13, qword ptr [rbp - 72]
	lea rax, [r13 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L11fab0
	lea rsi, [r13 + 24]
	mov edx, 8
	lea r14, [rbp - 72]
	mov rdi, r14
	call memcpy_import
	mov r12, qword ptr [rbp - 72]
	add r13, 20
	mov edx, 4
	mov rdi, r14
	mov rsi, r13
	call memcpy_import
	mov r13d, dword ptr [rbp - 72]
	cmp r13, 4097
	setb al
	lea rcx, [r12 - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	setb cl
	test cl, al
	mov eax, 0
	cmove r12, rax
	je .L11fab0
	test r13, r13
	je .L11fab0
	mov r14d, dword ptr [rbp - 76]
	nop dword ptr [rax]
.L11fb90:
	mov edx, 4
	lea rdi, [rbp - 72]
	mov rsi, r12
	call memcpy_import
	cmp dword ptr [rbp - 72], r14d
	je .L11fa25
	add r12, 4
	dec r13
	jne .L11fb90
	jmp .L11fab0
.L11fbb9:
	mov r14, qword ptr [rbp - 112]
	lea rsi, [r14 + 96]
	lea rdi, [rbp - 72]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 72]
	add r14, 92
	lea rdi, [rbp - 72]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 72]
	lea rcx, [rbx - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	setb cl
	cmp eax, 4097
	setb dl
	test cl, dl
	mov ecx, 0
	cmove rbx, rcx
	cmovne ecx, eax
	mov qword ptr [rbp - 72], rbx
	mov dword ptr [rbp - 64], ecx
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rsp + 16], rax
	movups xmm0, xmmword ptr [rbp - 104]
	movups xmmword ptr [rsp], xmm0
	lea rdi, [rbp - 72]
	call check_part_in_kit
	cmp byte ptr [rbp - 41], 0
	setne al
.L11fc40:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size does_vehicle_mod_fit, . - does_vehicle_mod_fit
.endif

// Reads a catalogue record's id, list and type into a small structure.
.ifndef FROM_C_read_part_record_header
	.section .text.read_part_record_header,"ax",@progbits
	.globl read_part_record_header
	.type read_part_record_header,@function
read_part_record_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rdi
	lea rax, [rsi - 65536]
	shr rax, 16
	cmp rax, 2147483647
	jae .L11fcf1
	mov r14, rsi
	movabs r12, 140737488289792
	add rsi, 16
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rsi, [r14 + 28]
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	lea rcx, [r15 - 65536]
	xor eax, eax
	cmp rcx, r12
	jae .L11fccc
	lea rsi, [r15 + 12]
	lea rdi, [rbp - 40]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 40]
.L11fccc:
	mov dword ptr [rbx + 4], eax
	mov qword ptr [rbx + 8], r15
	add r14, 25
	lea rdi, [rbp - 33]
	mov edx, 1
	mov rsi, r14
	call memcpy_import
	movzx eax, byte ptr [rbp - 33]
	mov byte ptr [rbx + 16], al
	jmp .L11fcff
.L11fcf1:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
.L11fcff:
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size read_part_record_header, . - read_part_record_header
.endif

// Finds the catalogue record listing what a vehicle can take.
.ifndef FROM_C_find_vehicle_kit_record
	.section .text.find_vehicle_kit_record,"ax",@progbits
	.globl find_vehicle_kit_record
	.type find_vehicle_kit_record,@function
find_vehicle_kit_record:
	xor eax, eax
	test edi, edi
	je .L11fe00
	mov rcx, qword ptr [rip + vehicles_long_489200]
	test rcx, rcx
	je .L11fe00
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	call rcx
	mov rbx, rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .L11fdf6
	lea rsi, [rbx + 772]
	lea rdi, [rbp - 24]
	mov edx, 4
	call memcpy_import
	mov r14d, dword ptr [rbp - 24]
	lea rsi, [rbx + 776]
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	cmp r14d, 1024
	ja .L11fdf6
	test r14d, r14d
	je .L11fda6
	movabs rax, 140737488289792
	mov rcx, qword ptr [rbp - 24]
	add rcx, -65536
	cmp rcx, rax
	jae .L11fdf6
.L11fda6:
	mov r14, qword ptr [rip + vehicles_long_489240]
	add rbx, 736
	lea rdi, [rbp - 24]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	mov esi, dword ptr [rbp - 24]
	mov rdi, r14
	call find_catalogue_record
	test rax, rax
	je .L11fdf6
	lea rsi, [rax + 25]
	lea rdi, [rbp - 24]
	mov edx, 1
	mov rbx, rax
	call memcpy_import
	xor eax, eax
	cmp byte ptr [rbp - 24], 1
	cmove rax, rbx
	jmp .L11fdf8
.L11fdf6:
	xor eax, eax
.L11fdf8:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.L11fe00:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_vehicle_kit_record, . - find_vehicle_kit_record
.endif

// Walks a kit's groups looking for a given part.
.ifndef FROM_C_check_part_in_kit
	.section .text.check_part_in_kit,"ax",@progbits
	.globl check_part_in_kit
	.type check_part_in_kit,@function
check_part_in_kit:
	cmp dword ptr [rdi + 8], 0
	je .L12004f
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rax, [rbp + 16]
	movabs r12, 140737488289792
	mov r13, qword ptr [rax]
	mov rcx, qword ptr [rax + 8]
	mov qword ptr [rbp - 64], rcx
	mov rax, qword ptr [rax + 16]
	mov qword ptr [rbp - 56], rax
	xor r14d, r14d
	lea rdi, [rbp - 48]
	mov qword ptr [rbp - 80], rbx
	mov qword ptr [rbp - 72], r13
	jmp .L11fe8b
.L11fe60:
	mov al, 1
.L11fe62:
	mov r13, qword ptr [rbp - 72]
	mov byte ptr [r13], al
	mov rbx, qword ptr [rbp - 80]
	movabs r12, 140737488289792
.L11fe78:
	inc r14
	mov eax, dword ptr [rbx + 8]
	cmp r14, rax
	lea rdi, [rbp - 48]
	jae .L120041
.L11fe8b:
	lea esi, [8*r14]
	add rsi, qword ptr [rbx]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rax, [r15 - 65536]
	cmp rax, r12
	jae .L11fe78
	cmp byte ptr [r13], 0
	jne .L11fe60
	add r15, 16
	mov edx, 8
	lea rbx, [rbp - 48]
	mov rdi, rbx
	mov rsi, r15
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	lea rax, [r13 - 65536]
	cmp rax, r12
	jae .L12003a
	lea rsi, [r13 + 24]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	add r13, 20
	mov edx, 4
	mov rdi, rbx
	mov rsi, r13
	call memcpy_import
	mov r13d, dword ptr [rbp - 48]
	cmp r13, 4097
	setb cl
	lea rax, [r12 - 65536]
	movabs rdx, 140737488289792
	cmp rax, rdx
	setb dl
	xor eax, eax
	test dl, cl
	cmove r12, rax
	je .L11fe62
	test r13, r13
	je .L12003a
	mov rax, qword ptr [rbp - 64]
	mov ebx, dword ptr [rax]
	nop
.L11ff50:
	mov edx, 4
	lea rdi, [rbp - 48]
	mov rsi, r12
	call memcpy_import
	cmp dword ptr [rbp - 48], ebx
	je .L11ff76
	add r12, 4
	xor eax, eax
	dec r13
	jne .L11ff50
	jmp .L11fe62
.L11ff76:
	mov edx, 8
	lea r13, [rbp - 48]
	mov rdi, r13
	mov rsi, r15
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rax, [r12 - 65536]
	movabs rbx, 140737488289792
	cmp rax, rbx
	jae .L12003a
	lea rsi, [r12 + 40]
	mov edx, 8
	mov rdi, r13
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	add r12, 36
	mov edx, 4
	mov rdi, r13
	mov rsi, r12
	call memcpy_import
	mov r12d, dword ptr [rbp - 48]
	cmp r12, 4097
	setb cl
	lea rax, [r15 - 65536]
	cmp rax, rbx
	setb dl
	xor eax, eax
	test dl, cl
	cmove r15, rax
	je .L11fe62
	test r12, r12
	je .L12003a
	mov rax, qword ptr [rbp - 56]
	mov ebx, dword ptr [rax]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120010:
	mov edx, 4
	lea rdi, [rbp - 48]
	mov rsi, r15
	call memcpy_import
	cmp dword ptr [rbp - 48], ebx
	je .L11fe60
	add r15, 4
	xor eax, eax
	dec r12
	jne .L120010
	jmp .L11fe62
.L12003a:
	xor eax, eax
	jmp .L11fe62
.L120041:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L12004f:
	ret
	.size check_part_in_kit, . - check_part_in_kit
.endif

// Collects the parts a vehicle can take into an array.
.ifndef FROM_C_list_fitting_vehicle_parts
	.section .text.list_fitting_vehicle_parts,"ax",@progbits
	.globl list_fitting_vehicle_parts
	.type list_fitting_vehicle_parts,@function
list_fitting_vehicle_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov qword ptr [rbp - 80], rsi
	mov dword ptr [rbp - 72], edx
	mov dword ptr [rbp - 68], 0
	call find_vehicle_kit_record
	test rax, rax
	je .L120159
	lea rsi, [rax + 80]
	lea rdi, [rbp - 64]
	mov edx, 8
	mov rbx, rax
	call memcpy_import
	mov r14, qword ptr [rbp - 64]
	lea rsi, [rbx + 76]
	lea rdi, [rbp - 64]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 64]
	lea rcx, [r14 - 65536]
	shr rcx, 16
	cmp rcx, 2147483647
	setb cl
	cmp eax, 4097
	setb dl
	xor r15d, r15d
	test cl, dl
	cmove r14, r15
	cmove eax, r15d
	mov qword ptr [rbp - 64], r14
	mov dword ptr [rbp - 56], eax
	lea rdi, [rbp - 64]
	lea r14, [rbp - 80]
	mov rsi, r14
	call collect_kit_part_ids
	lea rsi, [rbx + 96]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	add rbx, 92
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	lea rcx, [r12 - 65536]
	shr rcx, 16
	cmp rcx, 2147483647
	setb cl
	cmp eax, 4097
	setb dl
	test cl, dl
	cmove r12, r15
	cmovne r15d, eax
	mov qword ptr [rbp - 48], r12
	mov dword ptr [rbp - 40], r15d
	lea rdi, [rbp - 48]
	mov rsi, r14
	call collect_kit_part_ids
	mov eax, dword ptr [rbp - 68]
	jmp .L12015b
.L120159:
	xor eax, eax
.L12015b:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size list_fitting_vehicle_parts, . - list_fitting_vehicle_parts
.endif

// Adds the part ids of each group to the output without duplicates.
.ifndef FROM_C_collect_kit_part_ids
	.section .text.collect_kit_part_ids,"ax",@progbits
	.globl collect_kit_part_ids
	.type collect_kit_part_ids,@function
collect_kit_part_ids:
	cmp dword ptr [rdi + 8], 0
	je .L12030b
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	movabs rax, -140737488355328
	xor r13d, r13d
	add rax, 65536
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 64], rdi
	jmp .L1201c3
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1201b0:
	inc r13
	mov rdi, qword ptr [rbp - 64]
	mov eax, dword ptr [rdi + 8]
	cmp r13, rax
	jae .L1202fd
.L1201c3:
	lea esi, [8*r13]
	add rsi, qword ptr [rdi]
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L1201b0
	add rsi, 16
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rax, [r12 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L1201b0
	lea rsi, [r12 + 24]
	mov edx, 8
	lea r14, [rbp - 48]
	mov rdi, r14
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	add r12, 20
	mov edx, 4
	mov rdi, r14
	mov rsi, r12
	call memcpy_import
	mov r12d, dword ptr [rbp - 48]
	cmp r12, 4097
	setae cl
	movabs rax, -140737488355328
	add rax, r15
	cmp rax, qword ptr [rbp - 56]
	setb al
	or al, cl
	mov r14d, 0
	cmove r14, r15
	test r12, r12
	je .L1201b0
	test al, al
	jne .L1201b0
	xor r15d, r15d
	jmp .L1202b1
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1202a0:
	inc eax
	mov dword ptr [rbx + 12], eax
.L1202a5:
	inc r15
	cmp r15, r12
	je .L1201b0
.L1202b1:
	lea rsi, [r14 + 4*r15]
	mov edx, 4
	lea rdi, [rbp - 48]
	call memcpy_import
	mov ecx, dword ptr [rbp - 48]
	mov edx, dword ptr [rbx + 8]
	mov eax, dword ptr [rbx + 12]
	cmp eax, edx
	mov edi, edx
	cmovb edi, eax
	test edi, edi
	je .L1202ee
	mov rsi, qword ptr [rbx]
	mov edi, edi
	xor r8d, r8d
	nop
.L1202e0:
	cmp dword ptr [rsi + 4*r8], ecx
	je .L1202a5
	inc r8
	cmp rdi, r8
	jne .L1202e0
.L1202ee:
	cmp eax, edx
	jae .L1202a0
	mov rdx, qword ptr [rbx]
	mov dword ptr [rdx + 4*rax], ecx
	mov eax, dword ptr [rbx + 12]
	jmp .L1202a0
.L1202fd:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L12030b:
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size collect_kit_part_ids, . - collect_kit_part_ids
.endif

// Collects the parts a vehicle can take in one slot.
.ifndef FROM_C_list_vehicle_slot_options
	.section .text.list_vehicle_slot_options,"ax",@progbits
	.globl list_vehicle_slot_options
	.type list_vehicle_slot_options,@function
list_vehicle_slot_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov dword ptr [rbp - 60], esi
	mov qword ptr [rbp - 80], rdx
	mov dword ptr [rbp - 72], ecx
	mov dword ptr [rbp - 68], 0
	xor r15d, r15d
	mov dword ptr [rbp - 64], esi
	test esi, esi
	je .L1205cc
	call find_vehicle_kit_record
	test rax, rax
	je .L1205cc
	movabs r12, -140737488355328
	movabs r15, 140737488289792
	lea rsi, [rax + 80]
	lea rdi, [rbp - 56]
	mov edx, 8
	mov r14, rax
	call memcpy_import
	mov rbx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 88], r14
	lea rsi, [r14 + 76]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov esi, dword ptr [rbp - 56]
	cmp rsi, 4097
	setae cl
	lea rax, [rbx + r12]
	lea rdx, [r12 + 65536]
	cmp rax, rdx
	setb al
	or al, cl
	mov ecx, 0
	cmove rcx, rbx
	mov qword ptr [rbp - 104], rcx
	mov qword ptr [rbp - 112], rsi
	test rsi, rsi
	je .L12055b
	test al, al
	jne .L12055b
	movabs rax, -140737488355328
	add rax, 65536
	mov qword ptr [rbp - 96], rax
	xor ebx, ebx
	.byte 0xe9,0x7e,0x00,0x00,0x00
.L1203ef:
	lea rsi, [r12 + 48]
	mov edx, 8
	lea r13, [rbp - 56]
	mov rdi, r13
	call memcpy_import
	mov r14, qword ptr [rbp - 56]
	add r12, 44
	mov edx, 4
	mov rdi, r13
	mov rsi, r12
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	lea rcx, [r14 - 65536]
	cmp rcx, r15
	setb cl
	cmp eax, 4097
	setb dl
	test cl, dl
	mov ecx, 0
	cmove r14, rcx
	cmove eax, ecx
	mov qword ptr [rbp - 56], r14
	mov dword ptr [rbp - 48], eax
	mov rdi, r13
	lea rsi, [rbp - 60]
	lea rdx, [rbp - 80]
	call collect_slot_part_ids
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L120460:
	inc rbx
	cmp rbx, qword ptr [rbp - 112]
	je .L12055b
	lea esi, [8*rbx]
	add rsi, qword ptr [rbp - 104]
	mov edx, 8
	lea rdi, [rbp - 56]
	call memcpy_import
	mov r12, qword ptr [rbp - 56]
	lea rax, [r12 - 65536]
	cmp rax, r15
	jae .L120460
	lea rsi, [r12 + 16]
	mov edx, 8
	lea rdi, [rbp - 56]
	call memcpy_import
	mov r13, qword ptr [rbp - 56]
	lea rax, [r13 - 65536]
	cmp rax, r15
	jae .L120460
	lea rsi, [r13 + 24]
	mov edx, 8
	lea r14, [rbp - 56]
	mov rdi, r14
	call memcpy_import
	mov r15, qword ptr [rbp - 56]
	add r13, 20
	mov edx, 4
	mov rdi, r14
	mov rsi, r13
	call memcpy_import
	mov r14d, dword ptr [rbp - 56]
	cmp r14, 4097
	setae cl
	movabs rax, -140737488355328
	add rax, r15
	cmp rax, qword ptr [rbp - 96]
	setb al
	or al, cl
	mov r13d, 0
	cmove r13, r15
	movabs r15, 140737488289792
	test r14, r14
	je .L120460
	test al, al
	jne .L120460
.L120530:
	mov edx, 4
	lea rdi, [rbp - 56]
	mov rsi, r13
	call memcpy_import
	mov eax, dword ptr [rbp - 64]
	cmp dword ptr [rbp - 56], eax
	je .L1203ef
	add r13, 4
	dec r14
	jne .L120530
	jmp .L120460
.L12055b:
	mov r14, qword ptr [rbp - 88]
	lea rsi, [r14 + 96]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 56]
	add r14, 92
	lea rdi, [rbp - 56]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	lea rcx, [rbx - 65536]
	cmp rcx, r15
	setb cl
	cmp eax, 4097
	setb dl
	test cl, dl
	mov ecx, 0
	cmove rbx, rcx
	cmovne ecx, eax
	mov qword ptr [rbp - 56], rbx
	mov dword ptr [rbp - 48], ecx
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 60]
	lea rdx, [rbp - 80]
	call collect_slot_part_ids
	mov r15d, dword ptr [rbp - 68]
.L1205cc:
	mov eax, r15d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size list_vehicle_slot_options, . - list_vehicle_slot_options
.endif

// Gathers the ids matching a slot from all groups.
.ifndef FROM_C_collect_slot_part_ids
	.section .text.collect_slot_part_ids,"ax",@progbits
	.globl collect_slot_part_ids
	.type collect_slot_part_ids,@function
collect_slot_part_ids:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 104], rdx
	mov qword ptr [rbp - 72], rsi
	cmp dword ptr [rdi + 8], 0
	je .L1208ca
	lea rax, [rbp - 64]
	movabs rcx, -140737488355328
	add rcx, 65536
	mov qword ptr [rbp - 80], rcx
	xor r15d, r15d
	mov qword ptr [rbp - 112], rdi
	jmp .L120647
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120630:
	inc r15
	mov rdi, qword ptr [rbp - 112]
	mov eax, dword ptr [rdi + 8]
	cmp r15, rax
	lea rax, [rbp - 64]
	jae .L1208ca
.L120647:
	lea esi, [8*r15]
	add rsi, qword ptr [rdi]
	mov edx, 8
	mov rdi, rax
	call memcpy_import
	mov r13, qword ptr [rbp - 64]
	lea rax, [r13 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L120630
	add r13, 16
	mov edx, 8
	lea rdi, [rbp - 64]
	mov rsi, r13
	call memcpy_import
	mov rbx, qword ptr [rbp - 64]
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L120630
	lea rsi, [rbx + 24]
	mov edx, 8
	lea r12, [rbp - 64]
	mov rdi, r12
	call memcpy_import
	mov r14, qword ptr [rbp - 64]
	add rbx, 20
	mov edx, 4
	mov rdi, r12
	mov rsi, rbx
	call memcpy_import
	mov ebx, dword ptr [rbp - 64]
	cmp rbx, 4097
	setb al
	lea rcx, [r14 - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	setb cl
	test cl, al
	mov eax, 0
	cmove r14, rax
	je .L120630
	test rbx, rbx
	je .L120630
	mov rax, qword ptr [rbp - 72]
	mov r12d, dword ptr [rax]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L120720:
	mov edx, 4
	lea rdi, [rbp - 64]
	mov rsi, r14
	call memcpy_import
	cmp dword ptr [rbp - 64], r12d
	je .L120745
	add r14, 4
	dec rbx
	jne .L120720
	jmp .L120630
.L120745:
	mov edx, 8
	lea rdi, [rbp - 64]
	mov rsi, r13
	call memcpy_import
	mov rbx, qword ptr [rbp - 64]
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L120630
	lea rsi, [rbx + 40]
	mov edx, 8
	lea r12, [rbp - 64]
	mov rdi, r12
	call memcpy_import
	mov r14, qword ptr [rbp - 64]
	add rbx, 36
	mov edx, 4
	mov rdi, r12
	mov rsi, rbx
	call memcpy_import
	mov edx, dword ptr [rbp - 64]
	cmp rdx, 4097
	setae cl
	movabs rax, -140737488355328
	add rax, r14
	cmp rax, qword ptr [rbp - 80]
	setb al
	or al, cl
	mov ecx, 0
	cmove rcx, r14
	mov qword ptr [rbp - 88], rcx
	mov qword ptr [rbp - 96], rdx
	test rdx, rdx
	je .L120630
	test al, al
	jne .L120630
	xor ebx, ebx
	jmp .L120803
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1207f0:
	inc eax
	mov dword ptr [r8 + 12], eax
.L1207f6:
	inc rbx
	cmp rbx, qword ptr [rbp - 96]
	je .L120630
.L120803:
	mov rax, qword ptr [rbp - 88]
	lea rsi, [rax + 4*rbx]
	mov edx, 4
	lea r12, [rbp - 64]
	mov rdi, r12
	call memcpy_import
	mov r13d, dword ptr [rbp - 64]
	mov rdi, qword ptr [rip + vehicles_long_489238]
	mov esi, r13d
	call find_catalogue_record
	test rax, rax
	je .L120860
	mov r14, rax
	lea rsi, [rax + 25]
	mov edx, 1
	mov rdi, r12
	call memcpy_import
	cmp byte ptr [rbp - 64], 1
	mov eax, 0
	cmovne r14, rax
	jmp .L120863
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120860:
	xor r14d, r14d
.L120863:
	mov rdi, r12
	mov rsi, r14
	call read_part_record_header
	mov eax, dword ptr [rbp - 60]
	mov rcx, qword ptr [rbp - 72]
	cmp eax, dword ptr [rcx]
	mov r8, qword ptr [rbp - 104]
	jne .L1207f6
	mov ecx, dword ptr [r8 + 8]
	mov eax, dword ptr [r8 + 12]
	cmp eax, ecx
	mov esi, ecx
	cmovb esi, eax
	test esi, esi
	je .L1208b2
	mov rdx, qword ptr [r8]
	mov esi, esi
	xor edi, edi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1208a0:
	cmp dword ptr [rdx + 4*rdi], r13d
	je .L1207f6
	inc rdi
	cmp rsi, rdi
	jne .L1208a0
.L1208b2:
	cmp eax, ecx
	jae .L1207f0
	mov rcx, qword ptr [r8]
	mov dword ptr [rcx + 4*rax], r13d
	mov eax, dword ptr [r8 + 12]
	jmp .L1207f0
.L1208ca:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size collect_slot_part_ids, . - collect_slot_part_ids
.endif

// Returns the states of two catalogue slots packed together.
.ifndef FROM_C_get_catalogue_states
	.section .text.get_catalogue_states,"ax",@progbits
	.globl get_catalogue_states
	.type get_catalogue_states,@function
get_catalogue_states:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rdi, qword ptr [rip + vehicles_long_489238]
	call get_catalogue_slot_state
	mov ebx, eax
	mov rdi, qword ptr [rip + vehicles_long_489240]
	call get_catalogue_slot_state
	mov r14d, eax
	mov rdi, qword ptr [rip + vehicles_long_489250]
	call get_catalogue_slot_state
	mov edx, eax
	shl r14, 32
	mov eax, ebx
	or rax, r14
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_catalogue_states, . - get_catalogue_states
.endif

// Returns the record count of the parts catalogue.
.ifndef FROM_C_get_part_catalogue_count
	.section .text.get_part_catalogue_count,"ax",@progbits
	.globl get_part_catalogue_count
	.type get_part_catalogue_count,@function
get_part_catalogue_count:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rdi, qword ptr [rip + vehicles_long_489238]
	lea rsi, [rbp - 24]
	call read_catalogue_header
	test al, al
	je .L120942
	mov rax, qword ptr [rbp - 24]
	jmp .L120944
.L120942:
	xor eax, eax
.L120944:
	add rsp, 32
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size get_part_catalogue_count, . - get_part_catalogue_count
.endif

// Copies matching records of the parts catalogue to a buffer.
.ifndef FROM_C_list_part_catalogue_records
	.section .text.list_part_catalogue_records,"ax",@progbits
	.globl list_part_catalogue_records
	.type list_part_catalogue_records,@function
list_part_catalogue_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 56], rdi
	mov rdi, qword ptr [rip + vehicles_long_489238]
	lea rsi, [rbp - 80]
	call read_catalogue_header
	xor r15d, r15d
	test al, al
	je .L120a2a
	cmp dword ptr [rbp - 64], 0
	je .L120a2a
	xor ebx, ebx
	lea r12, [rbp - 104]
	xor r14d, r14d
	xor r15d, r15d
	jmp .L1209af
.L12099b:
	inc r15d
	.byte 0x66,0x90
.L1209a0:
	inc r14
	mov eax, dword ptr [rbp - 64]
	add rbx, 4
	cmp r14, rax
	jae .L120a2a
.L1209af:
	mov rsi, qword ptr [rbp - 80]
	add rsi, rbx
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov r13d, dword ptr [rbp - 104]
	test r13, r13
	je .L1209a0
	mov rax, qword ptr [rbp - 72]
	lea rsi, [rax + r13]
	add rsi, 25
	mov edx, 1
	mov rdi, r12
	call memcpy_import
	cmp byte ptr [rbp - 104], 1
	jne .L1209a0
	add r13, qword ptr [rbp - 72]
	je .L1209a0
	cmp qword ptr [rbp - 56], 0
	je .L12099b
	cmp r15d, dword ptr [rbp - 44]
	jae .L12099b
	mov rdi, r12
	mov rsi, r13
	call read_part_record_header
	mov eax, r15d
	lea rax, [rax + 2*rax]
	mov rcx, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [rdx + 8*rax + 16], rcx
	movups xmm0, xmmword ptr [rbp - 104]
	movups xmmword ptr [rdx + 8*rax], xmm0
	jmp .L12099b
.L120a2a:
	mov eax, r15d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size list_part_catalogue_records, . - list_part_catalogue_records
.endif

// Returns the records address and count of one of three catalogues.
.ifndef FROM_C_get_catalogue_data_and_count
	.section .text.get_catalogue_data_and_count,"ax",@progbits
	.globl get_catalogue_data_and_count
	.type get_catalogue_data_and_count,@function
get_catalogue_data_and_count:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rdx
	mov r14, rsi
	lea rsi, [rbp - 104]
	call read_catalogue_pool
	test al, al
	je .L12123f
	mov qword ptr [rbp - 64], r14
	mov qword ptr [rbp - 72], rbx
	mov byte ptr [rbp - 41], al
	mov r13d, dword ptr [rbp - 84]
	test r13, r13
	mov qword ptr [rbp - 56], r13
	je .L121229
	mov r15, qword ptr [rbp - 96]
	xor ebx, ebx
	mov r14d, dword ptr [rbp - 80]
	lea r12, [rbp - 48]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L121200:
	mov edx, 4
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	not eax
	and eax, r14d
	cmp eax, 1
	adc ebx, 0
	add r15, 4
	dec r13
	jne .L121200
	jmp .L12122b
.L121229:
	xor ebx, ebx
.L12122b:
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax], ebx
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rax], ecx
	movzx eax, byte ptr [rbp - 41]
.L12123f:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_catalogue_data_and_count, . - get_catalogue_data_and_count
.endif

// Reads and validates the header of one of the three game catalogues.
.ifndef FROM_C_read_catalogue_pool
	.section .text.read_catalogue_pool,"ax",@progbits
	.globl read_catalogue_pool
	.type read_catalogue_pool,@function
read_catalogue_pool:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	movsxd rax, edi
	lea rcx, [rip + block_489280]
	mov rsi, qword ptr [rcx + 8*rax]
	test rsi, rsi
	je .L12136e
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rax, [r14 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L12136e
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rsi, [r14 + 32]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	lea rsi, [r14 + 8]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r15d, dword ptr [rbp - 48]
	lea rsi, [r14 + 12]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 52], eax
	add r14, 40
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov esi, dword ptr [rbp - 52]
	movabs rdx, 140737488289792
	mov ecx, dword ptr [rbp - 48]
	mov qword ptr [rbx], r12
	mov qword ptr [rbx + 8], r13
	mov dword ptr [rbx + 16], r15d
	mov dword ptr [rbx + 20], esi
	mov dword ptr [rbx + 24], ecx
	add r12, -65536
	xor eax, eax
	cmp r12, rdx
	jae .L121370
	add r13, -65536
	cmp r13, rdx
	jae .L121370
	add r15d, -64
	cmp r15d, 16320
	ja .L121370
	dec esi
	cmp esi, 65536
	setb dl
	test ecx, ecx
	setne al
	and al, dl
	jmp .L121370
.L12136e:
	xor eax, eax
.L121370:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size read_catalogue_pool, . - read_catalogue_pool
.endif

// Writes the keys of a catalogue's records to a buffer.
.ifndef FROM_C_list_catalogue_keys
	.section .text.list_catalogue_keys,"ax",@progbits
	.globl list_catalogue_keys
	.type list_catalogue_keys,@function
list_catalogue_keys:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov dword ptr [rbp - 68], edx
	mov qword ptr [rbp - 80], rsi
	mov ebx, 4294967295
	cmp qword ptr [rip + vehicles_data_489298], 0
	je .L1214a1
	lea rsi, [rbp - 112]
	mov dword ptr [rbp - 48], edi
	call read_catalogue_pool
	test al, al
	je .L1214a1
	mov r15d, dword ptr [rbp - 92]
	test r15, r15
	je .L12149f
	movsxd rax, dword ptr [rbp - 48]
	lea rcx, [rip + vehicles_data_1bcbf0]
	movzx eax, byte ptr [rax + rcx]
	mov byte ptr [rbp - 41], al
	mov r13, qword ptr [rbp - 112]
	mov r14, qword ptr [rbp - 104]
	mov eax, dword ptr [rbp - 88]
	mov dword ptr [rbp - 72], eax
	mov r12d, dword ptr [rbp - 96]
	xor ebx, ebx
	jmp .L121410
.L1213f4:
	inc ebx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L121400:
	add r13, r12
	add r14, 4
	dec r15
	je .L1214a1
.L121410:
	mov edx, 4
	lea rdi, [rbp - 64]
	mov rsi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 64]
	not eax
	test dword ptr [rbp - 72], eax
	jne .L121400
	cmp dword ptr [rbp - 48], 1
	je .L12144c
	lea rsi, [r13 + 48]
	mov edx, 1
	lea rdi, [rbp - 64]
	call memcpy_import
	movzx eax, byte ptr [rbp - 41]
	cmp byte ptr [rbp - 64], al
	jne .L121400
.L12144c:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	mov rdi, r13
	lea rsi, [rbp - 64]
	xor edx, edx
	call qword ptr [rip + vehicles_data_489298]
	mov rax, qword ptr [rbp - 64]
	inc rax
	cmp rax, 2
	jb .L121400
	mov rax, qword ptr [rbp - 56]
	test rax, rax
	je .L121400
	cmp rax, -1
	je .L121400
	cmp ebx, dword ptr [rbp - 68]
	jge .L1213f4
	movsxd rax, ebx
	shl rax, 4
	movaps xmm0, xmmword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 80]
	movups xmmword ptr [rcx + rax], xmm0
	jmp .L1213f4
.L12149f:
	xor ebx, ebx
.L1214a1:
	mov eax, ebx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size list_catalogue_keys, . - list_catalogue_keys
.endif

// Returns one catalogue's header.
.ifndef FROM_C_get_catalogue_pool_info
	.section .text.get_catalogue_pool_info,"ax",@progbits
	.globl get_catalogue_pool_info
	.type get_catalogue_pool_info,@function
get_catalogue_pool_info:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp read_catalogue_pool
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size get_catalogue_pool_info, . - get_catalogue_pool_info
.endif

// Determines which catalogue a record address belongs to and its position.
.ifndef FROM_C_find_catalogue_of_record
	.section .text.find_catalogue_of_record,"ax",@progbits
	.globl find_catalogue_of_record
	.type find_catalogue_of_record,@function
find_catalogue_of_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	xor r15d, r15d
	cmp qword ptr [rip + vehicles_data_489298], 0
	je .L12159f
	mov rbx, rdi
	mov r14d, esi
	mov qword ptr [rbp - 72], rdx
	lea r12, [rbp - 104]
	lea r13, [rbp - 64]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L121510:
	mov edi, r15d
	mov rsi, r12
	call read_catalogue_pool
	test al, al
	je .L121580
	mov rax, rbx
	sub rax, qword ptr [rbp - 104]
	jb .L121580
	mov ecx, dword ptr [rbp - 88]
	mov rdx, rax
	shr rdx, 32
	je .L121540
	xor edx, edx
	div rcx
	test rdx, rdx
	je .L121549
	jmp .L121580
.L121540:
	xor edx, edx
	div ecx
	test rdx, rdx
	jne .L121580
.L121549:
	mov ecx, dword ptr [rbp - 84]
	cmp rax, rcx
	jae .L121580
	mov esi, eax
	shl rsi, 2
	add rsi, qword ptr [rbp - 96]
	mov edx, 4
	mov rdi, r13
	call memcpy_import
	mov eax, dword ptr [rbp - 64]
	not eax
	test dword ptr [rbp - 80], eax
	je .L1215b0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L121580:
	xor eax, eax
	cmp qword ptr [rip + vehicles_data_489298], 0
	je .L1215a1
	lea ecx, [r15 + 1]
	cmp r15d, 2
	mov r15d, ecx
	jb .L121510
	jmp .L1215a1
.L12159f:
	xor eax, eax
.L1215a1:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1215b0:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	lea rsi, [rbp - 64]
	mov rdi, rbx
	mov edx, r14d
	call qword ptr [rip + vehicles_data_489298]
	movaps xmm0, xmmword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 72]
	movups xmmword ptr [rax], xmm0
	mov rax, qword ptr [rbp - 64]
	or rax, qword ptr [rbp - 56]
	setne al
	jmp .L1215a1
	nop
	.size find_catalogue_of_record, . - find_catalogue_of_record
.endif
