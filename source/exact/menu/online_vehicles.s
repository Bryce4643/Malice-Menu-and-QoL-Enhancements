// The exact code of menu/online_vehicles.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Checks whether an entity is one of the session's shared vehicles.
.ifndef FROM_C_is_entity_synced_vehicle
	.section .text.is_entity_synced_vehicle,"ax",@progbits
	.globl is_entity_synced_vehicle
	.type is_entity_synced_vehicle,@function
is_entity_synced_vehicle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rip + synced_vehicle_table]
	test r14, r14
	je .Le1a29
	mov rbx, rdi
	call is_entity_shared_car
	test eax, eax
	je .Le1a2d
	push 1
	pop rax
	jmp .Le1a87
.Le1a29:
	xor eax, eax
	jmp .Le1a87
.Le1a2d:
	xor eax, eax
	cmp dword ptr [r14 + 247184], 0
	je .Le1a5f
	mov rcx, qword ptr [r14 + 19168]
	sub rcx, qword ptr [r14 + 247192]
	cmp rcx, 1999
	ja .Le1a5f
	mov rdi, rbx
	call get_vehicle_pool_handle
	mov r14, qword ptr [rip + synced_vehicle_table]
.Le1a5f:
	xor ecx, ecx
.Le1a61:
	test eax, eax
	setne sil
	cmp rcx, 64
	setb dl
	and dl, sil
	cmp dl, 1
	jne .Le1a84
	cmp dword ptr [r14 + 4*rcx + 246928], eax
	lea rcx, [rcx + 1]
	jne .Le1a61
.Le1a84:
	movzx eax, dl
.Le1a87:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_entity_synced_vehicle, . - is_entity_synced_vehicle
.endif

// Searches the three shared car tables for an entity.
.ifndef FROM_C_is_entity_shared_car
	.section .text.is_entity_shared_car,"ax",@progbits
	.globl is_entity_shared_car
	.type is_entity_shared_car,@function
is_entity_shared_car:
	test rdi, rdi
	je .Le1bea
	mov rdx, qword ptr [rip + synced_vehicle_table]
	xor eax, eax
	push 1
	pop rcx
	xor esi, esi
.Le1ba0:
	cmp rsi, 3200
	je .Le1be9
	cmp byte ptr [rdx + rsi + 72], 0
	je .Le1bb6
	cmp qword ptr [rdx + rsi], rdi
	je .Le1be7
.Le1bb6:
	cmp byte ptr [rdx + rsi + 6472], 0
	je .Le1bca
	cmp qword ptr [rdx + rsi + 6400], rdi
	je .Le1be7
.Le1bca:
	cmp byte ptr [rdx + rsi + 12872], 0
	je .Le1bde
	cmp qword ptr [rdx + rsi + 12800], rdi
	je .Le1be7
.Le1bde:
	add rsi, 200
	jmp .Le1ba0
.Le1be7:
	mov eax, ecx
.Le1be9:
	ret
.Le1bea:
	xor eax, eax
	ret
	.size is_entity_shared_car, . - is_entity_shared_car
.endif

// Zeroes the large remote vehicle state block.
.ifndef FROM_C_clear_vehicle_sync_state
	.section .text.clear_vehicle_sync_state,"ax",@progbits
	.globl clear_vehicle_sync_state
	.type clear_vehicle_sync_state,@function
clear_vehicle_sync_state:
	mov rdx, qword ptr [rip + online_sync_data]
	mov ecx, 59376
	xor eax, eax
	mov rdi, rdx
	rep stosd dword ptr es:[rdi], eax
	mov byte ptr [rdx + 89], -1
	ret
	.size clear_vehicle_sync_state, . - clear_vehicle_sync_state
.endif

// Tells whether the local player sits in any seat of a vehicle.
.ifndef FROM_C_is_player_inside_vehicle
	.section .text.is_player_inside_vehicle,"ax",@progbits
	.globl is_player_inside_vehicle
	.type is_player_inside_vehicle,@function
is_player_inside_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	test rax, rax
	je .L118afb
	mov r12d, 131071
	and r12d, dword ptr [rax + 156]
	mov rdi, rbx
	call get_vehicle_seat_count
	mov r14d, eax
	xor r15d, r15d
.L118acb:
	cmp r15d, r14d
	setbe al
	cmp r15d, 16
	setb r13b
	and r13b, al
	cmp r13b, 1
	jne .L118af5
	mov rdi, rbx
	mov esi, r15d
	call get_vehicle_seat_occupant
	inc r15d
	cmp eax, r12d
	jne .L118acb
.L118af5:
	movzx eax, r13b
	jmp .L118afd
.L118afb:
	xor eax, eax
.L118afd:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_player_inside_vehicle, . - is_player_inside_vehicle
.endif

// Returns which seat a ped occupies in a vehicle, or 255.
.ifndef FROM_C_get_ped_seat_in_vehicle
	.section .text.get_ped_seat_in_vehicle,"ax",@progbits
	.globl get_ped_seat_in_vehicle
	.type get_ped_seat_in_vehicle,@function
get_ped_seat_in_vehicle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov rbx, rdi
	push 3
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L118ccd
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_4029D0
	call rax
	mov rbx, rax
	jmp .L118ccf
.L118ccd:
	xor ebx, ebx
.L118ccf:
	mov rdi, rbx
	call is_valid_pointer
	mov ecx, eax
	mov eax, 255
	test r14, r14
	je .L118d1b
	test ecx, ecx
	je .L118d1b
	mov edx, dword ptr [r14 + 156]
	xor ecx, ecx
.L118cf0:
	cmp rcx, 16
	je .L118d1b
	mov esi, dword ptr [rbx + 4*rcx + 132]
	xor esi, edx
	test esi, 131071
	je .L118d0c
	inc rcx
	jmp .L118cf0
.L118d0c:
	movzx edx, byte ptr [rbx + 64]
	xor eax, eax
	lea esi, [rcx + 1]
	cmp rdx, rcx
	cmovne eax, esi
.L118d1b:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_ped_seat_in_vehicle, . - get_ped_seat_in_vehicle
.endif

// Packs the positions of up to 12 vehicle parts into bytes.
.ifndef FROM_C_read_vehicle_door_states
	.section .text.read_vehicle_door_states,"ax",@progbits
	.globl read_vehicle_door_states
	.type read_vehicle_door_states,@function
read_vehicle_door_states:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rsi
	push 15
	pop rsi
	call get_entity_extension
	xor r12d, r12d
	test rax, rax
	je .L118d5a
	mov rbx, qword ptr [rax + 48]
	mov eax, dword ptr [rax + 36]
	cmp eax, 12
	push 12
	pop rcx
	cmovl ecx, eax
	mov dword ptr [rbp - 44], ecx
	jmp .L118d63
.L118d5a:
	xor ebx, ebx
	mov dword ptr [rbp - 44], 0
.L118d63:
	mov rax, qword ptr [rbp - 56]
	mov r14, rbx
	add r14, 8
	or word ptr [rax + 4], -1
	or dword ptr [rax], -1
.L118d76:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L118e10
	cmp r12d, dword ptr [rbp - 44]
	jge .L118e10
	mov r13d, dword ptr [r14 + 88]
	cmp r13, 5
	ja .L118dfd
	mov r15, qword ptr [r14]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L118dfd
	vmovss xmm0, dword ptr [r15 + 8]
	vxorps xmm2, xmm2, xmm2
	vmovss xmm3, dword ptr [rip + int_240138]
	mov rcx, qword ptr [rbp - 56]
	vsubss xmm1, xmm0, xmm0
	vcmpeqss xmm1, xmm1, xmm2
	vandps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm1, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x0d,0x73,0x77,0x12,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x0d,0xc6,0x79,0x12,0x00
.endif
	vcmpltss xmm0, xmm0, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_240138]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vcvttss2si eax, xmm0
	mov byte ptr [rcx + r13], al
.L118dfd:
	mov eax, 192
	inc r12d
	add r14, rax
	add rbx, rax
	jmp .L118d76
.L118e10:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_vehicle_door_states, . - read_vehicle_door_states
.endif

// Releases models and deletes all vehicle copies of other players, then clears them.
.ifndef FROM_C_cleanup_remote_vehicles
	.section .text.cleanup_remote_vehicles,"ax",@progbits
	.globl cleanup_remote_vehicles
	.type cleanup_remote_vehicles,@function
cleanup_remote_vehicles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	vmovups ymm0, ymmword ptr [rip + remote_vehicle_sync_state]
	xor r15d, r15d
	lea r12, [rip + remote_entity_slots]
	vmovups ymmword ptr [rbp - 64], ymm0
	push 1
	pop rbx
.L118f02:
	cmp r15, 3360
	je .L118f79
	cmp byte ptr [r15 + r12 + 1612], 0
	je .L118f39
	cmp byte ptr [r15 + r12 + 1416], 0
	jne .L118f39
	mov edi, dword ptr [r15 + r12 + 1546]
	vzeroupper
	call find_catalog_weapon_hash
	mov rdi, rax
	call release_model_by_hash
.L118f39:
	cmp byte ptr [r15 + r12 + 1416], 0
	je .L118f70
	cmp byte ptr [r15 + r12 + 1616], 0
	jne .L118f70
	lea r14, [r15 + r12 + 1344]
	mov rdi, r14
	vzeroupper
	call is_remote_entity_still_ours
	test eax, eax
	je .L118f70
	mov rdi, qword ptr [r14]
	mov esi, ebx
	call delete_remote_vehicle_copy
.L118f70:
	add r15, 280
	jmp .L118f02
.L118f79:
	lea rdi, [rip + remote_entity_slots]
	mov ecx, 14960
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	vmovups ymm0, ymmword ptr [rbp - 64]
	vmovups ymmword ptr [rip + remote_vehicle_sync_state], ymm0
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size cleanup_remote_vehicles, . - cleanup_remote_vehicles
.endif

// Restores a vehicle's siren and state and clears its record.
.ifndef FROM_C_release_borrowed_vehicle_entry
	.section .text.release_borrowed_vehicle_entry,"ax",@progbits
	.globl release_borrowed_vehicle_entry
	.type release_borrowed_vehicle_entry,@function
release_borrowed_vehicle_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea r14, [rdi + 8]
	mov rbx, rdi
	mov rdi, r14
	call get_entity_from_handle
	mov rdi, qword ptr [rbx]
	cmp rax, rdi
	jne .L119014
	cmp byte ptr [rbx + 28], 0
	je .L118ff6
	call get_vehicle_light_component
	test rax, rax
	je .L118ff6
	mov rdi, rax
	xor esi, esi
	xor edx, edx
	call apply_vehicle_light_bits
.L118ff6:
	test byte ptr [rbx + 32], 2
	je .L119014
	push 2
	pop rdx
	mov edi, NATIVE_STOP_VEHICLE_HORN
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L119014:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 16], ymm0
	vmovups ymmword ptr [rbx], ymm0
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size release_borrowed_vehicle_entry, . - release_borrowed_vehicle_entry
.endif

// Returns a vehicle's component of type 28.
.ifndef FROM_C_get_vehicle_light_component
	.section .text.get_vehicle_light_component,"ax",@progbits
	.globl get_vehicle_light_component
	.type get_vehicle_light_component,@function
get_vehicle_light_component:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L119041
	push 28
	pop rsi
	call get_entity_extension
	mov rbx, rax
	jmp .L119043
.L119041:
	xor ebx, ebx
.L119043:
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
	.size get_vehicle_light_component, . - get_vehicle_light_component
.endif

// Applies changed on and off bits of a vehicle's parts from another player.
.ifndef FROM_C_apply_vehicle_light_bits
	.section .text.apply_vehicle_light_bits,"ax",@progbits
	.globl apply_vehicle_light_bits
	.type apply_vehicle_light_bits,@function
apply_vehicle_light_bits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov ebx, edx
	mov r15, rdi
	lea r14, [rip + online_vehicles_data_2727a0]
	xor r12d, r12d
	mov dword ptr [rbp - 44], esi
.L119083:
	cmp r12, 16
	je .L119148
	mov edi, r12d
	call get_cached_part_bit_index
	test eax, eax
	js .L11913c
	mov rcx, qword ptr [r15 + 32]
	shrx edx, dword ptr [rbp - 44], r12d
	test ebx, ebx
	shrx r13, rcx, rax
	cmovne r13d, edx
	and r13d, 1
	bt rcx, rax
	mov ecx, r13d
	sbb ecx, 0
	jne .L1190d3
	mov rcx, qword ptr [r15 + 40]
	mov eax, eax
	bt rcx, rax
	mov ecx, ebx
	sbb ecx, 0
	je .L11913c
.L1190d3:
	mov eax, dword ptr [r14]
	mov dword ptr [rbp - 48], eax
	push 9
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L11913c
	vxorps xmm0, xmm0, xmm0
	lea rax, [rbp - 176]
	mov rdi, r15
	lea rsi, [rbp - 48]
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsp + 16], rax
	vmovups xmmword ptr [rsp], xmm0
	and qword ptr [rsp + 24], 0
	push 4
	pop rdx
	mov ecx, r13d
	push 1
	pop r8
	mov r9d, ebx
	mov eax, GAME_CODE_68BF90
	vzeroupper
	call rax
.L11913c:
	inc r12
	add r14, 4
	jmp .L119083
.L119148:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_vehicle_light_bits, . - apply_vehicle_light_bits
.endif

// Returns and caches the bit index of a named vehicle part.
.ifndef FROM_C_get_cached_part_bit_index
	.section .text.get_cached_part_bit_index,"ax",@progbits
	.globl get_cached_part_bit_index
	.type get_cached_part_bit_index,@function
get_cached_part_bit_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, qword ptr [rip + online_part_cache]
	movsxd r15, edi
	mov al, byte ptr [r14 + r15 + 8576]
	test al, al
	jne .L1191b6
	mov rbx, qword ptr [GAME_D056530]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1191ac
	lea rax, [rip + online_vehicles_data_2727a0]
	mov esi, dword ptr [GAME_D056528]
	mov rdi, rbx
	mov edx, dword ptr [rax + 4*r15]
	call find_name_index_in_table
	inc al
	jmp .L1191ae
.L1191ac:
	xor eax, eax
.L1191ae:
	mov byte ptr [r14 + r15 + 8576], al
.L1191b6:
	movsx eax, al
	dec eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_cached_part_bit_index, . - get_cached_part_bit_index
.endif

// Deletes a car copy, or hands it to the game when someone is inside.
.ifndef FROM_C_delete_remote_vehicle_copy
	.section .text.delete_remote_vehicle_copy,"ax",@progbits
	.globl delete_remote_vehicle_copy
	.type delete_remote_vehicle_copy,@function
delete_remote_vehicle_copy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r12d, esi
	mov rbx, rdi
	push 1
	pop r15
	mov esi, r15d
	call is_vehicle_occupied
	test eax, eax
	je .L1196ab
	xor r14d, r14d
	test r12d, r12d
	je .L11970e
	lea rsi, [rbp - 48]
	mov rdi, rbx
	call get_entity_script_handle
	mov rdi, rbx
	call is_player_inside_vehicle
	test eax, eax
	je .L1196f3
.L119680:
	mov rdi, rbx
	call call_delete_entity_native
	inc dword ptr [rip + online_vehicles_int_2cee60]
	call get_free_vehicle_budget
	mov edx, eax
	lea rdi, [rip + aRvCarXRefusedD]
	mov rsi, rbx
	xor eax, eax
	xor r14d, r14d
	call write_log_line
	jmp .L11970e
.L1196ab:
	mov rdi, rbx
	test r12d, r12d
	je .L119702
	call get_vehicle_pool_handle
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov edx, dword ptr [rcx + 247184]
	lea esi, [rdx + 1]
	and edx, 63
	mov dword ptr [rcx + 247184], esi
	mov dword ptr [rcx + 4*rdx + 246928], eax
	mov rax, qword ptr [rcx + 19168]
	mov qword ptr [rcx + 247192], rax
.L1196e6:
	mov rdi, rbx
	call remove_entity_from_world
	mov r14d, r15d
	jmp .L11970e
.L1196f3:
	lea rdi, [rbp - 48]
	call add_to_abandoned_list
	test eax, eax
	je .L119680
	jmp .L11970e
.L119702:
	call is_entity_type_state_three
	xor r14d, r14d
	test eax, eax
	je .L1196e6
.L11970e:
	mov eax, r14d
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size delete_remote_vehicle_copy, . - delete_remote_vehicle_copy
.endif

// Tells whether any seat holds a ped, optionally only players or dead ones.
.ifndef FROM_C_is_vehicle_occupied
	.section .text.is_vehicle_occupied,"ax",@progbits
	.globl is_vehicle_occupied
	.type is_vehicle_occupied,@function
is_vehicle_occupied:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov edi, GAME_E0DBCB0
	mov ebx, esi
	call read_game_global_pointer
	mov rdi, r14
	mov qword ptr [rbp - 48], rax
	call get_vehicle_seat_count
	mov r12d, eax
	xor r13d, r13d
.L11974d:
	cmp r13d, r12d
	setbe al
	cmp r13d, 16
	setb r15b
	and r15b, al
	cmp r15b, 1
	jne .L11979d
	mov rdi, r14
	mov esi, r13d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L119798
	mov edi, eax
	call get_ped_by_pool_index
	test ebx, ebx
	je .L11979d
	test rax, rax
	je .L119798
	cmp rax, qword ptr [rbp - 48]
	je .L11979d
	mov rdi, rax
	call is_entity_type_state_three
	test eax, eax
	jne .L11979d
.L119798:
	inc r13d
	jmp .L11974d
.L11979d:
	movzx eax, r15b
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_vehicle_occupied, . - is_vehicle_occupied
.endif

// Thunk to the player-in-vehicle test.
.ifndef FROM_C_thunk_is_player_inside
	.section .text.thunk_is_player_inside,"ax",@progbits
	.globl thunk_is_player_inside
	.type thunk_is_player_inside,@function
thunk_is_player_inside:
	jmp is_player_inside_vehicle
	.size thunk_is_player_inside, . - thunk_is_player_inside
.endif

// Remembers a vehicle that could not be deleted in a list of 256.
.ifndef FROM_C_add_to_abandoned_list
	.section .text.add_to_abandoned_list,"ax",@progbits
	.globl add_to_abandoned_list
	.type add_to_abandoned_list,@function
add_to_abandoned_list:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rcx, qword ptr [rdi]
	mov rbx, rdi
	push -1
	pop r14
	lea rdx, [rip + online_vehicles_data_2e64e8]
	xor esi, esi
	push 1
	pop rax
.L1197dc:
	cmp rsi, 256
	je .L119811
	mov rdi, qword ptr [rdx - 8]
	cmp rdi, rcx
	jne .L1197fb
	mov r8, qword ptr [rdx]
	cmp r8, qword ptr [rbx + 8]
	je .L119896
.L1197fb:
	test r14d, r14d
	jns .L119808
	or rdi, qword ptr [rdx]
	jne .L119808
	mov r14d, esi
.L119808:
	inc rsi
	add rdx, 24
	jmp .L1197dc
.L119811:
	test r14d, r14d
	js .L11988c
	mov eax, r14d
	lea rdx, [rip + abandoned_entity_list]
	imul rax, rax, 24
	mov qword ptr [rax + rdx], rcx
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rax + rdx + 8], rcx
	and qword ptr [rax + rdx + 16], 0
	cmp qword ptr [rip + synced_vehicle_table], 0
	je .L11988c
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L11988c
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	call get_vehicle_pool_handle
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov edx, dword ptr [rcx + 247184]
	lea esi, [rdx + 1]
	and edx, 63
	mov dword ptr [rcx + 247184], esi
	mov dword ptr [rcx + 4*rdx + 246928], eax
	mov rax, qword ptr [rcx + 19168]
	mov qword ptr [rcx + 247192], rax
.L11988c:
	not r14d
	shr r14d, 31
	mov eax, r14d
.L119896:
	pop rbx
	pop r14
	pop rbp
	ret
	.size add_to_abandoned_list, . - add_to_abandoned_list
.endif

// Returns the game's vehicle limit plus the menu's added amount.
.ifndef FROM_C_get_free_vehicle_budget
	.section .text.get_free_vehicle_budget,"ax",@progbits
	.globl get_free_vehicle_budget
	.type get_free_vehicle_budget,@function
get_free_vehicle_budget:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, dword ptr [GAME_D064B00]
	mov edi, GAME_D036160
	call read_game_global_pointer
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	mov edx, 0
	test ecx, ecx
	je .L1198ff
	mov edx, dword ptr [rbx + 100]
.L1198ff:
	cmp r14d, 2147483649
	cmovb eax, r14d
	add eax, edx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_free_vehicle_budget, . - get_free_vehicle_budget
.endif

// Updates which of 32 bits are claimed for a vehicle and remembers the handle.
.ifndef FROM_C_update_shared_control_bits
	.section .text.update_shared_control_bits,"ax",@progbits
	.globl update_shared_control_bits
	.type update_shared_control_bits,@function
update_shared_control_bits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, edx
	mov rbx, rdi
	test edx, edx
	je .L119971
	mov edi, GAME_CODE_5421A0
	call get_entity_component_checked
	jmp .L119973
.L119971:
	xor eax, eax
.L119973:
	mov rcx, qword ptr [rip + online_control_state]
	mov edx, dword ptr [rcx + 5664]
	mov r13d, edx
	not r13d
	test rax, rax
	je .L119996
	mov eax, dword ptr [rax + 1552]
	andn r13d, eax, r13d
.L119996:
	and r13d, r14d
	andn edx, r14d, edx
	mov r12d, r13d
	or r12d, edx
	je .L119a08
	xor r14d, r14d
	mov dword ptr [rbp - 44], edx
	push 3
	pop r15
.L1199b0:
	cmp r14, 32
	je .L1199fe
	bt r12d, r14d
	jae .L1199f9
	push 1
	pop rax
	mov rsi, qword ptr [rip + online_control_state]
	mov ecx, 5672
	shlx eax, eax, r14d
	mov edi, NATIVE_SET_PED_MELEE_ACTION_DISABLE_FLAG
	mov edx, r15d
	add rsi, rcx
	test eax, r13d
	mov eax, NATIVE_CLEAR_PED_MELEE_ACTION_DISABLE_FLAG
	mov rcx, r14
	cmove rdi, rax
	cmovne rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1199f9:
	inc r14
	jmp .L1199b0
.L1199fe:
	mov rcx, qword ptr [rip + online_control_state]
	mov edx, dword ptr [rbp - 44]
.L119a08:
	test r13d, r13d
	je .L119a22
	mov rax, qword ptr [rbx]
	mov qword ptr [rcx + 5672], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rcx + 5680], rax
.L119a22:
	or r13d, dword ptr [rcx + 5664]
	andn eax, edx, r13d
	mov dword ptr [rcx + 5664], eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_shared_control_bits, . - update_shared_control_bits
.endif

// Unsure: undoes lights, doors and parts applied to a remote player's vehicle and clears the record.
.ifndef FROM_C_reset_remote_vehicle_effects
	.section .text.reset_remote_vehicle_effects,"ax",@progbits
	.globl reset_remote_vehicle_effects
	.type reset_remote_vehicle_effects,@function
reset_remote_vehicle_effects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp qword ptr [rdi + 16], 0
	mov rbx, rdi
	je .L119cea
	lea r14, [rbx + 32]
	mov rdi, r14
	call get_entity_from_handle
	mov r15, qword ptr [rbx + 16]
	cmp rax, r15
	jne .L119cdf
	test rax, rax
	je .L119cea
	cmp byte ptr [rbx + 1], 0
	je .L119c12
	push 9
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L119c12
	mov rdi, r15
	call get_vehicle_audio_component
	test rax, rax
	je .L119c12
	vxorps xmm0, xmm0, xmm0
	mov rdi, rax
	mov esi, 1960173713
	mov r15, rax
	call set_vehicle_named_parameter
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	mov esi, 3925955036
	call set_vehicle_named_parameter
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	mov esi, 243491644
	call set_vehicle_named_parameter
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	mov esi, 673079717
	call set_vehicle_named_parameter
.L119c12:
	cmp byte ptr [rbx + 7], 0
	je .L119c30
	push 2
	pop rdx
	mov edi, NATIVE_STOP_VEHICLE_HORN
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L119c30:
	cmp byte ptr [rbx + 8], 0
	je .L119c4e
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_BURNOUT
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L119c4e:
	cmp byte ptr [rbx + 12], 0
	je .L119c89
	push 4
	pop r15
	push 1
	pop rcx
	mov edi, NATIVE_SET_VEHICLE_INDICATOR_LIGHTS
	mov rsi, r14
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_VEHICLE_INDICATOR_LIGHTS
	mov rsi, r14
	mov edx, r15d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L119c89:
	cmp byte ptr [rbx + 10], 0
	je .L119ca7
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_FULLBEAM
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L119ca7:
	cmp byte ptr [rbx + 9], 0
	je .L119cb7
	mov rdi, r14
	xor esi, esi
	call set_ped_movement_override
.L119cb7:
	cmp byte ptr [rbx + 11], 0
	je .L119cdb
	cmp byte ptr [rbx + 6], 0
	je .L119cdb
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_SPECIAL_LIGHTS
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L119cdb:
	mov r15, qword ptr [rbx + 16]
.L119cdf:
	test r15, r15
	je .L119cea
	inc dword ptr [rip + online_vehicles_int_2ceed8]
.L119cea:
	mov al, byte ptr [rbx]
	mov rcx, qword ptr [rbx + 24]
	mov edx, dword ptr [rbx + 72]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	vmovups ymmword ptr [rbx + 56], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	mov byte ptr [rbx], al
	mov qword ptr [rbx + 24], rcx
	mov dword ptr [rbx + 72], edx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size reset_remote_vehicle_effects, . - reset_remote_vehicle_effects
.endif

// Unsure: returns a vehicle's component of type 12.
.ifndef FROM_C_get_vehicle_audio_component
	.section .text.get_vehicle_audio_component,"ax",@progbits
	.globl get_vehicle_audio_component
	.type get_vehicle_audio_component,@function
get_vehicle_audio_component:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L119d43
	mov rbx, rdi
	call is_entity_vehicle
	test eax, eax
	je .L119d43
	push 12
	pop rsi
	mov rdi, rbx
	call get_entity_extension
	mov rbx, rax
	jmp .L119d45
.L119d43:
	xor ebx, ebx
.L119d45:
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
	.size get_vehicle_audio_component, . - get_vehicle_audio_component
.endif

// Unsure: sets one hashed float parameter on a vehicle component.
.ifndef FROM_C_set_vehicle_named_parameter
	.section .text.set_vehicle_named_parameter,"ax",@progbits
	.globl set_vehicle_named_parameter
	.type set_vehicle_named_parameter,@function
set_vehicle_named_parameter:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	vmovd eax, xmm0
	mov r14, rdi
	mov edi, GAME_EAB6F10
	mov ebx, esi
	mov qword ptr [rbp - 24], rax
	mov eax, GAME_CODE_401050
	call rax
	vmovsd xmm0, qword ptr [rbp - 24]
	shl rbx, 32
	mov eax, GAME_CODE_A48CD0
	mov rdi, r14
	xor edx, edx
	mov ecx, 131072
	mov rsi, rbx
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp rax
	.size set_vehicle_named_parameter, . - set_vehicle_named_parameter
.endif

// Counts vehicles held for others and adjusts the added vehicle limit.
.ifndef FROM_C_update_borrowed_vehicle_budget
	.section .text.update_borrowed_vehicle_budget,"ax",@progbits
	.globl update_borrowed_vehicle_budget
	.type update_borrowed_vehicle_budget,@function
update_borrowed_vehicle_budget:
	test esi, esi
	mov rdx, qword ptr [rip + world_copy_table]
	setne al
	test rdi, rdi
	setne cl
	xor esi, esi
	xor r8d, r8d
	and cl, al
	xor eax, eax
.L11a156:
	cmp r8, 256
	setb r9b
	test cl, r9b
	je .L11a19c
	xor r9d, r9d
	cmp dword ptr [rdi + 4*r8 + 416768], 0
	je .L11a190
	cmp dword ptr [rdx + 4*r8 + 186816], 0
	je .L11a190
	xor r9d, r9d
	cmp word ptr [rdx + 4*rsi + 108428], 61440
	setb r9b
.L11a190:
	add eax, r9d
	inc r8
	add rsi, 76
	jmp .L11a156
.L11a19c:
	test rdi, rdi
	je .L11a1d8
	cmp eax, dword ptr [rdi + 418688]
	je .L11a1d8
	mov ecx, dword ptr [GAME_D064B00]
	xor edx, edx
	cmp ecx, 2147483649
	cmovb edx, ecx
	sub eax, dword ptr [rdi + 418688]
	cmp eax, edx
	cmovge eax, edx
	mov ecx, eax
	neg ecx
	lock
	add dword ptr [GAME_D064B00], ecx
	add dword ptr [rdi + 418688], eax
.L11a1d8:
	ret
	.size update_borrowed_vehicle_budget, . - update_borrowed_vehicle_budget
.endif

// Deletes a synced vehicle unless it holds a player or dead ped, counting its passengers.
.ifndef FROM_C_delete_synced_vehicle_copy
	.section .text.delete_synced_vehicle_copy,"ax",@progbits
	.globl delete_synced_vehicle_copy
	.type delete_synced_vehicle_copy,@function
delete_synced_vehicle_copy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15d, esi
	mov rbx, rdi
	call is_entity_type_state_three
	xor r14d, r14d
	test eax, eax
	jne .L11a976
	push 1
	pop rsi
	mov rdi, rbx
	call is_vehicle_occupied
	test eax, eax
	jne .L11a976
	mov eax, r15d
	lea r14, [rbp - 64]
	xor r13d, r13d
	sar eax, 31
	andn r12d, eax, r15d
	xor r15d, r15d
.L11a8ff:
	cmp r12, r13
	je .L11a935
	mov rax, qword ptr [rip + world_copy_table]
	cmp qword ptr [rax + 8*r13 + 656968], rbx
	jne .L11a930
	mov rdi, qword ptr [rax + 8*r13 + 651848]
	mov rsi, r14
	call get_entity_script_handle
	mov rdi, r14
	call delete_entity_by_handle
	inc r15d
.L11a930:
	inc r13
	jmp .L11a8ff
.L11a935:
	mov rax, qword ptr [rip + world_copy_table]
	lea rsi, [rbp - 64]
	mov rdi, rbx
	mov ecx, dword ptr [rax + 669000]
	lea ecx, [r15 + rcx + 1]
	mov dword ptr [rax + 669000], ecx
	call get_entity_script_handle
	test r15d, r15d
	je .L11a969
	lea rdi, [rbp - 64]
	call add_to_abandoned_list
	jmp .L11a973
.L11a969:
	mov rdi, rbx
	xor esi, esi
	call delete_remote_vehicle_copy
.L11a973:
	mov r14d, eax
.L11a976:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size delete_synced_vehicle_copy, . - delete_synced_vehicle_copy
.endif

// Unsure: toggles a script state on a remote vehicle copy only when it changes.
.ifndef FROM_C_set_vehicle_hidden_state
	.section .text.set_vehicle_hidden_state,"ax",@progbits
	.globl set_vehicle_hidden_state
	.type set_vehicle_hidden_state,@function
set_vehicle_hidden_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, esi
	mov rbx, rdi
	test esi, esi
	jne .L11aceb
	mov rdi, rbx
	call leave_remote_seat_state
.L11aceb:
	test r14d, r14d
	mov rdi, rbx
	setne r15b
	call is_remote_entity_still_ours
	test eax, eax
	setne al
	and r15b, al
	cmp byte ptr [rbx + 96], r15b
	setne cl
	and cl, al
	cmp cl, 1
	jne .L11ad32
	lea rsi, [rbx + 8]
	cmp r14d, 1
	push 1
	pop r8
	sbb r8, -1
	push 4
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_INDIVIDUAL_DOORS_LOCKED
	xor ecx, ecx
	xor r9d, r9d
	call call_native_int
.L11ad32:
	mov byte ptr [rbx + 96], r15b
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_vehicle_hidden_state, . - set_vehicle_hidden_state
.endif

// Clears the shared record linked to a vehicle copy.
.ifndef FROM_C_free_vehicle_copy_shared_record
	.section .text.free_vehicle_copy_shared_record,"ax",@progbits
	.globl free_vehicle_copy_shared_record
	.type free_vehicle_copy_shared_record,@function
free_vehicle_copy_shared_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	movzx edi, byte ptr [rdi + 80]
	test edi, edi
	je .L11ad5d
	dec edi
	call clear_entity_shared_record
	mov byte ptr [rbx + 80], 0
.L11ad5d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size free_vehicle_copy_shared_record, . - free_vehicle_copy_shared_record
.endif

// Restores invincibility and collision on a borrowed entity and clears its record.
.ifndef FROM_C_restore_borrowed_entity_flags
	.section .text.restore_borrowed_entity_flags,"ax",@progbits
	.globl restore_borrowed_entity_flags
	.type restore_borrowed_entity_flags,@function
restore_borrowed_entity_flags:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	je .L11ada7
	lea rsi, [rbp - 20]
	call is_live_vehicle_pointer
	test eax, eax
	je .L11ada7
	mov eax, dword ptr [rbp - 20]
	cmp eax, dword ptr [rbx + 32]
	jne .L11ada7
	lea r14, [rbx + 8]
	xor esi, esi
	mov rdi, r14
	call set_copy_invincible
	mov rdi, r14
	xor esi, esi
	call set_copy_protection_flags
.L11ada7:
	and qword ptr [rbx + 32], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size restore_borrowed_entity_flags, . - restore_borrowed_entity_flags
.endif

// Sets invincibility on an entity.
.ifndef FROM_C_set_copy_invincible
	.section .text.set_copy_invincible,"ax",@progbits
	.globl set_copy_invincible
	.type set_copy_invincible,@function
set_copy_invincible:
	mov rax, rdi
	mov ecx, esi
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, rax
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_int
	.size set_copy_invincible, . - set_copy_invincible
.endif

// Sets two protection flags on an entity.
.ifndef FROM_C_set_copy_protection_flags
	.section .text.set_copy_protection_flags,"ax",@progbits
	.globl set_copy_protection_flags
	.type set_copy_protection_flags,@function
set_copy_protection_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r14d, esi
	push 3
	pop r15
	mov edi, NATIVE_SET_DISABLE_VEHICLE_ENGINE_FIRES
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_DISABLE_VEHICLE_PETROL_TANK_FIRES
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
	.size set_copy_protection_flags, . - set_copy_protection_flags
.endif

// Writes a copy's entity index into the shared table.
.ifndef FROM_C_publish_vehicle_copy_id
	.section .text.publish_vehicle_copy_id,"ax",@progbits
	.globl publish_vehicle_copy_id
	.type publish_vehicle_copy_id,@function
publish_vehicle_copy_id:
	xor ecx, ecx
	cmp byte ptr [rdi + 72], 0
	mov rax, rdi
	je .L11b6cf
	cmp byte ptr [rax + 272], 0
	jne .L11b6cf
	mov rcx, qword ptr [rax]
	mov ecx, dword ptr [rcx + 156]
.L11b6cf:
	mov rsi, qword ptr [rsi + 136]
	lea rdx, [rip + remote_entity_slots]
	sub rax, rdx
	add rax, -1344
	push 70
	pop rdi
	cqo
	idiv rdi
	mov dword ptr [rsi + rax + 416720], ecx
	ret
	.size publish_vehicle_copy_id, . - publish_vehicle_copy_id
.endif

// Removes one synced vehicle record and its index marks.
.ifndef FROM_C_clear_synced_vehicle_entry
	.section .text.clear_synced_vehicle_entry,"ax",@progbits
	.globl clear_synced_vehicle_entry
	.type clear_synced_vehicle_entry,@function
clear_synced_vehicle_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, rdi
	sub rax, qword ptr [rip + online_receive_state]
	mov ecx, 440
	mov rbx, rdi
	cqo
	idiv rcx
	mov r14, rax
	call free_vehicle_entry_parts
	movzx edi, word ptr [rbx]
	mov r15, qword ptr [rip + online_receive_state]
	call map_network_id_to_index
	cdqe
	xor ecx, ecx
	mov rdi, rbx
	mov byte ptr [r15 + rax + 109864], cl
	movsxd rax, r14d
	mov byte ptr [r15 + rax + 109616], cl
	mov byte ptr [r15 + rax + 109368], cl
	mov byte ptr [r15 + rax + 109120], cl
	mov ecx, 440
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size clear_synced_vehicle_entry, . - clear_synced_vehicle_entry
.endif

// Frees all eight part records of a synced vehicle.
.ifndef FROM_C_free_vehicle_entry_parts
	.section .text.free_vehicle_entry_parts,"ax",@progbits
	.globl free_vehicle_entry_parts
	.type free_vehicle_entry_parts,@function
free_vehicle_entry_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	lea r14, [rdi + 152]
	push 8
	pop r15
.L11d7b0:
	sub r15, 1
	jb .L11d7ca
	mov rdi, r14
	call free_entry_part_blocks
	and word ptr [r14 + 28], 0
	add r14, 36
	jmp .L11d7b0
.L11d7ca:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 120], ymm0
	vmovups ymmword ptr [rbx + 88], ymm0
	vmovups ymmword ptr [rbx + 56], ymm0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size free_vehicle_entry_parts, . - free_vehicle_entry_parts
.endif

// Reads a bit-packed vehicle message into a state structure.
.ifndef FROM_C_decode_vehicle_state_packet
	.section .text.decode_vehicle_state_packet,"ax",@progbits
	.globl decode_vehicle_state_packet
	.type decode_vehicle_state_packet,@function
decode_vehicle_state_packet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	lea rax, [rbp - 112]
	shl edx, 3
	vxorps xmm0, xmm0, xmm0
	mov rbx, rdi
	xor r14d, r14d
	mov qword ptr [rax], rsi
	and dword ptr [rax + 8], 0
	mov dword ptr [rax + 12], edx
	vmovups xmmword ptr [rax + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rdi + 28], ymm0
	vmovups ymmword ptr [rdi], ymm0
	push 3
	pop rdx
	mov rdi, rax
	xor esi, esi
	vzeroupper
	call transfer_packet_bits
	cmp eax, 3
	jne .L11dbd1
	lea r14, [rbp - 112]
	mov rsi, rbx
	mov rdi, r14
	call serialize_vehicle_flags
	lea r13, [rbx + 60]
	push 2
	pop r15
	lea r12, [rbp - 80]
.L11daff:
	mov rdi, r14
	xor esi, esi
	mov edx, r15d
	vzeroupper
	call transfer_packet_bits
	mov ecx, dword ptr [rbp - 92]
	test eax, eax
	je .L11dbc3
	test ecx, ecx
	jne .L11dbc3
	and qword ptr [rbp - 48], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 80], ymm0
	mov byte ptr [rbp - 49], 127
	cmp eax, 3
	je .L11db63
	cmp eax, 1
	jne .L11db77
	mov rax, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	mov qword ptr [rsp + 32], rax
	vmovups ymm0, ymmword ptr [rbp - 80]
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call serialize_vehicle_part_list
	jmp .L11daff
.L11db63:
	movsxd rax, dword ptr [rbx + 56]
	test rax, rax
	je .L11dbce
	imul rax, rax, 40
	lea rdx, [rbx + rax + 20]
	jmp .L11db79
.L11db77:
	xor edx, edx
.L11db79:
	mov rdi, r14
	mov rsi, r12
	vzeroupper
	call serialize_vehicle_part_record
	cmp dword ptr [rbp - 92], 0
	jne .L11daff
	movsxd rax, dword ptr [rbx + 56]
	cmp rax, 127
	jg .L11daff
	lea ecx, [rax + 1]
	imul rax, rax, 40
	mov dword ptr [rbx + 56], ecx
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [r13 + rax + 32], rcx
	vmovups ymm0, ymmword ptr [rbp - 80]
	vmovups ymmword ptr [r13 + rax], ymm0
	jmp .L11daff
.L11dbc3:
	xor r14d, r14d
	test ecx, ecx
	sete r14b
	jmp .L11dbd1
.L11dbce:
	xor r14d, r14d
.L11dbd1:
	mov eax, r14d
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size decode_vehicle_state_packet, . - decode_vehicle_state_packet
.endif

// Fills a compact record with a vehicle's damage and state for sending.
.ifndef FROM_C_capture_vehicle_part_state
	.section .text.capture_vehicle_part_state,"ax",@progbits
	.globl capture_vehicle_part_state
	.type capture_vehicle_part_state,@function
capture_vehicle_part_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	vxorps xmm0, xmm0, xmm0
	mov r14, rdi
	mov rbx, rdx
	mov r15, rsi
	vmovups ymmword ptr [rbp - 224], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 304], ymm0
	vmovups ymmword ptr [rbp - 336], ymm0
	mov edi, dword ptr [rsi + 624]
	vzeroupper
	call get_wheel_definition
	and dword ptr [rbp - 84], 0
	vxorps xmm0, xmm0, xmm0
	movabs rdx, 1085103073354842112
	xor r12d, r12d
	movzx ecx, word ptr [r15 + 624]
	and word ptr [rbx + 16], 0
	vmovups xmmword ptr [rbx], xmm0
	mov word ptr [rbx + 18], cx
	mov qword ptr [rbx + 27], rdx
	and qword ptr [rbx + 20], 0
	and dword ptr [rbx + 35], 0
	mov byte ptr [rbx + 39], 0
	test rax, rax
	je .L11e26e
	mov rsi, r14
	lea r14, [rbp - 336]
	mov r13, rax
	mov eax, GAME_CODE_85519B0
	mov rdx, r15
	mov qword ptr [rbp - 56], rbx
	mov rdi, r14
	call rax
	mov eax, dword ptr [r14]
	cmp eax, dword ptr [r13]
	jne .L11e26e
	movzx eax, word ptr [r13 + 12]
	mov rbx, r15
	test ax, 1026
	je .L11dd77
	vmovss xmm0, dword ptr [GAME_D1C6644]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L11dd77
	vmovss xmm0, dword ptr [GAME_D1C6644]
	vmovss xmm1, dword ptr [rbp - 308]
	vdivss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 308], xmm0
.L11dd77:
	vmovss xmm0, dword ptr [rbp - 308]
	vxorps xmm2, xmm2, xmm2
	vdivss xmm1, xmm0, dword ptr [rip + int_24078c]
	vsqrtss xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm2, xmm0
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vandps xmm0, xmm0, xmm1
	push 127
	pop rdi
	vxorps xmm1, xmm1, xmm1
	call quantize_value_to_range
	mov rcx, qword ptr [rbp - 56]
	lea r15, [rbx + 280]
	xor r12d, r12d
	mov byte ptr [rcx + 26], al
.L11ddbd:
	cmp r12, 15
	je .L11de8a
	cmp byte ptr [r15 - 11], 0
	je .L11de7a
	mov r13, qword ptr [r15]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L11de7a
	vmovss xmm1, dword ptr [r13 + 112]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jb .L11de7a
	vmovss xmm2, dword ptr [r13 + 116]
	vucomiss xmm2, xmm1
	jbe .L11de13
	vmovss xmm0, dword ptr [r13 + 120]
	vmovss xmm3, dword ptr [r13 + 124]
	jmp .L11de25
.L11de13:
	vmovss xmm0, dword ptr [r13 + 120]
	vmovss xmm3, dword ptr [r13 + 124]
	vucomiss xmm3, xmm0
	jbe .L11de7a
.L11de25:
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [r15 - 44]
	vmovss dword ptr [rbp - 192], xmm3
	push 7
	pop rdi
	call quantize_value_to_range
	vmovss xmm0, dword ptr [r15 - 24]
	vmovss xmm1, dword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 192]
	mov r14d, eax
	push 3
	pop rdi
	call quantize_value_to_range
	mov rcx, qword ptr [rbp - 56]
	shl eax, 3
	or eax, r14d
	shlx eax, eax, r12d
	or ax, word ptr [rcx + 22]
	or eax, 32768
	mov word ptr [rcx + 22], ax
.L11de7a:
	add r12, 5
	add r15, 144
	jmp .L11ddbd
.L11de8a:
	mov edi, dword ptr [rbx + 132]
	lea r14, [rbp - 84]
	mov rsi, r14
	call find_handling_array
	vmovss xmm3, dword ptr [rbp - 224]
	vbroadcastss xmm4, dword ptr [rip + int_240984]
	vmovss xmm0, dword ptr [rbp - 320]
	vmovss xmm1, dword ptr [rbp - 316]
	vmovss xmm2, dword ptr [rbp - 312]
	vmovss xmm7, dword ptr [rip + int_23fd10]
	mov ecx, dword ptr [r14]
	mov r8, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 336]
	mov edx, dword ptr [rbp - 332]
	xor edi, edi
	vmovss dword ptr [rbp - 44], xmm3
	vmovaps xmmword ptr [rbp - 80], xmm4
	vmovss xmm3, dword ptr [rbp - 308]
	vmovss xmm4, dword ptr [rip + int_23fd28]
.L11defc:
	test rax, rax
	je .L11df88
	cmp edi, ecx
	jae .L11df88
	cmp dword ptr [rax], esi
	jne .L11df7b
	cmp dword ptr [rax + 4], edx
	jne .L11df7b
	vmovss xmm5, dword ptr [rax + 16]
	vsubss xmm5, xmm5, xmm0
	vandps xmm5, xmm5, xmmword ptr [rbp - 80]
	vucomiss xmm4, xmm5
	jbe .L11df7b
	vmovss xmm5, dword ptr [rax + 20]
	vsubss xmm5, xmm5, xmm1
	vandps xmm5, xmm5, xmmword ptr [rbp - 80]
	vucomiss xmm4, xmm5
	jbe .L11df7b
	vmovss xmm5, dword ptr [rax + 24]
	vsubss xmm5, xmm5, xmm2
	vandps xmm5, xmm5, xmmword ptr [rbp - 80]
	vucomiss xmm4, xmm5
	jbe .L11df7b
	vmovss xmm5, dword ptr [rax + 112]
	vsubss xmm5, xmm5, dword ptr [rbp - 44]
	vandps xmm5, xmm5, xmmword ptr [rbp - 80]
	vucomiss xmm7, xmm5
	jbe .L11df7b
	vmovss xmm5, dword ptr [rax + 28]
	vsubss xmm5, xmm5, xmm3
	vandps xmm5, xmm5, xmmword ptr [rbp - 80]
	vucomiss xmm4, xmm5
	ja .L11e283
.L11df7b:
	inc edi
	add rax, 144
	jmp .L11defc
.L11df88:
	mov dword ptr [r8 + 4], edx
	xor r14d, r14d
	vmovss xmm0, dword ptr [rbp - 304]
	vmovss xmm4, dword ptr [rbp - 284]
	vmovss xmm6, dword ptr [rbp - 264]
	vaddss xmm5, xmm0, xmm7
	vsubss xmm0, xmm7, xmm0
	vsubss xmm1, xmm5, xmm4
	vsubss xmm3, xmm1, xmm6
	vaddss xmm1, xmm0, xmm4
	vsubss xmm0, xmm0, xmm4
	vsubss xmm2, xmm1, xmm6
	vaddss xmm1, xmm0, xmm6
	vaddss xmm0, xmm5, xmm4
	vmovss dword ptr [rbp - 112], xmm3
	vaddss xmm0, xmm0, xmm6
	vmovss dword ptr [rbp - 108], xmm2
	vmovss dword ptr [rbp - 104], xmm1
	vmovss dword ptr [rbp - 100], xmm0
	push 1
	pop rax
.L11dfe6:
	mov r15d, r14d
	cmp rax, 4
	je .L11e00b
	vmovss xmm4, dword ptr [rbp + 4*rax - 112]
	mov ecx, eax
	vucomiss xmm4, dword ptr [rbp + 4*r15 - 112]
	ja .L11e003
	mov ecx, r14d
.L11e003:
	inc rax
	mov r14d, ecx
	jmp .L11dfe6
.L11e00b:
	vmovss xmm4, dword ptr [rbp - 268]
	vmovss xmm5, dword ptr [rbp - 280]
	vmovss xmm7, dword ptr [rbp - 300]
	vmovss xmm11, dword ptr [rbp - 288]
	vmovss xmm8, dword ptr [rbp - 296]
	vmovss xmm9, dword ptr [rbp - 272]
	vmovss dword ptr [rbp - 176], xmm3
	vbroadcastss xmm3, dword ptr [rip + int_2405d4]
	mov rax, r15
	shl rax, 4
	lea r12, [rbp + rax - 176]
	vsubss xmm6, xmm4, xmm5
	vsubss xmm10, xmm8, xmm9
	vsubss xmm12, xmm11, xmm7
	vaddss xmm7, xmm11, xmm7
	vaddss xmm8, xmm8, xmm9
	vaddss xmm4, xmm4, xmm5
	vmovss dword ptr [rbp - 172], xmm7
	vmovss dword ptr [rbp - 168], xmm8
	vmovss dword ptr [rbp - 164], xmm6
	vmovss dword ptr [rbp - 160], xmm7
	vmovss dword ptr [rbp - 156], xmm2
	vmovss dword ptr [rbp - 152], xmm4
	vmovss dword ptr [rbp - 148], xmm10
	vmovss dword ptr [rbp - 144], xmm8
	vmovss dword ptr [rbp - 140], xmm4
	vmovss dword ptr [rbp - 136], xmm1
	vmovss dword ptr [rbp - 132], xmm12
	vmovss dword ptr [rbp - 128], xmm6
	vmovss dword ptr [rbp - 124], xmm10
	vmovss dword ptr [rbp - 120], xmm12
	vmovss dword ptr [rbp - 116], xmm0
	vmovss xmm0, dword ptr [rbp + 4*r15 - 112]
	vmovss xmm2, dword ptr [rip + int_240138]
	vmovss xmm4, dword ptr [rip + int_2403c8]
	vsqrtss xmm1, xmm0, xmm0
	vcmpltss xmm0, xmm4, xmm0
	vdivss xmm1, xmm2, xmm1
	vblendvps xmm0, xmm3, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 192], xmm0
	push 2
	pop r13
	xor ebx, ebx
.L11e119:
	cmp rbx, 4
	je .L11e15d
	cmp r15, rbx
	je .L11e158
	vmovaps xmm0, xmmword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rip + int_2401f8]
	vmovss xmm2, dword ptr [rip + int_23ff24]
	mov edi, 255
	vmulss xmm0, xmm0, dword ptr [r12 + 4*rbx]
	call quantize_value_to_range
	shlx eax, eax, r13d
	add r13d, 8
	or r14d, eax
.L11e158:
	inc rbx
	jmp .L11e119
.L11e15d:
	mov rax, qword ptr [rbp - 56]
	xor ebx, ebx
	mov dword ptr [rax + 8], r14d
	mov r14, rax
.L11e16a:
	cmp rbx, 3
	je .L11e1a3
	vmovss xmm0, dword ptr [rbp + 4*rbx - 320]
	vmovss xmm1, dword ptr [rip + online_vehicles_int_2400f8]
	vmovss xmm2, dword ptr [rip + online_vehicles_int_240a44]
	mov edi, 1022
	call quantize_value_to_range
	add eax, 4294966785
	mov word ptr [r14 + 2*rbx + 12], ax
	inc rbx
	jmp .L11e16a
.L11e1a3:
	vmovss xmm0, dword ptr [rbp - 44]
	vdivss xmm0, xmm0, dword ptr [rip + int_240558]
	vandps xmm1, xmm0, xmmword ptr [rbp - 80]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_2403d0]
	vcvttps2dq xmm2, xmm0
	vcvtdq2ps xmm2, xmm2
	vsubss xmm0, xmm0, xmm2
	vxorps xmm2, xmm2, xmm2
	vandps xmm0, xmm1, xmm0
	vaddss xmm1, xmm0, dword ptr [rip + int_23fd10]
	vcmpltss xmm2, xmm0, xmm2
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovss xmm1, dword ptr [rip + int_2409f4]
	vmovss xmm2, dword ptr [rip + online_vehicles_int_240a9c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x3a,0x1f,0x12,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x8d,0x21,0x12,0x00
.endif
	vcvttss2si eax, xmm1
	and al, 127
	mov byte ptr [r14 + 25], al
	vmovss xmm0, dword ptr [rbp - 240]
	push 127
	pop rdi
	vxorps xmm1, xmm1, xmm1
	call quantize_value_to_range
	vmovss xmm2, dword ptr [rip + int_240660]
	mov byte ptr [r14 + 27], al
	movzx eax, byte ptr [rbp - 205]
	vcvtsi2ss xmm0, xmm15, eax
	push 15
	pop rdi
	vxorps xmm1, xmm1, xmm1
	call quantize_value_to_range
	mov byte ptr [r14 + 28], al
	mov cl, byte ptr [rbp - 207]
	mov al, byte ptr [rbp - 208]
	mov dl, byte ptr [rbp - 206]
	add cl, cl
	shl dl, 2
	and al, 1
	and cl, 2
	and dl, 4
	or cl, al
	or dl, cl
	mov byte ptr [r14 + 29], dl
.L11e26a:
	push 1
	pop r12
.L11e26e:
	mov eax, r12d
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11e283:
	mov eax, dword ptr [rbx + 132]
	mov dword ptr [r8], eax
	mov byte ptr [r8 + 24], dil
	jmp .L11e26a
	.size capture_vehicle_part_state, . - capture_vehicle_part_state
.endif

// Turns a compact vehicle record back into full values.
.ifndef FROM_C_expand_vehicle_state_record
	.section .text.expand_vehicle_state_record,"ax",@progbits
	.globl expand_vehicle_state_record
	.type expand_vehicle_state_record,@function
expand_vehicle_state_record:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	vxorps xmm0, xmm0, xmm0
	and dword ptr [rbp - 20], 0
	mov r14, rdi
	mov rbx, rsi
	vmovups ymmword ptr [rsi + 112], ymm0
	vmovups ymmword ptr [rsi + 96], ymm0
	vmovups ymmword ptr [rsi + 64], ymm0
	vmovups ymmword ptr [rsi + 32], ymm0
	vmovups ymmword ptr [rsi], ymm0
	mov edi, dword ptr [rdi]
	test edi, edi
	je .L11e314
	lea rsi, [rbp - 20]
	vzeroupper
	call find_handling_array
	xor ecx, ecx
	test rax, rax
	je .L11e581
	movzx edx, byte ptr [r14 + 24]
	cmp dword ptr [rbp - 20], edx
	jbe .L11e581
	imul rcx, rdx, 144
	mov rdi, rbx
	add rax, rcx
	mov ecx, 132
	mov rsi, rax
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	and qword ptr [rbx + 116], 0
	and qword ptr [rbx + 80], 0
	jmp .L11e57e
.L11e314:
	movzx edi, word ptr [r14 + 18]
	vzeroupper
	call get_wheel_definition
	xor ecx, ecx
	test rax, rax
	je .L11e581
	movzx edx, byte ptr [r14 + 26]
	test edx, edx
	je .L11e581
	imul edx, edx
	mov ecx, dword ptr [rax]
	vcvtsi2ss xmm0, xmm15, edx
	vmulss xmm0, xmm0, dword ptr [rip + int_240a98]
	mov dword ptr [rbx], ecx
	mov ecx, dword ptr [r14 + 4]
	mov dword ptr [rbx + 4], ecx
	xor ecx, ecx
	vmovss dword ptr [rbx + 28], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd28]
.L11e362:
	cmp rcx, 3
	je .L11e381
	movsx edx, word ptr [r14 + 2*rcx + 12]
	vcvtsi2ss xmm1, xmm15, edx
	vmulss xmm1, xmm1, xmm0
	vmovss dword ptr [rbx + 4*rcx + 16], xmm1
	inc rcx
	jmp .L11e362
.L11e381:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov edx, dword ptr [r14 + 8]
	mov ecx, edx
	and ecx, 3
	push 2
	pop rsi
	vmovss xmm1, dword ptr [rip + int_240660]
	vmovss xmm2, dword ptr [rip + int_2401d4]
	vmovss xmm3, dword ptr [rip + int_23ffc8]
	vmovss xmm4, dword ptr [rip + int_23ff24]
	xor edi, edi
.L11e3b7:
	cmp rdi, 4
	je .L11e3f0
	cmp rcx, rdi
	je .L11e3eb
	shrx r8d, edx, esi
	add esi, 8
	movzx r8d, r8b
	vcvtsi2ss xmm5, xmm15, r8d
	vdivss xmm5, xmm5, xmm1
	vfmadd213ss xmm5, xmm2, xmm3
	vmulss xmm5, xmm5, xmm4
	vfnmadd231ss xmm0, xmm5, xmm5
	vmovss dword ptr [rbp + 4*rdi - 48], xmm5
.L11e3eb:
	inc rdi
	jmp .L11e3b7
.L11e3f0:
	vxorps xmm2, xmm2, xmm2
	vbroadcastss xmm10, dword ptr [rip + int_2402b4]
	vmovss xmm8, dword ptr [rip + int_23fd6c]
	vmaxss xmm1, xmm0, xmm2
	vsqrtss xmm1, xmm1, xmm1
	vmovss dword ptr [rbp + 4*rcx - 48], xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovsd xmm4, qword ptr [rbp - 44]
	vsubss xmm3, xmm1, xmm0
	vsqrtss xmm3, xmm3, xmm3
	vcmpltss xmm0, xmm0, xmm2
	vdivss xmm3, xmm1, xmm3
	vblendvps xmm3, xmm1, xmm3, xmm0
	vmulss xmm6, xmm3, dword ptr [rbp - 36]
	vmulss xmm0, xmm3, dword ptr [rbp - 48]
	vbroadcastss xmm3, xmm3
	vmulps xmm3, xmm3, xmm4
	vmovshdup xmm4, xmm3
	vmulss xmm12, xmm3, xmm3
	vmovaps xmm7, xmm3
	vmulss xmm5, xmm4, xmm4
	vfmadd213ss xmm7, xmm3, xmm5
	vmulss xmm9, xmm4, xmm6
	vmulss xmm2, xmm0, xmm6
	vmulss xmm6, xmm3, xmm6
	vbroadcastss xmm11, xmm0
	vfmadd231ss xmm5, xmm0, xmm0
	vfmadd231ss xmm12, xmm0, xmm0
	vxorps xmm10, xmm9, xmm10
	vfmadd231ss xmm9, xmm0, xmm3
	vinsertps xmm10, xmm10, xmm6, 28
	vfmadd213ss xmm7, xmm8, xmm1
	vfmadd231ps xmm10, xmm3, xmm11
	vmovaps xmm11, xmm4
	vfmadd213ss xmm5, xmm8, xmm1
	vfmadd213ss xmm12, xmm8, xmm1
	vfmsub213ss xmm11, xmm3, xmm2
	vfmadd213ss xmm3, xmm4, xmm2
	vfmsub213ss xmm4, xmm0, xmm6
	vaddss xmm9, xmm9, xmm9
	vmovss dword ptr [rbx + 32], xmm7
	vaddps xmm10, xmm10, xmm10
	vinsertps xmm0, xmm4, xmm3, 16
	vaddss xmm11, xmm11, xmm11
	vaddps xmm0, xmm0, xmm0
	vmovlps qword ptr [rbx + 36], xmm10
	and dword ptr [rbx + 44], 0
	vmovss dword ptr [rbx + 48], xmm9
	vmovss dword ptr [rbx + 52], xmm5
	vmovss dword ptr [rbx + 56], xmm11
	and dword ptr [rbx + 60], 0
	vmovlps qword ptr [rbx + 64], xmm0
	vmovss dword ptr [rbx + 72], xmm12
	and dword ptr [rbx + 76], 0
	movzx ecx, byte ptr [r14 + 27]
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm0, xmm0, dword ptr [rip + int_240858]
	vmovss dword ptr [rbx + 96], xmm0
	vmovss xmm0, dword ptr [rax + 60]
	vmovss dword ptr [rbx + 100], xmm0
	vmovss xmm0, dword ptr [rax + 56]
	vmovss dword ptr [rbx + 104], xmm0
	vmovss xmm0, dword ptr [rax + 72]
	vmovss dword ptr [rbx + 108], xmm0
	movzx eax, byte ptr [r14 + 25]
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + online_vehicles_int_240300]
	vmovss dword ptr [rbx + 112], xmm0
	mov dword ptr [rbx + 124], 1065353216
	mov al, byte ptr [r14 + 29]
	and al, 1
	mov byte ptr [rbx + 128], al
	mov al, byte ptr [r14 + 29]
	shr al
	and al, 1
	mov byte ptr [rbx + 129], al
	mov al, byte ptr [r14 + 29]
	shr al, 2
	and al, 1
	mov byte ptr [rbx + 130], al
	imul eax, dword ptr [r14 + 28], 17
	mov byte ptr [rbx + 131], al
.L11e57e:
	push 1
	pop rcx
.L11e581:
	mov eax, ecx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size expand_vehicle_state_record, . - expand_vehicle_state_record
.endif

// Unsure: converts a 14 bit counter difference into a float.
.ifndef FROM_C_decode_time_offset_value
	.section .text.decode_time_offset_value,"ax",@progbits
	.globl decode_time_offset_value
	.type decode_time_offset_value,@function
decode_time_offset_value:
	movzx eax, word ptr [rdi + 20]
	vxorps xmm0, xmm0, xmm0
	sub esi, eax
	and esi, 16383
	cmp byte ptr [rdi + 30], 0
	cmovne esi, eax
	cmp esi, 16284
	jae .L11e5b7
	vcvtsi2ss xmm0, xmm15, esi
	vmulss xmm0, xmm0, dword ptr [rip + int_240694]
.L11e5b7:
	ret
	.size decode_time_offset_value, . - decode_time_offset_value
.endif

// Reads or writes the flag block of a vehicle message.
.ifndef FROM_C_serialize_vehicle_flags
	.section .text.serialize_vehicle_flags,"ax",@progbits
	.globl serialize_vehicle_flags
	.type serialize_vehicle_flags,@function
serialize_vehicle_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [rdi + 16]
	mov r14, rsi
	mov rbx, rdi
	xor r13d, r13d
	push 10
	pop rcx
	mov esi, 6717438
	xor edx, edx
.L11e653:
	test eax, eax
	je .L11e687
	cmp rcx, 23
	jae .L11e687
	bt rsi, rcx
	jae .L11e682
	movzx edi, word ptr [r14 + 2*rcx]
	cmp rcx, 19
	mov r8d, r13d
	cmovb r8d, edx
	or r8d, edi
	cmp rcx, 19
	cmovb edx, r8d
	cmovae r13d, r8d
.L11e682:
	inc rcx
	jmp .L11e653
.L11e687:
	xor esi, esi
	test edx, edx
	setne sil
	push 1
	pop r12
	mov rdi, rbx
	mov edx, r12d
	call transfer_packet_bits
	xor esi, esi
	test r13d, r13d
	mov rdi, rbx
	mov edx, r12d
	mov dword ptr [rbp - 44], eax
	setne sil
	call transfer_packet_bits
	mov r12d, eax
	lea r13, [rip + online_vehicles_data_2727e2]
	xor r15d, r15d
.L11e6c2:
	cmp r15, 23
	je .L11e712
	cmp r15, 10
	jb .L11e6da
	cmp r15, 18
	ja .L11e6fa
	cmp dword ptr [rbp - 44], 0
	je .L11e6ff
.L11e6da:
	movzx esi, word ptr [r14 + 2*r15]
	movzx edx, byte ptr [r13]
	mov rdi, rbx
	call transfer_packet_bits
.L11e6ec:
	mov word ptr [r14 + 2*r15], ax
	inc r15
	add r13, 6
	jmp .L11e6c2
.L11e6fa:
	test r12d, r12d
	jne .L11e6da
.L11e6ff:
	mov ecx, 6717438
	xor eax, eax
	bt rcx, r15
	setae al
	shl eax, 5
	jmp .L11e6ec
.L11e712:
	test r12d, r12d
	je .L11e728
	mov esi, dword ptr [r14 + 48]
	push 32
	pop rdx
	mov rdi, rbx
	call transfer_packet_bits
	jmp .L11e72a
.L11e728:
	xor eax, eax
.L11e72a:
	mov dword ptr [r14 + 48], eax
	mov esi, dword ptr [r14 + 52]
	push 1
	pop rdx
	mov rdi, rbx
	call transfer_packet_bits
	mov dword ptr [r14 + 52], eax
	mov dword ptr [rbx + 24], eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size serialize_vehicle_flags, . - serialize_vehicle_flags
.endif

// Reads or writes the list of per-part records of a vehicle message.
.ifndef FROM_C_serialize_vehicle_part_list
	.section .text.serialize_vehicle_part_list,"ax",@progbits
	.globl serialize_vehicle_part_list
	.type serialize_vehicle_part_list,@function
serialize_vehicle_part_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rdx
	mov r15, rdi
	xor r12d, r12d
	xor eax, eax
	mov qword ptr [rbp - 48], rsi
.L11e773:
	test rbx, rbx
	je .L11e78e
	cmp rax, 128
	jae .L11e78e
	cmp word ptr [rbx + 2*rax], 0
	cmovns r12d, eax
	inc rax
	jmp .L11e773
.L11e78e:
	lea r13, [rbp + 16]
	mov esi, dword ptr [r13]
	push 32
	pop rdx
	mov rdi, r15
	call transfer_packet_bits
	mov rdi, r15
	mov rsi, r13
	mov dword ptr [r13], eax
	call serialize_part_header_bits
	movzx esi, byte ptr [r13 + 31]
	push 7
	pop rdx
	mov rdi, r15
	call transfer_packet_bits
	mov r14d, eax
	mov rdi, r15
	mov esi, r12d
	mov byte ptr [r13 + 31], r14b
	push 7
	pop rdx
	call transfer_packet_bits
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rbp - 52], eax
	xor r13d, r13d
	lea rax, [rcx + 60]
	mov qword ptr [rbp - 64], rax
.L11e7e7:
	cmp r13d, dword ptr [rbp - 52]
	ja .L11e8da
	cmp dword ptr [r15 + 20], 0
	jne .L11e8da
	mov r12d, r13d
	xor esi, esi
	test rbx, rbx
	je .L11e810
	cmp word ptr [rbx + 2*r12], 0
	setns sil
.L11e810:
	mov rdi, r15
	push 1
	pop rdx
	vzeroupper
	call transfer_packet_bits
	test eax, eax
	je .L11e8d2
	lea rax, [rbp + 16]
	test rbx, rbx
	je .L11e83c
	movsx rax, word ptr [rbx + 2*r12]
	imul rax, rax, 40
	add rax, qword ptr [rbp - 64]
.L11e83c:
	vmovups ymm0, ymmword ptr [rax]
	xor esi, esi
	mov rdi, r15
	vmovups ymmword ptr [rbp - 112], ymm0
	mov rax, qword ptr [rax + 32]
	mov qword ptr [rbp - 80], rax
	movzx r12d, byte ptr [rbp - 81]
	cmp r12b, r14b
	setne sil
	push 1
	pop rdx
	vzeroupper
	call transfer_packet_bits
	mov ecx, eax
	mov eax, r14d
	test ecx, ecx
	je .L11e880
	mov rdi, r15
	mov esi, r12d
	push 7
	pop rdx
	call transfer_packet_bits
.L11e880:
	mov rdi, r15
	lea rsi, [rbp - 112]
	mov byte ptr [rbp - 81], al
	mov byte ptr [rbp - 88], r13b
	call serialize_part_damage_values
	test rbx, rbx
	jne .L11e8d2
	cmp dword ptr [r15 + 20], 0
	jne .L11e8d2
	mov rax, qword ptr [rbp - 48]
	movsxd rax, dword ptr [rax + 56]
	cmp rax, 127
	jg .L11e8d2
	mov rdx, qword ptr [rbp - 48]
	lea ecx, [rax + 1]
	imul rax, rax, 40
	mov dword ptr [rdx + 56], ecx
	mov rdx, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [rdx + rax + 32], rcx
	vmovups ymm0, ymmword ptr [rbp - 112]
	vmovups ymmword ptr [rdx + rax], ymm0
.L11e8d2:
	inc r13d
	jmp .L11e7e7
.L11e8da:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size serialize_vehicle_part_list, . - serialize_vehicle_part_list
.endif

// Reads or writes one part record, optionally relative to the previous one.
.ifndef FROM_C_serialize_vehicle_part_record
	.section .text.serialize_vehicle_part_record,"ax",@progbits
	.globl serialize_vehicle_part_record
	.type serialize_vehicle_part_record,@function
serialize_vehicle_part_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movzx eax, word ptr [rsi + 18]
	mov rbx, rsi
	xor esi, esi
	mov r15, rdx
	mov r14, rdi
	cmp dword ptr [rdi + 28], eax
	sete sil
	push 1
	pop rdx
	call transfer_packet_bits
	test eax, eax
	je .L11e920
	movzx eax, word ptr [r14 + 28]
	jmp .L11e92f
.L11e920:
	movzx esi, word ptr [rbx + 18]
	push 9
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
.L11e92f:
	mov word ptr [rbx + 18], ax
	movzx eax, ax
	mov dword ptr [r14 + 28], eax
	test r15, r15
	je .L11e96c
	mov rax, qword ptr [r15 + 4]
	mov qword ptr [rbx + 4], rax
	movzx eax, word ptr [r15 + 20]
	mov word ptr [rbx + 20], ax
	mov al, byte ptr [r15 + 30]
	mov byte ptr [rbx + 30], al
	mov eax, dword ptr [r15 + 12]
	mov dword ptr [rbx + 12], eax
	movzx eax, word ptr [r15 + 16]
	mov word ptr [rbx + 16], ax
	jmp .L11ea0e
.L11e96c:
	mov ecx, dword ptr [rbx + 4]
	lea rdx, [rip + online_vehicles_data_272870]
	xor eax, eax
	push 58
	pop rsi
.L11e97b:
	cmp rax, 58
	je .L11e990
	cmp dword ptr [rdx], ecx
	je .L11e98e
	inc rax
	add rdx, 4
	jmp .L11e97b
.L11e98e:
	mov esi, eax
.L11e990:
	push 6
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
	cmp eax, 57
	ja .L11e9ae
	mov eax, eax
	lea rcx, [rip + online_vehicles_data_272870]
	mov eax, dword ptr [rcx + 4*rax]
	jmp .L11e9bc
.L11e9ae:
	mov esi, dword ptr [rbx + 4]
	push 32
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
.L11e9bc:
	mov dword ptr [rbx + 4], eax
	push 6
	pop r12
	push 10
	pop r15
.L11e9c7:
	cmp r12, 9
	je .L11e9f2
	movsx esi, word ptr [rbx + 2*r12]
	mov rdi, r14
	mov edx, r15d
	add esi, 512
	call transfer_packet_bits
	add eax, 4294966784
	mov word ptr [rbx + 2*r12], ax
	inc r12
	jmp .L11e9c7
.L11e9f2:
	mov esi, dword ptr [rbx + 8]
	push 26
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
	mov rdi, r14
	mov rsi, rbx
	mov dword ptr [rbx + 8], eax
	call serialize_part_header_bits
.L11ea0e:
	movzx esi, byte ptr [rbx + 25]
	push 7
	pop r15
	mov rdi, r14
	mov edx, r15d
	call transfer_packet_bits
	mov byte ptr [rbx + 25], al
	mov rdi, r14
	mov edx, r15d
	movzx esi, byte ptr [rbx + 26]
	call transfer_packet_bits
	mov byte ptr [rbx + 26], al
	mov rdi, r14
	mov edx, r15d
	movzx esi, byte ptr [rbx + 27]
	call transfer_packet_bits
	mov byte ptr [rbx + 27], al
	movzx esi, byte ptr [rbx + 29]
	push 3
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
	mov byte ptr [rbx + 29], al
	movzx esi, byte ptr [rbx + 28]
	push 4
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
	mov byte ptr [rbx + 28], al
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x34,0x00,0x00,0x00
	.size serialize_vehicle_part_record, . - serialize_vehicle_part_record
.endif

// Reads or writes a record's flag bit and 14 bit value.
.ifndef FROM_C_serialize_part_header_bits
	.section .text.serialize_part_header_bits,"ax",@progbits
	.globl serialize_part_header_bits
	.type serialize_part_header_bits,@function
serialize_part_header_bits:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	movzx esi, byte ptr [rsi + 30]
	mov r14, rdi
	push 1
	pop rdx
	call transfer_packet_bits
	mov byte ptr [rbx + 30], al
	movzx esi, word ptr [rbx + 20]
	push 14
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
	mov word ptr [rbx + 20], ax
	pop rbx
	pop r14
	pop rbp
	ret
	.size serialize_part_header_bits, . - serialize_part_header_bits
.endif

// Reads or writes the three damage values of a part record.
.ifndef FROM_C_serialize_part_damage_values
	.section .text.serialize_part_damage_values,"ax",@progbits
	.globl serialize_part_damage_values
	.type serialize_part_damage_values,@function
serialize_part_damage_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movzx eax, word ptr [rsi + 22]
	mov rbx, rsi
	mov r14, rdi
	xor r12d, r12d
	push 1
	pop rcx
	xor edx, edx
	xor esi, esi
	xor r13d, r13d
.L11ead8:
	cmp rsi, 3
	je .L11eb1a
	cmp byte ptr [rbx + rsi + 32], 15
	mov edi, ecx
	jb .L11eaf2
	xor edi, edi
	cmp byte ptr [rbx + rsi + 35], 0
	setne dil
.L11eaf2:
	shlx edi, edi, esi
	xor r8d, r8d
	or r12d, edi
	shrx edi, eax, edx
	test dil, 31
	setne r8b
	add edx, 5
	shlx edi, r8d, esi
	inc rsi
	or r13d, edi
	jmp .L11ead8
.L11eb1a:
	xor esi, esi
	test r12d, r12d
	setne sil
	push 1
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	test eax, eax
	je .L11eb51
	push 3
	pop rdx
	mov rdi, r14
	mov esi, r12d
	call transfer_packet_bits
	mov dword ptr [rbp - 44], eax
.L11eb51:
	movzx esi, word ptr [rbx + 22]
	shr esi, 15
	push 1
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
	mov r12d, 0
	test eax, eax
	je .L11eb87
	push 3
	pop rdx
	mov rdi, r14
	mov esi, r13d
	call transfer_packet_bits
	or eax, 8
	mov r12d, 32768
	mov dword ptr [rbp - 48], eax
.L11eb87:
	xor r13d, r13d
	xor r15d, r15d
.L11eb8d:
	cmp r13, 3
	je .L11ec07
	mov eax, dword ptr [rbp - 44]
	bt eax, r13d
	jae .L11ebc5
	movzx esi, byte ptr [rbx + r13 + 32]
	mov rdi, r14
	push 4
	pop rdx
	call transfer_packet_bits
	mov byte ptr [rbx + r13 + 32], al
	mov rdi, r14
	movzx esi, byte ptr [rbx + r13 + 35]
	push 3
	pop rdx
	call transfer_packet_bits
	jmp .L11ebcd
.L11ebc5:
	mov byte ptr [rbx + r13 + 32], 15
	xor eax, eax
.L11ebcd:
	push 1
	pop rcx
	shlx ecx, ecx, r13d
	mov byte ptr [rbx + r13 + 35], al
	test dword ptr [rbp - 48], ecx
	je .L11ebfe
	movzx eax, word ptr [rbx + 22]
	mov rdi, r14
	shrx esi, eax, r15d
	and esi, 31
	push 5
	pop rdx
	call transfer_packet_bits
	shlx eax, eax, r15d
	or r12d, eax
.L11ebfe:
	inc r13
	add r15d, 5
	jmp .L11eb8d
.L11ec07:
	mov word ptr [rbx + 22], r12w
	cmp dword ptr [r14 + 24], 0
	je .L11ec3d
	xor esi, esi
	cmp byte ptr [rbx + 38], 0
	setne sil
	push 1
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
	test eax, eax
	je .L11ec3d
	movzx esi, byte ptr [rbx + 38]
	push 2
	pop rdx
	mov rdi, r14
	call transfer_packet_bits
	jmp .L11ec3f
.L11ec3d:
	xor eax, eax
.L11ec3f:
	mov byte ptr [rbx + 38], al
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size serialize_part_damage_values, . - serialize_part_damage_values
.endif

// Finds or creates a player's vehicle control record.
.ifndef FROM_C_find_player_vehicle_record
	.section .text.find_player_vehicle_record,"ax",@progbits
	.globl find_player_vehicle_record
	.type find_player_vehicle_record,@function
find_player_vehicle_record:
	push -1
	pop rcx
	mov rdx, qword ptr [rip + online_control_state]
	xor eax, eax
	mov r8, rdx
.L11edbc:
	test dil, dil
	je .L11edeb
	cmp rax, 31
	ja .L11edeb
	mov r9b, byte ptr [r8]
	cmp r9b, dil
	je .L11ee32
	test r9b, r9b
	mov r10d, ecx
	cmove r10d, eax
	test ecx, ecx
	cmovs ecx, r10d
	inc rax
	add r8, 176
	jmp .L11edbc
.L11edeb:
	push -1
	pop rax
	test esi, esi
	je .L11ee32
	test ecx, ecx
	js .L11ee32
	mov eax, ecx
	vxorps xmm0, xmm0, xmm0
	imul rax, rax, 176
	vmovups ymmword ptr [rdx + rax], ymm0
	vmovups ymmword ptr [rdx + rax + 144], ymm0
	vmovups ymmword ptr [rdx + rax + 128], ymm0
	vmovups ymmword ptr [rdx + rax + 96], ymm0
	vmovups ymmword ptr [rdx + rax + 64], ymm0
	vmovups ymmword ptr [rdx + rax + 32], ymm0
	mov byte ptr [rdx + rax], dil
	mov eax, ecx
.L11ee32:
	vzeroupper
	ret
	.size find_player_vehicle_record, . - find_player_vehicle_record
.endif

// Deletes a remote car copy or moves it to the pending delete list.
.ifndef FROM_C_retire_remote_vehicle_copy
	.section .text.retire_remote_vehicle_copy,"ax",@progbits
	.globl retire_remote_vehicle_copy
	.type retire_remote_vehicle_copy,@function
retire_remote_vehicle_copy:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	xor esi, esi
	mov rbx, rdi
	call set_vehicle_hidden_state
	cmp byte ptr [rbx + 72], 0
	je .L11f095
	mov rdi, rbx
	call is_remote_entity_still_ours
	test eax, eax
	je .L11f095
	cmp byte ptr [rbx + 75], 0
	jne .L11f095
	mov rdi, rbx
	call is_vehicle_copy_expired
	test eax, eax
	je .L11eff6
	mov rdi, rbx
	call delete_player_car_copy
	jmp .L11f095
.L11eff6:
	mov eax, 12800
	add rax, qword ptr [rip + synced_vehicle_table]
	xor r14d, r14d
	xor edx, edx
	mov rcx, rax
.L11f00a:
	test r14, r14
	jne .L11f02f
	cmp rdx, 16
	jae .L11f02f
	cmp byte ptr [rcx + 72], 0
	mov r14d, 0
	cmove r14, rcx
	inc rdx
	add rcx, 200
	jmp .L11f00a
.L11f02f:
	test r14, r14
	je .L11f0d8
.L11f038:
	cmp byte ptr [r14 + 72], 0
	je .L11f047
	mov rdi, r14
	call delete_player_car_copy
.L11f047:
	mov rdi, r14
	mov ecx, 200
	mov rsi, rbx
	lea r14, [rbp - 28]
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov byte ptr [rbx + 80], 0
	mov rsi, r14
	mov rdi, qword ptr [rbx]
	call get_entity_coords_3d
	vmovss xmm0, dword ptr [r14 + 8]
	lea rsi, [rbx + 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_2407ec]
	vmovss dword ptr [r14 + 8], xmm0
	push 8
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
.L11f095:
	mov rdi, rbx
	call free_vehicle_copy_shared_record
	and qword ptr [rbx + 192], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 160], ymm0
	vmovups ymmword ptr [rbx + 128], ymm0
	vmovups ymmword ptr [rbx + 96], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
.L11f0d8:
	push 16
	pop rcx
	xor r14d, r14d
.L11f0de:
	sub rcx, 1
	jb .L11f038
	test r14, r14
	je .L11f0f7
	mov rdx, qword ptr [rax + 24]
	cmp rdx, qword ptr [r14 + 24]
	jae .L11f0fa
.L11f0f7:
	mov r14, rax
.L11f0fa:
	add rax, 200
	jmp .L11f0de
	.size retire_remote_vehicle_copy, . - retire_remote_vehicle_copy
.endif

// Tells whether a car copy is old enough to delete.
.ifndef FROM_C_is_vehicle_copy_expired
	.section .text.is_vehicle_copy_expired,"ax",@progbits
	.globl is_vehicle_copy_expired
	.type is_vehicle_copy_expired,@function
is_vehicle_copy_expired:
	push 1
	pop rdx
	cmp byte ptr [rdi + 75], 0
	je .L11f10e
	mov eax, edx
.L11f10d:
	ret
.L11f10e:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rcx, qword ptr [rax + 19168]
	xor eax, eax
	mov rsi, rcx
	sub rsi, qword ptr [rdi + 24]
	cmp rsi, 5000
	jb .L11f10d
	mov rsi, qword ptr [rdi + 32]
	mov eax, edx
	test rsi, rsi
	je .L11f10d
	sub rcx, rsi
	xor eax, eax
	cmp rcx, 2000
	setae al
	ret
	.size is_vehicle_copy_expired, . - is_vehicle_copy_expired
.endif

// Deletes a player's car copy and logs the remaining budget.
.ifndef FROM_C_delete_player_car_copy
	.section .text.delete_player_car_copy,"ax",@progbits
	.globl delete_player_car_copy
	.type delete_player_car_copy,@function
delete_player_car_copy:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	push 1
	pop rsi
	call delete_remote_vehicle_copy
	test eax, eax
	je .L11f184
	movzx r14d, byte ptr [rbx + 79]
	test r14d, r14d
	je .L11f184
	call get_free_vehicle_budget
	mov edx, eax
	lea rdi, [rip + aRvCarOfDDelete]
	mov esi, r14d
	xor eax, eax
	call write_log_line
.L11f184:
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp free_vehicle_copy_shared_record
	.size delete_player_car_copy, . - delete_player_car_copy
.endif

// Releases peds in a copied vehicle and then deletes or retires it.
.ifndef FROM_C_drop_shared_vehicle_copy
	.section .text.drop_shared_vehicle_copy,"ax",@progbits
	.globl drop_shared_vehicle_copy
	.type drop_shared_vehicle_copy,@function
drop_shared_vehicle_copy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	xor r15d, r15d
	push 1
	pop r14
	xor r12d, r12d
	xor r13d, r13d
.L11f1ae:
	cmp byte ptr [rbx + 75], 0
	jne .L11f21e
	mov rdi, rbx
	call is_remote_entity_still_ours
	mov rdi, qword ptr [rip + world_copy_table]
	test eax, eax
	je .L11f225
	cmp r13, 208
	jae .L11f225
	cmp byte ptr [rdi + r12 + 370], 0
	je .L11f212
	add rdi, r12
	call is_synced_ped_alive_local
	test eax, eax
	je .L11f212
	mov rax, qword ptr [rip + world_copy_table]
	mov rdi, qword ptr [rax + r12 + 16]
	call get_ped_network_object
	cmp rax, qword ptr [rbx]
	jne .L11f212
	mov rdi, qword ptr [rip + world_copy_table]
	mov esi, r14d
	add rdi, r12
	call release_synced_ped_copy
	inc r15d
.L11f212:
	inc r13
	add r12, 520
	jmp .L11f1ae
.L11f21e:
	mov rdi, qword ptr [rip + world_copy_table]
.L11f225:
	inc dword ptr [rdi + 669000]
	test r15d, r15d
	je .L11f284
	mov rdi, rbx
	call is_vehicle_copy_expired
	test eax, eax
	je .L11f284
	mov rdi, qword ptr [rbx]
	call is_player_inside_vehicle
	test eax, eax
	jne .L11f284
	lea rdi, [rbx + 8]
	call add_to_abandoned_list
	test eax, eax
	je .L11f284
	and qword ptr [rbx + 192], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 160], ymm0
	vmovups ymmword ptr [rbx + 128], ymm0
	vmovups ymmword ptr [rbx + 96], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
.L11f284:
	mov rdi, rbx
	vzeroupper
	call retire_remote_vehicle_copy
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size drop_shared_vehicle_copy, . - drop_shared_vehicle_copy
.endif

// Sets a vehicle record's state and owner and mirrors it in the index.
.ifndef FROM_C_set_vehicle_copy_state
	.section .text.set_vehicle_copy_state,"ax",@progbits
	.globl set_vehicle_copy_state
	.type set_vehicle_copy_state,@function
set_vehicle_copy_state:
	mov ecx, esi
	mov byte ptr [rdi + 270], sil
	mov word ptr [rdi + 268], dx
	shl ecx, 16
	or ecx, edx
	test esi, esi
	cmove ecx, esi
	mov rsi, qword ptr [rip + world_copy_table]
	sub rdi, rsi
	lea rax, [rdi - 108160]
	push 76
	pop rdi
	cqo
	idiv rdi
	mov dword ptr [rsi + rax + 186816], ecx
	ret
	.size set_vehicle_copy_state, . - set_vehicle_copy_state
.endif

// Returns a record's data block, allocating one within the sender's quota.
.ifndef FROM_C_get_or_alloc_part_block
	.section .text.get_or_alloc_part_block,"ax",@progbits
	.globl get_or_alloc_part_block
	.type get_or_alloc_part_block,@function
get_or_alloc_part_block:
	movzx eax, byte ptr [rdi + 2]
	test rax, rax
	je .L11f34b
	mov rcx, qword ptr [rip + online_receive_state]
	cmp al, byte ptr [rcx + 615829]
	mov ecx, 330
	push 96
	pop rdx
	cmove edx, ecx
	jmp .L11f350
.L11f34b:
	mov edx, 330
.L11f350:
	cmp word ptr [rdi], 25
	.byte 0x0f,0x82,0x61,0x00,0x00,0x00
	mov ecx, esi
	cmp word ptr [rdi + 2*rcx + 4], 0
	.byte 0x0f,0x85,0x53,0x00,0x00,0x00
	mov r8, qword ptr [rip + online_receive_state]
	movzx r9d, word ptr [r8 + 609768]
	test r9w, r9w
	je .L11f3b8
	movzx r10d, word ptr [r8 + 2*rax + 609770]
	cmp edx, r10d
	jbe .L11f3b8
	dec r9d
	mov word ptr [r8 + 609768], r9w
	movzx edx, r9w
	movzx edx, word ptr [r8 + 2*rdx + 607720]
	inc edx
	mov word ptr [rdi + 2*rcx + 4], dx
	inc word ptr [r8 + 2*rax + 609770]
	.byte 0xe9,0x03,0x00,0x00,0x00
.L11f3b8:
	xor eax, eax
	ret
	.size get_or_alloc_part_block, . - get_or_alloc_part_block
.endif

// Returns the address of a record's data block.
.ifndef FROM_C_get_part_data_block
	.section .text.get_part_data_block,"ax",@progbits
	.globl get_part_data_block
	.type get_part_data_block,@function
get_part_data_block:
	cmp word ptr [rdi], 25
	lea rax, [rdi + 4]
	jb .L11f3e9
	movsxd rcx, esi
	movzx eax, word ptr [rax + 2*rcx]
	test rax, rax
	je .L11f3ea
	dec eax
	mov rcx, qword ptr [rip + online_receive_state]
	imul rax, rax, 460
	lea rax, [rcx + rax + 131880]
.L11f3e9:
	ret
.L11f3ea:
	xor eax, eax
	ret
	.size get_part_data_block, . - get_part_data_block
.endif

// Returns the car copy record of a player number.
.ifndef FROM_C_find_car_copy_of_player
	.section .text.find_car_copy_of_player,"ax",@progbits
	.globl find_car_copy_of_player
	.type find_car_copy_of_player,@function
find_car_copy_of_player:
	test edi, edi
	je .L11f76e
	mov rcx, qword ptr [rip + synced_vehicle_table]
	xor eax, eax
	xor edx, edx
.L11f74e:
	cmp rdx, 6400
	je .L11f770
	cmp byte ptr [rcx + rdx + 72], 0
	je .L11f765
	cmp byte ptr [rcx + rdx + 79], dil
	je .L11f771
.L11f765:
	add rdx, 200
	jmp .L11f74e
.L11f76e:
	xor eax, eax
.L11f770:
	ret
.L11f771:
	add rcx, rdx
	mov rax, rcx
	ret
	.size find_car_copy_of_player, . - find_car_copy_of_player
.endif

// Looks up a car id in a list and returns its handle.
.ifndef FROM_C_find_recent_car_entry
	.section .text.find_recent_car_entry,"ax",@progbits
	.globl find_recent_car_entry
	.type find_recent_car_entry,@function
find_recent_car_entry:
	mov rcx, qword ptr [rip + synced_vehicle_table]
	xor r9d, r9d
	mov eax, dword ptr [rcx + 232752]
	mov r8d, eax
	sar r8d, 31
	andn r8d, r8d, eax
	xor eax, eax
	shl r8, 5
.L11f79a:
	cmp r8, r9
	je .L11f7de
	cmp word ptr [rcx + r9 + 225608], di
	jne .L11f7b9
	test esi, esi
	je .L11f7bf
	test byte ptr [rcx + r9 + 225610], 1
	jne .L11f7bf
.L11f7b9:
	add r9, 32
	jmp .L11f79a
.L11f7bf:
	mov rax, qword ptr [rcx + r9 + 225592]
	mov qword ptr [rdx], rax
	mov rax, qword ptr [rcx + r9 + 225600]
	mov qword ptr [rdx + 8], rax
	mov rax, qword ptr [rcx + r9 + 225584]
.L11f7de:
	ret
	.size find_recent_car_entry, . - find_recent_car_entry
.endif

// Fills a list of synced vehicle copies with handles and state bits.
.ifndef FROM_C_list_shared_vehicles
	.section .text.list_shared_vehicles,"ax",@progbits
	.globl list_shared_vehicles
	.type list_shared_vehicles,@function
list_shared_vehicles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13d, esi
	xor r14d, r14d
	xor ebx, ebx
	mov qword ptr [rbp - 56], rdi
	mov dword ptr [rbp - 48], esi
.L12ac7c:
	mov rax, qword ptr [rip + world_copy_table]
	test rax, rax
	je .L12ad86
	cmp ebx, 511
	ja .L12ad86
	cmp r14d, r13d
	jge .L12ad86
	movzx ecx, bl
	imul rcx, rcx, 304
	mov dl, byte ptr [rax + rcx + 108430]
	dec dl
	cmp dl, 1
	ja .L12ad7f
	lea r12, [rax + rcx + 108160]
	cmp word ptr [r12 + 268], 61440
	setae al
	cmp ebx, 256
	setae cl
	cmp cl, al
	je .L12ad7f
	mov rdi, r12
	call is_remote_entity_still_ours
	mov rcx, qword ptr [r12]
	mov rdx, qword ptr [rbp - 56]
	movsxd r15, r14d
	shl r15, 5
	mov qword ptr [rdx + r15], rcx
	mov rcx, qword ptr [r12 + 8]
	mov qword ptr [rdx + r15 + 8], rcx
	mov rcx, qword ptr [r12 + 16]
	mov qword ptr [rdx + r15 + 16], rcx
	movzx ecx, word ptr [r12 + 268]
	mov word ptr [rdx + r15 + 24], cx
	test eax, eax
	je .L12ad72
	cmp qword ptr [r12 + 32], 0
	mov al, 1
	mov word ptr [rbp - 44], cx
	jne .L12ad3d
	cmp byte ptr [r12 + 75], 0
	setne al
.L12ad3d:
	mov rdi, r12
	mov byte ptr [rbp - 41], al
	call is_copy_dead_long
	mov r13d, eax
	xor esi, esi
	mov rdi, r12
	add r13b, r13b
	add r13b, byte ptr [rbp - 41]
	cmp word ptr [rbp - 44], 61440
	setae sil
	call should_copy_be_wreck
	shl al, 2
	or al, r13b
	mov r13d, dword ptr [rbp - 48]
	jmp .L12ad74
.L12ad72:
	xor eax, eax
.L12ad74:
	add r15, qword ptr [rbp - 56]
	inc r14d
	mov byte ptr [r15 + 26], al
.L12ad7f:
	inc ebx
	jmp .L12ac7c
.L12ad86:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size list_shared_vehicles, . - list_shared_vehicles
.endif

// Releases all vehicle records referring to an entity.
.ifndef FROM_C_release_copies_of_entity
	.section .text.release_copies_of_entity,"ax",@progbits
	.globl release_copies_of_entity
	.type release_copies_of_entity,@function
release_copies_of_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rip + world_copy_table]
	mov rbx, rdi
	xor r14d, r14d
	xor r13d, r13d
	lea r15, [r12 + 108160]
.L12ae33:
	test r12, r12
	je .L12ae76
	cmp r13, 256
	jae .L12ae76
	mov al, byte ptr [r15 + 270]
	dec al
	cmp al, 1
	ja .L12ae6a
	cmp qword ptr [r15], rbx
	jne .L12ae6a
	movzx eax, byte ptr [r15 + 271]
	mov rdi, r15
	xor esi, esi
	xor edx, edx
	or r14d, eax
	call set_vehicle_copy_state
.L12ae6a:
	inc r13
	add r15, 304
	jmp .L12ae33
.L12ae76:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size release_copies_of_entity, . - release_copies_of_entity
.endif

// Counts vehicle index entries with a given state.
.ifndef FROM_C_count_copies_of_state
	.section .text.count_copies_of_state,"ax",@progbits
	.globl count_copies_of_state
	.type count_copies_of_state,@function
count_copies_of_state:
	mov eax, 186816
	add rax, qword ptr [rip + world_copy_table]
	mov edx, edi
	mov esi, 256
	mov rdi, rax
	jmp count_or_find_free_index
	.size count_copies_of_state, . - count_copies_of_state
.endif

// Tells whether a copy is destroyed or has been wrecked for 1.5 seconds.
.ifndef FROM_C_is_copy_dead_long
	.section .text.is_copy_dead_long,"ax",@progbits
	.globl is_copy_dead_long
	.type is_copy_dead_long,@function
is_copy_dead_long:
	cmp byte ptr [rdi + 75], 0
	je .L12b095
	push 1
	pop rax
	ret
.L12b095:
	mov rax, qword ptr [rdi + 32]
	test rax, rax
	je .L12b0bc
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov rcx, qword ptr [rcx + 19168]
	sub rcx, rax
	xor eax, eax
	cmp rcx, 1500
	setae al
	ret
.L12b0bc:
	xor eax, eax
	ret
	.size is_copy_dead_long, . - is_copy_dead_long
.endif

// Tells whether a vehicle copy should be treated as wrecked.
.ifndef FROM_C_should_copy_be_wreck
	.section .text.should_copy_be_wreck,"ax",@progbits
	.globl should_copy_be_wreck
	.type should_copy_be_wreck,@function
should_copy_be_wreck:
	cmp byte ptr [rdi + 75], 0
	je .L12b0c9
	push 1
	pop rax
	ret
.L12b0c9:
	mov rax, qword ptr [rdi + 32]
	test rax, rax
	je .L12b102
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov rcx, qword ptr [rcx + 19168]
	sub rcx, rax
	mov al, 1
	cmp rcx, 1499
	ja .L12b125
	test esi, esi
	je .L12b123
	push rbp
	mov rbp, rsp
	add rdi, 8
	call is_vehicle_look_idle
	pop rbp
	jmp .L12b125
.L12b102:
	test esi, esi
	je .L12b123
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rax, qword ptr [rax + 19168]
	sub rax, qword ptr [rdi + 24]
	cmp rax, 2000
	setae al
	jmp .L12b125
.L12b123:
	xor eax, eax
.L12b125:
	movzx eax, al
	ret
	.size should_copy_be_wreck, . - should_copy_be_wreck
.endif

// Finds the vehicle record with an owner and id.
.ifndef FROM_C_find_vehicle_copy_by_id
	.section .text.find_vehicle_copy_by_id,"ax",@progbits
	.globl find_vehicle_copy_by_id
	.type find_vehicle_copy_by_id,@function
find_vehicle_copy_by_id:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + world_copy_table]
	mov edx, esi
	mov ecx, edi
	mov esi, 256
	lea rdi, [rbx + 186816]
	call find_packed_id_index
	movsxd rcx, eax
	xor eax, eax
	imul rdx, rcx, 304
	test ecx, ecx
	lea rcx, [rbx + rdx + 108160]
	cmovns rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_vehicle_copy_by_id, . - find_vehicle_copy_by_id
.endif

// Returns a cleared free vehicle record, counting failures.
.ifndef FROM_C_alloc_vehicle_copy_record
	.section .text.alloc_vehicle_copy_record,"ax",@progbits
	.globl alloc_vehicle_copy_record
	.type alloc_vehicle_copy_record,@function
alloc_vehicle_copy_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + world_copy_table]
	lea rdi, [rbx + 186816]
	push -1
	pop rdx
	mov esi, 256
	call count_or_find_free_index
	test eax, eax
	js .L12b22c
	mov eax, eax
	mov ecx, 304
	imul rax, rax, 304
	lea rdx, [rbx + rax + 108160]
	xor eax, eax
	mov rdi, rdx
	rep stosb byte ptr es:[rdi], al
	mov rax, rdx
	jmp .L12b234
.L12b22c:
	inc dword ptr [rbx + 671884]
	xor eax, eax
.L12b234:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size alloc_vehicle_copy_record, . - alloc_vehicle_copy_record
.endif

// Records a vehicle handle and position in a 24 entry list and unfreezes it.
.ifndef FROM_C_remember_wrecked_vehicle
	.section .text.remember_wrecked_vehicle,"ax",@progbits
	.globl remember_wrecked_vehicle
	.type remember_wrecked_vehicle,@function
remember_wrecked_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdx
	mov rbx, rsi
	mov r15, rdi
	xor r13d, r13d
	lea r12, [rbp - 44]
.L12b259:
	cmp r13, 960
	je .L12b2d1
	mov rax, qword ptr [rip + synced_vehicle_table]
	cmp qword ptr [rax + r13 + 245968], 0
	jne .L12b283
	mov rdi, r15
	mov rsi, r12
	call is_live_vehicle_pointer
	test eax, eax
	jne .L12b289
.L12b283:
	add r13, 40
	jmp .L12b259
.L12b289:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov ecx, dword ptr [rbp - 44]
	mov rdi, rbx
	xor esi, esi
	mov edx, dword ptr [rax + 19168]
	mov qword ptr [rax + r13 + 245968], r15
	vmovups xmm0, xmmword ptr [rbx]
	vmovups xmmword ptr [rax + r13 + 245976], xmm0
	mov qword ptr [rax + r13 + 245992], r14
	mov dword ptr [rax + r13 + 246000], ecx
	mov dword ptr [rax + r13 + 246004], edx
	call set_wreck_frozen_state
.L12b2d1:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size remember_wrecked_vehicle, . - remember_wrecked_vehicle
.endif

// Freezes a vehicle or restores it.
.ifndef FROM_C_set_wreck_frozen_state
	.section .text.set_wreck_frozen_state,"ax",@progbits
	.globl set_wreck_frozen_state
	.type set_wreck_frozen_state,@function
set_wreck_frozen_state:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	test esi, esi
	je .L12b4e2
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L12b4ec
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp release_vehicle_to_game
.L12b4e2:
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_ALPHA
	jmp .L12b4f4
.L12b4ec:
	push 2
	pop rdx
	mov edi, NATIVE_RESET_ENTITY_ALPHA
.L12b4f4:
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 8
	pop rbx
	pop rbp
	jmp call_native_int
	.size set_wreck_frozen_state, . - set_wreck_frozen_state
.endif

// Returns a ped's passenger seat, with driver and none as zero.
.ifndef FROM_C_get_passenger_seat_number
	.section .text.get_passenger_seat_number,"ax",@progbits
	.globl get_passenger_seat_number
	.type get_passenger_seat_number,@function
get_passenger_seat_number:
	push rbp
	mov rbp, rsp
	call get_ped_seat_in_vehicle
	xor edx, edx
	cmp eax, 1
	mov ecx, eax
	cmove ecx, edx
	cmp eax, 255
	cmove ecx, edx
	mov eax, ecx
	pop rbp
	ret
	.size get_passenger_seat_number, . - get_passenger_seat_number
.endif

// Packs up to 26 vehicle mod entries into compact words.
.ifndef FROM_C_pack_vehicle_recipe_values
	.section .text.pack_vehicle_recipe_values,"ax",@progbits
	.globl pack_vehicle_recipe_values
	.type pack_vehicle_recipe_values,@function
pack_vehicle_recipe_values:
	push rbx
	mov eax, dword ptr [rdi + 952]
	mov edx, 1036
	mov r8d, 1032
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	mov eax, 26
	cmp ecx, 26
	cmovl eax, ecx
	xor ecx, ecx
.L12c184:
	cmp rax, rcx
	je .L12c1cd
	mov r9d, dword ptr [rdi + 4*rcx + 848]
	bextr r10d, r9d, edx
	bextr r11d, r9d, r8d
	movzx ebx, byte ptr [rdi + r10 + 968]
	shld r10d, r9d, 16
	mov r9d, r11d
	shl r9d, 20
	or r9d, r10d
	xor r10d, r10d
	cmp r11d, ebx
	sete r10b
	shl r10d, 24
	or r10d, r9d
	mov dword ptr [rsi + 4*rcx], r10d
	inc rcx
	jmp .L12c184
.L12c1cd:
	pop rbx
	ret
	.size pack_vehicle_recipe_values, . - pack_vehicle_recipe_values
.endif

// Tells whether a list contains a given mod value.
.ifndef FROM_C_contains_recipe_value
	.section .text.contains_recipe_value,"ax",@progbits
	.globl contains_recipe_value
	.type contains_recipe_value,@function
contains_recipe_value:
	push rbx
	mov eax, esi
	mov r8d, 1
	xor r9d, r9d
	sar eax, 31
	andn esi, eax, esi
	xor eax, eax
.L12c1e5:
	cmp rsi, r9
	je .L12c211
	mov ebx, dword ptr [rdi + 4*r9]
	test ecx, ecx
	setne r11b
	cmp ebx, 16777216
	setb r10b
	inc r9
	and r10b, r11b
	cmp dx, bx
	jne .L12c1e5
	test r10b, r10b
	jne .L12c1e5
	mov eax, r8d
.L12c211:
	pop rbx
	ret
	.size contains_recipe_value, . - contains_recipe_value
.endif

// Drops vehicle copies that moved or changed model compared with an update.
.ifndef FROM_C_handle_vehicle_copy_update
	.section .text.handle_vehicle_copy_update,"ax",@progbits
	.globl handle_vehicle_copy_update
	.type handle_vehicle_copy_update,@function
handle_vehicle_copy_update:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movzx r12d, word ptr [rdi]
	mov r15, rdi
	push 1
	pop rsi
	mov edi, r12d
	call find_vehicle_copy_by_id
	mov r14, rax
	push 2
	pop rsi
	mov edi, r12d
	call find_vehicle_copy_by_id
	mov rbx, rax
	cmp r12d, 61439
	ja .L12cefa
	test r14, r14
	je .L12cecf
	mov rax, qword ptr [rip + world_copy_table]
	lea rdi, [r14 + 200]
	mov rsi, r15
	mov edx, dword ptr [rax + 376748]
	sub edx, dword ptr [r14 + 264]
	call did_copy_move_too_far
	test eax, eax
	jne .L12cf46
.L12cecf:
	test rbx, rbx
	je .L12cefa
	mov rax, qword ptr [rip + world_copy_table]
	lea rdi, [rbx + 200]
	mov rsi, r15
	mov edx, dword ptr [rax + 376748]
	sub edx, dword ptr [rbx + 264]
	call did_copy_move_too_far
	test eax, eax
	jne .L12cf41
.L12cefa:
	test r14, r14
	je .L12cf05
	mov edi, dword ptr [r14 + 60]
	jmp .L12cf07
.L12cf05:
	xor edi, edi
.L12cf07:
	mov r15d, dword ptr [r15 + 4]
	xor esi, esi
	test r14, r14
	setne sil
	mov edx, r15d
	call did_copy_model_change
	test eax, eax
	jne .L12cf41
	test rbx, rbx
	je .L12cf2a
	mov edi, dword ptr [rbx + 60]
	jmp .L12cf2c
.L12cf2a:
	xor edi, edi
.L12cf2c:
	xor esi, esi
	test rbx, rbx
	mov edx, r15d
	setne sil
	call did_copy_model_change
	test eax, eax
	je .L12cf84
.L12cf41:
	test r14, r14
	je .L12cf5b
.L12cf46:
	mov rdi, r14
	call drop_shared_vehicle_copy
	mov rax, qword ptr [rip + world_copy_table]
	inc dword ptr [rax + 671620]
.L12cf5b:
	test rbx, rbx
	je .L12cf77
	mov rdi, rbx
	call drop_shared_vehicle_copy
	mov rax, qword ptr [rip + world_copy_table]
	inc dword ptr [rax + 671640]
	jmp .L12cf7e
.L12cf77:
	mov rax, qword ptr [rip + world_copy_table]
.L12cf7e:
	inc dword ptr [rax + 671656]
.L12cf84:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size handle_vehicle_copy_update, . - handle_vehicle_copy_update
.endif

// Counts vehicle copies of states one to three.
.ifndef FROM_C_count_all_vehicle_copies
	.section .text.count_all_vehicle_copies,"ax",@progbits
	.globl count_all_vehicle_copies
	.type count_all_vehicle_copies,@function
count_all_vehicle_copies:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	push 1
	pop rdi
	call count_copies_of_state
	mov ebx, eax
	push 2
	pop rdi
	call count_copies_of_state
	mov r14d, eax
	add r14d, ebx
	push 3
	pop rdi
	call count_copies_of_state
	add eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size count_all_vehicle_copies, . - count_all_vehicle_copies
.endif

// Removes the farthest removable vehicle copy to make room.
.ifndef FROM_C_drop_farthest_vehicle_copy
	.section .text.drop_farthest_vehicle_copy,"ax",@progbits
	.globl drop_farthest_vehicle_copy
	.type drop_farthest_vehicle_copy,@function
drop_farthest_vehicle_copy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vcvtpd2ps xmm0, xmmword ptr [rdi + 72]
	lea rbx, [rbp - 56]
	vmovlpd qword ptr [rbx], xmm0
	vcvtsd2ss xmm0, xmm15, qword ptr [rdi + 88]
	mov rdi, rsi
	mov rsi, rbx
	vmovss dword ptr [rbx + 8], xmm0
	call get_distance_for_sync
	vaddss xmm0, xmm0, dword ptr [rip + int_2402c8]
	mov r13d, 108160
	xor r14d, r14d
	vmovss dword ptr [rbp - 44], xmm0
.L12d958:
	cmp r13, 185984
	je .L12da09
	mov rdi, qword ptr [rip + world_copy_table]
	mov al, byte ptr [rdi + r13 + 270]
	dec al
	cmp al, 1
	ja .L12d98f
	cmp word ptr [rdi + r13 + 268], 61439
	ja .L12d98f
	cmp byte ptr [rdi + r13 + 75], 0
	je .L12d998
.L12d98f:
	add r13, 304
	jmp .L12d958
.L12d998:
	add rdi, r13
	call is_remote_entity_still_ours
	test eax, eax
	je .L12d98f
	mov r15, qword ptr [rip + world_copy_table]
	lea r12, [r15 + r13]
	mov rdi, r12
	call is_vehicle_copy_expired
	test eax, eax
	je .L12d98f
	cmp byte ptr [r15 + r13 + 276], 1
	ja .L12d98f
	mov rdi, qword ptr [r12]
	call is_player_inside_vehicle
	test eax, eax
	jne .L12d98f
	mov r12, qword ptr [rip + world_copy_table]
	lea r15, [rbp - 68]
	mov rsi, r15
	mov rdi, qword ptr [r12 + r13]
	call get_entity_coords_3d
	mov rdi, r15
	mov rsi, rbx
	call get_distance_for_sync
	vucomiss xmm0, dword ptr [rbp - 44]
	jbe .L12d98f
	add r12, r13
	vmovss dword ptr [rbp - 44], xmm0
	mov r14, r12
	jmp .L12d98f
.L12da09:
	test r14, r14
	je .L12da27
	push 3
	pop rsi
	mov rdi, r14
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x0f,0x00,0x00,0x00
.L12da27:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size drop_farthest_vehicle_copy, . - drop_farthest_vehicle_copy
.endif

// Starts fading a vehicle copy, or deletes it at once.
.ifndef FROM_C_drop_or_fade_vehicle_copy
	.section .text.drop_or_fade_vehicle_copy,"ax",@progbits
	.globl drop_or_fade_vehicle_copy
	.type drop_or_fade_vehicle_copy,@function
drop_or_fade_vehicle_copy:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp word ptr [rdi + 268], 61439
	mov r14, rdi
	ja .L12da60
	mov rdi, r14
	mov ebx, esi
	call is_remote_entity_still_ours
	test eax, eax
	je .L12da60
	cmp byte ptr [r14 + 75], 0
	je .L12da6c
.L12da60:
	mov rdi, r14
	pop rbx
	pop r14
	pop rbp
	jmp drop_shared_vehicle_copy
.L12da6c:
	lea rdi, [r14 + 8]
	call is_entity_still_present
	test eax, eax
	je .L12da60
	mov rdi, qword ptr [r14]
	call is_entity_used_by_player
	test eax, eax
	jne .L12da60
	lea rdi, [r14 + 276]
	add r14, 280
	mov edx, ebx
	mov rsi, r14
	pop rbx
	pop r14
	pop rbp
	jmp set_fade_direction
	.size drop_or_fade_vehicle_copy, . - drop_or_fade_vehicle_copy
.endif

// Unsure: periodically reapplies motion to a vehicle copy.
.ifndef FROM_C_refresh_copy_vehicle_motion
	.section .text.refresh_copy_vehicle_motion,"ax",@progbits
	.globl refresh_copy_vehicle_motion
	.type refresh_copy_vehicle_motion,@function
refresh_copy_vehicle_motion:
	cmp qword ptr [rip + interpolated_pose_callback], 0
	je .L12db22
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp byte ptr [rdi + 275], 0
	mov rbx, rdi
	je .L12daca
	add esi, dword ptr [rip + online_update_counter]
	test sil, 15
	jne .L12db1e
.L12daca:
	mov rdi, qword ptr [rbx]
	call is_vehicle_recently_hit
	test eax, eax
	jne .L12db1e
	mov r14, qword ptr [rbx]
	mov rdi, r14
	call is_vehicle_being_driven_remotely
	test eax, eax
	jne .L12db1e
	cmp byte ptr [rbx + 272], 0
	lea rsi, [rbx + 8]
	lea rdx, [rbx + 200]
	je .L12daff
	push 2
	pop r8
	jmp .L12db0d
.L12daff:
	xor r8d, r8d
	cmp byte ptr [rbx + 275], 0
	sete r8b
.L12db0d:
	mov rdi, r14
	xor ecx, ecx
	call apply_interpolated_ped_pose
	mov byte ptr [rbx + 275], 1
.L12db1e:
	pop rbx
	pop r14
	pop rbp
.L12db22:
	ret
	.size refresh_copy_vehicle_motion, . - refresh_copy_vehicle_motion
.endif

// Tells whether a vehicle was touched within 350 ms.
.ifndef FROM_C_is_vehicle_recently_hit
	.section .text.is_vehicle_recently_hit,"ax",@progbits
	.globl is_vehicle_recently_hit
	.type is_vehicle_recently_hit,@function
is_vehicle_recently_hit:
	mov rcx, qword ptr [rip + online_hit_table]
	test rcx, rcx
	sete dl
	test rdi, rdi
	sete sil
	xor eax, eax
	or sil, dl
	jne .L12db93
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor eax, eax
	xor edx, edx
.L12db48:
	lea rbx, [rdx + 16]
	cmp rbx, 144
	je .L12db8d
	cmp qword ptr [rcx + rdx + 7648], rdi
	mov rdx, rbx
	jne .L12db48
	call get_monotonic_time_us
	mov ecx, 1000
	xor edx, edx
	div rcx
	mov rcx, rax
	mov rax, qword ptr [rip + online_hit_table]
	sub ecx, dword ptr [rax + rbx + 7640]
	xor eax, eax
	cmp ecx, 350
	setb al
.L12db8d:
	add rsp, 8
	pop rbx
	pop rbp
.L12db93:
	ret
	.size is_vehicle_recently_hit, . - is_vehicle_recently_hit
.endif

// Tells whether a vehicle is one currently driven by a player.
.ifndef FROM_C_is_vehicle_being_driven_remotely
	.section .text.is_vehicle_being_driven_remotely,"ax",@progbits
	.globl is_vehicle_being_driven_remotely
	.type is_vehicle_being_driven_remotely,@function
is_vehicle_being_driven_remotely:
	test rdi, rdi
	je .L12dba6
	cmp rdi, qword ptr [rip + remote_driven_vehicle_state]
	jne .L12dba6
	push 1
	pop rax
	ret
.L12dba6:
	push -1
	pop rsi
	jmp is_vehicle_touched_by_other
	.size is_vehicle_being_driven_remotely, . - is_vehicle_being_driven_remotely
.endif

// Records when a vehicle copy was first seen wrecked.
.ifndef FROM_C_mark_copy_wrecked_time
	.section .text.mark_copy_wrecked_time,"ax",@progbits
	.globl mark_copy_wrecked_time
	.type mark_copy_wrecked_time,@function
mark_copy_wrecked_time:
	cmp byte ptr [rdi + 75], 0
	je .L12dd56
	push 1
	pop rax
	ret
.L12dd56:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp qword ptr [rdi + 32], 0
	mov rbx, rdi
	je .L12dd77
.L12dd66:
	xor eax, eax
	cmp qword ptr [rbx + 32], 0
	setne al
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L12dd77:
	mov rdi, rbx
	call is_remote_entity_still_ours
	test eax, eax
	je .L12dd66
	mov rdi, qword ptr [rbx]
	call is_entity_vehicle
	test eax, eax
	je .L12ddab
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rax, qword ptr [rax + 19168]
	cmp rax, 1
	adc rax, 0
	mov qword ptr [rbx + 32], rax
	jmp .L12dd66
.L12ddab:
	inc dword ptr [rip + online_vehicles_int_2cee2c]
	jmp .L12dd66
	.size mark_copy_wrecked_time, . - mark_copy_wrecked_time
.endif

// Adopts a matching car or creates a new copy for a received vehicle.
.ifndef FROM_C_create_or_adopt_vehicle_copy
	.section .text.create_or_adopt_vehicle_copy,"ax",@progbits
	.globl create_or_adopt_vehicle_copy
	.type create_or_adopt_vehicle_copy,@function
create_or_adopt_vehicle_copy:
	test byte ptr [rsi + 3], 2
	jne .L12dfef
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov rax, qword ptr [rip + world_copy_table]
	mov r15, rdi
	movzx edi, word ptr [rsi]
	mov rbx, rsi
	mov r12d, dword ptr [rax + 376748]
	call allow_create_attempt_now
	test eax, eax
	je .L12dfde
	lea rsi, [rbp - 80]
	mov rdi, rbx
	call convert_position_to_floats
	call alloc_vehicle_copy_record
	test rax, rax
	je .L12dfb2
	mov edi, dword ptr [rbx + 4]
	lea rsi, [rbp - 80]
	mov rdx, rax
	mov r14, rax
	call adopt_pending_vehicle_copy
	test eax, eax
	je .L12dfb2
	movzx edx, word ptr [rbx]
	push 2
	pop rsi
	mov rdi, r14
	call set_vehicle_copy_state
	vmovups ymm0, ymmword ptr [rbx]
	vmovups ymm1, ymmword ptr [rbx + 32]
	vmovups ymmword ptr [r14 + 232], ymm1
	vmovups ymmword ptr [r14 + 200], ymm0
	mov dword ptr [r14 + 264], r12d
	cmp byte ptr [r14 + 75], 0
	sete byte ptr [r14 + 271]
	mov byte ptr [r14 + 274], 1
	mov rdi, qword ptr [r14]
	vzeroupper
	call add_copy_to_index
	jmp .L12dfde
.L12dfb2:
	xor eax, eax
	cmp word ptr [rbx], 61440
	lea rcx, [rip + online_vehicles_data_2437f8]
	lea rdx, [rbp - 80]
	setb al
	vmovss xmm0, dword ptr [rcx + 4*rax]
	push 1
	pop rcx
	mov rdi, r15
	mov rsi, rbx
	call is_spawn_spot_occupied
	test eax, eax
	je .L12dff0
.L12dfde:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L12dfef:
	ret
.L12dff0:
	xor eax, eax
	cmp word ptr [rbx], 61440
	lea rcx, [rip + online_vehicles_data_2434e0]
	mov dword ptr [rbp - 68], r12d
	mov qword ptr [rbp - 64], r15
	mov qword ptr [rbp - 56], rbx
	setb al
	xor r13d, r13d
	vmovss xmm0, dword ptr [rcx + 4*rax]
	vmovss dword ptr [rbp - 44], xmm0
	call refresh_player_position_table
	mov r15d, eax
	lea r12, [rbp - 80]
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 96], 0
.L12e036:
	cmp r15d, r13d
	je .L12e0eb
	vmovss xmm0, dword ptr [rbp - 44]
	mov edi, r13d
	mov rsi, r12
	call is_player_near_point
	test eax, eax
	je .L12e0e3
	mov edi, r13d
	call get_vehicle_by_pool_index
	test rax, rax
	je .L12e0e3
	mov rcx, qword ptr [rbp - 64]
	mov r14, rax
	cmp r14, qword ptr [rcx + 112]
	je .L12e0e3
	mov rdi, r14
	call get_entity_model_hash
	mov rcx, qword ptr [rbp - 56]
	cmp dword ptr [rcx + 4], eax
	jne .L12e0e3
	mov rdi, r14
	call find_vehicle_copy_of_entity
	mov rbx, rax
	test rax, rax
	je .L12e0d7
.L12e092:
	mov qword ptr [rbp - 120], rbx
	mov rbx, r12
	lea r12, [rbp - 156]
	mov rdi, r14
	mov rsi, r12
	call get_entity_coords_3d
	mov rdi, r12
	mov rsi, rbx
	mov r12, rbx
	call get_distance_for_sync
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm1, xmm0
	jbe .L12e0e3
	mov rbx, qword ptr [rbp - 120]
	vmovss dword ptr [rbp - 44], xmm0
	mov qword ptr [rbp - 96], r14
	mov qword ptr [rbp - 88], rbx
	jmp .L12e0e3
.L12e0d7:
	mov rdi, r14
	call is_entity_excluded_from_sync
	test eax, eax
	je .L12e092
.L12e0e3:
	inc r13d
	jmp .L12e036
.L12e0eb:
	mov r12, qword ptr [rbp - 96]
	mov r13, qword ptr [rbp - 88]
	test r12, r12
	sete al
	test r13, r13
	setne cl
	or cl, al
	je .L12e16d
	and dword ptr [rbp - 48], 0
	mov rbx, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 64]
	mov r15d, dword ptr [rbp - 68]
	test r12, r12
	je .L12e24f
.L12e11c:
	lea rsi, [rbp - 48]
	mov rdi, r12
	call is_live_vehicle_pointer
	test eax, eax
	je .L12e24f
	test r13, r13
	je .L12e1ad
	and qword ptr [r13 + 192], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r13 + 160], ymm0
	vmovups ymmword ptr [r13 + 128], ymm0
	vmovups ymmword ptr [r13 + 96], ymm0
	vmovups ymmword ptr [r13 + 64], ymm0
	vmovups ymmword ptr [r13 + 32], ymm0
	vmovups ymmword ptr [r13], ymm0
	jmp .L12e1be
.L12e16d:
	mov rbx, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 64]
	mov r15d, dword ptr [rbp - 68]
	cmp word ptr [rbx], 61439
	ja .L12dfde
	mov rdi, r12
	call is_entity_in_exempt_list
	test eax, eax
	jne .L12dfde
	mov rdi, r12
	call is_entity_type_state_three
	test eax, eax
	jne .L12dfde
	and dword ptr [rbp - 48], 0
	jmp .L12e11c
.L12e1ad:
	call alloc_vehicle_copy_record
	mov r13, rax
	test rax, rax
	je .L12e24f
.L12e1be:
	movzx edx, word ptr [rbx]
	push 2
	pop rsi
	mov rdi, r13
	vzeroupper
	call set_vehicle_copy_state
	vmovups ymm0, ymmword ptr [rbx]
	vmovups ymm1, ymmword ptr [rbx + 32]
	mov al, 1
	mov rdi, r12
	vmovups ymmword ptr [r13 + 232], ymm1
	vmovups ymmword ptr [r13 + 200], ymm0
	mov dword ptr [r13 + 264], r15d
	mov byte ptr [r13 + 72], al
	mov qword ptr [r13], r12
	mov ecx, dword ptr [rbp - 48]
	mov dword ptr [r13 + 56], ecx
	mov ecx, dword ptr [rbx + 4]
	mov dword ptr [r13 + 60], ecx
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov rcx, qword ptr [rcx + 19168]
	mov qword ptr [r13 + 24], rcx
	mov byte ptr [r13 + 73], al
	mov byte ptr [r13 + 75], al
	add r13, 8
	mov rsi, r13
	vzeroupper
	call get_entity_script_handle
	mov rdi, r12
	call add_copy_to_index
	mov rax, qword ptr [rip + world_copy_table]
	inc dword ptr [rax + 671632]
	jmp .L12dfde
.L12e24f:
	mov rax, qword ptr [rip + world_copy_table]
	mov rdi, r14
	mov rsi, rbx
	mov edx, dword ptr [rax + 376728]
	call is_model_ready_for_copy
	test eax, eax
	je .L12dfde
	vcvtpd2ps xmm0, xmmword ptr [r14 + 72]
	lea rdx, [rbp - 168]
	movzx eax, word ptr [rbx]
	lea r15, [rbp - 80]
	mov rdi, rbx
	mov rsi, r15
	mov word ptr [rbp - 44], ax
	vmovlpd qword ptr [rdx], xmm0
	vcvtsd2ss xmm0, xmm15, qword ptr [r14 + 88]
	vmovss dword ptr [rdx + 8], xmm0
	call is_point_in_vehicle_way
	mov r14, qword ptr [rip + online_player_table]
	xor ebx, ebx
	lea r12, [rbp - 156]
	lea r13, [r14 + 29]
.L12e2b5:
	test r14, r14
	je .L12e2f9
	cmp rbx, 31
	ja .L12e2f9
	test eax, eax
	jne .L12e2f9
	xor eax, eax
	cmp byte ptr [r13], 0
	je .L12e2ed
	mov rdi, qword ptr [r13 - 13]
	test rdi, rdi
	je .L12e2ed
	mov rsi, r12
	call get_entity_coords_3d
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r15
	mov rdx, r12
	call is_point_in_vehicle_way
.L12e2ed:
	inc rbx
	add r13, 296
	jmp .L12e2b5
.L12e2f9:
	test eax, eax
	jne .L12dfde
	xor eax, eax
	cmp word ptr [rbp - 44], 61440
	lea rcx, [rip + online_vehicles_data_243700]
	setb al
	xor r15d, r15d
	vmovss xmm0, dword ptr [rcx + 4*rax]
	vmovss dword ptr [rbp - 44], xmm0
	call refresh_player_position_table
	mov r12d, eax
	lea rbx, [rbp - 80]
	lea r14, [rbp - 144]
.L12e333:
	cmp r12d, r15d
	je .L12e41b
	vmovss xmm0, dword ptr [rbp - 44]
	mov edi, r15d
	mov rsi, rbx
	call is_player_near_point
	test eax, eax
	je .L12e3d9
	mov edi, r15d
	call get_vehicle_by_pool_index
	test rax, rax
	je .L12e3d9
	mov rcx, qword ptr [rbp - 64]
	mov r13, rax
	cmp r13, qword ptr [rcx + 112]
	je .L12e3d9
	mov rdi, r13
	call is_entity_excluded_from_sync
	test eax, eax
	jne .L12e3d9
	mov rdi, r13
	call is_entity_in_exempt_list
	test eax, eax
	jne .L12e3d9
	mov rdi, r13
	xor esi, esi
	call is_vehicle_occupied
	test eax, eax
	jne .L12e3d9
	mov rdi, r13
	mov rsi, r14
	call get_entity_script_handle
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rbp - 108]
	call read_entity_velocity_if_physical
	vmovss xmm1, dword ptr [rbp - 104]
	vmovss xmm0, dword ptr [rbp - 108]
	vmovss xmm3, dword ptr [rbp - 100]
	vmovss xmm2, dword ptr [rip + int_240038]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm3, xmm3, xmm1
	vucomiss xmm2, xmm3
	ja .L12e3e1
.L12e3d9:
	inc r15d
	jmp .L12e333
.L12e3e1:
	lea rsi, [rbp - 144]
	mov rdi, r13
	call get_entity_script_handle
	mov rdi, r13
	call is_entity_type_state_three
	test eax, eax
	je .L12e430
.L12e3fc:
	mov rdi, r13
	xor esi, esi
	call delete_remote_vehicle_copy
	test eax, eax
	je .L12dfde
	mov rax, qword ptr [rip + world_copy_table]
	inc dword ptr [rax + 671636]
.L12e41b:
	push 2
	pop rdx
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
	call create_ped_copy_entity
	jmp .L12dfde
.L12e430:
	lea rdi, [rbp - 144]
	call is_entity_still_present
	test eax, eax
	je .L12e3fc
	mov rdi, r13
	call remember_hidden_vehicle
	jmp .L12dfde
	.size create_or_adopt_vehicle_copy, . - create_or_adopt_vehicle_copy
.endif

// Reuses a car from the pending delete list that matches model and place.
.ifndef FROM_C_adopt_pending_vehicle_copy
	.section .text.adopt_pending_vehicle_copy,"ax",@progbits
	.globl adopt_pending_vehicle_copy
	.type adopt_pending_vehicle_copy,@function
adopt_pending_vehicle_copy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12d, edi
	xor r13d, r13d
	mov qword ptr [rbp - 48], rdx
	mov qword ptr [rbp - 56], rsi
.L12e51a:
	cmp r13, 32
	je .L12e5f1
	mov rax, qword ptr [rip + synced_vehicle_table]
	imul rcx, r13, 200
	cmp byte ptr [rax + rcx + 6472], 0
	je .L12e5e9
	lea r14, [rax + rcx + 6400]
	cmp dword ptr [r14 + 60], r12d
	jne .L12e5e9
	mov rdi, r14
	call is_remote_entity_still_ours
	test eax, eax
	je .L12e5e9
	mov rbx, qword ptr [r14]
	lea r15, [rbp - 68]
	mov rsi, r15
	mov rdi, rbx
	call get_entity_coords_3d
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r15
	call get_distance_for_copies
	vucomiss xmm0, dword ptr [rip + int_2407dc]
	ja .L12e5e9
	mov rcx, qword ptr [rip + synced_vehicle_table]
	xor eax, eax
	xor edx, edx
.L12e595:
	cmp rdx, 3072
	je .L12e5d6
	cmp byte ptr [rcx + rdx + 16000], 0
	je .L12e5d0
	cmp qword ptr [rcx + rdx + 16024], rbx
	jne .L12e5d0
	mov rsi, qword ptr [rcx + 19168]
	sub rsi, qword ptr [rcx + rdx + 16040]
	xor edi, edi
	cmp rsi, 6000
	setb dil
	or eax, edi
.L12e5d0:
	add rdx, 96
	jmp .L12e595
.L12e5d6:
	test eax, eax
	jne .L12e5e9
	mov rdi, rbx
	push 1
	pop rsi
	call is_vehicle_occupied
	test eax, eax
	je .L12e605
.L12e5e9:
	inc r13
	jmp .L12e51a
.L12e5f1:
	xor eax, eax
.L12e5f3:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L12e605:
	mov rdi, qword ptr [rbp - 48]
	mov ecx, 200
	mov rsi, r14
	vxorps xmm0, xmm0, xmm0
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	vmovups ymmword ptr [r14 + 160], ymm0
	vmovups ymmword ptr [r14 + 128], ymm0
	vmovups ymmword ptr [r14 + 96], ymm0
	vmovups ymmword ptr [r14 + 64], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
	and qword ptr [r14 + 192], 0
	push 1
	pop rax
	jmp .L12e5f3
	.size adopt_pending_vehicle_copy, . - adopt_pending_vehicle_copy
.endif

// Returns the state three record holding an entity.
.ifndef FROM_C_find_vehicle_copy_of_entity
	.section .text.find_vehicle_copy_of_entity,"ax",@progbits
	.globl find_vehicle_copy_of_entity
	.type find_vehicle_copy_of_entity,@function
find_vehicle_copy_of_entity:
	mov ecx, 108160
	add rcx, qword ptr [rip + world_copy_table]
	xor eax, eax
	xor edx, edx
.L12e71e:
	cmp rdx, 77824
	je .L12e746
	cmp byte ptr [rcx + rdx + 270], 3
	jne .L12e737
	cmp qword ptr [rcx + rdx], rdi
	je .L12e740
.L12e737:
	add rdx, 304
	jmp .L12e71e
.L12e740:
	add rcx, rdx
	mov rax, rcx
.L12e746:
	ret
	.size find_vehicle_copy_of_entity, . - find_vehicle_copy_of_entity
.endif

// Tells whether enough free vehicle budget remains.
.ifndef FROM_C_has_vehicle_budget_room
	.section .text.has_vehicle_budget_room,"ax",@progbits
	.globl has_vehicle_budget_room
	.type has_vehicle_budget_room,@function
has_vehicle_budget_room:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_free_vehicle_budget
	cmp eax, 2147483649
	setae cl
	cmp eax, ebx
	setb al
	or al, cl
	movzx eax, al
	mov ecx, eax
	xor cl, 1
	movzx ecx, cl
	add dword ptr [rip + online_vehicles_int_2cee40], ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size has_vehicle_budget_room, . - has_vehicle_budget_room
.endif

// Tells whether another record used the vehicle within three frames.
.ifndef FROM_C_is_vehicle_touched_by_other
	.section .text.is_vehicle_touched_by_other,"ax",@progbits
	.globl is_vehicle_touched_by_other
	.type is_vehicle_touched_by_other,@function
is_vehicle_touched_by_other:
	mov eax, esi
	mov ecx, dword ptr [rip + online_update_counter]
	lea r8, [rip + remote_vehicle_records]
	imul rdx, rax, 320
	xor eax, eax
	push 1
	pop rsi
	xor r9d, r9d
.L12ef37:
	cmp r9, 10240
	je .L12ef6c
	test rdi, rdi
	je .L12ef61
	cmp rdx, r9
	je .L12ef61
	cmp qword ptr [r9 + r8], rdi
	jne .L12ef61
	mov r10d, ecx
	sub r10d, dword ptr [r9 + r8 + 132]
	cmp r10d, 3
	jb .L12ef6a
.L12ef61:
	add r9, 320
	jmp .L12ef37
.L12ef6a:
	mov eax, esi
.L12ef6c:
	ret
	.size is_vehicle_touched_by_other, . - is_vehicle_touched_by_other
.endif

// Finds the vehicle copy addressed by an event, nearest if several.
.ifndef FROM_C_find_target_vehicle_copy
	.section .text.find_target_vehicle_copy,"ax",@progbits
	.globl find_target_vehicle_copy
	.type find_target_vehicle_copy,@function
find_target_vehicle_copy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	test byte ptr [rdi + 3], 16
	jne .L12f0a9
	mov rax, qword ptr [rip + world_copy_table]
	cmp byte ptr [rax + 376696], 0
	je .L12f11d
.L12f0a5:
	xor ebx, ebx
	jmp .L12f10b
.L12f0a9:
	vmovss xmm0, dword ptr [rdi + 32]
	vmovss dword ptr [rbp - 44], xmm0
	call is_whole_number_float
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rip + int_240b20]
	test eax, eax
	vcvttss2si ecx, xmm1
	cmove ecx, eax
	xor eax, eax
	vucomiss xmm0, xmm1
	cmovae eax, ecx
	movzx ebx, ax
	push 1
	pop rsi
	mov edi, ebx
	call find_vehicle_copy_by_id
	test rax, rax
	jne .L12f0f8
	push 2
	pop rsi
	mov edi, ebx
	call find_vehicle_copy_by_id
	test rax, rax
	je .L12f0a5
.L12f0f8:
	mov rdi, rax
	mov r14, rax
	call is_remote_entity_still_ours
	xor ebx, ebx
	test eax, eax
	cmovne rbx, r14
.L12f10b:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12f11d:
	lea r14, [rbp - 68]
	mov rsi, r14
	call convert_position_to_floats
	vmovss xmm0, dword ptr [rip + int_2407dc]
	mov r12d, 108160
	xor ebx, ebx
	lea r15, [rbp - 56]
	vmovss dword ptr [rbp - 44], xmm0
.L12f142:
	cmp r12, 185984
	je .L12f10b
	mov rdi, qword ptr [rip + world_copy_table]
	cmp byte ptr [rdi + r12 + 270], 1
	jne .L12f1ac
	test byte ptr [rdi + r12 + 203], 1
	je .L12f1ac
	add rdi, r12
	call is_remote_entity_still_ours
	test eax, eax
	je .L12f1ac
	mov r13, qword ptr [rip + world_copy_table]
	mov rsi, r15
	lea rdi, [r13 + r12 + 200]
	call convert_position_to_floats
	mov rdi, r15
	mov rsi, r14
	call get_distance_for_sync
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm1, xmm0
	jbe .L12f1ac
	add r13, r12
	vmovss dword ptr [rbp - 44], xmm0
	mov rbx, r13
.L12f1ac:
	add r12, 304
	jmp .L12f142
	.size find_target_vehicle_copy, . - find_target_vehicle_copy
.endif

// Tells whether car syncing is set up and enabled.
.ifndef FROM_C_is_car_sync_enabled
	.section .text.is_car_sync_enabled,"ax",@progbits
	.globl is_car_sync_enabled
	.type is_car_sync_enabled,@function
is_car_sync_enabled:
	cmp qword ptr [rip + synced_vehicle_table], 0
	je .L13106c
	push 3
	pop rdi
	jmp is_online_feature_enabled
.L13106c:
	xor eax, eax
	ret
	.size is_car_sync_enabled, . - is_car_sync_enabled
.endif

// Creates, moves and removes the copies of other players' vehicles.
.ifndef FROM_C_update_remote_vehicle_copies
	.section .text.update_remote_vehicle_copies,"ax",@progbits
	.globl update_remote_vehicle_copies
	.type update_remote_vehicle_copies,@function
update_remote_vehicle_copies:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov r15, rdi
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 136], rsi
	push 1
	pop rbx
	xor r14d, r14d
.L131096:
	cmp r14, 12
	je .L1311d7
	imul rax, r14, 280
	lea rcx, [rip + remote_entity_slots]
	xor edx, edx
	lea r12, [rax + rcx + 1344]
	movzx eax, byte ptr [r15 + 1]
	imul rcx, rax, 39
	xor eax, eax
.L1310c3:
	cmp rcx, rdx
	je .L1310f4
	movzx esi, word ptr [r15 + rdx + 6]
	cmp si, word ptr [r12 + 200]
	jne .L1310ee
	mov esi, dword ptr [r15 + rdx + 8]
	xor edi, edi
	cmp esi, dword ptr [r12 + 202]
	sete dil
	or eax, edi
.L1310ee:
	add rdx, 39
	jmp .L1310c3
.L1310f4:
	cmp word ptr [r12 + 200], 0
	je .L1311cf
	test eax, eax
	je .L131117
	cmp byte ptr [r12 + 273], 0
	je .L1311cf
.L131117:
	cmp byte ptr [r12 + 72], 0
	je .L131182
.L13111f:
	cmp byte ptr [r12 + 272], 0
	jne .L1311ae
	mov rdi, r12
	call is_remote_entity_still_ours
	test eax, eax
	je .L1311ae
	cmp byte ptr [r12 + 273], 0
	jne .L131151
	lea rdi, [r12 + 8]
	xor esi, esi
	call set_wreck_frozen_state
.L131151:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov byte ptr [r12 + 273], 1
	mov rax, qword ptr [rax + 19168]
	sub rax, qword ptr [r12 + 24]
	cmp rax, 5000
	jb .L1311cf
	mov rdi, qword ptr [r12]
	mov esi, ebx
	call delete_remote_vehicle_copy
	jmp .L1311ae
.L131182:
	cmp byte ptr [r12 + 268], 0
	je .L1311ae
	mov edi, dword ptr [r12 + 202]
	call find_catalog_weapon_hash
	mov rdi, rax
	call release_model_by_hash
	cmp byte ptr [r12 + 72], 0
	jne .L13111f
.L1311ae:
	mov rsi, qword ptr [rbp - 136]
	mov rdi, r12
	mov byte ptr [r12 + 72], 0
	call publish_vehicle_copy_id
	mov ecx, 280
	xor eax, eax
	mov rdi, r12
	rep stosb byte ptr es:[rdi], al
.L1311cf:
	inc r14
	jmp .L131096
.L1311d7:
	lea r12, [r15 + 24]
	lea r8, [rip + online_vehicles_data_2d49b8]
	push 12
	pop r9
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	xor r14d, r14d
	vmovaps xmmword ptr [rbp - 320], xmm0
.L1311fa:
	movzx eax, byte ptr [r15 + 1]
	cmp r14, rax
	jae .L131cfb
	imul rax, r14, 39
	lea rdx, [r15 + 6]
	mov rsi, r9
	xor r13d, r13d
	movzx ecx, word ptr [rdx + rax]
	lea rbx, [rdx + rax]
	mov rdx, r8
.L131221:
	sub rsi, 1
	jb .L13124f
	movzx edi, word ptr [rdx + 200]
	cmp di, cx
	je .L131259
	test di, di
	mov edi, 0
	cmove rdi, rdx
	test r13, r13
	cmove r13, rdi
	add rdx, 280
	jmp .L131221
.L13124f:
	test r13, r13
	jne .L13125c
	jmp .L131aba
.L131259:
	mov r13, rdx
.L13125c:
	cmp byte ptr [r13 + 273], 0
	jne .L131aba
	cmp word ptr [r13 + 200], 0
	lea rcx, [r13 + 200]
	je .L131335
	mov ecx, dword ptr [r13 + 202]
	cmp ecx, dword ptr [r15 + rax + 8]
	jne .L131aba
	mov eax, dword ptr [r15 + 2]
	sub eax, dword ptr [r13 + 240]
	je .L131350
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a60]
	mov esi, dword ptr [rbp - 48]
	mov rdi, r13
	lea rdx, [rbp - 304]
	vmovss dword ptr [rbp - 128], xmm0
	call predict_vehicle_copy_position
	vmovss xmm3, dword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rip + int_240764]
	vmovss xmm2, dword ptr [rip + int_2403c8]
	vcmpltss xmm0, xmm3, dword ptr [rip + int_2407dc]
	vcmpltss xmm1, xmm1, xmm3
	vandps xmm0, xmm1, xmm0
	vmovd eax, xmm0
	vxorps xmm0, xmm0, xmm0
	push 64
	pop rcx
.L1312f8:
	cmp rcx, 67
	je .L1316b8
	vxorps xmm1, xmm1, xmm1
	test al, 1
	je .L131324
	movsx edx, word ptr [r12 + 2*rcx - 128]
	movsx esi, word ptr [r13 + 2*rcx + 90]
	sub edx, esi
	vcvtsi2ss xmm1, xmm15, edx
	vmulss xmm1, xmm1, xmm2
	vdivss xmm1, xmm1, xmm3
.L131324:
	vmovss dword ptr [r13 + 4*rcx], xmm1
	vfmadd231ss xmm0, xmm1, xmm1
	inc rcx
	jmp .L1312f8
.L131335:
	mov rax, qword ptr [rbx + 31]
	mov qword ptr [rcx + 31], rax
	vmovups ymm0, ymmword ptr [rbx]
	vmovups ymmword ptr [rcx], ymm0
	mov eax, dword ptr [r15 + 2]
	mov dword ptr [r13 + 240], eax
.L131350:
	cmp byte ptr [r13 + 72], 0
	je .L131515
	mov rdi, r13
	vzeroupper
	call is_remote_entity_still_ours
	test eax, eax
	jne .L131395
	xor eax, eax
	mov rsi, qword ptr [rbp - 136]
	mov rdi, r13
	mov byte ptr [r13 + 272], al
	and word ptr [r13 + 269], 0
	mov byte ptr [r13 + 72], al
	call publish_vehicle_copy_id
	inc dword ptr [rip + online_vehicles_int_2cee88]
.L131395:
	cmp byte ptr [r13 + 72], 0
	je .L131515
	mov rax, qword ptr [rbp - 136]
	mov rbx, qword ptr [r13]
	vcvtpd2ps xmm0, xmmword ptr [rax + 72]
	mov rdi, rbx
	vmovlpd qword ptr [rbp - 200], xmm0
	vcvtsd2ss xmm0, xmm15, qword ptr [rax + 88]
	and qword ptr [rbp - 184], 0
	vmovss dword ptr [rbp - 192], xmm0
	mov eax, dword ptr [rax + 16]
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a60]
	vmovss dword ptr [rbp - 128], xmm0
	call is_vehicle_with_physics
	cmp byte ptr [r13 + 272], 0
	lea r8, [rip + online_vehicles_data_2d49b8]
	push 12
	pop r9
	jne .L131aba
	cmp byte ptr [r13 + 271], 0
	jne .L131aba
	mov rcx, qword ptr [rbp - 136]
	mov edx, eax
	cmp rbx, qword ptr [rcx + 112]
	je .L1317a3
	test edx, edx
	je .L1317b0
	cmp byte ptr [r13 + 269], 0
	jne .L13147e
	mov byte ptr [r13 + 269], 1
	mov byte ptr [r13 + 274], 2
	lea rdi, [r13 + 8]
	push 1
	pop rsi
	mov dword ptr [rbp - 44], edx
	call set_copy_invincible
	lea rdi, [r13 + 8]
	push 1
	pop rsi
	call set_copy_protection_flags
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	lea rsi, [r13 + 8]
	push 5
	pop rdx
	push 1
	pop rcx
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
	mov edx, dword ptr [rbp - 44]
.L13147e:
	movzx eax, byte ptr [r13 + 238]
	test al, 1
	jne .L1319fa
	mov sil, byte ptr [r13 + 274]
	mov ecx, 257
	bextr eax, eax, ecx
	cmp sil, al
	je .L1317ce
	mov byte ptr [rbp - 52], sil
	mov qword ptr [rbp - 88], rax
	mov dword ptr [rbp - 44], edx
	mov rdi, rbx
	push 26
	pop rsi
	call get_entity_extension
	test rax, rax
	je .L1314fb
	lea rsi, [r13 + 8]
	mov rdi, rbx
	call is_vehicle_engine_state_on
	cmp eax, dword ptr [rbp - 88]
	je .L1314fb
	xor eax, eax
	cmp byte ptr [rbp - 52], 2
	mov rcx, qword ptr [rbp - 88]
	mov edi, NATIVE_CONTROL_LANDING_GEAR
	lea rsi, [r13 + 8]
	sete al
	lea ecx, [rcx + 2*rax]
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1314fb:
	mov al, byte ptr [r13 + 238]
	mov edx, dword ptr [rbp - 44]
	shr al
	and al, 1
	mov byte ptr [r13 + 274], al
	jmp .L1317ce
.L131515:
	mov edi, dword ptr [r13 + 202]
	vzeroupper
	call find_catalog_weapon_hash
	test rax, rax
	je .L131aaf
	test byte ptr [r13 + 238], 1
	jne .L131aaf
	mov rdi, rax
	mov rbx, rax
	call has_model_loaded
	test eax, eax
	je .L131780
	cmp byte ptr [rip + data_2d7ed2], 0
	jne .L131aaf
	push 88
	pop rdi
	call has_vehicle_budget_room
	test eax, eax
	je .L131aaf
	mov esi, dword ptr [rbp - 48]
	mov rdi, r13
	lea rdx, [rbp - 80]
	call predict_vehicle_copy_position
	mov esi, dword ptr [rbp - 48]
	mov rdi, r13
	lea rdx, [rbp - 304]
	call predict_vehicle_copy_rotation
	lea rdi, [rbp - 304]
	call get_heading_from_quaternion
	vxorps xmm1, xmm1, xmm1
	mov eax, dword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 80]
	and dword ptr [rip + vehicle_query_result], 0
	mov cl, 1
	lea rdi, [rip + online_vehicles_block_2eaaa0]
	lea rsi, [rip + online_vehicles_block_2eab50]
	vmovups ymmword ptr [rip + online_vehicles_block_2eaaa0], ymm1
	vmovups ymmword ptr [rip + online_vehicles_block_2eab20], ymm1
	vmovups ymmword ptr [rip + online_vehicles_block_2eaac0], ymm1
	vmovups ymmword ptr [rip + online_vehicles_block_2eaae0], ymm1
	vmovups ymmword ptr [rip + online_vehicles_block_2eab00], ymm1
	vmovups ymmword ptr [rip + online_vehicles_data_2eab30], ymm1
	mov qword ptr [rip + online_vehicles_block_2eaaa0], rbx
	or dword ptr [rip + online_vehicles_data_2eaabc], -1
	vmovups ymmword ptr [rip + online_vehicles_block_2eab50], ymm1
	vmovups ymmword ptr [rip + online_vehicles_block_2eab70], ymm1
	vmovups ymmword ptr [rip + online_vehicles_block_2eab90], ymm1
	mov dword ptr [rip + online_vehicles_data_2eaac8], eax
	mov qword ptr [rip + online_vehicles_block_2eaac0], rdx
	lea rdx, [rip + vehicle_query_result]
	mov eax, GAME_CODE_71DD370
	vmovss dword ptr [rip + online_vehicles_data_2eaad0], xmm0
	mov byte ptr [rip + online_vehicles_data_2eaada], cl
	mov byte ptr [rip + online_vehicles_data_2eaae5], cl
	vzeroupper
	call rax
	cmp eax, -1
	je .L131aaf
	cmp dword ptr [rip + vehicle_query_result], 5
	jne .L131aaf
	mov rax, r13
	lea rcx, [rip + remote_entity_slots]
	mov byte ptr [rip + data_2d7ed2], 1
	sub rax, rcx
	mov ecx, 280
	add rax, -1344
	cqo
	idiv rcx
	mov rdx, qword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 72]
	mov byte ptr [rip + data_2d7ed3], al
	movzx eax, word ptr [r13 + 200]
	mov word ptr [rip + data_2d7ed0], ax
	mov qword ptr [rip + remote_vehicle_sync_state], rbx
	and dword ptr [rip + data_2d7ecc], 0
	mov qword ptr [rip + data_2d7ec0], rdx
	mov dword ptr [rip + online_vehicles_data_2d7ec8], ecx
	jmp .L131aaf
.L1316b8:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	xor ecx, ecx
	vcmpltss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_24076c]
	vandps xmm0, xmm1, xmm0
	vmovd eax, xmm0
.L1316d8:
	cmp rcx, 3
	setae dl
	or dl, al
	test dl, 1
	jne .L1316f4
	and dword ptr [r13 + 4*rcx + 256], 0
	inc rcx
	jmp .L1316d8
.L1316f4:
	mov rax, qword ptr [rbx + 31]
	lea rcx, [r13 + 200]
	mov esi, dword ptr [rbp - 48]
	mov rdi, r13
	mov qword ptr [rcx + 31], rax
	vmovups ymm0, ymmword ptr [rbx]
	lea rbx, [rbp - 80]
	mov rdx, rbx
	vmovups ymmword ptr [rcx], ymm0
	mov eax, dword ptr [r15 + 2]
	mov dword ptr [r13 + 240], eax
	vzeroupper
	call predict_vehicle_copy_position
	lea rdi, [rbp - 304]
	mov rsi, rbx
	call get_distance_3d_world
	vmovss xmm2, dword ptr [rip + int_240554]
	xor eax, eax
.L131744:
	cmp rax, 3
	je .L131350
	vucomiss xmm0, xmm2
	vxorps xmm1, xmm1, xmm1
	ja .L131771
	vmovss xmm1, dword ptr [r13 + 4*rax + 244]
	vaddss xmm1, xmm1, dword ptr [rbp + 4*rax - 304]
	vsubss xmm1, xmm1, dword ptr [rbp + 4*rax - 80]
.L131771:
	vmovss dword ptr [r13 + 4*rax + 244], xmm1
	inc rax
	jmp .L131744
.L131780:
	cmp byte ptr [r13 + 268], 0
	jne .L131aaf
	mov rdi, rbx
	call request_model
	mov byte ptr [r13 + 268], 1
	jmp .L131aaf
.L1317a3:
	mov byte ptr [r13 + 272], 1
	jmp .L131aba
.L1317b0:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rax, qword ptr [rax + 19168]
	sub rax, qword ptr [r13 + 24]
	cmp rax, 500
	jb .L131aba
.L1317ce:
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm2, dword ptr [rbp - 128]
	mov esi, dword ptr [rbp - 48]
	mov dword ptr [rbp - 44], edx
	mov rdi, r13
	lea rdx, [rbp - 100]
	vaddss xmm0, xmm2, xmm1
	vdivss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240234]
	vmovss dword ptr [rbp - 88], xmm0
	vaddss xmm0, xmm2, xmm1
	vdivss xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	call predict_vehicle_copy_position
	mov esi, dword ptr [rbp - 48]
	mov rdi, r13
	lea rdx, [rbp - 80]
	call predict_vehicle_copy_rotation
	mov rdi, rbx
	lea rsi, [rbp - 224]
	vmovss dword ptr [rbp - 176], xmm0
	call get_entity_coords_3d
	lea rdi, [rbx + 64]
	lea rsi, [rbx + 80]
	lea rdx, [rbx + 96]
	lea rcx, [rbp - 240]
	call convert_axes_to_quaternion
	vmovss xmm5, dword ptr [rip + int_2403c8]
	vxorps xmm6, xmm6, xmm6
	xor eax, eax
.L13185b:
	cmp rax, 4
	je .L131876
	vmovss xmm0, dword ptr [rbp + 4*rax - 240]
	vfmadd231ss xmm6, xmm0, dword ptr [rbp + 4*rax - 80]
	inc rax
	jmp .L13185b
.L131876:
	vmovaps xmm4, xmmword ptr [rbp - 128]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov al, byte ptr [r13 + 270]
	mov edx, dword ptr [rbp - 44]
	xor ecx, ecx
	vxorps xmm2, xmm4, xmmword ptr [rbp - 320]
	vsubss xmm1, xmm0, xmm4
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm3, xmm6, xmm0
	vblendvps xmm2, xmm4, xmm2, xmm3
.L1318aa:
	cmp rcx, 4
	je .L1318d8
	vmovss xmm3, dword ptr [rbp + 4*rcx - 80]
	test al, al
	je .L1318c8
	vmulss xmm4, xmm2, dword ptr [rbp + 4*rcx - 240]
	vfmadd213ss xmm3, xmm1, xmm4
.L1318c8:
	vmovss dword ptr [rbp + 4*rcx - 80], xmm3
	vfmadd231ss xmm0, xmm3, xmm3
	inc rcx
	jmp .L1318aa
.L1318d8:
	vmovss xmm3, dword ptr [rbp - 88]
	vucomiss xmm0, xmm5
	jbe .L131904
	vsqrtss xmm0, xmm0, xmm0
	xor eax, eax
.L1318e9:
	cmp rax, 4
	je .L131904
	vmovss xmm1, dword ptr [rbp + 4*rax - 80]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rbp + 4*rax - 80], xmm1
	inc rax
	jmp .L1318e9
.L131904:
	xor eax, eax
.L131906:
	cmp rax, 6
	je .L13195d
	movsx ecx, word ptr [r13 + rax + 218]
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm0, xmm0, xmm5
	vmovss dword ptr [rbp + 2*rax - 172], xmm0
	vmulss xmm1, xmm3, dword ptr [r13 + 2*rax + 244]
	vmovss dword ptr [r13 + 2*rax + 244], xmm1
	vaddss xmm2, xmm1, dword ptr [rbp + 2*rax - 100]
	vaddss xmm1, xmm1, xmm1
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp + 2*rax - 160], xmm0
	vmovss dword ptr [rbp + 2*rax - 100], xmm2
	add rax, 2
	jmp .L131906
.L13195d:
	test edx, edx
	je .L1319c7
	lea rdi, [rbp - 100]
	lea rsi, [rbp - 224]
	vmovaps xmmword ptr [rbp - 128], xmm6
	call get_distance_3d_world
	lea rdi, [rbp - 100]
	lea rsi, [rbp - 200]
	vmovss dword ptr [rbp - 44], xmm0
	call get_distance_3d_world
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vmovaps xmm2, xmmword ptr [rbp - 128]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x5b,0xe7,0x10,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xae,0xe9,0x10,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm1, xmm0
	ja .L1319c7
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm0, dword ptr [rip + online_vehicles_int_2407bc]
	ja .L131a52
.L1319c7:
	mov rdi, rbx
	call is_automobile_entity
	test eax, eax
	je .L131aaf
	mov rdi, rbx
	lea rsi, [rbp - 100]
	lea rdx, [rbp - 80]
	lea rcx, [rbp - 304]
	call build_world_matrix
	lea rdx, [rbp - 304]
	jmp .L131a8b
.L1319fa:
	mov byte ptr [r13 + 271], 1
	xor esi, esi
	vmovups xmm0, xmmword ptr [r13 + 8]
	add r13, 8
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 304], xmm0
	vmovss xmm0, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rbp - 288], ymm0
	vzeroupper
	call set_copy_invincible
	mov edi, NATIVE_EXPLODE_VEHICLE
	lea rsi, [rbp - 304]
	push 6
	pop rdx
	call call_native_no_result_buffer
	push 12
	pop r9
	lea r8, [rip + online_vehicles_data_2d49b8]
	jmp .L131aba
.L131a52:
	xor eax, eax
.L131a54:
	cmp rax, 3
	je .L131a89
	vmovss xmm0, dword ptr [rbp + 4*rax - 100]
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rax - 224]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp + 4*rax - 160]
	vmovss dword ptr [rbp + 4*rax - 160], xmm0
	inc rax
	jmp .L131a54
.L131a89:
	xor edx, edx
.L131a8b:
	lea rsi, [r13 + 8]
	mov rdi, rbx
	lea rcx, [rbp - 160]
	lea r8, [rbp - 184]
	call apply_vehicle_transform_and_speed
	cmp byte ptr [r13 + 270], 0
	je .L131ac6
.L131aaf:
	lea r8, [rip + online_vehicles_data_2d49b8]
	push 12
	pop r9
.L131aba:
	inc r14
	add r12, 39
	jmp .L1311fa
.L131ac6:
	mov rdi, rbx
	push 47
	pop rsi
	call get_entity_extension
	test rax, rax
	je .L131aaf
	vmovss xmm2, dword ptr [rip + int_2403c8]
	movzx ecx, word ptr [r13 + 236]
	mov rbx, rax
	mov eax, dword ptr [r13 + 240]
	xor edx, edx
.L131af2:
	cmp rdx, 3
	je .L131b25
	movsx esi, word ptr [r13 + 2*rdx + 230]
	vmovss xmm1, dword ptr [rip + int_240038]
	vcvtsi2ss xmm0, xmm15, esi
	vfmadd213ss xmm0, xmm1, dword ptr [r13 + 4*rdx + 206]
	vmovss dword ptr [rbp + 4*rdx - 212], xmm0
	inc rdx
	jmp .L131af2
.L131b25:
	movzx ecx, cx
	mov edx, dword ptr [rbp - 48]
	mov byte ptr [r13 + 270], 1
	vcvtsi2ss xmm0, xmm15, ecx
	sub edx, eax
	vcvtsi2ss xmm1, xmm15, edx
	vmulss xmm1, xmm1, dword ptr [rip + int_240a60]
	vfmadd231ss xmm1, xmm0, xmm2
	test cx, cx
	je .L131aaf
	vmovss xmm0, dword ptr [rbp - 172]
	lea rdi, [rbp - 80]
	vmovss dword ptr [rbp - 128], xmm1
	vmovss dword ptr [rbp - 148], xmm0
	vmovss xmm0, dword ptr [rbp - 168]
	vmovss dword ptr [rbp - 140], xmm0
	vmovss xmm0, dword ptr [rbp - 164]
	vmovss dword ptr [rbp - 144], xmm0
	call get_heading_from_quaternion
	vmovss dword ptr [rbp - 88], xmm0
	lea rdi, [rbp - 100]
	lea rsi, [rbp - 212]
	vmovss xmm0, dword ptr [GAME_EB99610]
	vmovss dword ptr [rbp - 52], xmm0
	vmovss xmm0, dword ptr [rbx + 1044]
	vmovss dword ptr [rbp - 44], xmm0
	call get_distance_3d_world
	vmovss xmm5, dword ptr [rbp - 128]
	vmovss xmm8, dword ptr [rbp - 44]
	vucomiss xmm5, dword ptr [rip + int_240764]
	vmulss xmm1, xmm5, dword ptr [rip + int_240b24]
	jbe .L131aaf
	vucomiss xmm8, dword ptr [rip + int_23fd10]
	jbe .L131aaf
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jbe .L131aaf
	vucomiss xmm1, xmm0
	jbe .L131aaf
	vmovss xmm1, dword ptr [rbp - 140]
	vmovss xmm2, dword ptr [rbp - 148]
	vmulss xmm1, xmm1, xmm1
	vfmadd213ss xmm2, xmm2, xmm1
	vmovss xmm1, dword ptr [rbp - 144]
	vfmadd213ss xmm1, xmm1, xmm2
	vdivss xmm2, xmm0, xmm8
	vsqrtss xmm1, xmm1, xmm1
	vcvttss2si rax, xmm2
	add eax, 2
	cmp eax, 32
	push 32
	pop rcx
	vmovss xmm6, dword ptr [rbp - 88]
	vmovss xmm7, dword ptr [rbp - 52]
	cmovae eax, ecx
	mov rcx, rbx
	xor esi, esi
	add rcx, 16
	mov rdx, rcx
.L131c5d:
	cmp rsi, rax
	je .L131cea
	mov edi, esi
	xor r8d, r8d
	not edi
	add edi, eax
	vcvtsi2ss xmm2, xmm15, rdi
	mov rdi, rsi
	shl rdi, 5
	vmulss xmm2, xmm8, xmm2
	vdivss xmm2, xmm2, xmm0
	vminss xmm2, xmm2, dword ptr [rip + int_23fd10]
.L131c8b:
	cmp r8, 3
	je .L131cb6
	vmovss xmm3, dword ptr [rbp + 4*r8 - 100]
	vmovss xmm4, dword ptr [rbp + 4*r8 - 212]
	vsubss xmm4, xmm4, xmm3
	vfmadd213ss xmm4, xmm2, xmm3
	vmovss dword ptr [rdx + 4*r8], xmm4
	inc r8
	jmp .L131c8b
.L131cb6:
	vfnmadd213ss xmm2, xmm5, xmm7
	mov r8d, esi
	inc rsi
	add rdx, 32
	shl r8d, 16
	vmovss dword ptr [rcx + rdi + 12], xmm2
	mov dword ptr [rcx + rdi + 16], r8d
	vmovss dword ptr [rcx + rdi + 20], xmm1
	vmovss dword ptr [rcx + rdi + 24], xmm6
	and dword ptr [rcx + rdi + 28], 0
	jmp .L131c5d
.L131cea:
	mov dword ptr [rbx + 1048], eax
	mov dword ptr [rbx + 1040], eax
	jmp .L131aaf
.L131cfb:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_remote_vehicle_copies, . - update_remote_vehicle_copies
.endif

// Tells whether an entity is free to be taken over.
.ifndef FROM_C_can_copy_replace_entity
	.section .text.can_copy_replace_entity,"ax",@progbits
	.globl can_copy_replace_entity
	.type can_copy_replace_entity,@function
can_copy_replace_entity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	cmp rdi, qword ptr [rsi + 112]
	je .L131e23
	mov r14, rdi
	call is_entity_type_state_three
	test eax, eax
	jne .L131e23
	mov rdi, r14
	call is_entity_synced_vehicle
	test eax, eax
	jne .L131e23
	mov rdi, r14
	call is_entity_in_exempt_list
	mov ebx, eax
	xor ebx, 1
.L131e23:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size can_copy_replace_entity, . - can_copy_replace_entity
.endif

// Tells whether an entity is a vehicle with its needed components.
.ifndef FROM_C_is_vehicle_with_physics
	.section .text.is_vehicle_with_physics,"ax",@progbits
	.globl is_vehicle_with_physics
	.type is_vehicle_with_physics,@function
is_vehicle_with_physics:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	call is_entity_vehicle
	xor ebx, ebx
	test eax, eax
	je .L131e61
	push 12
	pop rsi
	mov rdi, r14
	call get_entity_extension
	test rax, rax
	je .L131e61
	mov rdi, r14
	xor esi, esi
	call get_entity_extension
	xor ebx, ebx
	test rax, rax
	setne bl
.L131e61:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_vehicle_with_physics, . - is_vehicle_with_physics
.endif

// Unsure: tests whether a vehicle query returns 1 or 4.
.ifndef FROM_C_is_vehicle_engine_state_on
	.section .text.is_vehicle_engine_state_on,"ax",@progbits
	.globl is_vehicle_engine_state_on
	.type is_vehicle_engine_state_on,@function
is_vehicle_engine_state_on:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	push 26
	pop rsi
	call get_entity_extension
	test rax, rax
	je .L132073
	push 2
	pop rdx
	mov edi, NATIVE_GET_LANDING_GEAR_STATE
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L132075
.L132073:
	xor eax, eax
.L132075:
	cmp eax, 1
	sete cl
	cmp eax, 4
	sete al
	or al, cl
	movzx eax, al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_vehicle_engine_state_on, . - is_vehicle_engine_state_on
.endif

// Predicts a copy's position from velocity and acceleration.
.ifndef FROM_C_predict_vehicle_copy_position
	.section .text.predict_vehicle_copy_position,"ax",@progbits
	.globl predict_vehicle_copy_position
	.type predict_vehicle_copy_position,@function
predict_vehicle_copy_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea r15, [rbp - 28]
	mov rbx, rdx
	mov r14, rdi
	mov rdx, r15
	call get_update_age_seconds
	vmovss xmm2, dword ptr [r15]
	vmulss xmm1, xmm0, dword ptr [rip + int_2403c8]
	xor eax, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x4a,0xe1,0x10,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x9d,0xe3,0x10,0x00
.endif
	vmulss xmm0, xmm2, xmm0
.L1320e6:
	cmp rax, 3
	je .L132117
	movsx ecx, word ptr [r14 + 2*rax + 218]
	vcvtsi2ss xmm2, xmm15, ecx
	vfmadd213ss xmm2, xmm1, dword ptr [r14 + 4*rax + 206]
	vfmadd231ss xmm2, xmm0, dword ptr [r14 + 4*rax + 256]
	vmovss dword ptr [rbx + 4*rax], xmm2
	inc rax
	jmp .L1320e6
.L132117:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size predict_vehicle_copy_position, . - predict_vehicle_copy_position
.endif

// Returns the age of an update, capped at 1.5 seconds.
.ifndef FROM_C_get_update_age_seconds
	.section .text.get_update_age_seconds,"ax",@progbits
	.globl get_update_age_seconds
	.type get_update_age_seconds,@function
get_update_age_seconds:
	sub esi, dword ptr [rdi + 240]
	mov eax, 4294966296
	mov ecx, 10000
	cmp esi, 4294966297
	cmovge eax, esi
	cmp eax, ecx
	cmovge eax, ecx
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a60]
	vminss xmm1, xmm0, dword ptr [rip + int_23ff68]
	vmovss dword ptr [rdx], xmm1
	ret
	.size get_update_age_seconds, . - get_update_age_seconds
.endif

// Predicts a copy's rotation quaternion from turn rate.
.ifndef FROM_C_predict_vehicle_copy_rotation
	.section .text.predict_vehicle_copy_rotation,"ax",@progbits
	.globl predict_vehicle_copy_rotation
	.type predict_vehicle_copy_rotation,@function
predict_vehicle_copy_rotation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	movsx eax, word ptr [rdi + 218]
	vmovss xmm1, dword ptr [rip + int_2403c8]
	mov rbx, rdx
	vxorps xmm3, xmm3, xmm3
	vcvtsi2ss xmm0, xmm15, eax
	movsx eax, word ptr [rdi + 220]
	vmulss xmm0, xmm0, xmm1
	vcvtsi2ss xmm2, xmm15, eax
	vmulss xmm2, xmm2, xmm1
	vmulss xmm1, xmm2, xmm2
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_240a00]
	jbe .L1321bb
	vmulss xmm2, xmm2, dword ptr [rdi + 256]
	vfmsub231ss xmm2, xmm0, dword ptr [rdi + 260]
	vdivss xmm3, xmm2, xmm1
.L1321bb:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_23ff0c]
	xor eax, eax
.L1321cd:
	cmp rax, 3
	je .L1321f3
	movsx ecx, word ptr [rdi + 2*rax + 224]
	vcvtsi2ss xmm2, xmm15, ecx
	vdivss xmm2, xmm2, xmm1
	vmovss dword ptr [rbp + 4*rax - 48], xmm2
	vfnmadd231ss xmm0, xmm2, xmm2
	inc rax
	jmp .L1321cd
.L1321f3:
	vxorps xmm1, xmm1, xmm1
	lea r14, [rbp - 60]
	vmovss dword ptr [rbp - 28], xmm3
	vmaxss xmm0, xmm0, xmm1
	mov rdx, r14
	vsqrtss xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	call get_update_age_seconds
	vmovss xmm0, dword ptr [rbp - 28]
	lea r15, [rbp - 52]
	vmulss xmm0, xmm0, dword ptr [r14]
	lea r14, [rbp - 56]
	mov rsi, r15
	mov rdi, r14
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	call sin_cos_approx
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovss xmm1, dword ptr [rbp - 40]
	vmovss xmm4, dword ptr [rbp - 44]
	vmovaps xmm3, xmmword ptr [rbp - 48]
	vmovaps xmm7, xmmword ptr [rbp - 80]
	vbroadcastss xmm6, dword ptr [r14]
	vbroadcastss xmm5, dword ptr [r15]
	vxorps xmm2, xmm1, xmm0
	vxorps xmm0, xmm4, xmm0
	vinsertps xmm1, xmm3, xmm1, 32
	vunpcklps xmm0, xmm0, xmm3
	vinsertps xmm1, xmm1, xmm7, 48
	vinsertps xmm0, xmm0, xmm7, 32
	vinsertps xmm0, xmm0, xmm2, 48
	vmulps xmm0, xmm0, xmm6
	vfmadd213ps xmm1, xmm5, xmm0
	vmovss xmm0, dword ptr [rbp - 28]
	vmovups xmmword ptr [rbx], xmm1
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size predict_vehicle_copy_rotation, . - predict_vehicle_copy_rotation
.endif

// Writes a vehicle's matrix and linear and angular velocity.
.ifndef FROM_C_apply_vehicle_transform_and_speed
	.section .text.apply_vehicle_transform_and_speed,"ax",@progbits
	.globl apply_vehicle_transform_and_speed
	.type apply_vehicle_transform_and_speed,@function
apply_vehicle_transform_and_speed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov qword ptr [rbp - 48], r8
	mov r15, rcx
	mov r14, rsi
	mov r12, rdi
	mov rbx, qword ptr [rip + online_current_step_name]
	test rdx, rdx
	je .L132477
	lea rax, [rip + aCarsMatrix]
	mov edi, GAME_EAB6F10
	mov r13, rdx
	mov qword ptr [rip + online_current_step_name], rax
	mov eax, GAME_CODE_401050
	call rax
	push 1
	pop rcx
	mov eax, GAME_CODE_57CB90
	mov rdi, r12
	mov rsi, r13
	mov edx, ecx
	xor r8d, r8d
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
.L132477:
	lea rax, [rip + aCarsSpeeds]
	mov rdi, r12
	mov qword ptr [rip + online_current_step_name], rax
	call is_vehicle_with_physics
	test eax, eax
	je .L1324c8
	push 4
	pop r12
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, r14
	mov edx, r12d
	mov rcx, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	mov rcx, qword ptr [rbp - 48]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, r14
	mov edx, r12d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
.L1324c8:
	mov qword ptr [rip + online_current_step_name], rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_vehicle_transform_and_speed, . - apply_vehicle_transform_and_speed
.endif

// Records a vehicle's doors, windows, tyres and engine flags into a few bytes.
.ifndef FROM_C_read_vehicle_damage_state
	.section .text.read_vehicle_damage_state,"ax",@progbits
	.globl read_vehicle_damage_state
	.type read_vehicle_damage_state,@function
read_vehicle_damage_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	call get_entity_from_handle
	and dword ptr [rbx], 0
	and word ptr [rbx + 4], 0
	mov edi, NATIVE_GET_VEHICLE_BODY_HEALTH
	mov rsi, r14
	mov qword ptr [rbp - 48], rax
	call read_health_as_byte
	mov edi, NATIVE_GET_VEHICLE_ENGINE_HEALTH
	mov rsi, r14
	mov byte ptr [rbx + 4], al
	call read_health_as_byte
	xor r12d, r12d
	mov byte ptr [rbx + 5], al
	push 3
	pop r13
	push 4
	pop r15
.L1356d2:
	cmp r12, 6
	je .L13579a
	mov edi, NATIVE_IS_VEHICLE_DOOR_FULLY_OPEN
	mov rsi, r14
	mov edx, r13d
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and eax, 1
	mov edi, NATIVE_IS_VEHICLE_DOOR_BROKEN
	mov rsi, r14
	mov edx, r13d
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	shlx rax, rax, r12
	or byte ptr [rbx], al
	call call_native_int
	and eax, 1
	mov edi, NATIVE_IS_VEHICLE_TYRE_BURST
	mov rsi, r14
	mov edx, r15d
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	shlx rax, rax, r12
	or byte ptr [rbx + 1], al
	call call_native_int
	and eax, 1
	shlx rax, rax, r12
	or byte ptr [rbx + 2], al
	cmp r12, 3
	ja .L135792
	mov edi, NATIVE_IS_VEHICLE_WINDOW_INTACT
	mov rsi, r14
	mov edx, r13d
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L135792
	cmp qword ptr [rbp - 48], 0
	je .L135787
	mov rdi, qword ptr [rbp - 48]
	mov esi, r12d
	call get_vehicle_wheel_damage
	vucomiss xmm0, dword ptr [rip + int_2407e0]
	ja .L135792
.L135787:
	push 1
	pop rax
	shlx eax, eax, r12d
	or byte ptr [rbx + 3], al
.L135792:
	inc r12
	jmp .L1356d2
.L13579a:
	xor r15d, r15d
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, qword ptr [rbp - 48]
	mov r12, rax
	test rdi, rdi
	je .L1357cd
	call is_ped_aiming_or_armed
	mov r15d, eax
	shl r15b, 7
.L1357cd:
	shl r12b, 6
	and r12b, 64
	or r12b, r15b
	or byte ptr [rbx], r12b
	push 2
	pop rdx
	mov edi, NATIVE_GET_CONVERTIBLE_ROOF_STATE
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	dec eax
	cmp eax, 2
	setb al
	shl al, 6
	or byte ptr [rbx + 1], al
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_vehicle_damage_state, . - read_vehicle_damage_state
.endif

// Lists and sorts the hashes of parts fitted on a vehicle, skipping one kind.
.ifndef FROM_C_collect_vehicle_mod_hashes
	.section .text.collect_vehicle_mod_hashes,"ax",@progbits
	.globl collect_vehicle_mod_hashes
	.type collect_vehicle_mod_hashes,@function
collect_vehicle_mod_hashes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 56], rsi
	call get_entity_fragment_data
	xor ebx, ebx
	test rax, rax
	je .L1358b9
	mov r14d, dword ptr [rax + 772]
	lea ecx, [r14 - 1024]
	cmp ecx, 4294966273
	jb .L1358b9
	mov rdi, qword ptr [rax + 776]
	mov qword ptr [rbp - 64], rdi
	call is_valid_pointer
	test eax, eax
	je .L1358b9
	xor ebx, ebx
	xor r15d, r15d
.L135867:
	cmp r15, r14
	jae .L1358ae
	cmp ebx, dword ptr [rbp - 44]
	jae .L1358ae
	mov rax, qword ptr [rbp - 64]
	mov r13, qword ptr [rax + 8*r15]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L1358a9
	mov r12d, dword ptr [r13 + 28]
	test r12d, r12d
	je .L1358a9
	mov rdi, r13
	call get_model_info_type_hash
	cmp eax, 2354512418
	je .L1358a9
	mov rcx, qword ptr [rbp - 56]
	mov eax, ebx
	inc ebx
	mov dword ptr [rcx + 4*rax], r12d
.L1358a9:
	inc r15
	jmp .L135867
.L1358ae:
	mov rdi, qword ptr [rbp - 56]
	mov esi, ebx
	call sort_small_number_list
.L1358b9:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_vehicle_mod_hashes, . - collect_vehicle_mod_hashes
.endif

// Encodes a vehicle's colors seed, plate text and dirt level as tagged tokens.
.ifndef FROM_C_encode_plate_and_dirt_tokens
	.section .text.encode_plate_and_dirt_tokens,"ax",@progbits
	.globl encode_plate_and_dirt_tokens
	.type encode_plate_and_dirt_tokens,@function
encode_plate_and_dirt_tokens:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14, rdi
	call get_entity_model_hash
	mov ecx, 4276965376
	xor edx, edx
	mov rsi, rbx
.L1358f0:
	cmp rdx, 36
	je .L135915
	shrx edi, eax, edx
	add rdx, 12
	and edi, 4095
	add edi, ecx
	add ecx, 4096
	mov dword ptr [rsi], edi
	add rsi, 4
	jmp .L1358f0
.L135915:
	lea rsi, [rbp - 48]
	mov rdi, r14
	call read_vehicle_plate_text
	test eax, eax
	je .L1359aa
	xor r12d, r12d
	xor r13d, r13d
.L13592f:
	cmp r12, 4
	je .L13596e
	movsx edi, byte ptr [rbp + 2*r12 - 48]
	call encode_plate_character
	movsx edi, byte ptr [rbp + 2*r12 - 47]
	mov r15d, eax
	shl r15d, 6
	call encode_plate_character
	or eax, r13d
	add r13d, 4096
	or eax, r15d
	or eax, 4276944896
	mov dword ptr [rbx + 4*r12 + 12], eax
	inc r12
	jmp .L13592f
.L13596e:
	lea r15, [rbp - 64]
	mov rdi, r14
	mov rsi, r15
	call get_entity_script_handle
	push 2
	pop rdx
	mov edi, NATIVE_GET_VEHICLE_DIRT_LEVEL
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovd xmm0, eax
	call quantize_unit_to_nibble
	or eax, 4276961280
	mov dword ptr [rbx + 28], eax
	push 8
	jmp .L1359ac
.L1359aa:
	push 3
.L1359ac:
	pop rax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size encode_plate_and_dirt_tokens, . - encode_plate_and_dirt_tokens
.endif

// Compares two damage records, allowing small drift in the health bytes.
.ifndef FROM_C_has_vehicle_damage_changed
	.section .text.has_vehicle_damage_changed,"ax",@progbits
	.globl has_vehicle_damage_changed
	.type has_vehicle_damage_changed,@function
has_vehicle_damage_changed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r15, rdi
	push 4
	pop rdx
	call memcmp
	push 1
	pop r14
	test eax, eax
	jne .L135a07
	movzx edi, byte ptr [r15 + 4]
	movzx esi, byte ptr [rbx + 4]
	call abs_byte_difference
	cmp eax, 7
	jg .L135a07
	movzx edi, byte ptr [r15 + 5]
	movzx esi, byte ptr [rbx + 5]
	call abs_byte_difference
	xor r14d, r14d
	cmp eax, 8
	setge r14b
.L135a07:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size has_vehicle_damage_changed, . - has_vehicle_damage_changed
.endif

// Reads a float from a native and scales it from 0..1 to 0..250.
.ifndef FROM_C_read_health_as_byte
	.section .text.read_health_as_byte,"ax",@progbits
	.globl read_health_as_byte
	.type read_health_as_byte,@function
read_health_as_byte:
	push rbp
	mov rbp, rsp
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovd xmm0, eax
	vxorps xmm1, xmm1, xmm1
	vsubss xmm2, xmm0, xmm0
	vucomiss xmm2, xmm1
	jne .L135a74
	jp .L135a74
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovss xmm3, dword ptr [rip + int_2405f0]
	vminss xmm2, xmm2, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xde,0xa6,0x10,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x31,0xa9,0x10,0x00
.endif
	vcmpltss xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_240138]
	vblendvps xmm0, xmm3, xmm1, xmm0
	vcvttss2si eax, xmm0
	jmp .L135a76
.L135a74:
	mov al, -6
.L135a76:
	pop rbp
	ret
	.size read_health_as_byte, . - read_health_as_byte
.endif

// Returns a 0..1 damage value for one of a vehicle's parts.
.ifndef FROM_C_get_vehicle_wheel_damage
	.section .text.get_vehicle_wheel_damage,"ax",@progbits
	.globl get_vehicle_wheel_damage
	.type get_vehicle_wheel_damage,@function
get_vehicle_wheel_damage:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, esi
	mov rbx, rdi
	push 15
	pop rsi
	call get_entity_extension
	mov r15, rax
	push 31
	pop rsi
	mov rdi, rbx
	call get_entity_extension
	mov rbx, rax
	test r15, r15
	je .L135ac6
	mov eax, 1227
	sub eax, r14d
	cmp byte ptr [r15 + rax], 0
	je .L135ac6
	vmovss xmm0, dword ptr [rip + int_23fd10]
	jmp .L135b4d
.L135ac6:
	test rbx, rbx
	je .L135ad4
	movsxd r12, dword ptr [rbx + 368]
	jmp .L135ad7
.L135ad4:
	xor r12d, r12d
.L135ad7:
	movsxd rax, r14d
	xor r13d, r13d
	mov qword ptr [rbp - 48], rax
.L135ae1:
	vxorps xmm0, xmm0, xmm0
	cmp r13, r12
	jge .L135b4d
	cmp r13, 31
	ja .L135b4d
	mov r14, qword ptr [rbx + 8*r13 + 112]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L135b07
	mov r15, qword ptr [r14 + 16]
	jmp .L135b0a
.L135b07:
	xor r15d, r15d
.L135b0a:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L135b2a
	mov rcx, qword ptr [rbp - 48]
	lea rdx, [rip + online_vehicles_data_2423d0]
	mov eax, dword ptr [r15 + 16]
	cmp eax, dword ptr [rdx + 4*rcx]
	je .L135b2f
.L135b2a:
	inc r13
	jmp .L135ae1
.L135b2f:
	vmovss xmm0, dword ptr [r14 + 252]
	vxorps xmm2, xmm2, xmm2
	vminss xmm1, xmm0, dword ptr [rip + int_23fd10]
	vcmpltss xmm0, xmm2, xmm0
	vandps xmm0, xmm0, xmm1
.L135b4d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_vehicle_wheel_damage, . - get_vehicle_wheel_damage
.endif

// Copies the eight plate characters of a vehicle.
.ifndef FROM_C_read_vehicle_plate_text
	.section .text.read_vehicle_plate_text,"ax",@progbits
	.globl read_vehicle_plate_text
	.type read_vehicle_plate_text,@function
read_vehicle_plate_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r12, rdi
	push 3
	pop rdi
	call is_online_feature_enabled
	xor r14d, r14d
	xor r15d, r15d
	test eax, eax
	je .L135b9f
	mov rdi, r12
	xor esi, esi
	call is_live_vehicle_pointer
	test eax, eax
	je .L135b9f
	mov edi, dword ptr [r12 + 156]
	mov eax, GAME_CODE_A9B3A0
	call rax
	mov r15, rax
.L135b9f:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L135bb9
	mov rax, qword ptr [r15 + 1288]
	mov qword ptr [rbx], rax
	push 1
	pop r14
.L135bb9:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_vehicle_plate_text, . - read_vehicle_plate_text
.endif

// Maps a digit or capital letter to a small code, else zero.
.ifndef FROM_C_encode_plate_character
	.section .text.encode_plate_character,"ax",@progbits
	.globl encode_plate_character
	.type encode_plate_character,@function
encode_plate_character:
	mov eax, edi
	lea ecx, [rax - 48]
	cmp cl, 9
	ja .L135bd3
	add eax, -47
	ret
.L135bd3:
	lea ecx, [rax - 65]
	add eax, -54
	xor edx, edx
	cmp cl, 26
	cmovb edx, eax
	mov eax, edx
	ret
	.size encode_plate_character, . - encode_plate_character
.endif

// Scales a 0..1 float to a value from 0 to 15.
.ifndef FROM_C_quantize_unit_to_nibble
	.section .text.quantize_unit_to_nibble,"ax",@progbits
	.globl quantize_unit_to_nibble
	.type quantize_unit_to_nibble,@function
quantize_unit_to_nibble:
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vucomiss xmm0, xmm1
	jbe .L135c1e
	vsubss xmm2, xmm0, xmm0
	vucomiss xmm2, xmm1
	jne .L135c1e
	jp .L135c1e
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + int_23fc14]
	vminss xmm0, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x1f,0xa5,0x10,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x72,0xa7,0x10,0x00
.endif
	vcvttss2si rax, xmm2
.L135c1e:
	ret
	.size quantize_unit_to_nibble, . - quantize_unit_to_nibble
.endif

// Finds, or creates, the 96-byte vehicle record of a player id.
.ifndef FROM_C_get_player_vehicle_slot
	.section .text.get_player_vehicle_slot,"ax",@progbits
	.globl get_player_vehicle_slot
	.type get_player_vehicle_slot,@function
get_player_vehicle_slot:
	mov eax, 16000
	add rax, qword ptr [rip + synced_vehicle_table]
	xor ecx, ecx
	xor edx, edx
.L135dd0:
	test dil, dil
	je .L135e00
	cmp rdx, 31
	ja .L135e00
	mov r8b, byte ptr [rax]
	cmp r8b, dil
	je .L135e26
	test r8b, r8b
	mov r8d, 0
	cmove r8, rax
	test rcx, rcx
	cmove rcx, r8
	inc rdx
	add rax, 96
	jmp .L135dd0
.L135e00:
	test esi, esi
	je .L135e1e
	test rcx, rcx
	je .L135e1e
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	vmovups ymmword ptr [rcx + 64], ymm0
	vmovups ymmword ptr [rcx + 32], ymm0
	mov byte ptr [rcx], dil
.L135e1e:
	xor eax, eax
	test esi, esi
	cmovne rax, rcx
.L135e26:
	vzeroupper
	ret
	.size get_player_vehicle_slot, . - get_player_vehicle_slot
.endif

// Unsure: finds an entity's part of one type that has a per-piece state array.
.ifndef FROM_C_find_breakable_glass_part
	.section .text.find_breakable_glass_part,"ax",@progbits
	.globl find_breakable_glass_part
	.type find_breakable_glass_part,@function
find_breakable_glass_part:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, qword ptr [rdi + 1864]
	mov r14, rdi
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L13618e
	mov eax, dword ptr [r14 + 1860]
	cmp eax, 32
	push 32
	pop r15
	cmovb r15d, eax
	xor r12d, r12d
.L136150:
	cmp r15, r12
	je .L13618e
	mov r14, qword ptr [rbx + 8*r12]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L136189
	mov rax, qword ptr [r14]
	mov rdi, r14
	call qword ptr [rax + 24]
	cmp eax, 788389526
	jne .L136189
	mov r14, qword ptr [rbx + 8*r12]
	mov rdi, qword ptr [r14 + 144]
	call is_valid_pointer
	test eax, eax
	jne .L136191
.L136189:
	inc r12
	jmp .L136150
.L13618e:
	xor r14d, r14d
.L136191:
	mov rax, r14
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_breakable_glass_part, . - find_breakable_glass_part
.endif

// Packs a vehicle's position, motion values and input flags into a record.
.ifndef FROM_C_pack_vehicle_input_state
	.section .text.pack_vehicle_input_state,"ax",@progbits
	.globl pack_vehicle_input_state
	.type pack_vehicle_input_state,@function
pack_vehicle_input_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	vxorps xmm0, xmm0, xmm0
	mov rbx, rsi
	vmovups ymmword ptr [rsi + 16], ymm0
	vmovups ymmword ptr [rsi], ymm0
	mov rax, qword ptr [rdi + 96]
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rdi + 104]
	mov dword ptr [rsi + 8], eax
	mov eax, dword ptr [rdi + 6724]
	mov dword ptr [rsi + 12], eax
	mov eax, dword ptr [rdi + 6720]
	mov dword ptr [rsi + 16], eax
	mov eax, dword ptr [rdi + 6192]
	mov dword ptr [rsi + 20], eax
	vmovss xmm0, dword ptr [rdi + 4332]
	vmovss dword ptr [rsi + 24], xmm0
	vmovss xmm0, dword ptr [rdi + 4336]
	vmovss dword ptr [rsi + 28], xmm0
	vmovss xmm0, dword ptr [rdi + 4352]
	vmovss dword ptr [rsi + 32], xmm0
	vmovss xmm0, dword ptr [rdi + 4356]
	vmovss dword ptr [rsi + 36], xmm0
	push 28
	pop rax
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_2403d8]
	vmovss xmm2, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm3, dword ptr [rip + int_24027c]
.L1368cc:
	cmp rax, 31
	je .L1368f7
	vmovss xmm4, dword ptr [rdi + 4*rax]
	vminss xmm5, xmm0, xmm4
	vcmpltss xmm4, xmm4, xmm2
	vmulss xmm5, xmm5, xmm1
	vblendvps xmm4, xmm5, xmm3, xmm4
	vcvttss2si ecx, xmm4
	mov byte ptr [rbx + rax + 12], cl
	inc rax
	jmp .L1368cc
.L1368f7:
	mov al, byte ptr [rdi]
	mov byte ptr [rbx + 43], al
	cmp byte ptr [rdi + 4385], 0
	setne al
	cmp byte ptr [rdi + 4386], 0
	setne cl
	add cl, cl
	or cl, al
	cmp byte ptr [rdi + 4387], 0
	setne al
	shl al, 2
	or al, cl
	cmp byte ptr [rdi + 4388], 0
	mov edi, dword ptr [rdi + 8024]
	setne r14b
	shl r14b, 3
	or r14b, al
	vzeroupper
	call is_instant_hit_weapon
	shl al, 4
	or al, r14b
	mov byte ptr [rbx + 44], al
	pop rbx
	pop r14
	pop rbp
	ret
	.size pack_vehicle_input_state, . - pack_vehicle_input_state
.endif

// Unsure: packs two vehicle boolean states into a byte.
.ifndef FROM_C_read_vehicle_engine_bits
	.section .text.read_vehicle_engine_bits,"ax",@progbits
	.globl read_vehicle_engine_bits
	.type read_vehicle_engine_bits,@function
read_vehicle_engine_bits:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea r14, [rbp - 32]
	mov rbx, rdi
	mov rsi, r14
	call get_entity_script_handle
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r14, rax
	mov rdi, rbx
	and r14b, 1
	call is_ped_aiming_or_armed
	add al, al
	or al, r14b
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_vehicle_engine_bits, . - read_vehicle_engine_bits
.endif

// Sets a remote vehicle's engine and light or siren state.
.ifndef FROM_C_apply_vehicle_engine_state
	.section .text.apply_vehicle_engine_state,"ax",@progbits
	.globl apply_vehicle_engine_state
	.type apply_vehicle_engine_state,@function
apply_vehicle_engine_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movzx r13d, word ptr [rdx + 2]
	mov r15, rdi
	mov edi, NATIVE_GET_IS_VEHICLE_ENGINE_RUNNING
	mov r12d, ecx
	mov r14, rdx
	mov rbx, rsi
	and r13d, 1
	call call_entity_bool_native
	and eax, 1
	cmp eax, r13d
	je .L1392db
	test r13w, r13w
	je .L1392bd
	mov edi, NATIVE_GET_VEHICLE_ENGINE_HEALTH
	mov rsi, rbx
	call read_health_as_byte
	test al, al
	je .L1392db
.L1392bd:
	xor r12d, 1
	push 5
	pop rdx
	push 1
	pop r9
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	mov rsi, rbx
	mov rcx, r13
	mov r8, r12
	call call_native_int
.L1392db:
	mov rdi, r15
	call get_vehicle_light_component
	test rax, rax
	je .L1392fd
	mov r14b, byte ptr [r14 + 4]
	test r14b, r14b
	setne cl
	test byte ptr [rax + 96], 56
	sete al
	xor al, cl
	je .L13930c
.L1392fd:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13930c:
	test r14b, r14b
	je .L13932a
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_SIREN_WITH_NO_DRIVER
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L13932a:
	xor ecx, ecx
	test r14b, r14b
	setne cl
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_SPECIAL_LIGHTS
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
	.size apply_vehicle_engine_state, . - apply_vehicle_engine_state
.endif

// Creates and drives the copy of another player's car, including hand-over.
.ifndef FROM_C_sync_remote_player_vehicle
	.section .text.sync_remote_player_vehicle,"ax",@progbits
	.globl sync_remote_player_vehicle
	.type sync_remote_player_vehicle,@function
sync_remote_player_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 376
	mov r12, rcx
	mov r15, rdx
	mov r14, rsi
	mov qword ptr [rbp - 104], rdi
	call is_car_sync_enabled
	test eax, eax
	sete al
	test r15, r15
	sete cl
	xor ebx, ebx
	or cl, al
	jne .L143ae1
	mov al, byte ptr [r14]
	test al, al
	je .L143ae1
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 64], r14
	movzx edi, al
	push 1
	pop rsi
	call get_player_vehicle_slot
	test rax, rax
	je .L143ae1
	mov rcx, qword ptr [rbp - 104]
	mov r12, rax
	mov rdi, r15
	mov rax, qword ptr [rcx + 8]
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov qword ptr [rcx + 19168], rax
	mov eax, dword ptr [rcx + 19140]
	mov dword ptr [r12 + 8], eax
	call get_network_object_if_entity
	mov r14, rax
	test rax, rax
	je .L141b3f
	mov rdi, r14
	mov rsi, r15
	call get_ped_seat_in_vehicle
	test eax, eax
	je .L141be1
	cmp eax, 255
	jne .L141b3f
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + 15], 0
	je .L141be1
	mov rax, qword ptr [rbp - 64]
	mov al, byte ptr [rax + 14]
	dec al
	cmp al, -3
	ja .L141be1
.L141b3f:
	mov rcx, qword ptr [r12 + 80]
	mov rdx, qword ptr [r12 + 72]
	mov rax, rcx
	or rax, rdx
	je .L141b8a
	mov rax, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
	mov al, byte ptr [rax]
	cmp rdx, qword ptr [rsi]
	jne .L141b91
	test r14, r14
	je .L141bc7
	mov rax, qword ptr [rbp - 56]
	cmp rcx, qword ptr [rax + 8]
	jne .L141b96
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov eax, dword ptr [rax + 19168]
	sub eax, dword ptr [r12 + 88]
	cmp eax, 2000
	jae .L141b96
	jmp .L141be1
.L141b8a:
	test r14, r14
	jne .L141b96
	jmp .L141be1
.L141b91:
	test r14, r14
	je .L141bc7
.L141b96:
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	call prepare_remote_driver_ped
	mov rax, qword ptr [r14]
	mov qword ptr [r12 + 72], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [r12 + 80], rax
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov eax, dword ptr [rax + 19168]
	mov dword ptr [r12 + 88], eax
	jmp .L141be1
.L141bc7:
	mov rsi, r12
	movzx edi, al
	add rsi, 72
	call restore_ped_relationship_group
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r12 + 72], xmm0
.L141be1:
	mov r14, qword ptr [rbp - 64]
	cmp byte ptr [r14 + 15], 0
	je .L141c52
	xor eax, eax
	lea rdi, [r14 + 104]
	mov byte ptr [r12 + 3], al
	mov byte ptr [r12 + 12], al
	vcvtpd2ps xmm0, xmmword ptr [r14 + 80]
	mov cl, byte ptr [r14]
	mov al, byte ptr [r14 + 14]
	mov qword ptr [rbp - 168], rax
	movzx eax, cl
	mov byte ptr [rbp - 152], cl
	mov dword ptr [rbp - 72], eax
	vmovlpd qword ptr [rbp - 96], xmm0
	vcvtsd2ss xmm0, xmm15, qword ptr [r14 + 96]
	vmovss dword ptr [rbp - 88], xmm0
	call get_heading_from_quaternion
	cmp byte ptr [r14 + 1], 4
	vmovss dword ptr [rbp - 68], xmm0
	jne .L141d1a
	vxorps xmm1, xmm1, xmm1
	vxorps xmm0, xmm0, xmm0
	vxorps xmm2, xmm2, xmm2
	jmp .L141d36
.L141c52:
	and qword ptr [r12 + 32], 0
	movzx r14d, byte ptr [r14]
	mov edi, r14d
	call find_car_copy_of_player
	mov edi, r14d
	mov r13, rax
	call read_remote_car_pose
	mov r14d, eax
	test r13, r13
	je .L141ce8
	inc dword ptr [rip + online_vehicles_int_2cede8]
	mov rdi, r13
	xor esi, esi
	call set_vehicle_hidden_state
	mov rdi, r13
	call is_remote_entity_still_ours
	test eax, eax
	sete al
	test r14d, r14d
	setne cl
	or cl, al
	jne .L141cb0
	mov rdx, qword ptr [r13]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r15
	xor ecx, ecx
	call start_body_driving_task
.L141cb0:
	mov al, 1
	mov byte ptr [r12 + 1], al
	mov rcx, qword ptr [r13]
	mov qword ptr [r12 + 16], rcx
	mov rdx, qword ptr [rip + synced_vehicle_table]
	mov rdx, qword ptr [rdx + 19168]
	mov qword ptr [r12 + 40], rdx
	xor edx, edx
	cmp byte ptr [r13 + 97], 0
	cmove rdx, rcx
	mov qword ptr [r12 + 24], rdx
	mov byte ptr [r12 + 3], al
.L141ce8:
	test r14d, r14d
	je .L141cf9
	mov byte ptr [r12 + 1], 0
	mov byte ptr [r12 + 3], 1
.L141cf9:
	test r13, r13
	je .L1421b0
	cmp byte ptr [r13 + 97], 0
	je .L142280
	mov rdi, r13
	call retire_remote_vehicle_copy
	jmp .L142337
.L141d1a:
	vmovsd xmm0, qword ptr [r14 + 120]
	vmovss xmm2, dword ptr [r14 + 128]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
.L141d36:
	vmovaps xmmword ptr [rbp - 288], xmm1
	mov rax, qword ptr [rbp - 104]
	vmovlps qword ptr [rbp - 336], xmm0
	vmovss dword ptr [rbp - 328], xmm2
	mov edi, dword ptr [rbp - 72]
	vmovss dword ptr [rbp - 200], xmm2
	mov rbx, qword ptr [rax + 112]
	call find_car_copy_of_player
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 128], rbx
	mov rax, qword ptr [rcx + 8]
	cmp qword ptr [r12 + 64], rax
	je .L141dd1
	mov r13, qword ptr [rbp - 56]
	lea rbx, [rbp - 384]
	mov rcx, qword ptr [r13]
	mov qword ptr [rbx], rcx
	mov qword ptr [rbx + 8], rax
	and qword ptr [rbx + 16], 0
	push 3
	pop r14
	mov edi, NATIVE_SET_PED_CAN_BE_DRAGGED_OUT
	mov rsi, rbx
	mov edx, r14d
	call call_native_no_result_buffer
	mov qword ptr [rbx + 16], 1
	mov rsi, rbx
	mov rbx, qword ptr [rbp - 128]
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov edx, r14d
	call call_native_no_result_buffer
	mov rax, qword ptr [r13 + 8]
	mov qword ptr [r12 + 64], rax
.L141dd1:
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + 16], 0
	je .L141de9
	mov eax, dword ptr [rax + 20]
	mov dword ptr [r12 + 4], eax
	mov byte ptr [r12 + 2], 1
.L141de9:
	mov rcx, qword ptr [rbp - 168]
	mov qword ptr [rbp - 80], r15
	mov qword ptr [rbp - 136], r12
	lea eax, [rcx - 1]
	movzx ecx, cl
	mov dword ptr [rbp - 156], ecx
	cmp al, -3
	ja .L141f4e
	vsqrtss xmm0, xmm15, dword ptr [rbp - 288]
	vmovss xmm1, dword ptr [rip + int_23ff64]
	mov rax, qword ptr [rbp - 104]
	lea r12, [rbp - 212]
	xor r15d, r15d
	mov qword ptr [rbp - 144], 0
	mov qword ptr [rbp - 176], 0
	mov qword ptr [rbp - 184], 0
	lea rcx, [rax + 120]
	add rax, 128
	mov qword ptr [rbp - 272], rcx
	mov qword ptr [rbp - 256], rax
	vminss xmm0, xmm0, dword ptr [rip + int_2402dc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xc5,0xe4,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xb8,0xe5,0x0f,0x00
.endif
	vmovss dword ptr [rbp - 112], xmm1
.L141e7c:
	cmp r15, 6600
	je .L141f91
	mov r13, qword ptr [rip + synced_vehicle_table]
	cmp r15, 6400
	sete al
	test r13, r13
	sete r14b
	or r14b, al
	je .L141f10
.L141ea6:
	test rbx, rbx
	je .L141f3e
	mov rdi, rbx
	mov rsi, r12
	call get_entity_coords_3d
	mov rdi, r12
	lea rsi, [rbp - 96]
	call get_distance_for_copies
	vmovss xmm1, dword ptr [rbp - 112]
	vucomiss xmm1, xmm0
	jbe .L141f3e
	test r14b, r14b
	lea rax, [r13 + r15 + 8]
	lea rcx, [r13 + r15 + 16]
	mov qword ptr [rbp - 144], rbx
	vmovss dword ptr [rbp - 112], xmm0
	cmovne rax, qword ptr [rbp - 272]
	cmovne rcx, qword ptr [rbp - 256]
	mov rax, qword ptr [rax]
	mov qword ptr [rbp - 184], rax
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 176], rax
	jmp .L141f3e
.L141f10:
	cmp byte ptr [r13 + r15 + 72], 0
	je .L141f3e
	mov al, byte ptr [rbp - 152]
	cmp byte ptr [r13 + r15 + 79], al
	je .L141f3e
	lea rbx, [r13 + r15]
	mov rdi, rbx
	call is_remote_entity_still_ours
	test eax, eax
	je .L141f3e
	mov rbx, qword ptr [rbx]
	jmp .L141ea6
.L141f3e:
	mov rbx, qword ptr [rbp - 128]
	add r15, 200
	jmp .L141e7c
.L141f4e:
	mov r12, qword ptr [rbp - 64]
.L141f52:
	mov rbx, qword ptr [rbp - 48]
	test rbx, rbx
	je .L142071
	mov rdi, rbx
	call is_remote_entity_still_ours
	test eax, eax
	je .L142069
	mov eax, dword ptr [r12 + 32]
	test eax, eax
	je .L1423c7
	mov rbx, qword ptr [rbp - 48]
	cmp dword ptr [rbx + 60], eax
	jne .L142069
	mov r12, rbx
	jmp .L1423cb
.L141f91:
	mov rax, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 184]
	mov r13, qword ptr [rbp - 144]
	mov qword ptr [rbp - 376], rax
	mov qword ptr [rbp - 384], rcx
	test r13, r13
	je .L14222c
	mov rbx, qword ptr [rbp - 136]
	mov r15, qword ptr [rbp - 80]
	and qword ptr [rbx + 32], 0
	mov rdi, r15
	call get_network_object_if_entity
	mov r12, qword ptr [rbp - 64]
	cmp rax, r13
	je .L142021
	mov r14, qword ptr [rbp - 56]
	lea r8, [rbp - 384]
	mov rdi, r12
	mov rsi, r15
	mov rcx, r13
	mov r9, rbx
	mov rdx, r14
	call drive_remote_car
	test eax, eax
	jne .L143acb
	mov r8d, dword ptr [rbp - 156]
	lea rcx, [rbp - 384]
	mov rdi, r15
	mov rsi, r14
	mov rdx, r13
	call seat_body_in_vehicle
.L142021:
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	je .L14205a
	mov rbx, qword ptr [rbp - 144]
	cmp qword ptr [rax], rbx
	je .L141f52
	mov rdi, r15
	call get_network_object_if_entity
	cmp rax, rbx
	jne .L141f52
	mov rdi, qword ptr [rbp - 48]
	call retire_remote_vehicle_copy
	inc dword ptr [rip + online_vehicles_int_2cee00]
.L14205a:
	mov dword ptr [rip + online_vehicles_int_2cedf4], 1
	jmp .L143acb
.L142069:
	mov rdi, rbx
	call retire_remote_vehicle_copy
.L142071:
	mov rax, qword ptr [rip + synced_vehicle_table]
	cmp byte ptr [rax + 19208], 0
	je .L1420ad
	mov cl, byte ptr [rbp - 152]
	cmp byte ptr [rax + 19209], cl
	jne .L1420ad
	call claim_spawned_remote_car
	mov edi, dword ptr [rbp - 72]
	call find_car_copy_of_player
	mov r12, rax
	test rax, rax
	jne .L1423cb
	jmp .L143acb
.L1420ad:
	mov rax, qword ptr [rbp - 168]
	mov r13, qword ptr [rbp - 128]
	inc eax
	cmp al, 2
	setb al
	test r13, r13
	setne cl
	test al, cl
	je .L1424a9
	mov rdi, r13
	call is_entity_shared_car
	test eax, eax
	jne .L1424a9
	mov ebx, dword ptr [r12 + 32]
	mov rdi, r13
	call get_entity_model_hash
	cmp ebx, eax
	jne .L1424a9
	mov rax, qword ptr [rbp - 104]
	mov rdi, r13
	mov rsi, qword ptr [rax + 24]
	call get_ped_seat_in_vehicle
	vsqrtss xmm0, xmm15, dword ptr [rbp - 288]
	lea r14, [rbp - 212]
	mov rdi, r13
	mov ebx, eax
	mov rsi, r14
	vmovss dword ptr [rbp - 112], xmm0
	call get_entity_coords_3d
	lea rsi, [rbp - 96]
	mov rdi, r14
	call get_distance_for_copies
	vmovss xmm1, dword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rip + int_23ff64]
	vminss xmm1, xmm1, dword ptr [rip + int_2402dc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xef,0xe1,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xe2,0xe2,0x0f,0x00
.endif
	vucomiss xmm2, xmm0
	seta al
	test ebx, ebx
	jne .L14245e
	test al, al
	je .L14245e
	cmp byte ptr [r12 + 152], 0
	je .L142180
	mov rax, qword ptr [rbp - 64]
	test byte ptr [rax + 155], 1
	jne .L143acb
.L142180:
	mov rdi, qword ptr [rbp - 80]
	call get_network_object_if_entity
	cmp rax, qword ptr [rbp - 128]
	je .L143acb
	mov rcx, qword ptr [rbp - 104]
	add rcx, 120
	push 2
	pop r8
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 128]
	jmp .L142c12
.L1421b0:
	cmp byte ptr [r12 + 1], 0
	jne .L142337
	cmp byte ptr [r12 + 3], 0
	jne .L142337
	mov rdi, r15
	call can_task_remote_body
	test eax, eax
	je .L142337
	mov rdi, r15
	call get_network_object_if_entity
	test rax, rax
	je .L142337
	inc dword ptr [rip + online_vehicles_int_2cee50]
	mov rdi, r15
	mov rdx, rax
	xor ecx, ecx
	mov r14, rax
	mov rsi, qword ptr [rbp - 56]
	call start_body_driving_task
	mov al, 1
	mov byte ptr [r12 + 1], al
	mov qword ptr [r12 + 16], r14
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov rcx, qword ptr [rcx + 19168]
	mov qword ptr [r12 + 40], rcx
	mov byte ptr [r12 + 3], al
	jmp .L142337
.L14222c:
	cmp qword ptr [rbp - 48], 0
	mov r15, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 136]
	mov r12, qword ptr [rbp - 64]
	jne .L141f52
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rcx, qword ptr [rdx + 32]
	mov rax, qword ptr [rax + 19168]
	test rcx, rcx
	jne .L142264
	mov rcx, rax
	mov qword ptr [rdx + 32], rax
.L142264:
	sub rax, rcx
	cmp rax, 3000
	jb .L143acb
	mov qword ptr [rbp - 48], 0
	jmp .L141f52
.L142280:
	mov rax, qword ptr [rip + synced_vehicle_table]
	xor r14d, r14d
	xor esi, esi
	lea rcx, [rax + 6400]
	mov rdx, rcx
.L142296:
	test r14, r14
	jne .L1422bb
	cmp rsi, 32
	jae .L1422bb
	cmp byte ptr [rdx + 72], 0
	mov r14d, 0
	cmove r14, rdx
	inc rsi
	add rdx, 200
	jmp .L142296
.L1422bb:
	test r14, r14
	je .L142433
.L1422c4:
	cmp byte ptr [r14 + 72], 0
	je .L1422da
	mov rdi, r14
	call retire_remote_vehicle_copy
	mov rax, qword ptr [rip + synced_vehicle_table]
.L1422da:
	mov ecx, 200
	mov rdi, r14
	mov rsi, r13
	vxorps xmm0, xmm0, xmm0
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov byte ptr [r14 + 79], 0
	mov rcx, qword ptr [rbp - 64]
	mov cl, byte ptr [rcx]
	mov byte ptr [r14 + 82], cl
	mov rax, qword ptr [rax + 19168]
	mov qword ptr [r14 + 88], rax
	and qword ptr [r13 + 192], 0
	vmovups ymmword ptr [r13 + 160], ymm0
	vmovups ymmword ptr [r13 + 128], ymm0
	vmovups ymmword ptr [r13 + 96], ymm0
	vmovups ymmword ptr [r13 + 64], ymm0
	vmovups ymmword ptr [r13 + 32], ymm0
	vmovups ymmword ptr [r13], ymm0
.L142337:
	cmp byte ptr [r12 + 1], 0
	je .L143ae1
	mov rdi, r15
	vzeroupper
	call get_network_object_if_entity
	mov rdx, qword ptr [r12 + 16]
	cmp rax, rdx
	je .L142369
	mov byte ptr [r12 + 1], 0
	inc dword ptr [rip + online_vehicles_int_2cedec]
	jmp .L143ae1
.L142369:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rax, qword ptr [rax + 19168]
	sub rax, qword ptr [r12 + 40]
	cmp rax, 2500
	jb .L14242b
	cmp byte ptr [r12 + 1], 1
	jne .L1423b2
	push 1
	pop rcx
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r15
	call start_body_driving_task
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rax, qword ptr [rax + 19168]
	sub rax, qword ptr [r12 + 40]
.L1423b2:
	cmp rax, 4000
	setb al
	add al, al
	mov byte ptr [r12 + 1], al
	jmp .L143ae1
.L1423c7:
	mov r12, qword ptr [rbp - 48]
.L1423cb:
	mov rdi, r12
	mov byte ptr [r12 + 112], 0
	call is_remote_entity_still_ours
	test eax, eax
	je .L143acb
	mov rdi, r12
	call mark_copy_wrecked_time
	test eax, eax
	je .L143acb
	cmp byte ptr [r12 + 73], 0
	jne .L1429da
	mov rdi, qword ptr [r12]
	call is_entity_vehicle
	test eax, eax
	je .L1429b3
	lea rsi, [r12 + 8]
	push 2
	pop rdx
	mov edi, NATIVE_ACTIVATE_PHYSICS
	call call_native_no_result_buffer
	mov byte ptr [r12 + 73], 1
	jmp .L1429da
.L14242b:
	push 1
	pop rbx
	jmp .L143ae1
.L142433:
	push 32
	pop rdx
	xor r14d, r14d
.L142439:
	sub rdx, 1
	jb .L1422c4
	test r14, r14
	je .L142452
	mov rsi, qword ptr [rcx + 24]
	cmp rsi, qword ptr [r14 + 24]
	jae .L142455
.L142452:
	mov r14, rcx
.L142455:
	add rcx, 200
	jmp .L142439
.L14245e:
	mov r14, qword ptr [rbp - 128]
	test al, al
	je .L1424a9
	test ebx, ebx
	je .L1424a9
	cmp ebx, 255
	je .L1424a9
	mov rdi, r15
	call get_network_object_if_entity
	cmp rax, r14
	je .L14311e
	mov rax, qword ptr [rbp - 104]
	lea rsi, [rax + 120]
	push 3
	pop rdx
	push -1
	pop rcx
	mov edi, NATIVE_IS_VEHICLE_SEAT_FREE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L14311e
.L1424a9:
	xor r15d, r15d
	lea r14, [rbp - 212]
	lea r12, [rbp - 96]
.L1424b7:
	cmp r15, 6400
	je .L142511
	mov r13, qword ptr [rip + synced_vehicle_table]
	cmp byte ptr [r13 + r15 + 72], 0
	je .L142508
	lea rbx, [r13 + r15]
	mov rdi, rbx
	call is_remote_entity_still_ours
	test eax, eax
	je .L142508
	mov rdi, qword ptr [rbx]
	mov rsi, r14
	call get_entity_coords_3d
	mov rdi, r14
	mov rsi, r12
	call get_distance_for_copies
	vmovss xmm1, dword ptr [rip + int_24033c]
	vucomiss xmm1, xmm0
	ja .L1426f7
.L142508:
	add r15, 200
	jmp .L1424b7
.L142511:
	mov r12, qword ptr [rbp - 64]
	mov ebx, 6400
.L14251a:
	cmp rbx, 12800
	je .L14255c
	mov rdi, qword ptr [rip + synced_vehicle_table]
	cmp byte ptr [rdi + rbx + 72], 0
	je .L142553
	add rdi, rbx
	call is_remote_entity_still_ours
	test eax, eax
	jne .L142553
	mov r14, qword ptr [rip + synced_vehicle_table]
	lea rdi, [r14 + rbx]
	call free_vehicle_copy_shared_record
	mov byte ptr [r14 + rbx + 72], 0
.L142553:
	add rbx, 200
	jmp .L14251a
.L14255c:
	call get_native_position_entity
	cmp dword ptr [r12 + 32], 0
	mov qword ptr [rbp - 112], rax
	je .L142757
	vmovss xmm0, dword ptr [rip + int_240a64]
	xor r14d, r14d
	vmovss dword ptr [rbp - 144], xmm0
	call get_vehicle_pool_size
	mov rbx, qword ptr [rbp - 128]
	mov r12d, eax
	mov qword ptr [rbp - 56], 0
.L142598:
	cmp r12d, r14d
	je .L142672
	mov edi, r14d
	call get_vehicle_by_pool_index
	test rax, rax
	je .L14266a
	mov r13, rax
	cmp rax, rbx
	je .L14266a
	mov rdi, r13
	call is_entity_shared_car
	test eax, eax
	jne .L14266a
	mov rdi, r13
	call get_entity_model_hash
	mov rcx, qword ptr [rbp - 64]
	cmp dword ptr [rcx + 32], eax
	jne .L14266a
	mov rsi, qword ptr [rbp - 112]
	mov rdi, r13
	call is_same_or_related_entity
	test eax, eax
	je .L142628
	mov rdi, qword ptr [rbp - 80]
	call get_network_object_if_entity
	cmp rax, r13
	je .L142628
	mov rax, qword ptr [rip + synced_vehicle_table]
	cmp r13, qword ptr [rax + 245928]
	jne .L14266a
	mov rcx, qword ptr [rax + 19168]
	sub rcx, qword ptr [rax + 245936]
	cmp rcx, 9999
	ja .L14266a
.L142628:
	lea r15, [rbp - 212]
	mov rdi, r13
	mov rsi, r15
	call get_entity_coords_3d
	mov rdi, r15
	lea rsi, [rbp - 96]
	call get_distance_for_copies
	vmovss xmm1, dword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 56]
	vucomiss xmm1, xmm0
	vminss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 144], xmm1
	cmova rax, r13
	mov qword ptr [rbp - 56], rax
.L14266a:
	inc r14d
	jmp .L142598
.L142672:
	mov r15, qword ptr [rbp - 56]
	test r15, r15
	je .L142763
	mov rsi, qword ptr [rbp - 112]
	mov rdi, r15
	call is_same_or_related_entity
	mov ebx, eax
	xor eax, eax
	cmp qword ptr [rip + release_copies_callback], 0
	mov r14, qword ptr [rbp - 64]
	je .L1426ae
	test ebx, ebx
	jne .L1426ae
	mov rdi, r15
	call release_copies_of_entity
	test eax, eax
	setne al
.L1426ae:
	mov edx, dword ptr [r14 + 32]
	mov edi, dword ptr [rbp - 72]
	xor al, 1
	mov rsi, r15
	movzx r14d, al
	mov ecx, r14d
	call register_remote_car_copy
	test rax, rax
	sete cl
	or r14b, cl
	jne .L1427af
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov rdx, -60000
	add rdx, qword ptr [rcx + 19168]
	mov qword ptr [rax + 32], rdx
	mov qword ptr [rax + 24], rdx
	jmp .L1427b8
.L1426f7:
	mov rdi, qword ptr [rbp - 80]
	call get_network_object_if_entity
	mov rcx, qword ptr [r13 + r15]
	cmp rax, rcx
	je .L143acb
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 136]
	lea rbx, [r13 + r15 + 8]
	mov r8, rbx
	call drive_remote_car
	test eax, eax
	jne .L143acb
	mov rdx, qword ptr [r13 + r15]
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 156]
	mov rcx, rbx
	call set_remote_ped_seat
	jmp .L143acb
.L142757:
	mov r15, qword ptr [rip + synced_vehicle_table]
	jmp .L142802
.L142763:
	mov rdx, qword ptr [rbp - 136]
	mov r15, qword ptr [rip + synced_vehicle_table]
	mov rsi, qword ptr [rbp - 64]
	mov rcx, qword ptr [rdx + 32]
	mov rax, qword ptr [r15 + 19168]
	test rcx, rcx
	jne .L14278c
	mov rcx, rax
	mov qword ptr [rdx + 32], rax
.L14278c:
	sub rax, rcx
	cmp byte ptr [rsi + 152], 0
	je .L1427f4
	test byte ptr [rsi + 155], 1
	mov edx, 1500
	mov ecx, 300
	cmove rcx, rdx
	jmp .L1427f9
.L1427af:
	test rax, rax
	je .L143acb
.L1427b8:
	mov rcx, qword ptr [rbp - 136]
	mov byte ptr [rax + 97], bl
	and qword ptr [rcx + 32], 0
	inc dword ptr [rip + online_vehicles_int_2cedd4]
	add dword ptr [rip + online_vehicles_int_2cee5c], ebx
	test ebx, ebx
	je .L143acb
	mov edx, dword ptr [rbp - 72]
	lea rdi, [rip + aRvOurCarXIsDSN]
	mov rsi, r15
	xor eax, eax
	call write_log_line
	jmp .L143acb
.L1427f4:
	mov ecx, 1500
.L1427f9:
	cmp rax, rcx
	jb .L143acb
.L142802:
	lea r14, [r15 + 6400]
	xor r13d, r13d
	lea rbx, [rbp - 212]
	lea r12, [rbp - 96]
.L142817:
	cmp r13, 6400
	je .L14285a
	cmp byte ptr [r14 + r13 + 72], 0
	je .L142851
	mov rdi, qword ptr [r14 + r13]
	mov rsi, rbx
	call get_entity_coords_3d
	mov rdi, rbx
	mov rsi, r12
	call get_distance_for_copies
	vmovss xmm1, dword ptr [rip + int_24033c]
	vucomiss xmm1, xmm0
	ja .L142935
.L142851:
	add r13, 200
	jmp .L142817
.L14285a:
	mov rax, qword ptr [rbp - 104]
	mov rdi, qword ptr [rax + 24]
	test rdi, rdi
	je .L143acb
	lea rbx, [rbp - 212]
	mov rsi, rbx
	call get_entity_coords_3d
	lea rsi, [rbp - 96]
	mov rdi, rbx
	call get_distance_for_copies
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vucomiss xmm1, xmm0
	ja .L143acb
	cmp qword ptr [rbp - 128], 0
	je .L1428c9
	mov rdi, qword ptr [rbp - 128]
	mov rsi, rbx
	call get_entity_coords_3d
	lea rsi, [rbp - 96]
	mov rdi, rbx
	call get_distance_for_copies
	vmovss xmm1, dword ptr [rip + int_240a64]
	vucomiss xmm1, xmm0
	ja .L143acb
.L1428c9:
	xor r14d, r14d
	call get_vehicle_pool_size
	mov r12d, eax
	lea r13, [rbp - 212]
	lea r15, [rbp - 96]
.L1428df:
	cmp r12d, r14d
	je .L142c9a
	mov edi, r14d
	call get_vehicle_by_pool_index
	test rax, rax
	je .L142930
	mov rsi, qword ptr [rbp - 112]
	mov rdi, rax
	mov rbx, rax
	call is_same_or_related_entity
	test eax, eax
	je .L142930
	mov rdi, rbx
	mov rsi, r13
	call get_entity_coords_3d
	mov rdi, r13
	mov rsi, r15
	call get_distance_for_copies
	vmovss xmm1, dword ptr [rip + int_240a64]
	vucomiss xmm1, xmm0
	ja .L143acb
.L142930:
	inc r14d
	jmp .L1428df
.L142935:
	add r14, r13
	mov rcx, -200
.L14293f:
	lea rax, [rcx + 200]
	cmp rax, 6400
	je .L143acb
	cmp byte ptr [r15 + rcx + 272], 0
	mov rcx, rax
	jne .L14293f
	lea rdi, [r15 + rax]
	mov ecx, 200
	mov rsi, r14
	vxorps xmm0, xmm0, xmm0
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov cl, byte ptr [rbp - 152]
	mov byte ptr [r15 + rax + 79], cl
	and qword ptr [r14 + 192], 0
	vmovups ymmword ptr [r14 + 160], ymm0
	vmovups ymmword ptr [r14 + 128], ymm0
	vmovups ymmword ptr [r14 + 96], ymm0
	vmovups ymmword ptr [r14 + 64], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
	jmp .L143acb
.L1429b3:
	cmp byte ptr [r12 + 73], 0
	jne .L1429da
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rax, qword ptr [rax + 19168]
	sub rax, qword ptr [r12 + 24]
	cmp rax, 3000
	jb .L143acb
.L1429da:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rax, qword ptr [rax + 19168]
	sub rax, qword ptr [r12 + 24]
	cmp rax, 500
	jb .L143acb
	mov r15, qword ptr [rbp - 80]
	mov rdi, r15
	call get_network_object_if_entity
	mov r14, qword ptr [r12]
	mov cl, byte ptr [r12 + 74]
	mov rbx, rax
	cmp rax, r14
	sete al
	xor edx, edx
	cmp cl, al
	setne dl
	test cl, cl
	sete cl
	and cl, al
	movzx eax, cl
	push 4
	pop rcx
	sub ecx, eax
	lea rsi, [rip + online_vehicles_int_2cedd0]
	add dword ptr [rsi + 4*rcx], edx
	mov qword ptr [rbp - 48], r12
	cmp rbx, r14
	sete byte ptr [r12 + 74]
	je .L142a4b
	xor r13d, r13d
	jmp .L142a5c
.L142a4b:
	mov rdi, r14
	mov rsi, r15
	call get_ped_seat_in_vehicle
	test eax, eax
	sete r13b
.L142a5c:
	mov r12, qword ptr [rbp - 48]
	movzx r15d, r13b
	mov esi, r15d
	mov rdi, r12
	call set_vehicle_hidden_state
	test r15b, r15b
	je .L142b4c
	push 1
	pop r15
	cmp byte ptr [r12 + 120], 0
	je .L142ada
	mov al, byte ptr [rbp - 152]
	cmp byte ptr [r12 + 121], al
	jne .L142ad2
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [r12 + 136]
	cmp rax, qword ptr [rcx]
	jne .L142ad2
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [r12 + 144]
	cmp rax, qword ptr [rcx + 8]
	jne .L142ad2
	mov rax, qword ptr [rip + synced_vehicle_table]
	xor r15d, r15d
	mov eax, dword ptr [rax + 19168]
	sub eax, dword ptr [r12 + 124]
	cmp eax, 2000
	jae .L142ada
	jmp .L142b4c
.L142ad2:
	mov rdi, r12
	call leave_remote_seat_state
.L142ada:
	add dword ptr [rip + online_vehicles_int_2cee68], r15d
	mov r15d, r13d
	lea rdi, [r12 + 8]
	xor edx, edx
	mov r13, qword ptr [rbp - 56]
	mov rsi, r13
	call set_ped_in_vehicle_task
	push 1
	pop rdx
	lea rdi, [r12 + 8]
	xor esi, esi
	call set_ped_in_vehicle_task
	mov rdi, r13
	call prepare_remote_driver_ped
	mov al, byte ptr [rbp - 152]
	mov byte ptr [r12 + 120], 1
	mov byte ptr [r12 + 121], al
	mov rax, qword ptr [r13]
	mov qword ptr [r12 + 136], rax
	mov rax, qword ptr [r13 + 8]
	mov r13d, r15d
	mov qword ptr [r12 + 144], rax
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov eax, dword ptr [rax + 19168]
	mov dword ptr [r12 + 124], eax
.L142b4c:
	mov rax, qword ptr [rbp - 104]
	mov r15, qword ptr [rbp - 168]
	mov rdi, qword ptr [r12]
	mov rsi, qword ptr [rax + 24]
	inc r15b
	call get_ped_seat_in_vehicle
	test eax, eax
	je .L142bc0
	mov qword ptr [rbp - 168], r15
	mov r15, qword ptr [rbp - 80]
	cmp rbx, r14
	je .L142c22
	mov r14, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 136]
	mov rsi, r15
	mov byte ptr [r14 + 81], 0
	lea rbx, [r14 + 8]
	mov rdx, r12
	mov rcx, qword ptr [r14]
	mov r8, rbx
	call drive_remote_car
	test eax, eax
	je .L142d7f
	mov dword ptr [rbp - 112], 0
	jmp .L142dae
.L142bc0:
	cmp r15b, 2
	jae .L142d6b
	mov rcx, qword ptr [rbp - 48]
	mov byte ptr [rcx + 81], 0
	inc dword ptr [rip + online_vehicles_int_2cee54]
	cmp rbx, r14
	je .L143acb
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + 152], 0
	je .L142bff
	mov rax, qword ptr [rbp - 64]
	test byte ptr [rax + 155], 1
	jne .L143acb
.L142bff:
	mov rdx, qword ptr [rcx]
	add rcx, 8
	push 2
	pop r8
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 56]
.L142c12:
	call seat_body_in_vehicle
	inc dword ptr [rip + online_vehicles_int_2cee64]
	jmp .L143acb
.L142c22:
	cmp byte ptr [rbp - 168], 2
	setae al
	or r13b, al
	mov al, 1
	mov dword ptr [rbp - 112], eax
	jne .L142d79
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + 152], 0
	je .L142c54
	test byte ptr [rax + 155], 1
	jne .L142d79
.L142c54:
	mov rax, qword ptr [rbp - 48]
	lea rbx, [rax + 8]
	push 3
	pop rdx
	push -1
	pop rcx
	mov edi, NATIVE_IS_VEHICLE_SEAT_FREE
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r12, qword ptr [rbp - 56]
	test al, 1
	je .L142dae
	push -1
	pop rdx
	mov rdi, r12
	mov rsi, rbx
	call warp_body_into_seat
	inc dword ptr [rip + online_vehicles_int_2cede4]
	jmp .L142dae
.L142c9a:
	mov rax, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 128]
	lea rdx, [rbp - 96]
	mov esi, dword ptr [rax + 32]
	call request_copy_model
	mov qword ptr [rbp - 104], rax
	test rax, rax
	je .L143acb
	xor r14d, r14d
	call get_vehicle_pool_size
	mov rbx, qword ptr [rbp - 128]
	mov r13d, eax
.L142cd1:
	cmp r13d, r14d
	je .L142e38
	mov edi, r14d
	call get_vehicle_by_pool_index
	test rax, rax
	je .L142d63
	mov r12, rax
	cmp rax, rbx
	je .L142d63
	mov rdi, r12
	call is_entity_shared_car
	test eax, eax
	jne .L142d63
	mov rsi, qword ptr [rbp - 112]
	mov rdi, r12
	call is_same_or_related_entity
	test eax, eax
	jne .L142d63
	lea r15, [rbp - 212]
	mov rdi, r12
	mov rsi, r15
	call get_entity_coords_3d
	mov rdi, r15
	lea rsi, [rbp - 96]
	call get_distance_for_copies
	vucomiss xmm0, dword ptr [rip + int_2407dc]
	ja .L142d63
	mov rdi, r12
	xor esi, esi
	call is_vehicle_occupied
	test eax, eax
	jne .L142d63
	cmp qword ptr [rip + release_copies_callback], 0
	je .L142d53
	mov rdi, r12
	call release_copies_of_entity
.L142d53:
	mov rdi, r12
	xor esi, esi
	call delete_remote_vehicle_copy
	inc dword ptr [rip + online_vehicles_int_2cedf0]
.L142d63:
	inc r14d
	jmp .L142cd1
.L142d6b:
	mov rdi, qword ptr [rbp - 48]
	call release_car_copy_record
	jmp .L143acb
.L142d79:
	mov r12, qword ptr [rbp - 56]
	jmp .L142dae
.L142d7f:
	mov rdx, qword ptr [r14]
	mov r8d, dword ptr [rbp - 156]
	mov rdi, r15
	mov rsi, r12
	mov rcx, rbx
	call set_remote_ped_seat
	inc dword ptr [rip + online_vehicles_int_2cede4]
	mov rdi, r15
	call get_network_object_if_entity
	cmp rax, qword ptr [r14]
	sete al
	mov dword ptr [rbp - 112], eax
.L142dae:
	mov r14, qword ptr [rbp - 48]
	lea rsi, [rbp - 196]
	mov rdi, qword ptr [r14]
	call get_entity_coords_3d
	mov rbx, qword ptr [rip + synced_vehicle_table]
	mov edx, dword ptr [r14 + 168]
	mov ecx, dword ptr [rbx + 19168]
	sub ecx, edx
	cmp ecx, 500
	jb .L142eb8
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rsi + 152]
	test edx, edx
	je .L142e89
	vmovss xmm1, dword ptr [rbp - 192]
	vmovss xmm0, dword ptr [rbp - 196]
	mov ecx, ecx
	vsubss xmm1, xmm1, dword ptr [rsi + 156]
	vsubss xmm0, xmm0, dword ptr [rsi + 152]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vcvtsi2ss xmm1, xmm15, rcx
	vdivss xmm0, xmm0, xmm1
	jmp .L142e91
.L142e38:
	mov rax, qword ptr [rip + synced_vehicle_table]
	cmp byte ptr [rax + 19208], 0
	jne .L143acb
	push 90
	pop rdi
	call has_vehicle_budget_room
	test eax, eax
	je .L143acb
	call get_vehicle_pool_size
	mov r14d, eax
	xor ebx, ebx
.L142e66:
	cmp r14, rbx
	je .L14315e
	mov edi, ebx
	call get_vehicle_slot_handle
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov dword ptr [rcx + 4*rbx + 19240], eax
	inc rbx
	jmp .L142e66
.L142e89:
	vmovss xmm0, dword ptr [rip + int_240a74]
.L142e91:
	vmovss dword ptr [rsi + 164], xmm0
	mov ecx, dword ptr [rbp - 188]
	mov dword ptr [rax + 8], ecx
	mov rcx, qword ptr [rbp - 196]
	mov qword ptr [rax], rcx
	mov eax, dword ptr [rbx + 19168]
	mov dword ptr [rsi + 168], eax
.L142eb8:
	lea rdi, [rbp - 196]
	lea rsi, [rbp - 96]
	call get_distance_for_copies
	vmaxss xmm1, xmm0, dword ptr [rbx + 19200]
	vmovss dword ptr [rbp - 128], xmm0
	vmovss dword ptr [rbx + 19200], xmm1
	cmp qword ptr [rip + remote_body_callback], 0
	je .L142f0b
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 104]
	mov esi, dword ptr [rbp - 72]
	lea r8, [rbp - 96]
	mov rdx, qword ptr [rax]
	lea rcx, [rax + 8]
	call apply_remote_player_body
	vmovss xmm0, dword ptr [rbp - 128]
	mov ebx, eax
	jmp .L142f0d
.L142f0b:
	xor ebx, ebx
.L142f0d:
	vmovd xmm1, dword ptr [rbp - 68]
	vucomiss xmm0, dword ptr [rip + int_2402c8]
	vmovd r13d, xmm1
	jbe .L142f85
	test ebx, ebx
	jne .L142f85
	mov r14, qword ptr [rbp - 48]
	lea rbx, [r14 + 8]
	push 8
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEADING
	mov rsi, rbx
	mov rcx, r13
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vxorps xmm0, xmm0, xmm0
	and qword ptr [r14 + 172], 0
	vmovups xmmword ptr [r14 + 184], xmm0
	mov byte ptr [r14 + 77], 0
	inc dword ptr [rip + online_vehicles_int_2cedd8]
	jmp .L143acb
.L142f85:
	mov qword ptr [rbp - 152], r13
	mov r13, qword ptr [rbp - 48]
	cmp byte ptr [r13 + 76], 0
	sete al
	and al, byte ptr [rbp - 112]
	cmp al, 1
	jne .L142fe6
	mov rdi, qword ptr [r13]
	call is_vehicle_with_physics
	test eax, eax
	je .L142fe6
	mov byte ptr [r13 + 76], 1
	lea r14, [r13 + 8]
	push 5
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	mov rsi, r14
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_HANDBRAKE
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L142fe6:
	mov r14, qword ptr [r13]
	mov rdi, r14
	call get_entity_forward_heading
	test ebx, ebx
	je .L14302a
	vmovss xmm6, dword ptr [rbp - 128]
	vxorps xmm0, xmm0, xmm0
	and qword ptr [r13 + 172], 0
	xor ecx, ecx
	vmovups xmmword ptr [r13 + 184], xmm0
	mov byte ptr [r13 + 98], 0
	and word ptr [r13 + 77], 0
	cmp ebx, 2
	setne cl
	inc ecx
	jmp .L1436fd
.L14302a:
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 200]
	mov rax, qword ptr [rip + synced_vehicle_table]
	vfmadd213ss xmm0, xmm0, dword ptr [rbp - 288]
	vmovss dword ptr [rbp - 184], xmm1
	mov r12, qword ptr [rax + 19168]
	vsqrtss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rbp - 68]
	vsubss xmm0, xmm0, xmm1
	call wrap_angle_to_pi
	vmovaps xmm8, xmm0
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovss xmm9, dword ptr [rip + int_2407e0]
	vandps xmm7, xmm8, xmm0
	vmovss xmm0, dword ptr [rbp - 144]
	vcmpltss xmm1, xmm7, xmm9
	vcmpltss xmm0, xmm0, xmm9
	vandps xmm0, xmm0, xmm1
	vmovd r13d, xmm0
	test r13b, 1
	je .L1430e6
	mov rdx, qword ptr [rbp - 48]
	vmovss xmm6, dword ptr [rbp - 128]
	cmp byte ptr [rdx + 78], 0
	je .L1430d1
	vmovss xmm0, dword ptr [rdx + 68]
	vaddss xmm0, xmm0, dword ptr [rip + int_2407e4]
	vucomiss xmm0, xmm6
	jbe .L143251
.L1430d1:
	mov rax, r12
	mov byte ptr [rdx + 78], 1
	vmovss dword ptr [rdx + 68], xmm6
	mov qword ptr [rdx + 48], r12
	jmp .L143255
.L1430e6:
	vmovss xmm6, dword ptr [rbp - 128]
	vcmpltss xmm0, xmm7, dword ptr [rip + int_240858]
	mov rcx, qword ptr [rbp - 48]
	xor eax, eax
	xor r15d, r15d
	vcmpltss xmm1, xmm6, dword ptr [rip + int_240070]
	mov byte ptr [rcx + 98], al
	mov byte ptr [rcx + 78], al
	vandps xmm0, xmm1, xmm0
	vmovd edx, xmm0
	vmovss xmm0, dword ptr [rbp - 68]
	jmp .L143308
.L14311e:
	mov edx, dword ptr [r12 + 32]
	push 1
	pop rcx
	mov edi, dword ptr [rbp - 72]
	mov rsi, r14
	call register_remote_car_copy
	test rax, rax
	je .L143acb
	mov rcx, qword ptr [rbp - 136]
	mov byte ptr [rax + 97], 1
	mov r12, rax
	and qword ptr [rcx + 32], 0
	inc dword ptr [rip + online_vehicles_int_2cedd4]
	inc dword ptr [rip + online_vehicles_int_2cee5c]
	jmp .L1423cb
.L14315e:
	mov rbx, qword ptr [rbp - 104]
	mov eax, dword ptr [rbp - 88]
	vmovss xmm1, dword ptr [rbp - 68]
	vxorps xmm0, xmm0, xmm0
	and dword ptr [rip + online_vehicles_int_2eb830], 0
	lea rdx, [rip + online_vehicles_int_2eb830]
	lea rdi, [rip + online_vehicles_block_2eb720]
	lea rsi, [rip + online_vehicles_block_2eb7d0]
	vmovups ymmword ptr [rip + online_vehicles_block_2eb720], ymm0
	vmovups ymmword ptr [rip + online_vehicles_block_2eb7a0], ymm0
	vmovups ymmword ptr [rip + online_vehicles_block_2eb740], ymm0
	vmovups ymmword ptr [rip + online_vehicles_block_2eb760], ymm0
	vmovups ymmword ptr [rip + online_vehicles_block_2eb780], ymm0
	vmovups ymmword ptr [rip + online_vehicles_data_2eb7b0], ymm0
	vmovups ymmword ptr [rip + online_vehicles_block_2eb7d0], ymm0
	vmovups ymmword ptr [rip + online_vehicles_block_2eb7f0], ymm0
	vmovups ymmword ptr [rip + online_vehicles_block_2eb810], ymm0
	mov qword ptr [rip + online_vehicles_block_2eb720], rbx
	or dword ptr [rip + online_vehicles_data_2eb73c], -1
	mov dword ptr [rip + online_vehicles_data_2eb748], eax
	mov rax, qword ptr [rbp - 96]
	mov qword ptr [rip + online_vehicles_block_2eb740], rax
	mov al, 1
	vmovss dword ptr [rip + online_vehicles_data_2eb750], xmm1
	mov byte ptr [rip + online_vehicles_data_2eb75a], al
	mov byte ptr [rip + online_vehicles_data_2eb765], al
	mov eax, GAME_CODE_71DD370
	vzeroupper
	call rax
	mov ecx, dword ptr [rip + online_vehicles_int_2eb830]
	cmp ecx, 1
	sete dl
	cmp eax, -1
	sete sil
	cmp ecx, 5
	setne al
	or al, sil
	or dl, al
	je .L143401
	cmp ecx, 1
	setne cl
	and cl, al
	cmp cl, 1
	jne .L143acb
	inc dword ptr [rip + online_vehicles_int_2cee44]
	jmp .L143acb
.L143251:
	mov rax, qword ptr [rdx + 48]
.L143255:
	vcmpltss xmm0, xmm7, dword ptr [rip + int_240858]
	vcmpltss xmm1, xmm6, dword ptr [rip + int_240070]
	mov rcx, r12
	mov qword ptr [rbp - 176], r12
	mov r12, rdx
	sub rcx, rax
	cmp rcx, 700
	setae r15b
	cmp byte ptr [rdx + 98], 0
	vandps xmm0, xmm1, xmm0
	vmovd edx, xmm0
	je .L1432fa
	lea rsi, [r12 + 100]
	lea rdi, [rbp - 96]
	mov dword ptr [rbp - 72], edx
	vmovaps xmmword ptr [rbp - 256], xmm8
	vmovaps xmmword ptr [rbp - 272], xmm7
	call get_distance_for_copies
	vucomiss xmm0, dword ptr [rip + int_240070]
	mov al, 1
	jbe .L1432cc
	xor eax, eax
	xor r15d, r15d
	mov byte ptr [r12 + 78], al
	mov byte ptr [r12 + 98], al
.L1432cc:
	vmovss xmm0, dword ptr [rbp - 68]
	vmovss xmm6, dword ptr [rbp - 128]
	vmovaps xmm7, xmmword ptr [rbp - 272]
	vmovaps xmm8, xmmword ptr [rbp - 256]
	vmovss xmm9, dword ptr [rip + int_2407e0]
	mov r12, qword ptr [rbp - 176]
	mov edx, dword ptr [rbp - 72]
	jmp .L143308
.L1432fa:
	vmovss xmm0, dword ptr [rbp - 68]
	mov r12, qword ptr [rbp - 176]
	xor eax, eax
.L143308:
	test al, al
	jne .L143392
	mov ecx, edx
	xor cl, 1
	and cl, r13b
	test cl, 1
	je .L143392
	test r15b, r15b
	je .L143392
	mov r13, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 104]
	mov r15, qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 56]
	mov byte ptr [r13 + 98], 1
	mov eax, dword ptr [rbp - 88]
	mov dword ptr [r13 + 108], eax
	mov rax, qword ptr [rbp - 96]
	mov qword ptr [r13 + 100], rax
	cmp qword ptr [rcx + 112], r14
	je .L1433df
	lea r14, [r13 + 8]
	push 8
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	push 3
	pop rdx
	mov rcx, qword ptr [rbp - 152]
	mov edi, NATIVE_SET_ENTITY_HEADING
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovss xmm6, dword ptr [rbp - 128]
	jmp .L1433df
.L143392:
	movzx ecx, r15b
	or al, cl
	or al, dl
	and r13b, al
	test r13b, 1
	je .L1433e7
	add dword ptr [rip + online_vehicles_int_2cee38], ecx
	mov r13, qword ptr [rbp - 48]
	vmovss dword ptr [r13 + 64], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r13 + 40], r12
	mov byte ptr [r13 + 77], 1
	and qword ptr [r13 + 172], 0
	vmovups xmmword ptr [r13 + 184], xmm0
	inc dword ptr [rip + online_vehicles_int_2cee30]
	mov r15, qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 56]
.L1433df:
	push 1
	pop rcx
	jmp .L1436fd
.L1433e7:
	mov r13, qword ptr [rbp - 48]
	mov rcx, r12
	mov rax, qword ptr [r13 + 184]
	sub rcx, rax
	js .L14345c
	vcvtsi2ss xmm0, xmm15, rcx
	jmp .L143471
.L143401:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov cl, byte ptr [rbp - 152]
	vmovss xmm0, dword ptr [rbp - 68]
	mov byte ptr [rax + 19208], 1
	mov byte ptr [rax + 19209], cl
	mov rcx, qword ptr [rbp - 64]
	and dword ptr [rax + 19212], 0
	mov qword ptr [rax + 19216], rbx
	mov ecx, dword ptr [rcx + 32]
	mov dword ptr [rax + 23336], ecx
	vmovss dword ptr [rax + 19236], xmm0
	mov rcx, qword ptr [rbp - 96]
	mov qword ptr [rax + 19224], rcx
	mov ecx, dword ptr [rbp - 88]
	mov dword ptr [rax + 19232], ecx
	jmp .L143acb
.L14345c:
	mov rdx, rcx
	and ecx, 1
	shr rdx
	or rcx, rdx
	vcvtsi2ss xmm0, xmm15, rcx
	vaddss xmm0, xmm0, xmm0
.L143471:
	vmovss xmm1, dword ptr [rip + int_240764]
	vmovaps xmm2, xmm1
	test rax, rax
	je .L14348a
	vdivss xmm2, xmm0, dword ptr [rip + int_23fc90]
.L14348a:
	vminss xmm10, xmm1, xmm2
	vmulss xmm1, xmm10, dword ptr [rip + int_23ffcc]
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	xor eax, eax
	mov qword ptr [r13 + 184], r12
	vxorps xmm2, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_2401d4]
.L1434b4:
	cmp rax, 8
	je .L14350d
	vmovss xmm3, dword ptr [rbp + rax - 96]
	vmovss xmm4, dword ptr [r13 + rax + 172]
	vsubss xmm3, xmm3, dword ptr [rbp + rax - 196]
	vfmsub132ss xmm3, xmm4, xmm0
	vminss xmm5, xmm1, xmm3
	vcmpltss xmm3, xmm3, xmm2
	vblendvps xmm3, xmm5, xmm2, xmm3
	vaddss xmm3, xmm4, xmm3
	vmovss dword ptr [r13 + rax + 172], xmm3
	vaddss xmm3, xmm3, dword ptr [rbp + rax - 336]
	vmovss dword ptr [rbp + rax - 232], xmm3
	add rax, 4
	jmp .L1434b4
.L14350d:
	vmovss xmm1, dword ptr [rbp - 88]
	vbroadcastss xmm3, dword ptr [rip + int_23fd6c]
	vucomiss xmm9, dword ptr [rbp - 144]
	vsubss xmm1, xmm1, dword ptr [rbp - 188]
	vminss xmm2, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23fd6c]
	vblendvps xmm1, xmm2, xmm3, xmm1
	vaddss xmm1, xmm1, dword ptr [rbp - 200]
	vmovss dword ptr [rbp - 224], xmm1
	jbe .L143588
	vmovsd xmm1, qword ptr [rbp - 232]
	vmulps xmm2, xmm1, xmm1
	vmovshdup xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vsqrtss xmm2, xmm2, xmm2
	vucomiss xmm2, dword ptr [rip + int_2401d4]
	jbe .L143588
	vdivss xmm0, xmm0, xmm2
	vbroadcastss xmm0, xmm0
	vmulps xmm0, xmm1, xmm0
	vmovlps qword ptr [rbp - 232], xmm0
.L143588:
	cmp byte ptr [r13 + 77], 0
	je .L1435cd
	mov r14, r12
	sub r14, qword ptr [r13 + 40]
	cmp r14, 99
	jbe .L1435ef
	vmovss xmm0, dword ptr [rbp - 68]
	vmovss dword ptr [rbp - 104], xmm10
	vmovaps xmmword ptr [rbp - 256], xmm8
	vmovaps xmmword ptr [rbp - 272], xmm7
	vsubss xmm0, xmm0, dword ptr [r13 + 64]
	call wrap_angle_to_pi
	test r14, r14
	js .L143606
	vcvtsi2ss xmm1, xmm15, r14
	jmp .L14361c
.L1435cd:
	vmovss xmm0, dword ptr [rbp - 68]
	vmovss dword ptr [r13 + 64], xmm0
	mov qword ptr [r13 + 40], r12
	mov byte ptr [r13 + 77], 1
	and dword ptr [r13 + 192], 0
	vxorps xmm0, xmm0, xmm0
	jmp .L1435f8
.L1435ef:
	vmovss xmm0, dword ptr [r13 + 192]
.L1435f8:
	vmovss xmm4, dword ptr [rbp - 184]
	mov r15, qword ptr [rbp - 80]
	jmp .L14366a
.L143606:
	mov rax, r14
	and r14d, 1
	shr rax
	or r14, rax
	vcvtsi2ss xmm1, xmm15, r14
	vaddss xmm1, xmm1, xmm1
.L14361c:
	vdivss xmm1, xmm1, dword ptr [rip + int_23fc90]
	mov r13, qword ptr [rbp - 48]
	vmovss xmm6, dword ptr [rbp - 128]
	vmovss xmm4, dword ptr [rbp - 184]
	vmovaps xmm7, xmmword ptr [rbp - 272]
	vmovaps xmm8, xmmword ptr [rbp - 256]
	vmovss xmm10, dword ptr [rbp - 104]
	mov r15, qword ptr [rbp - 80]
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 68]
	vmovss dword ptr [r13 + 192], xmm0
	vmovss dword ptr [r13 + 64], xmm1
	mov qword ptr [r13 + 40], r12
.L14366a:
	mov r12, qword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rip + int_24033c]
	vbroadcastss xmm2, dword ptr [rip + int_23fc0c]
	vmulss xmm3, xmm10, dword ptr [rip + int_23fe10]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x39,0xb9,0x25,0xa8,0xca,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x39,0xb9,0x25,0x9b,0xcb,0x0f,0x00
.endif
	xor ecx, ecx
	vfmadd231ss xmm0, xmm8, xmm1
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fc0c]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss xmm1, dword ptr [r13 + 196]
	vmulss xmm2, xmm10, dword ptr [rip + int_24035c]
	vsubss xmm0, xmm0, xmm1
	vminss xmm3, xmm3, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vblendvps xmm0, xmm3, xmm2, xmm0
	vaddss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23ff64]
	vmovss dword ptr [r13 + 196], xmm0
	vmovss dword ptr [rbp - 220], xmm0
	vmovss dword ptr [rbp - 216], xmm4
	vucomiss xmm1, xmm7
	seta cl
	xor ecx, 3
.L1436fd:
	mov eax, ecx
	xor eax, 1
	or eax, ebx
	mov eax, ecx
	sete byte ptr [r13 + 112]
	xor eax, 1
	jne .L1437c1
	cmp byte ptr [rbp - 168], 2
	mov ecx, dword ptr [rbp - 112]
	setb al
	and cl, al
	cmp cl, 1
	jne .L143acb
	mov rdi, qword ptr [rbp - 80]
	call can_task_remote_body
	test eax, eax
	je .L143acb
	cmp byte ptr [r13 + 81], 0
	je .L143760
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov eax, dword ptr [rax + 19168]
	sub eax, dword ptr [r13 + 116]
	cmp eax, 250
	jb .L143acb
.L143760:
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rbp - 384]
	vmovups xmm0, xmmword ptr [rax]
	vmovaps xmmword ptr [rsi], xmm0
	mov rax, qword ptr [r13 + 8]
	mov qword ptr [rsi + 16], rax
	mov rax, qword ptr [r13 + 16]
	mov qword ptr [rsi + 24], rax
	mov qword ptr [rsi + 32], 1
	mov qword ptr [rsi + 40], 500
	push 6
	pop rdx
	mov edi, NATIVE_TASK_VEHICLE_TEMP_ACTION
	call call_native_no_result_buffer
	mov byte ptr [r13 + 81], 1
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov eax, dword ptr [rax + 19168]
	mov dword ptr [r13 + 116], eax
	inc dword ptr [rip + online_vehicles_int_2cee4c]
	jmp .L143acb
.L1437c1:
	cmp byte ptr [r13 + 81], 0
	mov dword ptr [rbp - 104], ecx
	je .L14381e
	mov rdi, r15
	call can_task_remote_body
	mov r14, qword ptr [rbp - 48]
	test eax, eax
	je .L143814
	vmovups xmm0, xmmword ptr [r12]
	lea rsi, [rbp - 384]
	vmovaps xmmword ptr [rsi], xmm0
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rsi + 16], rax
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rsi + 24], rax
	push 1
	pop rax
	mov qword ptr [rsi + 32], rax
	mov qword ptr [rsi + 40], rax
	push 6
	pop rdx
	mov edi, NATIVE_TASK_VEHICLE_TEMP_ACTION
	call call_native_no_result_buffer
.L143814:
	vmovss xmm6, dword ptr [rbp - 128]
	mov byte ptr [r14 + 81], 0
.L14381e:
	mov rdi, qword ptr [rbp - 48]
	test ebx, ebx
	jne .L143acb
	vmovaps xmm0, xmmword ptr [rbp - 288]
	vucomiss xmm0, dword ptr [rip + int_23ff6c]
	jb .L1438ef
	vucomiss xmm6, dword ptr [rip + int_2407dc]
	jb .L1438ef
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rbp - 88]
	vucomiss xmm0, dword ptr [rdi + 164]
	jbe .L1438f4
	vsubss xmm0, xmm2, dword ptr [rbp - 188]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm3, dword ptr [rip + int_2401d4]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm3, xmm0
	jbe .L1438f4
	mov rax, qword ptr [rip + synced_vehicle_table]
	vmovss dword ptr [rbp - 128], xmm2
	mov eax, dword ptr [rax + 19168]
	mov ecx, eax
	sub ecx, dword ptr [rdi + 128]
	cmp ecx, 2000
	jb .L143cb5
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rcx + 128], eax
	lea rbx, [rcx + 8]
	mov rcx, qword ptr [rbp - 64]
	cmp byte ptr [rcx + 152], 0
	je .L1438de
	mov rax, qword ptr [rbp - 64]
	test byte ptr [rax + 154], 1
	jne .L143b2f
.L1438de:
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + 19], 0
	setns r15b
	jmp .L143b32
.L1438ef:
	vmovss xmm2, dword ptr [rbp - 88]
.L1438f4:
	vmovups xmm0, xmmword ptr [rdi + 8]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	lea rbx, [rdi + 8]
	vmovaps xmmword ptr [rbp - 416], xmm0
	vxorps xmm0, xmm0, xmm0
	and qword ptr [rbp - 400], 0
	vmovaps xmmword ptr [rbp - 128], xmm1
	vmovups ymmword ptr [rbp - 384], ymm0
	vsubss xmm0, xmm2, dword ptr [rbp - 188]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm2, xmm0
	jbe .L1439ca
	vzeroupper
	call is_copy_dead_long
	test eax, eax
	je .L1439ca
	lea rsi, [rbp - 416]
	push 3
	pop rdx
	lea r14, [rbp - 384]
	mov edi, NATIVE_GET_ENTITY_VELOCITY
	mov rcx, r14
	call call_native_with_result
	mov eax, dword ptr [r14 + 8]
	mov rcx, qword ptr [r14]
	vxorps xmm2, xmm2, xmm2
	mov dword ptr [rbp - 312], eax
	mov qword ptr [rbp - 320], rcx
	vmovss xmm0, dword ptr [rbp - 312]
	vsubss xmm1, xmm0, xmm0
	vucomiss xmm1, xmm2
	jne .L1439ca
	jp .L1439ca
	vmovss xmm1, dword ptr [rbp - 224]
	vaddss xmm2, xmm1, dword ptr [rip + int_240848]
	vaddss xmm1, xmm1, dword ptr [rip + int_2407e0]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [rbp - 224], xmm0
.L1439ca:
	push 4
	pop rdx
	lea rcx, [rbp - 232]
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_with_position
	cmp dword ptr [rbp - 104], 2
	jne .L143a8a
	vmovss xmm0, dword ptr [rbp - 220]
	and qword ptr [rbp - 304], 0
	lea r14, [rbp - 384]
	lea rsi, [rbp - 416]
	vmovss dword ptr [rbp - 296], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r14], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_ROTATION_VELOCITY
	mov rcx, r14
	call call_native_with_result
	vmovaps xmm0, xmmword ptr [r14]
	vmovss xmm1, dword ptr [rip + int_24033c]
	vmovaps xmm5, xmmword ptr [rbp - 128]
	xor eax, eax
	vmovaps xmmword ptr [rbp - 320], xmm0
	vxorps xmm0, xmm0, xmm0
.L143a53:
	cmp rax, 2
	je .L143aae
	vmovss xmm2, dword ptr [rbp + 4*rax - 320]
	vsubss xmm3, xmm2, xmm2
	vandps xmm4, xmm2, xmm5
	vcmpltss xmm4, xmm4, xmm1
	vandps xmm2, xmm4, xmm2
	vcmpeqss xmm3, xmm3, xmm0
	vandps xmm2, xmm3, xmm2
	vmovss dword ptr [rbp + 4*rax - 304], xmm2
	inc rax
	jmp .L143a53
.L143a8a:
	mov ecx, dword ptr [rbp - 216]
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEADING
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	inc dword ptr [rip + online_vehicles_int_2cee3c]
	jmp .L143acb
.L143aae:
	push 4
	pop rdx
	lea rcx, [rbp - 304]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
.L143acb:
	mov r14, qword ptr [rbp - 64]
	movzx edi, byte ptr [r14]
	vzeroupper
	call is_player_pose_missing
	xor ebx, ebx
	test eax, eax
	je .L143af8
.L143ae1:
	mov eax, ebx
	add rsp, 376
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L143af8:
	push 1
	pop rbx
	cmp byte ptr [r14 + 152], 0
	je .L143ae1
	test byte ptr [r14 + 155], 1
	je .L143ae1
	mov rax, qword ptr [rbp - 136]
	cmp byte ptr [rax + 12], 0
	jne .L143ae1
	mov rdi, qword ptr [rbp - 80]
	call get_network_object_if_entity
	xor ebx, ebx
	test rax, rax
	setne bl
	jmp .L143ae1
.L143b2f:
	xor r15d, r15d
.L143b32:
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 416]
	lea r14, [rbp - 384]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_VELOCITY
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r14]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	jae .L143cb5
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_IN_AIR
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L143cb5
	mov edi, NATIVE_IS_SCREEN_FADED_OUT
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	test al, 1
	jne .L143cb5
	xor r14d, r14d
	push 2
	pop rdx
	mov edi, NATIVE_HAS_COLLISION_LOADED_AROUND_ENTITY
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L143cb5
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_FROZEN
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L143c1c
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 1
	pop r14
.L143c1c:
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_STATIC
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L143c55
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_DYNAMIC
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	or r14d, 2
.L143c55:
	test r15b, r15b
	je .L143c92
	push 2
	pop rdx
	mov edi, NATIVE_IS_VEHICLE_BEING_BROUGHT_TO_HALT
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L143c92
	push 2
	pop rdx
	mov edi, NATIVE_STOP_BRINGING_VEHICLE_TO_HALT
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 1
	pop r14
.L143c92:
	push 2
	pop rdx
	mov edi, NATIVE_ACTIVATE_PHYSICS
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test r14d, r14d
	je .L143cb5
	inc dword ptr [rip + online_vehicles_int_2cee6c]
.L143cb5:
	vmovss xmm2, dword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 48]
	jmp .L1438f4
	.size sync_remote_player_vehicle, . - sync_remote_player_vehicle
.endif

// Stores a handle in a slot grouped by category, out of 296.
.ifndef FROM_C_store_remote_attachment
	.section .text.store_remote_attachment,"ax",@progbits
	.globl store_remote_attachment
	.type store_remote_attachment,@function
store_remote_attachment:
	mov rcx, qword ptr [rip + online_shared_props]
	test rcx, rcx
	sete dl
	cmp edi, 296
	setae r8b
	xor eax, eax
	or r8b, dl
	jne .L144222
	mov eax, edi
	mov rdx, qword ptr [rsi]
	imul rax, rax, 24
	lea rax, [rcx + rax + 11536]
	mov qword ptr [rax], rdx
	mov rdx, qword ptr [rsi + 8]
	mov qword ptr [rax + 8], rdx
	mov ecx, dword ptr [rcx + 11520]
	mov dword ptr [rax + 16], ecx
	cmp edi, 32
	jae .L1441d4
	xor ecx, ecx
	jmp .L144215
.L1441d4:
	mov cx, 32
	cmp edi, 64
	jb .L144215
	mov cx, 64
	cmp edi, 152
	jb .L144215
	mov cx, 152
	cmp edi, 176
	jb .L144215
	mov cx, 176
	cmp edi, 200
	jb .L144215
	xor ecx, ecx
	cmp edi, 232
	setae cl
	shl ecx, 5
	or ecx, 200
.L144215:
	mov word ptr [rax + 20], cx
	mov word ptr [rax + 22], 0
	push 1
	pop rax
.L144222:
	ret
	.size store_remote_attachment, . - store_remote_attachment
.endif

// Reads a player's car position when the car has the expected physics type.
.ifndef FROM_C_read_remote_car_pose
	.section .text.read_remote_car_pose,"ax",@progbits
	.globl read_remote_car_pose
	.type read_remote_car_pose,@function
read_remote_car_pose:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov ebx, edi
	call find_remote_player_record
	xor r14d, r14d
	test rax, rax
	je .L14566e
	mov rdi, qword ptr [rax + 16]
	call has_vehicle_physics_type
	test eax, eax
	je .L14566e
	movzx edi, bl
	lea rdx, [rbp - 28]
	lea rcx, [rbp - 48]
	xor esi, esi
	call sample_remote_car_pose
	mov r14d, eax
.L14566e:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_remote_car_pose, . - read_remote_car_pose
.endif

// Checks an object's vtable offset against the expected one.
.ifndef FROM_C_has_vehicle_physics_type
	.section .text.has_vehicle_physics_type,"ax",@progbits
	.globl has_vehicle_physics_type
	.type has_vehicle_physics_type,@function
has_vehicle_physics_type:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1456a1
	xor eax, eax
	cmp qword ptr [rbx + 376], GAME_CODE_57BA70
	sete al
	jmp .L1456a3
.L1456a1:
	xor eax, eax
.L1456a3:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size has_vehicle_physics_type, . - has_vehicle_physics_type
.endif

// Extracts a player's car position and rotation and checks them.
.ifndef FROM_C_sample_remote_car_pose
	.section .text.sample_remote_car_pose,"ax",@progbits
	.globl sample_remote_car_pose
	.type sample_remote_car_pose,@function
sample_remote_car_pose:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	xor r14d, r14d
	cmp dword ptr [rip + online_vehicles_int_2ca918], 0
	je .L145879
	mov dword ptr [rbp - 44], edi
	movzx edi, dil
	mov r13, rcx
	mov rbx, rdx
	mov qword ptr [rbp - 56], rsi
	call get_live_player_buffer
	test rax, rax
	je .L145879
	mov r15, rax
	mov r14, rax
	xor r12d, r12d
	add r15, 4240
.L1456fa:
	cmp r12, 3
	je .L145724
	mov rdi, r15
	call predict_position_by_velocity
	mov eax, r12d
	vmovaps xmmword ptr [rbp - 96], xmm0
	and eax, 3
	vmovss xmm0, dword ptr [rbp + 4*rax - 96]
	vmovss dword ptr [rbx + 4*r12], xmm0
	inc r12
	jmp .L1456fa
.L145724:
	xor eax, eax
.L145726:
	cmp rax, 4
	je .L145747
	mov ecx, eax
	and ecx, 3
	vmovss xmm0, dword ptr [r14 + 4*rcx + 4272]
	vmovss dword ptr [r13 + 4*rax], xmm0
	inc rax
	jmp .L145726
.L145747:
	vmovss xmm0, dword ptr [rbx]
	vmovaps xmmword ptr [rbp - 80], xmm0
	call is_finite_float_118b6f
	xor r14d, r14d
	test eax, eax
	je .L145879
	vmovss xmm0, dword ptr [rbx + 4]
	call is_finite_float_118b6f
	test eax, eax
	je .L145879
	vmovss xmm0, dword ptr [rbx + 8]
	call is_finite_float_118b6f
	test eax, eax
	je .L145879
	vmovss xmm1, dword ptr [r13 + 4]
	vmovss xmm0, dword ptr [r13]
	vmovss xmm2, dword ptr [r13 + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [r13 + 12]
	vfmadd213ss xmm2, xmm2, xmm1
	vfmadd213ss xmm0, xmm0, xmm2
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .L145879
	vmovss xmm1, dword ptr [rip + int_24092c]
	vucomiss xmm1, xmm0
	jbe .L145879
	mov rsi, qword ptr [rbp - 56]
	test rsi, rsi
	je .L145828
	cmp dword ptr [rip + remote_car_rotation_percent], 0
	vmovaps xmm1, xmmword ptr [rbp - 80]
	mov rax, qword ptr [rip + remote_interpolation_data]
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L14582d
	mov al, byte ptr [rax + 16920]
	test al, al
	je .L14582d
	cmp al, byte ptr [rbp - 44]
	je .L145815
	mov eax, dword ptr [rip + remote_input_mode]
	cmp eax, 2
	jne .L14582d
.L145815:
	mov rax, qword ptr [rsi + 20]
	mov qword ptr [rbx], rax
	vmovss xmm1, dword ptr [rbx]
	mov eax, dword ptr [rsi + 28]
	mov dword ptr [rbx + 8], eax
	jmp .L14582d
.L145828:
	vmovaps xmm1, xmmword ptr [rbp - 80]
.L14582d:
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vandps xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240184]
	vucomiss xmm1, xmm2
	jbe .L145879
	vmovss xmm2, dword ptr [rbx + 4]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jbe .L145879
	vmovss xmm0, dword ptr [rbx + 8]
	vmovss xmm1, dword ptr [rip + int_24077c]
	vucomiss xmm1, xmm0
	jbe .L145879
	xor r14d, r14d
	vucomiss xmm0, dword ptr [rip + int_23fe88]
	seta r14b
.L145879:
	mov eax, r14d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sample_remote_car_pose, . - sample_remote_car_pose
.endif

// Sets config flags and tasks on a ped driving a remote car.
.ifndef FROM_C_prepare_remote_driver_ped
	.section .text.prepare_remote_driver_ped,"ax",@progbits
	.globl prepare_remote_driver_ped
	.type prepare_remote_driver_ped,@function
prepare_remote_driver_ped:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov esi, 183
	xor edx, edx
	mov rbx, rdi
	call set_ped_config_flag
	push 1
	pop rdx
	mov rdi, rbx
	mov esi, 193
	call set_ped_config_flag
	mov rdi, rbx
	mov esi, 464
	xor edx, edx
	call set_ped_config_flag
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 32]
	mov eax, 2756243228
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	call call_native_no_result_buffer
	cmp eax, 2756243228
	je .L145924
	lea rsi, [rbp - 32]
	push 3
	pop rdx
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	call call_native_no_result_buffer
.L145924:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size prepare_remote_driver_ped, . - prepare_remote_driver_ped
.endif

// Moves a remote car toward its owner's pose, or decides it may rest.
.ifndef FROM_C_drive_remote_car
	.section .text.drive_remote_car,"ax",@progbits
	.globl drive_remote_car
	.type drive_remote_car,@function
drive_remote_car:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rdi
	movzx edi, byte ptr [rdi]
	mov qword ptr [rbp - 80], r9
	mov r13, r8
	mov r15, rcx
	mov rbx, rdx
	mov r12, rsi
	call read_remote_car_pose
	mov cl, byte ptr [r14]
	test eax, eax
	je .L145974
	movzx edi, cl
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp is_player_pose_missing
.L145974:
	mov qword ptr [rbp - 48], r12
	mov qword ptr [rbp - 56], rbx
	mov qword ptr [rbp - 64], r15
	mov qword ptr [rbp - 72], r13
	mov r12, qword ptr [rbp - 80]
	cmp dword ptr [rip + online_vehicles_int_2ca918], 0
	je .L1459f2
	test cl, cl
	je .L1459f2
	cmp qword ptr [rip + motion_device_state], 0
	je .L1459f2
	movzx edi, cl
	xor esi, esi
	call find_player_pose_buffer
	test rax, rax
	je .L1459f2
	cmp qword ptr [rax + 34768], 0
	mov rbx, rax
	je .L1459f2
	call get_time_microseconds
	sub rax, qword ptr [rbx + 34768]
	cmp rax, 1999999
	ja .L1459f2
	vmovss xmm1, dword ptr [r14 + 124]
	vmovss xmm0, dword ptr [r14 + 120]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	ja .L145a1e
.L1459f2:
	cmp qword ptr [rip + long_2eb718], 0
	je .L145a23
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 72]
	mov rdi, r14
	call steer_remote_car
	test eax, eax
	je .L145a23
	mov byte ptr [r12 + 12], 1
.L145a1e:
	push 1
	pop rax
	jmp .L145a43
.L145a23:
	cmp byte ptr [r14 + 152], 0
	je .L145a41
	movzx eax, word ptr [r14 + 154]
	mov ecx, 264
	bextr eax, eax, ecx
	jmp .L145a43
.L145a41:
	xor eax, eax
.L145a43:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size drive_remote_car, . - drive_remote_car
.endif

// Waits for the requested car to appear and assigns it to the player.
.ifndef FROM_C_claim_spawned_remote_car
	.section .text.claim_spawned_remote_car,"ax",@progbits
	.globl claim_spawned_remote_car
	.type claim_spawned_remote_car,@function
claim_spawned_remote_car:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, qword ptr [rip + synced_vehicle_table]
	cmp byte ptr [rax + 19208], 0
	je .L145b71
	movzx edi, byte ptr [rax + 19209]
	xor esi, esi
	xor r15d, r15d
	call get_player_vehicle_slot
	mov qword ptr [rbp - 48], rax
	call get_vehicle_pool_size
	mov r13d, eax
	lea r12, [rbp - 60]
.L145a98:
	cmp r13, r15
	je .L145b14
	mov edi, r15d
	call get_vehicle_by_pool_index
	test rax, rax
	je .L145b0f
	mov edi, r15d
	mov r14, rax
	call get_vehicle_slot_handle
	mov rbx, qword ptr [rip + synced_vehicle_table]
	cmp eax, dword ptr [rbx + 4*r15 + 19240]
	je .L145b0f
	mov rdi, r14
	call get_entity_model_hash
	cmp rax, qword ptr [rbx + 19216]
	jne .L145b0f
	mov rdi, r14
	mov rsi, r12
	call get_entity_coords_3d
	vmovss xmm1, dword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rbp - 60]
	vsubss xmm1, xmm1, dword ptr [rbx + 19228]
	vsubss xmm0, xmm0, dword ptr [rbx + 19224]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_24076c]
	jbe .L145b40
.L145b0f:
	inc r15
	jmp .L145a98
.L145b14:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov ecx, dword ptr [rax + 19212]
	inc ecx
	mov dword ptr [rax + 19212], ecx
	cmp ecx, 601
	jb .L145b71
	mov byte ptr [rax + 19208], 0
	inc dword ptr [rip + online_vehicles_int_2cee44]
	jmp .L145b71
.L145b40:
	mov rdi, r14
	mov byte ptr [rbx + 19208], 0
	call remember_own_entity_id
	mov rbx, qword ptr [rbp - 48]
	test rbx, rbx
	je .L145b69
	movzx r15d, byte ptr [rbx]
	mov edi, r15d
	call find_car_copy_of_player
	test rax, rax
	je .L145b80
.L145b69:
	mov rdi, r14
	call remove_entity_from_world
.L145b71:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L145b80:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov edi, r15d
	mov rsi, r14
	xor ecx, ecx
	mov edx, dword ptr [rax + 23336]
	call register_remote_car_copy
	test rax, rax
	je .L145b69
	vmovups xmm0, xmmword ptr [rax + 8]
	mov rdi, r14
	mov r15, rax
	vmovaps xmmword ptr [rbp - 80], xmm0
	call is_entity_vehicle
	test eax, eax
	je .L145bcd
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_ACTIVATE_PHYSICS
	call call_native_no_result_buffer
	mov al, 1
	jmp .L145bcf
.L145bcd:
	xor eax, eax
.L145bcf:
	mov rdi, rbx
	mov byte ptr [r15 + 73], al
	call release_record_requested_model
	and qword ptr [rbx + 32], 0
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov ecx, dword ptr [rax + 23336]
	cmp ecx, dword ptr [rax + 19216]
	jne .L145c16
	movzx edx, byte ptr [rbx]
	add r15, 8
	mov rdi, r14
	mov rsi, r15
	shl edx, 16
	bts rdx, 40
	call remember_wrecked_vehicle
	mov rax, qword ptr [rip + synced_vehicle_table]
.L145c16:
	inc dword ptr [rip + online_vehicles_int_2cedd0]
	movzx ebx, byte ptr [rbx]
	mov r14, qword ptr [rax + 19216]
	call get_free_vehicle_budget
	mov ecx, eax
	lea rdi, [rip + aRvCarForDMadeX]
	mov esi, ebx
	mov rdx, r14
	xor eax, eax
	call write_log_line
	jmp .L145b71
	.size claim_spawned_remote_car, . - claim_spawned_remote_car
.endif

// Makes a record for a player's car copy and sets up its state.
.ifndef FROM_C_register_remote_car_copy
	.section .text.register_remote_car_copy,"ax",@progbits
	.globl register_remote_car_copy
	.type register_remote_car_copy,@function
register_remote_car_copy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	and dword ptr [rbp - 44], 0
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov r15d, ecx
	mov r13d, edx
	mov r12, rsi
	mov r14d, edi
	xor ebx, ebx
	xor ecx, ecx
.L145c71:
	test rbx, rbx
	jne .L145c94
	cmp rcx, 32
	jae .L145c94
	cmp byte ptr [rax + 72], 0
	mov ebx, 0
	cmove rbx, rax
	inc rcx
	add rax, 200
	jmp .L145c71
.L145c94:
	test rbx, rbx
	je .L145d98
	lea rsi, [rbp - 44]
	mov rdi, r12
	call is_live_vehicle_pointer
	test eax, eax
	je .L145d98
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbx + 8]
	mov rdi, r12
	vmovups ymmword ptr [rbx + 72], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
	vmovups ymmword ptr [rbx + 40], ymm0
	vmovups ymmword ptr [rbx + 8], ymm0
	mov byte ptr [rbx + 72], 1
	mov byte ptr [rbx + 79], r14b
	mov qword ptr [rbx], r12
	mov rsi, rcx
	mov r12, rcx
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbx + 56], eax
	mov dword ptr [rbx + 60], r13d
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rax, qword ptr [rax + 19168]
	mov qword ptr [rbx + 24], rax
	mov byte ptr [rbx + 75], r15b
	vzeroupper
	call get_entity_script_handle
	test r15d, r15d
	jne .L145d9a
	mov rax, qword ptr [rip + synced_vehicle_table]
	xor edx, edx
	mov qword ptr [rbp - 80], rax
	lea rcx, [rax + 6400]
	add rax, 12800
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	lea rcx, [rip + data_273018]
.L145d49:
	cmp rdx, 3
	je .L145dac
	mov esi, dword ptr [rcx + 4*rdx]
	mov edi, esi
	sar edi, 31
	andn esi, edi, esi
	xor edi, edi
	imul rsi, rsi, 200
.L145d65:
	cmp rsi, rdi
	je .L145d93
	mov r8, qword ptr [rbp + 8*rdx - 80]
	cmp byte ptr [r8 + rdi + 72], 0
	je .L145d8a
	movzx r8d, byte ptr [r8 + rdi + 80]
	test r8d, r8d
	je .L145d8a
	add r8b, -33
	bts eax, r8d
.L145d8a:
	add rdi, 200
	jmp .L145d65
.L145d93:
	inc rdx
	jmp .L145d49
.L145d98:
	xor ebx, ebx
.L145d9a:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L145dac:
	xor r14d, r14d
.L145daf:
	cmp r14d, 32
	je .L145d9a
	bt eax, r14d
	jae .L145dc0
	inc r14d
	jmp .L145daf
.L145dc0:
	lea edi, [r14 + 32]
	mov rsi, r12
	call store_remote_attachment
	test eax, eax
	je .L145d9a
	add r14b, 33
	mov byte ptr [rbx + 80], r14b
	jmp .L145d9a
	.size register_remote_car_copy, . - register_remote_car_copy
.endif

// Puts a remote ped in a seat, or takes it out.
.ifndef FROM_C_set_remote_ped_seat
	.section .text.set_remote_ped_seat,"ax",@progbits
	.globl set_remote_ped_seat
	.type set_remote_ped_seat,@function
set_remote_ped_seat:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea eax, [r8 + 1]
	cmp al, 1
	ja .L145e07
	push -1
	pop rdx
	mov rdi, rsi
	mov rsi, rcx
	call warp_body_into_seat
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp get_network_object_if_entity
.L145e07:
	movzx r8d, r8b
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp seat_body_in_vehicle
	.size set_remote_ped_seat, . - set_remote_ped_seat
.endif

// Drops a copied car once the local player drives it.
.ifndef FROM_C_release_car_copy_record
	.section .text.release_car_copy_record,"ax",@progbits
	.globl release_car_copy_record
	.type release_car_copy_record,@function
release_car_copy_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor esi, esi
	mov rbx, rdi
	call set_vehicle_hidden_state
	mov rdi, rbx
	call is_remote_entity_still_ours
	test eax, eax
	je .L145e47
	cmp byte ptr [rbx + 75], 0
	jne .L145e47
	mov rdi, qword ptr [rbx]
	call call_delete_entity_native
.L145e47:
	mov r14, qword ptr [rbx]
	movzx r15d, byte ptr [rbx + 79]
	call get_free_vehicle_budget
	mov ecx, eax
	lea rdi, [rip + aRvCopyXTakenOv]
	mov rsi, r14
	mov edx, r15d
	xor eax, eax
	call write_log_line
	inc dword ptr [rip + online_vehicles_int_2cee70]
	mov rdi, rbx
	call free_vehicle_copy_shared_record
	and qword ptr [rbx + 192], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 160], ymm0
	vmovups ymmword ptr [rbx + 128], ymm0
	vmovups ymmword ptr [rbx + 96], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size release_car_copy_record, . - release_car_copy_record
.endif

// Records owner, seat, motion and speed data of a synced car.
.ifndef FROM_C_capture_local_car_extras
	.section .text.capture_local_car_extras,"ax",@progbits
	.globl capture_local_car_extras
	.type capture_local_car_extras,@function
capture_local_car_extras:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov r14, qword ptr [rdi + 112]
	test r14, r14
	je .L14658b
	cmp byte ptr [rdi + 51], 0
	mov rbx, rdi
	je .L14658b
	or byte ptr [rbx + 168], 1
	mov rdi, r14
	mov byte ptr [rbx + 175], 1
	call get_entity_model_hash
	mov rdi, r14
	mov dword ptr [rbx + 192], eax
	call get_model_variation_index
	mov ecx, eax
	mov rdi, r14
	sar ecx, 31
	andn eax, ecx, eax
	mov byte ptr [rbx + 173], al
	mov rsi, qword ptr [rbx + 24]
	call get_ped_seat_in_vehicle
	lea rsi, [rbx + 240]
	mov rdi, r14
	mov byte ptr [rbx + 174], al
	call get_entity_world_position
	lea rdi, [r14 + 64]
	lea rsi, [r14 + 80]
	lea rdx, [r14 + 96]
	lea rcx, [rbx + 264]
	call convert_axes_to_quaternion
	and qword ptr [rbp - 80], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 64], ymm0
	vzeroupper
	call is_car_sync_enabled
	test eax, eax
	je .L146521
	lea r15, [rbp - 96]
	mov rdi, r14
	mov rsi, r15
	call get_entity_script_handle
	push 3
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_GET_ENTITY_VELOCITY
	mov rsi, r15
	call call_native_with_result
	jmp .L14652f
.L146521:
	mov eax, dword ptr [rbx + 108]
	mov dword ptr [rbp - 56], eax
	mov rax, qword ptr [rbx + 100]
	mov qword ptr [rbp - 64], rax
.L14652f:
	mov ecx, dword ptr [rbp - 56]
	lea rax, [rbx + 280]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbx + 288], ecx
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rbx + 280], rcx
	xor ecx, ecx
.L146550:
	cmp rcx, 3
	je .L146572
	vmovss xmm1, dword ptr [rax + 4*rcx]
	vsubss xmm2, xmm1, xmm1
	vcmpeqss xmm2, xmm2, xmm0
	vandps xmm1, xmm2, xmm1
	vmovss dword ptr [rax + 4*rcx], xmm1
	inc rcx
	jmp .L146550
.L146572:
	mov rdi, r14
	call get_current_weapon_hash
	test eax, eax
	je .L14658b
	mov byte ptr [rbx + 176], 1
	mov dword ptr [rbx + 180], eax
.L14658b:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size capture_local_car_extras, . - capture_local_car_extras
.endif

// Counts the listed entries, capped at 224, and stores the number.
.ifndef FROM_C_count_synced_vehicles
	.section .text.count_synced_vehicles,"ax",@progbits
	.globl count_synced_vehicles
	.type count_synced_vehicles,@function
count_synced_vehicles:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp qword ptr [rip + list_shared_vehicles_callback], 0
	je .L1465d2
	mov edi, 225584
	add rdi, qword ptr [rip + synced_vehicle_table]
	mov esi, 224
	mov ebx, 224
	call list_shared_vehicles
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	cmp eax, ebx
	cmovl ebx, eax
	jmp .L1465d4
.L1465d2:
	xor ebx, ebx
.L1465d4:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov dword ptr [rax + 232752], ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size count_synced_vehicles, . - count_synced_vehicles
.endif

// Returns the copy record of a vehicle if it is still the same one.
.ifndef FROM_C_find_car_copy_record
	.section .text.find_car_copy_record,"ax",@progbits
	.globl find_car_copy_record
	.type find_car_copy_record,@function
find_car_copy_record:
	test rdi, rdi
	je .L146610
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rsi, [rbp - 12]
	mov rbx, rdi
	call is_live_vehicle_pointer
	test eax, eax
	je .L146613
	mov esi, dword ptr [rbp - 12]
	mov rdi, rbx
	call search_car_copy_table
	jmp .L146615
.L146610:
	xor eax, eax
	ret
.L146613:
	xor eax, eax
.L146615:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_car_copy_record, . - find_car_copy_record
.endif

// Blows up or removes a car copy after its owner's car was destroyed.
.ifndef FROM_C_handle_copy_destroyed
	.section .text.handle_copy_destroyed,"ax",@progbits
	.globl handle_copy_destroyed
	.type handle_copy_destroyed,@function
handle_copy_destroyed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r13, rdx
	mov r12, rsi
	call find_car_copy_record
	test rax, rax
	je .L146729
	mov r15, rax
	lea r14, [rax + 8]
	xor ebx, ebx
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_DEAD
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L14672b
	mov qword ptr [rbp - 48], r14
	mov r14b, byte ptr [r12]
	test r14b, r14b
	jns .L14673c
	cmp r13, qword ptr [r15 + 24]
	jb .L14673c
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rax, qword ptr [rax + 19168]
	sub rax, r13
	cmp rax, 9999
	ja .L14673c
	cmp byte ptr [r15 + 37], 0
	lea r14, [r15 + 8]
	jne .L1466bc
	mov rdi, r14
	xor esi, esi
	call set_copy_invincible
	mov byte ptr [r15 + 37], 1
.L1466bc:
	cmp byte ptr [r15 + 38], 0
	jne .L14672b
	xor ebx, ebx
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_IN_WATER
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L14672b
	mov byte ptr [r15 + 38], 1
	lea rsi, [rbp - 96]
	vmovups xmm0, xmmword ptr [r15 + 8]
	vmovaps xmmword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rsi + 16], ymm0
	push 6
	pop rdx
	mov edi, NATIVE_EXPLODE_VEHICLE
	vzeroupper
	call call_native_no_result_buffer
	inc dword ptr [rip + online_vehicles_int_2cee78]
	lea rdi, [rip + aRvCopyBlewUpWi]
	xor eax, eax
	xor ebx, ebx
	call write_log_line
	jmp .L14672b
.L146729:
	xor ebx, ebx
.L14672b:
	mov eax, ebx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14673c:
	cmp byte ptr [r15 + 37], 0
	je .L146758
	push 1
	pop rsi
	lea rdi, [r15 + 8]
	call set_copy_invincible
	mov byte ptr [r15 + 37], 0
	mov r14b, byte ptr [r12]
.L146758:
	push 1
	pop rbx
	and r14b, 64
	mov r13d, r14d
	shr r13b, 6
	cmp r13b, byte ptr [r15 + 36]
	jne .L146773
	test r14b, r14b
	jne .L14672b
	jmp .L14678e
.L146773:
	xor esi, esi
	test r14b, r14b
	lea rdi, [r15 + 8]
	sete sil
	call set_copy_protection_flags
	mov byte ptr [r15 + 36], r13b
	test r14b, r14b
	jne .L1467d6
.L14678e:
	push 2
	pop rdx
	mov r14, qword ptr [rbp - 48]
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov rsi, r14
	call call_native_int
	test al, 1
	je .L14672b
	push 4
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_STOP_ENTITY_FIRE
	mov rsi, r14
	xor ecx, ecx
	xor r9d, r9d
	call call_native_int
	inc dword ptr [rip + online_vehicles_int_2cee7c]
	jmp .L14672b
.L1467d6:
	cmp byte ptr [r12 + 5], 7
	mov r14, qword ptr [rbp - 48]
	ja .L14672b
	mov rdi, r14
	xor esi, esi
	call set_copy_invincible
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_ENGINE_HEALTH
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 1
	pop rbx
	mov rdi, r14
	mov esi, ebx
	call set_copy_invincible
	jmp .L14672b
	.size handle_copy_destroyed, . - handle_copy_destroyed
.endif

// Applies lights, doors, windows and damage to a remote car.
.ifndef FROM_C_apply_vehicle_state
	.section .text.apply_vehicle_state,"ax",@progbits
	.globl apply_vehicle_state
	.type apply_vehicle_state,@function
apply_vehicle_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov rbx, rdx
	mov qword ptr [rbp - 64], rsi
	mov r13, rdi
	call is_vehicle_with_physics
	test eax, eax
	je .L146afb
	mov edi, 43824
	add rdi, qword ptr [rip + synced_vehicle_table]
	mov r15b, byte ptr [rbx + 1]
	mov rsi, r13
	xor edx, edx
	call find_keyed_table_entry
	mov r12, rax
	test rax, rax
	je .L14686e
	mov r14b, byte ptr [r12 + 30]
	test r14b, r14b
	jne .L1468c4
.L14686e:
	push 3
	pop rdx
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_IS_VEHICLE_A_CONVERTIBLE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r14, rax
	and r14b, 1
	inc r14b
	test r12, r12
	jne .L1468bf
	mov edi, 43824
	add rdi, qword ptr [rip + synced_vehicle_table]
	push 1
	pop rdx
	mov rsi, r13
	call find_keyed_table_entry
	test rax, rax
	je .L1468c4
	and dword ptr [rax + 24], 0
	mov r12, rax
	mov word ptr [rax + 28], 64250
.L1468bf:
	mov byte ptr [r12 + 30], r14b
.L1468c4:
	push 3
	pop r12
	cmp r14b, 2
	jne .L1468f6
	mov rdi, r13
	call has_vehicle_component
	test eax, eax
	je .L1468f6
	push 2
	pop rdx
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_GET_CONVERTIBLE_ROOF_STATE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r12, rax
.L1468f6:
	lea eax, [r12 - 1]
	and r15b, 64
	mov edi, 43824
	mov rsi, r13
	cmp eax, 2
	movzx ecx, r15b
	setb al
	shl al, 6
	cmp r12d, 3
	movzx r14d, al
	cmove r14d, ecx
	add rdi, qword ptr [rip + synced_vehicle_table]
	xor edx, edx
	call find_keyed_table_entry
	mov r15, rax
	add rax, 24
	lea rcx, [rip + data_273024]
	lea rdi, [rbp - 76]
	test r15, r15
	cmovne rcx, rax
	mov eax, dword ptr [rcx]
	mov dword ptr [rdi], eax
	movzx eax, word ptr [rcx + 4]
	mov word ptr [rdi + 4], ax
	mov al, byte ptr [rdi + 1]
	and al, -65
	or al, r14b
	mov byte ptr [rdi + 1], al
	push 6
	pop rdx
	mov rsi, rbx
	call memcmp
	test eax, eax
	je .L146afb
	mov qword ptr [rbp - 112], r15
	push 1
	pop rsi
	mov rdi, r13
	mov qword ptr [rbp - 120], r13
	call set_car_copy_frozen
	movzx eax, word ptr [rbp - 72]
	lea rdi, [rbp - 84]
	lea rsi, [rip + data_273024]
	mov word ptr [rbp - 44], ax
	mov eax, dword ptr [rbp - 76]
	mov dword ptr [rbp - 48], eax
	mov eax, dword ptr [rbx]
	movzx r12d, byte ptr [rbp - 47]
	mov dword ptr [rdi], eax
	and r12d, -65
	movzx eax, word ptr [rbx + 4]
	mov byte ptr [rbp - 47], r12b
	mov word ptr [rdi + 4], ax
	movzx r15d, byte ptr [rdi + 1]
	mov eax, r15d
	and al, -65
	mov byte ptr [rdi + 1], al
	push 6
	pop rdx
	call memcmp
	test eax, eax
	je .L146a24
.L1469cf:
	movzx r13d, byte ptr [rbp - 44]
	movzx eax, byte ptr [rbx + 4]
	lea ecx, [r13 + 8]
	cmp ecx, eax
	jbe .L146a20
	movzx esi, byte ptr [rbp - 43]
	movzx eax, byte ptr [rbx + 5]
	lea ecx, [rsi + 8]
	cmp ecx, eax
	jbe .L146a20
	andn eax, r15d, r12d
	jne .L146a20
	movzx r15d, byte ptr [rbp - 46]
	movzx eax, byte ptr [rbp - 82]
	andn eax, eax, r15d
	jne .L146a20
	movzx ecx, byte ptr [rbp - 45]
	movzx eax, byte ptr [rbp - 81]
	mov qword ptr [rbp - 104], r15
	xor r15d, r15d
	andn eax, eax, ecx
	je .L146c99
.L146a20:
	xor ecx, ecx
	jmp .L146a3d
.L146a24:
	lea rsi, [rip + data_273024]
	lea rdi, [rbp - 48]
	push 6
	pop rdx
	call memcmp
	mov cl, 1
	test eax, eax
	je .L1469cf
.L146a3d:
	mov r15d, ecx
	mov qword ptr [rbp - 96], 0
	push 2
	pop rdx
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_SET_VEHICLE_FIXED
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and dword ptr [rbp - 48], 0
	mov word ptr [rbp - 44], 64250
	mov sil, -6
	mov qword ptr [rbp - 104], 0
	xor r12d, r12d
	mov r13b, -6
.L146a7c:
	mov al, byte ptr [rbx + 1]
	and al, 64
	cmp r14b, al
	je .L146ab0
	test al, al
	mov eax, NATIVE_RAISE_CONVERTIBLE_ROOF
	mov edi, NATIVE_LOWER_CONVERTIBLE_ROOF
	cmove rdi, rax
	push 3
	pop rdx
	mov r14, rsi
	mov rsi, qword ptr [rbp - 64]
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rsi, r14
.L146ab0:
	test r15b, r15b
	je .L146b0a
.L146ab5:
	mov r14, qword ptr [rbp - 120]
	xor esi, esi
	mov rdi, r14
	call set_car_copy_frozen
	mov rax, qword ptr [rbp - 112]
	test rax, rax
	jne .L146ae8
	mov edi, 43824
	add rdi, qword ptr [rip + synced_vehicle_table]
	push 1
	pop rdx
	mov rsi, r14
	call find_keyed_table_entry
	test rax, rax
	je .L146af5
.L146ae8:
	movzx ecx, word ptr [rbx + 4]
	mov word ptr [rax + 28], cx
	mov ecx, dword ptr [rbx]
	mov dword ptr [rax + 24], ecx
.L146af5:
	inc dword ptr [rip + online_vehicles_int_2cee0c]
.L146afb:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L146b0a:
	movzx eax, byte ptr [rbx + 4]
	movzx ecx, r13b
	lea edx, [rax + 8]
	cmp edx, ecx
	ja .L146b49
	movzx eax, al
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_2405f0]
	vmovd ecx, xmm0
	push 3
	pop rdx
	mov r14, rsi
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_SET_VEHICLE_BODY_HEALTH
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rsi, r14
.L146b49:
	movzx eax, byte ptr [rbx + 5]
	movzx ecx, sil
	lea edx, [rax + 8]
	cmp edx, ecx
	ja .L146b93
	movzx eax, al
	vmovss xmm1, dword ptr [rip + int_2402c0]
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_2405f0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x64,0x94,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x57,0x95,0x0f,0x00
.endif
	vmovd ecx, xmm1
	push 3
	pop rdx
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_SET_VEHICLE_ENGINE_HEALTH
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L146b93:
	mov cl, byte ptr [rbp - 48]
	movzx r13d, byte ptr [rbp - 104]
	movzx r15d, byte ptr [rbp - 96]
	movzx eax, r12b
	xor r12d, r12d
	mov dword ptr [rbp - 68], eax
	mov byte ptr [rbp - 49], cl
.L146bad:
	cmp r12, 6
	je .L146ab5
	push 1
	pop rax
	shlx r14d, eax, r12d
	movzx eax, byte ptr [rbx + 1]
	bt eax, r12d
	jae .L146bde
	mov ecx, r14d
	and ecx, dword ptr [rbp - 68]
	jne .L146bde
	mov edi, NATIVE_SET_VEHICLE_DOOR_BROKEN
.L146bd6:
	mov rsi, qword ptr [rbp - 64]
	push 4
	jmp .L146c07
.L146bde:
	test r14d, eax
	jne .L146c16
	movzx eax, byte ptr [rbx]
	mov ecx, eax
	xor cl, byte ptr [rbp - 49]
	movzx ecx, cl
	and ecx, r14d
	je .L146c16
	test r14d, eax
	je .L146c8f
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_SET_VEHICLE_DOOR_OPEN
	push 5
.L146c07:
	pop rdx
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L146c16:
	test r14d, r13d
	jne .L146c5f
	movzx eax, byte ptr [rbx + 2]
	and eax, r14d
	je .L146c5f
	mov rax, qword ptr [rbp - 64]
	mov edi, NATIVE_SET_VEHICLE_TYRE_BURST
	lea rsi, [rbp - 160]
	vmovups xmm0, xmmword ptr [rax]
	vmovaps xmmword ptr [rbp - 160], xmm0
	mov qword ptr [rbp - 144], r12
	and qword ptr [rbp - 136], 0
	mov qword ptr [rbp - 128], 1148846080
	push 5
	pop rdx
	call call_native_no_result_buffer
.L146c5f:
	test r14d, r15d
	jne .L146c87
	movzx eax, byte ptr [rbx + 3]
	and r14d, eax
	je .L146c87
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_REMOVE_VEHICLE_WINDOW
	push 3
	pop rdx
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L146c87:
	inc r12
	jmp .L146bad
.L146c8f:
	mov edi, NATIVE_SET_VEHICLE_DOOR_SHUT
	jmp .L146bd6
.L146c99:
	mov qword ptr [rbp - 96], rcx
	jmp .L146a7c
	.size apply_vehicle_state, . - apply_vehicle_state
.endif

// Maps a plate code back to a digit, letter or space.
.ifndef FROM_C_decode_plate_character
	.section .text.decode_plate_character,"ax",@progbits
	.globl decode_plate_character
	.type decode_plate_character,@function
decode_plate_character:
	mov eax, edi
	lea ecx, [rax - 1]
	cmp ecx, 9
	ja .L146cca
	add eax, 47
	ret
.L146cca:
	lea ecx, [rax - 11]
	add al, 54
	cmp ecx, 26
	movsx ecx, al
	push 32
	pop rax
	cmovb eax, ecx
	ret
	.size decode_plate_character, . - decode_plate_character
.endif

// Centres the text within an eight-character plate.
.ifndef FROM_C_center_plate_text
	.section .text.center_plate_text,"ax",@progbits
	.globl center_plate_text
	.type center_plate_text,@function
center_plate_text:
	xor eax, eax
	push 8
	pop rcx
.L146ce1:
	cmp rax, 8
	je .L146cf4
	cmp byte ptr [rdi + rax], 32
	jne .L146cf2
	inc rax
	jmp .L146ce1
.L146cf2:
	mov ecx, eax
.L146cf4:
	movsxd rax, ecx
	push 8
	pop r8
.L146cfb:
	cmp r8, rax
	jbe .L146d0d
	cmp byte ptr [rdi + r8 - 1], 32
	jne .L146d10
	dec r8
	jmp .L146cfb
.L146d0d:
	mov r8d, ecx
.L146d10:
	mov eax, ecx
	sub eax, r8d
	add eax, 8
	push 2
	pop r9
	cdq
	idiv r9d
	add r8d, eax
	sub r8d, ecx
	sub ecx, eax
	cdqe
	movsxd rdx, ecx
	movsxd rcx, r8d
	add rdi, rdx
	xor edx, edx
.L146d35:
	cmp rdx, 8
	je .L146d55
	mov r8b, 32
	cmp rdx, rax
	jb .L146d4c
	cmp rdx, rcx
	jge .L146d4c
	mov r8b, byte ptr [rdi + rdx]
.L146d4c:
	mov byte ptr [rsi + rdx], r8b
	inc rdx
	jmp .L146d35
.L146d55:
	ret
	.size center_plate_text, . - center_plate_text
.endif

// Hashes eight plate characters to a number from 1 to 255.
.ifndef FROM_C_hash_plate_text
	.section .text.hash_plate_text,"ax",@progbits
	.globl hash_plate_text
	.type hash_plate_text,@function
hash_plate_text:
	xor eax, eax
	xor ecx, ecx
.L146d5a:
	cmp rcx, 8
	je .L146d6e
	imul edx, eax, 31
	movzx eax, byte ptr [rdi + rcx]
	inc rcx
	add eax, edx
	jmp .L146d5a
.L146d6e:
	mov ecx, 255
	xor edx, edx
	div ecx
	lea eax, [rdx + 1]
	ret
	.size hash_plate_text, . - hash_plate_text
.endif

// Searches 64 copy records by vehicle and generation.
.ifndef FROM_C_search_car_copy_table
	.section .text.search_car_copy_table,"ax",@progbits
	.globl search_car_copy_table
	.type search_car_copy_table,@function
search_car_copy_table:
	xor eax, eax
	test rdi, rdi
	je .L146dac
	lea rcx, [rip + car_copy_table]
	xor edx, edx
.L146d8b:
	cmp rdx, 2560
	je .L146dac
	cmp qword ptr [rdx + rcx], rdi
	jne .L146da0
	cmp dword ptr [rdx + rcx + 32], esi
	je .L146da6
.L146da0:
	add rdx, 40
	jmp .L146d8b
.L146da6:
	add rcx, rdx
	mov rax, rcx
.L146dac:
	ret
	.size search_car_copy_table, . - search_car_copy_table
.endif

// Toggles a physics property of a known car copy.
.ifndef FROM_C_set_car_copy_frozen
	.section .text.set_car_copy_frozen,"ax",@progbits
	.globl set_car_copy_frozen
	.type set_car_copy_frozen,@function
set_car_copy_frozen:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call find_car_copy_record
	test rax, rax
	je .L146dc5
	cmp byte ptr [rax + 37], 0
	je .L146dcc
.L146dc5:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L146dcc:
	add rax, 8
	xor ebx, 1
	mov rdi, rax
	mov esi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp set_copy_invincible
	.size set_car_copy_frozen, . - set_car_copy_frozen
.endif

// Resolves each mod token and notes which ones still need loading.
.ifndef FROM_C_check_vehicle_mods_loaded
	.section .text.check_vehicle_mods_loaded,"ax",@progbits
	.globl check_vehicle_mods_loaded
	.type check_vehicle_mods_loaded,@function
check_vehicle_mods_loaded:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	xor r12d, r12d
	lea r15, [rbp - 44]
.L146dfe:
	mov eax, dword ptr [rbx + 8]
	cmp r12, rax
	jae .L146e65
	mov edi, dword ptr [rbx + 4*r12 + 16]
	mov eax, edi
	and eax, 4294901760
	cmp eax, 4276944896
	jne .L146e2b
	mov r13, qword ptr [rip + synced_vehicle_table]
	and dword ptr [r13 + 4*r12 + 233556], 0
	jmp .L146e56
.L146e2b:
	mov rsi, r15
	call get_mod_hash_and_kind
	cmp dword ptr [rbp - 44], 0
	mov r13, qword ptr [rip + synced_vehicle_table]
	mov dword ptr [r13 + 4*r12 + 233556], eax
	je .L146e56
	mov rdi, r14
	mov esi, eax
	call is_protagonist_model_vehicle
	xor al, 1
	jmp .L146e58
.L146e56:
	xor eax, eax
.L146e58:
	mov byte ptr [r13 + r12 + 234356], al
	inc r12
	jmp .L146dfe
.L146e65:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size check_vehicle_mods_loaded, . - check_vehicle_mods_loaded
.endif

// Adds received mods to a remote car that does not have them yet.
.ifndef FROM_C_add_missing_vehicle_mods
	.section .text.add_missing_vehicle_mods,"ax",@progbits
	.globl add_missing_vehicle_mods
	.type add_missing_vehicle_mods,@function
add_missing_vehicle_mods:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 44], r8d
	mov r14, rcx
	mov r15d, edx
	mov r12, rsi
	mov qword ptr [rbp - 72], rdi
	call is_vehicle_mod_ready
	mov dword ptr [rbp - 60], r15d
	mov ebx, eax
	mov r15d, r15d
	xor r8d, r8d
	xor r13d, r13d
.L146eaa:
	test ebx, ebx
	je .L146ee4
	test r8d, r8d
	jne .L146ee4
	cmp r13, r15
	jae .L146ee4
	mov edi, dword ptr [r12 + 4*r13]
	call find_vehicle_model_info
	xor r8d, r8d
	test rax, rax
	je .L146edf
	test byte ptr [rax + 102], 8
	je .L146edf
	mov edi, dword ptr [r12 + 4*r13]
	lea rsi, [rbp - 64]
	call get_mod_hash_and_kind
	mov r8d, eax
.L146edf:
	inc r13
	jmp .L146eaa
.L146ee4:
	xor eax, eax
	xor ebx, ebx
	mov qword ptr [rbp - 56], r8
.L146eec:
	cmp rbx, r15
	je .L146f81
	mov edi, dword ptr [r12 + 4*rbx]
	lea rsi, [rbp - 64]
	mov r13, rax
	call get_mod_hash_and_kind
	mov r8, qword ptr [rbp - 56]
	test eax, eax
	mov rsi, qword ptr [rip + synced_vehicle_table]
	sete dl
	cmp eax, r8d
	sete cl
	xor edi, edi
	or cl, dl
	mov edx, dword ptr [r14 + 8]
.L146f23:
	cmp rdi, rdx
	jae .L146f3c
	test cl, 1
	jne .L146f3c
	cmp dword ptr [rsi + 4*rdi + 233556], eax
	sete cl
	inc rdi
	jmp .L146f23
.L146f3c:
	test cl, 1
	jne .L146f76
	cmp dword ptr [rbp - 44], 0
	mov rax, r13
	sete dl
	inc eax
	sete cl
	or cl, dl
	jne .L146f79
	mov ecx, dword ptr [r12 + 4*rbx]
	mov rsi, qword ptr [rbp - 72]
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov r13, rax
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r8, qword ptr [rbp - 56]
.L146f76:
	mov rax, r13
.L146f79:
	inc rbx
	jmp .L146eec
.L146f81:
	xor ebx, ebx
	xor r13d, r13d
.L146f86:
	mov ecx, dword ptr [r14 + 8]
	cmp r13, rcx
	jae .L147023
	mov ecx, dword ptr [rbp - 60]
	mov edx, ebx
	cmp ebx, ecx
	cmovbe ebx, ecx
.L146f9d:
	cmp rdx, r15
	jae .L146fb4
	mov ecx, dword ptr [r12 + 4*rdx]
	cmp ecx, dword ptr [r14 + 4*r13 + 16]
	jae .L146fb2
	inc rdx
	jmp .L146f9d
.L146fb2:
	mov ebx, edx
.L146fb4:
	mov rcx, qword ptr [rip + synced_vehicle_table]
	cmp byte ptr [rcx + r13 + 234356], 0
	je .L14701b
	test r8d, r8d
	je .L146fd5
	cmp dword ptr [rcx + 4*r13 + 233556], r8d
	je .L14701b
.L146fd5:
	cmp rdx, r15
	jae .L146fe7
	mov ecx, ebx
	mov ecx, dword ptr [r12 + 4*rcx]
	cmp ecx, dword ptr [r14 + 4*r13 + 16]
	je .L14701b
.L146fe7:
	inc eax
	cmp dword ptr [rbp - 44], 0
	je .L14701b
	test eax, eax
	je .L14701b
	mov ecx, dword ptr [r14 + 4*r13 + 16]
	mov rsi, qword ptr [rbp - 72]
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov qword ptr [rbp - 80], rax
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rax, qword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 56]
.L14701b:
	inc r13
	jmp .L146f86
.L147023:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_missing_vehicle_mods, . - add_missing_vehicle_mods
.endif

// Asks a boolean native about a vehicle before adding mods.
.ifndef FROM_C_is_vehicle_mod_ready
	.section .text.is_vehicle_mod_ready,"ax",@progbits
	.globl is_vehicle_mod_ready
	.type is_vehicle_mod_ready,@function
is_vehicle_mod_ready:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	push 2
	pop rdx
	mov edi, NATIVE_IS_VEHICLE_ATTACHED_TO_TRAILER
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and eax, 1
	pop rbp
	ret
	.size is_vehicle_mod_ready, . - is_vehicle_mod_ready
.endif

// Returns a mod record's hash and whether it is of kind 1.
.ifndef FROM_C_get_mod_hash_and_kind
	.section .text.get_mod_hash_and_kind,"ax",@progbits
	.globl get_mod_hash_and_kind
	.type get_mod_hash_and_kind,@function
get_mod_hash_and_kind:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_vehicle_model_info
	xor ecx, ecx
	test rax, rax
	je .L14706f
	cmp byte ptr [rax + 25], 1
	sete cl
.L14706f:
	mov dword ptr [rbx], ecx
	mov rdi, rax
	add rsp, 8
	pop rbx
	pop rbp
	jmp get_model_info_type_hash
	.size get_mod_hash_and_kind, . - get_mod_hash_and_kind
.endif

// Gives the local car copy velocity and controls toward the owner's pose.
.ifndef FROM_C_steer_remote_car
	.section .text.steer_remote_car,"ax",@progbits
	.globl steer_remote_car
	.type steer_remote_car,@function
steer_remote_car:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov rbx, rdi
	movzx edi, byte ptr [rdi]
	mov r14, r8
	mov r15, rcx
	mov qword ptr [rbp - 80], rdx
	mov r13, rsi
	call get_car_drive_state
	xor r12d, r12d
	test rax, rax
	je .L1472b8
	vmovss xmm1, dword ptr [rbx + 124]
	vmovss xmm0, dword ptr [rbx + 120]
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov ecx, dword ptr [rcx + 19168]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	cmp qword ptr [rax + 24], r15
	je .L147150
	mov qword ptr [rax + 24], r15
	and dword ptr [rax + 72], 0
	mov dword ptr [rbp - 44], ecx
	mov rcx, rax
	vmovss dword ptr [rbp - 56], xmm1
	mov qword ptr [rbp - 64], r14
	add rcx, 72
	mov qword ptr [rbp - 72], rcx
.L147100:
	lea rsi, [rbp - 104]
	mov rdi, r13
	call get_entity_coords_3d
	lea rsi, [rbp - 92]
	mov rdi, r15
	call get_entity_coords_3d
	movzx eax, byte ptr [rbx + 14]
	lea ecx, [rax - 1]
	add eax, -2
	cmp cl, -2
	push -1
	pop r14
	cmovb r14d, eax
	cmp byte ptr [rbx + 152], 0
	je .L147198
	xor eax, eax
	test byte ptr [rbx + 155], 1
	lea rcx, [rip + online_vehicles_data_243290]
	sete al
	vmovss xmm0, dword ptr [rcx + 4*rax]
	jmp .L1471a0
.L147150:
	mov rdx, rax
	mov eax, dword ptr [rax + 72]
	add rdx, 72
	test eax, eax
	je .L1472cd
	sub ecx, eax
	cmp ecx, 7999
	ja .L14717e
	vmovss xmm0, dword ptr [rip + int_23ff68]
	vucomiss xmm0, xmm1
	jae .L1472b4
.L14717e:
	cmp eax, 1
	je .L1472b8
	inc dword ptr [rip + online_vehicles_int_2ceee0]
	mov dword ptr [rdx], 1
	jmp .L1472b8
.L147198:
	vmovss xmm0, dword ptr [rip + int_240a0c]
.L1471a0:
	lea rdi, [rbp - 104]
	lea rsi, [rbp - 92]
	vmovss dword ptr [rbp - 48], xmm0
	call get_distance_for_copies
	mov rdi, r13
	vmovss dword ptr [rbp - 52], xmm0
	call get_network_object_if_entity
	mov rdi, r13
	mov r15, rax
	call can_task_remote_body
	vmovss xmm0, dword ptr [rip + int_23ff68]
	xor r12d, r12d
	vucomiss xmm0, dword ptr [rbp - 56]
	jb .L1472b8
	test r15, r15
	jne .L1472b8
	test eax, eax
	je .L1472b8
	vmovss xmm0, dword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [rbp - 52]
	jb .L1472b8
	cmp r14d, 13
	jg .L1472b8
	test r14d, r14d
	js .L147235
	xor r12d, r12d
	mov ecx, r14d
	push 3
	pop rdx
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_IS_VEHICLE_SEAT_FREE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L1472b8
.L147235:
	mov rax, qword ptr [rbp - 80]
	lea rsi, [rbp - 176]
	vmovups xmm0, xmmword ptr [rax]
	mov rax, qword ptr [rbp - 64]
	vmovups xmm1, xmmword ptr [rax]
	movsxd rax, r14d
	vmovaps xmmword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rbp - 52]
	vmovaps xmmword ptr [rsi + 16], xmm1
	or qword ptr [rsi + 32], -1
	mov qword ptr [rsi + 40], rax
	cmp byte ptr [rbx + 10], 2
	setae al
	vucomiss xmm0, dword ptr [rip + int_240a0c]
	seta cl
	or cl, al
	movzx eax, cl
	shl eax, 23
	add rax, 1065353216
	mov qword ptr [rsi + 48], rax
	mov qword ptr [rsi + 56], 1
	push 8
	pop rdx
	mov edi, NATIVE_TASK_ENTER_VEHICLE
	call call_native_no_result_buffer
	mov eax, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 72]
	cmp eax, 1
	adc eax, 0
	mov dword ptr [rcx], eax
	inc dword ptr [rip + online_vehicles_int_2ceedc]
.L1472b4:
	push 1
	pop r12
.L1472b8:
	mov eax, r12d
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1472cd:
	vmovss dword ptr [rbp - 56], xmm1
	mov qword ptr [rbp - 64], r14
	mov qword ptr [rbp - 72], rdx
	mov dword ptr [rbp - 44], ecx
	jmp .L147100
	.size steer_remote_car, . - steer_remote_car
.endif

// Finds, or creates, the driving state of a player id.
.ifndef FROM_C_get_car_drive_state
	.section .text.get_car_drive_state,"ax",@progbits
	.globl get_car_drive_state
	.type get_car_drive_state,@function
get_car_drive_state:
	lea rcx, [rip + remote_car_records]
	xor eax, eax
	xor edx, edx
.L1472ed:
	test dil, dil
	je .L14731c
	cmp rdx, 31
	ja .L14731c
	mov sil, byte ptr [rcx]
	cmp sil, dil
	je .L14733a
	test sil, sil
	mov esi, 0
	cmove rsi, rcx
	test rax, rax
	cmove rax, rsi
	inc rdx
	add rcx, 88
	jmp .L1472ed
.L14731c:
	test rax, rax
	je .L14733e
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rax], ymm0
	vmovups ymmword ptr [rax + 56], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	mov byte ptr [rax], dil
	vzeroupper
	ret
.L14733a:
	mov rax, rcx
	ret
.L14733e:
	xor eax, eax
	ret
	.size get_car_drive_state, . - get_car_drive_state
.endif

// Remembers when a condition was set and stays true for 700 ms.
.ifndef FROM_C_is_within_hold_window
	.section .text.is_within_hold_window,"ax",@progbits
	.globl is_within_hold_window
	.type is_within_hold_window,@function
is_within_hold_window:
	test edi, edi
	je .L1473bd
	inc edx
	mov eax, edx
	mov dword ptr [rsi], edx
	jmp .L1473c1
.L1473bd:
	mov eax, dword ptr [rsi]
	inc edx
.L1473c1:
	test eax, eax
	setne cl
	sub edx, eax
	cmp edx, 700
	setb al
	and al, cl
	movzx eax, al
	ret
	.size is_within_hold_window, . - is_within_hold_window
.endif

// Unsure: resolves a named vehicle property and reads its bit.
.ifndef FROM_C_read_vehicle_light_bit
	.section .text.read_vehicle_light_bit,"ax",@progbits
	.globl read_vehicle_light_bit
	.type read_vehicle_light_bit,@function
read_vehicle_light_bit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd r12, esi
	lea r13, [rip + remote_car_records]
	mov r14, rdi
	cmp word ptr [r13 + 2*r12 + 2824], 0
	push -1
	pop rbx
	je .L147446
.L147401:
	test r14, r14
	je .L147422
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L147422
	push 28
	pop rsi
	mov rdi, r14
	call get_entity_extension
	mov r14, rax
	jmp .L147425
.L147422:
	xor r14d, r14d
.L147425:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L147488
	mov al, byte ptr [r13 + 2*r12 + 2824]
	dec al
	shrx rbx, qword ptr [r14 + 32], rax
	and ebx, 1
	jmp .L147488
.L147446:
	mov r15, qword ptr [GAME_D056530]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L147488
	lea rax, [rip + online_vehicles_data_273030]
	mov esi, dword ptr [GAME_D056528]
	mov rdi, r15
	mov edx, dword ptr [rax + 4*r12]
	call find_name_index_in_table
	test eax, eax
	js .L147488
	inc eax
	mov word ptr [r13 + 2*r12 + 2824], ax
	jmp .L147401
.L147488:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_vehicle_light_bit, . - read_vehicle_light_bit
.endif

// Unsure: breaks a given number of intact pieces of a breakable part.
.ifndef FROM_C_shatter_more_glass_pieces
	.section .text.shatter_more_glass_pieces,"ax",@progbits
	.globl shatter_more_glass_pieces
	.type shatter_more_glass_pieces,@function
shatter_more_glass_pieces:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edx
	mov qword ptr [rbp - 48], rsi
	mov r15, rdi
	call find_breakable_glass_part
	test rax, rax
	je .L14ac9a
	mov r14, qword ptr [rax + 144]
	mov r12, rax
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	xor r13d, r13d
.L14ac4c:
	test ebx, ebx
	je .L14aca6
	mov eax, dword ptr [r12 + 140]
	cmp r13, rax
	jae .L14aca6
	cmp r13, 64
	jae .L14aca6
	cmp byte ptr [r14 + r13], 2
	jne .L14ac95
	mov rsi, qword ptr [rbp - 48]
	mov rdi, r15
	xor edx, edx
	mov ecx, r13d
	push -1
	pop r8
	mov eax, GAME_CODE_3E6ADB0
	call rax
	mov byte ptr [r14 + r13], 0
	dec ebx
	mov rax, qword ptr [rip + online_scale_table]
	inc dword ptr [rax + 680]
.L14ac95:
	inc r13
	jmp .L14ac4c
.L14ac9a:
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
.L14aca6:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
	.size shatter_more_glass_pieces, . - shatter_more_glass_pieces
.endif

// Unsure: marks a broken piece and breaks the part at the received point.
.ifndef FROM_C_apply_remote_glass_break
	.section .text.apply_remote_glass_break,"ax",@progbits
	.globl apply_remote_glass_break
	.type apply_remote_glass_break,@function
apply_remote_glass_break:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rsi
	mov rbx, rdi
	call find_breakable_glass_part
	mov ecx, dword ptr [r14 + 24]
	mov dword ptr [rbp - 28], ecx
	test rax, rax
	je .L14acfe
	cmp byte ptr [r14 + 16], 0
	je .L14acfe
	mov ecx, dword ptr [rax + 40]
	cmp ecx, dword ptr [rax + 140]
	jae .L14acfe
	mov rax, qword ptr [rax + 144]
	mov byte ptr [rax + rcx], 2
.L14acfe:
	mov esi, dword ptr [r14 + 20]
	xor r15d, r15d
	test esi, esi
	je .L14ad5f
	movzx eax, word ptr [r14 + 28]
	test ax, ax
	je .L14ad5f
	movzx eax, ax
	lea rdx, [rbp - 28]
	mov rdi, rbx
	xor ecx, ecx
	xor r15d, r15d
	vcvtsi2ss xmm0, xmm15, eax
	movzx eax, word ptr [r14 + 18]
	vdivss xmm1, xmm0, dword ptr [rip + int_23fc90]
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm2, xmm0, dword ptr [rip + int_240b20]
	mov eax, GAME_CODE_86A3CF0
	vxorps xmm0, xmm0, xmm0
	call rax
	test eax, eax
	je .L14ad5f
	mov rax, qword ptr [rip + online_scale_table]
	inc dword ptr [rax + 684]
	push 1
	pop r15
.L14ad5f:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_remote_glass_break, . - apply_remote_glass_break
.endif

// Unsure: binary searches a hash table and checks the entry's kind is 1.
.ifndef FROM_C_is_recipe_hash_kind_one
	.section .text.is_recipe_hash_kind_one,"ax",@progbits
	.globl is_recipe_hash_kind_one
	.type is_recipe_hash_kind_one,@function
is_recipe_hash_kind_one:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_DC27220
	call read_game_global_pointer
	mov edi, GAME_EA7DAC0
	mov r12, rax
	call read_game_global_pointer
	mov r14, rax
	xor r13d, r13d
	test r12, r12
	je .L14af6b
	mov r15, qword ptr [r12 + 24]
	jmp .L14af6e
.L14af6b:
	xor r15d, r15d
.L14af6e:
	mov rdi, r15
	call is_valid_pointer
	test ebx, ebx
	je .L14afb8
	test eax, eax
	je .L14afb8
	mov ecx, 0
	test r14, r14
	je .L14afba
	mov eax, dword ptr [r12 + 20]
	test eax, eax
	je .L14afb5
	xor ecx, ecx
	cmp byte ptr [r12 + 32], 1
	mov r13d, 0
	jne .L14afab
	cmp byte ptr [r12 + 33], 1
	setne r13b
.L14afab:
	cmp eax, 65536
	cmovb ecx, eax
	jmp .L14afba
.L14afb5:
	xor r13d, r13d
.L14afb8:
	xor ecx, ecx
.L14afba:
	xor eax, eax
	xor edx, edx
.L14afbe:
	cmp edx, ecx
	jae .L14b005
	lea esi, [rdx + rcx]
	shr esi
	test r13b, r13b
	cmove esi, edx
	mov edi, dword ptr [r15 + 4*rsi]
	test rdi, rdi
	je .L14afdd
	mov r8d, dword ptr [r14 + rdi + 28]
	jmp .L14afe0
.L14afdd:
	xor r8d, r8d
.L14afe0:
	cmp r8d, ebx
	je .L14aff8
	seta dil
	test r13b, dil
	jne .L14aff4
	inc esi
	mov edx, esi
	jmp .L14afbe
.L14aff4:
	mov ecx, esi
	jmp .L14afbe
.L14aff8:
	add edi, 25
	xor eax, eax
	cmp byte ptr [r14 + rdi], 1
	sete al
.L14b005:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_recipe_hash_kind_one, . - is_recipe_hash_kind_one
.endif

// Checks whether a record's chunk lists a given hash.
.ifndef FROM_C_has_synced_part_entry
	.section .text.has_synced_part_entry,"ax",@progbits
	.globl has_synced_part_entry
	.type has_synced_part_entry,@function
has_synced_part_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r14d, esi
	call find_synced_object
	test rax, rax
	je .L14c121
	movzx ecx, r14b
	imul rcx, rcx, 36
	cmp byte ptr [rax + rcx + 155], 0
	je .L14c121
	lea rdi, [rax + rcx + 152]
	movzx r15d, word ptr [rdi]
	test r15w, r15w
	je .L14c121
	xor esi, esi
	call get_part_data_block
	cmp r15w, 460
	mov ecx, 460
	cmovb ecx, r15d
	movzx ecx, cx
	jmp .L14c125
.L14c121:
	xor eax, eax
	xor ecx, ecx
.L14c125:
	xor edx, edx
	cmp r14b, 2
	setne dl
	lea esi, [4*rdx]
	shl edx, 4
	or rdx, 4
.L14c13c:
	mov rdi, rsi
	add rsi, rdx
	cmp rsi, rcx
	ja .L14c159
	cmp dword ptr [rax + rdi], ebx
	jne .L14c13c
	cmp r14b, 2
	je .L14c159
	cmp byte ptr [rax + rdi + 16], 1
	jne .L14c13c
.L14c159:
	xor eax, eax
	cmp rsi, rcx
	setbe al
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size has_synced_part_entry, . - has_synced_part_entry
.endif

// Unsure: takes a vehicle flag from the synced data, else asks the game.
.ifndef FROM_C_get_synced_siren_state
	.section .text.get_synced_siren_state,"ax",@progbits
	.globl get_synced_siren_state
	.type get_synced_siren_state,@function
get_synced_siren_state:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_synced_object
	test rax, rax
	je .L14c1a4
	cmp byte ptr [rax + 299], 0
	je .L14c1a4
	add rax, 296
	cmp word ptr [rax], 0
	je .L14c1a4
	mov rdi, rax
	xor esi, esi
	call get_part_data_block
	test byte ptr [rax + 1], 2
	jne .L14c1b2
.L14c1a4:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp is_ped_aiming_or_armed
.L14c1b2:
	push 1
	pop rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_synced_siren_state, . - get_synced_siren_state
.endif

// Fixes a copied car when its damage data changed, at most three times.
.ifndef FROM_C_repair_remote_vehicle
	.section .text.repair_remote_vehicle,"ax",@progbits
	.globl repair_remote_vehicle
	.type repair_remote_vehicle,@function
repair_remote_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12d, r8d
	mov r13, rcx
	mov ebx, edx
	mov r14, rsi
	mov dword ptr [rbp - 44], edi
	call find_vehicle_damage_record
	mov edi, ebx
	mov rsi, r13
	mov edx, r12d
	mov r15, rax
	call hash_damage_blob
	cmp eax, dword ptr [r15 + 20]
	jne .L14c206
	cmp dword ptr [r15 + 16], 2
	jbe .L14c20f
	push 1
	pop r12
	jmp .L14c2b0
.L14c206:
	mov dword ptr [r15 + 20], eax
	and dword ptr [r15 + 16], 0
.L14c20f:
	mov rax, qword ptr [rip + online_part_tables]
	xor r12d, r12d
	mov eax, dword ptr [rax + 8068]
	sub eax, dword ptr [r15 + 12]
	cmp eax, 1000
	jb .L14c2b0
	lea rbx, [rbp - 64]
	mov rdi, r14
	mov rsi, rbx
	call get_entity_script_handle
	push 1
	pop rsi
	mov rdi, r14
	call set_car_copy_frozen
	xor r12d, r12d
	push 2
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_FIXED
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, r14
	xor esi, esi
	call set_car_copy_frozen
	mov rax, qword ptr [rip + online_part_tables]
	mov edi, 43824
	mov rsi, r14
	xor edx, edx
	mov ecx, dword ptr [rax + 8068]
	mov dword ptr [r15 + 12], ecx
	inc dword ptr [r15 + 16]
	inc dword ptr [rax + 10676]
	add rdi, qword ptr [rip + synced_vehicle_table]
	call find_keyed_table_entry
	test rax, rax
	je .L14c2a7
	and byte ptr [rax + 24], -64
.L14c2a7:
	movzx edi, word ptr [rbp - 44]
	call remove_synced_object_by_id
.L14c2b0:
	mov eax, r12d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size repair_remote_vehicle, . - repair_remote_vehicle
.endif

// Resets the repair counter after a delay or when the data changed.
.ifndef FROM_C_update_repair_attempt_count
	.section .text.update_repair_attempt_count,"ax",@progbits
	.globl update_repair_attempt_count
	.type update_repair_attempt_count,@function
update_repair_attempt_count:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, r8d
	mov r15, rcx
	mov r12d, edx
	call find_vehicle_damage_record
	mov r13d, dword ptr [rax + 16]
	mov rbx, rax
	test r13d, r13d
	je .L14c31d
	mov rax, qword ptr [rip + online_part_tables]
	mov eax, dword ptr [rax + 8068]
	sub eax, dword ptr [rbx + 12]
	cmp eax, 6001
	jb .L14c31d
	mov eax, dword ptr [rbx + 20]
	movzx edi, r12b
	mov rsi, r15
	mov edx, r14d
	mov dword ptr [rbp - 44], eax
	call hash_damage_blob
	xor ecx, ecx
	cmp dword ptr [rbp - 44], eax
	je .L14c320
.L14c31d:
	mov ecx, r13d
.L14c320:
	mov dword ptr [rbx + 16], ecx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_repair_attempt_count, . - update_repair_attempt_count
.endif

// Unsure: calls a game function on a vehicle with fixed values and counts it.
.ifndef FROM_C_apply_vehicle_damage_event
	.section .text.apply_vehicle_damage_event,"ax",@progbits
	.globl apply_vehicle_damage_event
	.type apply_vehicle_damage_event,@function
apply_vehicle_damage_event:
	push rbp
	mov rbp, rsp
	vmovaps xmm1, xmmword ptr [rip + block_241970]
	vmovss xmm0, dword ptr [rip + int_240038]
	mov eax, GAME_CODE_3126350
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call rax
	mov rax, qword ptr [rip + online_part_tables]
	inc dword ptr [rax + 10668]
	pop rbp
	ret
	.size apply_vehicle_damage_event, . - apply_vehicle_damage_event
.endif

// Finds, or recycles, the damage record of a vehicle and part.
.ifndef FROM_C_find_vehicle_damage_record
	.section .text.find_vehicle_damage_record,"ax",@progbits
	.globl find_vehicle_damage_record
	.type find_vehicle_damage_record,@function
find_vehicle_damage_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea r12, [rbp - 44]
	mov r14, qword ptr [rip + online_part_tables]
	mov ebx, edi
	mov r13d, 5120
	mov r15, rsi
	mov rdi, rsi
	and dword ptr [r12], 0
	mov rsi, r12
	add r14, r13
	call is_live_vehicle_pointer
	mov r12d, dword ptr [r12]
.L14c39e:
	cmp r13, 7040
	je .L14c3fb
	mov rax, qword ptr [rip + online_part_tables]
	mov rdi, qword ptr [rax + r13]
	cmp rdi, r15
	jne .L14c3be
	cmp dword ptr [rax + r13 + 8], r12d
	je .L14c429
.L14c3be:
	test rdi, rdi
	je .L14c3ef
	xor esi, esi
	call is_live_vehicle_pointer
	test eax, eax
	je .L14c3e8
	cmp qword ptr [r14], 0
	je .L14c3f5
	mov rax, qword ptr [rip + online_part_tables]
	mov ecx, dword ptr [rax + r13 + 12]
	cmp ecx, dword ptr [r14 + 12]
	js .L14c3ef
	jmp .L14c3f5
.L14c3e8:
	mov rax, qword ptr [rip + online_part_tables]
.L14c3ef:
	add rax, r13
	mov r14, rax
.L14c3f5:
	add r13, 40
	jmp .L14c39e
.L14c3fb:
	vxorps xmm0, xmm0, xmm0
	mov ecx, 4294966296
	vmovups ymmword ptr [r14 + 8], ymm0
	mov qword ptr [r14], r15
	mov dword ptr [r14 + 8], r12d
	mov word ptr [r14 + 32], bx
	mov rax, qword ptr [rip + online_part_tables]
	add ecx, dword ptr [rax + 8068]
	mov dword ptr [r14 + 12], ecx
	jmp .L14c433
.L14c429:
	lea r14, [rax + r13]
	mov word ptr [rax + r13 + 32], bx
.L14c433:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size find_vehicle_damage_record, . - find_vehicle_damage_record
.endif

// Computes a hash over a block of damage data.
.ifndef FROM_C_hash_damage_blob
	.section .text.hash_damage_blob,"ax",@progbits
	.globl hash_damage_blob
	.type hash_damage_blob,@function
hash_damage_blob:
	lea eax, [rdx + 1]
	mov ecx, edx
	xor edx, edx
	xor eax, edi
.L14c451:
	imul eax, eax, 16777619
	cmp rcx, rdx
	je .L14c467
	movzx edi, byte ptr [rsi + rdx]
	inc rdx
	xor eax, edi
	jmp .L14c451
.L14c467:
	ret
	.size hash_damage_blob, . - hash_damage_blob
.endif

// Calls a native with a point and two strengths to dent a car.
.ifndef FROM_C_apply_vehicle_dent
	.section .text.apply_vehicle_dent,"ax",@progbits
	.globl apply_vehicle_dent
	.type apply_vehicle_dent,@function
apply_vehicle_dent:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	vmovups xmm1, xmmword ptr [rdi]
	lea rax, [rbp - 80]
	mov ecx, esi
	vmovaps xmmword ptr [rax], xmm1
	mov qword ptr [rax + 16], rcx
	vmovd ecx, xmm0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rax + 24], rcx
	vmovdqu ymmword ptr [rax + 32], ymm0
	and qword ptr [rax + 64], 0
	push 9
	pop rdx
	mov edi, GAME_4EF2F30
	mov rsi, rax
	vzeroupper
	call call_native_no_result_buffer
	mov rax, qword ptr [rip + online_part_tables]
	inc dword ptr [rax + 10660]
	add rsp, 80
	pop rbp
	ret
	.size apply_vehicle_dent, . - apply_vehicle_dent
.endif

// Picks a slot for a vehicle in a 160-entry table.
.ifndef FROM_C_find_vehicle_record_slot
	.section .text.find_vehicle_record_slot,"ax",@progbits
	.globl find_vehicle_record_slot
	.type find_vehicle_record_slot,@function
find_vehicle_record_slot:
	mov rcx, qword ptr [rip + online_part_cache]
	xor eax, eax
	xor edx, edx
	xor r8d, r8d
.L14c4cc:
	cmp rdx, 160
	je .L14c502
	mov r9, qword ptr [rcx]
	cmp r9, rsi
	je .L14c502
	test r9, r9
	je .L14c4ef
	cmp word ptr [rcx + 24], di
	cmove r8, rcx
	xor r9d, r9d
	jmp .L14c4f2
.L14c4ef:
	mov r9, rcx
.L14c4f2:
	test rax, rax
	cmove rax, r9
	inc rdx
	add rcx, 48
	jmp .L14c4cc
.L14c502:
	test r8, r8
	cmovne rax, r8
	cmp rdx, 160
	cmovb rax, rcx
	ret
	.size find_vehicle_record_slot, . - find_vehicle_record_slot
.endif

// Stores a vehicle's handle and id in the table.
.ifndef FROM_C_remember_vehicle_record
	.section .text.remember_vehicle_record,"ax",@progbits
	.globl remember_vehicle_record
	.type remember_vehicle_record,@function
remember_vehicle_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r15, rsi
	mov ebx, edi
	lea rsi, [rbp - 48]
	mov rdi, r15
	call get_entity_script_handle
	mov edi, ebx
	mov rsi, r15
	call find_vehicle_record_slot
	test rax, rax
	je .L14c581
	mov r14, rax
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 40]
	or rcx, rax
	je .L14c581
	mov rcx, qword ptr [r14]
	test rcx, rcx
	je .L14c56b
	cmp rcx, r15
	je .L14c56b
	mov rdi, r14
	call release_borrowed_vehicle_entry
	mov rax, qword ptr [rbp - 48]
.L14c56b:
	mov qword ptr [r14], r15
	mov qword ptr [r14 + 8], rax
	mov rax, qword ptr [rbp - 40]
	mov qword ptr [r14 + 16], rax
	mov word ptr [r14 + 24], bx
	jmp .L14c584
.L14c581:
	xor r14d, r14d
.L14c584:
	mov rax, r14
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size remember_vehicle_record, . - remember_vehicle_record
.endif

// Loops a car's parts through a game function once per car and logs it.
.ifndef FROM_C_turn_on_vehicle_lights
	.section .text.turn_on_vehicle_lights,"ax",@progbits
	.globl turn_on_vehicle_lights
	.type turn_on_vehicle_lights,@function
turn_on_vehicle_lights:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12d, esi
	mov r15, rdi
	call get_entity_from_handle
	mov r14, rax
	test rax, rax
	je .L14c5ca
	cmp byte ptr [r14 + 48], 2
	jne .L14c5ca
	push 28
	pop rsi
	mov rdi, r14
	call get_entity_extension
	mov rbx, rax
	jmp .L14c5cc
.L14c5ca:
	xor ebx, ebx
.L14c5cc:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L14c640
	cmp dword ptr [rbx + 108], 0
	jne .L14c640
	mov r13d, r12d
	lea r12, [rip + online_vehicles_data_2eba10]
	mov eax, dword ptr [r14 + 156]
	cmp eax, dword ptr [r12 + 4*r13]
	je .L14c640
	mov rdi, r15
	call is_vehicle_look_idle
	test eax, eax
	je .L14c640
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_A9CB50
	mov r15, r12
	call rax
	mov rdi, rax
	mov r12, rax
	call is_valid_pointer
	test eax, eax
	je .L14c64f
	mov eax, dword ptr [r12 + 772]
	mov qword ptr [rbp - 48], rax
	dec eax
	cmp eax, 1022
	ja .L14c657
	mov r12, qword ptr [r12 + 776]
	jmp .L14c65a
.L14c640:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14c64f:
	mov qword ptr [rbp - 48], 0
.L14c657:
	xor r12d, r12d
.L14c65a:
	mov eax, dword ptr [r14 + 156]
	mov rdi, r12
	mov dword ptr [r15 + 4*r13], eax
	call is_valid_pointer
	test eax, eax
	je .L14c6a2
	mov r15d, dword ptr [rbp - 48]
	xor r14d, r14d
.L14c678:
	cmp r15, r14
	je .L14c6a2
	mov r13, qword ptr [r12 + 8*r14]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L14c69d
	mov rdi, rbx
	mov rsi, r13
	push 1
	pop rdx
	mov eax, GAME_CODE_269B7E0
	call rax
.L14c69d:
	inc r14
	jmp .L14c678
.L14c6a2:
	mov esi, dword ptr [rbx + 108]
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [rip + aVehLightsUFrom]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size turn_on_vehicle_lights, . - turn_on_vehicle_lights
.endif
