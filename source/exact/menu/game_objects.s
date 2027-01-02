// The exact code of menu/game_objects.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Wraps a game update so that forced values survive it.
.ifndef FROM_C_hook_forced_values_reset
	.section .text.hook_forced_values_reset,"ax",@progbits
	.globl hook_forced_values_reset
	.type hook_forced_values_reset,@function
hook_forced_values_reset:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov esi, 3752
	mov rbx, rdi
	call reapply_forced_values
	test eax, eax
	je .Ladf7d
	xor r14d, r14d
	cmp byte ptr [rbx + 8945], 0
	mov edi, GAME_CODE_1B519B0
	mov rsi, rbx
	setne r14b
	xor edx, edx
	call run_update_with_values_restored
	or eax, r14d
	je .Lae05e
	mov edi, GAME_EB6F510
	call read_game_global_pointer
	mov r14, rax
	test rax, rax
	je .Ladf97
	cmp qword ptr [r14 + 8], rbx
	sete r12b
	jmp .Ladf9a
.Ladf7d:
	mov eax, GAME_CODE_1B519B0
	mov rdi, rbx
	xor esi, esi
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
.Ladf97:
	xor r12d, r12d
.Ladf9a:
	lea r15, [rip + forced_values_copy]
	mov edx, 8952
	mov rsi, rbx
	mov rdi, r15
	call memcpy
	mov dword ptr [rbp - 44], r12d
	test r12b, r12b
	je .Ladfbe
	xchg qword ptr [r14 + 8], r15
.Ladfbe:
	mov qword ptr [rbp - 56], r14
	lea r15, [rbx + 7144]
	xor r12d, r12d
	lea r14, [rip + data_284180]
.Ladfd3:
	cmp r12, 88
	je .Lae00e
	lea r13, [r14 + r12]
	mov rdi, rbx
	mov rsi, r13
	call is_display_setting_stale
	test eax, eax
	je .Lae008
	mov rdi, r15
	mov rsi, r13
	call read_byte_or_int_field
	lea rdi, [rbx + 2056]
	mov rsi, r13
	mov edx, eax
	call write_byte_or_int_field
.Lae008:
	add r12, 8
	jmp .Ladfd3
.Lae00e:
	mov eax, GAME_CODE_7375810
	mov rdi, rbx
	xor esi, esi
	xor r15d, r15d
	call rax
	lea r12, [rip + game_objects_data_2f7668]
.Lae024:
	cmp r15, 88
	je .Lae050
	lea r13, [r14 + r15]
	mov rdi, r12
	mov rsi, r13
	call read_byte_or_int_field
	lea rdi, [rbx + 2056]
	mov rsi, r13
	mov edx, eax
	call write_byte_or_int_field
	add r15, 8
	jmp .Lae024
.Lae050:
	cmp byte ptr [rbp - 44], 0
	je .Lae05e
	mov rax, qword ptr [rbp - 56]
	xchg qword ptr [rax + 8], rbx
.Lae05e:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hook_forced_values_reset, . - hook_forced_values_reset
.endif

// Writes forced values again where the game has put its own back.
.ifndef FROM_C_reapply_forced_values
	.section .text.reapply_forced_values,"ax",@progbits
	.globl reapply_forced_values
	.type reapply_forced_values,@function
reapply_forced_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, dword ptr [rip + forced_values_source]
	lea rcx, [rdi + 7144]
	mov r14, rdi
	xor r15d, r15d
	xor ebx, ebx
	mov qword ptr [rbp - 72], rdi
	mov qword ptr [rbp - 64], rcx
	mov dword ptr [rbp - 44], eax
	mov eax, esi
	add rax, rdi
	mov qword ptr [rbp - 56], rax
.Lae0a7:
	cmp rbx, 88
	je .Lae133
	lea rax, [rip + data_284180]
	mov rdi, r14
	lea r13, [rax + rbx]
	mov rsi, r13
	call is_display_setting_stale
	mov r12d, eax
	test eax, eax
	je .Lae127
	lea rax, [rip + data_284180]
	movzx edi, byte ptr [rbx + rax + 3]
	call is_display_option_on
	test eax, eax
	jne .Lae0ec
	cmp dword ptr [rbp - 44], 300
	ja .Lae127
.Lae0ec:
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r13
	call read_byte_or_int_field
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r13
	mov r14d, eax
	call read_byte_or_int_field
	cmp r14d, eax
	mov r14, qword ptr [rbp - 72]
	jne .Lae127
	lea rax, [rip + data_284180]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r13
	mov edx, dword ptr [rbx + rax + 4]
	call write_byte_or_int_field
.Lae127:
	or r15d, r12d
	add rbx, 8
	jmp .Lae0a7
.Lae133:
	mov eax, r15d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size reapply_forced_values, . - reapply_forced_values
.endif

// Runs a game function and then restores the forced values it overwrote.
.ifndef FROM_C_run_update_with_values_restored
	.section .text.run_update_with_values_restored,"ax",@progbits
	.globl run_update_with_values_restored
	.type run_update_with_values_restored,@function
run_update_with_values_restored:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r12, rsi
	mov r13, rdi
	lea rbx, [rsi + 7144]
	lea r14, [rip + data_284180]
	xor r15d, r15d
	mov dword ptr [rbp - 44], edx
.Lae170:
	cmp r15, 11
	je .Lae18f
	mov rdi, rbx
	mov rsi, r14
	call read_byte_or_int_field
	mov dword ptr [rbp + 4*r15 - 96], eax
	inc r15
	add r14, 8
	jmp .Lae170
.Lae18f:
	mov rdi, r12
	xor esi, esi
	mov byte ptr [r12 + 8945], 2
	xor r14d, r14d
	call r13
	mov ecx, dword ptr [rbp - 44]
	mov al, 2
	lock
	cmpxchg byte ptr [r12 + 8945], cl
	sete cl
	test al, al
	setne al
	or al, cl
	je .Lae1d0
.Lae1be:
	mov eax, r14d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lae1d0:
	lea r15, [rip + data_284180]
	xor r12d, r12d
	push 1
	pop r14
.Lae1de:
	cmp r12, 11
	je .Lae1be
	mov rdi, rbx
	mov rsi, r15
	call read_byte_or_int_field
	cmp eax, dword ptr [r15 + 4]
	jne .Lae205
	mov edx, dword ptr [rbp + 4*r12 - 96]
	mov rdi, rbx
	mov rsi, r15
	call write_byte_or_int_field
.Lae205:
	inc r12
	add r15, 8
	jmp .Lae1de
	.size run_update_with_values_restored, . - run_update_with_values_restored
.endif

// Second hook that keeps forced values across another game function.
.ifndef FROM_C_hook_forced_values_update
	.section .text.hook_forced_values_update,"ax",@progbits
	.globl hook_forced_values_update
	.type hook_forced_values_update,@function
hook_forced_values_update:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movzx r14d, byte ptr [rdi + 8945]
	mov esi, 5448
	mov rbx, rdi
	call reapply_forced_values
	mov edi, GAME_7377930
	mov rsi, rbx
	mov edx, r14d
	call run_update_with_values_restored
	test eax, eax
	je .Lae245
	mov byte ptr [rbx + 8945], 1
.Lae245:
	pop rbx
	pop r14
	pop rbp
	ret
	.size hook_forced_values_update, . - hook_forced_values_update
.endif

// Reads a scrambled game address and returns the pointer only if it looks valid.
.ifndef FROM_C_read_game_global_pointer
	.section .text.read_game_global_pointer,"ax",@progbits
	.globl read_game_global_pointer
	.type read_game_global_pointer,@function
read_game_global_pointer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	xor r14, qword ptr [rip + native_pointer_key]
	mov rbx, qword ptr [r14]
	mov rdi, rbx
	call is_valid_pointer
	test rbx, rbx
	je .Ldc82c
	test eax, eax
	jne .Ldc82c
	cmp r14, qword ptr [rip + game_objects_long_2d1160]
	jne .Ldc809
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + game_objects_int_2d1168]
	cmp eax, 301
	jb .Ldc82a
.Ldc809:
	mov qword ptr [rip + game_objects_long_2d1160], r14
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + game_objects_int_2d1168], eax
	push 6
	pop rdi
	mov rsi, rbx
	mov rdx, r14
	call log_bad_pointer_guard
.Ldc82a:
	xor ebx, ebx
.Ldc82c:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_game_global_pointer, . - read_game_global_pointer
.endif

// Returns an entity's animation object through its virtual call.
.ifndef FROM_C_get_ped_skeleton
	.section .text.get_ped_skeleton,"ax",@progbits
	.globl get_ped_skeleton
	.type get_ped_skeleton,@function
get_ped_skeleton:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .Ldc854
	mov rbx, rdi
	call is_ped_safe_to_use
	test eax, eax
	je .Ldc854
	test byte ptr [rbx + 176], 16
	jne .Ldc85d
.Ldc854:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Ldc85d:
	mov rax, qword ptr [rbx]
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp qword ptr [rax + 176]
	.size get_ped_skeleton, . - get_ped_skeleton
.endif

// Returns the ped in a given slot of the game's ped pool.
.ifndef FROM_C_get_ped_by_pool_index
	.section .text.get_ped_by_pool_index,"ax",@progbits
	.globl get_ped_by_pool_index
	.type get_ped_by_pool_index,@function
get_ped_by_pool_index:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_E0ECE80
	call read_game_global_pointer
	test rax, rax
	je .Ldc8af
	cmp ebx, dword ptr [rax + 12]
	jae .Ldc8af
	mov rcx, qword ptr [rax + 32]
	test rcx, rcx
	je .Ldc8af
	mov edx, ebx
	mov ecx, dword ptr [rcx + 4*rdx]
	not ecx
	test ecx, 131071
	jne .Ldc8af
	mov ecx, dword ptr [rax + 8]
	imul rcx, rdx
	add rcx, qword ptr [rax]
	jmp .Ldc8b1
.Ldc8af:
	xor ecx, ecx
.Ldc8b1:
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_by_pool_index, . - get_ped_by_pool_index
.endif

// Checks that a ped is complete and has an allowed model.
.ifndef FROM_C_is_ped_safe_to_use
	.section .text.is_ped_safe_to_use,"ax",@progbits
	.globl is_ped_safe_to_use
	.type is_ped_safe_to_use,@function
is_ped_safe_to_use:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor ebx, ebx
	cmp byte ptr [rdi + 48], 3
	jne .Ldc922
	mov r15d, dword ptr [rdi + 156]
	mov r14, qword ptr [rdi + 32]
	mov r12, rdi
	mov eax, GAME_CODE_4226D0
	mov edi, r15d
	call rax
	test rax, rax
	je .Ldc922
	mov rdi, qword ptr [r12 + 56]
	call is_valid_pointer
	test eax, eax
	je .Ldc922
	mov eax, GAME_CODE_897140
	mov edi, r15d
	call rax
	test rax, rax
	je .Ldc922
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Ldc922
	mov rdi, qword ptr [r14 + 96]
	call is_model_allowed
	mov ebx, eax
	xor ebx, 1
.Ldc922:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_ped_safe_to_use, . - is_ped_safe_to_use
.endif

// Rejects a model hash found on the list of forbidden models.
.ifndef FROM_C_is_model_allowed
	.section .text.is_model_allowed,"ax",@progbits
	.globl is_model_allowed
	.type is_model_allowed,@function
is_model_allowed:
	xor eax, eax
	cmp byte ptr [rip + game_objects_byte_2d1170], 0
	movabs rcx, 2887933432883602702
	mov edx, 0
	cmovne rdx, rcx
	jne .Ldc955
	mov rdx, rcx
	mov byte ptr [rip + game_objects_byte_2d1170], 1
.Ldc955:
	bt rdx, rdi
	jae .Ldc98a
	push 8
	pop rsi
	lea rdx, [rip + game_objects_data_265c10]
	push 1
	pop rcx
.Ldc968:
	lea r8, [rsi + 16]
	cmp r8, 152
	je .Ldc98a
	cmp rdi, qword ptr [rsi + rdx - 8]
	je .Ldc988
	mov r9d, dword ptr [rsi + rdx]
	mov rsi, r8
	cmp rdi, r9
	jne .Ldc968
.Ldc988:
	mov eax, ecx
.Ldc98a:
	ret
	.size is_model_allowed, . - is_model_allowed
.endif

// Builds an entity's rotation from its matrix axes.
.ifndef FROM_C_get_entity_rotation_quaternion
	.section .text.get_entity_rotation_quaternion,"ax",@progbits
	.globl get_entity_rotation_quaternion
	.type get_entity_rotation_quaternion,@function
get_entity_rotation_quaternion:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	vmovsd xmm0, qword ptr [rdi]
	mov rbx, rdi
	vinsertps xmm0, xmm0, dword ptr [rdi + 8], 40
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 32], xmm0
	vmovsd xmm0, qword ptr [rbx + 32]
	vinsertps xmm0, xmm0, dword ptr [rbx + 40], 40
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 32]
	add rsp, 24
	pop rbx
	pop rbp
	jmp make_quaternion_from_axes
	.size get_entity_rotation_quaternion, . - get_entity_rotation_quaternion
.endif

// Returns an entity's position vector.
.ifndef FROM_C_get_entity_position
	.section .text.get_entity_position,"ax",@progbits
	.globl get_entity_position
	.type get_entity_position,@function
get_entity_position:
	vmovd xmm1, dword ptr [rdi + 60]
	vmovsd xmm0, qword ptr [rdi + 48]
	vbroadcastss xmm2, dword ptr [rip + int_2409f8]
	vpmovsxwd xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
	vfmadd213ps xmm2, xmm1, xmm0
	vinsertps xmm0, xmm2, dword ptr [rdi + 56], 40
	ret
	.size get_entity_position, . - get_entity_position
.endif

// Returns the entity of a handle only if it differs from the one known.
.ifndef FROM_C_get_changed_entity_by_handle
	.section .text.get_changed_entity_by_handle,"ax",@progbits
	.globl get_changed_entity_by_handle
	.type get_changed_entity_by_handle,@function
get_changed_entity_by_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	and edi, 131071
	mov r15, rsi
	call get_ped_by_pool_index
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	cmp r14, r15
	je .Ldd8e6
	test ecx, ecx
	je .Ldd8e6
	xor eax, eax
	cmp dword ptr [r14 + 156], ebx
	cmove rax, r14
.Ldd8e6:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_changed_entity_by_handle, . - get_changed_entity_by_handle
.endif

// Unsure: reads one value from the object linked to an entity.
.ifndef FROM_C_get_skeleton_bone_data
	.section .text.get_skeleton_bone_data,"ax",@progbits
	.globl get_skeleton_bone_data
	.type get_skeleton_bone_data,@function
get_skeleton_bone_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 48]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Ldf2d1
	mov rax, qword ptr [rbx + 152]
	jmp .Ldf2d3
.Ldf2d1:
	xor eax, eax
.Ldf2d3:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_skeleton_bone_data, . - get_skeleton_bone_data
.endif

// Unsure: atomically sets or clears a game byte when a checked state allows it.
.ifndef FROM_C_toggle_game_state_byte
	.section .text.toggle_game_state_byte,"ax",@progbits
	.globl toggle_game_state_byte
	.type toggle_game_state_byte,@function
toggle_game_state_byte:
	mov r8d, dword ptr [rdx]
	mov r9d, esi
	test r8d, r8d
	setne al
	xor ecx, ecx
	or r9d, r8d
	je .Le0549
	test esi, esi
	je .Le0516
	cmp word ptr [GAME_E784C10], 0
	je .Le050f
	cmp word ptr [GAME_E784C18], 0
	je .Le050f
	cmp qword ptr [GAME_E7849A0], 0
	je .Le050f
	cmp qword ptr [GAME_E7849C0], 0
	je .Le050f
	mov ecx, dword ptr [GAME_E784CFC]
	cmp ecx, 66307
	jne .Le050f
	mov ecx, dword ptr [GAME_E784D3C]
	mov esi, dword ptr [GAME_E784CFC]
	dec esi
	cmp ecx, esi
	jne .Le050f
	cmp dword ptr [GAME_E784D00], 0
	jne .Le050f
	cmp dword ptr [GAME_E784D40], 0
	jne .Le050f
	cmp dword ptr [GAME_E784D04], 0
	jne .Le050f
	cmp dword ptr [GAME_E784D44], 0
	jne .Le050f
	mov ecx, dword ptr [GAME_E784D08]
	cmp ecx, 257
	jne .Le050f
	mov ecx, dword ptr [GAME_E784D48]
	cmp ecx, 257
	sete cl
	jmp .Le0511
.Le050f:
	xor ecx, ecx
.Le0511:
	movzx esi, cl
	jmp .Le051a
.Le0516:
	xor ecx, ecx
	xor esi, esi
.Le051a:
	shl al, 2
	cmp esi, r8d
	jne .Le0531
	mov dil, byte ptr [rdi]
	xor esi, esi
	mov ecx, r8d
	cmp dil, al
	jne .Le0545
	jmp .Le0549
.Le0531:
	lea esi, [4*rcx]
	lock
	cmpxchg byte ptr [rdi], sil
	sete al
	and al, cl
	movzx esi, al
.Le0545:
	mov ecx, esi
	mov dword ptr [rdx], esi
.Le0549:
	mov eax, ecx
	ret
	.size toggle_game_state_byte, . - toggle_game_state_byte
.endif

// Unsure: writes a game byte when the menu has that permission.
.ifndef FROM_C_write_game_flag_byte
	.section .text.write_game_flag_byte,"ax",@progbits
	.globl write_game_flag_byte
	.type write_game_flag_byte,@function
write_game_flag_byte:
	cmp byte ptr [rip + byte_2ce8bd], 0
	je .Le0b47
	xchg byte ptr [GAME_B3D1C80], dil
	cmp byte ptr [rip + byte_2ce8bd], 0
	je .Le0b48
.Le0b47:
	ret
.Le0b48:
	mov al, byte ptr [rip + byte_2ce8bc]
	mov byte ptr [GAME_B3D1C80], al
	ret
	.size write_game_flag_byte, . - write_game_flag_byte
.endif

// Unsure: returns the arrays and counts of a game pool, at most 64.
.ifndef FROM_C_get_game_pool_arrays
	.section .text.get_game_pool_arrays,"ax",@progbits
	.globl get_game_pool_arrays
	.type get_game_pool_arrays,@function
get_game_pool_arrays:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rdi
	mov edi, GAME_C56B2C8
	mov qword ptr [rbp - 48], rcx
	mov r12, rdx
	mov r14, rsi
	call read_game_global_pointer
	mov r15, rax
	test rax, rax
	je .Le0b8c
	mov rdi, qword ptr [r15]
	mov rbx, qword ptr [r15 + 32]
	jmp .Le0b90
.Le0b8c:
	xor edi, edi
	xor ebx, ebx
.Le0b90:
	mov qword ptr [r13], rdi
	mov qword ptr [r12], rbx
	call is_valid_pointer
	test eax, eax
	je .Le0bc6
	test rbx, rbx
	je .Le0bc6
	mov eax, dword ptr [r15 + 8]
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r14], eax
	mov eax, dword ptr [r15 + 40]
	mov dword ptr [rcx], eax
	mov ecx, dword ptr [r15 + 12]
	cmp ecx, 64
	push 64
	pop rax
	cmovb eax, ecx
	jmp .Le0bc8
.Le0bc6:
	xor eax, eax
.Le0bc8:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_game_pool_arrays, . - get_game_pool_arrays
.endif

// Turns a script handle into the entity pointer.
.ifndef FROM_C_get_entity_from_handle
	.section .text.get_entity_from_handle,"ax",@progbits
	.globl get_entity_from_handle
	.type get_entity_from_handle,@function
get_entity_from_handle:
	cmp qword ptr [rdi], 0
	jne .Le0cae
	cmp qword ptr [rdi + 8], 0
	je .Le0cb5
.Le0cae:
	mov eax, GAME_CODE_ACCC70
	jmp rax
.Le0cb5:
	xor eax, eax
	ret
	.size get_entity_from_handle, . - get_entity_from_handle
.endif

// Returns an entity's full position with height.
.ifndef FROM_C_get_entity_coords_3d
	.section .text.get_entity_coords_3d,"ax",@progbits
	.globl get_entity_coords_3d
	.type get_entity_coords_3d,@function
get_entity_coords_3d:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r14 + 120]
	vmovss dword ptr [rbx + 8], xmm0
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_entity_coords_3d, . - get_entity_coords_3d
.endif

// Tells whether an entity is within a squared distance of a point.
.ifndef FROM_C_is_entity_within_range
	.section .text.is_entity_within_range,"ax",@progbits
	.globl is_entity_within_range
	.type is_entity_within_range,@function
is_entity_within_range:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea r14, [rbp - 32]
	mov rbx, rsi
	vmovss dword ptr [rbp - 20], xmm0
	mov rsi, r14
	call get_entity_coords_3d
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r14]
	vmovss xmm2, dword ptr [r14 + 8]
	xor eax, eax
	vsubss xmm1, xmm1, dword ptr [rbx + 4]
	vsubss xmm0, xmm0, dword ptr [rbx]
	vsubss xmm2, xmm2, dword ptr [rbx + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 20]
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm0, xmm1
	setae al
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_entity_within_range, . - is_entity_within_range
.endif

// Unsure: tests whether three flag bits of an entity equal 3.
.ifndef FROM_C_is_entity_type_state_three
	.section .text.is_entity_type_state_three,"ax",@progbits
	.globl is_entity_type_state_three
	.type is_entity_type_state_three,@function
is_entity_type_state_three:
	mov ecx, 3670016
	and ecx, dword ptr [rdi + 232]
	xor eax, eax
	cmp ecx, 1572864
	sete al
	ret
	.size is_entity_type_state_three, . - is_entity_type_state_three
.endif

// Computes an entity's world X and Y from sector and offset.
.ifndef FROM_C_get_entity_coords_2d
	.section .text.get_entity_coords_2d,"ax",@progbits
	.globl get_entity_coords_2d
	.type get_entity_coords_2d,@function
get_entity_coords_2d:
	movsx eax, word ptr [rdi + 124]
	vmovss xmm1, dword ptr [rip + int_2409f8]
	vcvtsi2ss xmm0, xmm15, eax
	vfmadd213ss xmm0, xmm1, dword ptr [rdi + 112]
	vmovss dword ptr [rsi], xmm0
	movsx eax, word ptr [rdi + 126]
	vcvtsi2ss xmm0, xmm15, eax
	vfmadd213ss xmm0, xmm1, dword ptr [rdi + 116]
	vmovss dword ptr [rsi + 4], xmm0
	ret
	.size get_entity_coords_2d, . - get_entity_coords_2d
.endif

// Verifies a pointer belongs to a pool and returns its handle.
.ifndef FROM_C_get_pool_handle_of_pointer
	.section .text.get_pool_handle_of_pointer,"ax",@progbits
	.globl get_pool_handle_of_pointer
	.type get_pool_handle_of_pointer,@function
get_pool_handle_of_pointer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdx
	mov r14, rsi
	call read_game_global_pointer
	test rax, rax
	mov rcx, rax
	sete dl
	test r14, r14
	sete sil
	xor eax, eax
	or sil, dl
	jne .Le1cdf
	mov rsi, qword ptr [rcx]
	test rsi, rsi
	je .Le1cdf
	mov rdi, qword ptr [rcx + 32]
	test rdi, rdi
	je .Le1cdf
	mov edx, dword ptr [rcx + 8]
	sub r14, rsi
	setae sil
	test edx, edx
	setne r8b
	and r8b, sil
	cmp r8b, 1
	jne .Le1cdf
	mov esi, edx
	mov rax, r14
	xor edx, edx
	div rsi
	mov rsi, rax
	xor eax, eax
	test rdx, rdx
	jne .Le1cdf
	mov ecx, dword ptr [rcx + 12]
	cmp rsi, rcx
	jae .Le1cdf
	mov ecx, dword ptr [rdi + 4*rsi]
	mov edx, ecx
	not edx
	test edx, 131071
	jne .Le1cdf
	push 1
	pop rax
	test rbx, rbx
	je .Le1cdf
	mov dword ptr [rbx], ecx
.Le1cdf:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_pool_handle_of_pointer, . - get_pool_handle_of_pointer
.endif

// Gets the script handle of an entity pointer.
.ifndef FROM_C_get_entity_script_handle
	.section .text.get_entity_script_handle,"ax",@progbits
	.globl get_entity_script_handle
	.type get_entity_script_handle,@function
get_entity_script_handle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rsi], xmm0
	test rdi, rdi
	je .Le1d61
	cmp qword ptr [rdi + 32], 0
	mov r14, rdi
	je .Le1d61
	mov eax, GAME_CODE_C962F0
	mov rdi, r14
	xor edx, edx
	mov rbx, rsi
	call rax
	cmp qword ptr [rbx], 0
	jne .Le1d61
	cmp qword ptr [rbx + 8], 0
	je .Le1d66
.Le1d61:
	pop rbx
	pop r14
	pop rbp
	ret
.Le1d66:
	call has_free_script_handle_slots
	test eax, eax
	je .Le1d61
	push 2
	pop rdx
	mov eax, GAME_CODE_C962F0
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp rax
	.size get_entity_script_handle, . - get_entity_script_handle
.endif

// Checks that both game handle pools still have room.
.ifndef FROM_C_has_free_script_handle_slots
	.section .text.has_free_script_handle_slots,"ax",@progbits
	.globl has_free_script_handle_slots
	.type has_free_script_handle_slots,@function
has_free_script_handle_slots:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, GAME_EB58108
	call read_game_global_pointer
	mov edi, GAME_EA3A6C0
	mov rbx, rax
	call read_game_global_pointer
	test rbx, rbx
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	xor ecx, ecx
	cmp dl, 1
	jne .Le1dcf
	mov esi, dword ptr [rbx + 16]
	mov edx, 512
	add esi, edx
	cmp esi, dword ptr [rbx + 12]
	jae .Le1dcf
	add edx, dword ptr [rax + 16]
	xor ecx, ecx
	cmp edx, dword ptr [rax + 12]
	setb cl
.Le1dcf:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size has_free_script_handle_slots, . - has_free_script_handle_slots
.endif

// Returns the model hash of an entity.
.ifndef FROM_C_get_entity_model_hash
	.section .text.get_entity_model_hash,"ax",@progbits
	.globl get_entity_model_hash
	.type get_entity_model_hash,@function
get_entity_model_hash:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 32]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Le24fc
	mov rax, qword ptr [rbx + 96]
	jmp .Le24fe
.Le24fc:
	xor eax, eax
.Le24fe:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entity_model_hash, . - get_entity_model_hash
.endif

// Returns the speed of an entity.
.ifndef FROM_C_get_entity_speed
	.section .text.get_entity_speed,"ax",@progbits
	.globl get_entity_speed
	.type get_entity_speed,@function
get_entity_speed:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 64], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .Le26d0
	lea rsi, [rbp - 32]
	push 2
	pop rdx
	lea rbx, [rbp - 64]
	mov edi, NATIVE_GET_ENTITY_SPEED
	mov rcx, rbx
	call call_native_guarded
	vmovss xmm0, dword ptr [rbx]
	jmp .Le26d4
.Le26d0:
	vxorps xmm0, xmm0, xmm0
.Le26d4:
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size get_entity_speed, . - get_entity_speed
.endif

// Finds and validates the physics record of an entity.
.ifndef FROM_C_find_entity_physics_record
	.section .text.find_entity_physics_record,"ax",@progbits
	.globl find_entity_physics_record
	.type find_entity_physics_record,@function
find_entity_physics_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, rdi
	mov eax, GAME_CODE_18563B0
	mov edi, esi
	mov r14d, esi
	call rax
	mov rbx, rax
	mov eax, GAME_CODE_4113B0
	mov edi, r14d
	call rax
	mov rdi, rbx
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .Le4366
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le4366
	mov rax, qword ptr [rbx + 8]
	and rax, -16
	cmp rax, r15
	jne .Le4366
	mov rcx, qword ptr [r14 + 8]
	and rcx, -16
	cmp rcx, rax
	jne .Le4366
	vmovss xmm0, dword ptr [rbx + 60]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	ja .Le4366
	mov r12, qword ptr [r14 + 2128]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Le4366
	cmp r12, qword ptr [r15 + 56]
	je .Le4374
.Le4366:
	xor ebx, ebx
.Le4368:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le4374:
.if GAME_VERSION == 1002
	mov rdi, qword ptr [r14 + 2320]
.else
	mov rdi, qword ptr [r14 + 2328]
.endif
	call is_valid_pointer
	test eax, eax
	je .Le4366
.if GAME_VERSION == 1002
	mov rdi, qword ptr [r14 + 2328]
.else
	mov rdi, qword ptr [r14 + 2336]
.endif
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmove rbx, rcx
	jmp .Le4368
	.size find_entity_physics_record, . - find_entity_physics_record
.endif

// Shortcut that casts a ray with default output.
.ifndef FROM_C_cast_ray
	.section .text.cast_ray,"ax",@progbits
	.globl cast_ray
	.type cast_ray,@function
cast_ray:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	call run_shape_test_ray
	add rsp, 16
	pop rbp
	ret
	.size cast_ray, . - cast_ray
.endif

// Asks the game for the ground height under a point.
.ifndef FROM_C_get_ground_height_at
	.section .text.get_ground_height_at,"ax",@progbits
	.globl get_ground_height_at
	.type get_ground_height_at,@function
get_ground_height_at:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	lea rsi, [rbp - 80]
	vxorps xmm3, xmm3, xmm3
	lea rbx, [rbp - 48]
	vmovss dword ptr [rsi], xmm0
	vmovss dword ptr [rsi + 4], xmm1
	vmovss dword ptr [rsi + 8], xmm2
	and dword ptr [rsi + 12], 0
	mov qword ptr [rsi + 16], 1
	vmovups ymmword ptr [rbx], ymm3
	mov qword ptr [rsi + 24], rdi
	push 4
	pop rdx
	mov edi, NATIVE_TEST_VERTICAL_PROBE_AGAINST_ALL_WATER
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbx]
	add rsp, 72
	pop rbx
	pop rbp
	ret
	.size get_ground_height_at, . - get_ground_height_at
.endif

// Casts a ray and returns hit point, normal and what was hit.
.ifndef FROM_C_run_shape_test_ray
	.section .text.run_shape_test_ray,"ax",@progbits
	.globl run_shape_test_ray
	.type run_shape_test_ray,@function
run_shape_test_ray:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 304
	vxorps xmm0, xmm0, xmm0
	mov r12, qword ptr [rbp + 16]
	movzx eax, dx
	mov rbx, r9
	mov r14, r8
	shr edx, 16
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 288], ymm0
	vmovss xmm0, dword ptr [rdi + 8]
	vmovsd xmm1, qword ptr [rdi]
	vmovsd qword ptr [rbp - 112], xmm1
	vmovss dword ptr [rbp - 104], xmm0
	and dword ptr [rbp - 100], 0
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm1, qword ptr [rsi]
	vmovsd qword ptr [rbp - 96], xmm1
	vmovss dword ptr [rbp - 88], xmm0
	and dword ptr [rbp - 84], 0
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 56], rdx
	test rcx, rcx
	je .Le453f
	vmovups xmm0, xmmword ptr [rcx]
	vmovups xmmword ptr [rbp - 72], xmm0
.Le453f:
	lea rsi, [rbp - 112]
	push 8
	pop rdx
	lea r15, [rbp - 288]
	mov edi, NATIVE_START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	lea rax, [rbp - 36]
	mov r9, qword ptr [r15]
	vxorps xmm1, xmm1, xmm1
	lea rdi, [rbp - 256]
	vxorps xmm0, xmm0, xmm0
	lea r8, [rbp - 128]
	lea rcx, [rbp - 192]
	lea rdx, [rbp - 160]
	lea rsi, [rbp - 336]
	and dword ptr [rax], 0
	test r12, r12
	vmovaps xmmword ptr [r8], xmm0
	vmovups ymmword ptr [rdi], ymm1
	vmovups ymmword ptr [rcx], ymm1
	vmovups ymmword ptr [rdx], ymm1
	cmove r8, rdi
	cmove rdi, r12
	mov qword ptr [rsi], r9
	mov qword ptr [rsi + 8], rax
	mov qword ptr [rsi + 16], rcx
	mov qword ptr [rsi + 24], rdx
	mov qword ptr [rsi + 32], r8
	mov qword ptr [rsi + 40], rdi
	lea rcx, [rbp - 224]
	mov eax, NATIVE_GET_SHAPE_TEST_RESULT
	mov edi, NATIVE_GET_SHAPE_TEST_RESULT_INCLUDING_MATERIAL
	vmovups ymmword ptr [rcx], ymm1
	cmove rdi, rax
	push 6
	pop rdx
	vzeroupper
	call call_native_guarded
	test r12, r12
	je .Le45f2
	mov eax, dword ptr [rbp - 128]
	mov dword ptr [r12], eax
.Le45f2:
	test r14, r14
	je .Le4612
	vmovsd xmm0, qword ptr [rbp - 192]
	vmovsd qword ptr [r14], xmm0
	vmovss xmm0, dword ptr [rbp - 184]
	vmovss dword ptr [r14 + 8], xmm0
.Le4612:
	vmovsd xmm0, qword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rbp - 152]
	vmovsd qword ptr [rip + raycast_hit_position_xy], xmm0
	vmovss dword ptr [rip + raycast_hit_position_z], xmm1
	test rbx, rbx
	je .Le4643
	vmovaps xmm0, xmmword ptr [rbp - 256]
	vmovups xmmword ptr [rbx], xmm0
.Le4643:
	cmp dword ptr [rbp - 224], 2
	sete al
	cmp dword ptr [rbp - 36], 0
	setne cl
	and cl, al
	movzx eax, cl
	add rsp, 304
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size run_shape_test_ray, . - run_shape_test_ray
.endif

// Returns the data block of a given type that belongs to an entity.
.ifndef FROM_C_get_entity_extension
	.section .text.get_entity_extension,"ax",@progbits
	.globl get_entity_extension
	.type get_entity_extension,@function
get_entity_extension:
	mov eax, dword ptr [rdi + 156]
	mov rdx, qword ptr [GAME_E0DBC80]
	mov rcx, qword ptr [GAME_E0DBC90]
	mov edi, dword ptr [GAME_E0DBC74]
	mov r8d, eax
	and r8d, 4063232
	cmp r8d, 262144
	sete r8b
	test rdx, rdx
	setne r9b
	test rcx, rcx
	setne r10b
	and r10b, r9b
	and r10b, r8b
	cmp esi, edi
	setb r8b
	and r8b, r10b
	cmp r8b, 1
	jne .Le48e7
	and eax, 131071
	imul eax, edi
	add eax, esi
	movzx eax, word ptr [rdx + 2*rax]
	cmp rax, 65535
	je .Le48e7
	add esi, esi
	imul rax, qword ptr [rcx + 8*rsi + 8]
	add rax, qword ptr [rcx + 8*rsi]
	ret
.Le48e7:
	xor eax, eax
	ret
	.size get_entity_extension, . - get_entity_extension
.endif

// Computes a bone's position from the skeleton matrix.
.ifndef FROM_C_get_bone_world_position
	.section .text.get_bone_world_position,"ax",@progbits
	.globl get_bone_world_position
	.type get_bone_world_position,@function
get_bone_world_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rax, qword ptr [rdi + 8]
	mov rbx, rdx
	mov r15d, esi
	mov r12, qword ptr [rax + 400]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Le74ad
	mov r14, qword ptr [r12]
	jmp .Le74b0
.Le74ad:
	xor r14d, r14d
.Le74b0:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le75ac
	xor eax, eax
	test r15d, r15d
	js .Le75ae
	mov ecx, dword ptr [r12 + 472]
	test ecx, ecx
	je .Le75ae
	cmp r15d, dword ptr [r12 + 464]
	jge .Le75ac
	movsxd rax, ecx
	mov edx, r15d
	imul rax, rax, 96
	add rax, r14
	movsx edx, word ptr [rax + 2*rdx + 48]
	xor eax, eax
	test edx, edx
	js .Le75ae
	cmp ecx, edx
	jle .Le75ae
	add ecx, edx
	imul eax, ecx, 48
	add eax, 48
	lea rax, [r14 + rax + 16]
	vmovss xmm3, dword ptr [rax - 12]
	vmovss xmm4, dword ptr [rax + 8]
	vmovss xmm0, dword ptr [rax - 8]
	vmovss xmm1, dword ptr [rax + 4]
	vmovss xmm2, dword ptr [rax - 16]
	vmovss xmm6, dword ptr [rax]
	vmulss xmm5, xmm3, xmm4
	vmulss xmm7, xmm0, xmm6
	vfmsub231ss xmm5, xmm0, xmm1
	vmulss xmm1, xmm2, xmm1
	vfmsub231ss xmm7, xmm2, xmm4
	vfmsub231ss xmm1, xmm3, xmm6
	vaddss xmm5, xmm5, xmm5
	vfmadd231ss xmm6, xmm5, dword ptr [rax - 4]
	vaddss xmm4, xmm7, xmm7
	vaddss xmm1, xmm1, xmm1
	vfmadd231ss xmm6, xmm4, xmm0
	vfnmadd231ss xmm6, xmm1, xmm3
	vmovss dword ptr [rbx], xmm6
	vmovss xmm0, dword ptr [rax - 4]
	vfmadd213ss xmm0, xmm4, dword ptr [rax + 4]
	vfmadd231ss xmm0, xmm1, dword ptr [rax - 16]
	vfnmadd231ss xmm0, xmm5, dword ptr [rax - 8]
	vmovss dword ptr [rbx + 4], xmm0
	vmovss xmm0, dword ptr [rax - 4]
	vfmadd213ss xmm0, xmm1, dword ptr [rax + 8]
	vfmadd231ss xmm0, xmm5, dword ptr [rax - 12]
	vfnmadd231ss xmm0, xmm4, dword ptr [rax - 16]
	vmovss dword ptr [rbx + 8], xmm0
	jmp .Le75ae
.Le75ac:
	xor eax, eax
.Le75ae:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_bone_world_position, . - get_bone_world_position
.endif

// Keeps an entity resized by hooking its update function.
.ifndef FROM_C_hook_entity_scale
	.section .text.hook_entity_scale,"ax",@progbits
	.globl hook_entity_scale
	.type hook_entity_scale,@function
hook_entity_scale:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rdx, qword ptr [rip + entity_scale_hook_data]
	mov r14, rsi
	mov rbx, rdi
	lea rax, [rdx + 40]
	push -1
	pop rcx
	xor esi, esi
	mov r15d, ecx
.Le75da:
	cmp rsi, 31
	ja .Le75f8
	test r15d, r15d
	jns .Le75f8
	cmp qword ptr [rax], rbx
	mov r15d, ecx
	cmove r15d, esi
	inc rsi
	add rax, 32
	jmp .Le75da
.Le75f8:
	lea rax, [rdx + 40]
	xor ecx, ecx
	xor esi, esi
.Le7600:
	cmp rsi, 31
	ja .Le761d
	test r15d, r15d
	jns .Le761d
	cmp rcx, qword ptr [rax]
	sbb r15d, r15d
	add rax, 32
	or r15d, esi
	inc rsi
	jmp .Le7600
.Le761d:
	test r15d, r15d
	jns .Le764d
	mov r15d, dword ptr [rdx + 16]
	lea eax, [r15 + 1]
	and r15d, 31
	mov dword ptr [rdx + 16], eax
	push 1
	pop rsi
	mov edi, r15d
	vmovss dword ptr [rbp - 28], xmm0
	call remove_entity_scale_slot
	vmovss xmm0, dword ptr [rbp - 28]
	mov rdx, qword ptr [rip + entity_scale_hook_data]
.Le764d:
	mov eax, r15d
	mov r15, rax
	shl r15, 5
	cmp qword ptr [rdx + r15 + 40], rbx
	je .Le76f2
	mov r8, qword ptr [rbx]
	cmp r8, qword ptr [rdx]
	jne .Le7704
.Le766e:
	mov rsi, qword ptr [r14]
	movabs rcx, 627065228800
	lea rdi, [rip + entity_scale_vtable]
	vmovss dword ptr [rbp - 28], xmm0
	mov qword ptr [rdx + r15 + 24], rsi
	add rdx, r15
	mov rsi, qword ptr [r14 + 8]
	mov qword ptr [rdx + 32], rsi
	movabs rsi, 6000296998531844915
	vmovss dword ptr [rdx + 48], xmm0
	mov qword ptr [rdx + 40], rbx
	mov qword ptr [rbx], rdi
	mov qword ptr [rcx + 8], rdi
	mov qword ptr [rcx + 16], r8
	mov qword ptr [rcx], rsi
	test rax, rax
	jne .Le76d0
	mov qword ptr [rcx + 24], rbx
	mov rdx, qword ptr [r14]
	mov qword ptr [rcx + 32], rdx
	mov rdx, qword ptr [r14 + 8]
	mov qword ptr [rcx + 40], rdx
.Le76d0:
	mov esi, eax
	lea rdi, [rip + aScaleHookDOnXV]
	mov rdx, rbx
	mov rcx, r8
	xor eax, eax
	call write_log_line
	vmovss xmm0, dword ptr [rbp - 28]
	mov rdx, qword ptr [rip + entity_scale_hook_data]
.Le76f2:
	vmovss dword ptr [rdx + r15 + 48], xmm0
.Le76f9:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Le7704:
	lea rcx, [r8 - GAME_EBC8000]
	cmp rcx, -GAME_E7C8000
	jb .Le76f9
	cmp qword ptr [r8 + 376], GAME_CODE_57A760
	jne .Le76f9
	lea rsi, [r8 - 16]
	lea rdi, [rip + game_objects_data_2da990]
	mov ecx, 1296
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov rcx, qword ptr [rip + game_objects_long_2dab18]
	mov qword ptr [rdx + 8], rcx
	lea rcx, [rip + reapply_entity_scale_hook]
	mov qword ptr [rip + game_objects_long_2dab18], rcx
	mov qword ptr [rdx], r8
	jmp .Le766e
	.size hook_entity_scale, . - hook_entity_scale
.endif

// Sets the three axes of an entity matrix to a chosen length.
.ifndef FROM_C_set_matrix_scale
	.section .text.set_matrix_scale,"ax",@progbits
	.globl set_matrix_scale
	.type set_matrix_scale,@function
set_matrix_scale:
	vmovss xmm1, dword ptr [rip + int_240918]
	xor eax, eax
.Le775e:
	cmp rax, 48
	je .Le77af
	vmovsd xmm2, qword ptr [rdi + rax + 64]
	vmulps xmm3, xmm2, xmm2
	vmovshdup xmm4, xmm3
	vmovss xmm3, dword ptr [rdi + rax + 72]
	vfmadd231ss xmm4, xmm2, xmm2
	vfmadd231ss xmm4, xmm3, xmm3
	vsqrtss xmm4, xmm4, xmm4
	vucomiss xmm4, xmm1
	jbe .Le77a9
	vdivss xmm4, xmm0, xmm4
	vbroadcastss xmm5, xmm4
	vmulss xmm3, xmm3, xmm4
	vmulps xmm2, xmm2, xmm5
	vmovlps qword ptr [rdi + rax + 64], xmm2
	vmovss dword ptr [rdi + rax + 72], xmm3
.Le77a9:
	add rax, 16
	jmp .Le775e
.Le77af:
	ret
	.size set_matrix_scale, . - set_matrix_scale
.endif

// Frees one resized entity slot and restores its size.
.ifndef FROM_C_remove_entity_scale_slot
	.section .text.remove_entity_scale_slot,"ax",@progbits
	.globl remove_entity_scale_slot
	.type remove_entity_scale_slot,@function
remove_entity_scale_slot:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rip + entity_scale_hook_data]
	movsxd rcx, edi
	mov ebx, edi
	shl rcx, 5
	mov rdi, qword ptr [rax + rcx + 40]
	and qword ptr [rax + rcx + 40], 0
	test rdi, rdi
	je .Le7838
	mov r8d, esi
	lea rsi, [rax + rcx + 24]
	mov rcx, qword ptr [rax]
	lea rdx, [rip + entity_scale_vtable]
	call restore_entity_vtable
.Le7838:
	test ebx, ebx
	jg .Le7853
	lea eax, [rbx + 2*rbx]
	movabs rcx, 627065228824
	cdqe
	mov qword ptr [rcx + 8*rax], 0
.Le7853:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size remove_entity_scale_slot, . - remove_entity_scale_slot
.endif

// Hooked update that sets the entity's size again each time.
.ifndef FROM_C_reapply_entity_scale_hook
	.section .text.reapply_entity_scale_hook,"ax",@progbits
	.globl reapply_entity_scale_hook
	.type reapply_entity_scale_hook,@function
reapply_entity_scale_hook:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, qword ptr [rip + entity_scale_hook_data]
	mov rbx, rdi
	call qword ptr [rax + 8]
	mov r15, qword ptr [rip + entity_scale_hook_data]
	xor r14d, r14d
.Le787b:
	cmp r14, 1024
	je .Le78a0
	cmp rbx, qword ptr [r15 + r14 + 40]
	jne .Le789a
	vmovss xmm0, dword ptr [r15 + r14 + 48]
	mov rdi, rbx
	call set_matrix_scale
.Le789a:
	add r14, 32
	jmp .Le787b
.Le78a0:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size reapply_entity_scale_hook, . - reapply_entity_scale_hook
.endif

// Puts the original function table back on a resized entity.
.ifndef FROM_C_restore_entity_vtable
	.section .text.restore_entity_vtable,"ax",@progbits
	.globl restore_entity_vtable
	.type restore_entity_vtable,@function
restore_entity_vtable:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test rdi, rdi
	je .Le78e1
	mov rbx, rdi
	mov rdi, rsi
	mov r14d, r8d
	mov r15, rcx
	mov r12, rdx
	call get_entity_from_handle
	cmp rax, rbx
	jne .Le78e1
	cmp qword ptr [rbx], r12
	jne .Le78e1
	mov qword ptr [rbx], r15
	test r14d, r14d
	je .Le78ea
.Le78e1:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le78ea:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rdi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_matrix_scale
	.size restore_entity_vtable, . - restore_entity_vtable
.endif

// Removes size hooks for one entity or for entities that are gone.
.ifndef FROM_C_release_entity_scale_slots
	.section .text.release_entity_scale_slots,"ax",@progbits
	.globl release_entity_scale_slots
	.type release_entity_scale_slots,@function
release_entity_scale_slots:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	push 40
	pop r15
	xor r14d, r14d
.Le7916:
	cmp r14, 32
	je .Le7962
	mov rax, qword ptr [rip + entity_scale_hook_data]
	mov rcx, qword ptr [rax + r15]
	test rcx, rcx
	je .Le7940
	test rbx, rbx
	je .Le7949
	cmp rcx, rbx
	jne .Le7940
.Le7936:
	mov edi, r14d
	xor esi, esi
	call remove_entity_scale_slot
.Le7940:
	inc r14
	add r15, 32
	jmp .Le7916
.Le7949:
	lea rdi, [rax + r15 - 16]
	call get_entity_from_handle
	mov rcx, qword ptr [rip + entity_scale_hook_data]
	cmp rax, qword ptr [rcx + r15]
	jne .Le7936
	jmp .Le7940
.Le7962:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size release_entity_scale_slots, . - release_entity_scale_slots
.endif

// Returns the component of an entity with a given function table.
.ifndef FROM_C_find_entity_component_by_type
	.section .text.find_entity_component_by_type,"ax",@progbits
	.globl find_entity_component_by_type
	.type find_entity_component_by_type,@function
find_entity_component_by_type:
	test rdi, rdi
	je .Le8ad9
	cmp byte ptr [rdi + 48], 2
	jne .Le8ad9
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_A5A6C0
	mov ebx, esi
	call rax
	test rax, rax
	je .Le8adc
	mov rcx, qword ptr [rax + 40]
	mov eax, dword ptr [rax + 36]
	test rcx, rcx
	setne dl
	cmp eax, 65
	setb sil
	and sil, dl
	cmp sil, 1
	jne .Le8adc
	mov edx, eax
	mov esi, ebx
	xor edi, edi
.Le8ac1:
	cmp rdx, rdi
	je .Le8adc
	mov rax, qword ptr [rcx + 8*rdi]
	test rax, rax
	je .Le8ad4
	cmp qword ptr [rax], rsi
	je .Le8ade
.Le8ad4:
	inc rdi
	jmp .Le8ac1
.Le8ad9:
	xor eax, eax
	ret
.Le8adc:
	xor eax, eax
.Le8ade:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_entity_component_by_type, . - find_entity_component_by_type
.endif

// Checks whether an entity's list holds a given component.
.ifndef FROM_C_has_entity_component
	.section .text.has_entity_component,"ax",@progbits
	.globl has_entity_component
	.type has_entity_component,@function
has_entity_component:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .Le8ccd
	cmp byte ptr [rdi + 48], 2
	jne .Le8ccd
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_A5A6C0
	mov r14, rsi
	call rax
	test rax, rax
	je .Le8ccd
	mov rcx, qword ptr [rax + 88]
	test rcx, rcx
	je .Le8ccd
	mov rax, qword ptr [rcx + 24]
	mov ecx, dword ptr [rcx + 20]
	test rax, rax
	setne dl
	cmp ecx, 65
	setb sil
	and sil, dl
	cmp sil, 1
	jne .Le8ccd
	mov ecx, ecx
	xor ebx, ebx
	push 1
	pop rdx
	xor esi, esi
.Le8cbc:
	cmp rcx, rsi
	je .Le8ccd
	cmp qword ptr [rax + 8*rsi], r14
	lea rsi, [rsi + 1]
	jne .Le8cbc
	mov ebx, edx
.Le8ccd:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size has_entity_component, . - has_entity_component
.endif

// Unsure: reads one flag byte from a game structure.
.ifndef FROM_C_is_game_flag_set
	.section .text.is_game_flag_set,"ax",@progbits
	.globl is_game_flag_set
	.type is_game_flag_set,@function
is_game_flag_set:
	mov rcx, qword ptr [rip + game_world_state]
	xor eax, eax
	test rcx, rcx
	je .Le983c
	cmp byte ptr [rcx + 10402], 0
	setne al
.Le983c:
	ret
	.size is_game_flag_set, . - is_game_flag_set
.endif

// Returns the model hash of the entity behind a handle.
.ifndef FROM_C_get_model_hash_by_handle
	.section .text.get_model_hash_by_handle,"ax",@progbits
	.globl get_model_hash_by_handle
	.type get_model_hash_by_handle,@function
get_model_hash_by_handle:
	push rbp
	mov rbp, rsp
	call get_entity_from_handle
	test rax, rax
	je .Le9a30
	mov rax, qword ptr [rax + 32]
	mov rax, qword ptr [rax + 96]
	jmp .Le9a32
.Le9a30:
	xor eax, eax
.Le9a32:
	pop rbp
	ret
	.size get_model_hash_by_handle, . - get_model_hash_by_handle
.endif

// Deletes an entity by native and removes it by hand if that fails.
.ifndef FROM_C_delete_entity_by_handle
	.section .text.delete_entity_by_handle,"ax",@progbits
	.globl delete_entity_by_handle
	.type delete_entity_by_handle,@function
delete_entity_by_handle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	mov rbx, rdi
	lea rdi, [rbp - 80]
	mov qword ptr [rbp - 24], rdi
	vmovaps xmmword ptr [rdi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 64], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .Le9acf
	mov r14, rax
	lea rsi, [rbp - 24]
	push 1
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_DELETE_PED
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	cmp rax, r14
	jne .Le9acf
	cmp byte ptr [r14 + 48], 3
	jne .Le9acf
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	cmp r14, rax
	je .Le9acf
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_4226D0
	call rax
	test rax, rax
	jne .Le9ac7
	mov rsi, qword ptr [rbx]
	lea rdi, [rip + aModelPedXHasNo]
	xor eax, eax
	call write_log_line
.Le9ac7:
	mov rdi, r14
	call remove_entity_from_world
.Le9acf:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size delete_entity_by_handle, . - delete_entity_by_handle
.endif

// Removes an entity pointer from the world and notes its attached id.
.ifndef FROM_C_remove_entity_from_world
	.section .text.remove_entity_from_world,"ax",@progbits
	.globl remove_entity_from_world
	.type remove_entity_from_world,@function
remove_entity_from_world:
	test rdi, rdi
	je .Le9b7f
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov al, byte ptr [rdi + 48]
	mov rbx, rdi
	cmp al, 2
	jne .Le9b59
	lea rdx, [rbp - 12]
	lea rsi, [rbp - 32]
	mov rdi, rbx
	and dword ptr [rdx], 0
	call get_entity_handle_limited
	test eax, eax
	je .Le9b1e
	lea rdi, [rbp - 32]
	call get_entity_attached_id
	jmp .Le9b20
.Le9b1e:
	xor eax, eax
.Le9b20:
	lea rcx, [rip + block_2ce910]
	xor edx, edx
.Le9b29:
	test eax, eax
	je .Le9b56
	cmp rdx, 31
	ja .Le9b56
	mov esi, dword ptr [rcx]
	test esi, esi
	je .Le9b3d
	cmp esi, eax
	jne .Le9b4d
.Le9b3d:
	mov dword ptr [rcx], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2d1998], eax
	xor eax, eax
.Le9b4d:
	inc rdx
	add rcx, 4
	jmp .Le9b29
.Le9b56:
	mov al, byte ptr [rbx + 48]
.Le9b59:
	cmp al, 3
	jne .Le9b6f
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_4226D0
	call rax
	test rax, rax
	je .Le9b79
.Le9b6f:
	mov eax, GAME_CODE_20748C0
	mov rdi, rbx
	call rax
.Le9b79:
	add rsp, 24
	pop rbx
	pop rbp
.Le9b7f:
	ret
	.size remove_entity_from_world, . - remove_entity_from_world
.endif

// Gets an entity's script handle, creating one only within a budget.
.ifndef FROM_C_get_entity_handle_limited
	.section .text.get_entity_handle_limited,"ax",@progbits
	.globl get_entity_handle_limited
	.type get_entity_handle_limited,@function
get_entity_handle_limited:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	vxorps xmm0, xmm0, xmm0
	xor ebx, ebx
	vmovups xmmword ptr [rsi], xmm0
	test rdi, rdi
	je .Le9bc6
	cmp qword ptr [rdi + 32], 0
	mov r15, rdi
	je .Le9bc6
	mov r12, rdx
	mov eax, GAME_CODE_C962F0
	mov rdi, r15
	xor edx, edx
	mov r14, rsi
	call rax
	push 1
	pop rbx
	cmp qword ptr [r14], 0
	jne .Le9bc6
	cmp qword ptr [r14 + 8], 0
	je .Le9bd1
.Le9bc6:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le9bd1:
	xor ebx, ebx
	cmp dword ptr [r12], 0
	jle .Le9bc6
	call has_free_script_handle_slots
	test eax, eax
	je .Le9bc6
	cmp byte ptr [r15 + 48], 3
	jne .Le9bfd
	mov edi, dword ptr [r15 + 156]
	mov eax, GAME_CODE_4226D0
	call rax
	test rax, rax
	je .Le9bc6
.Le9bfd:
	dec dword ptr [r12]
	push 1
	pop rbx
	mov eax, GAME_CODE_C962F0
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call rax
	cmp qword ptr [r14], 0
	jne .Le9bc6
	xor ebx, ebx
	cmp qword ptr [r14 + 8], 0
	setne bl
	jmp .Le9bc6
	.size get_entity_handle_limited, . - get_entity_handle_limited
.endif

// Unsure: reads a stored number from an entity if it has one.
.ifndef FROM_C_get_entity_attached_id
	.section .text.get_entity_attached_id,"ax",@progbits
	.globl get_entity_attached_id
	.type get_entity_attached_id,@function
get_entity_attached_id:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	xor r14d, r14d
	push 3
	pop rdx
	mov edi, NATIVE_DECOR_EXIST_ON
	mov ecx, 1173273981
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .Le9c6f
	push 3
	pop rdx
	mov edi, NATIVE_DECOR_GET_INT
	mov ecx, 1173273981
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r14, rax
.Le9c6f:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_entity_attached_id, . - get_entity_attached_id
.endif

// Looks up an entity in the game's pools from its packed index.
.ifndef FROM_C_get_entity_by_script_index
	.section .text.get_entity_by_script_index,"ax",@progbits
	.globl get_entity_by_script_index
	.type get_entity_by_script_index,@function
get_entity_by_script_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, 1297
	mov r15d, edi
	bextr eax, edi, eax
	mov rbx, qword ptr [8*rax + GAME_EB99500]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Leb1b7
	mov r14, qword ptr [rbx]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Leb1b7
	mov r12, qword ptr [rbx + 32]
	mov r13d, dword ptr [rbx + 40]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Leb1b7
	mov eax, r15d
	and eax, 131071
	cmp eax, dword ptr [rbx + 12]
	jae .Leb1b7
	mov ecx, eax
	mov eax, 2577
	shr r15d, 22
	mov edx, dword ptr [r12 + 4*rcx]
	bextr esi, edx, eax
	xor eax, eax
	cmp esi, r15d
	jne .Leb1b9
	and edx, r13d
	cmp edx, r13d
	jne .Leb1b9
	mov eax, dword ptr [rbx + 8]
	imul rax, rcx
	add r14, rax
	mov rax, r14
	jmp .Leb1b9
.Leb1b7:
	xor eax, eax
.Leb1b9:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_entity_by_script_index, . - get_entity_by_script_index
.endif

// Tells whether two 16-byte handles are set and equal.
.ifndef FROM_C_is_same_handle
	.section .text.is_same_handle,"ax",@progbits
	.globl is_same_handle
	.type is_same_handle,@function
is_same_handle:
	mov rcx, qword ptr [rdi + 8]
	mov rdx, qword ptr [rdi]
	xor eax, eax
	mov rdi, rcx
	or rdi, rdx
	je .Leb1e7
	cmp rdx, qword ptr [rsi]
	jne .Leb1e7
	xor eax, eax
	cmp rcx, qword ptr [rsi + 8]
	sete al
.Leb1e7:
	ret
	.size is_same_handle, . - is_same_handle
.endif

// Tells whether a game pool has fewer free slots than wanted.
.ifndef FROM_C_is_game_pool_nearly_full
	.section .text.is_game_pool_nearly_full,"ax",@progbits
	.globl is_game_pool_nearly_full
	.type is_game_pool_nearly_full,@function
is_game_pool_nearly_full:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edx
	mov r14d, esi
	call read_game_global_pointer
	mov rcx, rax
	push 1
	pop rax
	test rcx, rcx
	je .Leb9a1
	mov edx, dword ptr [rcx + 12]
	cmp edx, 4097
	setae sil
	sub edx, dword ptr [rcx + 16]
	setb cl
	or cl, sil
	jne .Leb9a1
	mov ecx, ebx
	shr ecx
	test r14d, r14d
	cmove ecx, r14d
	xor eax, eax
	add ecx, ebx
	cmp edx, ecx
	setb al
.Leb9a1:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_game_pool_nearly_full, . - is_game_pool_nearly_full
.endif

// Multiplies a game value by a percentage and restores it when off.
.ifndef FROM_C_scale_game_float
	.section .text.scale_game_float,"ax",@progbits
	.globl scale_game_float
	.type scale_game_float,@function
scale_game_float:
	mov r10d, dword ptr [rdi + 4]
	test edx, edx
	je .Leb9c2
	mov eax, dword ptr [rsi]
	cmp r10d, eax
	jne .Leb9d9
	mov r9d, eax
	test r10d, r10d
	je .Leb9e0
	mov r9d, dword ptr [rdi]
	jmp .Leb9e0
.Leb9c2:
	xor r8d, r8d
	test r10d, r10d
	je .Leba46
	mov eax, dword ptr [rsi]
	cmp r10d, eax
	jne .Leba42
	mov ecx, dword ptr [rdi]
	lock
	cmpxchg dword ptr [rsi], ecx
	jmp .Leba42
.Leb9d9:
	and dword ptr [rdi + 4], 0
	mov r9d, eax
.Leb9e0:
	lea r10d, [r9 - 1065353217]
	xor r8d, r8d
	cmp r10d, 3229614080
	jb .Leba46
	test ecx, ecx
	setne cl
	cmp r9d, 1065353216
	setne r10b
	test cl, r10b
	jne .Leba46
	vmovss xmm1, dword ptr [rip + int_2403c8]
	vcvtsi2ss xmm0, xmm15, edx
	mov dword ptr [rdi], r9d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xf0,0x42,0x15,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x4b,0x45,0x15,0x00
.endif
	vmovd xmm0, r9d
	vmulss xmm0, xmm1, xmm0
	vmovd ecx, xmm0
	cmp eax, ecx
	je .Leba37
	lock
	cmpxchg dword ptr [rsi], ecx
	jne .Leba42
.Leba37:
	vmovss dword ptr [rdi + 4], xmm0
	push 1
	pop r8
	jmp .Leba46
.Leba42:
	and dword ptr [rdi + 4], 0
.Leba46:
	mov eax, r8d
	ret
	.size scale_game_float, . - scale_game_float
.endif

// Unsure: asks a native for an id at the entity's position.
.ifndef FROM_C_get_interior_at_entity
	.section .text.get_interior_at_entity,"ax",@progbits
	.globl get_interior_at_entity
	.type get_interior_at_entity,@function
get_interior_at_entity:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 24]
	vmovups ymmword ptr [rbp - 64], ymm0
	vzeroupper
	call get_entity_coords
	test eax, eax
	je .Lf0f2e
	vmovss xmm0, dword ptr [rbp - 16]
	vmovsd xmm1, qword ptr [rbp - 24]
	lea rsi, [rbp - 80]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovsd qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	and dword ptr [rsi + 12], 0
	push 2
	pop rdx
	lea rbx, [rbp - 64]
	mov edi, NATIVE_GET_INTERIOR_AT_COORDS
	mov rcx, rbx
	call call_native_guarded
	mov eax, dword ptr [rbx]
	jmp .Lf0f30
.Lf0f2e:
	xor eax, eax
.Lf0f30:
	add rsp, 72
	pop rbx
	pop rbp
	ret
	.size get_interior_at_entity, . - get_interior_at_entity
.endif

// Compares two 16-byte handles.
.ifndef FROM_C_are_handles_equal
	.section .text.are_handles_equal,"ax",@progbits
	.globl are_handles_equal
	.type are_handles_equal,@function
are_handles_equal:
	xor eax, eax
	mov rcx, qword ptr [rdi]
	cmp rcx, qword ptr [rsi]
	jne .Lf10f4
	mov rcx, qword ptr [rdi + 8]
	xor eax, eax
	cmp rcx, qword ptr [rsi + 8]
	sete al
.Lf10f4:
	ret
	.size are_handles_equal, . - are_handles_equal
.endif

// Gets the coordinates of an entity.
.ifndef FROM_C_get_entity_coords
	.section .text.get_entity_coords,"ax",@progbits
	.globl get_entity_coords
	.type get_entity_coords,@function
get_entity_coords:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	vmovups xmm0, xmmword ptr [rdi]
	mov rbx, rsi
	lea rsi, [rbp - 48]
	lea r15, [rbp - 80]
	mov r14, rdi
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 1
	vmovups ymmword ptr [r15], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_COORDS
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	vmovss xmm0, dword ptr [r15 + 8]
	vmovsd xmm1, qword ptr [r15]
	mov rdi, r14
	vmovsd qword ptr [rbx], xmm1
	vmovss dword ptr [rbx + 8], xmm0
	call get_entity_from_handle
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_entity_coords, . - get_entity_coords
.endif

// Returns a live entry of a game pool by index.
.ifndef FROM_C_get_vehicle_pool_entry
	.section .text.get_vehicle_pool_entry,"ax",@progbits
	.globl get_vehicle_pool_entry
	.type get_vehicle_pool_entry,@function
get_vehicle_pool_entry:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_EB69488
	call read_game_global_pointer
	test rax, rax
	je .Lfdcd4
	cmp ebx, dword ptr [rax + 12]
	jae .Lfdcd4
	mov rcx, qword ptr [rax]
	mov eax, dword ptr [rax + 8]
	mov edx, ebx
	imul rax, rdx
	cmp byte ptr [rcx + rax + 330], 0
	je .Lfdcdd
.Lfdcd4:
	xor eax, eax
.Lfdcd6:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lfdcdd:
	add rcx, rax
	xor eax, eax
	cmp dword ptr [rcx + 256], 0
	cmovne rax, rcx
	jmp .Lfdcd6
	.size get_vehicle_pool_entry, . - get_vehicle_pool_entry
.endif

// Builds and runs a game script event, temporarily patching a running thread.
.ifndef FROM_C_trigger_game_script_event
	.section .text.trigger_game_script_event,"ax",@progbits
	.globl trigger_game_script_event
	.type trigger_game_script_event,@function
trigger_game_script_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, qword ptr [GAME_C71EE78]
	mov r14d, edx
	mov r15d, esi
	mov r12d, edi
	test rax, rax
	je .Lff142
	movzx ecx, word ptr [GAME_C71EE80]
	jmp .Lff144
.Lff142:
	xor ecx, ecx
.Lff144:
	mov ecx, ecx
	add rax, 16
	xor ebx, ebx
	xor edx, edx
.Lff14e:
	cmp rdx, rcx
	jae .Lff183
	cmp ecx, 4095
	ja .Lff183
	test rbx, rbx
	jne .Lff183
	cmp dword ptr [rax - 16], 135732626
	jne .Lff178
	cmp word ptr [rax], 1
	jne .Lff178
	mov rsi, qword ptr [rax - 8]
	mov rbx, qword ptr [rsi]
	jmp .Lff17a
.Lff178:
	xor ebx, ebx
.Lff17a:
	inc rdx
	add rax, 24
	jmp .Lff14e
.Lff183:
	xor r13d, r13d
	test rbx, rbx
	je .Lff350
	cmp qword ptr [rbx], GAME_A72FA80
	jne .Lff350
	lea rsi, [rbx + 24]
	lea rdi, [rbp - 80]
	push 20
	pop rdx
	mov qword ptr [rbp - 48], rsi
	call memcpy
	movsxd rax, r12d
	lea rcx, [rip + data_26f930]
	mov edi, GAME_E0DBCB0
	imul rax, rax, 28
	mov eax, dword ptr [rax + rcx]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 28], r15d
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], r14d
	and dword ptr [rbx + 40], 0
	call read_game_global_pointer
	mov r14, rax
	test rax, rax
	je .Lff1f9
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_1EDFF60
	call rax
	mov r15, rax
	jmp .Lff1fc
.Lff1f9:
	xor r15d, r15d
.Lff1fc:
	mov rdi, r15
	call is_valid_pointer
	xor r13d, r13d
	test eax, eax
	je .Lff211
	mov r15, qword ptr [r15 + 24]
	jmp .Lff214
.Lff211:
	xor r15d, r15d
.Lff214:
	mov rdi, r15
	call is_valid_pointer
	and dword ptr [rip + script_event_result], 0
	test r15, r15
	je .Lff340
	test eax, eax
	je .Lff340
	mov r13d, dword ptr [r15 + 8]
	mov rdi, qword ptr [r15]
	mov eax, GAME_CODE_1EDCDB0
	mov esi, r13d
	call rax
	lea rbx, [rip + script_event_arguments]
	mov edx, 480
	xor esi, esi
	mov r12d, eax
	mov rdi, rbx
	call memset
	test r12d, r12d
	je .Lff2a6
	sub rsp, 8
	lea rax, [rip + game_objects_data_2e2a00]
	lea r10, [rip + game_objects_data_2e2960]
	lea rdi, [rip + script_event_result]
	push 1
	pop r8
	mov r11d, GAME_CODE_1EDC2B0
	mov rsi, r14
	mov edx, 135732626
	mov ecx, 107295453
	xor r9d, r9d
	push rax
	push r10
	push rbx
	call r11
	add rsp, 32
	jmp .Lff328
.Lff2a6:
	lea rax, [rip + return_zero_stub_one]
	lea rcx, [rip + restore_patched_thread_state]
	mov qword ptr [rip + patched_script_thread], r15
	mov dword ptr [rip + game_objects_int_2e2ab0], r13d
	mov qword ptr [rip + game_objects_long_2e2910], rax
	mov qword ptr [rip + game_objects_long_2e2918], rcx
	mov qword ptr [rip + game_objects_long_2e2920], rax
	mov dword ptr [r15 + 8], 3221225473
	sub rsp, 8
	lea rax, [rip + game_objects_data_2e2a00]
	lea r10, [rip + game_objects_data_2e2960]
	lea rdi, [rip + script_event_result]
	mov r11d, GAME_CODE_1EDC2B0
	mov rsi, r14
	mov edx, 135732626
	mov ecx, 107295453
	xor r8d, r8d
	xor r9d, r9d
	push rax
	push r10
	push rbx
	call r11
	add rsp, 32
	mov dword ptr [r15 + 8], r13d
	and qword ptr [rip + patched_script_thread], 0
.Lff328:
	mov eax, dword ptr [rip + script_event_result]
	xor r13d, r13d
	test eax, eax
	je .Lff340
	cmp eax, dword ptr [GAME_DB96260]
	setne r13b
.Lff340:
	lea rsi, [rbp - 80]
	push 20
	pop rdx
	mov rdi, qword ptr [rbp - 48]
	call memcpy
.Lff350:
	mov eax, r13d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size trigger_game_script_event, . - trigger_game_script_event
.endif

// Restores the saved state of the patched script thread.
.ifndef FROM_C_restore_patched_thread_state
	.section .text.restore_patched_thread_state,"ax",@progbits
	.globl restore_patched_thread_state
	.type restore_patched_thread_state,@function
restore_patched_thread_state:
	mov rax, qword ptr [rip + patched_script_thread]
	test rax, rax
	je .Lff37a
	mov ecx, dword ptr [rip + game_objects_int_2e2ab0]
	mov dword ptr [rax + 8], ecx
.Lff37a:
	xor eax, eax
	ret
	.size restore_patched_thread_state, . - restore_patched_thread_state
.endif

// Tells whether a game pool still has more than 400 free entries.
.ifndef FROM_C_has_free_task_slots
	.section .text.has_free_task_slots,"ax",@progbits
	.globl has_free_task_slots
	.type has_free_task_slots,@function
has_free_task_slots:
	push rbp
	mov rbp, rsp
	mov edi, GAME_DC27100
	call read_game_global_pointer
	test rax, rax
	je .Lff949
	mov edx, 400
	mov rcx, rax
	add edx, dword ptr [rax + 16]
	xor eax, eax
	cmp edx, dword ptr [rcx + 12]
	setb al
	jmp .Lff94b
.Lff949:
	xor eax, eax
.Lff94b:
	pop rbp
	ret
	.size has_free_task_slots, . - has_free_task_slots
.endif

// Unsure: reads a byte for a key from two game hash tables.
.ifndef FROM_C_get_player_info_byte
	.section .text.get_player_info_byte,"ax",@progbits
	.globl get_player_info_byte
	.type get_player_info_byte,@function
get_player_info_byte:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_B570508
	call read_game_global_pointer
	movzx ecx, word ptr [GAME_B570510]
	mov edx, 300
	lea rdi, [rax + 8]
	cmp cx, 300
	cmovb edx, ecx
	xor r8d, r8d
	xor ecx, ecx
	movzx esi, dx
	xor edx, edx
.Lffa2b:
	test rax, rax
	je .Lffa58
	cmp r8, rsi
	jae .Lffa58
	mov r9d, dword ptr [rdi - 8]
	cmp r9d, ebx
	jne .Lffa43
	mov rcx, qword ptr [rdi]
	jmp .Lffa4f
.Lffa43:
	cmp r9d, 1862763509
	jne .Lffa4f
	mov rdx, qword ptr [rdi]
.Lffa4f:
	inc r8
	add rdi, 16
	jmp .Lffa2b
.Lffa58:
	xor eax, eax
	test rdx, rdx
	je .Lffa79
	test rcx, rcx
	je .Lffa79
	movzx edx, word ptr [rdx + 326]
	cmp dx, 299
	ja .Lffa79
	movzx eax, dx
	mov al, byte ptr [rcx + rax + 20]
.Lffa79:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_player_info_byte, . - get_player_info_byte
.endif

// Tells whether an entity carries the extension of a given type.
.ifndef FROM_C_has_entity_component_bit
	.section .text.has_entity_component_bit,"ax",@progbits
	.globl has_entity_component_bit
	.type has_entity_component_bit,@function
has_entity_component_bit:
	mov ecx, dword ptr [GAME_E0ECD34]
	xor eax, eax
	cmp rcx, 61
	ja .L100e48
	mov edx, 261
	bextr edx, ecx, edx
	mov edx, dword ptr [rdi + 4*rdx + 24]
	bt edx, ecx
	jae .L100e48
	xor eax, eax
	cmp qword ptr [rdi + 16], 0
	setne al
.L100e48:
	ret
	.size has_entity_component_bit, . - has_entity_component_bit
.endif

// Runs a script event on a ped's behalf, temporarily patching thread state.
.ifndef FROM_C_run_event_as_ped_thread
	.section .text.run_event_as_ped_thread,"ax",@progbits
	.globl run_event_as_ped_thread
	.type run_event_as_ped_thread,@function
run_event_as_ped_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, esi
	mov r14, rdi
	test rdi, rdi
	je .L1024d3
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_1EDFF60
	call rax
	mov r15, rax
	jmp .L1024d6
.L1024d3:
	xor r15d, r15d
.L1024d6:
	mov rdi, r15
	call is_valid_pointer
	xor r12d, r12d
	test eax, eax
	je .L1024eb
	mov r15, qword ptr [r15 + 24]
	jmp .L1024ee
.L1024eb:
	xor r15d, r15d
.L1024ee:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L102616
	mov r13d, dword ptr [r15 + 8]
	mov rdi, qword ptr [r15]
	mov eax, GAME_CODE_1EDCDB0
	mov esi, r13d
	call rax
	lea rdi, [rip + ped_event_arguments]
	mov edx, 480
	xor esi, esi
	mov r12d, eax
	call memset
	and dword ptr [rip + ped_event_result], 0
	test r12d, r12d
	je .L102578
	sub rsp, 8
	lea rax, [rip + game_objects_data_2e30d0]
	lea r10, [rip + game_objects_data_2e3030]
	lea rdi, [rip + ped_event_result]
	push 1
	pop r8
	mov r11d, GAME_CODE_1EDC2B0
	mov rsi, r14
	mov edx, ebx
	mov ecx, 107295453
	xor r9d, r9d
	push rax
	push r10
	lea rax, [rip + ped_event_arguments]
	push rax
	call r11
	add rsp, 32
	jmp .L1025fe
.L102578:
	lea rax, [rip + return_zero_stub_two]
	lea rcx, [rip + restore_event_thread_state]
	mov qword ptr [rip + event_thread_state], r15
	mov dword ptr [rip + game_objects_int_2e3180], r13d
	mov qword ptr [rip + game_objects_long_2e2fe0], rax
	mov qword ptr [rip + game_objects_long_2e2fe8], rcx
	mov qword ptr [rip + game_objects_long_2e2ff0], rax
	mov dword ptr [r15 + 8], 3221225473
	sub rsp, 8
	lea rax, [rip + game_objects_data_2e30d0]
	lea r10, [rip + game_objects_data_2e3030]
	lea rdi, [rip + ped_event_result]
	mov r11d, GAME_CODE_1EDC2B0
	mov rsi, r14
	mov edx, ebx
	mov ecx, 107295453
	xor r8d, r8d
	xor r9d, r9d
	push rax
	push r10
	lea rax, [rip + ped_event_arguments]
	push rax
	call r11
	add rsp, 32
	mov dword ptr [r15 + 8], r13d
	and qword ptr [rip + event_thread_state], 0
.L1025fe:
	mov eax, dword ptr [rip + ped_event_result]
	xor r12d, r12d
	test eax, eax
	je .L102616
	cmp eax, dword ptr [GAME_DB96260]
	setne r12b
.L102616:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size run_event_as_ped_thread, . - run_event_as_ped_thread
.endif

// Restores the patched script thread state.
.ifndef FROM_C_restore_event_thread_state
	.section .text.restore_event_thread_state,"ax",@progbits
	.globl restore_event_thread_state
	.type restore_event_thread_state,@function
restore_event_thread_state:
	mov rax, qword ptr [rip + event_thread_state]
	test rax, rax
	je .L102640
	mov ecx, dword ptr [rip + game_objects_int_2e3180]
	mov dword ptr [rax + 8], ecx
.L102640:
	xor eax, eax
	ret
	.size restore_event_thread_state, . - restore_event_thread_state
.endif

// Tells whether an entity is local enough to be changed.
.ifndef FROM_C_can_control_entity
	.section .text.can_control_entity,"ax",@progbits
	.globl can_control_entity
	.type can_control_entity,@function
can_control_entity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	cmp qword ptr [rdi + 56], 0
	je .L1054e3
	mov r14d, dword ptr [rdi + 156]
	mov eax, GAME_CODE_897140
	mov edi, r14d
	call rax
	test rax, rax
	je .L1054e3
	mov eax, GAME_CODE_417710
	mov edi, r14d
	call rax
	test rax, rax
	je .L1054e0
	xor ebx, ebx
	cmp byte ptr [rax + 332], 0
	sete bl
	jmp .L1054e3
.L1054e0:
	push 1
	pop rbx
.L1054e3:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size can_control_entity, . - can_control_entity
.endif

// Walks an entity's extension list for the wanted type.
.ifndef FROM_C_find_entity_component
	.section .text.find_entity_component,"ax",@progbits
	.globl find_entity_component
	.type find_entity_component,@function
find_entity_component:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call has_entity_component_bit
	test eax, eax
	je .L1064cf
	mov r14, qword ptr [rbx + 16]
	jmp .L1064d2
.L1064cf:
	xor r14d, r14d
.L1064d2:
	xor ebx, ebx
.L1064d4:
	test r14, r14
	je .L1064f4
	mov rdi, qword ptr [r14]
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 16]
	cmp eax, dword ptr [GAME_E0ECD34]
	je .L1064f1
	mov r14, qword ptr [r14 + 8]
	jmp .L1064d4
.L1064f1:
	mov rbx, qword ptr [r14]
.L1064f4:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_entity_component, . - find_entity_component
.endif

// Hashes a name and returns it only if the game has such a model.
.ifndef FROM_C_find_archetype_by_name
	.section .text.find_archetype_by_name,"ax",@progbits
	.globl find_archetype_by_name
	.type find_archetype_by_name,@function
find_archetype_by_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov eax, GAME_CODE_23BC1E0
	mov rdi, rbx
	call rax
	lea rdi, [rbp - 32]
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], rdx
	push 16
	pop rsi
	call compute_murmur_name_hash
	mov rbx, rax
	mov eax, GAME_CODE_23BD310
	mov rdi, rbx
	call rax
	mov r14, rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	test r14, r14
	cmove rbx, r14
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_archetype_by_name, . - find_archetype_by_name
.endif

// Unsure: reads one of 14 bytes from three places of a big structure.
.ifndef FROM_C_get_weather_table_byte
	.section .text.get_weather_table_byte,"ax",@progbits
	.globl get_weather_table_byte
	.type get_weather_table_byte,@function
get_weather_table_byte:
	test rdi, rdi
	sete al
	cmp esi, 14
	setae cl
	or cl, al
	je .L1070cc
	xor eax, eax
	jmp .L1070ee
.L1070cc:
	mov eax, esi
	cmp esi, 2
	ja .L1070d9
	mov al, byte ptr [rdi + rax + 13]
	jmp .L1070ee
.L1070d9:
	cmp esi, 8
	ja .L1070e7
	mov al, byte ptr [rdi + rax + 48445]
	jmp .L1070ee
.L1070e7:
	mov al, byte ptr [rdi + rax + 601107]
.L1070ee:
	movzx eax, al
	ret
	.size get_weather_table_byte, . - get_weather_table_byte
.endif

// Finds an object of a given type in a game manager's list.
.ifndef FROM_C_find_game_system_object
	.section .text.find_game_system_object,"ax",@progbits
	.globl find_game_system_object
	.type find_game_system_object,@function
find_game_system_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edi
	mov edi, GAME_EB6F518
	call read_game_global_pointer
	test rax, rax
	je .L118e52
	mov r14, qword ptr [rax + 32]
	mov eax, dword ptr [rax + 40]
	cmp ax, 64
	push 64
	pop rcx
	cmovb ecx, eax
	movzx r15d, cx
	jmp .L118e58
.L118e52:
	xor r14d, r14d
	xor r15d, r15d
.L118e58:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L118ec1
	shl r15d, 4
	xor eax, eax
	xor ecx, ecx
	add r15, 16
.L118e70:
	lea rdx, [rcx + 16]
	cmp r15, rdx
	je .L118ec3
	cmp dword ptr [r14 + rcx], ebx
	mov rcx, rdx
	jne .L118e70
	mov r14, qword ptr [r14 + rdx - 8]
	mov rdi, r14
	call is_valid_pointer
	lea rcx, [r14 + 24]
	xor r15d, r15d
	test eax, eax
	mov r12, rcx
	cmove r12, r15
	je .L118ea4
	mov r15, qword ptr [rcx]
.L118ea4:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L118ec1
	cmp ebx, 29649618
	jne .L118ecc
	cmp r15, GAME_A4C4628
	je .L118ecc
.L118ec1:
	xor eax, eax
.L118ec3:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L118ecc:
	xor eax, eax
	cmp byte ptr [r14 + 58], 2
	cmovae rax, r12
	jmp .L118ec3
	.size find_game_system_object, . - find_game_system_object
.endif

// Finds a hash in a game table and returns its index below 64.
.ifndef FROM_C_find_name_index_in_table
	.section .text.find_name_index_in_table,"ax",@progbits
	.globl find_name_index_in_table
	.type find_name_index_in_table,@function
find_name_index_in_table:
	push -1
	pop rax
	test rdi, rdi
	je .L119219
	mov ecx, 256
	cmp esi, ecx
	cmovb ecx, esi
	xor esi, esi
	push 2
	pop r8
.L1191de:
	cmp rsi, rcx
	je .L119219
	mov r9, r8
.L1191e6:
	cmp r9, 18
	je .L1191ff
	cmp byte ptr [rdi + r9 - 2], 0
	js .L1191fa
	cmp dword ptr [rdi + 8*r9], edx
	je .L11920b
.L1191fa:
	inc r9
	jmp .L1191e6
.L1191ff:
	inc rsi
	add rdi, 144
	jmp .L1191de
.L11920b:
	mov ecx, dword ptr [rdi + 8*r9 + 4]
	cmp ecx, 64
	push -1
	pop rax
	cmovb eax, ecx
.L119219:
	ret
	.size find_name_index_in_table, . - find_name_index_in_table
.endif

// Thunk to the entity dead test.
.ifndef FROM_C_thunk_is_entity_dead
	.section .text.thunk_is_entity_dead,"ax",@progbits
	.globl thunk_is_entity_dead
	.type thunk_is_entity_dead,@function
thunk_is_entity_dead:
	jmp is_entity_type_state_three
	.size thunk_is_entity_dead, . - thunk_is_entity_dead
.endif

// Thunk to getting an entity's handle.
.ifndef FROM_C_thunk_get_entity_handle
	.section .text.thunk_get_entity_handle,"ax",@progbits
	.globl thunk_get_entity_handle
	.type thunk_get_entity_handle,@function
thunk_get_entity_handle:
	jmp get_entity_script_handle
	.size thunk_get_entity_handle, . - thunk_get_entity_handle
.endif

// Thunk to getting a ped's vehicle.
.ifndef FROM_C_thunk_get_ped_vehicle
	.section .text.thunk_get_ped_vehicle,"ax",@progbits
	.globl thunk_get_ped_vehicle
	.type thunk_get_ped_vehicle,@function
thunk_get_ped_vehicle:
	jmp remove_entity_from_world
	.size thunk_get_ped_vehicle, . - thunk_get_ped_vehicle
.endif

// Thunk to resolving an entity handle.
.ifndef FROM_C_thunk_get_entity_from_handle
	.section .text.thunk_get_entity_from_handle,"ax",@progbits
	.globl thunk_get_entity_from_handle
	.type thunk_get_entity_from_handle,@function
thunk_get_entity_from_handle:
	jmp get_entity_from_handle
	.size thunk_get_entity_from_handle, . - thunk_get_entity_from_handle
.endif

// Thunk to the entity type test.
.ifndef FROM_C_thunk_is_entity_vehicle
	.section .text.thunk_is_entity_vehicle,"ax",@progbits
	.globl thunk_is_entity_vehicle
	.type thunk_is_entity_vehicle,@function
thunk_is_entity_vehicle:
	jmp is_entity_vehicle
	.size thunk_is_entity_vehicle, . - thunk_is_entity_vehicle
.endif

// Unsure: thunk to another helper.
.ifndef FROM_C_thunk_native_helper_one
	.section .text.thunk_native_helper_one,"ax",@progbits
	.globl thunk_native_helper_one
	.type thunk_native_helper_one,@function
thunk_native_helper_one:
	jmp delete_entity_by_handle
	.size thunk_native_helper_one, . - thunk_native_helper_one
.endif

// Returns a pool entity by index and tells when the pool ends.
.ifndef FROM_C_get_vehicle_pool_entity
	.section .text.get_vehicle_pool_entity,"ax",@progbits
	.globl get_vehicle_pool_entity
	.type get_vehicle_pool_entity,@function
get_vehicle_pool_entity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	mov edi, GAME_E0ECE80
	mov r14, rsi
	call read_game_global_pointer
	test rax, rax
	je .L11a9bb
	xor ecx, ecx
	cmp ebx, dword ptr [rax + 12]
	setae cl
	mov dword ptr [r14], ecx
	jae .L11a9c2
	mov edi, ebx
	pop rbx
	pop r14
	pop rbp
	jmp get_ped_by_pool_index
.L11a9bb:
	mov dword ptr [r14], 1
.L11a9c2:
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_vehicle_pool_entity, . - get_vehicle_pool_entity
.endif

// Unsure: thunk to another helper.
.ifndef FROM_C_thunk_native_helper_two
	.section .text.thunk_native_helper_two,"ax",@progbits
	.globl thunk_native_helper_two
	.type thunk_native_helper_two,@function
thunk_native_helper_two:
	jmp delete_entity_by_handle
	.size thunk_native_helper_two, . - thunk_native_helper_two
.endif

// Thunk to the handle release helper.
.ifndef FROM_C_thunk_release_handle
	.section .text.thunk_release_handle,"ax",@progbits
	.globl thunk_release_handle
	.type thunk_release_handle,@function
thunk_release_handle:
	jmp request_model_asset
	.size thunk_release_handle, . - thunk_release_handle
.endif

// Unsure: thunk to an entity value getter.
.ifndef FROM_C_thunk_entity_helper
	.section .text.thunk_entity_helper,"ax",@progbits
	.globl thunk_entity_helper
	.type thunk_entity_helper,@function
thunk_entity_helper:
	jmp get_entity_model_hash
	.size thunk_entity_helper, . - thunk_entity_helper
.endif

// Thunk to the position getter.
.ifndef FROM_C_thunk_get_entity_position
	.section .text.thunk_get_entity_position,"ax",@progbits
	.globl thunk_get_entity_position
	.type thunk_get_entity_position,@function
thunk_get_entity_position:
	jmp get_entity_coords_3d
	.size thunk_get_entity_position, . - thunk_get_entity_position
.endif

// Searches a hashed game map for one key and tag.
.ifndef FROM_C_find_tagged_entry_in_map
	.section .text.find_tagged_entry_in_map,"ax",@progbits
	.globl find_tagged_entry_in_map
	.type find_tagged_entry_in_map,@function
find_tagged_entry_in_map:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13d, dword ptr [rdi]
	mov rbx, qword ptr [rsi]
	test r13d, r13d
	je .L11ba43
	lea eax, [r13 - 1]
	mov r14d, ecx
	mov r12, r8
	test r13d, eax
	mov dword ptr [rbp - 44], eax
	setne al
	cmp r13d, 65537
	setae cl
	or cl, al
	jne .L11ba3b
	mov rdi, rbx
	mov r15d, edx
	call is_valid_pointer
	test eax, eax
	je .L11ba3b
	mov edx, dword ptr [rbp - 44]
	mov ecx, r15d
	mov esi, r14d
	xor eax, eax
	xor r8d, r8d
	and edx, 12507195
.L11b9e2:
	cmp r8d, r13d
	je .L11ba45
	mov r9d, edx
	xor r14d, r14d
	mov r10, r9
	imul r10, rcx
	add r10, rbx
	push 16
	pop r11
	xor r15d, r15d
.L11b9fe:
	cmp r15, 16
	je .L11ba2c
	mov r12b, byte ptr [r10 + r15]
	cmp r12b, 3
	jne .L11ba18
	cmp dword ptr [r10 + r11], 1600920963
	je .L11ba54
.L11ba18:
	xor edi, edi
	neg r12b
	seto dil
	inc r15
	add r11, rsi
	or r14d, edi
	jmp .L11b9fe
.L11ba2c:
	test r14d, r14d
	jne .L11ba45
	inc edx
	and edx, dword ptr [rbp - 44]
	inc r8d
	jmp .L11b9e2
.L11ba3b:
	mov dword ptr [r12], 1
.L11ba43:
	xor eax, eax
.L11ba45:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11ba54:
	imul rcx, r9
	add rbx, r11
	add rbx, rcx
	mov rax, rbx
	jmp .L11ba45
	.size find_tagged_entry_in_map, . - find_tagged_entry_in_map
.endif

// Binary searches a sorted game table by hash.
.ifndef FROM_C_find_model_info_entry
	.section .text.find_model_info_entry,"ax",@progbits
	.globl find_model_info_entry
	.type find_model_info_entry,@function
find_model_info_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edi
	mov edi, GAME_C7E7FC8
	call read_game_global_pointer
	test rax, rax
	je .L11ef01
	mov r15, qword ptr [rax + 8]
	jmp .L11ef04
.L11ef01:
	xor r15d, r15d
.L11ef04:
	mov rdi, r15
	call is_valid_pointer
	xor r12d, r12d
	test eax, eax
	je .L11ef1c
	mov r14, qword ptr [r15 + 160]
	jmp .L11ef1f
.L11ef1c:
	xor r14d, r14d
.L11ef1f:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L11ef33
	movzx r12d, word ptr [r15 + 168]
.L11ef33:
	xor ecx, ecx
	push 2
	pop rsi
	xor edi, edi
.L11ef3a:
	cmp edi, r12d
	jge .L11ef7c
	lea eax, [r12 + rdi]
	cdq
	idiv esi
	movsxd rdx, eax
	shl rdx, 4
	mov r8d, dword ptr [r14 + rdx]
	cmp r8d, ebx
	je .L11ef65
	cmp r8d, ebx
	lea edx, [rax + 1]
	cmovb edi, edx
	cmovae r12d, eax
	jmp .L11ef3a
.L11ef65:
	add r14, rdx
	mov rbx, qword ptr [r14 + 8]
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
.L11ef7c:
	mov rax, rcx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_model_info_entry, . - find_model_info_entry
.endif

// Thunk to resolving an entity handle.
.ifndef FROM_C_thunk_resolve_entity_handle
	.section .text.thunk_resolve_entity_handle,"ax",@progbits
	.globl thunk_resolve_entity_handle
	.type thunk_resolve_entity_handle,@function
thunk_resolve_entity_handle:
	jmp get_entity_from_handle
	.size thunk_resolve_entity_handle, . - thunk_resolve_entity_handle
.endif

// Returns the free entries of a game pool.
.ifndef FROM_C_get_free_pool_slots
	.section .text.get_free_pool_slots,"ax",@progbits
	.globl get_free_pool_slots
	.type get_free_pool_slots,@function
get_free_pool_slots:
	push rbp
	mov rbp, rsp
	call read_game_global_pointer
	test rax, rax
	je .L12d8f0
	mov rcx, rax
	mov eax, dword ptr [rax + 12]
	mov ecx, dword ptr [rcx + 16]
	jmp .L12d8f4
.L12d8f0:
	xor eax, eax
	xor ecx, ecx
.L12d8f4:
	lea edx, [rax - 100000]
	sub eax, ecx
	mov esi, 1000
	cmovb eax, esi
	cmp edx, 4294867297
	cmovb eax, esi
	pop rbp
	ret
	.size get_free_pool_slots, . - get_free_pool_slots
.endif

// Copies an entity's matrix and bounding box and checks the box is sane.
.ifndef FROM_C_read_entity_bounds
	.section .text.read_entity_bounds,"ax",@progbits
	.globl read_entity_bounds
	.type read_entity_bounds,@function
read_entity_bounds:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rdi + 64]
	mov ecx, dword ptr [rdi + 72]
	mov r14, qword ptr [rdi + 32]
	mov rbx, rsi
	mov dword ptr [rsi + 8], ecx
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rdi + 88]
	mov dword ptr [rsi + 20], eax
	mov rax, qword ptr [rdi + 80]
	mov qword ptr [rsi + 12], rax
	mov rax, qword ptr [rdi + 96]
	mov qword ptr [rsi + 24], rax
	mov eax, dword ptr [rdi + 104]
	mov dword ptr [rsi + 32], eax
	add rsi, 36
	call get_entity_coords_3d
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L134554
	mov ecx, dword ptr [r14 + 56]
	vmovss xmm0, dword ptr [rip + int_2405d0]
	vmovss xmm1, dword ptr [rip + int_2400c4]
	lea rax, [rbx + 48]
	xor edx, edx
	mov dword ptr [rbx + 56], ecx
	mov rcx, qword ptr [r14 + 48]
	mov qword ptr [rbx + 48], rcx
	mov rcx, qword ptr [r14 + 64]
	mov qword ptr [rbx + 60], rcx
	mov ecx, dword ptr [r14 + 72]
	mov dword ptr [rbx + 68], ecx
.L13451f:
	mov rcx, rdx
	cmp rdx, 3
	je .L134549
	vmovss xmm2, dword ptr [rax + 4*rcx]
	vucomiss xmm2, xmm0
	jbe .L134549
	vmovss xmm3, dword ptr [rax + 4*rcx + 12]
	vucomiss xmm1, xmm3
	jbe .L134549
	vucomiss xmm3, xmm2
	lea rdx, [rcx + 1]
	ja .L13451f
.L134549:
	xor eax, eax
	cmp rcx, 3
	setae al
	jmp .L134556
.L134554:
	xor eax, eax
.L134556:
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_entity_bounds, . - read_entity_bounds
.endif

// Unsure: calls a game helper with the entity and its field at offset 156.
.ifndef FROM_C_call_with_entity_handle_field
	.section .text.call_with_entity_handle_field,"ax",@progbits
	.globl call_with_entity_handle_field
	.type call_with_entity_handle_field,@function
call_with_entity_handle_field:
	push rbp
	mov rbp, rsp
	mov esi, dword ptr [rdi + 156]
	call find_entity_physics_record
	test rax, rax
	je .L13463f
	movzx ecx, byte ptr [rax + 16]
	and ecx, 1
	vmovss xmm0, dword ptr [rax + 4*rcx + 48]
	jmp .L134643
.L13463f:
	vxorps xmm0, xmm0, xmm0
.L134643:
	pop rbp
	ret
	.size call_with_entity_handle_field, . - call_with_entity_handle_field
.endif

// Returns the object's field at 80 when below 1024, else zero.
.ifndef FROM_C_get_valid_small_index
	.section .text.get_valid_small_index,"ax",@progbits
	.globl get_valid_small_index
	.type get_valid_small_index,@function
get_valid_small_index:
	mov ecx, dword ptr [rdi + 80]
	xor eax, eax
	cmp ecx, 1024
	cmovb eax, ecx
	ret
	.size get_valid_small_index, . - get_valid_small_index
.endif

// Returns one of two sub objects from a component of an entity.
.ifndef FROM_C_get_entity_drawable_part
	.section .text.get_entity_drawable_part,"ax",@progbits
	.globl get_entity_drawable_part
	.type get_entity_drawable_part,@function
get_entity_drawable_part:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	mov rsi, rdi
	mov edi, GAME_CODE_417710
	call get_entity_component_checked
	test rax, rax
	je .L134d4f
	xor ecx, ecx
	test ebx, ebx
	setne cl
	mov rbx, qword ptr [rax + 8*rcx + 24]
	jmp .L134d51
.L134d4f:
	xor ebx, ebx
.L134d51:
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
	.size get_entity_drawable_part, . - get_entity_drawable_part
.endif

// Turns a component's stored pool handle back into an object pointer.
.ifndef FROM_C_resolve_entity_pool_handle
	.section .text.resolve_entity_pool_handle,"ax",@progbits
	.globl resolve_entity_pool_handle
	.type resolve_entity_pool_handle,@function
resolve_entity_pool_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov rsi, rdi
	mov edi, GAME_796CC0
	call get_entity_component_checked
	test rax, rax
	je .L134f00
	movsxd rcx, ebx
	imul rcx, rcx, 40
	mov r14, qword ptr [rax + rcx + 144]
	jmp .L134f03
.L134f00:
	xor r14d, r14d
.L134f03:
	mov edi, GAME_E0EBCB0
	call read_game_global_pointer
	mov rdi, r14
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L134f6f
	mov r15d, dword ptr [r14 + 24]
	mov eax, 131071
	mov r14, r15
	and r14, rax
	cmp r14, rax
	je .L134f6f
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L134f6f
	cmp r14d, dword ptr [rbx + 12]
	jae .L134f6f
	mov rax, qword ptr [rbx + 32]
	mov eax, dword ptr [rax + 4*r14]
	andn ecx, eax, dword ptr [rbx + 40]
	jne .L134f6f
	and eax, 134086656
	and r15d, 4294836224
	cmp eax, r15d
	jne .L134f6f
	mov eax, dword ptr [rbx + 8]
	imul rax, r14
	add rax, qword ptr [rbx]
	jmp .L134f71
.L134f6f:
	xor eax, eax
.L134f71:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_entity_pool_handle, . - resolve_entity_pool_handle
.endif

// Unsure: asks a boolean native about an entity.
.ifndef FROM_C_is_entity_native_flag_set
	.section .text.is_entity_native_flag_set,"ax",@progbits
	.globl is_entity_native_flag_set
	.type is_entity_native_flag_set,@function
is_entity_native_flag_set:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	lea rbx, [rbp - 32]
	mov rsi, rbx
	call get_entity_script_handle
	push 2
	pop rdx
	mov edi, NATIVE_IS_FLASHLIGHT_ON_WEAPON_OBJECT
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and eax, 1
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size is_entity_native_flag_set, . - is_entity_native_flag_set
.endif

// Unsure: passes the entity matrix at offset 80 to a math helper.
.ifndef FROM_C_get_entity_heading
	.section .text.get_entity_heading,"ax",@progbits
	.globl get_entity_heading
	.type get_entity_heading,@function
get_entity_heading:
	add rdi, 80
	jmp get_heading_from_vector
	.size get_entity_heading, . - get_entity_heading
.endif

// Unsure: calls a native for a result and converts it to an entity pointer.
.ifndef FROM_C_get_native_position_entity
	.section .text.get_native_position_entity,"ax",@progbits
	.globl get_native_position_entity
	.type get_native_position_entity,@function
get_native_position_entity:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	lea rbx, [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_with_result
	mov rdi, rbx
	call get_entity_from_handle
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size get_native_position_entity, . - get_native_position_entity
.endif

// Returns the value a lookup writes for an entity, or zero.
.ifndef FROM_C_get_entity_sync_value
	.section .text.get_entity_sync_value,"ax",@progbits
	.globl get_entity_sync_value
	.type get_entity_sync_value,@function
get_entity_sync_value:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rsi, [rbp - 4]
	and dword ptr [rsi], 0
	call is_live_vehicle_pointer
	test eax, eax
	je .L13567c
	mov eax, dword ptr [rbp - 4]
.L13567c:
	add rsp, 16
	pop rbp
	ret
	.size get_entity_sync_value, . - get_entity_sync_value
.endif

// Gets a bone matrix, or the entity's own matrix when there is no bone.
.ifndef FROM_C_get_entity_bone_matrix
	.section .text.get_entity_bone_matrix,"ax",@progbits
	.globl get_entity_bone_matrix
	.type get_entity_bone_matrix,@function
get_entity_bone_matrix:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rdi
	mov rbx, rsi
	mov rdi, qword ptr [rdi + 832]
	mov esi, dword ptr [rax + 3168]
	test esi, esi
	js .L1360f0
	mov eax, GAME_CODE_7D5600
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp rax
.L1360f0:
	vmovups ymm0, ymmword ptr [rdi + 64]
	vmovups ymm1, ymmword ptr [rdi + 80]
	lea rsi, [rbx + 48]
	vmovups ymmword ptr [rbx + 16], ymm1
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call get_entity_coords_3d
	and dword ptr [rbx + 60], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entity_bone_matrix, . - get_entity_bone_matrix
.endif

// Returns the index of the highest used entry in a game pool.
.ifndef FROM_C_get_pool_used_size
	.section .text.get_pool_used_size,"ax",@progbits
	.globl get_pool_used_size
	.type get_pool_used_size,@function
get_pool_used_size:
	push rbp
	mov rbp, rsp
	mov edi, GAME_DC27178
	call read_game_global_pointer
	test rax, rax
	je .L13625a
	mov rcx, qword ptr [rax + 32]
	test rcx, rcx
	je .L13625a
	mov edx, dword ptr [rax + 12]
	mov eax, 1024
	cmp edx, eax
	cmovb eax, edx
	jmp .L13625e
.L13625a:
	xor ecx, ecx
	xor eax, eax
.L13625e:
	test rax, rax
	je .L136278
	mov edx, dword ptr [rcx + 4*rax - 4]
	dec rax
	not edx
	test edx, 131071
	jne .L13625e
	inc eax
	jmp .L13627a
.L136278:
	xor eax, eax
.L13627a:
	pop rbp
	ret
	.size get_pool_used_size, . - get_pool_used_size
.endif

// Reads a 32-bit id from the object behind a tagged pointer.
.ifndef FROM_C_get_physics_object_id
	.section .text.get_physics_object_id,"ax",@progbits
	.globl get_physics_object_id
	.type get_physics_object_id,@function
get_physics_object_id:
	mov rax, qword ptr [rdi + 8]
	and rax, -16
	mov eax, dword ptr [rax + 156]
	ret
	.size get_physics_object_id, . - get_physics_object_id
.endif

// Checks that the flag bits of an object mark it as live.
.ifndef FROM_C_is_object_flag_live
	.section .text.is_object_flag_live,"ax",@progbits
	.globl is_object_flag_live
	.type is_object_flag_live,@function
is_object_flag_live:
	mov rcx, qword ptr [rdi + 32]
	xor eax, eax
	and ecx, 41
	cmp ecx, 1
	sete al
	ret
	.size is_object_flag_live, . - is_object_flag_live
.endif

// Unsure: reads one integer from a game global through a game function.
.ifndef FROM_C_read_game_frame_id
	.section .text.read_game_frame_id,"ax",@progbits
	.globl read_game_frame_id
	.type read_game_frame_id,@function
read_game_frame_id:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 16]
	mov eax, GAME_CODE_13E73A0
	mov esi, GAME_DB44780
	and qword ptr [rbx], 0
	mov rdi, rbx
	call rax
	mov rax, qword ptr [rbx]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size read_game_frame_id, . - read_game_frame_id
.endif

// Returns a live pool entry and its handle for an index.
.ifndef FROM_C_get_pool_object_by_index
	.section .text.get_pool_object_by_index,"ax",@progbits
	.globl get_pool_object_by_index
	.type get_pool_object_by_index,@function
get_pool_object_by_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, edi
	mov edi, GAME_E095D90
	mov r14, rsi
	call read_game_global_pointer
	mov edi, GAME_E095D98
	mov rbx, rax
	call read_game_global_pointer
	mov rcx, qword ptr [GAME_E095DA8]
	and dword ptr [r14], 0
	test rbx, rbx
	setne dl
	test rax, rax
	setne sil
	and sil, dl
	test rcx, rcx
	setne dl
	and dl, sil
	cmp dl, 1
	jne .L136c61
	mov edx, r15d
	sar edx, 5
	movsxd rdx, edx
	mov eax, dword ptr [rax + 4*rdx]
	bt eax, r15d
	jae .L136c61
	imul eax, r15d, 592
	cdqe
	add rbx, rax
	test byte ptr [rbx + 292], 1
	jne .L136c71
.L136c61:
	xor ebx, ebx
.L136c63:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L136c71:
	movsxd rax, r15d
	movzx eax, word ptr [rcx + 2*rax]
	shl eax, 16
	or eax, r15d
	or eax, 32768
	mov dword ptr [r14], eax
	jmp .L136c63
	.size get_pool_object_by_index, . - get_pool_object_by_index
.endif

// Casts a ray between two points and returns entity, point and material.
.ifndef FROM_C_raycast_line
	.section .text.raycast_line,"ax",@progbits
	.globl raycast_line
	.type raycast_line,@function
raycast_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 192
	vxorps xmm0, xmm0, xmm0
	mov r14, rsp
	lea rax, [rsp + 96]
	lea r15, [rsp + 64]
	mov rbx, rdx
	vmovups ymmword ptr [rax + 32], ymm0
	vmovaps ymmword ptr [r15], ymm0
	vmovaps ymmword ptr [r14 + 32], ymm0
	vmovaps ymmword ptr [r14], ymm0
	vmovss xmm0, dword ptr [rdi + 8]
	vmovsd xmm1, qword ptr [rdi]
	vmovsd qword ptr [rax], xmm1
	vmovss dword ptr [rax + 8], xmm0
	and dword ptr [rax + 12], 0
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm1, qword ptr [rsi]
	vmovsd qword ptr [rax + 16], xmm1
	vmovss dword ptr [rax + 24], xmm0
	and dword ptr [rax + 28], 0
	mov qword ptr [rax + 32], 2
	push 8
	pop rdx
	mov edi, NATIVE_START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE
	mov rsi, rax
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov edi, dword ptr [r15]
	mov eax, GAME_CODE_29538D0
	mov rsi, r14
	call rax
	mov r12d, eax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	mov r15, qword ptr [GAME_EB99600]
	mov r13, qword ptr [r14 + 32]
	mov rdi, r15
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .L137525
	mov r15, qword ptr [r15 + 40]
	jmp .L137528
.L137525:
	xor r15d, r15d
.L137528:
	cmp r12d, 2
	jne .L1375e9
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1375e9
	movzx eax, r13w
	mov edx, r13d
	shl eax, 4
	shr edx, 16
	movzx ecx, word ptr [r15 + rax + 8]
	cmp edx, ecx
	jne .L1375e9
	mov r15, qword ptr [r15 + rax]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1375e9
	test byte ptr [r15 + 332], 1
	je .L1375e9
	mov r15, qword ptr [r15 + 72]
	mov rdi, r15
	mov qword ptr [rbx], r15
	call is_valid_pointer
	test eax, eax
	je .L1375e9
	mov rdi, r15
	xor esi, esi
	xor r14d, r14d
	call is_live_vehicle_pointer
	test eax, eax
	je .L1375e9
	mov eax, dword ptr [rsp + 8]
	mov dword ptr [rbx + 16], eax
	mov rax, qword ptr [rsp]
	mov qword ptr [rbx + 8], rax
	mov rax, qword ptr [rsp + 16]
	mov qword ptr [rbx + 20], rax
	mov eax, dword ptr [rsp + 24]
	mov dword ptr [rbx + 28], eax
	mov rdi, qword ptr [rbx]
	call get_ped_skeleton_data
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .L1375e2
	cmp dword ptr [rcx + 16], r13d
	jne .L1375e2
	mov rdi, qword ptr [rbx]
	shr r13, 32
	movzx esi, r13w
	call get_bone_tag_by_index
.L1375e2:
	mov dword ptr [rbx + 32], eax
	push 1
	pop r14
.L1375e9:
	mov eax, r14d
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size raycast_line, . - raycast_line
.endif

// Returns a validated data pointer from a ped component.
.ifndef FROM_C_get_ped_skeleton_data
	.section .text.get_ped_skeleton_data,"ax",@progbits
	.globl get_ped_skeleton_data
	.type get_ped_skeleton_data,@function
get_ped_skeleton_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, rdi
	mov edi, GAME_411450
	call get_entity_component_checked
	test rax, rax
	je .L1378a9
	mov rbx, qword ptr [rax + 24]
	jmp .L1378ab
.L1378a9:
	xor ebx, ebx
.L1378ab:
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
	.size get_ped_skeleton_data, . - get_ped_skeleton_data
.endif

// Returns the bone tag of a bone index of a ped.
.ifndef FROM_C_get_bone_tag_by_index
	.section .text.get_bone_tag_by_index,"ax",@progbits
	.globl get_bone_tag_by_index
	.type get_bone_tag_by_index,@function
get_bone_tag_by_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, esi
	call get_ped_skeleton_data
	test rax, rax
	je .L1378e8
	mov r15, qword ptr [rax + 408]
	jmp .L1378eb
.L1378e8:
	xor r15d, r15d
.L1378eb:
	mov rdi, r15
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .L137909
	mov r13, qword ptr [r15 + 40]
	test r13, r13
	je .L137909
	mov r12, qword ptr [r15 + 32]
	jmp .L13790f
.L137909:
	xor r13d, r13d
	xor r12d, r12d
.L13790f:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L13795c
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L13795c
	xor r14d, r14d
	mov eax, 0
	test ebx, ebx
	js .L137943
	mov eax, ebx
	imul rax, rax, 80
	movsx eax, word ptr [r13 + rax + 72]
	test eax, eax
	js .L137959
.L137943:
	movsx ecx, word ptr [r15 + 52]
	cmp eax, ecx
	jge .L13795c
	mov eax, eax
	imul rax, rax, 112
	mov r14d, dword ptr [r12 + rax + 8]
	jmp .L13795c
.L137959:
	xor r14d, r14d
.L13795c:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_bone_tag_by_index, . - get_bone_tag_by_index
.endif

// Returns the entity of a small index when its own index matches.
.ifndef FROM_C_get_entity_from_handle_index
	.section .text.get_entity_from_handle_index,"ax",@progbits
	.globl get_entity_from_handle_index
	.type get_entity_from_handle_index,@function
get_entity_from_handle_index:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	lea eax, [rbx - 1]
	cmp ax, 1022
	ja .L138725
	movzx edi, bx
	call get_vehicle_by_pool_index
	test rax, rax
	je .L138725
	mov rcx, rax
	xor eax, eax
	cmp bx, word ptr [rcx + 156]
	cmove rax, rcx
	jmp .L138727
.L138725:
	xor eax, eax
.L138727:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entity_from_handle_index, . - get_entity_from_handle_index
.endif

// Looks up one component's data for an entity in the game's component tables.
.ifndef FROM_C_get_entity_component_data
	.section .text.get_entity_component_data,"ax",@progbits
	.globl get_entity_component_data
	.type get_entity_component_data,@function
get_entity_component_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, dword ptr [rdi + 156]
	mov eax, 1297
	mov r14d, esi
	bextr eax, r15d, eax
	imul r12, rax, 568
	lea rdi, [r12 + GAME_EB6F710]
	call read_pointer_safely
	lea rdi, [r12 + GAME_EB6F720]
	mov rbx, rax
	call read_pointer_safely
	mov edx, dword ptr [r12 + GAME_EB6F704]
	test edx, edx
	je .L1388fd
	add r12, GAME_EB6F6F0
	mov ecx, r14d
	movzx ecx, byte ptr [r12 + rcx]
	cmp ecx, 255
	je .L1388fd
	cmp edx, ecx
	seta sil
	test rbx, rbx
	setne dil
	test rax, rax
	setne r8b
	and r8b, dil
	and r8b, sil
	cmp r8b, 1
	jne .L1388fd
	and r15d, 131071
	imul edx, r15d
	add edx, ecx
	movzx ebx, word ptr [rbx + 2*rdx]
	cmp rbx, 65535
	je .L1388fd
	shl ecx, 4
	imul rbx, qword ptr [rax + rcx + 8]
	add rbx, qword ptr [rax + rcx]
	mov rdi, rbx
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
	jmp .L1388ff
.L1388fd:
	xor eax, eax
.L1388ff:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_entity_component_data, . - get_entity_component_data
.endif

// Returns the pointer at offset 336 of an entity's component 77.
.ifndef FROM_C_get_component_item_list
	.section .text.get_component_item_list,"ax",@progbits
	.globl get_component_item_list
	.type get_component_item_list,@function
get_component_item_list:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	push 77
	pop rsi
	call get_entity_component_data
	xor ebx, ebx
	test rax, rax
	je .L138938
	mov r14, rax
	add rax, 336
	mov rdi, rax
	call read_pointer_safely
	mov edx, dword ptr [r14 + 332]
	jmp .L13893c
.L138938:
	xor eax, eax
	xor edx, edx
.L13893c:
	cmp edx, 201
	cmovae edx, ebx
	test rax, rax
	cmove edx, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_component_item_list, . - get_component_item_list
.endif

// Fills a struct with the pointers and count of an entity's component 97.
.ifndef FROM_C_read_item_component_info
	.section .text.read_item_component_info,"ax",@progbits
	.globl read_item_component_info
	.type read_item_component_info,@function
read_item_component_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, rsi
	mov rbx, rdi
	push 97
	pop rsi
	mov rdi, rax
	call get_entity_component_data
	test rax, rax
	je .L1389d6
	add rax, 24
	mov rdi, rax
	call read_pointer_safely
	test rax, rax
	je .L1389d6
	lea rdi, [rax + 352]
	mov r14, rax
	mov r13, rax
	call read_pointer_safely
	add r14, 408
	mov r12, rax
	mov rdi, r14
	call read_pointer_safely
	mov r15, rax
	mov qword ptr [rbx], r13
	test rax, rax
	je .L1389eb
	lea rdi, [r15 + 32]
	call read_pointer_safely
	mov r14, rax
	mov qword ptr [rbx + 8], rax
	lea rax, [rbx + 16]
	test r12, r12
	je .L138a23
	mov r13, r15
	mov qword ptr [rbp - 48], rax
	jmp .L138a03
.L1389d6:
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	vmovups xmmword ptr [rbx], xmm0
	and qword ptr [rbx + 16], 0
.L1389e6:
	xor r13d, r13d
	jmp .L138a2c
.L1389eb:
	and qword ptr [rbx + 8], 0
	lea rax, [rbx + 16]
	xor r13d, r13d
	test r12, r12
	je .L138a5c
	mov qword ptr [rbp - 48], rax
	xor r14d, r14d
.L138a03:
	add r12, 384
	mov rdi, r12
	call read_pointer_safely
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx], rax
	test r15, r15
	je .L1389e6
	mov r15, r13
	jmp .L138a27
.L138a23:
	and qword ptr [rax], 0
.L138a27:
	movsx r13d, word ptr [r15 + 52]
.L138a2c:
	and dword ptr [rbx + 28], 0
	lea eax, [r13 - 1]
	xor ecx, ecx
	cmp eax, 256
	mov rax, rbx
	cmovae r13d, ecx
	test r14, r14
	cmove r13d, ecx
	mov dword ptr [rbx + 24], r13d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L138a5c:
	and qword ptr [rax], 0
	xor r14d, r14d
	jmp .L138a2c
	.size read_item_component_info, . - read_item_component_info
.endif

// Returns a pointer from an entity's component 18 when it is in use.
.ifndef FROM_C_get_component_state_pointer
	.section .text.get_component_state_pointer,"ax",@progbits
	.globl get_component_state_pointer
	.type get_component_state_pointer,@function
get_component_state_pointer:
	push rbp
	mov rbp, rsp
	push 18
	pop rsi
	call get_entity_extension
	test rax, rax
	je .L138a8e
	cmp dword ptr [rax + 196], 0
	je .L138a8e
	add rax, 200
	mov rdi, rax
	pop rbp
	jmp read_pointer_safely
.L138a8e:
	xor eax, eax
	pop rbp
	ret
	.size get_component_state_pointer, . - get_component_state_pointer
.endif

// Reads one 32-bit entry from an array inside component data.
.ifndef FROM_C_read_indexed_component_value
	.section .text.read_indexed_component_value,"ax",@progbits
	.globl read_indexed_component_value
	.type read_indexed_component_value,@function
read_indexed_component_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .L138e75
	mov eax, esi
	mov r14d, edx
	add rdi, rax
	call read_pointer_safely
	test rax, rax
	je .L138e75
	movsxd rcx, r14d
	mov ebx, dword ptr [rax + 4*rcx]
.L138e75:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_indexed_component_value, . - read_indexed_component_value
.endif

// Returns a float field when it is positive and below a million.
.ifndef FROM_C_get_sane_component_float
	.section .text.get_sane_component_float,"ax",@progbits
	.globl get_sane_component_float
	.type get_sane_component_float,@function
get_sane_component_float:
	vmovss xmm0, dword ptr [rdi + 16]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm2, xmm0, dword ptr [rip + int_2404f4]
	vcmpltss xmm1, xmm1, xmm0
	vandps xmm0, xmm2, xmm0
	vandps xmm0, xmm1, xmm0
	ret
	.size get_sane_component_float, . - get_sane_component_float
.endif

// Follows validated pointers to the hash of an item's selected entry.
.ifndef FROM_C_get_item_definition_hash
	.section .text.get_item_definition_hash,"ax",@progbits
	.globl get_item_definition_hash
	.type get_item_definition_hash,@function
get_item_definition_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	call read_pointer_safely
	xor ebx, ebx
	test rax, rax
	je .L138f06
	add r14, 8
	mov r15, rax
	mov rdi, r14
	call read_pointer_safely
	lea rdi, [r15 + 8]
	mov r14, rax
	call read_pointer_safely
	mov r12, rax
	test r14, r14
	jne .L138ef0
	add r15, 16
	mov rdi, r15
	call read_pointer_safely
	lea r14, [rax + 8]
	test rax, rax
	cmove r14, rax
.L138ef0:
	xor r15d, r15d
	test r12, r12
	je .L138f0f
	add r12, 48
	mov rdi, r12
	call read_pointer_safely
	jmp .L138f11
.L138f06:
	xor ecx, ecx
	xor eax, eax
	xor r15d, r15d
	jmp .L138f20
.L138f0f:
	xor eax, eax
.L138f11:
	test r14, r14
	je .L138f1e
	mov r15d, dword ptr [r14 + 4]
	mov cl, 1
	jmp .L138f20
.L138f1e:
	xor ecx, ecx
.L138f20:
	test cl, cl
	je .L138f3c
	test rax, rax
	je .L138f3c
	cmp r15d, 255
	ja .L138f3c
	mov ecx, r15d
	imul rcx, rcx, 24
	mov ebx, dword ptr [rax + rcx]
.L138f3c:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_item_definition_hash, . - get_item_definition_hash
.endif

// Checks whether entry N of a list is 0xFFFF.
.ifndef FROM_C_is_item_entry_empty
	.section .text.is_item_entry_empty,"ax",@progbits
	.globl is_item_entry_empty
	.type is_item_entry_empty,@function
is_item_entry_empty:
	mov rcx, qword ptr [rdi + 16]
	test rcx, rcx
	je .L139039
	movsxd rdx, esi
	xor eax, eax
	cmp word ptr [rcx + 2*rdx], -1
	sete al
	ret
.L139039:
	xor eax, eax
	ret
	.size is_item_entry_empty, . - is_item_entry_empty
.endif

// Checks whether an entity has a particular component.
.ifndef FROM_C_has_vehicle_component
	.section .text.has_vehicle_component,"ax",@progbits
	.globl has_vehicle_component
	.type has_vehicle_component,@function
has_vehicle_component:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	mov edi, GAME_6865F0
	call get_entity_component_checked
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size has_vehicle_component, . - has_vehicle_component
.endif

// Thunk to the helper that makes a script handle for an entity.
.ifndef FROM_C_get_entity_script_handle_13cb88
	.section .text.get_entity_script_handle_13cb88,"ax",@progbits
	.globl get_entity_script_handle_13cb88
	.type get_entity_script_handle_13cb88,@function
get_entity_script_handle_13cb88:
	jmp get_entity_script_handle
	.size get_entity_script_handle_13cb88, . - get_entity_script_handle_13cb88
.endif

// Unsure: runs a shape test through the game and returns its result code.
.ifndef FROM_C_probe_for_ground_or_obstacle
	.section .text.probe_for_ground_or_obstacle,"ax",@progbits
	.globl probe_for_ground_or_obstacle
	.type probe_for_ground_or_obstacle,@function
probe_for_ground_or_obstacle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov r12, rdi
	mov edi, GAME_DB000C0
	mov rbx, rdx
	mov r15, rsi
	call read_game_global_pointer
	mov r14, rax
	movabs rcx, 4575657221408423936
	mov qword ptr [rbp - 48], rcx
	push -2
	pop rax
	test r14, r14
	je .L144e5c
	mov ecx, dword ptr [r14 + 24]
	cmp ecx, dword ptr [r14 + 28]
	je .L144e5c
	lea r13, [rbp - 48]
	mov rdi, r13
	call get_player_facing_direction
	vmovd xmm2, dword ptr [rip + is_ground_probe_wanted]
	vxorps xmm0, xmm0, xmm0
	vmovsd xmm1, qword ptr [rip + spooner_aim_position]
	vxorps xmm3, xmm3, xmm3
	movabs rax, -4290772993
	lea rdi, [rip + game_objects_int_2eb490]
	vmovaps ymmword ptr [rip + game_objects_block_2eb3c0], ymm0
	vmovaps ymmword ptr [rip + game_objects_block_2eb3e0], ymm0
	vmovaps ymmword ptr [rip + game_objects_block_2eb400], ymm0
	vmovaps ymmword ptr [rip + game_objects_block_2eb420], ymm0
	vmovaps ymmword ptr [rip + game_objects_block_2eb440], ymm0
	vmovaps ymmword ptr [rip + game_objects_block_2eb460], ymm0
	vmovsd xmm0, qword ptr [r13]
	vmovaps xmmword ptr [rip + game_objects_block_2eb480], xmm3
	vpbroadcastd xmm2, xmm2
	vpslld xmm2, xmm2, 31
	vblendvps xmm0, xmm0, xmm1, xmm2
	vbroadcastss xmm2, dword ptr [r12 + 8]
	vmovlhps xmm1, xmm3, xmm0
	vmovlps xmm2, xmm2, qword ptr [r12]
	and dword ptr [rip + game_objects_int_2eb490], 0
	vmovups xmmword ptr [rip + game_objects_data_2eb3d8], xmm1
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vextractps dword ptr [rip + game_objects_data_2eb3d0], xmm0, 1
	vxorps xmm1, xmm0, xmm1
	vmovss dword ptr [rip + game_objects_data_2eb3d4], xmm1
	vmovups xmmword ptr [rip + game_objects_data_2eb3e8], xmm3
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vshufps xmm1, xmm2, xmm2, 36
	vmovlps qword ptr [rip + game_objects_data_2eb3f8], xmm3
	vmovaps xmmword ptr [rip + game_objects_block_2eb400], xmm1
	mov byte ptr [rip + game_objects_data_2eb410], 2
	mov qword ptr [rip + game_objects_data_2eb414], rax
	mov eax, GAME_CODE_561A70
	mov dword ptr [rip + game_objects_data_2eb41c], 4194303
	mov qword ptr [rip + game_objects_block_2eb420], r15
	mov qword ptr [rip + game_objects_data_2eb428], 131071
	mov dword ptr [rip + game_objects_data_2eb430], 5
	mov dword ptr [rip + game_objects_data_2eb438], 1065353216
	vzeroupper
	call rax
	mov eax, dword ptr [rip + game_objects_int_2eb490]
	vpcmpeqd xmm0, xmm0, xmm0
	mov rdi, r14
	lea rsi, [rip + game_objects_block_2eb3c0]
	xor edx, edx
	lea rcx, [rip + game_objects_block_2eb480]
	mov r8, rbx
	mov dword ptr [rip + game_objects_data_2eb43c], eax
	vmovdqu xmmword ptr [rip + game_objects_data_2eb448], xmm0
	movabs rax, 60129542143
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rip + game_objects_data_2eb458], rax
	mov word ptr [rip + game_objects_data_2eb461], 2081
	mov word ptr [rip + game_objects_data_2eb478], 1
	vmovdqu xmmword ptr [rbx], xmm0
	or dword ptr [rbx + 4], -1
	vpxor xmm0, xmm0, xmm0
	mov eax, GAME_CODE_1FD8210
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vmovdqu ymmword ptr [rsp + 96], ymm0
	vmovdqu ymmword ptr [rsp + 64], ymm0
	vmovdqu ymmword ptr [rsp + 32], ymm0
	vmovdqu ymmword ptr [rsp], ymm0
	vzeroupper
	call rax
	mov dword ptr [rbx + 4], eax
.L144e5c:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size probe_for_ground_or_obstacle, . - probe_for_ground_or_obstacle
.endif

// Unsure: thunk to a math helper used for a heading.
.ifndef FROM_C_get_matrix_heading
	.section .text.get_matrix_heading,"ax",@progbits
	.globl get_matrix_heading
	.type get_matrix_heading,@function
get_matrix_heading:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovss xmm1, dword ptr [rdi + 8]
	vmovss xmm0, dword ptr [rdi]
	vmulss xmm2, xmm1, dword ptr [rdi + 12]
	vfmsub231ss xmm2, xmm0, dword ptr [rdi + 4]
	lea rdi, [rbp - 12]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rip + int_23fd6c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xd5,0x9d,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xcc,0x9e,0x0f,0x00
.endif
	vaddss xmm2, xmm2, xmm2
	vmovss dword ptr [rdi], xmm2
	vmovss dword ptr [rdi + 4], xmm0
	and dword ptr [rdi + 8], 0
	call get_heading_from_vector
	add rsp, 16
	pop rbp
	ret
	.size get_matrix_heading, . - get_matrix_heading
.endif

// Reads the per-entity byte of a pool by entity index.
.ifndef FROM_C_get_entity_pool_byte
	.section .text.get_entity_pool_byte,"ax",@progbits
	.globl get_entity_pool_byte
	.type get_entity_pool_byte,@function
get_entity_pool_byte:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	test rax, rax
	je .L145fb0
	mov ecx, dword ptr [rbx + 156]
	and ecx, 131071
	movzx eax, byte ptr [rax + rcx]
	jmp .L145fb2
.L145fb0:
	xor eax, eax
.L145fb2:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entity_pool_byte, . - get_entity_pool_byte
.endif

// Unsure: calls a game function on an object when not null.
.ifndef FROM_C_call_game_if_object
	.section .text.call_game_if_object,"ax",@progbits
	.globl call_game_if_object
	.type call_game_if_object,@function
call_game_if_object:
	test rdi, rdi
	je .L1474f0
	push 1
	pop rsi
	mov eax, GAME_CODE_6C8510
	xor edx, edx
	jmp rax
.L1474f0:
	xor eax, eax
	ret
	.size call_game_if_object, . - call_game_if_object
.endif

// Unsure: binary searches a built-in table of 1609 entries for a hash.
.ifndef FROM_C_find_hash_table_entry
	.section .text.find_hash_table_entry,"ax",@progbits
	.globl find_hash_table_entry
	.type find_hash_table_entry,@function
find_hash_table_entry:
	xor eax, eax
	mov edx, 1608
	lea rcx, [rip + data_273090]
	xor esi, esi
.L14c9f3:
	cmp esi, edx
	jg .L14ca23
	lea r8d, [rsi + rdx]
	shr r8d
	imul r9, r8, 12
	mov r10d, dword ptr [r9 + rcx]
	cmp r10d, edi
	je .L14ca1d
	jb .L14ca15
	dec r8d
	mov edx, r8d
	jmp .L14c9f3
.L14ca15:
	inc r8d
	mov esi, r8d
	jmp .L14c9f3
.L14ca1d:
	add rcx, r9
	mov rax, rcx
.L14ca23:
	ret
	.size find_hash_table_entry, . - find_hash_table_entry
.endif

// Moves an entity to a position through a native.
.ifndef FROM_C_set_entity_coords
	.section .text.set_entity_coords,"ax",@progbits
	.globl set_entity_coords
	.type set_entity_coords,@function
set_entity_coords:
	mov rcx, rsi
	mov rsi, rdi
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	xor r9d, r9d
	jmp call_native_with_position
	.size set_entity_coords, . - set_entity_coords
.endif

// Checks an entity is a ped or a vehicle.
.ifndef FROM_C_is_ped_or_vehicle
	.section .text.is_ped_or_vehicle,"ax",@progbits
	.globl is_ped_or_vehicle
	.type is_ped_or_vehicle,@function
is_ped_or_vehicle:
	test rdi, rdi
	je .L14e4f9
	cmp byte ptr [rdi + 48], 3
	je is_ped_safe_to_use
	jmp is_entity_vehicle
.L14e4f9:
	xor eax, eax
	ret
	.size is_ped_or_vehicle, . - is_ped_or_vehicle
.endif

// Freezes or unfreezes an entity through a native.
.ifndef FROM_C_set_entity_frozen
	.section .text.set_entity_frozen,"ax",@progbits
	.globl set_entity_frozen
	.type set_entity_frozen,@function
set_entity_frozen:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 32]
	mov ecx, esi
	vmovaps xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], rcx
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 64]
	vmovups ymmword ptr [rcx], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rax
	vzeroupper
	call call_native_guarded
	add rsp, 64
	pop rbp
	ret
	.size set_entity_frozen, . - set_entity_frozen
.endif

// Sets an entity's velocity through a native.
.ifndef FROM_C_set_entity_velocity_14ed36
	.section .text.set_entity_velocity_14ed36,"ax",@progbits
	.globl set_entity_velocity_14ed36
	.type set_entity_velocity_14ed36,@function
set_entity_velocity_14ed36:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm3, xmmword ptr [rdi]
	lea rsi, [rbp - 32]
	vmovaps xmmword ptr [rsi], xmm3
	vmovss dword ptr [rsi + 16], xmm0
	vmovss dword ptr [rsi + 20], xmm1
	vmovss dword ptr [rsi + 24], xmm2
	and dword ptr [rsi + 28], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size set_entity_velocity_14ed36, . - set_entity_velocity_14ed36
.endif

// Calls a function for every pool entity within a radius.
.ifndef FROM_C_for_entities_near_point
	.section .text.for_entities_near_point,"ax",@progbits
	.globl for_entities_near_point
	.type for_entities_near_point,@function
for_entities_near_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov qword ptr [rbp - 80], rdi
	mov edi, GAME_EB99520
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], rdx
	mov r15, rsi
	vmovss dword ptr [rbp - 44], xmm0
	call read_game_global_pointer
	test rax, rax
	je .L14edc3
	mov rsi, qword ptr [rax + 32]
	mov r13, rax
	test rsi, rsi
	je .L14edc3
	mov r12d, dword ptr [r13 + 12]
	lea eax, [r12 - 32768]
	cmp eax, 4294934529
	jae .L14edd2
.L14edc3:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14edd2:
	vmovss xmm0, dword ptr [rbp - 44]
	mov r14d, r12d
	mov qword ptr [rbp - 56], rsi
	shr r14d, 3
	inc r14d
	vmulss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 44], xmm0
.L14edee:
	sub r14d, 1
	jb .L14edc3
	mov eax, dword ptr [r15]
	xor edx, edx
	lea ecx, [rax + 1]
	mov dword ptr [r15], ecx
	div r12d
	mov eax, dword ptr [rsi + 4*rdx]
	not eax
	test eax, 131071
	jne .L14edee
	mov ebx, dword ptr [r13 + 8]
	imul rbx, rdx
	add rbx, qword ptr [r13]
	cmp byte ptr [rbx + 48], 4
	jne .L14edee
	cmp qword ptr [rbx + 32], 0
	je .L14edee
	mov rsi, qword ptr [rbp - 80]
	mov rdi, rbx
	lea rdx, [rbp - 92]
	call get_squared_distance_to_entity
	vucomiss xmm0, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 56]
	ja .L14edee
	mov rdi, rbx
	call find_archetype_by_name
	mov rsi, qword ptr [rbp - 56]
	test rax, rax
	je .L14edee
	mov rdx, qword ptr [rbp - 72]
	mov rdi, rbx
	mov rsi, rax
	call qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
	jmp .L14edee
	.size for_entities_near_point, . - for_entities_near_point
.endif

// Looks up a key in one of the game's grouped hash maps.
.ifndef FROM_C_find_in_game_hash_map
	.section .text.find_in_game_hash_map,"ax",@progbits
	.globl find_in_game_hash_map
	.type find_in_game_hash_map,@function
find_in_game_hash_map:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 48], rdx
	mov ebx, ecx
	mov r15, rsi
	mov r14d, dword ptr [rdi]
	mov rdi, qword ptr [rdi + 8]
	mov r13d, r14d
	mov qword ptr [rbp - 64], rdi
	add r13d, -1
	setb r12b
	call is_valid_pointer
	and al, r12b
	cmp al, 1
	jne .L14fdfc
	blsr eax, r14d
	setne al
	cmp r14d, 65537
	setae cl
	or cl, al
	je .L14fe0d
.L14fdfc:
	xor eax, eax
.L14fdfe:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14fe0d:
	mov rax, qword ptr [rbp - 48]
	mov ecx, r15d
	mov esi, r15d
	shr ecx, 7
	and esi, 127
	mov edx, eax
	shl eax, 4
	add eax, 16
	mov qword ptr [rbp - 48], rax
	xor eax, eax
.L14fe2b:
	cmp eax, r14d
	je .L14fdfc
	and ecx, r13d
	mov dword ptr [rbp - 52], eax
	mov rdi, qword ptr [rbp - 64]
	xor r9d, r9d
	xor r10d, r10d
	mov eax, ecx
	imul rax, qword ptr [rbp - 48]
	lea r8, [rdi + rax]
	lea rax, [rdi + rax + 16]
.L14fe50:
	cmp r10, 16
	je .L14fe8c
	movzx r12d, byte ptr [r8 + r10]
	xor r11d, r11d
	cmp r12d, 128
	sete dil
	cmp esi, r12d
	jne .L14fe7e
	test ebx, ebx
	je .L14fe79
	cmp qword ptr [rax], r15
	je .L14fdfe
	jmp .L14fe7e
.L14fe79:
	cmp dword ptr [rax], r15d
	je .L14fdfe
.L14fe7e:
	mov r11b, dil
	inc r10
	add rax, rdx
	or r9d, r11d
	jmp .L14fe50
.L14fe8c:
	test r9d, r9d
	jne .L14fdfc
	mov eax, dword ptr [rbp - 52]
	inc ecx
	inc eax
	jmp .L14fe2b
	.size find_in_game_hash_map, . - find_in_game_hash_map
.endif

// Unsure: returns a record's resource only when no other record shares it.
.ifndef FROM_C_get_unshared_record_resource
	.section .text.get_unshared_record_resource,"ax",@progbits
	.globl get_unshared_record_resource
	.type get_unshared_record_resource,@function
get_unshared_record_resource:
	lea eax, [rcx - 97]
	cmp eax, 399
	jae .L151177
	xor eax, eax
	ret
.L151177:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	mov r15d, esi
	mov rbx, rdi
	sete al
	cmp esi, 65
	setae sil
	or sil, al
	cmp edx, r15d
	setae al
	or al, sil
	jne .L1511fe
	mov r12d, edx
	imul rax, r12, 576
	cmp dword ptr [rbx + rax], 194566570
	jne .L1511fe
	add rax, rbx
	mov r13d, ecx
	cmp word ptr [rax + r13 + 8], 1
	jne .L1511fe
	mov r14, qword ptr [rax + r13]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1511fe
	add rbx, r13
	mov ecx, r15d
	xor edx, edx
.L1511e0:
	cmp rcx, rdx
	je .L15120f
	cmp r12, rdx
	je .L1511f2
	mov rax, qword ptr [rbx]
	cmp rax, r14
	je .L15120f
.L1511f2:
	inc rdx
	add rbx, 576
	jmp .L1511e0
.L1511fe:
	xor eax, eax
.L151200:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L15120f:
	add r14, 16
	xor eax, eax
	cmp rdx, rcx
	cmovae rax, r14
	jmp .L151200
	.size get_unshared_record_resource, . - get_unshared_record_resource
.endif

// Deletes an entity unless it is the player, and clears the handle.
.ifndef FROM_C_delete_spawned_entity
	.section .text.delete_spawned_entity,"ax",@progbits
	.globl delete_spawned_entity
	.type delete_spawned_entity,@function
delete_spawned_entity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call get_entity_from_handle
	test rax, rax
	je .L153539
	cmp byte ptr [rax + 48], 3
	mov r14, rax
	jne .L153539
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	cmp r14, rax
	je .L153539
	mov rdi, r14
	call remove_entity_from_world
.L153539:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
	pop rbx
	pop r14
	pop rbp
	ret
	.size delete_spawned_entity, . - delete_spawned_entity
.endif

// Returns a live pool entry of the wanted type.
.ifndef FROM_C_get_typed_pool_entry
	.section .text.get_typed_pool_entry,"ax",@progbits
	.globl get_typed_pool_entry
	.type get_typed_pool_entry,@function
get_typed_pool_entry:
	mov rax, qword ptr [rdi + 32]
	test rax, rax
	je .L153584
	cmp esi, dword ptr [rdi + 12]
	jae .L153584
	mov ecx, esi
	mov eax, dword ptr [rax + 4*rcx]
	not eax
	test eax, 131071
	jne .L153584
	mov esi, dword ptr [rdi + 8]
	mov rax, qword ptr [rdi]
	imul rsi, rcx
	movzx ecx, byte ptr [rax + rsi + 48]
	cmp edx, ecx
	jne .L153584
	add rax, rsi
	mov rcx, qword ptr [rax + 32]
	test rcx, rcx
	cmove rax, rcx
	ret
.L153584:
	xor eax, eax
	ret
	.size get_typed_pool_entry, . - get_typed_pool_entry
.endif

// Deletes the entity of a handle and clears the handle.
.ifndef FROM_C_delete_entity_by_handle_15446a
	.section .text.delete_entity_by_handle_15446a,"ax",@progbits
	.globl delete_entity_by_handle_15446a
	.type delete_entity_by_handle_15446a,@function
delete_entity_by_handle_15446a:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r15, rsi
	mov rbx, rdi
	call get_entity_from_handle
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 64]
	mov rdi, r15
	mov r14, rax
	vmovaps xmmword ptr [rsi + 16], xmm0
	call get_ped_vehicle
	test r14, r14
	je .L1544c3
	cmp byte ptr [r14 + 48], 2
	jne .L1544c3
	lea rdi, [rbp - 64]
	call get_entity_from_handle
	cmp r14, rax
	je .L1544d9
	cmp byte ptr [r14 + 48], 2
	jne .L1544c3
	mov rdi, r14
	call remove_entity_from_world
.L1544c3:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
	push 1
	pop rax
.L1544ce:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L1544d9:
	xor eax, eax
	jmp .L1544ce
	.size delete_entity_by_handle_15446a, . - delete_entity_by_handle_15446a
.endif

// Unsure: builds a small event record and hands it to a game function.
.ifndef FROM_C_send_ped_script_event
	.section .text.send_ped_script_event,"ax",@progbits
	.globl send_ped_script_event
	.type send_ped_script_event,@function
send_ped_script_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov r15d, edx
	mov r12d, esi
	mov r14, rdi
	call get_scratch_record
	vcvtsi2ss xmm0, xmm15, r15d
	mov rbx, rax
	mov esi, 1690524213
	mov edi, 1514917833
	mov ecx, 3163816904
	add rax, 64
	and dword ptr [rbx + 72], 0
	test r12d, r12d
	lea rdx, [rcx + 749830495]
	cmove edi, esi
	lea rsi, [rbp - 96]
	mov dword ptr [rbx + 64], edi
	mov edi, 1119201898
	cmove rdi, rdx
	vmovss dword ptr [rbx + 68], xmm0
	mov qword ptr [rsi], GAME_A647FF0
	mov qword ptr [rsi + 16], rcx
	and qword ptr [rsi + 8], 0
	add rcx, 1131150393
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 24], rdi
	mov qword ptr [rsi + 32], rcx
	mov qword ptr [rsi + 40], rax
	vmovaps xmmword ptr [rsi + 48], xmm0
	push 64
	pop rdx
	mov rdi, rbx
	call memcpy
	lea rdi, [rbx + 76]
	push 2
	pop rcx
	mov eax, GAME_CODE_24D8E20
	mov rsi, r14
	mov rdx, rbx
	call rax
	mov ecx, dword ptr [rbx + 76]
	xor eax, eax
	test ecx, ecx
	je .L1569b6
	cmp ecx, dword ptr [GAME_DB96260]
	cmovne eax, ecx
.L1569b6:
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size send_ped_script_event, . - send_ped_script_event
.endif

// Returns the min and max corners of an entity's model.
.ifndef FROM_C_get_entity_bounds
	.section .text.get_entity_bounds,"ax",@progbits
	.globl get_entity_bounds
	.type get_entity_bounds,@function
get_entity_bounds:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	vbroadcastss xmm0, dword ptr [rip + int_240848]
	vbroadcastss xmm1, dword ptr [rip + int_2407e0]
	mov rbx, rdx
	mov r14, rsi
	vmovlps qword ptr [rsi], xmm0
	vmovlps qword ptr [rdx], xmm1
	mov dword ptr [rsi + 8], 3212836864
	mov dword ptr [rdx + 8], 1061997773
	movzx eax, byte ptr [rdi + 48]
	cmp eax, 4
	je .L157c14
	cmp eax, 3
	jne .L157c3e
	test byte ptr [rdi + 176], 16
	je .L157c57
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 176]
	test rax, rax
	je .L157c57
	mov r12, qword ptr [rax]
	mov rdi, qword ptr [rax + 24]
	mov r15d, dword ptr [rax + 472]
	jmp .L157c5f
.L157c14:
	mov r15, qword ptr [rdi + 56]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L157dce
	cmp r15, qword ptr [rip + data_2e3880]
	je .L157dd3
	mov r15, qword ptr [r15 + 8]
	jmp .L157dda
.L157c3e:
	mov r15, qword ptr [rdi + 32]
	mov rdi, r15
	call is_valid_pointer
	lea rcx, [r15 + 48]
	add r15, 64
	jmp .L157dff
.L157c57:
	xor edi, edi
	xor r12d, r12d
	xor r15d, r15d
.L157c5f:
	test r12, r12
	setne al
	test rdi, rdi
	setne cl
	and cl, al
	lea eax, [r15 - 1]
	cmp eax, 4095
	setb al
	and al, cl
	cmp al, 1
	jne .L157c86
	call get_drawable_bounds_cache
	jmp .L157c88
.L157c86:
	xor eax, eax
.L157c88:
	and dword ptr [rbp - 40], 0
	and qword ptr [rbp - 48], 0
	and dword ptr [rbp - 56], 0
	and qword ptr [rbp - 64], 0
	test rax, rax
	je .L157e75
	vmovss xmm0, dword ptr [rip + int_23ffe0]
	movzx edi, word ptr [rax + 18]
	imul ecx, r15d, 96
	imul edx, r15d, 48
	xor esi, esi
	lea rcx, [r12 + rcx + 48]
	lea rdx, [r12 + rdx + 64]
	test di, di
	cmovle edi, esi
	xor r8d, r8d
	movzx edi, di
.L157ccf:
	cmp r8, rdi
	je .L157d7f
	movzx r9d, word ptr [rax + 2*r8 + 22]
	movsx r9d, word ptr [rcx + 2*r9]
	cmp r15d, r9d
	jbe .L157d77
	mov r10d, r9d
	sar r10d, 31
	andn r9d, r10d, r9d
	imul r9d, r9d, 48
	add r9, rdx
	vmovss xmm2, dword ptr [r9 + 4]
	vmovss xmm1, dword ptr [r9]
	vmovss xmm3, dword ptr [r9 + 8]
	vmulss xmm2, xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vfmadd213ss xmm3, xmm3, xmm2
	vucomiss xmm0, xmm3
	jbe .L157d77
	xor r10d, r10d
.L157d27:
	cmp r10, 3
	je .L157d75
	test esi, esi
	je .L157d5c
	vmovss xmm1, dword ptr [rbp + 4*r10 - 48]
	vmovss xmm2, dword ptr [r9 + 4*r10]
	vminss xmm1, xmm1, xmm2
	vmovss dword ptr [rbp + 4*r10 - 48], xmm1
	vmovss xmm1, dword ptr [rbp + 4*r10 - 64]
	vucomiss xmm1, xmm2
	ja .L157d69
	vmovaps xmm1, xmm2
	jmp .L157d69
.L157d5c:
	vmovss xmm1, dword ptr [r9 + 4*r10]
	vmovss dword ptr [rbp + 4*r10 - 48], xmm1
.L157d69:
	vmovss dword ptr [rbp + 4*r10 - 64], xmm1
	inc r10
	jmp .L157d27
.L157d75:
	inc esi
.L157d77:
	inc r8
	jmp .L157ccf
.L157d7f:
	cmp esi, 4
	jl .L157e75
	vmovss xmm0, dword ptr [rip + int_240398]
	xor eax, eax
	lea rcx, [rip + game_objects_data_244780]
.L157d99:
	cmp rax, 12
	je .L157e75
	vaddss xmm1, xmm0, dword ptr [rbp + rax - 48]
	xor edx, edx
	cmp rax, 8
	sete dl
	vmovss dword ptr [r14 + rax], xmm1
	vmovss xmm1, dword ptr [rcx + 4*rdx]
	vaddss xmm1, xmm1, dword ptr [rbp + rax - 64]
	vmovss dword ptr [rbx + rax], xmm1
	add rax, 4
	jmp .L157d99
.L157dce:
	xor r15d, r15d
	jmp .L157dda
.L157dd3:
	mov r15, qword ptr [rip + data_2e3888]
.L157dda:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L157dec
	mov r15, qword ptr [r15 + 32]
	jmp .L157def
.L157dec:
	xor r15d, r15d
.L157def:
	mov rdi, r15
	call is_valid_pointer
	lea rcx, [r15 + 48]
	add r15, 32
.L157dff:
	vmovss xmm0, dword ptr [rip + int_24068c]
	vmovss xmm1, dword ptr [rip + int_23fd8c]
	xor edx, edx
	test eax, eax
	mov dword ptr [r14 + 8], 3197737370
	mov dword ptr [rbx + 8], 1050253722
	cmove r15, rdx
	cmove rcx, rdx
	xor edx, edx
.L157e2c:
	cmp rdx, 3
	je .L157e5b
	xor eax, eax
	test rcx, rcx
	je .L157e78
	vmovss xmm2, dword ptr [rcx + 4*rdx]
	vucomiss xmm2, xmm0
	jb .L157e78
	vmovss xmm3, dword ptr [r15 + 4*rdx]
	vucomiss xmm1, xmm3
	jb .L157e78
	inc rdx
	vucomiss xmm3, xmm2
	jae .L157e2c
	jmp .L157e78
.L157e5b:
	mov eax, dword ptr [rcx + 8]
	mov dword ptr [r14 + 8], eax
	mov rax, qword ptr [rcx]
	mov qword ptr [r14], rax
	mov eax, dword ptr [r15 + 8]
	mov dword ptr [rbx + 8], eax
	mov rax, qword ptr [r15]
	mov qword ptr [rbx], rax
.L157e75:
	push 1
	pop rax
.L157e78:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_entity_bounds, . - get_entity_bounds
.endif

// Unsure: builds and caches per-model data while skipping parts by name.
.ifndef FROM_C_get_drawable_bounds_cache
	.section .text.get_drawable_bounds_cache,"ax",@progbits
	.globl get_drawable_bounds_cache
	.type get_drawable_bounds_cache,@function
get_drawable_bounds_cache:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	movzx eax, word ptr [rdi + 108]
	mov r10, qword ptr [rdi + 40]
	mov rbx, qword ptr [rip + drawable_bounds_cache]
	mov word ptr [rbp - 42], ax
	movzx r11d, ax
	xor eax, eax
	movzx ecx, word ptr [rbp - 42]
.L157f21:
	cmp rax, 2304
	je .L157f49
	cmp qword ptr [rbx + rax], rdi
	jne .L157f41
	cmp qword ptr [rbx + rax + 8], r10
	jne .L157f41
	cmp word ptr [rbx + rax + 16], cx
	je .L1580fd
.L157f41:
	add rax, 144
	jmp .L157f21
.L157f49:
	mov eax, dword ptr [rip + int_2ed5b0]
	lea ecx, [rax + 1]
	and eax, 15
	imul rax, rax, 144
	mov dword ptr [rip + int_2ed5b0], ecx
	and qword ptr [rbx + rax], 0
	test r10, r10
	mov dword ptr [rbx + rax + 18], 4294901760
	sete cl
	cmp word ptr [rbp - 42], 2049
	setae dl
	or dl, cl
	je .L157f89
	xor ebx, ebx
	jmp .L158100
.L157f89:
	add rbx, rax
	xor eax, eax
	xor edx, edx
	mov qword ptr [rbp - 72], rdi
	mov qword ptr [rbp - 64], r10
	mov qword ptr [rbp - 56], r11
.L157f9c:
	cmp rdx, r11
	je .L1580ec
	cmp ax, 40
	jge .L1580ec
	imul r12, rdx, 80
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 80], rdx
	mov r15, qword ptr [r10 + r12 + 48]
	test r15, r15
	je .L157fea
	cmp byte ptr [r15], 83
	jne .L157fea
	cmp byte ptr [r15 + 1], 75
	jne .L157fea
	cmp byte ptr [r15 + 2], 69
	jne .L157fea
	cmp byte ptr [r15 + 3], 76
	jne .L157fea
	cmp byte ptr [r15 + 4], 95
	sete al
	jmp .L157fec
.L157fea:
	xor eax, eax
.L157fec:
	lea r14, [rip + game_objects_data_279830]
	xor r13d, r13d
.L157ff6:
	test al, 1
	je .L158023
	cmp r13, 11
	jae .L158023
	movsxd rsi, dword ptr [r14]
	lea rax, [rip + game_objects_data_279830]
	mov rdi, r15
	add rsi, rax
	call contains_substring
	test eax, eax
	sete al
	inc r13
	add r14, 4
	jmp .L157ff6
.L158023:
	test al, 1
	je .L158086
	mov r14, qword ptr [rbp - 88]
	xor ecx, ecx
	mov eax, 0
	test r14w, r14w
	cmovg eax, r14d
	movzx edx, ax
	push -1
	pop rax
	mov rdi, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 64]
	mov r11, qword ptr [rbp - 56]
.L15804c:
	movsx esi, word ptr [r10 + r12 + 70]
	test esi, esi
	js .L15809c
	cmp esi, r11d
	jge .L15809c
	test eax, eax
	jns .L15809c
	cmp ecx, 63
	ja .L15809c
	xor r9d, r9d
.L158067:
	cmp rdx, r9
	je .L15807e
	movzx r8d, word ptr [rbx + 2*r9 + 22]
	cmp r8d, esi
	cmove eax, r9d
	inc r9
	jmp .L158067
.L15807e:
	imul r12d, esi, 80
	inc ecx
	jmp .L15804c
.L158086:
	mov rdi, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 64]
	mov r11, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 80]
	jmp .L1580e4
.L15809c:
	cmp byte ptr [r15 + 5], 72
	jne .L1580c4
	cmp byte ptr [r15 + 6], 101
	jne .L1580c4
	cmp byte ptr [r15 + 7], 97
	jne .L1580c4
	cmp byte ptr [r15 + 8], 100
	jne .L1580c4
	cmp byte ptr [r15 + 9], 0
	jne .L1580c4
	mov word ptr [rbx + 20], r14w
.L1580c4:
	mov rdx, qword ptr [rbp - 80]
	movsx rcx, r14w
	mov word ptr [rbx + 2*rcx + 22], dx
	movsx rcx, word ptr [rbx + 18]
	mov byte ptr [rbx + rcx + 102], al
	movzx eax, word ptr [rbx + 18]
	inc eax
	mov word ptr [rbx + 18], ax
.L1580e4:
	inc rdx
	jmp .L157f9c
.L1580ec:
	movzx eax, word ptr [rbp - 42]
	mov qword ptr [rbx], rdi
	mov qword ptr [rbx + 8], r10
	mov word ptr [rbx + 16], ax
	jmp .L158100
.L1580fd:
	add rbx, rax
.L158100:
	mov rax, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_drawable_bounds_cache, . - get_drawable_bounds_cache
.endif

// Casts a ray and returns hit point, normal and entity.
.ifndef FROM_C_raycast_between_points
	.section .text.raycast_between_points,"ax",@progbits
	.globl raycast_between_points
	.type raycast_between_points,@function
raycast_between_points:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 160
	vxorps xmm1, xmm1, xmm1
	vxorps xmm0, xmm0, xmm0
	mov rbx, r9
	mov r14, r8
	mov eax, edx
	vmovups ymmword ptr [rbp - 128], ymm1
	vmovups ymmword ptr [rbp - 160], ymm1
	or dword ptr [rbp - 124], -1
	vmovaps xmmword ptr [rbp - 48], xmm0
	vmovups ymmword ptr [rbp - 192], ymm1
	vmovss xmm1, dword ptr [rdi + 8]
	vmovsd xmm2, qword ptr [rdi]
	vmovsd qword ptr [rbp - 96], xmm2
	vmovss dword ptr [rbp - 88], xmm1
	and dword ptr [rbp - 84], 0
	vmovss xmm1, dword ptr [rsi + 8]
	vmovsd xmm2, qword ptr [rsi]
	vmovsd qword ptr [rbp - 80], xmm2
	vmovss dword ptr [rbp - 72], xmm1
	and dword ptr [rbp - 68], 0
	mov qword ptr [rbp - 64], rax
	test rcx, rcx
	je .L158dc7
	vmovups xmm0, xmmword ptr [rcx]
.L158dc7:
	lea rsi, [rbp - 96]
	vmovups xmmword ptr [rsi + 40], xmm0
	push 8
	pop rdx
	lea r15, [rbp - 192]
	mov edi, NATIVE_START_EXPENSIVE_SYNCHRONOUS_SHAPE_TEST_LOS_PROBE
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov edi, dword ptr [r15]
	lea rsi, [rbp - 160]
	mov eax, GAME_CODE_29538D0
	call rax
	mov edi, GAME_EB99600
	mov r12d, eax
	call read_game_global_pointer
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .L158e29
	mov r15, qword ptr [r15 + 40]
	jmp .L158e2c
.L158e29:
	xor r15d, r15d
.L158e2c:
	cmp r12d, 2
	jne .L158e5a
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L158e5a
	mov ecx, dword ptr [rbp - 128]
	movzx eax, cx
	shr ecx, 16
	shl eax, 4
	movzx edx, word ptr [r15 + rax + 8]
	cmp ecx, edx
	jne .L158e5a
	mov r12, qword ptr [r15 + rax]
	jmp .L158e5d
.L158e5a:
	xor r12d, r12d
.L158e5d:
	mov rdi, r12
	call is_valid_pointer
	mov r15d, eax
	test eax, eax
	je .L158e77
	test byte ptr [r12 + 332], 1
	jne .L158e7c
.L158e77:
	xor r12d, r12d
	jmp .L158e81
.L158e7c:
	mov r12, qword ptr [r12 + 72]
.L158e81:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	test r14, r14
	je .L158ea6
	mov eax, dword ptr [rbp - 152]
	mov dword ptr [r14 + 8], eax
	mov rax, qword ptr [rbp - 160]
	mov qword ptr [r14], rax
.L158ea6:
	mov eax, dword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 144]
	mov dword ptr [rip + raycast_hit_position_z], eax
	mov qword ptr [rip + raycast_hit_position_xy], rcx
	test rbx, rbx
	je .L158ed8
	mov rdi, r12
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, r12
	mov qword ptr [rbx], rcx
.L158ed8:
	mov eax, r15d
	add rsp, 160
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size raycast_between_points, . - raycast_between_points
.endif

// Returns the game data for an entity's model, or zero.
.ifndef FROM_C_get_entity_model_data
	.section .text.get_entity_model_data,"ax",@progbits
	.globl get_entity_model_data
	.type get_entity_model_data,@function
get_entity_model_data:
	test rdi, rdi
	je .L15f3c8
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_9856F0
	jmp rax
.L15f3c8:
	xor eax, eax
	ret
	.size get_entity_model_data, . - get_entity_model_data
.endif

// Calls a model data getter and returns the result only if the pointer is valid.
.ifndef FROM_C_get_valid_model_data
	.section .text.get_valid_model_data,"ax",@progbits
	.globl get_valid_model_data
	.type get_valid_model_data,@function
get_valid_model_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rdi
	mov edi, dword ptr [rsi + 156]
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_valid_model_data, . - get_valid_model_data
.endif

// Returns the horizontal distance between two entities.
.ifndef FROM_C_get_flat_entity_distance
	.section .text.get_flat_entity_distance,"ax",@progbits
	.globl get_flat_entity_distance
	.type get_flat_entity_distance,@function
get_flat_entity_distance:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea r14, [rbp - 40]
	mov rbx, rsi
	mov rsi, r14
	call get_entity_coords_2d
	lea r15, [rbp - 32]
	mov rdi, rbx
	mov rsi, r15
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r14]
	vsubss xmm1, xmm1, dword ptr [r15 + 4]
	vsubss xmm0, xmm0, dword ptr [r15]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_flat_entity_distance, . - get_flat_entity_distance
.endif

// Validates a pool handle and returns its object if the type matches.
.ifndef FROM_C_resolve_script_handle_object
	.section .text.resolve_script_handle_object,"ax",@progbits
	.globl resolve_script_handle_object
	.type resolve_script_handle_object,@function
resolve_script_handle_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_EB58108
	call read_game_global_pointer
	test rax, rax
	lea ecx, [rbx + 1]
	mov r14, rax
	sete al
	cmp ecx, 2
	setb cl
	or cl, al
	jne .L164410
	mov r13d, ebx
	shr r13d, 8
	cmp r13d, dword ptr [r14 + 12]
	jae .L164410
	mov r12, qword ptr [r14 + 32]
	mov r15, qword ptr [r14]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L164410
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L164410
	mov eax, r13d
	mov ecx, dword ptr [r12 + 4*rax]
	andn edx, ecx, dword ptr [r14 + 40]
	jne .L164410
	shl ebx, 24
	xor ecx, ebx
	test ecx, 2130706432
	je .L164421
.L164410:
	xor eax, eax
.L164412:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L164421:
	mov ecx, dword ptr [r14 + 8]
	imul rcx, rax
	mov rbx, qword ptr [r15 + rcx + 24]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L164410
	xor eax, eax
	cmp qword ptr [rbx], GAME_A76CF10
	cmove rax, rbx
	jmp .L164412
	.size resolve_script_handle_object, . - resolve_script_handle_object
.endif

// Copies an entity's position and height into a buffer.
.ifndef FROM_C_get_entity_position_copy
	.section .text.get_entity_position_copy,"ax",@progbits
	.globl get_entity_position_copy
	.type get_entity_position_copy,@function
get_entity_position_copy:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r14 + 120]
	vmovss dword ptr [rbx + 8], xmm0
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_entity_position_copy, . - get_entity_position_copy
.endif

// Returns validated data fetched for an entity's model.
.ifndef FROM_C_get_entity_model_extra_data
	.section .text.get_entity_model_extra_data,"ax",@progbits
	.globl get_entity_model_extra_data
	.type get_entity_model_extra_data,@function
get_entity_model_extra_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_AC5720
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entity_model_extra_data, . - get_entity_model_extra_data
.endif

// Returns a pointer 24 bytes into the entity's sub object.
.ifndef FROM_C_get_physics_flags_pointer
	.section .text.get_physics_flags_pointer,"ax",@progbits
	.globl get_physics_flags_pointer
	.type get_physics_flags_pointer,@function
get_physics_flags_pointer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 56]
	mov rdi, rbx
	call is_valid_pointer
	add rbx, 24
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_physics_flags_pointer, . - get_physics_flags_pointer
.endif

// Checks an entity is within a distance of a point.
.ifndef FROM_C_is_entity_within_radius
	.section .text.is_entity_within_radius,"ax",@progbits
	.globl is_entity_within_radius
	.type is_entity_within_radius,@function
is_entity_within_radius:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea r15, [rbp - 36]
	mov rbx, rsi
	vmovss dword ptr [rbp - 28], xmm0
	mov r14, rdi
	mov rsi, r15
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss xmm0, dword ptr [r15]
	vmovss xmm2, dword ptr [r14 + 120]
	xor eax, eax
	vsubss xmm1, xmm1, dword ptr [rbx + 4]
	vsubss xmm0, xmm0, dword ptr [rbx]
	vsubss xmm2, xmm2, dword ptr [rbx + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 28]
	vfmadd231ss xmm1, xmm2, xmm2
	vmulss xmm0, xmm0, xmm0
	vucomiss xmm0, xmm1
	setae al
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_entity_within_radius, . - is_entity_within_radius
.endif

// Searches a game array for a typed object with a given hash.
.ifndef FROM_C_find_data_object_by_hash
	.section .text.find_data_object_by_hash,"ax",@progbits
	.globl find_data_object_by_hash
	.type find_data_object_by_hash,@function
find_data_object_by_hash:
	mov rcx, qword ptr [GAME_C97EE48]
	test rcx, rcx
	je .L169061
	mov eax, dword ptr [GAME_C97EE50]
	mov edx, 4096
	cmp ax, 4096
	cmovb edx, eax
	xor esi, esi
	movzx edx, dx
.L169040:
	cmp rdx, rsi
	je .L169061
	mov rax, qword ptr [rcx + 8*rsi]
	test rax, rax
	je .L16905c
	cmp qword ptr [rax], GAME_A6B3160
	jne .L16905c
	cmp dword ptr [rax + 8], edi
	je .L169063
.L16905c:
	inc rsi
	jmp .L169040
.L169061:
	xor eax, eax
.L169063:
	ret
	.size find_data_object_by_hash, . - find_data_object_by_hash
.endif

// Looks a hash up in a game hash table and returns one 136 byte record.
.ifndef FROM_C_find_hashed_record_entry
	.section .text.find_hashed_record_entry,"ax",@progbits
	.globl find_hashed_record_entry
	.type find_hashed_record_entry,@function
find_hashed_record_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12d, edi
	mov rdi, qword ptr [GAME_DC2F550]
	mov r13, qword ptr [GAME_DC2F590]
	mov rbx, qword ptr [GAME_DC2F5A0]
	mov r15d, dword ptr [GAME_DC2F5A8]
	mov r14d, dword ptr [GAME_DC2F55C]
	mov qword ptr [rbp - 56], rdx
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 64], rdi
	call is_valid_pointer
	test eax, eax
	je .L1697a3
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L1697a3
	mov rdi, rbx
	call is_valid_pointer
	test r15d, r15d
	setne dl
	xor ecx, ecx
	and dl, al
	cmp dl, 1
	jne .L1697a5
	mov eax, r12d
	xor edx, edx
	div r15d
	lea rdx, [rbx + 4*rdx]
	xor eax, eax
.L169718:
	mov edx, dword ptr [rdx]
	cmp edx, r14d
	jae .L1697a5
	cmp eax, 63
	ja .L1697a5
	imul esi, edx, 12
	lea rdx, [r13 + rsi]
	cmp dword ptr [r13 + rsi], r12d
	je .L16973f
	add rdx, 8
	inc eax
	jmp .L169718
.L16973f:
	mov eax, dword ptr [rdx + 4]
	cmp eax, r14d
	jae .L1697a3
	mov rdx, qword ptr [rbp - 64]
	imul eax, eax, 56
	mov ecx, dword ptr [rdx + rax + 32]
	and ecx, -5
	cmp ecx, 1
	jne .L1697a3
	mov rbx, qword ptr [rdx + rax]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1697a3
	mov r14d, dword ptr [rbp - 44]
	cmp r14d, dword ptr [rbx + 40]
	jae .L1697a3
	mov rbx, qword ptr [rbx + 48]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1697a3
	mov eax, r14d
	mov rsi, qword ptr [rbp - 56]
	xor ecx, ecx
	imul rax, rax, 136
	cmp qword ptr [rbx + rax + 16], rsi
	lea rdx, [rbx + rax]
	cmove rcx, rdx
	jmp .L1697a5
.L1697a3:
	xor ecx, ecx
.L1697a5:
	mov rax, rcx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_hashed_record_entry, . - find_hashed_record_entry
.endif

// Converts a pool entity pointer into its script handle.
.ifndef FROM_C_get_handle_from_entity
	.section .text.get_handle_from_entity,"ax",@progbits
	.globl get_handle_from_entity
	.type get_handle_from_entity,@function
get_handle_from_entity:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_E0ECE80
	call read_game_global_pointer
	sub rbx, qword ptr [rax]
	mov esi, dword ptr [rax + 8]
	mov rcx, rax
	xor edx, edx
	mov rax, rbx
	div rsi
	mov rcx, qword ptr [rcx + 32]
	mov edx, 4294836224
	and eax, 131071
	and edx, dword ptr [rcx + 4*rax]
	or eax, edx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_handle_from_entity, . - get_handle_from_entity
.endif

// Unsure: returns a sub object only if it points back to the entity.
.ifndef FROM_C_get_entity_owned_controller
	.section .text.get_entity_owned_controller,"ax",@progbits
	.globl get_entity_owned_controller
	.type get_entity_owned_controller,@function
get_entity_owned_controller:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	test rdi, rdi
	je .L16c3b4
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_7975A0
	call rax
	mov r14, rax
	jmp .L16c3b7
.L16c3b4:
	xor r14d, r14d
.L16c3b7:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L16c3cc
	mov r14, qword ptr [r14 + 7944]
	jmp .L16c3cf
.L16c3cc:
	xor r14d, r14d
.L16c3cf:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L16c3ea
	xor eax, eax
	cmp qword ptr [r14 + 832], rbx
	cmove rax, r14
	jmp .L16c3ec
.L16c3ea:
	xor eax, eax
.L16c3ec:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_entity_owned_controller, . - get_entity_owned_controller
.endif

// Finds a bone by hash in the entity's skeleton and returns its transform.
.ifndef FROM_C_get_bone_transform_by_hash
	.section .text.get_bone_transform_by_hash,"ax",@progbits
	.globl get_bone_transform_by_hash
	.type get_bone_transform_by_hash,@function
get_bone_transform_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 24]
	mov r15, rdi
	mov qword ptr [rbp - 48], rcx
	mov r14, rdx
	mov r12d, esi
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L16c422
	mov r13, qword ptr [rbx + 40]
	jmp .L16c425
.L16c422:
	xor r13d, r13d
.L16c425:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L16c437
	movzx eax, word ptr [rbx + 108]
	jmp .L16c439
.L16c437:
	xor eax, eax
.L16c439:
	add r13, 108
	push 1
	pop rsi
.L16c440:
	cmp rsi, rax
	jae .L16c454
	cmp dword ptr [r13], r12d
	je .L16c465
	inc rsi
	add r13, 80
	jmp .L16c440
.L16c454:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L16c465:
	mov rcx, qword ptr [rbp - 48]
	mov rdi, r15
	mov rdx, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp read_parent_bone_transform
	.size get_bone_transform_by_hash, . - get_bone_transform_by_hash
.endif

// Converts a position with 32 metre sector offsets to world coordinates.
.ifndef FROM_C_get_world_position
	.section .text.get_world_position,"ax",@progbits
	.globl get_world_position
	.type get_world_position,@function
get_world_position:
	movsx eax, word ptr [rdi + 12]
	vmovss xmm1, dword ptr [rip + int_2409f8]
	movsx ecx, word ptr [rdi + 14]
	vcvtsi2ss xmm0, xmm15, eax
	vfmadd213ss xmm0, xmm1, dword ptr [rdi]
	vmovss dword ptr [rsi], xmm0
	vcvtsi2ss xmm0, xmm15, ecx
	vfmadd213ss xmm0, xmm1, dword ptr [rdi + 4]
	vmovss dword ptr [rsi + 4], xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	vmovss dword ptr [rsi + 8], xmm0
	ret
	.size get_world_position, . - get_world_position
.endif

// Reads an entity's box axes, centre and half sizes.
.ifndef FROM_C_get_entity_bounding_box
	.section .text.get_entity_bounding_box,"ax",@progbits
	.globl get_entity_bounding_box
	.type get_entity_bounding_box,@function
get_entity_bounding_box:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, qword ptr [rdi + 32]
	test r13, r13
	je .L16d392
	lea r12, [rsi + 48]
	mov r14, rsi
	mov r15, rdi
	add rdi, 112
	mov rbx, rdx
	mov rsi, r12
	call get_world_position
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + int_240af4]
	vmovss xmm2, dword ptr [rip + int_2403cc]
	add r15, 64
	xor ecx, ecx
	mov rax, r14
.L16d2f4:
	cmp rcx, 3
	je .L16d387
	vmovss xmm3, dword ptr [r13 + 4*rcx + 48]
	vmovss xmm4, dword ptr [r13 + 4*rcx + 64]
	mov rsi, rcx
	imul rdx, rcx, 12
	shl rsi, 4
	vsubss xmm5, xmm4, xmm3
	vaddss xmm3, xmm3, xmm4
	vmulss xmm5, xmm5, xmm0
	vmulss xmm3, xmm3, xmm0
	vmovss dword ptr [r14 + 4*rcx + 36], xmm5
	vmovss dword ptr [rbx + 4*rcx], xmm3
	mov edi, dword ptr [r15 + rsi + 8]
	mov dword ptr [r14 + rdx + 8], edi
	mov rsi, qword ptr [r15 + rsi]
	mov qword ptr [r14 + rdx], rsi
	vmovss xmm3, dword ptr [r14 + 4*rcx + 36]
	vucomiss xmm3, xmm1
	jbe .L16d387
	vucomiss xmm2, xmm3
	jbe .L16d387
	xor edx, edx
.L16d35a:
	cmp rdx, 3
	je .L16d37b
	vmovss xmm3, dword ptr [rax + 4*rdx]
	vmovss xmm4, dword ptr [rbx + 4*rcx]
	vfmadd213ss xmm4, xmm3, dword ptr [r12 + 4*rdx]
	vmovss dword ptr [r12 + 4*rdx], xmm4
	inc rdx
	jmp .L16d35a
.L16d37b:
	inc rcx
	add rax, 12
	jmp .L16d2f4
.L16d387:
	xor eax, eax
	cmp rcx, 3
	setae al
	jmp .L16d394
.L16d392:
	xor eax, eax
.L16d394:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_entity_bounding_box, . - get_entity_bounding_box
.endif

// Returns the first entry of type 9 in an object's list.
.ifndef FROM_C_find_component_of_type_nine
	.section .text.find_component_of_type_nine,"ax",@progbits
	.globl find_component_of_type_nine
	.type find_component_of_type_nine,@function
find_component_of_type_nine:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, qword ptr [rdi + 40]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L17612f
	test byte ptr [r14 + 45], 1
	je .L17612f
	mov rbx, qword ptr [r14 + 32]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L17612f
	mov eax, dword ptr [r14 + 28]
	cmp eax, 64
	push 64
	pop r15
	cmovb r15d, eax
	xor r12d, r12d
.L17610e:
	cmp r15, r12
	je .L17612f
	mov r14, qword ptr [rbx + 8*r12]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L17612a
	cmp dword ptr [r14 + 16], 9
	je .L176132
.L17612a:
	inc r12
	jmp .L17610e
.L17612f:
	xor r14d, r14d
.L176132:
	mov rax, r14
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_component_of_type_nine, . - find_component_of_type_nine
.endif

// Validates a handle and returns its object from a pool.
.ifndef FROM_C_get_pool_object_by_handle
	.section .text.get_pool_object_by_handle,"ax",@progbits
	.globl get_pool_object_by_handle
	.type get_pool_object_by_handle,@function
get_pool_object_by_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, edi
	mov edi, GAME_C754BA8
	call read_game_global_pointer
	test rax, rax
	mov rbx, rax
	sete al
	test r14d, r14d
	sets cl
	or cl, al
	jne .L17dc91
	mov r12d, r14d
	shr r12d, 8
	cmp r12d, dword ptr [rbx + 12]
	jae .L17dc91
	mov r15, qword ptr [rbx + 32]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L17dc91
	mov eax, r12d
	mov eax, dword ptr [r15 + 4*rax]
	andn ecx, eax, dword ptr [rbx + 40]
	jne .L17dc91
	shl r14d, 24
	xor eax, r14d
	test eax, 2130706432
	je .L17dca0
.L17dc91:
	xor r14d, r14d
.L17dc94:
	mov rax, r14
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L17dca0:
	mov r14, qword ptr [rbx]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L17dc91
	imul r12d, dword ptr [rbx + 8]
	add r14, r12
	jmp .L17dc94
	.size get_pool_object_by_handle, . - get_pool_object_by_handle
.endif

// Returns the address after a structure's 28 byte entries.
.ifndef FROM_C_get_asset_name_table
	.section .text.get_asset_name_table,"ax",@progbits
	.globl get_asset_name_table
	.type get_asset_name_table,@function
get_asset_name_table:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_asset_third_section
	movzx ecx, word ptr [rbx + 16]
	imul rcx, rcx, 28
	add rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_asset_name_table, . - get_asset_name_table
.endif

// Returns an address further into the packed structure.
.ifndef FROM_C_get_asset_data_entry
	.section .text.get_asset_data_entry,"ax",@progbits
	.globl get_asset_data_entry
	.type get_asset_data_entry,@function
get_asset_data_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14, rdi
	call get_asset_name_table
	mov ecx, dword ptr [r14 + 20]
	mov edx, ebx
	add rax, rdx
	imul rcx, rcx, 24
	add rax, rcx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_asset_data_entry, . - get_asset_data_entry
.endif

// Returns the address after the header's two arrays.
.ifndef FROM_C_get_asset_third_section
	.section .text.get_asset_third_section,"ax",@progbits
	.globl get_asset_third_section
	.type get_asset_third_section,@function
get_asset_third_section:
	movzx eax, word ptr [rdi + 12]
	movzx ecx, word ptr [rdi + 14]
	imul rax, rax, 20
	shl ecx, 5
	add rax, rdi
	lea rax, [rcx + rax + 28]
	ret
	.size get_asset_third_section, . - get_asset_third_section
.endif

// Looks up the object with one fixed hash.
.ifndef FROM_C_find_fixed_hash_object
	.section .text.find_fixed_hash_object,"ax",@progbits
	.globl find_fixed_hash_object
	.type find_fixed_hash_object,@function
find_fixed_hash_object:
	mov edi, 731245150
	jmp find_pool_object_by_hash
	.size find_fixed_hash_object, . - find_fixed_hash_object
.endif

// Checks an object's vtables and self pointer.
.ifndef FROM_C_validate_menu_patched_object
	.section .text.validate_menu_patched_object,"ax",@progbits
	.globl validate_menu_patched_object
	.type validate_menu_patched_object,@function
validate_menu_patched_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_valid_pointer
	test eax, eax
	je .L18512f
	cmp qword ptr [rbx], GAME_A6DF1D8
	jne .L18512f
	cmp qword ptr [rbx + 13192], GAME_A6F82D0
	jne .L18512f
	lea rcx, [rbx + 13112]
	xor eax, eax
	cmp qword ptr [rbx + 13208], rcx
	cmove rax, rbx
	jmp .L185131
.L18512f:
	xor eax, eax
.L185131:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size validate_menu_patched_object, . - validate_menu_patched_object
.endif

// Searches a pool's chunks for an entry with a hash.
.ifndef FROM_C_find_pool_object_by_hash
	.section .text.find_pool_object_by_hash,"ax",@progbits
	.globl find_pool_object_by_hash
	.type find_pool_object_by_hash,@function
find_pool_object_by_hash:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, dword ptr [GAME_DC27360]
	mov ebx, edi
	mov edi, GAME_DC27368
	call read_game_global_pointer
	test rax, rax
	je .L1851db
	mov rcx, rax
	cmp r14d, 64
	push 64
	pop rdx
	mov rsi, rax
	cmovb edx, r14d
	xor eax, eax
	mov edi, 272
	xor r8d, r8d
	add rsi, 24
.L18518e:
	cmp r8, rdx
	je .L1851dd
	xor r9d, r9d
	mov r10, rcx
.L185199:
	cmp r9, 256
	je .L1851b8
	cmp byte ptr [r10], 0
	js .L1851af
	cmp dword ptr [rsi + r9 - 8], ebx
	je .L1851c3
.L1851af:
	inc r10
	add r9, 16
	jmp .L185199
.L1851b8:
	inc r8
	add rcx, rdi
	add rsi, rdi
	jmp .L18518e
.L1851c3:
	mov rbx, qword ptr [rsi + r9]
	mov rdi, rbx
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
	jmp .L1851dd
.L1851db:
	xor eax, eax
.L1851dd:
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_pool_object_by_hash, . - find_pool_object_by_hash
.endif

// Unsure: walks a hash table a few entries per call, building active bit masks.
.ifndef FROM_C_update_entry_active_masks
	.section .text.update_entry_active_masks,"ax",@progbits
	.globl update_entry_active_masks
	.type update_entry_active_masks,@function
update_entry_active_masks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, dword ptr [GAME_C759118]
	mov r14, qword ptr [GAME_C759120]
	mov ebx, edi
	mov rdi, r14
	call is_valid_pointer
	test r15d, r15d
	setne cl
	and cl, al
	cmp cl, 1
	jne .L185748
	lea eax, [r15 - 1]
	test r15d, eax
	setne cl
	cmp r15d, 513
	setae dl
	or dl, cl
	je .L185753
.L185748:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L185753:
	mov rcx, qword ptr [rip + long_2f47a0]
	mov edx, dword ptr [rip + game_objects_int_2f4798]
	push 40
	pop rsi
.L185763:
	sub ebx, 1
	jb .L185748
	mov edi, edx
	xor r9d, r9d
	mov r10, rsi
	xor r11d, r11d
	and edi, eax
	imul r8, rdi, 3344
	add r8, r14
.L18577f:
	cmp r9, 16
	je .L1857a6
	cmp byte ptr [r8 + r9], 0
	js .L18579a
	test dword ptr [r8 + r10], 1
	je .L18579a
	bts r11d, r9d
.L18579a:
	inc r9
	add r10, 208
	jmp .L18577f
.L1857a6:
	inc edx
	mov word ptr [rcx + 2*rdi], r11w
	mov dword ptr [rip + game_objects_int_2f4798], edx
	jmp .L185763
	.size update_entry_active_masks, . - update_entry_active_masks
.endif

// Returns the value from a game lookup, or zero.
.ifndef FROM_C_read_game_lookup_value
	.section .text.read_game_lookup_value,"ax",@progbits
	.globl read_game_lookup_value
	.type read_game_lookup_value,@function
read_game_lookup_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test edi, edi
	je .L1858a9
	mov eax, GAME_CODE_384E150
	call rax
	mov r14, rax
	jmp .L1858ac
.L1858a9:
	xor r14d, r14d
.L1858ac:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1858bb
	mov ebx, dword ptr [r14]
.L1858bb:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_game_lookup_value, . - read_game_lookup_value
.endif

// Unsure: returns true for invalid entities, two stored handles, or ones found in a per-entity list.
.ifndef FROM_C_is_entity_excluded_from_effects
	.section .text.is_entity_excluded_from_effects,"ax",@progbits
	.globl is_entity_excluded_from_effects
	.type is_entity_excluded_from_effects,@function
is_entity_excluded_from_effects:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_entity_type_state_three
	test eax, eax
	je .L18ec3b
	lea rdi, [rip + current_vehicle_handle]
	call get_entity_from_handle
	cmp rbx, rax
	je .L18ec3b
	lea rdi, [rip + previous_vehicle_handle]
	call get_entity_from_handle
	cmp rbx, rax
	je .L18ec3b
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x0a,0x00,0x00,0x00
.L18ec3b:
	push 1
	pop rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_entity_excluded_from_effects, . - is_entity_excluded_from_effects
.endif

// Unsure: searches up to 16 records of the entity's related list for the entity itself.
.ifndef FROM_C_is_entity_in_attached_list
	.section .text.is_entity_in_attached_list,"ax",@progbits
	.globl is_entity_in_attached_list
	.type is_entity_in_attached_list,@function
is_entity_in_attached_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	push 48
	pop r15
	xor ebx, ebx
	push 1
	pop r12
	xor r13d, r13d
.L18ec63:
	call get_picture_shared_block
	movsxd rax, dword ptr [rax + 8]
	cmp r13, rax
	jge .L18ec8c
	cmp r13, 15
	ja .L18ec8c
	call get_picture_shared_block
	inc r13
	cmp qword ptr [rax + r15], r14
	lea r15, [r15 + 40]
	jne .L18ec63
	mov ebx, r12d
.L18ec8c:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_entity_in_attached_list, . - is_entity_in_attached_list
.endif

// Returns a checked data object for the entity's model.
.ifndef FROM_C_get_model_extension
	.section .text.get_model_extension,"ax",@progbits
	.globl get_model_extension
	.type get_model_extension,@function
get_model_extension:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_4113B0
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_model_extension, . - get_model_extension
.endif

// Returns a checked entity pool for a type number and its size.
.ifndef FROM_C_get_entity_pool_by_type
	.section .text.get_entity_pool_by_type,"ax",@progbits
	.globl get_entity_pool_by_type
	.type get_entity_pool_by_type,@function
get_entity_pool_by_type:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp edi, 3
	mov eax, GAME_E0ECE80
	mov ecx, GAME_EB99520
	mov r15d, edi
	mov r14, rsi
	cmove rcx, rax
	cmp edi, 2
	mov edi, GAME_DC27180
	cmovne rdi, rcx
	call read_game_global_pointer
	and dword ptr [r14], 0
	test rax, rax
	je .L199e06
	mov rdi, qword ptr [rax]
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L199e06
	mov rdi, qword ptr [rbx + 32]
	call is_valid_pointer
	test eax, eax
	je .L199e06
	mov ecx, dword ptr [rbx + 8]
	test ecx, ecx
	je .L199e06
	mov eax, dword ptr [rbx + 12]
	cmp r15d, 4
	jne .L199e16
	cmp ecx, 272
	setne cl
	cmp eax, 32768
	setae dl
	or dl, cl
	je .L199e1d
.L199e06:
	xor ebx, ebx
.L199e08:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L199e16:
	cmp eax, 4096
	ja .L199e06
.L199e1d:
	mov dword ptr [r14], eax
	jmp .L199e08
	.size get_entity_pool_by_type, . - get_entity_pool_by_type
.endif

// Returns a checked sub-object of the entity's model when it has the flag.
.ifndef FROM_C_get_model_fragment_data
	.section .text.get_model_fragment_data,"ax",@progbits
	.globl get_model_fragment_data
	.type get_model_fragment_data,@function
get_model_fragment_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_411560
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L19a30c
	test byte ptr [rbx + 16], 32
	jne .L19a310
.L19a30c:
	xor ebx, ebx
	jmp .L19a317
.L19a310:
	mov rbx, qword ptr [rbx + 2216]
.L19a317:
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
	.size get_model_fragment_data, . - get_model_fragment_data
.endif

// Reads the entity's type byte from the pool's flag array.
.ifndef FROM_C_get_entity_population_type
	.section .text.get_entity_population_type,"ax",@progbits
	.globl get_entity_population_type
	.type get_entity_population_type,@function
get_entity_population_type:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	test rax, rax
	je .L19a6cb
	mov ecx, dword ptr [rbx + 156]
	and ecx, 131071
	mov al, byte ptr [rax + rcx]
	jmp .L19a6cd
.L19a6cb:
	xor eax, eax
.L19a6cd:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entity_population_type, . - get_entity_population_type
.endif

// Calls a component getter for the entity's handle and checks the pointer.
.ifndef FROM_C_get_ped_component
	.section .text.get_ped_component,"ax",@progbits
	.globl get_ped_component
	.type get_ped_component,@function
get_ped_component:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rdi
	mov edi, dword ptr [rsi + 156]
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_component, . - get_ped_component
.endif

// Checks a flag byte in the entity's model data.
.ifndef FROM_C_has_model_flag_set
	.section .text.has_model_flag_set,"ax",@progbits
	.globl has_model_flag_set
	.type has_model_flag_set,@function
has_model_flag_set:
	push rbp
	mov rbp, rsp
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_417710
	call rax
	test rax, rax
	je .L1a2d74
	mov rcx, rax
	xor eax, eax
	cmp byte ptr [rcx + 332], 0
	setne al
	jmp .L1a2d76
.L1a2d74:
	xor eax, eax
.L1a2d76:
	pop rbp
	ret
	.size has_model_flag_set, . - has_model_flag_set
.endif

// Enters or leaves a game critical section.
.ifndef FROM_C_lock_fragment_manager
	.section .text.lock_fragment_manager,"ax",@progbits
	.globl lock_fragment_manager
	.type lock_fragment_manager,@function
lock_fragment_manager:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_E945BF0
	call read_game_global_pointer
	test rax, rax
	je .L1a40c9
	test ebx, ebx
	mov ecx, GAME_CODE_401000
	mov edx, GAME_CODE_401050
	mov rdi, rax
	cmove rdx, rcx
	add rsp, 8
	pop rbx
	pop rbp
	jmp rdx
.L1a40c9:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size lock_fragment_manager, . - lock_fragment_manager
.endif

// Writes the current matrix back into an entity's physics object.
.ifndef FROM_C_refresh_entity_physics_pose
	.section .text.refresh_entity_physics_pose,"ax",@progbits
	.globl refresh_entity_physics_pose
	.type refresh_entity_physics_pose,@function
refresh_entity_physics_pose:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov r12, qword ptr [rdi]
	mov rbx, rdi
	mov r14, rdx
	mov r15, rsi
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1a7e02
	cmp qword ptr [r12 + 376], GAME_CODE_57A760
	jne .L1a7e02
	lea r12, [rbp - 96]
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	mov rcx, r12
	call build_world_matrix
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	push 1
	pop rcx
	mov eax, GAME_CODE_57A760
	mov rdi, rbx
	mov rsi, r12
	mov edx, ecx
	mov r8d, ecx
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
.L1a7e02:
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size refresh_entity_physics_pose, . - refresh_entity_physics_pose
.endif

// Returns the entity for a handle when its model matches.
.ifndef FROM_C_resolve_ped_handle
	.section .text.resolve_ped_handle,"ax",@progbits
	.globl resolve_ped_handle
	.type resolve_ped_handle,@function
resolve_ped_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, edi
	mov rbx, rsi
	mov r15d, edi
	and eax, 4063232
	cmp eax, 393216
	jne .L1a7edb
	mov edi, r15d
	and edi, 131071
	call get_ped_by_pool_index
	mov r14, rax
	jmp .L1a7ede
.L1a7edb:
	xor r14d, r14d
.L1a7ede:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1a7f14
	cmp dword ptr [r14 + 156], r15d
	jne .L1a7f14
	mov rdi, r14
	call get_entity_model_hash
	cmp rax, rbx
	jne .L1a7f14
	mov rdi, r14
	call is_ped_safe_to_use
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, r14
	jmp .L1a7f16
.L1a7f14:
	xor eax, eax
.L1a7f16:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_ped_handle, . - resolve_ped_handle
.endif

// Returns an entry's value when its type matches and it is not flagged.
.ifndef FROM_C_get_registry_entry_value
	.section .text.get_registry_entry_value,"ax",@progbits
	.globl get_registry_entry_value
	.type get_registry_entry_value,@function
get_registry_entry_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call find_registry_entry_by_hash
	test rax, rax
	je .L1a9794
	cmp dword ptr [rax + 4], ebx
	jne .L1a9794
	cmp qword ptr [rax + 40], 0
	je .L1a979d
.L1a9794:
	xor eax, eax
.L1a9796:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1a979d:
	mov rax, qword ptr [rax + 8]
	jmp .L1a9796
	.size get_registry_entry_value, . - get_registry_entry_value
.endif

// Binary searches a game table for a hash.
.ifndef FROM_C_find_registry_entry_by_hash
	.section .text.find_registry_entry_by_hash,"ax",@progbits
	.globl find_registry_entry_by_hash
	.type find_registry_entry_by_hash,@function
find_registry_entry_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_DB97188
	call read_game_global_pointer
	mov r14, rax
	movzx eax, word ptr [GAME_DB97190]
	mov rdi, r14
	movzx r15d, ax
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	cmp r15w, 8192
	cmovae r15d, eax
	test ecx, ecx
	cmove r15d, ecx
	xor ecx, ecx
.L1a97e6:
	cmp ecx, r15d
	jae .L1a9824
	lea edx, [rcx + r15]
	shr edx
	lea esi, [4*rdx]
	mov edi, dword ptr [r14 + 4*rsi]
	cmp edi, ebx
	je .L1a980d
	jb .L1a9807
	mov r15d, edx
	jmp .L1a97e6
.L1a9807:
	inc edx
	mov ecx, edx
	jmp .L1a97e6
.L1a980d:
	mov rbx, qword ptr [r14 + 4*rsi + 8]
	mov rdi, rbx
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
.L1a9824:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_registry_entry_by_hash, . - find_registry_entry_by_hash
.endif

// Returns a model's data if its stored hash matches.
.ifndef FROM_C_get_model_info_by_hash
	.section .text.get_model_info_by_hash,"ax",@progbits
	.globl get_model_info_by_hash
	.type get_model_info_by_hash,@function
get_model_info_by_hash:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, GAME_CODE_1AE9120
	mov ebx, edi
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .L1a985d
	xor eax, eax
	cmp dword ptr [r14 + 560], ebx
	cmove rax, r14
	jmp .L1a985f
.L1a985d:
	xor eax, eax
.L1a985f:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_model_info_by_hash, . - get_model_info_by_hash
.endif

// Searches chained blocks for an entry with an id.
.ifndef FROM_C_find_parameter_entry
	.section .text.find_parameter_entry,"ax",@progbits
	.globl find_parameter_entry
	.type find_parameter_entry,@function
find_parameter_entry:
	movsx rax, word ptr [rdi + 162]
	xor ecx, ecx
	mov edx, 0
	imul rdi, rax, 144
	add rdi, GAME_E17A408
	test rax, rax
	cmovns rdx, rdi
.L1b9e10:
	test rdx, rdx
	je .L1b9e56
	mov eax, 0
	cmp ecx, 31
	ja .L1b9e55
	movsxd rdi, dword ptr [rdx + 128]
	lea r8, [rdx - 4]
	xor r9d, r9d
.L1b9e2d:
	cmp r9, rdi
	jge .L1b9e4a
	cmp r9, 15
	ja .L1b9e4a
	lea rax, [r8 + 8]
	inc r9
	cmp dword ptr [r8 + 4], esi
	mov r8, rax
	jne .L1b9e2d
	jmp .L1b9e55
.L1b9e4a:
	mov rdx, qword ptr [rdx + 136]
	inc ecx
	jmp .L1b9e10
.L1b9e55:
	ret
.L1b9e56:
	xor eax, eax
	ret
	.size find_parameter_entry, . - find_parameter_entry
.endif

// Iterates a game pool and returns the next valid entry.
.ifndef FROM_C_get_next_pool_vehicle
	.section .text.get_next_pool_vehicle,"ax",@progbits
	.globl get_next_pool_vehicle
	.type get_next_pool_vehicle,@function
get_next_pool_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, qword ptr [rdi + 776]
	mov r14, qword ptr [rdi + 640]
	mov r12d, dword ptr [rdi + 772]
	mov rbx, rsi
	mov rdi, rax
	mov qword ptr [rbp - 64], rax
	call is_valid_pointer
	test eax, eax
	sete al
	cmp r12d, 1024
	setae cl
	or cl, al
	jne .L1be609
	mov r15d, dword ptr [rbx]
	mov qword ptr [rbp - 56], r14
	and r14, -8
	mov dword ptr [rbp - 44], r12d
	mov qword ptr [rbp - 72], r14
.L1be551:
	mov r14d, r15d
	shr r14d, 16
	cmp r14d, r12d
	jae .L1be609
	mov rdi, qword ptr [rbp - 72]
	call is_valid_pointer
	test eax, eax
	je .L1be583
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax + r14], 0
	je .L1be583
	mov rax, qword ptr [rbp - 64]
	mov r12, qword ptr [rax + 8*r14]
	jmp .L1be586
.L1be583:
	xor r12d, r12d
.L1be586:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1be599
	mov r13, qword ptr [r12 + 48]
	jmp .L1be59c
.L1be599:
	xor r13d, r13d
.L1be59c:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L1be5f3
.L1be5a8:
	movzx eax, byte ptr [r12 + 112]
	movzx ecx, r15w
	add eax, ecx
	cmp eax, dword ptr [r12 + 44]
	jae .L1be5f3
	cmp ecx, 1023
	ja .L1be5f3
	mov eax, eax
	inc r15d
	mov r14, qword ptr [r13 + 8*rax]
	mov dword ptr [rbx], r15d
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1be5e2
	mov r14, qword ptr [r14 + 16]
	jmp .L1be5e5
.L1be5e2:
	xor r14d, r14d
.L1be5e5:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1be5a8
	jmp .L1be60c
.L1be5f3:
	mov r12d, dword ptr [rbp - 44]
	or r15d, 65535
	inc r15d
	mov dword ptr [rbx], r15d
	jmp .L1be551
.L1be609:
	xor r14d, r14d
.L1be60c:
	mov rax, r14
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_next_pool_vehicle, . - get_next_pool_vehicle
.endif

// Unsure: updates a cache of pool objects, one slice per call.
.ifndef FROM_C_refresh_object_pool_cache
	.section .text.refresh_object_pool_cache,"ax",@progbits
	.globl refresh_object_pool_cache
	.type refresh_object_pool_cache,@function
refresh_object_pool_cache:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov ebx, edi
	mov edi, GAME_EB69488
	call read_game_global_pointer
	mov dword ptr [rbp - 48], 0
	test rax, rax
	je .L1c14b7
	mov eax, dword ptr [rax + 12]
	mov dword ptr [rbp - 48], eax
.L1c14b7:
	test ebx, ebx
	js .L1c14d7
	mov ecx, dword ptr [rbp - 48]
	lea edx, [rbx + 1]
	mov eax, ecx
	imul edx, ecx
	imul eax, ebx
	shr edx, 5
	shr eax, 5
	mov dword ptr [rbp - 48], edx
	mov dword ptr [rbp - 44], eax
	jmp .L1c14de
.L1c14d7:
	mov dword ptr [rbp - 44], 0
.L1c14de:
	push 16
	pop r14
	xor r15d, r15d
	mov dword ptr [rbp - 80], 0
.L1c14ec:
	test ebx, ebx
	jg .L1c1576
	call get_picture_shared_block
	movsxd rax, dword ptr [rax + 8]
	cmp r15, rax
	jge .L1c157b
	call get_picture_shared_block
	mov edi, dword ptr [rax + r14]
	mov r13, rax
	lea r12, [rax + r14]
	test edi, edi
	js .L1c152b
	call get_held_special_weapon
	test rax, rax
	jne .L1c152b
	or dword ptr [r12], -1
	push 1
	pop rax
	mov dword ptr [rbp - 80], eax
.L1c152b:
	mov rdi, r12
	call is_recorded_vehicle_valid
	test eax, eax
	je .L1c1564
	mov r12, qword ptr [r13 + r14 + 32]
	lea rsi, [rbp - 96]
	mov rdi, r12
	call get_entity_coords_2d
	vmovsd xmm0, qword ptr [rbp - 96]
	vmovsd qword ptr [r13 + r14 + 12], xmm0
	vmovss xmm0, dword ptr [r12 + 120]
	vmovss dword ptr [r13 + r14 + 20], xmm0
	jmp .L1c156a
.L1c1564:
	and qword ptr [r13 + r14 + 32], 0
.L1c156a:
	inc r15
	add r14, 40
	jmp .L1c14ec
.L1c1576:
	xor r15d, r15d
	jmp .L1c1581
.L1c157b:
	mov eax, dword ptr [rbp - 80]
	mov r15d, eax
.L1c1581:
	mov r14d, dword ptr [rbp - 44]
.L1c1585:
	cmp r14d, dword ptr [rbp - 48]
	jae .L1c1806
	mov edi, r14d
	call get_held_special_weapon
	test rax, rax
	je .L1c17fe
	vmovsd xmm0, qword ptr [rax + 208]
	lea rdi, [rbp - 96]
	mov rbx, rax
	vmovsd qword ptr [rbp - 96], xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rax + 216]
	vmovss dword ptr [rbp - 60], xmm0
	vmovss dword ptr [rbp - 88], xmm0
	call find_vehicle_at_position
	mov qword ptr [rbp - 104], rbx
	test rax, rax
	je .L1c1615
	mov ecx, dword ptr [rbx + 256]
	mov r13, rax
	mov dl, byte ptr [r13 + 250]
	cmp ecx, 1381811047
	sete al
	cmp dl, 9
	je .L1c1608
	cmp ecx, 1381811047
	sete cl
	cmp dl, 10
	setne al
	xor al, cl
.L1c1608:
	test al, al
	mov eax, 0
	cmove r13, rax
	jmp .L1c1618
.L1c1615:
	xor r13d, r13d
.L1c1618:
	push 16
	pop rbx
	xor r12d, r12d
.L1c161e:
	call get_picture_shared_block
	movsxd rax, dword ptr [rax + 8]
	cmp r12, rax
	jge .L1c1640
	call get_picture_shared_block
	cmp dword ptr [rax + rbx], r14d
	je .L1c1640
	inc r12
	add rbx, 40
	jmp .L1c161e
.L1c1640:
	mov qword ptr [rbp - 56], r15
	mov dword ptr [rbp - 44], r14d
	xor r14d, r14d
	xor r15d, r15d
	xor ebx, ebx
.L1c1650:
	test r13, r13
	je .L1c16ac
	call get_picture_shared_block
	movsxd rax, dword ptr [rax + 8]
	cmp rbx, rax
	jge .L1c168f
	cmp r12, rbx
	je .L1c1686
	call get_picture_shared_block
	cmp qword ptr [rax + r15 + 48], r13
	jne .L1c1686
	call get_picture_shared_block
	mov eax, dword ptr [rax + r15 + 16]
	not eax
	shr eax, 31
	or r14d, eax
.L1c1686:
	inc rbx
	add r15, 40
	jmp .L1c1650
.L1c168f:
	test r14d, r14d
	je .L1c16ac
	call get_picture_shared_block
	cmp dword ptr [rax + 8], r12d
	jne .L1c16ac
	mov r14d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 56]
	jmp .L1c17fe
.L1c16ac:
	vmovshdup xmm0, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [rbp - 128], xmm0
	push 48
	pop r14
	xor r15d, r15d
.L1c16bd:
	call get_picture_shared_block
	cmp r12d, dword ptr [rax + 8]
	jne .L1c1729
	call get_picture_shared_block
	movsxd rax, dword ptr [rax + 8]
	cmp r15, rax
	jge .L1c1729
	call get_picture_shared_block
	cmp dword ptr [rax + r14 - 32], 0
	jns .L1c1720
	vmovss xmm0, dword ptr [rax + r14 - 20]
	vmovss xmm1, dword ptr [rax + r14 - 16]
	test r13, r13
	je .L1c16fc
	cmp r13, qword ptr [rax + r14]
	je .L1c171d
.L1c16fc:
	vsubss xmm1, xmm1, dword ptr [rbp - 128]
	vsubss xmm0, xmm0, dword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rip + int_24033c]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jbe .L1c1720
.L1c171d:
	mov r12d, r15d
.L1c1720:
	inc r15
	add r14, 40
	jmp .L1c16bd
.L1c1729:
	call get_picture_shared_block
	cmp r12d, dword ptr [rax + 8]
	jne .L1c1778
	call get_picture_shared_block
	cmp dword ptr [rax + 8], 16
	mov r14d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 56]
	je .L1c17fe
	call get_picture_shared_block
	movsxd rbx, r12d
	vxorps xmm0, xmm0, xmm0
	imul rcx, rbx, 40
	or dword ptr [rax + rcx + 16], -1
	and dword ptr [rax + rcx + 52], 0
	vmovups ymmword ptr [rax + rcx + 20], ymm0
	vzeroupper
	call get_picture_shared_block
	inc dword ptr [rax + 8]
	jmp .L1c1783
.L1c1778:
	mov r14d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 56]
	movsxd rbx, r12d
.L1c1783:
	call get_picture_shared_block
	imul rcx, rbx, 40
	cmp dword ptr [rax + rcx + 16], r14d
	push 1
	pop rsi
	mov rdi, qword ptr [rbp - 104]
	mov dword ptr [rax + rcx + 16], r14d
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 60]
	cmovne r15d, esi
	mov edx, dword ptr [rdi + 256]
	mov dword ptr [rax + rcx + 20], edx
	mov dl, byte ptr [rdi + 240]
	mov byte ptr [rax + rcx + 24], dl
	mov dl, byte ptr [rdi + 241]
	mov byte ptr [rax + rcx + 25], dl
	mov dl, byte ptr [rdi + 242]
	mov byte ptr [rax + rcx + 26], dl
	vmovlps qword ptr [rax + rcx + 28], xmm0
	vmovss dword ptr [rax + rcx + 36], xmm1
	test r13, r13
	je .L1c17fe
	lea rax, [rax + rcx + 16]
	mov rcx, qword ptr [r13 + 32]
	mov ecx, dword ptr [rcx + 104]
	cmp ecx, dword ptr [rax + 24]
	mov qword ptr [rax + 32], r13
	mov dword ptr [rax + 24], ecx
	cmovne r15d, esi
.L1c17fe:
	inc r14d
	jmp .L1c1585
.L1c1806:
	mov eax, r15d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size refresh_object_pool_cache, . - refresh_object_pool_cache
.endif

// Looks a pointer up in a game table and checks that its slot is still in use.
.ifndef FROM_C_is_game_object_alive
	.section .text.is_game_object_alive,"ax",@progbits
	.globl is_game_object_alive
	.type is_game_object_alive,@function
is_game_object_alive:
	xor eax, eax
	test dword ptr [rip + game_blocking_state_flags], 28
	je .L1f60ec
	ret
.L1f60ec:
	push rbx
	mov rcx, qword ptr [GAME_EB923E8]
	mov rdx, qword ptr [GAME_EB92408]
	mov r8, qword ptr [GAME_EB92428]
	mov esi, dword ptr [GAME_EB923F0]
	mov r9d, dword ptr [GAME_EB923F4]
	test rcx, rcx
	sete r10b
	test rdx, rdx
	sete r11b
	or r11b, r10b
	test r8, r8
	sete r10b
	test esi, esi
	sete bl
	or bl, r10b
	or bl, r11b
	cmp r9d, 1048577
	setae r10b
	or r10b, bl
	je .L1f6149
.L1f6147:
	pop rbx
	ret
.L1f6149:
	mov r9d, r9d
	mov esi, esi
	lea r10, [r9 + 1]
.L1f6152:
	dec r10
	je .L1f6147
	mov r11, r8
	add r8, 16
	mov rbx, qword ptr [r11]
	cmp rbx, rdi
	jne .L1f6152
	mov r8d, dword ptr [r11 + 8]
	mov edi, r8d
	and edi, 4194303
	cmp edi, r9d
	jae .L1f6147
	mov r9d, edi
	and r8d, 7
	shr r9d, 3
	movzx edx, byte ptr [rdx + r9]
	bt edx, r8d
	jae .L1f6147
	mov edx, edi
	xor eax, eax
	imul rdx, rsi
	cmp qword ptr [rdx + rcx], 0
	setne al
	jmp .L1f6147
	.size is_game_object_alive, . - is_game_object_alive
.endif

// Checks an object's vtable and its stored id.
.ifndef FROM_C_is_matching_game_object
	.section .text.is_matching_game_object,"ax",@progbits
	.globl is_matching_game_object
	.type is_matching_game_object,@function
is_matching_game_object:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14, rdi
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L205205
	mov rcx, qword ptr [r14]
	cmp rcx, GAME_A7CCA20
	je .L2051f7
	cmp rcx, GAME_A7CC7E0
	jne .L205205
.L2051f7:
	mov ecx, dword ptr [r14 + 308]
	xor eax, eax
	cmp ecx, ebx
	sete al
.L205205:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_matching_game_object, . - is_matching_game_object
.endif
