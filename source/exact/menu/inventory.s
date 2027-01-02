// The exact code of menu/inventory.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Returns a ped's inventory object.
.ifndef FROM_C_get_ped_weapon_inventory
	.section .text.get_ped_weapon_inventory,"ax",@progbits
	.globl get_ped_weapon_inventory
	.type get_ped_weapon_inventory,@function
get_ped_weapon_inventory:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call get_entity_from_handle
	test rax, rax
	je .L1309b3
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_1EDFF60
	call rax
	mov rbx, rax
	jmp .L1309b5
.L1309b3:
	xor ebx, ebx
.L1309b5:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1309c7
	mov rbx, qword ptr [rbx + 24]
	jmp .L1309c9
.L1309c7:
	xor ebx, ebx
.L1309c9:
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_weapon_inventory, . - get_ped_weapon_inventory
.endif

// Unsure: runs a game inventory call for one item hash.
.ifndef FROM_C_remove_or_query_inventory_item
	.section .text.remove_or_query_inventory_item,"ax",@progbits
	.globl remove_or_query_inventory_item
	.type remove_or_query_inventory_item,@function
remove_or_query_inventory_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .L130ab4
	mov r12d, esi
	mov r14, rdi
	mov dword ptr [rbp - 44], edx
	lea rdi, [rip + inventory_data_2ea960]
	mov edx, 136
	xor esi, esi
	mov r15, r8
	mov r13d, ecx
	xor ebx, ebx
	call memset
	lea rdi, [rip + inventory_data_2ea9f0]
	push 112
	pop rdx
	xor esi, esi
	call memset
	mov eax, dword ptr [rbp - 44]
	and dword ptr [rip + inventory_query_result], 0
	mov qword ptr [rip + inventory_long_2ea988], r15
	mov dword ptr [rip + inventory_int_2ea9c4], r12d
	mov dword ptr [rip + inventory_int_2ea9d0], r13d
	mov edi, GAME_EAB6F10
	mov dword ptr [rip + inventory_int_2ea9d4], eax
	mov eax, GAME_CODE_401050
	mov dword ptr [rip + inventory_int_2ea9d8], 2703302912
	call rax
	add r14, 400
	mov eax, GAME_CODE_3D14BF0
	lea rdi, [rip + inventory_query_result]
	lea rdx, [rip + inventory_data_2ea960]
	lea rcx, [rip + inventory_data_2ea9f0]
	mov rsi, r14
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	mov eax, dword ptr [rip + inventory_query_result]
	test eax, eax
	je .L130ab6
	xor ebx, ebx
	cmp eax, dword ptr [GAME_DB96260]
	setne bl
	jmp .L130ab6
.L130ab4:
	xor ebx, ebx
.L130ab6:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_or_query_inventory_item, . - remove_or_query_inventory_item
.endif

// Moves an inventory item to a location through a transaction.
.ifndef FROM_C_move_item_to_slot
	.section .text.move_item_to_slot,"ax",@progbits
	.globl move_item_to_slot
	.type move_item_to_slot,@function
move_item_to_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rdi
	mov r13d, ecx
	mov ebx, esi
	mov r14d, edx
	lea rdi, [rip + item_move_first_struct]
	push 48
	pop rdx
	xor esi, esi
	call memset
	lea r12, [rip + item_move_second_struct]
	push 40
	pop rdx
	mov rdi, r12
	xor esi, esi
	call memset
	lea rsi, [rip + inventory_data_2eb584]
	mov rdi, r15
	call split_item_guid
	mov dword ptr [rip + inventory_int_2eb5a8], r13d
	mov dword ptr [rbp - 48], r13d
	mov dword ptr [rbp - 44], r14d
	xor esi, esi
	mov eax, dword ptr [r15 + 84]
	mov dword ptr [rip + inventory_int_2eb5ac], eax
	mov dword ptr [rip + inventory_int_2eb5b0], r14d
	mov eax, dword ptr [r15 + 92]
	mov dword ptr [rip + inventory_int_2eb5b4], eax
	movzx eax, byte ptr [r15 + 100]
	vcvtsi2ss xmm0, xmm15, eax
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vdivss xmm0, xmm0, dword ptr [rip + int_240660]
	vmovss dword ptr [rip + inventory_int_2eb5bc], xmm0
	mov al, byte ptr [r15 + 101]
	mov ecx, eax
	mov edx, eax
	shr al, 2
	shr dl
	and cl, 1
	and al, 1
	mov byte ptr [rip + inventory_byte_2eb5c4], cl
	and dl, 1
	lea rcx, [rip + inventory_data_272ff0]
	mov byte ptr [rip + inventory_byte_2eb5c5], dl
	mov qword ptr [rip + item_move_first_struct], rcx
	mov dword ptr [rip + inventory_int_2eb578], 94815133
	mov qword ptr [rip + inventory_long_2eb598], r12
	lea r12, [rip + weapon_item_info]
	lea rdx, [rip + inventory_data_272fd0]
	mov byte ptr [rip + inventory_byte_2eb5c6], al
	mov qword ptr [rip + item_move_second_struct], rdx
	mov rdi, r12
	push 48
	pop rdx
	call memset
	and qword ptr [rsp], 0
	movabs rax, 4294967297
	mov ebx, ebx
	mov qword ptr [rip + long_2eb5d0], rax
	lea rax, [rip + item_move_first_struct]
	mov dword ptr [rip + int_2eb5d8], 8
	mov qword ptr [rip + long_2eb5f0], rax
	push 3
	pop rsi
	mov edi, NATIVE_INVENTORY_VALIDATE_ITEM_LIST
	mov rdx, rbx
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov r13d, 4294967295
	and r13, rax
	je .L145200
	push -1
	pop rbx
	jmp .L14529f
.L145200:
	and qword ptr [rsp], 0
	push 3
	pop rsi
	push -1
	pop r8
	mov edi, NATIVE_INVENTORY_CREATE_ITEM_COLLECTION_BY_SLOT
	mov ecx, 94815133
	mov rdx, rbx
	xor r9d, r9d
	call call_native_with_arguments
	mov rbx, rax
	cmp rax, 14
	ja .L14529f
	and qword ptr [rsp], 0
	lea rcx, [rip + item_move_first_struct]
	push 3
	pop rsi
	mov edi, NATIVE_INVENTORY_COMPARE_GUIDS
	mov rdx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test rax, rax
	js .L145282
	and qword ptr [rsp], 0
	push 3
	pop rsi
	mov edi, NATIVE_INVENTORY_APPLY_ITEM_COLLECTION
	mov rdx, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test eax, eax
	je .L14529f
	mov ecx, dword ptr [GAME_DB96260]
	cmp ecx, eax
	je .L14529f
	push 1
	pop rax
	jmp .L1452be
.L145282:
	and qword ptr [rsp], 0
	push 3
	pop rsi
	mov edi, NATIVE_INVENTORY_DESTROY_ITEM_COLLECTION
	mov rdx, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L14529f:
	mov edx, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 48]
	lea rdi, [rip + aWeapSetLocXXAt]
	mov rsi, r15
	mov r8, r13
	mov r9d, ebx
	xor eax, eax
	call write_log_line
	xor eax, eax
.L1452be:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size move_item_to_slot, . - move_item_to_slot
.endif

// Returns the hash from an item's definition pointer.
.ifndef FROM_C_get_item_hash
	.section .text.get_item_hash,"ax",@progbits
	.globl get_item_hash
	.type get_item_hash,@function
get_item_hash:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 56]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1452e8
	mov eax, dword ptr [rbx + 8]
	jmp .L1452ea
.L1452e8:
	xor eax, eax
.L1452ea:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_item_hash, . - get_item_hash
.endif

// Calls an inventory native for an item id.
.ifndef FROM_C_query_item_by_guid
	.section .text.query_item_by_guid,"ax",@progbits
	.globl query_item_by_guid
	.type query_item_by_guid,@function
query_item_by_guid:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	lea r14, [rip + inventory_data_2eb560]
	mov rbx, rdi
	mov rdi, rsi
	mov rsi, r14
	call split_item_guid
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 80]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r14
	mov qword ptr [rsi + 24], 999229322
	push 4
	pop rdx
	lea rcx, [rbp - 48]
	mov edi, NATIVE_REMOVE_WEAPON_FROM_PED_BY_GUID
	call call_native_guarded
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size query_item_by_guid, . - query_item_by_guid
.endif

// Splits two 64-bit values into four 32-bit id parts.
.ifndef FROM_C_split_item_guid
	.section .text.split_item_guid,"ax",@progbits
	.globl split_item_guid
	.type split_item_guid,@function
split_item_guid:
	mov rax, qword ptr [rdi + 32]
	mov rcx, qword ptr [rdi + 40]
	mov rdx, rax
	shr rdx, 32
	mov dword ptr [rsi], edx
	mov dword ptr [rsi + 4], eax
	mov rax, rcx
	shr rax, 32
	mov dword ptr [rsi + 8], eax
	mov dword ptr [rsi + 12], ecx
	ret
	.size split_item_guid, . - split_item_guid
.endif

// Returns the player's validated inventory object.
.ifndef FROM_C_get_player_inventory
	.section .text.get_player_inventory,"ax",@progbits
	.globl get_player_inventory
	.type get_player_inventory,@function
get_player_inventory:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	test rax, rax
	je .L14eceb
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_1EDFF60
	call rax
	mov rbx, rax
	jmp .L14eced
.L14eceb:
	xor ebx, ebx
.L14eced:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L14ecff
	mov rbx, qword ptr [rbx + 24]
	jmp .L14ed01
.L14ecff:
	xor ebx, ebx
.L14ed01:
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_player_inventory, . - get_player_inventory
.endif

// Returns how many of the parachute item the inventory holds.
.ifndef FROM_C_count_parachutes
	.section .text.count_parachutes,"ax",@progbits
	.globl count_parachutes
	.type count_parachutes,@function
count_parachutes:
	test rdi, rdi
	je .L14ed33
	add rdi, 400
	mov eax, GAME_CODE_834A90
	mov esi, 42421479
	jmp rax
.L14ed33:
	xor eax, eax
	ret
	.size count_parachutes, . - count_parachutes
.endif

// Finds the game object for a table item and checks its hash.
.ifndef FROM_C_get_item_data_object
	.section .text.get_item_data_object,"ax",@progbits
	.globl get_item_data_object
	.type get_item_data_object,@function
get_item_data_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor r15d, r15d
	push 8
	pop rax
	lea rcx, [rip + data_26f930]
.L15ff77:
	cmp rax, 3116
	je .L15ff8f
	cmp dword ptr [rax + rcx - 8], edi
	jne .L15ff89
	mov r15d, dword ptr [rax + rcx]
.L15ff89:
	add rax, 28
	jmp .L15ff77
.L15ff8f:
	test r15d, r15d
	je .L15ffa0
	mov eax, GAME_CODE_1ED7BE0
	call rax
	mov rbx, rax
	jmp .L15ffa2
.L15ffa0:
	xor ebx, ebx
.L15ffa2:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L15ffb4
	mov rbx, qword ptr [rbx + 40]
	jmp .L15ffb6
.L15ffb4:
	xor ebx, ebx
.L15ffb6:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L15ffc8
	mov r14, qword ptr [rbx + 16]
	jmp .L15ffcb
.L15ffc8:
	xor r14d, r14d
.L15ffcb:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L15ffe3
	xor eax, eax
	cmp dword ptr [r14 + 8], r15d
	cmove rax, rbx
	jmp .L15ffe5
.L15ffe3:
	xor eax, eax
.L15ffe5:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_item_data_object, . - get_item_data_object
.endif

// Unsure: collects up to eight component values from an item's data.
.ifndef FROM_C_read_item_component_values
	.section .text.read_item_component_values,"ax",@progbits
	.globl read_item_component_values
	.type read_item_component_values,@function
read_item_component_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r15, qword ptr [rdi + 112]
	mov ebx, edx
	mov r14, rsi
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L16001c
	mov r15, qword ptr [r15 + 16]
	jmp .L16001f
.L16001c:
	xor r15d, r15d
.L16001f:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L16003a
	cmp qword ptr [r15], GAME_A518270
	jne .L16003a
	mov rdi, qword ptr [r15 + 32]
	jmp .L16003c
.L16003a:
	xor edi, edi
.L16003c:
	mov qword ptr [rbp - 72], rdi
	call is_valid_pointer
	mov qword ptr [rbp - 88], 0
	push 8
	pop rcx
	test eax, eax
	je .L160069
	movzx eax, word ptr [r15 + 40]
	cmp ax, 8
	cmovae eax, ecx
	movzx eax, ax
	mov qword ptr [rbp - 104], rax
	jmp .L160071
.L160069:
	mov qword ptr [rbp - 104], 0
.L160071:
	mov r15, qword ptr [rbp - 72]
	xor ecx, ecx
.L160077:
	cmp rcx, qword ptr [rbp - 104]
	je .L16024a
	mov r12, qword ptr [r15 + 8*rcx]
	mov qword ptr [rbp - 56], rcx
	mov rdi, r12
	call is_valid_pointer
	mov dword ptr [rbp - 92], eax
	test eax, eax
	je .L1600a2
	mov rdi, qword ptr [r12 + 48]
	mov r13, r12
	jmp .L1600a7
.L1600a2:
	mov r13, r12
	xor edi, edi
.L1600a7:
	mov qword ptr [rbp - 120], rdi
	call is_valid_pointer
	test eax, eax
	je .L1600cb
	movzx eax, word ptr [r13 + 56]
	cmp ax, 8
	push 8
	pop rcx
	cmovae eax, ecx
	movzx eax, ax
	mov dword ptr [rbp - 60], eax
	jmp .L1600d2
.L1600cb:
	mov dword ptr [rbp - 60], 0
.L1600d2:
	mov rcx, qword ptr [rbp - 56]
	add r13, 8
	mov qword ptr [rbp - 128], r13
	push -1
	pop rdx
.L1600e1:
	cmp dword ptr [rbp - 92], 0
	je .L160242
	cmp edx, dword ptr [rbp - 60]
	jge .L160242
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rbp - 112], rax
	push 1
	pop rax
	mov qword ptr [rbp - 80], rax
	mov dword ptr [rbp - 44], edx
	test edx, edx
	js .L160152
	mov eax, edx
	mov r12, qword ptr [rbp - 120]
	imul r15, rax, 24
	mov rdi, qword ptr [r12 + r15 + 8]
	mov qword ptr [rbp - 112], rdi
	call is_valid_pointer
	test eax, eax
	je .L16013f
	movzx eax, word ptr [r12 + r15 + 16]
	cmp ax, 8
	push 8
	pop rcx
	cmovae eax, ecx
	movzx eax, ax
	mov qword ptr [rbp - 80], rax
	jmp .L160147
.L16013f:
	mov qword ptr [rbp - 80], 0
.L160147:
	mov r15, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 44]
.L160152:
	xor esi, esi
.L160154:
	cmp rsi, qword ptr [rbp - 80]
	je .L16023b
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [rbp - 136], rsi
	mov r15, qword ptr [rax + 8*rsi]
	mov rdi, r15
	call is_valid_pointer
	mov dword ptr [rbp - 96], eax
	xor eax, eax
.L16017a:
	cmp dword ptr [rbp - 96], 0
	je .L160221
	cmp rax, 3
	jae .L160221
	lea rdx, [rax + 8*rax]
	lea rcx, [rip + inventory_data_279ad0]
	lea rdi, [rip + inventory_data_222640]
	mov rsi, qword ptr [r15]
	add rdx, rcx
	mov rcx, qword ptr [rbp - 88]
	mov rdi, qword ptr [rdi + 8*rax]
	mov r8d, ecx
.L1601b1:
	cmp rsi, rdi
	jne .L160219
	movzx r9d, byte ptr [rdx]
	test r9, r9
	je .L160212
	movzx r10d, byte ptr [rdx + 1]
	movsxd r13, r8d
	add r9, r15
	xor r11d, r11d
	lea r12, [r14 + 4*r13]
.L1601d1:
	cmp r10, r11
	je .L160209
	cmp ebx, 1
	jne .L1601f0
	lea rcx, [r13 + r11]
	cmp rcx, 63
	jg .L1601f0
	mov ecx, dword ptr [r9 + 4*r11]
	mov dword ptr [r12 + 4*r11], ecx
	jmp .L160204
.L1601f0:
	cmp ebx, 2
	jb .L160204
	xor ecx, ecx
	cmp ebx, 2
	je .L160200
	mov ecx, dword ptr [r12 + 4*r11]
.L160200:
	mov dword ptr [r9 + 4*r11], ecx
.L160204:
	inc r11
	jmp .L1601d1
.L160209:
	add r8d, r11d
	add rdx, 2
	jmp .L1601b1
.L160212:
	mov ecx, r8d
	mov qword ptr [rbp - 88], rcx
.L160219:
	inc rax
	jmp .L16017a
.L160221:
	mov rsi, qword ptr [rbp - 136]
	mov r15, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 44]
	inc rsi
	jmp .L160154
.L16023b:
	inc edx
	jmp .L1600e1
.L160242:
	inc rcx
	jmp .L160077
.L16024a:
	mov rax, qword ptr [rbp - 88]
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_item_component_values, . - read_item_component_values
.endif

// Looks up an item info record by hash in a game table.
.ifndef FROM_C_find_item_info_by_hash
	.section .text.find_item_info_by_hash,"ax",@progbits
	.globl find_item_info_by_hash
	.type find_item_info_by_hash,@function
find_item_info_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [GAME_C986260]
	mov ebx, edi
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L160287
	mov r12, qword ptr [r15 + 8]
	jmp .L16028a
.L160287:
	xor r12d, r12d
.L16028a:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1602b3
	mov eax, dword ptr [r15 + 4]
	mov r14d, 256
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	cmp eax, r14d
	cmovl r14d, eax
	jmp .L1602b6
.L1602b3:
	xor r14d, r14d
.L1602b6:
	test ebx, ebx
	je .L160348
	xor r15d, r15d
	mov qword ptr [rbp - 48], r12
.L1602c5:
	cmp r15, r14
	je .L160348
	mov r13, qword ptr [r12 + 8*r15]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L1602e0
	mov r12, qword ptr [r13 + 24]
	jmp .L1602e3
.L1602e0:
	xor r12d, r12d
.L1602e3:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L160306
	mov ecx, dword ptr [r13 + 32]
	test ecx, ecx
	je .L160306
	mov eax, ebx
	xor edx, edx
	div ecx
	shl edx, 3
	mov r12, qword ptr [r12 + rdx]
	jmp .L160309
.L160306:
	xor r12d, r12d
.L160309:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L160322
	cmp dword ptr [r12], ebx
	je .L16032b
	mov r12, qword ptr [r12 + 16]
	jmp .L160309
.L160322:
	mov r12, qword ptr [rbp - 48]
	inc r15
	jmp .L1602c5
.L16032b:
	mov r14, qword ptr [r12 + 8]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L160348
	xor eax, eax
	cmp dword ptr [r14 + 8], ebx
	cmove rax, r14
	jmp .L16034a
.L160348:
	xor eax, eax
.L16034a:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_item_info_by_hash, . - find_item_info_by_hash
.endif

// Maps a list of hashes to a category number from 0 to 5.
.ifndef FROM_C_get_hash_category
	.section .text.get_hash_category,"ax",@progbits
	.globl get_hash_category
	.type get_hash_category,@function
get_hash_category:
	cmp edi, 2563311725
	je .L16051e
	push 1
	pop rax
	cmp edi, 1400368070
	je .L16052c
	cmp edi, 2805640980
	je .L16051e
	cmp edi, 2843449384
	je .L16052c
	cmp edi, 2935268050
	je .L16052c
	cmp edi, 3218130372
	je .L160526
	cmp edi, 3889927311
	je .L16052c
	cmp edi, 138299044
	je .L160522
	cmp edi, 208559540
	je .L16052c
	cmp edi, 462552059
	je .L16052c
	cmp edi, 2765302172
	jne .L16052a
	push 2
	jmp .L160528
.L16051e:
	push 5
	jmp .L160528
.L160522:
	push 4
	jmp .L160528
.L160526:
	push 3
.L160528:
	pop rax
	ret
.L16052a:
	xor eax, eax
.L16052c:
	ret
	.size get_hash_category, . - get_hash_category
.endif

// Unsure: finds a definition by hash and returns 1 or -1 by its type.
.ifndef FROM_C_get_definition_direction
	.section .text.get_definition_direction,"ax",@progbits
	.globl get_definition_direction
	.type get_definition_direction,@function
get_definition_direction:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_E0EDB10
	call read_game_global_pointer
	mov r15, rax
	test rax, rax
	je .L160551
	mov r14, qword ptr [r15 + 88]
	jmp .L160554
.L160551:
	xor r14d, r14d
.L160554:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L160569
	movzx ecx, word ptr [r15 + 96]
	dec ecx
	jmp .L16056c
.L160569:
	push -1
	pop rcx
.L16056c:
	xor eax, eax
	xor edx, edx
.L160570:
	cmp edx, ecx
	jg .L1605b7
	lea esi, [rdx + rcx]
	sar esi
	movsxd rdi, esi
	imul rdi, rdi, 104
	mov r8d, dword ptr [r14 + rdi + 16]
	cmp r8d, ebx
	je .L160598
	ja .L160592
	inc esi
	mov edx, esi
	jmp .L160570
.L160592:
	dec esi
	mov ecx, esi
	jmp .L160570
.L160598:
	mov eax, dword ptr [r14 + rdi + 24]
	cmp eax, 26423971
	setne cl
	cmp eax, 2085633299
	setne al
	and al, cl
	movzx eax, al
	neg eax
	or eax, 1
.L1605b7:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_definition_direction, . - get_definition_direction
.endif

// Gives every table item matching a flag filter that the player lacks and counts them.
.ifndef FROM_C_give_filtered_table_items
	.section .text.give_filtered_table_items,"ax",@progbits
	.globl give_filtered_table_items
	.type give_filtered_table_items,@function
give_filtered_table_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, esi
	mov r15, rdi
	lea r13, [rip + data_26f930]
	xor r14d, r14d
	mov qword ptr [rbp - 48], 0
.L1605e7:
	cmp r14, 3108
	je .L160636
	movzx eax, byte ptr [r14 + r13 + 25]
	test ebx, ebx
	je .L160600
	test al, 2
	jne .L160608
	jmp .L160630
.L160600:
	and eax, 14
	cmp eax, 8
	jne .L160630
.L160608:
	mov r12d, dword ptr [r14 + r13]
	mov rdi, r15
	mov esi, r12d
	call is_entity_query_true
	test eax, eax
	je .L160630
	mov rdi, r15
	mov esi, r12d
	call fill_inventory_item_count
	mov rax, qword ptr [rbp - 48]
	inc eax
	mov qword ptr [rbp - 48], rax
.L160630:
	add r14, 28
	jmp .L1605e7
.L160636:
	mov rax, qword ptr [rbp - 48]
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size give_filtered_table_items, . - give_filtered_table_items
.endif

// Looks up an item in the inventory and sets its count.
.ifndef FROM_C_fill_inventory_item_count
	.section .text.fill_inventory_item_count,"ax",@progbits
	.globl fill_inventory_item_count
	.type fill_inventory_item_count,@function
fill_inventory_item_count:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	lea r15, [rbp - 44]
	lea rbx, [rbp - 128]
	mov r13d, esi
	lea r14, [rbp - 80]
	and dword ptr [r15], 0
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [rbx], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 16], r13
	vmovups xmmword ptr [rbx + 24], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_PED_AMMO_TYPE_FROM_WEAPON
	mov rsi, rbx
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	mov r12d, dword ptr [r14]
	mov qword ptr [rbx + 16], r15
	mov qword ptr [rbx + 24], r13
	push 4
	pop rdx
	mov edi, NATIVE_GET_MAX_AMMO
	mov rsi, rbx
	mov rcx, r14
	call call_native_guarded
	mov eax, dword ptr [r15]
	test r12, r12
	sete cl
	test eax, eax
	setle dl
	or dl, cl
	jne .L16075a
	lea rsi, [rbp - 128]
	mov eax, eax
	mov qword ptr [rsi + 16], r12
	mov qword ptr [rsi + 24], rax
	and qword ptr [rsi + 32], 0
	push 5
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_SET_PED_AMMO_BY_TYPE
	call call_native_guarded
.L16075a:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_inventory_item_count, . - fill_inventory_item_count
.endif
