// The exact code of modhost/natives.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Binary searches the table of 6828 native hashes and returns the index or -1.
.ifndef FROM_C_find_native_hash_index
	.section .text.find_native_hash_index,"ax",@progbits
	.globl find_native_hash_index
	.type find_native_hash_index,@function
find_native_hash_index:
	push rbp
	mov rbp, rsp
.if GAME_VERSION == 1002
	mov eax, 6828
.else
	mov eax, 6834
.endif
	xor edx, edx
	lea rcx, [rip + natives_data_13c2c0]
	jmp .L226
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L220:
	mov eax, esi
	cmp edx, eax
	jge .L24a
.L226:
	lea r8d, [rdx + rax]
	mov esi, r8d
	shr esi, 31
	add esi, r8d
	sar esi
	movsxd r8, esi
	shl r8, 4
	cmp qword ptr [r8 + rcx], rdi
	jae .L220
	inc esi
	mov edx, esi
	cmp edx, eax
	jl .L226
.L24a:
	mov eax, 4294967295
.if GAME_VERSION == 1002
	cmp edx, 6827
.else
	cmp edx, 6833
.endif
	jg .L26a
	movsxd rax, edx
	shl rax, 4
	cmp qword ptr [rax + rcx], rdi
	mov eax, 4294967295
	cmove eax, edx
.L26a:
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size find_native_hash_index, . - find_native_hash_index
.endif

// Returns the number of entries in the native hash table, 6828.
.ifndef FROM_C_get_native_table_count
	.section .text.get_native_table_count,"ax",@progbits
	.globl get_native_table_count
	.type get_native_table_count,@function
get_native_table_count:
	push rbp
	mov rbp, rsp
.if GAME_VERSION == 1002
	mov eax, 6828
.else
	mov eax, 6834
.endif
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size get_native_table_count, . - get_native_table_count
.endif

// Binary searches the native hash table and returns the value paired with a hash, or 0.
.ifndef FROM_C_lookup_native_hash_value
	.section .text.lookup_native_hash_value,"ax",@progbits
	.globl lookup_native_hash_value
	.type lookup_native_hash_value,@function
lookup_native_hash_value:
	push rbp
	mov rbp, rsp
.if GAME_VERSION == 1002
	mov eax, 6828
.else
	mov eax, 6834
.endif
	xor edx, edx
	lea rcx, [rip + natives_data_13c2c0]
	jmp .L2a6
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2a0:
	mov eax, esi
	cmp edx, eax
	jge .L2ca
.L2a6:
	lea r8d, [rax + rdx]
	mov esi, r8d
	shr esi, 31
	add esi, r8d
	sar esi
	movsxd r8, esi
	shl r8, 4
	cmp qword ptr [r8 + rcx], rdi
	jae .L2a0
	inc esi
	mov edx, esi
	cmp edx, eax
	jl .L2a6
.L2ca:
	xor eax, eax
.if GAME_VERSION == 1002
	cmp edx, 6827
.else
	cmp edx, 6833
.endif
	jg .L2f0
	test edx, edx
	js .L2f0
	movsxd rsi, edx
	shl rsi, 4
	cmp qword ptr [rsi + rcx], rdi
	jne .L2f0
	mov eax, edx
	shl rax, 4
	mov rax, qword ptr [rax + rcx + 8]
.L2f0:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size lookup_native_hash_value, . - lookup_native_hash_value
.endif

// Fills a three-field record for a native hash found in the table and returns true.
.ifndef FROM_C_describe_native_by_hash
	.section .text.describe_native_by_hash,"ax",@progbits
	.globl describe_native_by_hash
	.type describe_native_by_hash,@function
describe_native_by_hash:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call get_native_replacement_handler
	test rax, rax
	je .L331
.L317:
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], 0
	lea rax, [rip + data_15b0c2]
	mov qword ptr [rbx + 16], rax
	mov al, 1
	jmp .L3a8
.L331:
.if GAME_VERSION == 1002
	mov eax, 6828
.else
	mov eax, 6834
.endif
	xor edx, edx
	lea rcx, [rip + natives_data_13c2c0]
	jmp .L356
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L350:
	mov eax, esi
	cmp edx, eax
	jge .L377
.L356:
	lea edi, [rax + rdx]
	mov esi, edi
	shr esi, 31
	add esi, edi
	sar esi
	movsxd rdi, esi
	shl rdi, 4
	cmp qword ptr [rdi + rcx], r14
	jae .L350
	inc esi
	mov edx, esi
	cmp edx, eax
	jl .L356
.L377:
	xor eax, eax
.if GAME_VERSION == 1002
	cmp edx, 6827
.else
	cmp edx, 6833
.endif
	jg .L3a8
	test edx, edx
	js .L3a8
	movsxd rsi, edx
	shl rsi, 4
	cmp qword ptr [rsi + rcx], r14
	jne .L3a8
	mov eax, edx
	shl rax, 4
	mov rax, qword ptr [rax + rcx + 8]
	test rax, rax
	jne .L317
	xor eax, eax
.L3a8:
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	.size describe_native_by_hash, . - describe_native_by_hash
.endif

// Calls a handler and counts calls and those that returned nothing with arguments set.
.ifndef FROM_C_count_vhst_native_calls
	.section .text.count_vhst_native_calls,"ax",@progbits
	.globl count_vhst_native_calls
	.type count_vhst_native_calls,@function
count_vhst_native_calls:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call qword ptr [rip + inside_1e0]
	lock
	inc dword ptr [rip + natives_int_203d60]
	test eax, eax
	jne .L436d
	cmp byte ptr [rbx + 4], 0
	jne .L4366
	cmp byte ptr [rbx + 5], 0
	je .L436d
.L4366:
	lock
	inc dword ptr [rip + natives_int_203d64]
.L436d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size count_vhst_native_calls, . - count_vhst_native_calls
.endif

// Returns the hooked value for allowed native hashes, such as PLAYER_PED_ID, else 0.
.ifndef FROM_C_filter_native_hook_lookup
	.section .text.filter_native_hook_lookup,"ax",@progbits
	.globl filter_native_hook_lookup
	.type filter_native_hook_lookup,@function
filter_native_hook_lookup:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	cmp byte ptr [rip + natives_byte_2056a8], 1
	jne .L5e0f
	mov rax, qword ptr [rip + natives_long_2056a0]
	cmp rax, rbx
	je .L5e76
.L5dd7:
	mov rdi, rbx
	call find_native_hash_index
	test eax, eax
	js .L5e76
	mov ecx, eax
	shr ecx, 3
	lea rdx, [rip + natives_data_16cb30]
	movzx ecx, byte ptr [rcx + rdx]
	and eax, 7
	bt ecx, eax
	jae .L5e76
	mov rdi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp lookup_native_hash_value
.L5e0f:
	lea rdi, [rip + aPlayerPedId]
	mov rsi, rdi
	call strcmp
	test eax, eax
	je .L5e4c
	lea r12, [rip + natives_pointer_1bd508]
	xor r15d, r15d
	lea r14, [rip + aPlayerPedId]
.L5e33:
	inc r15
	mov rdi, qword ptr [r12]
	mov rsi, r14
	call strcmp
	add r12, 24
	test eax, eax
	jne .L5e33
	jmp .L5e4f
.L5e4c:
	xor r15d, r15d
.L5e4f:
	lea rax, [r15 + 2*r15]
	lea rcx, [rip + pointer_1bd4f0]
	mov rax, qword ptr [rcx + 8*rax + 8]
	mov qword ptr [rip + natives_long_2056a0], rax
	mov byte ptr [rip + natives_byte_2056a8], 1
	cmp rax, rbx
	jne .L5dd7
.L5e76:
	xor eax, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size filter_native_hook_lookup, . - filter_native_hook_lookup
.endif

// Unsure: calls the script time query and discards its value.
.ifndef FROM_C_query_script_clock_tick
	.section .text.query_script_clock_tick,"ax",@progbits
	.globl query_script_clock_tick
	.type query_script_clock_tick,@function
query_script_clock_tick:
	push rbp
	mov rbp, rsp
	call submit_overlay_tick
	call read_game_frame_count
	mov edi, eax
	pop rbp
	jmp update_bone_overrides_tick
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size query_script_clock_tick, . - query_script_clock_tick
.endif

// Traces and adjusts script native calls such as SET_BLIP_SPRITE and REQUEST_MODEL.
.ifndef FROM_C_hook_native_call_by_name
	.section .text.hook_native_call_by_name,"ax",@progbits
	.globl hook_native_call_by_name
	.type hook_native_call_by_name,@function
hook_native_call_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rdx
	mov rbx, rsi
	mov r14, rdi
	call record_text_draw_native
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r15
	call record_still_vehicle
	cmp byte ptr [rip + natives_byte_208498], 0
	je .L9099
	cmp byte ptr [rip + natives_byte_2084a8], 0
	je .L90bc
.L9058:
	cmp byte ptr [rip + natives_byte_2084b8], 0
	je .L90df
.L9061:
	cmp r15, 2
	jb .L9103
.L906b:
	cmp qword ptr [rip + natives_long_208490], r14
	jne .L9103
	mov eax, 2475073858
	mov ecx, dword ptr [rbx + 8]
	lea rdx, [rax + 1392998766]
	cmp rcx, rdx
	jne .L9155
	mov qword ptr [rbx + 8], rax
	jmp .L9155
.L9099:
	lea rdi, [rip + aSetBlipSprite]
	call find_native_name_table_entry
	mov qword ptr [rip + natives_long_208490], rax
	mov byte ptr [rip + natives_byte_208498], 1
	cmp byte ptr [rip + natives_byte_2084a8], 0
	jne .L9058
.L90bc:
	lea rdi, [rip + aRequestModel]
	call find_native_name_table_entry
	mov qword ptr [rip + natives_long_2084a0], rax
	mov byte ptr [rip + natives_byte_2084a8], 1
	cmp byte ptr [rip + natives_byte_2084b8], 0
	jne .L9061
.L90df:
	lea rdi, [rip + aDisablePlayerF]
	call find_native_name_table_entry
	mov qword ptr [rip + natives_long_2084b0], rax
	mov byte ptr [rip + natives_byte_2084b8], 1
	cmp r15, 2
	jae .L906b
.L9103:
	test r15, r15
	je .L9123
	cmp qword ptr [rip + natives_long_2084a0], r14
	jne .L9123
	mov rdi, qword ptr [rbx]
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp note_missing_part_id
.L9123:
	cmp r15, 2
	jb .L9155
	cmp qword ptr [rip + natives_long_2084b0], r14
	jne .L9155
	cmp dword ptr [rbx + 8], 0
	je .L9155
	call is_input_blocked_recently
	test al, al
	je .L9155
	mov edi, 63231
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp block_keys_for_frames
.L9155:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size hook_native_call_by_name, . - hook_native_call_by_name
.endif

// Searches a name table for a matching native name and returns its value.
.ifndef FROM_C_find_native_name_table_entry
	.section .text.find_native_name_table_entry,"ax",@progbits
	.globl find_native_name_table_entry
	.type find_native_name_table_entry,@function
find_native_name_table_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	mov r15d, 8
	lea r12, [rip + natives_pointer_1bd850]
	xor ebx, ebx
	nop dword ptr [rax]
.L9180:
	mov rdi, qword ptr [r15 + r12 - 8]
	mov rsi, r14
	call strcmp
	test eax, eax
	je .L91a0
	add r15, 24
	cmp r15, 728
	jne .L9180
	jmp .L91a4
.L91a0:
	mov rbx, qword ptr [r15 + r12]
.L91a4:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_native_name_table_entry, . - find_native_name_table_entry
.endif

// Registers a pair of fixed addresses with the hook installer.
.ifndef FROM_C_register_native_hook_pair
	.section .text.register_native_hook_pair,"ax",@progbits
	.globl register_native_hook_pair
	.type register_native_hook_pair,@function
register_native_hook_pair:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	xor edi, edi
	call set_native_hook_installer
	mov qword ptr [rbp - 16], GAME_401050
	mov qword ptr [rbp - 8], GAME_401000
	lea rdi, [rbp - 16]
	call set_native_thread_hooks
	mov al, 1
	add rsp, 16
	pop rbp
	ret
	.size register_native_hook_pair, . - register_native_hook_pair
.endif

// Switch that maps known native hashes to table values.
.ifndef FROM_C_map_native_hash_to_value
	.section .text.map_native_hash_to_value,"ax",@progbits
	.globl map_native_hash_to_value
	.type map_native_hash_to_value,@function
map_native_hash_to_value:
	xor eax, eax
	cmp edi, 959670862
	jg .L9232
	cmp edi, 3901091605
	jg .L9276
	cmp edi, 3621677853
	jle .L92ee
	cmp edi, 3621677854
	je .L9397
	cmp edi, 3626896338
	je .L9373
	cmp edi, 3736290067
	jne .L93e5
	lea rax, [rip + natives_data_16cf68]
	jmp .L93dd
.L9232:
	cmp edi, 1662638960
	jg .L92b2
	cmp edi, 1360019508
	jle .L9312
	cmp edi, 1360019509
	je .L93a0
	cmp edi, 1463068996
	je .L937c
	cmp edi, 1531509048
	jne .L93e5
	lea rax, [rip + natives_data_16cf98]
	jmp .L93dd
.L9276:
	cmp edi, 359624984
	jle .L9336
	cmp edi, 359624985
	je .L93a9
	cmp edi, 387518684
	je .L9385
	cmp edi, 398377320
	jne .L93e5
	lea rax, [rip + natives_data_16cfb8]
	jmp .L93dd
.L92b2:
	cmp edi, 1877832123
	jle .L935a
	cmp edi, 1877832124
	je .L93b2
	cmp edi, 2080465600
	je .L938e
	cmp edi, 2107936042
	jne .L93e5
	lea rax, [rip + natives_data_16cfd8]
	jmp .L93dd
.L92ee:
	cmp edi, 2791226036
	je .L93bb
	cmp edi, 3350541322
	jne .L93e5
	lea rax, [rip + natives_data_16cf70]
	jmp .L93dd
.L9312:
	cmp edi, 959670863
	je .L93c4
	cmp edi, 1137550768
	jne .L93e5
	lea rax, [rip + natives_data_16cfd0]
	jmp .L93dd
.L9336:
	cmp edi, 3901091606
	je .L93cd
	cmp edi, 97156178
	jne .L93e5
	lea rax, [rip + natives_data_16cf58]
	jmp .L93dd
.L935a:
	cmp edi, 1662638961
	je .L93d6
	cmp edi, 1840825903
	jne .L93e5
	lea rax, [rip + natives_data_16cf80]
	jmp .L93dd
.L9373:
	lea rax, [rip + natives_data_16cfe0]
	jmp .L93dd
.L937c:
	lea rax, [rip + natives_data_16cf90]
	jmp .L93dd
.L9385:
	lea rax, [rip + natives_data_16cfe8]
	jmp .L93dd
.L938e:
	lea rax, [rip + natives_data_16cf88]
	jmp .L93dd
.L9397:
	lea rax, [rip + natives_data_16cfa8]
	jmp .L93dd
.L93a0:
	lea rax, [rip + natives_data_16cfc0]
	jmp .L93dd
.L93a9:
	lea rax, [rip + natives_data_16cf78]
	jmp .L93dd
.L93b2:
	lea rax, [rip + natives_data_16cfc8]
	jmp .L93dd
.L93bb:
	lea rax, [rip + natives_data_16cf60]
	jmp .L93dd
.L93c4:
	lea rax, [rip + natives_data_16cfa0]
	jmp .L93dd
.L93cd:
	lea rax, [rip + natives_data_16cfb0]
	jmp .L93dd
.L93d6:
	lea rax, [rip + natives_data_16cf50]
.L93dd:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rax + 4]
	pop rbp
.L93e5:
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size map_native_hash_to_value, . - map_native_hash_to_value
.endif

// Unsure: resolves a list of native names once and runs the handler for the one called.
.ifndef FROM_C_dispatch_hooked_native
	.section .text.dispatch_hooked_native,"ax",@progbits
	.globl dispatch_hooked_native
	.type dispatch_hooked_native,@function
dispatch_hooked_native:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 72], rdi
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 64], rcx
	cmp byte ptr [rip + natives_byte_208500], 0
	jne .L94ea
	xor r13d, r13d
	lea r14, [rip + natives_pointer_1bdb80]
	lea r15, [rip + natives_long_2084d0]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9480:
	mov rax, r13
	shl rax, 4
	lea rcx, [rip + natives_pointer_1bdb20]
	mov r12, qword ptr [rax + rcx]
	mov ebx, 8
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L94a0:
	mov rdi, qword ptr [rbx + r14 - 8]
	mov rsi, r12
	call strcmp
	test eax, eax
	je .L94d0
	add rbx, 24
	cmp rbx, 728
	jne .L94a0
	xor eax, eax
	jmp .L94d4
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L94d0:
	mov rax, qword ptr [rbx + r14]
.L94d4:
	mov qword ptr [r15 + 8*r13], rax
	cmp r13, 4
	ja .L94ea
	inc r13
	test byte ptr [rip + natives_byte_208500], 1
	je .L9480
.L94ea:
	mov byte ptr [rip + natives_byte_208500], 1
	mov rcx, qword ptr [rbp - 72]
	cmp qword ptr [rip + natives_long_2084d0], rcx
	jne .L950a
	xor eax, eax
	mov r14, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 56]
	jmp .L955c
.L950a:
	mov eax, 1
	cmp qword ptr [rip + natives_long_2084d8], rcx
	mov r14, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 56]
	je .L955c
	mov eax, 2
	cmp qword ptr [rip + natives_long_2084e0], rcx
	je .L955c
	mov eax, 3
	cmp qword ptr [rip + natives_long_2084e8], rcx
	je .L955c
	mov eax, 4
	cmp qword ptr [rip + natives_long_2084f0], rcx
	je .L955c
	mov eax, 5
	cmp qword ptr [rip + natives_long_2084f8], rcx
	jne .L9613
.L955c:
	shl eax, 4
	lea rcx, [rip + natives_pointer_1bdb20]
	movzx ebx, byte ptr [rax + rcx + 8]
	call qword ptr [rip + long_2084c0]
	test al, al
	je .L9613
	mov edi, dword ptr [r15 + 8]
	call map_native_hash_to_value
	test eax, eax
	je .L9613
	mov ecx, dword ptr [rip + int_2084c8]
	test ecx, eax
	jne .L9599
	xorps xmm0, xmm0
	jmp .L95a1
.L9599:
	movss xmm0, dword ptr [rip + int_16c594]
.L95a1:
	mov edx, dword ptr [rip + int_2084cc]
	movss dword ptr [rbp - 44], xmm0
	cmp ebx, 3
	ja .L95fb
	mov esi, ebx
	lea rdi, [rip + jpt_95C1]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	xor edx, edx
	test ecx, eax
	setne dl
	mov qword ptr [r14], rdx
	jmp .L9613
	test edx, eax
	sete dl
	test ecx, eax
	setne al
	jmp .L95e5
	test edx, eax
	setne dl
	test ecx, eax
	sete al
.L95e5:
	and al, dl
	movzx eax, al
	mov qword ptr [r14], rax
	jmp .L9613
	xor edx, edx
	test ecx, eax
	sete dl
	mov qword ptr [r14], rdx
	jmp .L9613
.L95fb:
	mov qword ptr [r14], 0
	lea rsi, [rbp - 44]
	mov edx, 4
	mov rdi, r14
	call memcpy_import
.L9613:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_9621
inside_9621:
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
	.size dispatch_hooked_native, . - dispatch_hooked_native
.endif

// Calls a script native and returns its integer result.
.ifndef FROM_C_read_game_frame_count
	.section .text.read_game_frame_count,"ax",@progbits
	.globl read_game_frame_count
	.type read_game_frame_count,@function
read_game_frame_count:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	mov rdi, qword ptr [rip + natives_data_20f858]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	lea rax, [rbp - 80]
	mov qword ptr [rbp - 24], rax
	lea rax, [rbp - 64]
	mov qword ptr [rbp - 16], rax
	movabs rax, 8589934592
	mov qword ptr [rbp - 8], rax
	lea rsi, [rbp - 24]
	call call_routine_with_context
	mov eax, dword ptr [rbp - 64]
	add rsp, 80
	pop rbp
	ret
	.byte 0x66,0x90
	.size read_game_frame_count, . - read_game_frame_count
.endif

// Stores a function pointer used to look up game classes.
.ifndef FROM_C_set_game_class_lookup
	.section .text.set_game_class_lookup,"ax",@progbits
	.globl set_game_class_lookup
	.type set_game_class_lookup,@function
set_game_class_lookup:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + natives_long_20fb58], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_game_class_lookup, . - set_game_class_lookup
.endif

// Looks up an entry for an object through a game function and returns three values.
.ifndef FROM_C_find_game_class_method
	.section .text.find_game_class_method,"ax",@progbits
	.globl find_game_class_method
	.type find_game_class_method,@function
find_game_class_method:
	xorps xmm0, xmm0
	movups xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 0
	xor eax, eax
	test rdi, rdi
	je .Lec5d
	cmp qword ptr [rip + natives_long_20fb58], 0
	je .Lec5d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov rbx, rsi
	mov r14, rdi
	call strlen
	cmp rax, 255
	ja .Lec4a
	mov rdi, r14
	mov esi, 1
	call qword ptr [rip + natives_long_20fb58]
	mov r12, rax
	lea rcx, [rax - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .Lec4c
	mov ecx, r12d
	and ecx, 7
	jne .Lec4c
	movabs r13, 140737488289792
	lea rdi, [rbp - 320]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov rcx, qword ptr [rbp - 320]
	lea rdx, [rcx - 65536]
	xor eax, eax
	cmp rdx, r13
	jae .Lec4c
	and ecx, 7
	jne .Lec4c
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	movaps xmmword ptr [rbp - 176], xmm0
	movaps xmmword ptr [rbp - 192], xmm0
	movaps xmmword ptr [rbp - 208], xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov esi, 320
	add rsi, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rdi, r12
	call qword ptr [rbp - 48]
	mov r15, rax
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov esi, 328
	add rsi, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	lea rsi, [rbp - 320]
	mov rdi, r12
	mov edx, 256
	mov rcx, r14
	call qword ptr [rbp - 48]
	lea rcx, [r15 - 65536]
	xor eax, eax
	cmp rcx, r13
	jae .Lec4c
	mov ecx, r15d
	and ecx, 7
	jne .Lec4c
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r15
	call memcpy_import
	mov rcx, qword ptr [rbp - 48]
	lea rdx, [rcx - 65536]
	xor eax, eax
	cmp rdx, r13
	jae .Lec4c
	and ecx, 7
	jne .Lec4c
	cmp byte ptr [rbp - 320], 0
	je .Lec4c
	mov qword ptr [rbp - 56], 0
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	add rsi, 48
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	lea rsi, [rbp - 320]
	lea rdx, [rbp - 56]
	mov rdi, r15
	call qword ptr [rbp - 48]
	mov rcx, rax
	cmp rax, -1
	setne al
	je .Lec4c
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], rdx
	jmp .Lec4c
.Lec4a:
	xor eax, eax
.Lec4c:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Lec5d:
	ret
	.byte 0x66,0x90
	.size find_game_class_method, . - find_game_class_method
.endif

// Looks up an entry for a name and calls its creator function.
.ifndef FROM_C_create_game_object_instance
	.section .text.create_game_object_instance,"ax",@progbits
	.globl create_game_object_instance
	.type create_game_object_instance,@function
create_game_object_instance:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	xorps xmm0, xmm0
	movups xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 0
	mov qword ptr [rdx], 0
	test rdi, rdi
	je .Ledab
	cmp qword ptr [rip + natives_long_20fb58], 0
	je .Ledab
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	call strlen
	cmp rax, 255
	ja .Ledab
	mov rdi, r14
	mov esi, 1
	call qword ptr [rip + natives_long_20fb58]
	mov r12, rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .Ledab
	mov eax, r12d
	and eax, 7
	jne .Ledab
	movabs r13, 140737488289792
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	lea rcx, [rax - 65536]
	cmp rcx, r13
	jae .Ledab
	and eax, 7
	jne .Ledab
	mov qword ptr [rbp - 56], 0
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	add rsi, 48
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	lea rdx, [rbp - 56]
	mov rdi, r12
	mov rsi, r14
	call qword ptr [rbp - 48]
	cmp rax, -1
	je .Ledab
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [r15], r12
	mov qword ptr [r15 + 8], rax
	mov qword ptr [r15 + 16], rcx
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov esi, 264
	add rsi, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rdi, r12
	mov rsi, r14
	call qword ptr [rbp - 48]
	mov qword ptr [rbx], rax
	mov al, 1
	jmp .Ledad
.Ledab:
	xor eax, eax
.Ledad:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size create_game_object_instance, . - create_game_object_instance
.endif

// Calls a stored method entry with the object offset added.
.ifndef FROM_C_call_object_method_entry
	.section .text.call_object_method_entry,"ax",@progbits
	.globl call_object_method_entry
	.type call_object_method_entry,@function
call_object_method_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rdi]
	test r15, r15
	je .Lee23
	mov ebx, ecx
	mov r14, rdx
	mov r12, qword ptr [rdi + 8]
	add rsi, qword ptr [rdi + 16]
	lea rdi, [rbp - 48]
	mov edx, 8
	mov r13, rsi
	mov rsi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	add rsi, 104
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rdi, r15
	mov rsi, r12
	mov rdx, r13
	mov rcx, r14
	mov r8d, ebx
	call qword ptr [rbp - 48]
	cdqe
	jmp .Lee2a
.Lee23:
	mov rax, -1
.Lee2a:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size call_object_method_entry, . - call_object_method_entry
.endif

// Calls the stored destroy function of an instance and clears the record.
.ifndef FROM_C_destroy_object_instance
	.section .text.destroy_object_instance,"ax",@progbits
	.globl destroy_object_instance
	.type destroy_object_instance,@function
destroy_object_instance:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r14, qword ptr [rdi]
	test r14, r14
	je .Lee8a
	mov r15, qword ptr [rbx + 8]
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov esi, 152
	add rsi, qword ptr [rbp - 32]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rdi, r14
	mov rsi, r15
	call qword ptr [rbp - 32]
.Lee8a:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
	add rsp, 8
	pop rbx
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
	.size destroy_object_instance, . - destroy_object_instance
.endif

// Keeps a record of the arguments of one certain script native for later replay.
.ifndef FROM_C_record_text_draw_native
	.section .text.record_text_draw_native,"ax",@progbits
	.globl record_text_draw_native
	.type record_text_draw_native,@function
record_text_draw_native:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	cmp byte ptr [rip + natives_byte_21ccf0], 0
	jne .L16a40
	movabs rax, 6028082515015567237
	cmp rdi, rax
	jne .L168e3
	cmp rdx, 3
	jb .L168e3
	movsxd rbx, dword ptr [rip + natives_int_21ccf4]
	mov rax, qword ptr [rsi]
	test rbx, rbx
	jle .L16950
	mov ecx, ebx
	lea rdi, [rip + natives_data_21cd08]
	xor edx, edx
	jmp .L168cc
	nop dword ptr [rax]
.L168c0:
	inc rdx
	add rdi, 40
	cmp rcx, rdx
	je .L16947
.L168cc:
	cmp qword ptr [rdi - 8], rax
	jne .L168c0
	mov r8, qword ptr [rdi]
	cmp r8, qword ptr [rsi + 8]
	jne .L168c0
	mov rbx, rdx
	jmp .L16988
.L168e3:
	movabs rax, -7073307050943620730
	cmp rdi, rax
	jne .L16a40
	cmp rdx, 5
	jb .L16a40
	movsxd rax, dword ptr [rip + natives_int_21ccf4]
	mov rcx, qword ptr [rsi]
	test rax, rax
	jle .L169e5
	mov edx, eax
	lea r8, [rip + natives_data_21cd08]
	xor edi, edi
	jmp .L16930
.L16920:
	inc rdi
	add r8, 40
	cmp rdx, rdi
	je .L169e0
.L16930:
	cmp qword ptr [r8 - 8], rcx
	jne .L16920
	mov r9, qword ptr [r8]
	cmp r9, qword ptr [rsi + 8]
	jne .L16920
	mov rax, rdi
	jmp .L16a1d
.L16947:
	cmp ecx, 32
	je .L16a40
.L16950:
	lea ecx, [rbx + 1]
	mov dword ptr [rip + natives_int_21ccf4], ecx
	lea rcx, [rbx + 4*rbx]
	lea rdx, [rip + natives_data_21cd00]
	mov rdi, qword ptr [rsi + 8]
	mov qword ptr [rdx + 8*rcx], rax
	mov qword ptr [rdx + 8*rcx + 8], rdi
	movabs rax, 48087136745816064
	mov qword ptr [rdx + 8*rcx + 16], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rdx + 8*rcx + 24], xmm0
.L16988:
	mov rax, qword ptr [rsi + 16]
	mov qword ptr [rbp - 32], rax
	lea rdi, [rbp - 20]
	lea rax, [rbp - 32]
	mov edx, 4
	mov r14, rsi
	mov rsi, rax
	call memcpy_import
	movss xmm0, dword ptr [rbp - 20]
	lea rax, [rbx + 4*rbx]
	lea rcx, [rip + natives_data_21cd00]
	movss dword ptr [rcx + 8*rax + 16], xmm0
	mov dword ptr [rbp - 32], 0
	lea rdi, [rbp - 20]
	lea rsi, [rbp - 32]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 20]
	mov qword ptr [r14 + 16], rax
	jmp .L16a40
.L169e0:
	cmp edx, 32
	je .L16a40
.L169e5:
	lea edx, [rax + 1]
	mov dword ptr [rip + natives_int_21ccf4], edx
	lea rdx, [rax + 4*rax]
	lea rdi, [rip + natives_data_21cd00]
	mov r8, qword ptr [rsi + 8]
	mov qword ptr [rdi + 8*rdx], rcx
	mov qword ptr [rdi + 8*rdx + 8], r8
	movabs rcx, 48087136745816064
	mov qword ptr [rdi + 8*rdx + 16], rcx
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 8*rdx + 24], xmm0
.L16a1d:
	movzx ecx, byte ptr [rsi + 16]
	lea rax, [rax + 4*rax]
	lea rdx, [rip + natives_data_21cd00]
	mov byte ptr [rdx + 8*rax + 20], cl
	movzx ecx, byte ptr [rsi + 24]
	mov byte ptr [rdx + 8*rax + 21], cl
	movzx ecx, byte ptr [rsi + 32]
	mov byte ptr [rdx + 8*rax + 22], cl
.L16a40:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.globl inside_16a50
inside_16a50:
	cmp dword ptr [rip + natives_int_21ccf4], 0
	je inside_16dfa
	.size record_text_draw_native, . - record_text_draw_native
.endif

// Unsure: walks recorded entries younger than one second and calls their natives again.
.ifndef FROM_C_replay_recorded_text_draws
	.section .text.replay_recorded_text_draws,"ax",@progbits
	.globl replay_recorded_text_draws
	.type replay_recorded_text_draws,@function
replay_recorded_text_draws:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	call get_elapsed_milliseconds
	mov dword ptr [rbp - 44], eax
	cmp dword ptr [rip + natives_int_21ccf4], 0
	jle .L16dec
	xor r15d, r15d
	lea r12, [rip + natives_data_21cd00]
	jmp .L16ace
	nop
.L16a90:
	movsxd rax, dword ptr [rip + natives_int_21ccf4]
	dec rax
	mov dword ptr [rip + natives_int_21ccf4], eax
	lea rax, [rax + 4*rax]
	mov rcx, qword ptr [r12 + 8*rax + 32]
	mov qword ptr [r14 + 32], rcx
	movups xmm0, xmmword ptr [r12 + 8*rax]
	movups xmm1, xmmword ptr [r12 + 8*rax + 16]
	movups xmmword ptr [r14 + 16], xmm1
	movups xmmword ptr [r14], xmm0
.L16ac1:
	cmp r15d, dword ptr [rip + natives_int_21ccf4]
	jge .L16dec
.L16ace:
	movsxd rax, r15d
	lea rbx, [rax + 4*rax]
	cmp byte ptr [r12 + 8*rbx + 23], 0
	je .L16af0
	mov eax, dword ptr [rbp - 44]
	sub eax, dword ptr [r12 + 8*rbx + 36]
	cmp eax, 1000
	jb .L16cc8
.L16af0:
	lea r14, [r12 + 8*rbx]
	movabs rdi, -3318896154311907052
	call begin_native_call_context
	mov rdi, qword ptr [r14]
	call add_native_call_argument
	mov rdi, qword ptr [r14 + 8]
	call add_native_call_argument
	mov byte ptr [rip + natives_byte_21ccf0], 1
	call run_prepared_native_handler
	mov byte ptr [rip + natives_byte_21ccf0], 0
	test rax, rax
	je .L16a90
	cmp byte ptr [rax], 0
	je .L16a90
	mov r13, qword ptr [r14]
	mov qword ptr [rbp - 64], r15
	mov r15, qword ptr [r14 + 8]
	movabs rdi, 7810943464322015481
	call begin_native_call_context
	mov rdi, r13
	call add_native_call_argument
	mov rdi, r15
	mov r15, qword ptr [rbp - 64]
	call add_native_call_argument
	xor edi, edi
	call add_native_call_argument
	mov byte ptr [rip + natives_byte_21ccf0], 1
	call run_prepared_native_handler
	mov byte ptr [rip + natives_byte_21ccf0], 0
	test rax, rax
	je .L16a90
	lea r13, [r12 + 8*rbx]
	add r13, 23
	mov edx, 12
	lea r15, [rbp - 56]
	mov rdi, r15
	mov rsi, rax
	call memcpy_import
	mov qword ptr [rbp - 152], r13
	cmp byte ptr [r13], 0
	je .L16bd1
	lea rsi, [r12 + 8*rbx]
	add rsi, 24
	mov edx, 8
	mov rdi, r15
	call memcmp
	test eax, eax
	je .L16c8e
.L16bd1:
	movabs rdi, 7921599310134334988
	call begin_native_call_context
	mov rdi, qword ptr [r14]
	call add_native_call_argument
	mov rdi, qword ptr [r14 + 8]
	call add_native_call_argument
	mov byte ptr [rip + natives_byte_21ccf0], 1
	call run_prepared_native_handler
	mov byte ptr [rip + natives_byte_21ccf0], 0
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	test rax, rax
	je .L16c1c
	mov r13, qword ptr [rax]
	jmp .L16c1f
.L16c1c:
	xor r13d, r13d
.L16c1f:
	lea r14, [rbp - 56]
	movabs rdi, 3434936001494458922
	call begin_native_call_context
	mov rdi, r13
	call add_native_call_argument
	lea rdi, [rbp - 144]
	call add_native_call_argument
	lea rdi, [rbp - 80]
	call add_native_call_argument
	mov byte ptr [rip + natives_byte_21ccf0], 1
	call run_prepared_native_handler
	mov byte ptr [rip + natives_byte_21ccf0], 0
	movss xmm1, dword ptr [rbp - 72]
	movss xmm2, dword ptr [rbp - 136]
	movaps xmm0, xmm2
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	cmpless xmm0, xmm1
	andps xmm1, xmm0
	andnps xmm0, xmm2
	orps xmm0, xmm1
	addss xmm0, dword ptr [rbp - 48]
	jmp .L16c98
.L16c8e:
	movss xmm0, dword ptr [r12 + 8*rbx + 32]
	mov r14, r15
.L16c98:
	movss dword ptr [rbp - 48], xmm0
	lea rdi, [r12 + 8*rbx]
	add rdi, 24
	mov edx, 12
	mov rsi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 152]
	mov byte ptr [rax], 1
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r12 + 8*rbx + 36], eax
	mov r15, qword ptr [rbp - 64]
.L16cc8:
	inc r15d
	xorps xmm0, xmm0
	ucomiss xmm0, dword ptr [r12 + 8*rbx + 16]
	jae .L16ac1
	lea rax, [r12 + 8*rbx]
	add rax, 16
	mov qword ptr [rbp - 64], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movzx eax, byte ptr [r12 + 8*rbx + 20]
	mov qword ptr [rbp - 128], rax
	movzx eax, byte ptr [r12 + 8*rbx + 21]
	mov qword ptr [rbp - 120], rax
	movzx eax, byte ptr [r12 + 8*rbx + 22]
	mov qword ptr [rbp - 112], rax
	movss xmm0, dword ptr [rip + natives_int_1be094]
	movss dword ptr [rbp - 80], xmm0
	mov edx, 4
	lea rdi, [rbp - 56]
	mov r14, r12
	lea r13, [rbp - 80]
	mov rsi, r13
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 104], rax
	mov rax, qword ptr [rbp - 64]
	movss xmm0, dword ptr [rax]
	mulss xmm0, dword ptr [rip + natives_int_1be090]
	movss dword ptr [rbp - 80], xmm0
	mov edx, 4
	lea rdi, [rbp - 56]
	mov rsi, r13
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 96], rax
	lea rsi, [r12 + 8*rbx]
	add rsi, 24
	mov edx, 12
	lea rdi, [rbp - 144]
	call memcpy_import
	movabs rdi, -1006879924157014093
	call begin_native_call_context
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
	mov byte ptr [rip + natives_byte_21ccf0], 1
	call run_prepared_native_handler
	mov byte ptr [rip + natives_byte_21ccf0], 0
	jmp .L16ac1
.L16dec:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_16dfa
inside_16dfa:
	ret
	int3
	int3
	int3
	int3
	int3
	.size replay_recorded_text_draws, . - replay_recorded_text_draws
.endif

// Starts a script native call for a hash.
.ifndef FROM_C_begin_native_call
	.section .text.begin_native_call,"ax",@progbits
	.globl begin_native_call
	.type begin_native_call,@function
begin_native_call:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp begin_native_call_context
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size begin_native_call, . - begin_native_call
.endif

// Adds one argument to the native call.
.ifndef FROM_C_push_native_argument
	.section .text.push_native_argument,"ax",@progbits
	.globl push_native_argument
	.type push_native_argument,@function
push_native_argument:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp add_native_call_argument
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size push_native_argument, . - push_native_argument
.endif

// Runs the prepared native call and returns the result buffer.
.ifndef FROM_C_finish_native_call
	.section .text.finish_native_call,"ax",@progbits
	.globl finish_native_call
	.type finish_native_call,@function
finish_native_call:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp run_prepared_native_handler
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size finish_native_call, . - finish_native_call
.endif

// Unsure: passes a non-null value on to a helper.
.ifndef FROM_C_forward_nonnull_native_helper
	.section .text.forward_nonnull_native_helper,"ax",@progbits
	.globl forward_nonnull_native_helper
	.type forward_nonnull_native_helper,@function
forward_nonnull_native_helper:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L1d2df
	pop rbp
	jmp export_show_screen_message
.L1d2df:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size forward_nonnull_native_helper, . - forward_nonnull_native_helper
.endif

// Returns whether the hash has a value in the native table.
.ifndef FROM_C_is_native_hash_known
	.section .text.is_native_hash_known,"ax",@progbits
	.globl is_native_hash_known
	.type is_native_hash_known,@function
is_native_hash_known:
	push rbp
	mov rbp, rsp
	call lookup_native_hash_value
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_native_hash_known, . - is_native_hash_known
.endif

// Returns the text for a status code from 0 to 5.
.ifndef FROM_C_get_native_call_status_text
	.section .text.get_native_call_status_text,"ax",@progbits
	.globl get_native_call_status_text
	.type get_native_call_status_text,@function
get_native_call_status_text:
	push rbp
	mov rbp, rsp
	cmp edi, 5
	ja .L25f9b
	mov eax, edi
	lea rcx, [rip + natives_data_186900]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	pop rbp
	ret
.L25f9b:
	lea rax, [rip + text_158a67]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_native_call_status_text, . - get_native_call_status_text
.endif

// Stores the function that finds native handlers.
.ifndef FROM_C_set_native_table_lookup
	.section .text.set_native_table_lookup,"ax",@progbits
	.globl set_native_table_lookup
	.type set_native_table_lookup,@function
set_native_table_lookup:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + natives_long_2266d0], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_native_table_lookup, . - set_native_table_lookup
.endif

// Stores a function pointer used for native hooks.
.ifndef FROM_C_set_native_hook_installer
	.section .text.set_native_hook_installer,"ax",@progbits
	.globl set_native_hook_installer
	.type set_native_hook_installer,@function
set_native_hook_installer:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + natives_long_2266d8], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_native_hook_installer, . - set_native_hook_installer
.endif

// Stores one of the native call function pointers.
.ifndef FROM_C_set_native_setup_callback_one
	.section .text.set_native_setup_callback_one,"ax",@progbits
	.globl set_native_setup_callback_one
	.type set_native_setup_callback_one,@function
set_native_setup_callback_one:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + natives_long_2266e0], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_native_setup_callback_one, . - set_native_setup_callback_one
.endif

// Stores another native call function pointer.
.ifndef FROM_C_set_native_setup_callback_two
	.section .text.set_native_setup_callback_two,"ax",@progbits
	.globl set_native_setup_callback_two
	.type set_native_setup_callback_two,@function
set_native_setup_callback_two:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + natives_long_2266e8], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_native_setup_callback_two, . - set_native_setup_callback_two
.endif

// Stores two native call function pointers.
.ifndef FROM_C_set_native_setup_callback_pair
	.section .text.set_native_setup_callback_pair,"ax",@progbits
	.globl set_native_setup_callback_pair
	.type set_native_setup_callback_pair,@function
set_native_setup_callback_pair:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + natives_long_2266f0], rdi
	mov qword ptr [rip + natives_long_2266f8], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_native_setup_callback_pair, . - set_native_setup_callback_pair
.endif

// Returns the stored hook function pointer.
.ifndef FROM_C_get_native_hook_installer
	.section .text.get_native_hook_installer,"ax",@progbits
	.globl get_native_hook_installer
	.type get_native_hook_installer,@function
get_native_hook_installer:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + natives_long_2266d8]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_native_hook_installer, . - get_native_hook_installer
.endif

// Returns the fixed record of three special native hashes.
.ifndef FROM_C_get_builtin_native_record
	.section .text.get_builtin_native_record,"ax",@progbits
	.globl get_builtin_native_record
	.type get_builtin_native_record,@function
get_builtin_native_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	movabs rax, 8367781473060165650
	cmp rdi, rax
	je .L26063
	xor eax, eax
	movabs rcx, 7237831195744897655
	cmp rdi, rcx
	je .L26068
	movabs rcx, -7860765126802495329
	cmp rdi, rcx
	jne .L2609c
	mov eax, 1
	jmp .L26068
.L26063:
	mov eax, 2
.L26068:
	lea r14, [rax + 2*rax]
	lea r15, [rip + natives_data_1be170]
	mov rdi, qword ptr [r15 + 8*r14 + 8]
	mov qword ptr [rbx], rdi
	mov rax, qword ptr [rip + natives_long_2266d8]
	test rax, rax
	je .L2608b
	call rax
	jmp .L2608d
.L2608b:
	xor eax, eax
.L2608d:
	mov qword ptr [rbx + 8], rax
	mov rax, qword ptr [r15 + 8*r14 + 16]
	mov qword ptr [rbx + 16], rax
	mov al, 1
.L2609c:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_builtin_native_record, . - get_builtin_native_record
.endif

// Copies the call counters into the caller's record.
.ifndef FROM_C_get_native_call_statistics
	.section .text.get_native_call_statistics,"ax",@progbits
	.globl get_native_call_statistics
	.type get_native_call_statistics,@function
get_native_call_statistics:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movups xmm0, xmmword ptr [rip + natives_block_226710]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + natives_block_226700]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_native_call_statistics, . - get_native_call_statistics
.endif

// Clears the function pointers, argument state and counters.
.ifndef FROM_C_reset_native_invoker
	.section .text.reset_native_invoker,"ax",@progbits
	.globl reset_native_invoker
	.type reset_native_invoker,@function
reset_native_invoker:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + natives_long_2266d0], 0
	mov qword ptr [rip + natives_long_2266d8], 0
	mov qword ptr [rip + natives_long_2266e0], 0
	mov qword ptr [rip + natives_long_2266e8], 0
	mov byte ptr [rip + natives_byte_226740], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + natives_block_226720], xmm0
	mov qword ptr [rip + natives_long_226730], 0
	mov qword ptr [rip + natives_long_226748], 0
	mov byte ptr [rip + natives_byte_226750], 0
	movaps xmmword ptr [rip + natives_block_2267e0], xmm0
	movaps xmmword ptr [rip + natives_block_2267f0], xmm0
	movaps xmmword ptr [rip + natives_block_226800], xmm0
	movaps xmmword ptr [rip + natives_block_226810], xmm0
	movaps xmmword ptr [rip + natives_block_226820], xmm0
	movaps xmmword ptr [rip + natives_block_226830], xmm0
	movaps xmmword ptr [rip + natives_block_226840], xmm0
	movaps xmmword ptr [rip + natives_block_226850], xmm0
	movups xmmword ptr [rip + natives_block_226710], xmm0
	movups xmmword ptr [rip + natives_block_226700], xmm0
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_native_invoker, . - reset_native_invoker
.endif

// Looks up the handler of a hash and starts a new argument list.
.ifndef FROM_C_begin_native_call_context
	.section .text.begin_native_call_context,"ax",@progbits
	.globl begin_native_call_context
	.type begin_native_call_context,@function
begin_native_call_context:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov byte ptr [rip + natives_byte_226740], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + natives_block_226720], xmm0
	mov qword ptr [rip + natives_long_226730], 0
	mov qword ptr [rip + natives_long_226748], 0
	mov byte ptr [rip + natives_byte_226750], 0
	movaps xmmword ptr [rbp - 48], xmm0
	mov qword ptr [rbp - 32], 0
	mov rax, qword ptr [rip + natives_long_2266d0]
	test rax, rax
	je .L261e5
	lea rsi, [rbp - 48]
	mov rdi, rbx
	call rax
	test al, al
	je .L26219
	jmp .L26261
.L261e5:
	movabs rax, 8367781473060165650
	cmp rbx, rax
	je .L26229
	movabs rax, 7237831195744897655
	cmp rbx, rax
	je .L26225
	movabs rax, -7860765126802495329
	cmp rbx, rax
	jne .L26219
	mov eax, 1
	jmp .L2622e
.L26219:
	mov dword ptr [rip + natives_block_226710], 1
	jmp .L26285
.L26225:
	xor eax, eax
	jmp .L2622e
.L26229:
	mov eax, 2
.L2622e:
	lea r14, [rax + 2*rax]
	lea r15, [rip + natives_data_1be170]
	mov rdi, qword ptr [r15 + 8*r14 + 8]
	mov qword ptr [rbp - 48], rdi
	mov rax, qword ptr [rip + natives_long_2266d8]
	test rax, rax
	je .L26252
	call rax
	jmp .L26254
.L26252:
	xor eax, eax
.L26254:
	mov qword ptr [rbp - 40], rax
	mov rax, qword ptr [r15 + 8*r14 + 16]
	mov qword ptr [rbp - 32], rax
.L26261:
	mov rax, qword ptr [rbp - 32]
	mov qword ptr [rip + natives_long_226730], rax
	movaps xmm0, xmmword ptr [rbp - 48]
	movups xmmword ptr [rip + natives_block_226720], xmm0
	mov qword ptr [rip + natives_long_226738], rbx
	mov byte ptr [rip + natives_byte_226740], 1
.L26285:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size begin_native_call_context, . - begin_native_call_context
.endif

// Adds one 64-bit argument, flagging overflow past 16.
.ifndef FROM_C_add_native_call_argument
	.section .text.add_native_call_argument,"ax",@progbits
	.globl add_native_call_argument
	.type add_native_call_argument,@function
add_native_call_argument:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + natives_long_226748]
	cmp rax, 16
	jb .L262aa
	mov byte ptr [rip + natives_byte_226750], 1
	pop rbp
	ret
.L262aa:
	lea rcx, [rax + 1]
	mov qword ptr [rip + natives_long_226748], rcx
	lea rcx, [rip + natives_data_226760]
	mov qword ptr [rcx + 8*rax], rdi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size add_native_call_argument, . - add_native_call_argument
.endif

// Calls the found handler with the arguments and returns the result.
.ifndef FROM_C_run_prepared_native_handler
	.section .text.run_prepared_native_handler,"ax",@progbits
	.globl run_prepared_native_handler
	.type run_prepared_native_handler,@function
run_prepared_native_handler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov ebx, 2
	cmp byte ptr [rip + natives_byte_226740], 1
	jne .L2632f
	mov ebx, 3
	cmp byte ptr [rip + natives_byte_226750], 0
	jne .L2632f
	mov ebx, 4
	call is_tick_claimed
	test al, al
	je .L2632f
	mov rbx, qword ptr [rip + natives_long_226748]
	test rbx, rbx
	je .L26444
	cmp rbx, 4
	jae .L263c5
	xor eax, eax
	jmp .L26407
.L2632f:
	inc qword ptr [rip + natives_data_226708]
	mov dword ptr [rip + natives_block_226710], ebx
	mov dword ptr [rip + natives_data_226714], 0
.L26346:
	mov byte ptr [rip + natives_byte_226740], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + natives_block_226720], xmm0
	mov qword ptr [rip + natives_long_226730], 0
	mov qword ptr [rip + natives_long_226748], 0
	mov byte ptr [rip + natives_byte_226750], 0
	movaps xmmword ptr [rip + natives_block_2267e0], xmm0
	movaps xmmword ptr [rip + natives_block_2267f0], xmm0
	movaps xmmword ptr [rip + natives_block_226800], xmm0
	movaps xmmword ptr [rip + natives_block_226810], xmm0
	movaps xmmword ptr [rip + natives_block_226820], xmm0
	movaps xmmword ptr [rip + natives_block_226830], xmm0
	movaps xmmword ptr [rip + natives_block_226840], xmm0
	movaps xmmword ptr [rip + natives_block_226850], xmm0
.L263ac:
	lea rax, [rip + natives_block_2267e0]
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L263c5:
	mov rax, rbx
	and rax, -4
	xor ecx, ecx
	lea rdx, [rip + natives_data_226760]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L263e0:
	movaps xmm0, xmmword ptr [rdx + 8*rcx]
	movaps xmm1, xmmword ptr [rdx + 8*rcx + 16]
	movaps xmmword ptr [rbp + 8*rcx - 176], xmm0
	movaps xmmword ptr [rbp + 8*rcx - 160], xmm1
	add rcx, 4
	cmp rax, rcx
	jne .L263e0
	cmp rbx, rax
	je .L26444
.L26407:
	mov rcx, rbx
	sub rcx, rax
	lea rdx, [8*rax - 176]
	add rdx, rbp
	shl rax, 3
	xor esi, esi
	lea rdi, [rip + natives_data_226760]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L26430:
	lea r8, [rax + 8*rsi]
	mov r8, qword ptr [rdi + r8]
	mov qword ptr [rdx + 8*rsi], r8
	inc rsi
	cmp rcx, rsi
	jne .L26430
.L26444:
	mov rax, qword ptr [rip + natives_long_2266e0]
	test rax, rax
	je .L26463
	mov rdi, qword ptr [rip + natives_long_226738]
	lea rsi, [rbp - 176]
	mov rdx, rbx
	call rax
.L26463:
	mov qword ptr [rbp - 48], rbx
	mov r13, qword ptr [rip + natives_block_226720]
	mov r15, qword ptr [rip + natives_data_226728]
	mov r14, qword ptr [rip + natives_long_226738]
	mov byte ptr [rip + natives_byte_226740], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + natives_block_226720], xmm0
	mov qword ptr [rip + natives_long_226730], 0
	mov qword ptr [rip + natives_long_226748], 0
	mov byte ptr [rip + natives_byte_226750], 0
	movaps xmmword ptr [rip + natives_block_2267e0], xmm0
	movaps xmmword ptr [rip + natives_block_2267f0], xmm0
	movaps xmmword ptr [rip + natives_block_226800], xmm0
	movaps xmmword ptr [rip + natives_block_226810], xmm0
	movaps xmmword ptr [rip + natives_block_226820], xmm0
	movaps xmmword ptr [rip + natives_block_226830], xmm0
	movaps xmmword ptr [rip + natives_block_226840], xmm0
	movaps xmmword ptr [rip + natives_block_226850], xmm0
	rdtsc
	mov r12, rdx
	shl r12, 32
	or r12, rax
	mov rax, r12
	sub rax, qword ptr [rip + long_2260b8]
	cmp rax, qword ptr [rip + data_226068]
	jbe .L2651d
	mov qword ptr [rip + data_226068], rax
	mov rax, qword ptr [rip + long_2260c0]
	mov qword ptr [rip + block_226070], rax
	mov qword ptr [rip + data_226078], r14
.L2651d:
	mov rax, qword ptr [rip + natives_long_2266f0]
	test rax, rax
	je .L2655c
	call rax
	mov ebx, eax
	lea r8, [rip + natives_block_2267e0]
	lea rdx, [rbp - 176]
	mov rdi, r13
	mov rsi, r15
	mov r13, qword ptr [rbp - 48]
	mov rcx, r13
	call invoke_native_handler_safely
	mov r15d, eax
	test bl, bl
	je .L2657f
	call qword ptr [rip + natives_long_2266f8]
	jmp .L2657f
.L2655c:
	lea r8, [rip + natives_block_2267e0]
	lea rdx, [rbp - 176]
	mov rdi, r13
	mov rsi, r15
	mov r13, qword ptr [rbp - 48]
	mov rcx, r13
	call invoke_native_handler_safely
	mov r15d, eax
.L2657f:
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rip + long_2260b8], rdx
	sub rdx, r12
	add qword ptr [rip + block_226040], rdx
	mov qword ptr [rip + long_2260c0], r14
	inc dword ptr [rip + block_226050]
	mov rax, r14
	shr rax, 32
	xor eax, r14d
	and eax, 63
	lea rax, [rax + 2*rax]
	lea rcx, [rip + block_2260d0]
	cmp qword ptr [rcx + 8*rax], r14
	jne .L265d1
	mov rdi, qword ptr [rcx + 8*rax + 8]
	mov esi, dword ptr [rcx + 8*rax + 16]
	inc esi
	jmp .L265df
.L265d1:
	lea rsi, [rcx + 8*rax]
	mov qword ptr [rsi], r14
	mov esi, 1
	xor edi, edi
.L265df:
	add rdi, rdx
	mov qword ptr [rcx + 8*rax + 8], rdi
	mov dword ptr [rcx + 8*rax + 16], esi
	cmp rdi, qword ptr [rip + block_226060]
	jb .L26608
	mov qword ptr [rip + natives_data_226058], r14
	mov qword ptr [rip + block_226060], rdi
	mov dword ptr [rip + natives_data_226054], esi
.L26608:
	test r15d, r15d
	je .L2662a
	inc qword ptr [rip + natives_data_226708]
	mov dword ptr [rip + natives_block_226710], 5
	mov dword ptr [rip + natives_data_226714], r15d
	jmp .L26346
.L2662a:
	mov rax, qword ptr [rip + natives_long_2266e8]
	test rax, rax
	je .L2664c
	lea rcx, [rip + natives_block_2267e0]
	lea rsi, [rbp - 176]
	mov rdi, r14
	mov rdx, r13
	call rax
.L2664c:
	inc qword ptr [rip + natives_block_226700]
	mov qword ptr [rip + natives_data_226718], r14
	mov qword ptr [rip + natives_block_226710], 0
	jmp .L263ac
	int3
	int3
	int3
	int3
	int3
	int3
	.size run_prepared_native_handler, . - run_prepared_native_handler
.endif

// Returns the text for a status code from 0 to 6.
.ifndef FROM_C_get_native_invoke_status_text
	.section .text.get_native_invoke_status_text,"ax",@progbits
	.globl get_native_invoke_status_text
	.type get_native_invoke_status_text,@function
get_native_invoke_status_text:
	push rbp
	mov rbp, rsp
	cmp edi, 6
	ja .L2668b
	mov eax, edi
	lea rcx, [rip + natives_data_186918]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	pop rbp
	ret
.L2668b:
	lea rax, [rip + text_158a67]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_native_invoke_status_text, . - get_native_invoke_status_text
.endif

// Stores a 16-byte pair of functions for native calls.
.ifndef FROM_C_set_native_thread_hooks
	.section .text.set_native_thread_hooks,"ax",@progbits
	.globl set_native_thread_hooks
	.type set_native_thread_hooks,@function
set_native_thread_hooks:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rip + natives_block_226890], xmm0
	pop rbp
	ret
	.size set_native_thread_hooks, . - set_native_thread_hooks
.endif

// Returns the first stored function of that pair.
.ifndef FROM_C_get_native_thread_hooks
	.section .text.get_native_thread_hooks,"ax",@progbits
	.globl get_native_thread_hooks
	.type get_native_thread_hooks,@function
get_native_thread_hooks:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + natives_block_226890]
	mov rdx, qword ptr [rip + natives_data_226898]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_native_thread_hooks, . - get_native_thread_hooks
.endif

// Returns the flag that a native call is in progress.
.ifndef FROM_C_is_native_call_running
	.section .text.is_native_call_running,"ax",@progbits
	.globl is_native_call_running
	.type is_native_call_running,@function
is_native_call_running:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + natives_byte_2268a0]
	pop rbp
	ret
	nop dword ptr [rax]
	.size is_native_call_running, . - is_native_call_running
.endif

// Tells whether a pointer equals the active call context.
.ifndef FROM_C_is_current_native_context
	.section .text.is_current_native_context,"ax",@progbits
	.globl is_current_native_context
	.type is_current_native_context,@function
is_current_native_context:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L266f8
	mov rax, qword ptr [rip + natives_long_2268a8]
	cmp rax, rdi
	sete al
	pop rbp
	ret
.L266f8:
	xor eax, eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size is_current_native_context, . - is_current_native_context
.endif

// Validates handler and arguments, builds a call context and calls it, returning a status.
.ifndef FROM_C_invoke_native_handler_safely
	.section .text.invoke_native_handler_safely,"ax",@progbits
	.globl invoke_native_handler_safely
	.type invoke_native_handler_safely,@function
invoke_native_handler_safely:
	cmp byte ptr [rip + natives_byte_2268a0], 0
	je .L26710
	mov eax, 6
	jmp .L26750
.L26710:
	test rdi, rdi
	je .L2674b
	test rsi, rsi
	je .L2673e
	xor r9d, r9d
	cmp qword ptr [rip + natives_block_226890], 0
	mov eax, 2
	je .L26877
	cmp qword ptr [rip + natives_data_226898], 0
	je .L26877
.L2673e:
	cmp rcx, 16
	jbe .L26757
	mov eax, 3
	jmp .L26750
.L2674b:
	mov eax, 1
.L26750:
	xor r9d, r9d
	mov rdx, r9
	ret
.L26757:
	test rdx, rdx
	jne .L2676d
	test rcx, rcx
	je .L2676d
	xor r9d, r9d
	mov eax, 4
	mov rdx, r9
	ret
.L2676d:
	test r8, r8
	je .L267b5
	push rbp
	mov rbp, rsp
	sub rsp, 160
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	test rcx, rcx
	je .L26804
	cmp rcx, 1
	jne .L267bc
	xor eax, eax
	jmp .L267f0
.L267b5:
	mov eax, 5
	jmp .L26750
.L267bc:
	mov eax, ecx
	and eax, 30
	xor r9d, r9d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L267d0:
	movups xmm0, xmmword ptr [rdx + 8*r9]
	movaps xmmword ptr [rbp + 8*r9 - 160], xmm0
	add r9, 2
	cmp rax, r9
	jne .L267d0
	cmp rax, rcx
	je .L26804
	.byte 0x0f,0x1f,0x40,0x00
.L267f0:
	mov r9, qword ptr [rdx + 8*rax]
	mov qword ptr [rbp + 8*rax - 160], r9
	inc rax
	cmp rcx, rax
	jne .L267f0
.L26804:
	lea rax, [rbp - 160]
	mov qword ptr [rbp - 24], rax
	mov qword ptr [rbp - 16], r8
	mov dword ptr [rbp - 8], ecx
	mov dword ptr [rbp - 4], 2
	mov byte ptr [rip + natives_byte_2268a0], 1
	lea rax, [rbp - 24]
	mov qword ptr [rip + natives_long_2268a8], rax
	test rsi, rsi
	je .L2684f
	mov rcx, qword ptr [rip + natives_block_226890]
	mov r8, qword ptr [rip + natives_data_226898]
	mov rdx, rsi
	mov rsi, rax
	call call_handler_in_context
	jmp .L26858
.L2684f:
	lea rsi, [rbp - 24]
	call call_routine_with_context
.L26858:
	mov r9, rax
	mov qword ptr [rip + natives_long_2268a8], 0
	mov byte ptr [rip + natives_byte_2268a0], 0
	xor eax, eax
	add rsp, 160
	pop rbp
.L26877:
	mov rdx, r9
	ret
	int3
	int3
	int3
	int3
	int3
	.size invoke_native_handler_safely, . - invoke_native_handler_safely
.endif

// Calls a handler with its context and returns the result.
.ifndef FROM_C_call_handler_in_context
	.section .text.call_handler_in_context,"ax",@progbits
	.globl call_handler_in_context
	.type call_handler_in_context,@function
call_handler_in_context:
	push rbp
	mov rbp, rsp
	push rbx
	push r12
	push r13
	push r14
	push r15
	and rsp, -16
	mov rbx, rdi
	mov r12, rsi
	mov r13, rdx
	mov r14, rcx
	mov r15, r8
	mov rdi, r13
	call r14
	mov rdi, r12
	call rbx
	mov rbx, rax
	mov rdi, r13
	call r15
	mov rax, rbx
	lea rsp, [rbp - 40]
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size call_handler_in_context, . - call_handler_in_context
.endif

// Stores the 40-byte table used to replace one native.
.ifndef FROM_C_set_native_replacement_data
	.section .text.set_native_replacement_data,"ax",@progbits
	.globl set_native_replacement_data
	.type set_native_replacement_data,@function
set_native_replacement_data:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 32]
	mov qword ptr [rip + natives_long_22b318], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmmword ptr [rip + natives_block_22b308], xmm1
	movups xmmword ptr [rip + natives_block_22b2f8], xmm0
	mov qword ptr [rip + natives_long_22b320], 0
	mov dword ptr [rip + natives_int_22b328], 0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size set_native_replacement_data, . - set_native_replacement_data
.endif

// Returns the replacement routine for one native when its checks pass.
.ifndef FROM_C_get_native_replacement_handler
	.section .text.get_native_replacement_handler,"ax",@progbits
	.globl get_native_replacement_handler
	.type get_native_replacement_handler,@function
get_native_replacement_handler:
	xor eax, eax
	test rdi, rdi
	je .L2d029
	cmp qword ptr [rip + natives_block_22b2f8], rdi
	jne .L2d029
	cmp qword ptr [rip + natives_data_22b300], 0
	je .L2d029
	cmp dword ptr [rip + natives_int_22b328], 0
	jne .L2d029
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + natives_block_22b308]
	call is_catalogue_copy_in_place
	test al, al
	je .L2d026
	mov rdi, qword ptr [rip + natives_data_22b310]
	call is_catalogue_copy_in_place
	mov ecx, eax
	lea rdx, [rip + inside_2d030]
	xor eax, eax
	test cl, cl
	cmovne rax, rdx
	jmp .L2d028
.L2d026:
	xor eax, eax
.L2d028:
	pop rbp
.L2d029:
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.globl inside_2d030
inside_2d030:
	mov rcx, qword ptr [rip + natives_data_22b300]
	cmp dword ptr [rdi + 16], 4
	jne inside_2d0d1
	mov rax, qword ptr [rdi]
	cmp qword ptr [rax + 8], 0
	je inside_2d0d1
	cmp qword ptr [rax + 16], 0
	.byte 0x74,0x7b
	cmp qword ptr [rax + 24], 0
	.byte 0x74,0x74
	.size get_native_replacement_handler, . - get_native_replacement_handler
.endif

// Unsure: computes own values for a native and writes them into its results.
.ifndef FROM_C_run_replaced_native
	.section .text.run_replaced_native,"ax",@progbits
	.globl run_replaced_native
	.type run_replaced_native,@function
run_replaced_native:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, rcx
	mov rbx, rdi
	mov edi, dword ptr [rax]
	lea rsi, [rbp - 28]
	call compute_replacement_values
	test al, al
	je .L2d0d3
	mov ecx, dword ptr [rip + natives_data_22b324]
	cmp ecx, 3
	ja .L2d0d3
	inc ecx
	mov dword ptr [rip + natives_data_22b324], ecx
	mov rdi, rbx
	call r14
	mov rax, qword ptr [rbx + 8]
	cmp byte ptr [rax], 1
	jne .L2d0c9
	mov rax, qword ptr [rbx]
	mov rax, qword ptr [rax + 8]
	mov eax, dword ptr [rax]
	cmp eax, dword ptr [rbp - 28]
	jne .L2d0c9
	mov rax, qword ptr [rbx]
	mov rax, qword ptr [rax + 16]
	mov eax, dword ptr [rax]
	cmp eax, dword ptr [rbp - 24]
	jne .L2d0c9
	mov rax, qword ptr [rbx]
	mov rax, qword ptr [rax + 24]
	mov eax, dword ptr [rax]
	cmp eax, dword ptr [rbp - 20]
	je .L2d105
.L2d0c9:
	inc dword ptr [rip + natives_int_22b328]
	jmp .L2d105
	.globl inside_2d0d1
inside_2d0d1:
	jmp rcx
.L2d0d3:
	inc dword ptr [rip + natives_long_22b320]
	movzx ecx, al
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rdx], rcx
	test al, al
	je .L2d105
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [rbp - 28]
	mov rdx, qword ptr [rax + 8]
	mov dword ptr [rdx], ecx
	mov ecx, dword ptr [rbp - 24]
	mov rdx, qword ptr [rax + 16]
	mov dword ptr [rdx], ecx
	mov ecx, dword ptr [rbp - 20]
	mov rax, qword ptr [rax + 24]
	mov dword ptr [rax], ecx
.L2d105:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x90
	.size run_replaced_native, . - run_replaced_native
.endif

// Unsure: reads game objects to build the replacement values.
.ifndef FROM_C_compute_replacement_values
	.section .text.compute_replacement_values,"ax",@progbits
	.globl compute_replacement_values
	.type compute_replacement_values,@function
compute_replacement_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, rsi
	mov esi, edi
	mov rdi, qword ptr [rip + natives_block_22b308]
	call find_catalogue_record
	test rax, rax
	je .L2d16a
	mov r14, rax
	lea rsi, [rax + 25]
	lea rdi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 48], 1
	jne .L2d16a
	lea rsi, [r14 + 88]
	lea rdi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	test byte ptr [rbp - 48], 8
	jne .L2d17b
.L2d16a:
	xor eax, eax
.L2d16c:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L2d17b:
	lea rsi, [r14 + 112]
	lea rdi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	movzx ebx, byte ptr [rbp - 48]
	lea rsi, [r14 + 44]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r15d, dword ptr [rbp - 48]
	lea rsi, [r14 + 80]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	lea rsi, [r14 + 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	xor eax, eax
	sub r15d, ebx
	jbe .L2d16c
	cmp r15d, 256
	ja .L2d16c
	movabs rsi, 140737488289792
	mov rcx, qword ptr [rbp - 64]
	add rcx, -65536
	cmp rcx, rsi
	jae .L2d16c
	mov rcx, qword ptr [rbp - 48]
	lea rdx, [rcx - 65536]
	cmp rdx, rsi
	jae .L2d16c
	mov qword ptr [rbp - 56], r12
	add r14, 113
	mov eax, r15d
	mov qword ptr [rbp - 72], rax
	mov eax, ebx
	lea r15, [rcx + 8*rax]
	xor ebx, ebx
	lea r12, [rbp - 48]
	jmp .L2d251
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2d240:
	inc rbx
	add r15, 8
	cmp qword ptr [rbp - 72], rbx
	je .L2d16a
.L2d251:
	mov edx, 1
	mov rdi, r12
	mov rsi, r14
	call memcpy_import
	movzx eax, byte ptr [rbp - 48]
	add rax, rbx
	mov rcx, qword ptr [rbp - 64]
	lea rsi, [rcx + 4*rax]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	cmp dword ptr [rbp - 48], 3
	jne .L2d240
	mov edx, 8
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L2d240
	add rsi, 16
	mov edx, 8
	mov rdi, r12
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	lea rax, [r13 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L2d240
	mov edx, 8
	mov rdi, r12
	mov rsi, r13
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	mov edx, 8
	mov rdi, r12
	call memcpy_import
	mov esi, dword ptr [rip + natives_long_22b318]
	mov rdi, r13
	call qword ptr [rbp - 48]
	test al, al
	je .L2d240
	lea rsi, [r13 + 16]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov esi, dword ptr [rbp - 48]
	mov r14, qword ptr [rip + natives_data_22b310]
	test esi, esi
	je .L2d369
	mov rdi, r14
	call find_catalogue_record
	test rax, rax
	mov rbx, qword ptr [rbp - 56]
	je .L2d16a
	mov r14, rax
	mov rsi, rax
	add rsi, 25
	lea rdi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 48], 0
	jne .L2d3b8
	jmp .L2d16a
.L2d369:
	add r13, 20
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, r13
	call memcpy_import
	mov esi, dword ptr [rbp - 48]
	mov rdi, r14
	call find_catalogue_record
	test rax, rax
	je .L2d16a
	mov r14, rax
	mov rsi, rax
	add rsi, 25
	lea rdi, [rbp - 48]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 48], 1
	mov rbx, qword ptr [rbp - 56]
	jne .L2d16a
.L2d3b8:
	add r14, 16
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L2d16a
	add rsi, 20
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	movzx ecx, al
	mov dword ptr [rbx], ecx
	movzx ecx, ah
	mov dword ptr [rbx + 4], ecx
	shr eax, 16
	movzx eax, al
	mov dword ptr [rbx + 8], eax
	mov al, 1
	jmp .L2d16c
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size compute_replacement_values, . - compute_replacement_values
.endif

// Returns the counters of the replacement.
.ifndef FROM_C_get_native_replacement_counts
	.section .text.get_native_replacement_counts,"ax",@progbits
	.globl get_native_replacement_counts
	.type get_native_replacement_counts,@function
get_native_replacement_counts:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + natives_long_22b320]
	mov edx, dword ptr [rip + natives_int_22b328]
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
	.size get_native_replacement_counts, . - get_native_replacement_counts
.endif

// Binary searches 6828 PC offsets and returns the matching native hash.
.ifndef FROM_C_find_native_by_offset
	.section .text.find_native_by_offset,"ax",@progbits
	.globl find_native_by_offset
	.type find_native_by_offset,@function
find_native_by_offset:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
.if GAME_VERSION == 1002
	mov edx, 6828
.else
	mov edx, 6829
.endif
	lea rax, [rip + natives_data_18a0a0]
.L58ba3:
	lea r9d, [rdx + rcx]
	mov r8d, r9d
	shr r8d, 31
	add r8d, r9d
	sar r8d
	movsxd r9, r8d
	cmp dword ptr [rax + 4*r9], edi
	jb .L58bc2
	mov edx, r8d
	jmp .L58bc8
.L58bc2:
	inc r8d
	mov ecx, r8d
.L58bc8:
	cmp ecx, edx
	jl .L58ba3
.if GAME_VERSION == 1002
	cmp ecx, 6828
.else
	cmp ecx, 6829
.endif
	je .L58bee
	movsxd rcx, ecx
	cmp dword ptr [rax + 4*rcx], edi
	jne .L58bee
	lea rax, [rip + natives_data_190b50]
	mov rax, qword ptr [rax + 8*rcx]
	mov qword ptr [rsi], rax
	mov al, 1
	jmp .L58bf0
.L58bee:
	xor eax, eax
.L58bf0:
	pop rbp
	ret
	.size find_native_by_offset, . - find_native_by_offset
.endif

// Returns the address of the routine that calls natives for a mod.
.ifndef FROM_C_get_native_caller_standin
	.section .text.get_native_caller_standin,"ax",@progbits
	.globl get_native_caller_standin
	.type get_native_caller_standin,@function
get_native_caller_standin:
	push rbp
	mov rbp, rsp
	lea rax, [rip + inside_58c00]
	pop rbp
	ret
	int3
	.globl inside_58c00
inside_58c00:
	lea rax, [rip + call_native_for_mod]
	jmp inside_434d7
	.size get_native_caller_standin, . - get_native_caller_standin
.endif

// Calls a native for a mod after checking argument count and pointers.
.ifndef FROM_C_call_native_for_mod
	.section .text.call_native_for_mod,"ax",@progbits
	.globl call_native_for_mod
	.type call_native_for_mod,@function
call_native_for_mod:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .L58cce
	mov rbx, rdi
	cmp qword ptr [rdi + 8], 0
	je .L58cce
	mov eax, dword ptr [rbx + 16]
	test eax, eax
	je .L58c6b
	cmp qword ptr [rbx], 0
	je .L58cce
	cmp eax, 17
	jb .L58c6b
	mov rcx, qword ptr [rip + natives_long_2aa210]
	lea rdx, [rcx + 1]
	mov qword ptr [rip + natives_long_2aa210], rdx
	test rcx, rcx
	jne .L58cce
	lea rdi, [rip + aANativeWithUAr]
	mov esi, eax
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	jmp write_log_line_cc1cc
.L58c6b:
	inc qword ptr [rip + natives_long_2aa208]
	mov rdi, rsi
	call make_script_program_value
	cmp dword ptr [rbx + 16], 0
	je .L58c9a
	xor r14d, r14d
.L58c83:
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rax + 8*r14]
	call check_native_vector_argument
	inc r14
	mov eax, dword ptr [rbx + 16]
	cmp r14, rax
	jb .L58c83
.L58c9a:
	call restore_changed_arguments
	test rax, rax
	je .L58cce
	mov ecx, dword ptr [rbx + 20]
	mov esi, 16
	cmp ecx, esi
	mov edx, 16
	cmovb edx, ecx
	shl edx, 3
	test ecx, ecx
	cmove edx, esi
	mov rdi, qword ptr [rbx + 8]
	mov rsi, rax
	pop rbx
	pop r14
	pop rbp
	jmp memcpy_import
.L58cce:
	pop rbx
	pop r14
	pop rbp
	ret
	.size call_native_for_mod, . - call_native_for_mod
.endif

// Stores the game base used to read the player value.
.ifndef FROM_C_set_player_base
	.section .text.set_player_base,"ax",@progbits
	.globl set_player_base
	.type set_player_base,@function
set_player_base:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + natives_long_2aa228], rdi
	pop rbp
	ret
	.size set_player_base, . - set_player_base
.endif

// Returns the stand-in for function id 29.
.ifndef FROM_C_get_player_ped_standin
	.section .text.get_player_ped_standin,"ax",@progbits
	.globl get_player_ped_standin
	.type get_player_ped_standin,@function
get_player_ped_standin:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edi, 29
	lea rcx, [rip + inside_58ef2]
	cmove rax, rcx
	pop rbp
	ret
	int3
	.globl inside_58ef2
inside_58ef2:
	lea rax, [rip + copy_host_pair]
	jmp inside_434d7
	.size get_player_ped_standin, . - get_player_ped_standin
.endif

// Returns whether the watched player field is set up.
.ifndef FROM_C_is_player_field_ready
	.section .text.is_player_field_ready,"ax",@progbits
	.globl is_player_field_ready
	.type is_player_field_ready,@function
is_player_field_ready:
	mov rax, qword ptr [rip + natives_long_2aa228]
	test rax, rax
	.byte 0x74,0x13
	.size is_player_field_ready, . - is_player_field_ready
.endif

// Tells whether the field is no longer its unset marker.
.ifndef FROM_C_is_player_field_set
	.section .text.is_player_field_set,"ax",@progbits
	.globl is_player_field_set
	.type is_player_field_set,@function
is_player_field_set:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rax + 72369320], 13034644
	setne al
	pop rbp
	ret
	.globl inside_58f1d
inside_58f1d:
	xor eax, eax
	ret
	.size is_player_field_set, . - is_player_field_set
.endif

// Tells whether an address range lies inside the watched player field.
.ifndef FROM_C_is_range_in_player_field
	.section .text.is_range_in_player_field,"ax",@progbits
	.globl is_range_in_player_field
	.type is_range_in_player_field,@function
is_range_in_player_field:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rip + natives_long_2aa228]
	xor eax, eax
	test rcx, rcx
	je .L58f54
	cmp rsi, 5
	ja .L58f54
	lea rdx, [rcx + 72369319]
	cmp rdx, rdi
	ja .L58f54
	add rsi, rdi
	add rcx, 72369324
	cmp rsi, rcx
	setbe al
.L58f54:
	pop rbp
	ret
	.size is_range_in_player_field, . - is_range_in_player_field
.endif

// Calls a game function at a fixed offset from the base.
.ifndef FROM_C_call_game_player_function
	.section .text.call_game_player_function,"ax",@progbits
	.globl call_game_player_function
	.type call_game_player_function,@function
call_game_player_function:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	xorps xmm0, xmm0
	lea rax, [rbp - 16]
	movaps xmmword ptr [rax], xmm0
	lea rcx, [rbp - 40]
	mov qword ptr [rcx], rax
	mov qword ptr [rcx + 8], rax
	movabs rax, 8589934592
	mov qword ptr [rcx + 16], rax
	mov eax, 72369280
	add rax, qword ptr [rip + natives_long_2aa228]
	call rax
	add rsp, 80
	pop rbp
	ret
	.size call_game_player_function, . - call_game_player_function
.endif

// Copies a pair of values the host provides, or zeros.
.ifndef FROM_C_copy_host_pair
	.section .text.copy_host_pair,"ax",@progbits
	.globl copy_host_pair
	.type copy_host_pair,@function
copy_host_pair:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	movabs rdi, 7237831195744897655
	call begin_native_call
	call finish_native_call
	test rax, rax
	je .L58fc3
	mov rcx, qword ptr [rax]
	mov qword ptr [rbx], rcx
	mov rax, qword ptr [rax + 8]
	jmp .L58fcc
.L58fc3:
	mov qword ptr [rbx], 0
	xor eax, eax
.L58fcc:
	mov qword ptr [rbx + 8], rax
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size copy_host_pair, . - copy_host_pair
.endif

// Special-cases natives that create script-typed things, refusing ones that cannot run.
.ifndef FROM_C_make_script_program_value
	.section .text.make_script_program_value,"ax",@progbits
	.globl make_script_program_value
	.type make_script_program_value,@function
make_script_program_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	movabs rax, -2943468249882999106
	cmp rdi, rax
	jle .L5a0ba
	movabs rax, 3934847456341248566
	cmp rbx, rax
	jle .L5a128
	movabs rax, 7122428143040306534
	cmp rbx, rax
	jg .L5a1de
	movabs rax, 4785210545144359445
	cmp rbx, rax
	jle .L5a33e
	movabs rax, 4785210545144359446
	cmp rbx, rax
	je .L5a3ad
	movabs rax, 6784074200079708073
	cmp rbx, rax
	je .L5a3ad
	movabs rax, 6974020015705229091
	jmp .L5a3a8
.L5a0ba:
	movabs rax, -4752191111574712260
	cmp rbx, rax
	jg .L5a183
	movabs rax, -6871983151733161144
	cmp rbx, rax
	jle .L5a25b
	movabs rax, -5343185297329398042
	cmp rbx, rax
	jle .L5a374
	movabs rax, -5343185297329398041
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -5226719241976013205
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -4978319618307194804
	jmp .L5a3a8
.L5a128:
	movabs rax, -1233520575337734660
	cmp rbx, rax
	jle .L5a226
	movabs rax, -666684974707925671
	cmp rbx, rax
	jle .L5a323
	movabs rax, -666684974707925670
	cmp rbx, rax
	je .L5a3ad
	movabs rax, 388982592075016646
	cmp rbx, rax
	je .L5a3ad
	movabs rax, 2936464180533530030
	jmp .L5a3a8
.L5a183:
	movabs rax, -4148276803238920092
	cmp rbx, rax
	jle .L5a28c
	movabs rax, -3777523359979951534
	cmp rbx, rax
	jle .L5a38f
	movabs rax, -3777523359979951533
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -3490237775753493619
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -3099082363799957662
	jmp .L5a3a8
.L5a1de:
	movabs rax, 7356218218242097675
	cmp rbx, rax
	jle .L5a359
	movabs rax, 7356218218242097676
	cmp rbx, rax
	je .L5a3ad
	movabs rax, 8985459994701691040
	cmp rbx, rax
	je .L5a3ad
	movabs rax, 7581816697653757804
	jmp .L5a3a8
.L5a226:
	movabs rax, -2426993295732852980
	cmp rbx, rax
	jg .L5a2bd
	movabs rax, -2943468249882999105
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -2723346193106385044
	jmp .L5a3a8
.L5a25b:
	movabs rax, -8383237666207932029
	cmp rbx, rax
	jg .L5a2df
	movabs rax, -9212067902014989224
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -8864551782248973482
	jmp .L5a3a8
.L5a28c:
	movabs rax, -4367713604522649139
	cmp rbx, rax
	jg .L5a301
	movabs rax, -4752191111574712259
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -4480194447741422286
	jmp .L5a3a8
.L5a2bd:
	movabs rax, -2426993295732852979
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -1629013160384071757
	jmp .L5a3a8
.L5a2df:
	movabs rax, -8383237666207932028
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -6978382857165484865
	jmp .L5a3a8
.L5a301:
	movabs rax, -4367713604522649138
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -4348223725598393856
	jmp .L5a3a8
.L5a323:
	movabs rax, -1233520575337734659
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -668490312639871853
	jmp .L5a3a8
.L5a33e:
	movabs rax, 3934847456341248567
	cmp rbx, rax
	je .L5a3ad
	movabs rax, 4098142035623415916
	jmp .L5a3a8
.L5a359:
	movabs rax, 7122428143040306535
	cmp rbx, rax
	je .L5a3ad
	movabs rax, 7143224139903491312
	jmp .L5a3a8
.L5a374:
	movabs rax, -6871983151733161143
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -6588706807349976310
	jmp .L5a3a8
.L5a38f:
	movabs rax, -4148276803238920091
	cmp rbx, rax
	je .L5a3ad
	movabs rax, -3834617178111495778
.L5a3a8:
	cmp rbx, rax
	jne .L5a41e
.L5a3ad:
	call get_current_routine_index
	test eax, eax
	js .L5a3c5
	mov eax, eax
	lea rcx, [rip + data_2c9a90]
	mov r14, qword ptr [rcx + 8*rax]
	jmp .L5a3c8
.L5a3c5:
	xor r14d, r14d
.L5a3c8:
	mov r15d, 301
.L5a3ce:
	call is_script_tick_running
	test al, al
	jne .L5a3f3
	test r14, r14
	sete r12b
	call get_current_script_program
	cmp rax, r14
	sete cl
	test rax, rax
	je .L5a3f3
	or r12b, cl
	jne .L5a41e
.L5a3f3:
	call advance_expected_frame
	dec r15d
	je .L5a408
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	jne .L5a3ce
.L5a408:
	lea rdi, [rip + a016llxMakesSom]
	mov rsi, rbx
	mov rdx, r14
	xor eax, eax
	call write_log_line_cc1cc
	xor ebx, ebx
.L5a41e:
	mov rdi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp begin_native_call
	.size make_script_program_value, . - make_script_program_value
.endif

// Validates an array of object pointers in native arguments before use.
.ifndef FROM_C_check_native_vector_argument
	.section .text.check_native_vector_argument,"ax",@progbits
	.globl check_native_vector_argument
	.type check_native_vector_argument,@function
check_native_vector_argument:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	rdtsc
	mov r14, rdx
	shl r14, 32
	or r14, rax
	lea rax, [rdi - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L5abbf
	mov eax, ebx
	and eax, 7
	jne .L5abbf
	mov esi, 8
	mov rdi, rbx
	call is_memory_readable
	test al, al
	je .L5abbf
	movabs r13, 140737488289792
	mov rdi, rbx
	call fix_object_pointer_if_low
	sub r13, rbx
	add r13, 65543
	shr r13, 3
	xor r12d, r12d
	mov r15, rbx
.L5ab66:
	cmp r13, r12
	je .L5abbf
	mov esi, 8
	mov rdi, r15
	call is_memory_readable
	test al, al
	je .L5abbf
	mov rdi, qword ptr [r15]
	lea rax, [rdi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L5abb2
	mov eax, edi
	and eax, 7
	jne .L5abb2
	mov esi, 8
	call is_memory_readable
	test al, al
	je .L5abb2
	mov rdi, qword ptr [r15]
	call fix_object_pointer_if_low
.L5abb2:
	inc r12
	add r15, 8
	cmp r12, 8
	jne .L5ab66
.L5abbf:
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, r14
	add qword ptr [rip + block_226860], rdx
	inc dword ptr [rip + data_226868]
	add qword ptr [rip + long_299940], rdx
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp push_native_argument
	.size check_native_vector_argument, . - check_native_vector_argument
.endif

// Continues only for pointers in the normal user range.
.ifndef FROM_C_fix_object_pointer_if_low
	.section .text.fix_object_pointer_if_low,"ax",@progbits
	.globl fix_object_pointer_if_low
	.type fix_object_pointer_if_low,@function
fix_object_pointer_if_low:
	lea rax, [rdi - 65512]
	shr rax, 16
	cmp rax, 2147483646
	ja inside_5adf0
	.size fix_object_pointer_if_low, . - fix_object_pointer_if_low
.endif

// Checks the object behind a native's argument and saves and replaces a bad field.
.ifndef FROM_C_check_native_object_argument
	.section .text.check_native_object_argument,"ax",@progbits
	.globl check_native_object_argument
	.type check_native_object_argument,@function
check_native_object_argument:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	mov eax, r14d
	and eax, 7
	jne .L5ade8
	add r14, 24
	mov esi, 8
	mov rdi, r14
	call is_memory_readable
	test al, al
	je .L5ade8
	movabs r12, 140737488289792
	mov rbx, qword ptr [r14]
	lea rax, [rbx - 65536]
	cmp rax, r12
	jae .L5ade8
	mov eax, ebx
	and eax, 7
	jne .L5ade8
	mov esi, 8
	mov rdi, rbx
	call is_memory_readable
	test al, al
	je .L5ade8
	mov r15, qword ptr [rbx]
	lea rax, [r15 - 65536]
	cmp rax, r12
	jae .L5ade8
	mov eax, r15d
	and eax, 7
	jne .L5ade8
	mov esi, 32
	mov rdi, r15
	call is_memory_readable
	test al, al
	je .L5ade8
	mov rdi, r15
	call find_module_by_address
	test rax, rax
	je .L5ade8
	cmp qword ptr [rax + 32], 0
	je .L5ade8
	xor ecx, ecx
.L5acce:
	mov rdx, qword ptr [r15 + 8*rcx]
	test rdx, rdx
	je .L5ace5
	sub rdx, qword ptr [rax + 16]
	cmp rdx, qword ptr [rax + 24]
	jae .L5ade8
.L5ace5:
	inc rcx
	cmp rcx, 3
	jne .L5acce
	mov rcx, qword ptr [r15 + 24]
	sub rcx, qword ptr [rax + 16]
	cmp rcx, qword ptr [rax + 24]
	jae .L5ade8
	lea r15, [rip + natives_data_2d2698]
	cmp dword ptr [rip + natives_int_2d2584], 15
	jg .L5ade5
	mov rdi, qword ptr [r14]
	mov esi, 8
	call is_memory_writable
	test al, al
	je .L5ade5
	mov rax, qword ptr [rbx]
	movsxd rdx, dword ptr [rip + natives_int_2d26a0]
	test rdx, rdx
	jle .L5ad5f
	mov esi, edx
	lea rcx, [rip + natives_data_2d26b8]
	mov rdi, rsi
.L5ad44:
	cmp qword ptr [rcx - 8], rax
	je .L5adb7
	add rcx, 136
	dec rdi
	jne .L5ad44
	cmp esi, 16
	je .L5ade5
.L5ad5f:
	lea ecx, [rdx + 1]
	mov dword ptr [rip + natives_int_2d26a0], ecx
	mov rcx, rdx
	shl rcx, 7
	lea rdx, [rcx + 8*rdx]
	lea rsi, [rip + natives_data_2d26b0]
	lea rcx, [rsi + rdx]
	add rcx, 8
	mov qword ptr [rcx - 8], rax
	xor eax, eax
	lea rdi, [rip + standin_return_zero_f]
	movq xmm0, rdi
	pshufd xmm0, xmm0, 68
.L5ad99:
	movdqu xmmword ptr [rcx + 8*rax], xmm0
	add rax, 2
	cmp rax, 16
	jne .L5ad99
	lea rax, [rip + strip_markup_from_game_text]
	mov qword ptr [rsi + rdx + 72], rax
	mov rax, qword ptr [rbx]
.L5adb7:
	movsxd rdx, dword ptr [rip + natives_int_2d2584]
	lea esi, [rdx + 1]
	mov dword ptr [rip + natives_int_2d2584], esi
	shl rdx, 4
	lea rsi, [rip + natives_data_2d2590]
	mov qword ptr [rdx + rsi], rbx
	mov qword ptr [rdx + rsi + 8], rax
	mov qword ptr [rbx], rcx
	lea r15, [rip + natives_data_2d2690]
.L5ade5:
	inc qword ptr [r15]
.L5ade8:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	.globl inside_5adf0
inside_5adf0:
	ret
	.size check_native_object_argument, . - check_native_object_argument
.endif

// Restores the values that were replaced during a native call.
.ifndef FROM_C_restore_changed_arguments
	.section .text.restore_changed_arguments,"ax",@progbits
	.globl restore_changed_arguments
	.type restore_changed_arguments,@function
restore_changed_arguments:
	push rbp
	mov rbp, rsp
	call finish_native_call
	movsxd rdx, dword ptr [rip + natives_int_2d2584]
	test rdx, rdx
	je .L5ae41
	lea rcx, [rdx - 1]
	shl rdx, 4
	lea rsi, [rip + natives_data_2d2590]
	add rdx, rsi
	add rdx, -8
	mov rsi, rcx
.L5ae1f:
	mov rdi, qword ptr [rdx - 8]
	mov r8, qword ptr [rdx]
	mov qword ptr [rdi], r8
	dec rsi
	add rdx, -16
	test ecx, ecx
	mov rcx, rsi
	jne .L5ae1f
	mov dword ptr [rip + natives_int_2d2584], 0
.L5ae41:
	pop rbp
	ret
	.size restore_changed_arguments, . - restore_changed_arguments
.endif

// Returns the replacement function for a numbered game function.
.ifndef FROM_C_get_replacement_native_function
	.section .text.get_replacement_native_function,"ax",@progbits
	.globl get_replacement_native_function
	.type get_replacement_native_function,@function
get_replacement_native_function:
	push rbp
	mov rbp, rsp
	add edi, -30
	cmp edi, 41
	ja .L5c505
	lea rax, [rip + jpt_5C401]
	movsxd rcx, dword ptr [rax + 4*rdi]
	add rcx, rax
	jmp rcx
	lea rax, [rip + inside_5c50a]
	jmp .L5c507
	lea rax, [rip + inside_5c7fa]
	jmp .L5c507
	lea rax, [rip + inside_5c5e8]
	jmp .L5c507
	lea rax, [rip + build_outfit_native]
	jmp .L5c507
	lea rax, [rip + inside_5c516]
	jmp .L5c507
	lea rax, [rip + return_clothing_lookup_native]
	jmp .L5c507
	lea rax, [rip + inside_5c52e]
	jmp .L5c507
	lea rax, [rip + inside_5c806]
	jmp .L5c507
	lea rax, [rip + handle_dressed_watch_native]
	jmp .L5c507
	lea rax, [rip + ignore_native_call_third]
	jmp .L5c507
	lea rax, [rip + forward_clothing_query_native]
	jmp .L5c507
	lea rax, [rip + inside_5c812]
	jmp .L5c507
	lea rax, [rip + apply_ped_clothing_native]
	jmp .L5c507
	lea rax, [rip + inside_5c53a]
	jmp .L5c507
	lea rax, [rip + inside_5c522]
	jmp .L5c507
	lea rax, [rip + ignore_native_call_first]
	jmp .L5c507
	lea rax, [rip + inside_5c8ea]
	jmp .L5c507
	lea rax, [rip + inside_5c8f6]
	jmp .L5c507
	lea rax, [rip + ignore_native_call_fourth]
	jmp .L5c507
	lea rax, [rip + ignore_native_call_fifth]
	jmp .L5c507
	lea rax, [rip + inside_5c90e]
	jmp .L5c507
	lea rax, [rip + inside_5c902]
	jmp .L5c507
	lea rax, [rip + ignore_native_call_second]
	jmp .L5c507
	lea rax, [rip + forward_part_list_item_native]
	jmp .L5c507
	lea rax, [rip + inside_5c5dc]
	jmp .L5c507
.L5c505:
	xor eax, eax
.L5c507:
	pop rbp
	ret
	int3
	.globl inside_5c50a
inside_5c50a:
	lea rax, [rip + get_object_from_handle_native]
	jmp inside_434d7
	.globl inside_5c516
inside_5c516:
	lea rax, [rip + get_handle_by_index_native]
	jmp inside_434d7
	.globl inside_5c522
inside_5c522:
	lea rax, [rip + get_vehicle_object_native]
	jmp inside_434d7
	.globl inside_5c52e
inside_5c52e:
	lea rax, [rip + list_vehicle_parts_native]
	jmp inside_434d7
	.globl inside_5c53a
inside_5c53a:
	lea rax, [rip + check_and_store_part_value]
	jmp inside_434d7
	.size get_replacement_native_function, . - get_replacement_native_function
.endif

// Unsure: replacement native that passes its arguments to a ped clothing function.
.ifndef FROM_C_forward_clothing_query_native
	.section .text.forward_clothing_query_native,"ax",@progbits
	.globl forward_clothing_query_native
	.type forward_clothing_query_native,@function
forward_clothing_query_native:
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
	mov rdi, rcx
	mov rsi, rdx
	call find_vehicle_model_entry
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
	int3
	.globl inside_5c5dc
inside_5c5dc:
	lea rax, [rip + return_first_argument_native]
	jmp inside_434d7
	.globl inside_5c5e8
inside_5c5e8:
	lea rax, [rip + forward_nonnull_ped_call]
	jmp inside_434d7
	.size forward_clothing_query_native, . - forward_clothing_query_native
.endif

// Handles a clothing native and logs that dressing notifications are not supported.
.ifndef FROM_C_handle_dressed_watch_native
	.section .text.handle_dressed_watch_native,"ax",@progbits
	.globl handle_dressed_watch_native
	.type handle_dressed_watch_native,@function
handle_dressed_watch_native:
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
	test rdx, rdx
	je .L5c6a0
	mov rbx, r9
	mov r15d, r8d
	mov r14, rdx
	xor r12d, r12d
	lea rdx, [rbp - 224]
	mov rdi, rcx
	xor esi, esi
	call find_catalogue_of_record
	test al, al
	je .L5c6bf
	mov rax, qword ptr [rbp + 48]
	test rax, rax
	je .L5c67d
	cmp qword ptr [rax + 8], 0
	jne .L5c68d
.L5c67d:
	mov rax, qword ptr [rbp + 56]
	test rax, rax
	je .L5c6a5
	cmp qword ptr [rax + 8], 0
	je .L5c6a5
.L5c68d:
	lea rdi, [rip + aTheModWantsToK]
	xor r12d, r12d
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L5c6bf
.L5c6a0:
	xor r12d, r12d
	jmp .L5c6bf
.L5c6a5:
	movzx edx, r15b
	lea rdi, [rbp - 224]
	mov rsi, r14
	mov rcx, rbx
	call start_vehicle_game_action
	movzx r12d, al
.L5c6bf:
	mov eax, r12d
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
	int3
	.size handle_dressed_watch_native, . - handle_dressed_watch_native
.endif

// Finds the part list buffer of the caller and passes one item to the game.
.ifndef FROM_C_forward_part_list_item_native
	.section .text.forward_part_list_item_native,"ax",@progbits
	.globl forward_part_list_item_native
	.type forward_part_list_item_native,@function
forward_part_list_item_native:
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
	lea rax, [rip + natives_data_2ddc00]
	sub rcx, rax
	add rcx, -8
	xor r10d, r10d
.L5c76b:
	test rdx, rdx
	je .L5c77d
	mov edi, dword ptr [r10 + rax]
	test edi, edi
	je .L5c77d
	cmp rcx, r10
	je .L5c78f
.L5c77d:
	add r10, 53256
	cmp r10, 213024
	jne .L5c76b
	jmp .L5c79e
.L5c78f:
	mov esi, dword ptr [rdx + 32]
	movzx ecx, r9b
	mov edx, r8d
	call fit_vehicle_part
.L5c79e:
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
	.size forward_part_list_item_native, . - forward_part_list_item_native
.endif

// Empty replacement for a native.
.ifndef FROM_C_ignore_native_call_first
	.section .text.ignore_native_call_first,"ax",@progbits
	.globl ignore_native_call_first
	.type ignore_native_call_first,@function
ignore_native_call_first:
	lea rax, [rip + forward_part_list_release]
	jmp inside_434d7
	.size ignore_native_call_first, . - ignore_native_call_first
.endif

// Empty replacement for a native.
.ifndef FROM_C_ignore_native_call_second
	.section .text.ignore_native_call_second,"ax",@progbits
	.globl ignore_native_call_second
	.type ignore_native_call_second,@function
ignore_native_call_second:
	lea rax, [rip + check_list_output_first]
	jmp inside_434d7
	.globl inside_5c7fa
inside_5c7fa:
	lea rax, [rip + check_list_output_second]
	jmp inside_434d7
	.globl inside_5c806
inside_5c806:
	lea rax, [rip + get_ped_clothing_data_native]
	jmp inside_434d7
	.globl inside_5c812
inside_5c812:
	test rdx, rdx
	je inside_5c8e8
	.size ignore_native_call_second, . - ignore_native_call_second
.endif

// Passes a ped and a list of clothing categories to the clothing removal function.
.ifndef FROM_C_remove_ped_clothing_native
	.section .text.remove_ped_clothing_native,"ax",@progbits
	.globl remove_ped_clothing_native
	.type remove_ped_clothing_native,@function
remove_ped_clothing_native:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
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
	mov ebx, r9d
	mov r14, rdx
	lea rdx, [rbp - 208]
	mov rdi, rcx
	xor esi, esi
	call find_catalogue_of_record
	test al, al
	je .L5c89f
	lea rdi, [rbp - 208]
	call resolve_handle_pair
	mov rsi, qword ptr [r14]
	mov edx, dword ptr [r14 + 8]
	movzx ecx, bl
	mov edi, eax
	call apply_vehicle_data_buffer
.L5c89f:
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
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	.globl inside_5c8e8
inside_5c8e8:
	ret
	int3
	.globl inside_5c8ea
inside_5c8ea:
	lea rax, [rip + forward_clothing_call_native]
	jmp inside_434d7
	.globl inside_5c8f6
inside_5c8f6:
	lea rax, [rip + return_argument_unchanged_native]
	jmp inside_434d7
	.globl inside_5c902
inside_5c902:
	lea rax, [rip + check_pointer_before_clothing_call]
	jmp inside_434d7
	.globl inside_5c90e
inside_5c90e:
	lea rax, [rip + get_clothing_record_native]
	jmp inside_434d7
	.size remove_ped_clothing_native, . - remove_ped_clothing_native
.endif

// Unsure: stores the result of a clothing lookup as the native's return value.
.ifndef FROM_C_return_clothing_lookup_native
	.section .text.return_clothing_lookup_native,"ax",@progbits
	.globl return_clothing_lookup_native
	.type return_clothing_lookup_native,@function
return_clothing_lookup_native:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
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
	mov rbx, rcx
	movzx edi, r8b
	mov rsi, rdx
	call get_vehicle_state_flag
	mov dword ptr [rbx], eax
	mov rax, rbx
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size return_clothing_lookup_native, . - return_clothing_lookup_native
.endif

// Unsure: resolves a ped handle and calls a clothing function with two arguments.
.ifndef FROM_C_apply_ped_clothing_native
	.section .text.apply_ped_clothing_native,"ax",@progbits
	.globl apply_ped_clothing_native
	.type apply_ped_clothing_native,@function
apply_ped_clothing_native:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	mov r14d, r8d
	mov ebx, edx
	xor r15d, r15d
	lea rdx, [rbp - 224]
	mov rdi, rcx
	xor esi, esi
	call find_catalogue_of_record
	test al, al
	je .L5ca44
	movzx edx, r14b
	lea rdi, [rbp - 224]
	mov esi, ebx
	call set_vehicle_indexed_flag
	movzx r15d, al
.L5ca44:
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_ped_clothing_native, . - apply_ped_clothing_native
.endif

// Empty replacement for a native.
.ifndef FROM_C_ignore_native_call_third
	.section .text.ignore_native_call_third,"ax",@progbits
	.globl ignore_native_call_third
	.type ignore_native_call_third,@function
ignore_native_call_third:
	lea rax, [rip + apply_to_ped_by_handle]
	jmp inside_434d7
	.size ignore_native_call_third, . - ignore_native_call_third
.endif

// Builds an outfit for a known request, else logs that it was not done.
.ifndef FROM_C_build_outfit_native
	.section .text.build_outfit_native,"ax",@progbits
	.globl build_outfit_native
	.type build_outfit_native,@function
build_outfit_native:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	test r8, r8
	je .L5cb34
	mov eax, 59047200
	add rax, qword ptr [rip + long_2d96b8]
	cmp qword ptr [r8 + 8], rax
	jne .L5cb34
	mov rax, qword ptr [r8]
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rbp - 224], xmm0
	mov eax, dword ptr [rax + 16]
	mov dword ptr [rbp - 208], eax
	xor ebx, ebx
	cmp dword ptr [rbp - 220], ecx
	jne .L5cb44
	lea rdi, [rbp - 224]
	call apply_outfit_item_to_ped
	movzx ebx, al
	jmp .L5cb44
.L5cb34:
	lea rdi, [rip + aTheModBuildsAn]
	xor ebx, ebx
	xor eax, eax
	call write_log_line_cc1cc
.L5cb44:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size build_outfit_native, . - build_outfit_native
.endif

// Empty replacement for a native.
.ifndef FROM_C_ignore_native_call_fourth
	.section .text.ignore_native_call_fourth,"ax",@progbits
	.globl ignore_native_call_fourth
	.type ignore_native_call_fourth,@function
ignore_native_call_fourth:
	lea rax, [rip + apply_outfit_item_if_given]
	jmp inside_434d7
	.size ignore_native_call_fourth, . - ignore_native_call_fourth
.endif

// Empty replacement for a native.
.ifndef FROM_C_ignore_native_call_fifth
	.section .text.ignore_native_call_fifth,"ax",@progbits
	.globl ignore_native_call_fifth
	.type ignore_native_call_fifth,@function
ignore_native_call_fifth:
	lea rax, [rip + forward_clothing_value_native]
	jmp inside_434d7
	.size ignore_native_call_fifth, . - ignore_native_call_fifth
.endif

// Returns the game object for a given handle, or zero.
.ifndef FROM_C_get_object_from_handle_native
	.section .text.get_object_from_handle_native,"ax",@progbits
	.globl get_object_from_handle_native
	.type get_object_from_handle_native,@function
get_object_from_handle_native:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L5cbc3
	call resolve_object_pointer
	mov rbx, rax
	mov rdi, rax
	call note_person_object_fetched
	jmp .L5cbc5
.L5cbc3:
	xor ebx, ebx
.L5cbc5:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_object_from_handle_native, . - get_object_from_handle_native
.endif

// Writes the full handle for a script handle to the output.
.ifndef FROM_C_get_handle_by_index_native
	.section .text.get_handle_by_index_native,"ax",@progbits
	.globl get_handle_by_index_native
	.type get_handle_by_index_native,@function
get_handle_by_index_native:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rsi
	xorps xmm0, xmm0
	lea rax, [rbp - 32]
	movaps xmmword ptr [rax], xmm0
	mov esi, edx
	mov rdx, rax
	call find_catalogue_of_record
	test rbx, rbx
	je .L5cbfb
	movaps xmm0, xmmword ptr [rbp - 32]
	movups xmmword ptr [rbx], xmm0
.L5cbfb:
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_handle_by_index_native, . - get_handle_by_index_native
.endif

// Checks a vehicle handle and returns its object.
.ifndef FROM_C_get_vehicle_object_native
	.section .text.get_vehicle_object_native,"ax",@progbits
	.globl get_vehicle_object_native
	.type get_vehicle_object_native,@function
get_vehicle_object_native:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L5cc2a
	mov rbx, rdi
	call is_handle_of_type
	test eax, eax
	je .L5cc2a
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp resolve_object_pointer
.L5cc2a:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_vehicle_object_native, . - get_vehicle_object_native
.endif

// Reads a vehicle's parts into one of four buffers and returns a filled record.
.ifndef FROM_C_list_vehicle_parts_native
	.section .text.list_vehicle_parts_native,"ax",@progbits
	.globl list_vehicle_parts_native
	.type list_vehicle_parts_native,@function
list_vehicle_parts_native:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov ebx, edi
	lea rdx, [rip + natives_data_2db800]
	lea rsi, [rbp - 40]
	mov ecx, 384
	call list_vehicle_parts
	test al, al
	je .L5ccaa
	xor ecx, ecx
	lea rax, [rip + natives_data_2ddc00]
.L5cc66:
	cmp dword ptr [rcx + rax], ebx
	je .L5ccb1
	add rcx, 53256
	cmp rcx, 213024
	jne .L5cc66
	mov ecx, dword ptr [rip + natives_int_311c20]
	lea edx, [rcx + 1]
	mov dword ptr [rip + natives_int_311c20], edx
	lea edx, [rcx + 3]
	test ecx, ecx
	cmovns edx, ecx
	and edx, -4
	sub ecx, edx
	movsxd rcx, ecx
	imul rcx, rcx, 53256
	lea r14, [rax + rcx]
	mov dword ptr [rcx + rax], ebx
	jmp .L5ccb7
.L5ccaa:
	xor ebx, ebx
	jmp .L5cd8f
.L5ccb1:
	add rax, rcx
	mov r14, rax
.L5ccb7:
	mov r12d, dword ptr [rbp - 36]
	mov r15d, 384
	cmp r12d, r15d
	cmovb r15d, r12d
	lea rbx, [r14 + 8]
	mov edx, 1024
	mov rdi, rbx
	xor esi, esi
	call memset
	test r12d, r12d
	je .L5cd70
	mov eax, r15d
	lea rcx, [r14 + 4136]
	lea rdx, [r14 + 4104]
	shl rax, 7
	lea rsi, [rip + natives_data_2db810]
	mov edi, 1032
	xor r8d, r8d
	xorps xmm0, xmm0
.L5cd0b:
	movups xmmword ptr [rcx + r8 + 80], xmm0
	movups xmmword ptr [rcx + r8 + 64], xmm0
	movups xmmword ptr [rcx + r8 + 48], xmm0
	movups xmmword ptr [rcx + r8 + 32], xmm0
	movups xmmword ptr [rcx + r8 + 16], xmm0
	movups xmmword ptr [rcx + r8], xmm0
	movups xmmword ptr [rcx + r8 - 16], xmm0
	movups xmmword ptr [rcx + r8 - 32], xmm0
	mov r9, qword ptr [rsi - 8]
	mov qword ptr [rcx + r8 - 16], r9
	mov r9b, byte ptr [rsi]
	mov byte ptr [rcx + r8 - 7], r9b
	mov r9d, dword ptr [rsi - 16]
	mov dword ptr [rcx + r8], r9d
	lea r9, [rdx + r8]
	mov qword ptr [rcx + rdi - 4136], r9
	add rsi, 24
	sub r8, -128
	add rdi, 8
	cmp rax, r8
	jne .L5cd0b
.L5cd70:
	mov eax, dword ptr [rbp - 40]
	mov dword ptr [r14 + 744], eax
	mov dword ptr [r14 + 780], r15d
	lea rax, [r14 + 1032]
	mov qword ptr [r14 + 784], rax
.L5cd8f:
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size list_vehicle_parts_native, . - list_vehicle_parts_native
.endif

// Returns early on a null output, else continues storing a part value.
.ifndef FROM_C_check_and_store_part_value
	.section .text.check_and_store_part_value,"ax",@progbits
	.globl check_and_store_part_value
	.type check_and_store_part_value,@function
check_and_store_part_value:
	test rdi, rdi
	.byte 0x74,0x1a
	.size check_and_store_part_value, . - check_and_store_part_value
.endif

// Writes the result of a vehicle part lookup to the output.
.ifndef FROM_C_store_part_value_result
	.section .text.store_part_value_result,"ax",@progbits
	.globl store_part_value_result
	.type store_part_value_result,@function
store_part_value_result:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, esi
	mov esi, edx
	call find_vehicle_part_in_slot
	mov dword ptr [rbx], eax
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_5cdbe
inside_5cdbe:
	ret
	.size store_part_value_result, . - store_part_value_result
.endif

// Returns its argument unchanged.
.ifndef FROM_C_return_first_argument_native
	.section .text.return_first_argument_native,"ax",@progbits
	.globl return_first_argument_native
	.type return_first_argument_native,@function
return_first_argument_native:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call read_vehicle_second_vector
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size return_first_argument_native, . - return_first_argument_native
.endif

// Calls a ped function only if the argument is not null.
.ifndef FROM_C_forward_nonnull_ped_call
	.section .text.forward_nonnull_ped_call,"ax",@progbits
	.globl forward_nonnull_ped_call
	.type forward_nonnull_ped_call,@function
forward_nonnull_ped_call:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L5cde6
	pop rbp
	jmp get_vehicle_vector_lookup
.L5cde6:
	xor eax, eax
	pop rbp
	ret
	.size forward_nonnull_ped_call, . - forward_nonnull_ped_call
.endif

// Finds the part list slot of the caller and passes its id to the game.
.ifndef FROM_C_forward_part_list_release
	.section .text.forward_part_list_release,"ax",@progbits
	.globl forward_part_list_release
	.type forward_part_list_release,@function
forward_part_list_release:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + natives_data_2ddc00]
	sub rdi, rcx
	add rdi, -8
	xor r8d, r8d
.L5cdff:
	mov eax, dword ptr [r8 + rcx]
	test eax, eax
	je .L5ce0c
	cmp rdi, r8
	je .L5ce1e
.L5ce0c:
	add r8, 53256
	cmp r8, 213024
	jne .L5cdff
	pop rbp
	ret
.L5ce1e:
	mov edi, eax
	pop rbp
	jmp remove_slot_part_checked
	.size forward_part_list_release, . - forward_part_list_release
.endif

// Returns early on a null output, else fetches the first kind of list.
.ifndef FROM_C_check_list_output_first
	.section .text.check_list_output_first,"ax",@progbits
	.globl check_list_output_first
	.type check_list_output_first,@function
check_list_output_first:
	test rsi, rsi
	.byte 0x74,0x72
	.size check_list_output_first, . - check_list_output_first
.endif

// Reads up to 4096 entries into one of two buffers and describes them in the output.
.ifndef FROM_C_fetch_list_to_ring_buffer
	.section .text.fetch_list_to_ring_buffer,"ax",@progbits
	.globl fetch_list_to_ring_buffer
	.type fetch_list_to_ring_buffer,@function
fetch_list_to_ring_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov eax, dword ptr [rip + natives_int_319c30]
	lea ecx, [rax + 1]
	mov dword ptr [rip + natives_int_319c30], ecx
	mov ecx, eax
	shr ecx, 31
	add ecx, eax
	and ecx, -2
	sub eax, ecx
	cdqe
	shl rax, 14
	lea r14, [rip + natives_data_311c30]
	add r14, rax
	mov r15d, 4096
	mov rsi, r14
	mov edx, 4096
	call list_fitting_vehicle_parts
	cmp eax, r15d
	mov ecx, 4096
	cmovb ecx, eax
	xor edx, edx
	test eax, eax
	cmovne rdx, r14
	mov dword ptr [rbx], r15d
	mov dword ptr [rbx + 4], ecx
	mov qword ptr [rbx + 8], rdx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_5ce9d
inside_5ce9d:
	ret
	.size fetch_list_to_ring_buffer, . - fetch_list_to_ring_buffer
.endif

// Returns early on a null output, else fetches the second kind of list.
.ifndef FROM_C_check_list_output_second
	.section .text.check_list_output_second,"ax",@progbits
	.globl check_list_output_second
	.type check_list_output_second,@function
check_list_output_second:
	test rdx, rdx
	.byte 0x74,0x72
	.size check_list_output_second, . - check_list_output_second
.endif

// Reads a two-argument list into one of two buffers and describes it in the output.
.ifndef FROM_C_fetch_filtered_list_to_buffer
	.section .text.fetch_filtered_list_to_buffer,"ax",@progbits
	.globl fetch_filtered_list_to_buffer
	.type fetch_filtered_list_to_buffer,@function
fetch_filtered_list_to_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov eax, dword ptr [rip + natives_int_319c30]
	lea ecx, [rax + 1]
	mov dword ptr [rip + natives_int_319c30], ecx
	mov ecx, eax
	shr ecx, 31
	add ecx, eax
	and ecx, -2
	sub eax, ecx
	cdqe
	shl rax, 14
	lea r14, [rip + natives_data_311c30]
	add r14, rax
	mov r15d, 4096
	mov rdx, r14
	mov ecx, 4096
	call list_vehicle_slot_options
	cmp eax, r15d
	mov ecx, 4096
	cmovb ecx, eax
	xor edx, edx
	test eax, eax
	cmovne rdx, r14
	mov dword ptr [rbx], r15d
	mov dword ptr [rbx + 4], ecx
	mov qword ptr [rbx + 8], rdx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_5cf15
inside_5cf15:
	ret
	.size fetch_filtered_list_to_buffer, . - fetch_filtered_list_to_buffer
.endif

// Forwards to the function that returns a ped's clothing data.
.ifndef FROM_C_get_ped_clothing_data_native
	.section .text.get_ped_clothing_data_native,"ax",@progbits
	.globl get_ped_clothing_data_native
	.type get_ped_clothing_data_native,@function
get_ped_clothing_data_native:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp get_vehicle_by_handle
	.size get_ped_clothing_data_native, . - get_ped_clothing_data_native
.endif

// Forwards three arguments to a ped clothing function.
.ifndef FROM_C_forward_clothing_call_native
	.section .text.forward_clothing_call_native,"ax",@progbits
	.globl forward_clothing_call_native
	.type forward_clothing_call_native,@function
forward_clothing_call_native:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp set_vehicle_part_value
	.size forward_clothing_call_native, . - forward_clothing_call_native
.endif

// Returns its argument unchanged.
.ifndef FROM_C_return_argument_unchanged_native
	.section .text.return_argument_unchanged_native,"ax",@progbits
	.globl return_argument_unchanged_native
	.type return_argument_unchanged_native,@function
return_argument_unchanged_native:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call read_vehicle_vector_value
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size return_argument_unchanged_native, . - return_argument_unchanged_native
.endif

// Returns zero on a null pointer, else calls a clothing function.
.ifndef FROM_C_check_pointer_before_clothing_call
	.section .text.check_pointer_before_clothing_call,"ax",@progbits
	.globl check_pointer_before_clothing_call
	.type check_pointer_before_clothing_call,@function
check_pointer_before_clothing_call:
	test rdi, rdi
	.byte 0x74,0x0e
	.size check_pointer_before_clothing_call, . - check_pointer_before_clothing_call
.endif

// Returns the boolean result of a ped clothing function.
.ifndef FROM_C_call_clothing_check_native
	.section .text.call_clothing_check_native,"ax",@progbits
	.globl call_clothing_check_native
	.type call_clothing_check_native,@function
call_clothing_check_native:
	push rbp
	mov rbp, rsp
	call apply_vehicle_vector_value
	movzx eax, al
	pop rbp
	ret
	.globl inside_5cf55
inside_5cf55:
	xor eax, eax
	ret
	.size call_clothing_check_native, . - call_clothing_check_native
.endif

// Copies a clothing record to the output, or a default one.
.ifndef FROM_C_get_clothing_record_native
	.section .text.get_clothing_record_native,"ax",@progbits
	.globl get_clothing_record_native
	.type get_clothing_record_native,@function
get_clothing_record_native:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov eax, dword ptr [rsi + 8]
	lea r14, [rbp - 32]
	mov dword ptr [r14 + 8], eax
	mov rax, qword ptr [rsi]
	mov qword ptr [r14], rax
	mov rdi, r14
	call test_vehicle_at_position
	lea rcx, [rip + natives_data_19e258]
	test al, al
	cmovne rcx, r14
	mov rax, qword ptr [rcx]
	mov qword ptr [rbx], rax
	mov eax, dword ptr [rcx + 8]
	mov dword ptr [rbx + 8], eax
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_clothing_record_native, . - get_clothing_record_native
.endif

// Resolves a ped handle and calls a clothing function for it.
.ifndef FROM_C_apply_to_ped_by_handle
	.section .text.apply_to_ped_by_handle,"ax",@progbits
	.globl apply_to_ped_by_handle
	.type apply_to_ped_by_handle,@function
apply_to_ped_by_handle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdx
	mov r14d, edi
	lea rdx, [rbp - 32]
	mov rdi, rsi
	xor esi, esi
	call find_catalogue_of_record
	test al, al
	je .L5cfd6
	lea rsi, [rbp - 32]
	mov edi, r14d
	mov rdx, rbx
	call attach_vehicle_component_action
.L5cfd6:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size apply_to_ped_by_handle, . - apply_to_ped_by_handle
.endif

// Decodes a packed pool reference and applies the item to that ped.
.ifndef FROM_C_apply_outfit_item_to_ped
	.section .text.apply_outfit_item_to_ped,"ax",@progbits
	.globl apply_outfit_item_to_ped
	.type apply_outfit_item_to_ped,@function
apply_outfit_item_to_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov rbx, rdi
	mov r15d, dword ptr [rdi]
	xor r14d, r14d
	lea rsi, [rbp - 72]
	xor edi, edi
	call get_catalogue_pool_info
	test al, al
	je .L5d041
	and r15d, 131071
	cmp r15d, dword ptr [rbp - 52]
	jae .L5d041
	mov edi, dword ptr [rbp - 56]
	imul rdi, r15
	add rdi, qword ptr [rbp - 72]
	xor r14d, r14d
	lea rdx, [rbp - 40]
	xor esi, esi
	call find_catalogue_of_record
	test al, al
	je .L5d041
	mov edi, dword ptr [rbx + 4]
	movzx edx, byte ptr [rbx + 8]
	lea rsi, [rbp - 40]
	call create_vehicle_effect_action
	mov r14d, eax
.L5d041:
	mov eax, r14d
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_outfit_item_to_ped, . - apply_outfit_item_to_ped
.endif

// Applies the outfit item only if the pointer is not null.
.ifndef FROM_C_apply_outfit_item_if_given
	.section .text.apply_outfit_item_if_given,"ax",@progbits
	.globl apply_outfit_item_if_given
	.type apply_outfit_item_if_given,@function
apply_outfit_item_if_given:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L5d05e
	pop rbp
	.byte 0xe9,0x81,0xff,0xff,0xff
.L5d05e:
	pop rbp
	ret
	.size apply_outfit_item_if_given, . - apply_outfit_item_if_given
.endif

// Forwards one argument to a ped clothing function.
.ifndef FROM_C_forward_clothing_value_native
	.section .text.forward_clothing_value_native,"ax",@progbits
	.globl forward_clothing_value_native
	.type forward_clothing_value_native,@function
forward_clothing_value_native:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp stop_game_task_by_id
	.size forward_clothing_value_native, . - forward_clothing_value_native
.endif

// Pushes the arguments and calls the game script function.
.ifndef FROM_C_call_game_native
	.section .text.call_game_native,"ax",@progbits
	.globl call_game_native
	.type call_game_native,@function
call_game_native:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edx
	mov rbx, rsi
	call begin_native_call
	test r14d, r14d
	jle .L6ae19
	mov r14d, r14d
	xor r15d, r15d
.L6ae08:
	mov rdi, qword ptr [rbx + 8*r15]
	call push_native_argument
	inc r15
	cmp r14, r15
	jne .L6ae08
.L6ae19:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp finish_native_call
	.size call_game_native, . - call_game_native
.endif

// Returns false for an empty handle, else asks the game.
.ifndef FROM_C_check_entity_exists
	.section .text.check_entity_exists,"ax",@progbits
	.globl check_entity_exists
	.type check_entity_exists,@function
check_entity_exists:
	mov rax, rdi
	or rax, rsi
	.byte 0x74,0x3e
	.size check_entity_exists, . - check_entity_exists
.endif

// Calls the game function that tells whether an entity exists.
.ifndef FROM_C_ask_game_entity_exists
	.section .text.ask_game_entity_exists,"ax",@progbits
	.globl ask_game_entity_exists
	.type ask_game_entity_exists,@function
ask_game_entity_exists:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rax, [rbp - 32]
	mov qword ptr [rax], rdi
	mov qword ptr [rax + 8], rsi
	mov qword ptr [rax + 16], 0
	movabs rdi, -3318896154311907052
	mov rsi, rax
	mov edx, 2
	call call_game_native
	cmp byte ptr [rax], 0
	setne al
	add rsp, 32
	pop rbp
	ret
	.globl inside_6ae6e
inside_6ae6e:
	xor eax, eax
	ret
	.size ask_game_entity_exists, . - ask_game_entity_exists
.endif

// Returns the player's handle from a native call.
.ifndef FROM_C_get_player_person_handle
	.section .text.get_player_person_handle,"ax",@progbits
	.globl get_player_person_handle
	.type get_player_person_handle,@function
get_player_person_handle:
	push rbp
	mov rbp, rsp
	movabs rdi, 7237831195744897655
	call begin_native_call
	call finish_native_call
	mov rcx, qword ptr [rax]
	mov rdx, qword ptr [rax + 8]
	mov rax, rcx
	pop rbp
	ret
	int3
	lea rax, [rip + inside_6b4f6]
	jmp inside_434d7
	lea rax, [rip + ignore_script_call]
	jmp inside_434d7
	lea rax, [rip + wait_for_script]
	jmp inside_434d7
	lea rax, [rip + make_script_program_value]
	jmp inside_434d7
	lea rax, [rip + check_native_vector_argument]
	jmp inside_434d7
	lea rax, [rip + restore_changed_arguments]
	jmp inside_434d7
	lea rax, [rip + is_native_hash_known]
	jmp inside_434d7
	.size get_player_person_handle, . - get_player_person_handle
.endif

// Compares a name with gameFn.
.ifndef FROM_C_is_not_game_function_name
	.section .text.is_not_game_function_name,"ax",@progbits
	.globl is_not_game_function_name
	.type is_not_game_function_name,@function
is_not_game_function_name:
	push rbp
	mov rbp, rsp
	lea rsi, [rip + aGamefn]
	call strcmp
	test eax, eax
	setne al
	pop rbp
	ret
	int3
	lea rax, [rip + describe_game_field]
	jmp inside_434d7
	.size is_not_game_function_name, . - is_not_game_function_name
.endif

// Returns if already reported, else reports.
.ifndef FROM_C_refuse_game_function_once
	.section .text.refuse_game_function_once,"ax",@progbits
	.globl refuse_game_function_once
	.type refuse_game_function_once,@function
refuse_game_function_once:
	cmp byte ptr [rip + natives_byte_367ab0], 0
	.byte 0x75,0x28
	.size refuse_game_function_once, . - refuse_game_function_once
.endif

// Logs that gameFn calls are refused.
.ifndef FROM_C_refuse_game_function_call
	.section .text.refuse_game_function_call,"ax",@progbits
	.globl refuse_game_function_call
	.type refuse_game_function_call,@function
refuse_game_function_call:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + natives_byte_367ab0], 1
	test rdi, rdi
	lea rsi, [rip + data_15b0c2]
	cmovne rsi, rdi
	lea rdi, [rip + aGamefnSRefused]
	xor eax, eax
	call write_log_line_cc1cc
	pop rbp
	.globl inside_7235c
inside_7235c:
	xor eax, eax
	ret
	int3
	lea rax, [rip + flowRun]
	jmp inside_434d7
	lea rax, [rip + getFlowState]
	jmp inside_434d7
	lea rax, [rip + setFlowRunning]
	jmp inside_434d7
	lea rax, [rip + getFlowActiveNodes]
	jmp inside_434d7
	.size refuse_game_function_call, . - refuse_game_function_call
.endif

// Shows a text through the game's own notification and records it.
.ifndef FROM_C_show_game_notification
	.section .text.show_game_notification,"ax",@progbits
	.globl show_game_notification
	.type show_game_notification,@function
show_game_notification:
	push rbp
	mov rbp, rsp
	mov esi, 1367437629
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_7a1aa
inside_7a1aa:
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
	xor r15d, r15d
	call is_on_script_thread
	test al, al
	je .L7a25a
	xor r15d, r15d
	mov esi, 255
	mov rdi, r14
	xor edx, edx
	call check_display_text
	test ebx, ebx
	je .L7a25a
	test al, al
	je .L7a25a
	xor eax, eax
	lea rcx, [rip + data_1ebb50]
.L7a1f0:
	cmp dword ptr [rax + rcx], ebx
	je .L7a201
	add rax, 16
	cmp rax, 64
	jne .L7a1f0
	jmp .L7a257
.L7a201:
	cmp qword ptr [rax + rcx + 8], 0
	je .L7a257
	xor r12d, r12d
	lea r13, [rip + data_36ff90]
.L7a213:
	cmp dword ptr [r12 + r13], 0
	je .L7a229
	add r12, 16
	cmp r12, 256
	jne .L7a213
	jmp .L7a257
.L7a229:
	mov rdi, r14
	call duplicate_text
	test rax, rax
	je .L7a257
	mov r15d, dword ptr [rip + int_1ebb4c]
	lea ecx, [r15 + 1]
	mov dword ptr [rip + int_1ebb4c], ecx
	mov dword ptr [r12 + r13], r15d
	mov dword ptr [r12 + r13 + 4], ebx
	mov qword ptr [r12 + r13 + 8], rax
	jmp .L7a25a
.L7a257:
	xor r15d, r15d
.L7a25a:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size show_game_notification, . - show_game_notification
.endif

// Asks the game whether a recorded notification is active.
.ifndef FROM_C_is_game_notification_showing
	.section .text.is_game_notification_showing,"ax",@progbits
	.globl is_game_notification_showing
	.type is_game_notification_showing,@function
is_game_notification_showing:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov ebx, edi
	xor r14d, r14d
	call is_on_script_thread
	test al, al
	je .L7a2db
	xor eax, eax
	lea rcx, [rip + data_36ff90]
.L7a28e:
	test ebx, ebx
	je .L7a297
	cmp dword ptr [rax + rcx], ebx
	je .L7a2a8
.L7a297:
	add rax, 16
	cmp rax, 256
	jne .L7a28e
	xor r14d, r14d
	jmp .L7a2db
.L7a2a8:
	mov eax, dword ptr [rax + rcx + 4]
	xor ecx, ecx
	lea rsi, [rbp - 48]
	mov qword ptr [rsi], rcx
	mov qword ptr [rsi + 8], rax
	mov qword ptr [rsi + 16], rcx
	movabs rdi, -2151393714688497425
	mov edx, 2
	call call_game_native
	xor r14d, r14d
	cmp byte ptr [rax], 0
	setne r14b
.L7a2db:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_game_notification_showing, . - is_game_notification_showing
.endif

// Tells whether an id is in the notification table.
.ifndef FROM_C_is_game_notification_recorded
	.section .text.is_game_notification_recorded,"ax",@progbits
	.globl is_game_notification_recorded
	.type is_game_notification_recorded,@function
is_game_notification_recorded:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + data_36ff90]
.L7a2f4:
	test edi, edi
	je .L7a2fd
	cmp dword ptr [rax + rcx], edi
	je .L7a30d
.L7a2fd:
	add rax, 16
	cmp rax, 256
	jne .L7a2f4
	xor eax, eax
	jmp .L7a312
.L7a30d:
	mov eax, 1
.L7a312:
	pop rbp
	ret
	.size is_game_notification_recorded, . - is_game_notification_recorded
.endif

// Removes a recorded notification.
.ifndef FROM_C_remove_game_notification
	.section .text.remove_game_notification,"ax",@progbits
	.globl remove_game_notification
	.type remove_game_notification,@function
remove_game_notification:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	lea r14, [rip + data_36ff90]
.L7a324:
	test edi, edi
	je .L7a32e
	cmp dword ptr [rbx + r14], edi
	je .L7a33d
.L7a32e:
	add rbx, 16
	cmp rbx, 256
	jne .L7a324
	jmp .L7a34f
.L7a33d:
	mov rdi, qword ptr [rbx + r14 + 8]
	call free
	xorps xmm0, xmm0
	movaps xmmword ptr [rbx + r14], xmm0
.L7a34f:
	pop rbx
	pop r14
	pop rbp
	ret
	.size remove_game_notification, . - remove_game_notification
.endif

// Asks the game for an existing entity's position.
.ifndef FROM_C_get_entity_position
	.section .text.get_entity_position,"ax",@progbits
	.globl get_entity_position
	.type get_entity_position,@function
get_entity_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rsi
	mov r15, rdi
	mov rdi, qword ptr [rdi]
	mov rsi, qword ptr [r15 + 8]
	call check_entity_exists
	mov r14d, eax
	test al, al
	je .L7d485
	movups xmm0, xmmword ptr [r15]
	lea rsi, [rbp - 64]
	movaps xmmword ptr [rsi], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rsi + 16], xmm0
	movabs rdi, 7810943464322015481
	mov edx, 3
	call call_game_native
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rbx], xmm0
.L7d485:
	mov eax, r14d
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_entity_position, . - get_entity_position
.endif

// Unsure: checks buffer and size before a listing function.
.ifndef FROM_C_list_game_entries_checked
	.section .text.list_game_entries_checked,"ax",@progbits
	.globl list_game_entries_checked
	.type list_game_entries_checked,@function
list_game_entries_checked:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	jne .L7fca8
	test esi, esi
	je .L7fca8
	mov eax, 4294967295
	pop rbp
	ret
.L7fca8:
	pop rbp
	jmp export_set_phone_texts
	.size list_game_entries_checked, . - list_game_entries_checked
.endif

// Unsure: passes a value and a boolean to another function.
.ifndef FROM_C_set_game_switch
	.section .text.set_game_switch,"ax",@progbits
	.globl set_game_switch
	.type set_game_switch,@function
set_game_switch:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test esi, esi
	setne al
	mov esi, eax
	call set_phone_app_flag
	movzx eax, al
	pop rbp
	ret
	int3
	.size set_game_switch, . - set_game_switch
.endif

// Unsure: fills a buffer with up to a count of entries on a script thread.
.ifndef FROM_C_list_script_function_entries
	.section .text.list_script_function_entries,"ax",@progbits
	.globl list_script_function_entries
	.type list_script_function_entries,@function
list_script_function_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	call is_on_script_thread
	test ebx, ebx
	js .L867d4
	test al, al
	je .L867d4
	test r15, r15
	jne .L867e4
	test ebx, ebx
	je .L867e4
.L867d4:
	mov eax, 4294967295
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L867e4:
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp list_running_scripts
	.size list_script_function_entries, . - list_script_function_entries
.endif

// Unsure: forwards two values to a script function helper.
.ifndef FROM_C_forward_script_function_query
	.section .text.forward_script_function_query,"ax",@progbits
	.globl forward_script_function_query
	.type forward_script_function_query,@function
forward_script_function_query:
.if GAME_VERSION == 1002
	push rbp
	mov rbp, rsp
	pop rbp
	jmp get_script_variable_address
.else
	cmp byte ptr [rip + data_3865d4_v3], 0
	.byte 0x75,0x21
.endif
	.size forward_script_function_query, . - forward_script_function_query
.endif

// Calls a function inside a game script and logs a failure.
.ifndef FROM_C_call_game_script_function
	.section .text.call_game_script_function,"ax",@progbits
	.globl call_game_script_function
	.type call_game_script_function,@function
call_game_script_function:
.if GAME_VERSION == 1002
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, r9d
	mov r12, r8
	mov r13d, ecx
	mov rbx, rdx
	mov dword ptr [rbp - 48], esi
	mov r14d, edi
	call is_on_script_thread
	mov ecx, eax
	xor eax, eax
	cmp r13d, 64
	ja .L8689e
	test cl, cl
	je .L8689e
	test r13d, r13d
	setne cl
	test rbx, rbx
	sete dl
	test dl, cl
	jne .L8689e
	cmp r15d, 16
	ja .L8689e
	test r12, r12
	jne .L86858
	test r15d, r15d
	jne .L8689e
.L86858:
	mov dword ptr [rbp - 44], r14d
	mov edi, r14d
	mov r14d, dword ptr [rbp - 48]
	mov esi, r14d
	mov rdx, rbx
	mov ecx, r13d
	mov r8, r12
	mov r9d, r15d
	call call_script_function
	mov rbx, rax
	test rax, rax
	je .L86896
	lea rdi, [rip + aScriptfunction]
	mov esi, r14d
	mov edx, dword ptr [rbp - 44]
	mov rcx, rbx
	xor eax, eax
	call write_log_line_cc1cc
.L86896:
	xor eax, eax
	test rbx, rbx
	sete al
.L8689e:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.else
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, r9d
	mov r14, r8
	mov r12d, ecx
	mov r15, rdx
	call is_on_script_thread
	cmp r12d, 64
	ja .Lv3_868c1
	test al, al
	je .Lv3_868c1
	test r12d, r12d
	setne al
	test r15, r15
	sete cl
	test cl, al
	jne .Lv3_868c1
	cmp ebx, 16
	ja .Lv3_868c1
	test r14, r14
	jne .Lv3_8689c
	test ebx, ebx
	jne .Lv3_868c1
.Lv3_8689c:
	cmp byte ptr [rip + data_3865d4_v3], 0
	jne .Lv3_868c1
	mov byte ptr [rip + data_3865d4_v3], 1
	lea rdi, [rip + data_15f0dc_v3]
	lea rsi, [rip + data_157126_v3]
	xor eax, eax
	call write_log_line_cc1cc
.Lv3_868c1:
	xor eax, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.endif
	.size call_game_script_function, . - call_game_script_function
.endif

// Switches to a given script thread and invokes a native there.
.ifndef FROM_C_invoke_native_in_script
	.section .text.invoke_native_in_script,"ax",@progbits
	.globl invoke_native_in_script
	.type invoke_native_in_script,@function
invoke_native_in_script:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15d, r9d
	mov qword ptr [rbp - 56], r8
	mov r12d, ecx
	mov r13, rdx
	mov qword ptr [rbp - 48], rsi
	mov r14d, edi
	call is_on_script_thread
	xor ebx, ebx
	cmp r12d, 16
	ja .L86954
	test al, al
	je .L86954
	test r12d, r12d
	setne al
	test r13, r13
	sete cl
	test cl, al
	jne .L86954
	cmp r15d, 4
	ja .L86954
	cmp qword ptr [rbp - 56], 0
	jne .L86905
	test r15d, r15d
	jne .L86954
.L86905:
	mov rdi, qword ptr [rbp - 48]
	call is_native_hash_known
	test eax, eax
	je .L86954
	mov edi, r14d
	call select_call_script_thread
	test al, al
	je .L86954
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r13
	mov edx, r12d
	call call_game_native
	mov r14, rax
	xor edi, edi
	call select_call_script_thread
	mov ebx, 1
	test r15d, r15d
	je .L86954
	mov edx, r15d
	shl rdx, 3
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r14
	call memcpy_import
.L86954:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size invoke_native_in_script, . - invoke_native_in_script
.endif

// Looks up a loader script function by name.
.ifndef FROM_C_find_script_api_function
	.section .text.find_script_api_function,"ax",@progbits
	.globl find_script_api_function
	.type find_script_api_function,@function
find_script_api_function:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_builtin_export_list_cached
	mov rdi, rax
	mov rsi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp find_name_in_export_table
	.size find_script_api_function, . - find_script_api_function
.endif

// Stores the function used to call a script method.
.ifndef FROM_C_set_script_call_function
	.section .text.set_script_call_function,"ax",@progbits
	.globl set_script_call_function
	.type set_script_call_function,@function
set_script_call_function:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rip + natives_block_3efc00], xmm0
	pop rbp
	ret
	.size set_script_call_function, . - set_script_call_function
.endif

// Resolves a script object and calls one of its methods, returning a result vector.
.ifndef FROM_C_call_anim_scene_method_105a60
	.section .text.call_anim_scene_method_105a60,"ax",@progbits
	.globl call_anim_scene_method_105a60
	.type call_anim_scene_method_105a60,@function
call_anim_scene_method_105a60:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov r14, r8
	mov r12d, ecx
	mov r15, rdx
	mov ebx, esi
	mov r13, rdi
	call get_current_script_context
	test rax, rax
	je .L105d93
	mov rcx, rax
	lea rdx, [r13 - 65536]
	shr rdx, 16
	xor eax, eax
	cmp rdx, 2147483646
	ja .L105d95
	mov edx, r13d
	and edx, 7
	jne .L105d95
	mov qword ptr [rbp - 200], rcx
	lea rdi, [rbp - 160]
	mov edx, 8
	mov rsi, r13
	call memcpy_import
	mov rcx, qword ptr [rbp - 160]
	cmp qword ptr [rip + natives_long_3efc50], rcx
	jne .L105bc1
.L105ae8:
	movsxd rax, ebx
	lea rcx, [rip + natives_data_3efc10]
	mov ebx, dword ptr [rcx + 4*rax]
	pxor xmm0, xmm0
	movdqa xmmword ptr [rbp - 160], xmm0
	movdqa xmmword ptr [rbp - 112], xmm0
	movdqa xmmword ptr [rbp - 128], xmm0
	movdqa xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 160], r13
	movdqa xmmword ptr [rbp - 80], xmm0
	movdqa xmmword ptr [rbp - 96], xmm0
	mov edi, ebx
	and edi, 524287
	call read_pointer_above_limit
	mov rsi, rax
	xor eax, eax
	cmp r12d, 7
	jg .L105d95
	test rsi, rsi
	je .L105d95
	add rsi, 21
	lea rdi, [rbp - 41]
	mov edx, 1
	call memcpy_import
	movzx eax, byte ptr [rbp - 41]
	lea ecx, [r12 + 1]
	cmp ecx, eax
	jne .L105d93
	test r12d, r12d
	je .L105b87
	lea rdi, [rbp - 152]
	movsxd rdx, r12d
	shl rdx, 3
	mov rsi, r15
	call memcpy_import
.L105b87:
	lea rdx, [rbp - 160]
	lea rcx, [rbp - 96]
	mov rdi, qword ptr [rbp - 200]
	mov esi, ebx
	mov r8d, 4294967295
	call qword ptr [rip + natives_block_3efc00]
	mov al, 1
	test r14, r14
	je .L105d95
	movdqa xmm0, xmmword ptr [rbp - 96]
	movdqu xmmword ptr [r14], xmm0
	jmp .L105d95
.L105bc1:
	mov dword ptr [rbp - 48], ebx
	movabs rbx, 140737488289792
	pxor xmm0, xmm0
	movdqa xmmword ptr [rbp - 112], xmm0
	movdqa xmmword ptr [rbp - 128], xmm0
	movdqa xmmword ptr [rbp - 144], xmm0
	movdqa xmmword ptr [rbp - 160], xmm0
	lea rax, [rcx - 65536]
	cmp rax, rbx
	jae .L105d93
	mov eax, ecx
	and eax, 7
	jne .L105d93
	lea rsi, [rcx + 88]
	lea rdi, [rbp - 96]
	mov edx, 8
	mov qword ptr [rbp - 56], rcx
	call memcpy_import
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 96]
	mov qword ptr [rbp - 64], rax
	add rax, -65536
	cmp rax, rbx
	jae .L105d93
	mov rax, qword ptr [rbp - 64]
	and eax, 7
	jne .L105d93
	lea rsi, [rcx + 126]
	lea rdi, [rbp - 96]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 96]
	mov qword ptr [rbp - 208], rax
	test rax, rax
	je .L105d93
	mov qword ptr [rbp - 168], r13
	mov qword ptr [rbp - 176], r12
	mov qword ptr [rbp - 184], r15
	mov qword ptr [rbp - 192], r14
	xor r12d, r12d
	lea rbx, [rbp - 96]
	jmp .L105ca0
.L105c90:
	inc r12
	cmp r12, qword ptr [rbp - 208]
	je .L105d35
.L105ca0:
	mov rax, qword ptr [rbp - 64]
	lea rsi, [rax + 8*r12]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov r14, qword ptr [rbp - 96]
	mov rax, r14
	movabs rcx, -4294443008
	and rax, rcx
	movabs rcx, 1095217184768
	cmp rax, rcx
	jne .L105c90
	and r14d, 524287
	mov edi, r14d
	call read_pointer_above_limit
	test rax, rax
	je .L105c90
	mov r15, rax
	or r14d, 3221225472
	xor r13d, r13d
	jmp .L105d0a
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L105d00:
	add r13, 4
	cmp r13, 64
	je .L105c90
.L105d0a:
	mov edx, 4
	mov rdi, rbx
	mov rsi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 96]
	lea rcx, [rip + natives_data_1bca90]
	cmp eax, dword ptr [r13 + rcx]
	jne .L105d00
	mov dword ptr [rbp + r13 - 160], r14d
	jmp .L105d00
.L105d35:
	pxor xmm0, xmm0
	movdqa xmm1, xmmword ptr [rbp - 112]
	pcmpeqd xmm1, xmm0
	movdqa xmm2, xmmword ptr [rbp - 128]
	pcmpeqd xmm2, xmm0
	packssdw xmm2, xmm1
	movdqa xmm1, xmmword ptr [rbp - 144]
	pcmpeqd xmm1, xmm0
	pcmpeqd xmm0, xmmword ptr [rbp - 160]
	packssdw xmm0, xmm1
	packsswb xmm0, xmm2
	pmovmskb eax, xmm0
	test eax, eax
	mov r14, qword ptr [rbp - 192]
	mov r15, qword ptr [rbp - 184]
	mov r12, qword ptr [rbp - 176]
	mov r13, qword ptr [rbp - 168]
	mov rax, qword ptr [rbp - 56]
	je .L105da7
.L105d93:
	xor eax, eax
.L105d95:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L105da7:
	lea rdi, [rip + natives_data_3efc10]
	lea rsi, [rbp - 160]
	mov edx, 64
	mov rbx, rax
	call memcpy_import
	mov qword ptr [rip + natives_long_3efc50], rbx
	mov ebx, dword ptr [rbp - 48]
	jmp .L105ae8
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size call_anim_scene_method_105a60, . - call_anim_scene_method_105a60
.endif

// Returns a validated pointer only when it lies above a given value.
.ifndef FROM_C_read_pointer_above_limit
	.section .text.read_pointer_above_limit,"ax",@progbits
	.globl read_pointer_above_limit
	.type read_pointer_above_limit,@function
read_pointer_above_limit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	movabs r14, 140737488289792
	mov rsi, qword ptr [rip + natives_data_3efc08]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 32]
	lea rcx, [r15 - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L105e67
	mov ecx, r15d
	and ecx, 7
	jne .L105e67
	mov rsi, qword ptr [rip + natives_data_3efc08]
	add rsi, -4
	lea rdi, [rbp - 32]
	mov edx, 4
	call memcpy_import
	cmp dword ptr [rbp - 32], ebx
	jbe .L105e65
	mov eax, ebx
	lea rsi, [r15 + 8*rax]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 32]
	jmp .L105e67
.L105e65:
	xor eax, eax
.L105e67:
	lea rcx, [rax - 65536]
	xor edx, edx
	test al, 7
	cmovne rax, rdx
	cmp rcx, r14
	cmovae rax, rdx
	add rsp, 8
	pop rbx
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
	.size read_pointer_above_limit, . - read_pointer_above_limit
.endif

// Returns the information record of one of the used game functions.
.ifndef FROM_C_get_script_function_info
	.section .text.get_script_function_info,"ax",@progbits
	.globl get_script_function_info
	.type get_script_function_info,@function
get_script_function_info:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rax, [rax + 2*rax]
	lea rcx, [rip + natives_data_1fa2c0]
	lea rax, [rcx + 8*rax]
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_script_function_info, . - get_script_function_info
.endif

// Returns the word for how certain a found function is.
.ifndef FROM_C_get_confidence_text
	.section .text.get_confidence_text,"ax",@progbits
	.globl get_confidence_text
	.type get_confidence_text,@function
get_confidence_text:
	push rbp
	mov rbp, rsp
	cmp edi, 1
	lea rax, [rip + aProbable]
	lea rcx, [rip + text_158a67]
	cmove rcx, rax
	test edi, edi
	lea rax, [rip + aReady]
	cmovne rax, rcx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_confidence_text, . - get_confidence_text
.endif

// Returns the text for a status code from 0 to 4.
.ifndef FROM_C_get_native_status_text
	.section .text.get_native_status_text,"ax",@progbits
	.globl get_native_status_text
	.type get_native_status_text,@function
get_native_status_text:
	push rbp
	mov rbp, rsp
	cmp dil, 4
	ja .L11c9ae
	movzx eax, dil
	lea rcx, [rip + natives_data_1bcbdc]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	pop rbp
	ret
.L11c9ae:
	lea rax, [rip + text_158a67]
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_native_status_text, . - get_native_status_text
.endif

// Searches the table of used script functions for a hash and returns its name.
.ifndef FROM_C_find_script_function_by_hash
	.section .text.find_script_function_by_hash,"ax",@progbits
	.globl find_script_function_by_hash
	.type find_script_function_by_hash,@function
find_script_function_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14, rdi
	lea rcx, [rip + natives_data_1fa358]
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L11c9e0:
	cmp qword ptr [rcx], r14
	je .L11ca33
	cmp qword ptr [rcx + 24], r14
	je .L11ca1e
	cmp qword ptr [rcx + 48], r14
	je .L11ca23
	cmp qword ptr [rcx + 72], r14
	je .L11ca29
	cmp qword ptr [rcx + 96], r14
	je .L11ca2f
	add rax, 5
	add rcx, 120
	cmp rax, 30
	jne .L11c9e0
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp get_builtin_native_record
.L11ca1e:
	inc rax
	jmp .L11ca33
.L11ca23:
	add rax, 2
	jmp .L11ca33
.L11ca29:
	add rax, 3
	jmp .L11ca33
.L11ca2f:
	add rax, 4
.L11ca33:
	lea rax, [rax + 2*rax]
	lea r12, [rip + natives_pointer_1fa350]
	mov r15, qword ptr [r12 + 8*rax + 16]
	call get_native_hook_installer
	mov qword ptr [rbx], r15
	test rax, rax
	je .L11ca57
	mov rdi, r15
	call rax
	jmp .L11ca59
.L11ca57:
	xor eax, eax
.L11ca59:
	mov qword ptr [rbx + 8], rax
	lea rdx, [rip + natives_data_1fa358]
	xor ecx, ecx
	xor eax, eax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11ca70:
	cmp qword ptr [rdx], r14
	je .L11cab2
	cmp qword ptr [rdx + 24], r14
	je .L11ca9d
	cmp qword ptr [rdx + 48], r14
	je .L11caa2
	cmp qword ptr [rdx + 72], r14
	je .L11caa8
	cmp qword ptr [rdx + 96], r14
	je .L11caae
	add rax, 5
	add rdx, 120
	cmp rax, 30
	jne .L11ca70
	jmp .L11caba
.L11ca9d:
	inc rax
	jmp .L11cab2
.L11caa2:
	add rax, 2
	jmp .L11cab2
.L11caa8:
	add rax, 3
	jmp .L11cab2
.L11caae:
	add rax, 4
.L11cab2:
	lea rax, [rax + 2*rax]
	mov rcx, qword ptr [r12 + 8*rax]
.L11caba:
	mov qword ptr [rbx + 16], rcx
	mov al, 1
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size find_script_function_by_hash, . - find_script_function_by_hash
.endif

// Stub that returns its current result.
.ifndef FROM_C_ignore_overlay_setup_step
	.section .text.ignore_overlay_setup_step,"ax",@progbits
	.globl ignore_overlay_setup_step
	.type ignore_overlay_setup_step,@function
ignore_overlay_setup_step:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + find_script_function_by_hash]
	pop rbp
	jmp set_native_table_lookup
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size ignore_overlay_setup_step, . - ignore_overlay_setup_step
.endif

// Copies the sprite call arguments into place.
.ifndef FROM_C_fill_sprite_arguments
	.section .text.fill_sprite_arguments,"ax",@progbits
	.globl fill_sprite_arguments
	.type fill_sprite_arguments,@function
fill_sprite_arguments:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	movss dword ptr [rbp - 64], xmm4
	mov r15d, r9d
	mov r12d, r8d
	mov r13d, ecx
	mov r14, rdx
	movss dword ptr [rbp - 52], xmm3
	movss dword ptr [rbp - 60], xmm2
	movss dword ptr [rbp - 56], xmm1
	movzx ebx, byte ptr [rbp + 16]
	mov qword ptr [rbp - 192], rdi
	mov eax, esi
	mov qword ptr [rbp - 184], rax
	movaps xmm1, xmm2
	mulss xmm1, dword ptr [rip + int_16c700]
	addss xmm1, xmm0
	movss dword ptr [rbp - 48], xmm1
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 176], rax
	movss xmm0, dword ptr [rip + int_16c700]
	mulss xmm0, dword ptr [rbp - 52]
	addss xmm0, dword ptr [rbp - 56]
	movss dword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 168], rax
	movss xmm0, dword ptr [rbp - 60]
	movss dword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 160], rax
	movss xmm0, dword ptr [rbp - 52]
	movss dword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 152], rax
	movss xmm0, dword ptr [rbp - 64]
	movss dword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 144], rax
	mov eax, r13d
	mov qword ptr [rbp - 136], rax
	mov eax, r12d
	mov qword ptr [rbp - 128], rax
	mov eax, r15d
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 112], rbx
	movss xmm0, dword ptr [r14]
	movss dword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 104], rax
	movss xmm0, dword ptr [r14 + 4]
	movss dword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 96], rax
	movss xmm0, dword ptr [r14 + 8]
	movss dword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 88], rax
	movss xmm0, dword ptr [r14 + 12]
	movss dword ptr [rbp - 48], xmm0
	lea rdi, [rbp - 44]
	lea rsi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 80], rax
	lea rsi, [rbp - 192]
	mov edx, 120
	mov rdi, qword ptr [rbp + 24]
	call memcpy_import
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size fill_sprite_arguments, . - fill_sprite_arguments
.endif

// Calls the sprite argument builder with a fixed default block.
.ifndef FROM_C_draw_sprite_default_color
	.section .text.draw_sprite_default_color,"ax",@progbits
	.globl draw_sprite_default_color
	.type draw_sprite_default_color,@function
draw_sprite_default_color:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov eax, r9d
	mov r9d, r8d
	mov r8d, ecx
	mov ecx, edx
	mov r10, qword ptr [rbp + 16]
	movaps xmm4, xmmword ptr [rip + block_16b1a0]
	movaps xmmword ptr [rbp - 16], xmm4
	lea rdx, [rbp - 16]
	xorps xmm4, xmm4
	push r10
	push rax
	call fill_sprite_arguments
	add rsp, 32
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size draw_sprite_default_color, . - draw_sprite_default_color
.endif

// Fills a structure with the default lookup and call functions.
.ifndef FROM_C_fill_default_native_interface
	.section .text.fill_default_native_interface,"ax",@progbits
	.globl fill_default_native_interface
	.type fill_default_native_interface,@function
fill_default_native_interface:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	lea rcx, [rip + resolve_native_by_hash]
	mov qword ptr [rdi], rcx
	lea rcx, [rip + invoke_native_with_arguments]
	mov qword ptr [rdi + 8], rcx
	mov qword ptr [rdi + 16], 16
	mov qword ptr [rdi + 24], 0
	pop rbp
	ret
	.byte 0x66,0x90
	.size fill_default_native_interface, . - fill_default_native_interface
.endif

// Looks up a hash in the function table and returns its handler.
.ifndef FROM_C_resolve_native_by_hash
	.section .text.resolve_native_by_hash,"ax",@progbits
	.globl resolve_native_by_hash
	.type resolve_native_by_hash,@function
resolve_native_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov r15d, 8
	lea r12, [rip + natives_pointer_1fa350]
	.byte 0x66,0x90
.L11cd70:
	mov rdi, qword ptr [r15 + r12 - 8]
	mov rsi, r14
	call strcmp
	test eax, eax
	je .L11cd90
	add r15, 24
	cmp r15, 728
	jne .L11cd70
	jmp .L11cd97
.L11cd90:
	mov rcx, qword ptr [r15 + r12]
	mov qword ptr [rbx], rcx
.L11cd97:
	test eax, eax
	sete al
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size resolve_native_by_hash, . - resolve_native_by_hash
.endif

// Pushes arguments, calls the handler and checks the context stayed the same.
.ifndef FROM_C_invoke_native_with_arguments
	.section .text.invoke_native_with_arguments,"ax",@progbits
	.globl invoke_native_with_arguments
	.type invoke_native_with_arguments,@function
invoke_native_with_arguments:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	lea rdi, [rbp - 72]
	call get_native_call_statistics
	mov r13, qword ptr [rbp - 64]
	mov rdi, r12
	call begin_native_call_context
	test r14, r14
	je .L11ce01
	xor r12d, r12d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L11cdf0:
	mov rdi, qword ptr [r15 + 8*r12]
	call add_native_call_argument
	inc r12
	cmp r14, r12
	jne .L11cdf0
.L11ce01:
	call run_prepared_native_handler
	mov r14, rax
	lea rdi, [rbp - 72]
	call get_native_call_statistics
	mov r15, qword ptr [rbp - 64]
	cmp r15, r13
	jne .L11ce35
	test rbx, rbx
	je .L11ce35
	test r14, r14
	je .L11ce35
	mov edx, 128
	mov rdi, rbx
	mov rsi, r14
	call memcpy_import
.L11ce35:
	cmp r15, r13
	sete al
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size invoke_native_with_arguments, . - invoke_native_with_arguments
.endif

// Stores the lookup and call functions or the defaults.
.ifndef FROM_C_set_native_interface
	.section .text.set_native_interface,"ax",@progbits
	.globl set_native_interface
	.type set_native_interface,@function
set_native_interface:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L11ce6a
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	mov rdx, qword ptr [rdi + 16]
	mov rsi, qword ptr [rdi + 24]
	jmp .L11ce7f
.L11ce6a:
	lea rax, [rip + resolve_native_by_hash]
	lea rcx, [rip + invoke_native_with_arguments]
	mov edx, 16
	xor esi, esi
.L11ce7f:
	mov qword ptr [rip + natives_long_484730], rax
	mov qword ptr [rip + natives_long_484738], rcx
	mov qword ptr [rip + natives_long_484740], rdx
	mov qword ptr [rip + natives_long_484748], rsi
	mov byte ptr [rip + natives_byte_484750], 1
	lea rdi, [rip + natives_byte_484760]
	mov edx, 240
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_native_interface, . - set_native_interface
.endif

// Resolves the script functions needed for drawing and reports how many work.
.ifndef FROM_C_resolve_drawing_natives
	.section .text.resolve_drawing_natives,"ax",@progbits
	.globl resolve_drawing_natives
	.type resolve_drawing_natives,@function
resolve_drawing_natives:
	cmp byte ptr [rip + natives_byte_484750], 1
	jne .L11ced2
	mov rax, qword ptr [rip + natives_long_484730]
	jmp .L11cf0b
.L11ced2:
	lea rax, [rip + resolve_native_by_hash]
	mov qword ptr [rip + natives_long_484730], rax
	lea rcx, [rip + invoke_native_with_arguments]
	mov qword ptr [rip + natives_long_484738], rcx
	mov qword ptr [rip + natives_long_484740], 16
	mov qword ptr [rip + natives_long_484748], 0
	mov byte ptr [rip + natives_byte_484750], 1
.L11cf0b:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov qword ptr [rbp - 48], 0
	test rax, rax
	je .L11cf44
	mov rdx, qword ptr [rip + natives_long_484748]
	lea rdi, [rip + aGetAspectRatio]
	lea rsi, [rbp - 48]
	call rax
	test al, al
	je .L11cf4f
	mov rdx, qword ptr [rbp - 48]
	jmp .L11cf51
.L11cf44:
	xor ecx, ecx
	xor eax, eax
	xor r14d, r14d
	xor edx, edx
	jmp .L11cf5c
.L11cf4f:
	xor edx, edx
.L11cf51:
	mov rcx, qword ptr [rip + natives_long_484730]
	movzx r14d, al
.L11cf5c:
	mov byte ptr [rip + natives_byte_484760], al
	mov qword ptr [rip + natives_long_484768], rdx
	mov qword ptr [rbp - 48], 0
	test rcx, rcx
	je .L11cf94
	mov rdx, qword ptr [rip + natives_long_484748]
	lea rdi, [rip + aGetActualScree]
	lea rsi, [rbp - 48]
	call rcx
	test al, al
	je .L11cf9f
	mov rdx, qword ptr [rbp - 48]
	jmp .L11cfa1
.L11cf94:
	xor ecx, ecx
	xor eax, eax
	xor r15d, r15d
	xor edx, edx
	jmp .L11cfac
.L11cf9f:
	xor edx, edx
.L11cfa1:
	mov rcx, qword ptr [rip + natives_long_484730]
	movzx r15d, al
.L11cfac:
	mov byte ptr [rip + natives_byte_484788], al
	mov qword ptr [rip + natives_long_484790], rdx
	mov qword ptr [rbp - 48], 0
	test rcx, rcx
	je .L11cfe4
	mov rdx, qword ptr [rip + natives_long_484748]
	lea rdi, [rip + aIsControlPress]
	lea rsi, [rbp - 48]
	call rcx
	test al, al
	je .L11cfee
	mov rdx, qword ptr [rbp - 48]
	jmp .L11cff0
.L11cfe4:
	xor ecx, ecx
	xor eax, eax
	xor ebx, ebx
	xor edx, edx
	jmp .L11cffa
.L11cfee:
	xor edx, edx
.L11cff0:
	mov rcx, qword ptr [rip + natives_long_484730]
	movzx ebx, al
.L11cffa:
	mov byte ptr [rip + natives_byte_4847b0], al
	mov qword ptr [rip + natives_long_4847b8], rdx
	mov qword ptr [rbp - 48], 0
	test rcx, rcx
	je .L11d032
	mov rdx, qword ptr [rip + natives_long_484748]
	lea rdi, [rip + aDisableControl]
	lea rsi, [rbp - 48]
	call rcx
	test al, al
	je .L11d03d
	mov rdx, qword ptr [rbp - 48]
	jmp .L11d03f
.L11d032:
	xor ecx, ecx
	xor eax, eax
	xor r12d, r12d
	xor edx, edx
	jmp .L11d04a
.L11d03d:
	xor edx, edx
.L11d03f:
	mov rcx, qword ptr [rip + natives_long_484730]
	movzx r12d, al
.L11d04a:
	mov byte ptr [rip + natives_byte_4847d8], al
	mov qword ptr [rip + natives_long_4847e0], rdx
	mov qword ptr [rbp - 48], 0
	test rcx, rcx
	je .L11d082
	mov rdx, qword ptr [rip + natives_long_484748]
	lea rdi, [rip + aVpUiSpriteDict]
	lea rsi, [rbp - 48]
	call rcx
	test al, al
	je .L11d08d
	mov rdx, qword ptr [rbp - 48]
	jmp .L11d08f
.L11d082:
	xor ecx, ecx
	xor eax, eax
	xor r13d, r13d
	xor edx, edx
	jmp .L11d09a
.L11d08d:
	xor edx, edx
.L11d08f:
	mov rcx, qword ptr [rip + natives_long_484730]
	movzx r13d, al
.L11d09a:
	mov byte ptr [rip + natives_byte_484800], al
	mov qword ptr [rip + natives_long_484808], rdx
	mov qword ptr [rbp - 48], 0
	test rcx, rcx
	je .L11d0d2
	mov rdx, qword ptr [rip + natives_long_484748]
	lea rdi, [rip + aSetTextRenderI]
	lea rsi, [rbp - 48]
	call rcx
	test al, al
	je .L11d0da
	mov rcx, qword ptr [rbp - 48]
	jmp .L11d0dc
.L11d0d2:
	xor eax, eax
	xor edx, edx
	xor ecx, ecx
	jmp .L11d0df
.L11d0da:
	xor ecx, ecx
.L11d0dc:
	movzx edx, al
.L11d0df:
	add r13, rdx
	add r14, r15
	add rbx, r12
	add rbx, r14
	add rbx, r13
	mov byte ptr [rip + natives_byte_484828], al
	mov qword ptr [rip + natives_long_484830], rcx
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size resolve_drawing_natives, . - resolve_drawing_natives
.endif

// Sets the enable byte of one drawing function group.
.ifndef FROM_C_set_native_group_enabled
	.section .text.set_native_group_enabled,"ax",@progbits
	.globl set_native_group_enabled
	.type set_native_group_enabled,@function
set_native_group_enabled:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rax, [rax + 4*rax]
	lea rcx, [rip + natives_byte_484760]
	mov byte ptr [rcx + 8*rax + 1], sil
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_native_group_enabled, . - set_native_group_enabled
.endif

// Returns the state byte of a function group.
.ifndef FROM_C_get_native_group_state
	.section .text.get_native_group_state,"ax",@progbits
	.globl get_native_group_state
	.type get_native_group_state,@function
get_native_group_state:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rax, [rax + 4*rax]
	lea rcx, [rip + natives_byte_484760]
	movzx eax, byte ptr [rcx + 8*rax]
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_native_group_state, . - get_native_group_state
.endif

// Tells whether a function group is unresolved.
.ifndef FROM_C_is_native_group_missing
	.section .text.is_native_group_missing,"ax",@progbits
	.globl is_native_group_missing
	.type is_native_group_missing,@function
is_native_group_missing:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rax, [rax + 4*rax]
	lea rcx, [rip + natives_byte_484760]
	cmp byte ptr [rcx + 8*rax], 0
	sete al
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size is_native_group_missing, . - is_native_group_missing
.endif

// Checks that a function group is resolved, allowed and has enough argument space.
.ifndef FROM_C_is_drawing_native_usable
	.section .text.is_drawing_native_usable,"ax",@progbits
	.globl is_drawing_native_usable
	.type is_drawing_native_usable,@function
is_drawing_native_usable:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rcx, [rax + 4*rax]
	lea rdx, [rip + natives_byte_484760]
	cmp byte ptr [rdx + 8*rcx], 0
	je .L11d1bf
	cmp dil, 4
	je .L11d196
	movzx esi, dil
	cmp esi, 1
	jne .L11d19d
.L11d196:
	cmp byte ptr [rdx + 8*rcx + 1], 0
	je .L11d1bf
.L11d19d:
	lea rax, [rax + 2*rax]
	lea rcx, [rip + natives_data_1fa2c0]
	movzx eax, byte ptr [rcx + 8*rax + 16]
	cmp byte ptr [rip + natives_byte_484750], 1
	jne .L11d1c3
	mov rcx, qword ptr [rip + natives_long_484740]
	jmp .L11d201
.L11d1bf:
	xor eax, eax
	pop rbp
	ret
.L11d1c3:
	lea rcx, [rip + resolve_native_by_hash]
	mov qword ptr [rip + natives_long_484730], rcx
	lea rcx, [rip + invoke_native_with_arguments]
	mov qword ptr [rip + natives_long_484738], rcx
	mov qword ptr [rip + natives_long_484740], 16
	mov qword ptr [rip + natives_long_484748], 0
	mov byte ptr [rip + natives_byte_484750], 1
	mov ecx, 16
.L11d201:
	cmp rcx, rax
	setae al
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size is_drawing_native_usable, . - is_drawing_native_usable
.endif

// Calls a resolved drawing function and counts refusals and failures.
.ifndef FROM_C_call_drawing_native
	.section .text.call_drawing_native,"ax",@progbits
	.globl call_drawing_native
	.type call_drawing_native,@function
call_drawing_native:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov eax, edi
	lea r12, [rax + 4*rax]
	lea r13, [rip + natives_byte_484760]
	lea rax, [8*r12]
	add rax, r13
	cmp byte ptr [rip + natives_byte_484750], 0
	jne .L11d27e
	lea r8, [rip + resolve_native_by_hash]
	mov qword ptr [rip + natives_long_484730], r8
	lea r8, [rip + invoke_native_with_arguments]
	mov qword ptr [rip + natives_long_484738], r8
	mov qword ptr [rip + natives_long_484740], 16
	mov qword ptr [rip + natives_long_484748], 0
	mov byte ptr [rip + natives_byte_484750], 1
.L11d27e:
	cmp byte ptr [rax], 0
	je .L11d2b9
	cmp dil, 4
	je .L11d292
	movzx eax, dil
	cmp eax, 1
	jne .L11d29a
.L11d292:
	cmp byte ptr [r13 + 8*r12 + 1], 0
	je .L11d2c5
.L11d29a:
	cmp qword ptr [rip + natives_long_484738], 0
	je .L11d2c5
	cmp qword ptr [rip + natives_long_484740], rdx
	jae .L11d2d1
	inc qword ptr [r13 + 8*r12 + 24]
	mov al, 3
	jmp .L11d35f
.L11d2b9:
	inc qword ptr [r13 + 8*r12 + 24]
	mov al, 1
	jmp .L11d35f
.L11d2c5:
	inc qword ptr [r13 + 8*r12 + 24]
	mov al, 2
	jmp .L11d35f
.L11d2d1:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	movaps xmmword ptr [rbp - 176], xmm0
	test rcx, rcx
	lea rbx, [rbp - 176]
	cmovne rbx, rcx
	mov r14, rdx
	mov edx, 128
	mov rdi, rbx
	mov r15, rsi
	xor esi, esi
	call memset
	mov rdi, qword ptr [r13 + 8*r12 + 8]
	mov r8, qword ptr [rip + natives_long_484748]
	mov rsi, r15
	mov rdx, r14
	mov rcx, rbx
	call qword ptr [rip + natives_long_484738]
	lea rcx, [8*r12 + 16]
	add rcx, r13
	lea rdx, [8*r12 + 32]
	add rdx, r13
	test al, al
	cmovne rdx, rcx
	xor al, 1
	shl al, 2
	inc qword ptr [rdx]
.L11d35f:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size call_drawing_native, . - call_drawing_native
.endif

// Copies one function group's record.
.ifndef FROM_C_get_native_group_record
	.section .text.get_native_group_record,"ax",@progbits
	.globl get_native_group_record
	.type get_native_group_record,@function
get_native_group_record:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov ecx, esi
	lea rcx, [rcx + 4*rcx]
	lea rdx, [rip + natives_byte_484760]
	mov rsi, qword ptr [rdx + 8*rcx + 32]
	mov qword ptr [rdi + 16], rsi
	movups xmm0, xmmword ptr [rdx + 8*rcx + 16]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_native_group_record, . - get_native_group_record
.endif

// Clears the interface set flag and the records.
.ifndef FROM_C_reset_native_interface
	.section .text.reset_native_interface,"ax",@progbits
	.globl reset_native_interface
	.type reset_native_interface,@function
reset_native_interface:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + natives_byte_484750], 0
	lea rdi, [rip + natives_byte_484760]
	mov edx, 240
	xor esi, esi
	pop rbp
	jmp memset
	int3
	.size reset_native_interface, . - reset_native_interface
.endif

// Only in the menu for game version 1.003.001.
.if GAME_VERSION == 1003
	.section .text.function_86834_v3,"ax",@progbits
	.globl function_86834_v3
	.type function_86834_v3,@function
function_86834_v3:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + data_3865d4_v3], 1
	lea rdi, [rip + data_15f0dc_v3]
	lea rsi, [rip + data_157a8f_v3]
	xor eax, eax
	call write_log_line_cc1cc
	pop rbp
	.globl inside_86855_v3
inside_86855_v3:
	xor eax, eax
	ret
.endif
