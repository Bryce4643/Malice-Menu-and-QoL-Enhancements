// The exact code of menu/runtime.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Mixes two 64-bit values into one hash.
.ifndef FROM_C_hash_two_values
	.section .text.hash_two_values,"ax",@progbits
	.globl hash_two_values
	.type hash_two_values,@function
hash_two_values:
	movabs rcx, 7286425919675154353
	movabs rdx, -7070675565921424023
	add rcx, rdi
	xor rcx, rsi
	imul rcx, rdx
	xor rsi, rcx
	shr rcx, 47
	xor rcx, rsi
	imul rcx, rdx
	mov rax, rcx
	shr rax, 47
	xor rax, rcx
	imul rax, rdx
	ret
	.size hash_two_values, . - hash_two_values
.endif

// Returns the current time in microseconds, from the frame count if need be.
.ifndef FROM_C_get_time_microseconds
	.section .text.get_time_microseconds,"ax",@progbits
	.globl get_time_microseconds
	.type get_time_microseconds,@function
get_time_microseconds:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	lea rax, [rip + clock_gettime_function]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 32], xmm0
	cmp qword ptr [rax], 0
	je .Ldcc8a
	mov rax, qword ptr [rax]
	lea rbx, [rbp - 32]
	mov rdi, rbx
	call rax
	test eax, eax
	mov rax, qword ptr [rbx]
	sete cl
	test rax, rax
	setg dl
	and dl, cl
	cmp dl, 1
	jne .Ldcc8a
	imul rax, rax, 1000000
	add rax, qword ptr [rbp - 24]
	jmp .Ldcca0
.Ldcc8a:
	mov eax, dword ptr [GAME_EB99614]
	imul rax, rax, 1000000
	push 30
	pop rcx
	xor edx, edx
	div rcx
.Ldcca0:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_time_microseconds, . - get_time_microseconds
.endif

// Computes the 32 bit FNV-1a hash of a byte block.
.ifndef FROM_C_compute_fnv1a_checksum
	.section .text.compute_fnv1a_checksum,"ax",@progbits
	.globl compute_fnv1a_checksum
	.type compute_fnv1a_checksum,@function
compute_fnv1a_checksum:
	mov ecx, esi
	mov eax, 2166136261
	xor edx, edx
.Lfed68:
	cmp ecx, edx
	je .Lfed7d
	movzx esi, byte ptr [rdi + rdx]
	inc rdx
	xor eax, esi
	imul eax, eax, 16777619
	jmp .Lfed68
.Lfed7d:
	ret
	.size compute_fnv1a_checksum, . - compute_fnv1a_checksum
.endif

// Compares two 16 byte handles.
.ifndef FROM_C_is_same_entity_handle
	.section .text.is_same_entity_handle,"ax",@progbits
	.globl is_same_entity_handle
	.type is_same_entity_handle,@function
is_same_entity_handle:
	xor eax, eax
	mov rcx, qword ptr [rdi]
	cmp rcx, qword ptr [rsi]
	jne .L104742
	mov rcx, qword ptr [rdi + 8]
	xor eax, eax
	cmp rcx, qword ptr [rsi + 8]
	sete al
.L104742:
	ret
	.size is_same_entity_handle, . - is_same_entity_handle
.endif

// Computes a 64 bit MurmurHash3 of a byte block.
.ifndef FROM_C_compute_murmur_name_hash
	.section .text.compute_murmur_name_hash,"ax",@progbits
	.globl compute_murmur_name_hash
	.type compute_murmur_name_hash,@function
compute_murmur_name_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rax, rdi
	movabs r8, -8601547726154366976
	movabs rdx, -8663945395140668459
	movabs r10, 5659660229084708864
	movabs r9, 5545529020109919103
	movsxd rcx, esi
	xor r14d, r14d
	mov r11d, esi
	xor ebx, ebx
	xor edi, edi
	mov dword ptr [rbp - 44], esi
.L106d6a:
	lea r15, [r14 + 16]
	cmp r15, rcx
	jg .L106de2
	mov r12, qword ptr [rax + r14]
	mov r14, qword ptr [rax + r14 + 8]
	add r11d, -16
	mov r13, r12
	mov rsi, r14
	imul r12, r8
	imul r14, r10
	imul r13, rdx
	imul rsi, r9
	shr r13, 33
	shr rsi, 31
	or r13, r12
	or rsi, r14
	mov r14, r15
	imul r13, r9
	imul rsi, rdx
	xor r13, rdi
	xor rsi, rbx
	rorx rdi, r13, 37
	add rdi, rbx
	rorx rbx, rsi, 33
	lea r12, [rdi + 4*rdi]
	lea rdi, [rdi + 4*rdi + 1390208809]
	lea rbx, [rbx + r12 + 1390208809]
	lea rbx, [rbx + 4*rbx + 944331445]
	jmp .L106d6a
.L106de2:
	movsxd r13, r11d
	mov r15d, 4294967224
	lea rax, [rax + r14 - 1]
	lea rsi, [r15 + 8*r13]
	xor r15d, r15d
	mov qword ptr [rbp - 56], r13
.L106dfb:
	cmp r13, 8
	jle .L106e1e
	movzx r11d, byte ptr [rax + r13]
	mov r12d, esi
	dec r13
	add rsi, -8
	and r12b, -8
	shlx r11, r11, r12
	xor r15, r11
	jmp .L106dfb
.L106e1e:
	mov r12d, dword ptr [rbp - 44]
	sub r12d, r14d
	cmp r12d, 8
	jle .L106e44
	mov rsi, r15
	imul r10, r15
	imul rsi, r9
	shr rsi, 31
	or rsi, r10
	imul rsi, rdx
	xor rbx, rsi
.L106e44:
	push 8
	pop rsi
	mov r10, qword ptr [rbp - 56]
	mov r14, rsi
	cmp r10, rsi
	cmovl rsi, r10
	cmovl r14, r10
	xor r10d, r10d
	lea r11, [8*rsi - 8]
.L106e64:
	test r14, r14
	jle .L106e7f
	movzx esi, byte ptr [rax + r14]
	dec r14
	shlx rsi, rsi, r11
	add r11, -8
	xor r10, rsi
	jmp .L106e64
.L106e7f:
	test r12d, r12d
	jle .L106e9a
	imul rdx, r10
	imul r8, r10
	shr rdx, 33
	or rdx, r8
	imul rdx, r9
	xor rdi, rdx
.L106e9a:
	xor rdi, rcx
	xor rbx, rcx
	add rdi, rbx
	add rbx, rdi
	call mix_murmur_final
	mov rdi, rbx
	mov r14, rax
	call mix_murmur_final
	add rax, r14
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size compute_murmur_name_hash, . - compute_murmur_name_hash
.endif

// Final mixing step of MurmurHash3.
.ifndef FROM_C_mix_murmur_final
	.section .text.mix_murmur_final,"ax",@progbits
	.globl mix_murmur_final
	.type mix_murmur_final,@function
mix_murmur_final:
	mov rax, rdi
	movabs rcx, -49064778989728563
	movabs rdx, -4265267296055464877
	shr rax, 33
	xor rax, rdi
	imul rcx, rax
	mov rax, rcx
	shr rax, 33
	xor rax, rcx
	imul rdx, rax
	mov rax, rdx
	shr rax, 33
	xor rax, rdx
	ret
	.size mix_murmur_final, . - mix_murmur_final
.endif

// Returns a never decreasing time in microseconds.
.ifndef FROM_C_get_monotonic_time_us
	.section .text.get_monotonic_time_us,"ax",@progbits
	.globl get_monotonic_time_us
	.type get_monotonic_time_us,@function
get_monotonic_time_us:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	lea rax, [rip + clock_gettime_function]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 32], xmm0
	cmp qword ptr [rax], 0
	je .L1071ab
	mov rax, qword ptr [rax]
	lea rbx, [rbp - 32]
	mov rdi, rbx
	call rax
	test eax, eax
	mov rax, qword ptr [rbx]
	sete cl
	test rax, rax
	setg dl
	and dl, cl
	cmp dl, 1
	jne .L1071ab
	imul rcx, rax, 1000000
	add rcx, qword ptr [rbp - 24]
	jmp .L1071b9
.L1071ab:
	mov eax, dword ptr [GAME_EB99614]
	imul rcx, rax, 33333
.L1071b9:
	mov rdx, qword ptr [rip + game_world_state]
	mov rax, qword ptr [rdx + 10368]
	cmp rcx, rax
	cmova rax, rcx
	mov qword ptr [rdx + 10368], rax
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_monotonic_time_us, . - get_monotonic_time_us
.endif

// Maps an age under 400 to a falling 0 to 255 value.
.ifndef FROM_C_get_fade_alpha_value
	.section .text.get_fade_alpha_value,"ax",@progbits
	.globl get_fade_alpha_value
	.type get_fade_alpha_value,@function
get_fade_alpha_value:
	xor eax, eax
	cmp edi, 399
	ja .L11a8af
	imul eax, edi, 255
	mov ecx, 400
	xor edx, edx
	div ecx
	mov ecx, eax
	mov eax, 255
	sub eax, ecx
.L11a8af:
	ret
	.size get_fade_alpha_value, . - get_fade_alpha_value
.endif

// Scales a float within a range to an integer up to a maximum.
.ifndef FROM_C_quantize_value_to_range
	.section .text.quantize_value_to_range,"ax",@progbits
	.globl quantize_value_to_range
	.type quantize_value_to_range,@function
quantize_value_to_range:
	vsubss xmm0, xmm0, xmm1
	vsubss xmm3, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm2
	xor eax, eax
	vdivss xmm0, xmm0, xmm3
	vandps xmm0, xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L11ecd9
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jae .L11ecda
	vcvtsi2ss xmm1, xmm15, edi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x64,0x14,0x12,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xb7,0x16,0x12,0x00
.endif
	vcvttss2si rax, xmm1
.L11ecd9:
	ret
.L11ecda:
	mov eax, edi
	ret
	.size quantize_value_to_range, . - quantize_value_to_range
.endif

// Insertion sorts a list of 32 bit numbers.
.ifndef FROM_C_sort_small_number_list
	.section .text.sort_small_number_list,"ax",@progbits
	.globl sort_small_number_list
	.type sort_small_number_list,@function
sort_small_number_list:
	push 1
	pop rax
.L11f7e2:
	mov ecx, eax
	cmp eax, esi
	jae .L11f80e
.L11f7e8:
	test ecx, ecx
	je .L11f80a
	lea edx, [rcx - 1]
	mov ecx, ecx
	mov r8d, dword ptr [rdi + 4*rdx]
	mov r9d, dword ptr [rdi + 4*rcx]
	cmp r8d, r9d
	jbe .L11f80a
	mov dword ptr [rdi + 4*rcx], r8d
	mov dword ptr [rdi + 4*rdx], r9d
	mov ecx, edx
	jmp .L11f7e8
.L11f80a:
	inc eax
	jmp .L11f7e2
.L11f80e:
	ret
	.size sort_small_number_list, . - sort_small_number_list
.endif

// Tells whether a time is zero or old enough.
.ifndef FROM_C_is_interval_elapsed
	.section .text.is_interval_elapsed,"ax",@progbits
	.globl is_interval_elapsed
	.type is_interval_elapsed,@function
is_interval_elapsed:
	test edi, edi
	sete al
	sub esi, edi
	cmp esi, edx
	setae cl
	or cl, al
	movzx eax, cl
	ret
	.size is_interval_elapsed, . - is_interval_elapsed
.endif

// Tells whether a number is 1 or 2.
.ifndef FROM_C_is_state_one_or_two
	.section .text.is_state_one_or_two,"ax",@progbits
	.globl is_state_one_or_two
	.type is_state_one_or_two,@function
is_state_one_or_two:
	dec edi
	xor eax, eax
	cmp edi, 2
	setb al
	ret
	.size is_state_one_or_two, . - is_state_one_or_two
.endif

// Sets bit 0 of a word and returns it.
.ifndef FROM_C_set_lowest_bit
	.section .text.set_lowest_bit,"ax",@progbits
	.globl set_lowest_bit
	.type set_lowest_bit,@function
set_lowest_bit:
	mov eax, dword ptr [rdi]
	or eax, 1
	mov dword ptr [rdi], eax
	ret
	.size set_lowest_bit, . - set_lowest_bit
.endif

// Returns the absolute difference of two bytes.
.ifndef FROM_C_abs_byte_difference
	.section .text.abs_byte_difference,"ax",@progbits
	.globl abs_byte_difference
	.type abs_byte_difference,@function
abs_byte_difference:
	mov eax, edi
	mov ecx, esi
	sub eax, esi
	sub ecx, edi
	cmp dil, sil
	cmovbe eax, ecx
	ret
	.size abs_byte_difference, . - abs_byte_difference
.endif

// Returns a vector's length from its dot product.
.ifndef FROM_C_get_length_via_dot
	.section .text.get_length_via_dot,"ax",@progbits
	.globl get_length_via_dot
	.type get_length_via_dot,@function
get_length_via_dot:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	call dot_product
	vsqrtss xmm0, xmm0, xmm0
	pop rbp
	ret
	.size get_length_via_dot, . - get_length_via_dot
.endif

// Scrambles a 32-bit value into a hash.
.ifndef FROM_C_mix_hash_bits
	.section .text.mix_hash_bits,"ax",@progbits
	.globl mix_hash_bits
	.type mix_hash_bits,@function
mix_hash_bits:
	mov eax, edi
	shr eax, 16
	xor eax, edi
	imul eax, eax, 2246822507
	mov ecx, eax
	shr ecx, 13
	xor ecx, eax
	imul ecx, ecx, 3266489909
	mov eax, ecx
	shr eax, 16
	xor eax, ecx
	ret
	.size mix_hash_bits, . - mix_hash_bits
.endif

// Checks whether a 32-bit value is in an array.
.ifndef FROM_C_is_value_in_list
	.section .text.is_value_in_list,"ax",@progbits
	.globl is_value_in_list
	.type is_value_in_list,@function
is_value_in_list:
	mov ecx, esi
	xor eax, eax
	push 1
	pop rsi
	xor r8d, r8d
.L144e78:
	cmp rcx, r8
	je .L144e89
	cmp dword ptr [rdi + 4*r8], edx
	lea r8, [r8 + 1]
	jne .L144e78
	mov eax, esi
.L144e89:
	ret
	.size is_value_in_list, . - is_value_in_list
.endif

// Computes a rotate-and-xor checksum over 32-bit words.
.ifndef FROM_C_checksum_words
	.section .text.checksum_words,"ax",@progbits
	.globl checksum_words
	.type checksum_words,@function
checksum_words:
	mov eax, esi
	mov ecx, esi
	xor edx, edx
.L146ca8:
	cmp rcx, rdx
	je .L146cbb
	rorx eax, eax, 27
	xor eax, dword ptr [rdi + 4*rdx]
	inc rdx
	jmp .L146ca8
.L146cbb:
	ret
	.size checksum_words, . - checksum_words
.endif

// Stores a new byte value and reports whether it should be applied.
.ifndef FROM_C_update_byte_if_changed
	.section .text.update_byte_if_changed,"ax",@progbits
	.globl update_byte_if_changed
	.type update_byte_if_changed,@function
update_byte_if_changed:
	movzx eax, byte ptr [rdi]
	cmp esi, eax
	jne .L1474d8
	xor eax, eax
	cmp edx, esi
	je .L1474de
	test edx, edx
	js .L1474de
	test ecx, ecx
	je .L1474de
.L1474d8:
	mov byte ptr [rdi], sil
	push 1
	pop rax
.L1474de:
	ret
	.size update_byte_if_changed, . - update_byte_if_changed
.endif

// Finds the 88-byte entry with a given id byte.
.ifndef FROM_C_find_entry_by_id
	.section .text.find_entry_by_id,"ax",@progbits
	.globl find_entry_by_id
	.type find_entry_by_id,@function
find_entry_by_id:
	mov eax, esi
	add rdi, -24
	sar eax, 31
	andn ecx, eax, esi
	inc rcx
.L14cb83:
	dec rcx
	je .L14cb95
	lea rax, [rdi + 88]
	cmp byte ptr [rdi + 24], dl
	mov rdi, rax
	jne .L14cb83
	ret
.L14cb95:
	xor eax, eax
	ret
	.size find_entry_by_id, . - find_entry_by_id
.endif

// Computes the FNV-1a hash of a string.
.ifndef FROM_C_hash_string_fnv
	.section .text.hash_string_fnv,"ax",@progbits
	.globl hash_string_fnv
	.type hash_string_fnv,@function
hash_string_fnv:
	mov eax, 2166136261
.L14e3f1:
	test rdi, rdi
	je .L14e40a
	movzx ecx, byte ptr [rdi]
	test ecx, ecx
	je .L14e40a
	xor eax, ecx
	inc rdi
	imul eax, eax, 16777619
	jmp .L14e3f1
.L14e40a:
	ret
	.size hash_string_fnv, . - hash_string_fnv
.endif

// Scans a grouped hash table for a key.
.ifndef FROM_C_find_in_group_table
	.section .text.find_in_group_table,"ax",@progbits
	.globl find_in_group_table
	.type find_in_group_table,@function
find_in_group_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12d, dword ptr [rdi]
	mov r15, qword ptr [rdi + 8]
	mov ebx, edx
	mov r14, rsi
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L15011b
	cmp r12d, 4097
	setb al
	blsr ecx, r12d
	sete cl
	and cl, al
	cmp cl, 1
	jne .L15011b
	lea rcx, [r15 + 16]
	mov edx, 144
	xor esi, esi
.L1500e0:
	cmp rsi, r12
	je .L15011b
	mov rax, rcx
	xor edi, edi
.L1500ea:
	cmp rdi, 16
	je .L150110
	cmp byte ptr [r15 + rdi], 0
	js .L150107
	test ebx, ebx
	je .L150102
	cmp qword ptr [rax], r14
	je .L15011d
	jmp .L150107
.L150102:
	cmp dword ptr [rax], r14d
	je .L15011d
.L150107:
	inc rdi
	add rax, 8
	jmp .L1500ea
.L150110:
	inc rsi
	add rcx, rdx
	add r15, rdx
	jmp .L1500e0
.L15011b:
	xor eax, eax
.L15011d:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_in_group_table, . - find_in_group_table
.endif

// Finds an active 576-byte record with a given value.
.ifndef FROM_C_find_record_index_by_hash
	.section .text.find_record_index_by_hash,"ax",@progbits
	.globl find_record_index_by_hash
	.type find_record_index_by_hash,@function
find_record_index_by_hash:
	test rdi, rdi
	sete cl
	cmp esi, 65
	setae r8b
	push -1
	pop rax
	or r8b, cl
	jne .L151148
	mov ecx, esi
	add rdi, 4
	xor esi, esi
.L15112b:
	cmp rcx, rsi
	je .L151148
	cmp dword ptr [rdi - 4], edx
	jne .L15113a
	cmp byte ptr [rdi], 1
	je .L151146
.L15113a:
	inc rsi
	add rdi, 576
	jmp .L15112b
.L151146:
	mov eax, esi
.L151148:
	ret
	.size find_record_index_by_hash, . - find_record_index_by_hash
.endif

// Unsure: returns 12, 32 or 0 for a type number.
.ifndef FROM_C_get_size_for_type
	.section .text.get_size_for_type,"ax",@progbits
	.globl get_size_for_type
	.type get_size_for_type,@function
get_size_for_type:
	cmp edi, 1
	je .L151154
	vxorps xmm0, xmm0, xmm0
	jmp .L15115c
.L151154:
	vmovss xmm0, dword ptr [rip + int_240a0c]
.L15115c:
	cmp edi, 2
	jne .L151169
	vmovss xmm0, dword ptr [rip + int_2409f8]
.L151169:
	ret
	.size get_size_for_type, . - get_size_for_type
.endif

// Removes one element from an array by shifting the rest.
.ifndef FROM_C_remove_array_element
	.section .text.remove_array_element,"ax",@progbits
	.globl remove_array_element
	.type remove_array_element,@function
remove_array_element:
	mov eax, dword ptr [rcx]
	dec eax
	mov dword ptr [rcx], eax
	mov ecx, edx
	sub eax, edx
	mov edx, esi
	imul ecx, esi
	imul eax, esi
	xor esi, esi
	add rcx, rdi
.L152e27:
	cmp rax, rsi
	je .L152e3c
	lea edi, [rdx + rsi]
	mov dil, byte ptr [rcx + rdi]
	mov byte ptr [rcx + rsi], dil
	inc rsi
	jmp .L152e27
.L152e3c:
	ret
	.size remove_array_element, . - remove_array_element
.endif

// Checks a value among the last entries of a ring.
.ifndef FROM_C_was_used_recently
	.section .text.was_used_recently,"ax",@progbits
	.globl was_used_recently
	.type was_used_recently,@function
was_used_recently:
	cmp ecx, esi
	mov r9d, edx
	cmovae ecx, esi
	dec esi
	xor r10d, r10d
	push 1
	pop r11
.L15417a:
	sub ecx, 1
	jb .L154191
	mov eax, esi
	xor edx, edx
	dec esi
	div r9d
	cmp dword ptr [rdi + 4*rdx], r8d
	jne .L15417a
	mov r10d, r11d
.L154191:
	mov eax, r10d
	ret
	.size was_used_recently, . - was_used_recently
.endif

// Computes a string hash that is never zero.
.ifndef FROM_C_hash_text_nonzero
	.section .text.hash_text_nonzero,"ax",@progbits
	.globl hash_text_nonzero
	.type hash_text_nonzero,@function
hash_text_nonzero:
	mov eax, 2166136261
.L15419a:
	movzx ecx, byte ptr [rdi]
	test ecx, ecx
	je .L1541ae
	xor eax, ecx
	inc rdi
	imul eax, eax, 16777619
	jmp .L15419a
.L1541ae:
	cmp eax, 1
	adc eax, 0
	ret
	.size hash_text_nonzero, . - hash_text_nonzero
.endif

// Reads the clock and splits it into date and time fields.
.ifndef FROM_C_read_system_date_time
	.section .text.read_system_date_time,"ax",@progbits
	.globl read_system_date_time
	.type read_system_date_time,@function
read_system_date_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	lea rax, [rip + clock_gettime_function]
	vxorps xmm0, xmm0, xmm0
	and qword ptr [rbp - 48], 0
	and qword ptr [rbp - 40], 0
	xor r14d, r14d
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	cmp qword ptr [rax], 0
	je .L1547ac
	lea r12, [rip + log_guard_function]
	cmp qword ptr [r12], 0
	je .L1547ac
	mov rax, qword ptr [rax]
	lea r15, [rbp - 80]
	mov rbx, rdi
	mov rdi, r15
	call rax
	mov rdi, qword ptr [r15]
	test eax, eax
	setne al
	test rdi, rdi
	setle cl
	or cl, al
	jne .L1547ac
	mov rax, qword ptr [r12]
	lea r15, [rbp - 48]
	lea rdx, [rbp - 64]
	lea rcx, [rbp - 40]
	mov rsi, r15
	call rax
	test eax, eax
	mov rax, qword ptr [r15]
	setne cl
	test rax, rax
	setle dl
	or dl, cl
	jne .L1547ac
	mov ecx, 86400
	xor edx, edx
	mov edi, 3600
	div rcx
	mov rcx, rdx
	xor edx, edx
	mov rsi, rax
	mov eax, ecx
	div edi
	mov di, 60
	mov dword ptr [rbx], eax
	mov eax, edx
	xor edx, edx
	div di
	movzx eax, ax
	mov dword ptr [rbx + 4], eax
	push 60
	pop rdi
	mov eax, ecx
	xor edx, edx
	div edi
	lea rax, [rsi + 4]
	mov dword ptr [rbx + 8], edx
	push 7
	pop rcx
	xor edx, edx
	mov r10, -1460
	mov r8d, 36524
	mov r9, -146096
	div rcx
	lea rax, [rsi + 719468]
	mov ecx, 146097
	mov dword ptr [rbx + 24], edx
	xor edx, edx
	div rcx
	mov rcx, rax
	imul rax, rax, -146097
	lea rdi, [rax + rsi + 719468]
	mov rax, rdi
	cqo
	idiv r10
	mov rsi, rax
	mov rax, rdi
	cqo
	add rsi, rdi
	idiv r8
	mov r8, rax
	mov rax, rdi
	cqo
	idiv r9
	mov r9, rax
	add r9, r8
	add r9, rsi
	mov esi, 365
	mov rax, r9
	cqo
	idiv rsi
	mov rsi, rax
	imul r11, rax, -365
	mov rax, r9
	cqo
	idiv r10
	mov r10d, 36500
	mov r8, rax
	mov rax, r9
	cqo
	add r8, rdi
	mov edi, 153
	idiv r10
	add r8, rax
	add r8, r11
	lea rax, [r8 + 4*r8 + 2]
	cqo
	idiv rdi
	cmp r8, 306
	lea rdi, [rax - 9]
	lea rdx, [rax + 3]
	cmovl rdi, rdx
	imul rax, rax, 153
	add rax, 2
	push -5
	pop r9
	cqo
	idiv r9
	lea eax, [rax + r8 + 1]
	mov dword ptr [rbx + 12], eax
	lea eax, [rdi - 1]
	mov dword ptr [rbx + 16], eax
	imul eax, ecx, 400
	add esi, eax
	xor eax, eax
	cmp rdi, 3
	setl al
	add eax, esi
	mov dword ptr [rbx + 20], eax
	push 1
	pop r14
.L1547ac:
	mov eax, r14d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_system_date_time, . - read_system_date_time
.endif

// Returns the index of the Nth non-zero entry of 50.
.ifndef FROM_C_get_nth_used_index
	.section .text.get_nth_used_index,"ax",@progbits
	.globl get_nth_used_index
	.type get_nth_used_index,@function
get_nth_used_index:
	mov rdx, qword ptr [rip + ped_model_usage_table]
	xor ecx, ecx
	push -1
	pop rax
.L1569cf:
	cmp rcx, 50
	je .L1569e8
	cmp word ptr [rdx + 2*rcx], 0
	je .L1569e1
	sub edi, 1
	jb .L1569e6
.L1569e1:
	inc rcx
	jmp .L1569cf
.L1569e6:
	mov eax, ecx
.L1569e8:
	ret
	.size get_nth_used_index, . - get_nth_used_index
.endif

// Unsure: returns 16, 2 or 5 depending on an id.
.ifndef FROM_C_get_value_for_special_id
	.section .text.get_value_for_special_id,"ax",@progbits
	.globl get_value_for_special_id
	.type get_value_for_special_id,@function
get_value_for_special_id:
	xor eax, eax
	cmp edi, 231
	setne al
	cmp edi, 230
	lea ecx, [rax + 2*rax + 2]
	push 16
	pop rax
	cmovne eax, ecx
	ret
	.size get_value_for_special_id, . - get_value_for_special_id
.endif

// Writes a 64-bit value as 0x hex text.
.ifndef FROM_C_write_hex_hash
	.section .text.write_hex_hash,"ax",@progbits
	.globl write_hex_hash
	.type write_hex_hash,@function
write_hex_hash:
	mov rax, rdi
	mov word ptr [rdi], 30768
	add rax, 2
	push 60
	pop rcx
	lea rdx, [rip + a0123456789abcd_0]
.L157b83:
	test ecx, ecx
	js .L157b9e
	shrx rdi, rsi, rcx
	add ecx, -4
	and edi, 15
	mov dil, byte ptr [rdi + rdx]
	mov byte ptr [rax], dil
	inc rax
	jmp .L157b83
.L157b9e:
	mov byte ptr [rax], 0
	ret
	.size write_hex_hash, . - write_hex_hash
.endif

// Finds a clear bit in a 32-bit mask starting at an index.
.ifndef FROM_C_find_free_bit_slot
	.section .text.find_free_bit_slot,"ax",@progbits
	.globl find_free_bit_slot
	.type find_free_bit_slot,@function
find_free_bit_slot:
	push -1
	pop rcx
	test rdi, rdi
	je .L158156
	xor edi, edi
.L158143:
	cmp edi, 32
	je .L158156
	lea eax, [rdx + rdi]
	inc edi
	and eax, 31
	bt esi, eax
	jb .L158143
	ret
.L158156:
	mov eax, ecx
	ret
	.size find_free_bit_slot, . - find_free_bit_slot
.endif

// Lower-cases text, fixes slashes and hashes it.
.ifndef FROM_C_hash_path_text
	.section .text.hash_path_text,"ax",@progbits
	.globl hash_path_text
	.type hash_path_text,@function
hash_path_text:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	mov rax, rsi
	xor esi, esi
.L158235:
	mov cl, byte ptr [rdi + rsi]
	test cl, cl
	je .L15827a
	cmp rsi, 95
	jae .L15827a
	mov byte ptr [rbp + rsi - 96], cl
	inc rsi
	jmp .L158235
.L15824b:
	cmp rsi, 94
	ja .L158280
	lea edx, [rcx - 65]
	lea edi, [rcx + 32]
	cmp cl, 92
	movzx ecx, cl
	push 47
	pop r8
	cmovne r8d, ecx
	cmp dl, 26
	movzx ecx, dil
	cmovae ecx, r8d
	inc rax
	mov byte ptr [rbp + rsi - 96], cl
	inc rsi
.L15827a:
	mov cl, byte ptr [rax]
	test cl, cl
	jne .L15824b
.L158280:
	lea rdi, [rbp - 96]
	call compute_murmur_name_hash
	add rsp, 96
	pop rbp
	ret
	.size hash_path_text, . - hash_path_text
.endif

// Applies the final step of the one-at-a-time hash.
.ifndef FROM_C_finish_joaat_hash
	.section .text.finish_joaat_hash,"ax",@progbits
	.globl finish_joaat_hash
	.type finish_joaat_hash,@function
finish_joaat_hash:
	lea eax, [rdi + 8*rdi]
	mov ecx, eax
	shr ecx, 11
	xor ecx, eax
	imul eax, ecx, 32769
	ret
	.size finish_joaat_hash, . - finish_joaat_hash
.endif

// Feeds lower-cased text into the one-at-a-time hash.
.ifndef FROM_C_update_joaat_hash
	.section .text.update_joaat_hash,"ax",@progbits
	.globl update_joaat_hash
	.type update_joaat_hash,@function
update_joaat_hash:
	mov eax, edi
.L15842f:
	movzx ecx, byte ptr [rsi]
	test ecx, ecx
	je .L158456
	lea edx, [rcx - 65]
	lea edi, [rcx + 32]
	cmp dl, 26
	cmovae edi, ecx
	inc rsi
	add edi, eax
	imul ecx, edi, 1025
	mov eax, ecx
	shr eax, 6
	xor eax, ecx
	jmp .L15842f
.L158456:
	ret
	.size update_joaat_hash, . - update_joaat_hash
.endif

// Unsure: returns sub_FCF06(6) plus 49.
.ifndef FROM_C_pick_offset_after_49
	.section .text.pick_offset_after_49,"ax",@progbits
	.globl pick_offset_after_49
	.type pick_offset_after_49,@function
pick_offset_after_49:
	push rbp
	mov rbp, rsp
	push 6
	pop rdi
	call count_search_matches
	add eax, 49
	pop rbp
	ret
	.size pick_offset_after_49, . - pick_offset_after_49
.endif

// Looks up a key and returns its 48 byte record, or zero when missing.
.ifndef FROM_C_get_table_record_by_key
	.section .text.get_table_record_by_key,"ax",@progbits
	.globl get_table_record_by_key
	.type get_table_record_by_key,@function
get_table_record_by_key:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_thread_text_buffer
	cmp dword ptr [rax], 0
	mov esi, dword ptr [rip + selected_catalog_category]
	lea rdi, [rip + data_2c9a2c]
	mov edx, ebx
	je .L15c307
	call get_cached_item_index
	jmp .L15c30c
.L15c307:
	call find_or_note_missing_key
.L15c30c:
	movsxd rcx, eax
	xor eax, eax
	imul rdx, rcx, 48
	add rdx, qword ptr [rip + long_2ed440]
	test ecx, ecx
	cmovns rax, rdx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_table_record_by_key, . - get_table_record_by_key
.endif

// Rounds a value to the nearest multiple of a step.
.ifndef FROM_C_snap_value_to_step
	.section .text.snap_value_to_step,"ax",@progbits
	.globl snap_value_to_step
	.type snap_value_to_step,@function
snap_value_to_step:
	vdivss xmm2, xmm0, xmm1
	vbroadcastss xmm5, dword ptr [rip + int_24022c]
	vbroadcastss xmm4, dword ptr [rip + int_240138]
	vxorps xmm3, xmm3, xmm3
	vcmpltss xmm0, xmm0, xmm3
	vblendvps xmm0, xmm4, xmm5, xmm0
	vaddss xmm0, xmm2, xmm0
	vcvttps2dq xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vmulss xmm0, xmm1, xmm0
	ret
	.size snap_value_to_step, . - snap_value_to_step
.endif

// Searches a parameter list for a float entry by hash and returns its address.
.ifndef FROM_C_find_float_parameter_by_hash
	.section .text.find_float_parameter_by_hash,"ax",@progbits
	.globl find_float_parameter_by_hash
	.type find_float_parameter_by_hash,@function
find_float_parameter_by_hash:
	mov ecx, dword ptr [rdi + 80]
	test esi, esi
	sete al
	cmp ecx, 4096
	setae dl
	or dl, al
	jne .L15e3e5
	mov rdx, qword ptr [rdi + 32]
	xor eax, eax
.L15e3cd:
	sub ecx, 1
	jb .L15e3e7
	cmp dword ptr [rdx], esi
	jne .L15e3df
	cmp dword ptr [rdx + 4], 770636509
	je .L15e3e8
.L15e3df:
	add rdx, 12
	jmp .L15e3cd
.L15e3e5:
	xor eax, eax
.L15e3e7:
	ret
.L15e3e8:
	movzx eax, word ptr [rdx + 10]
	shl eax, 2
	add rax, qword ptr [rdi + 104]
	ret
	.size find_float_parameter_by_hash, . - find_float_parameter_by_hash
.endif

// Checks a non-zero handle is found in the list.
.ifndef FROM_C_is_handle_registered
	.section .text.is_handle_registered,"ax",@progbits
	.globl is_handle_registered
	.type is_handle_registered,@function
is_handle_registered:
	mov rax, qword ptr [rdi + 8]
	or rax, qword ptr [rdi]
	je .L163a18
	push rbp
	mov rbp, rsp
	call find_parked_animation_index
	not eax
	shr eax, 31
	pop rbp
	ret
.L163a18:
	xor eax, eax
	ret
	.size is_handle_registered, . - is_handle_registered
.endif

// Unsure: rewrites values in a game data table when a switch changes.
.ifndef FROM_C_toggle_tuning_table_values
	.section .text.toggle_tuning_table_values,"ax",@progbits
	.globl toggle_tuning_table_values
	.type toggle_tuning_table_values,@function
toggle_tuning_table_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test edi, edi
	mov dword ptr [rbp - 44], edi
	sete al
	cmp dword ptr [rip + are_tuning_values_swapped], 0
	sete cl
	cmp al, cl
	je .L166109
	mov edi, GAME_B5134F8
	call read_game_global_pointer
	mov r14, rax
	test rax, rax
	je .L16602d
	mov r15, qword ptr [r14 + 24]
	jmp .L166030
.L16602d:
	xor r15d, r15d
.L166030:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L166109
	movzx r13d, word ptr [r14 + 32]
	xor ebx, ebx
	shl r13d, 4
.L16604b:
	cmp r13, rbx
	je .L166109
	mov r12, qword ptr [r15 + rbx + 8]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L16606b
	mov r14, qword ptr [r12]
	jmp .L16606e
.L16606b:
	xor r14d, r14d
.L16606e:
	cmp dword ptr [r15 + rbx], 472646402
	jne .L166084
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	jne .L16608a
.L166084:
	add rbx, 16
	jmp .L16604b
.L16608a:
	movzx eax, word ptr [r12 + 8]
	cmp ax, 8
	push 8
	pop rcx
	vmovss xmm0, dword ptr [rip + int_23fc90]
	cmovb ecx, eax
	mov edi, dword ptr [rbp - 44]
	lea rdx, [rip + runtime_data_2ef9a0]
	xor esi, esi
	movzx eax, cx
	movsxd rcx, dword ptr [rip + are_tuning_values_swapped]
.L1660b8:
	cmp rax, rsi
	je .L1660fe
	test edi, edi
	je .L1660d9
	vmovss xmm1, dword ptr [r14 + 8*rsi + 4]
	vmovss dword ptr [rdx], xmm1
	vmulss xmm1, xmm1, xmm0
.L1660d0:
	vmovss dword ptr [r14 + 8*rsi + 4], xmm1
	jmp .L1660f5
.L1660d9:
	cmp rsi, rcx
	jge .L1660f5
	vmovss xmm1, dword ptr [rdx]
	vmovss xmm2, dword ptr [r14 + 8*rsi + 4]
	vmulss xmm3, xmm1, xmm0
	vucomiss xmm2, xmm3
	jne .L1660f5
	jnp .L1660d0
.L1660f5:
	inc rsi
	add rdx, 4
	jmp .L1660b8
.L1660fe:
	test edi, edi
	cmove eax, edi
	mov dword ptr [rip + are_tuning_values_swapped], eax
.L166109:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size toggle_tuning_table_values, . - toggle_tuning_table_values
.endif

// Reads a clock function and returns microseconds.
.ifndef FROM_C_get_time_microseconds_16d229
	.section .text.get_time_microseconds_16d229,"ax",@progbits
	.globl get_time_microseconds_16d229
	.type get_time_microseconds_16d229,@function
get_time_microseconds_16d229:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	lea rax, [rip + clock_gettime_function]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 32], xmm0
	cmp qword ptr [rax], 0
	je .L16d25f
	mov rax, qword ptr [rax]
	lea rbx, [rbp - 32]
	mov rdi, rbx
	call rax
	imul eax, dword ptr [rbx], 1000000
	add eax, dword ptr [rbx + 8]
	jmp .L16d261
.L16d25f:
	xor eax, eax
.L16d261:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_time_microseconds_16d229, . - get_time_microseconds_16d229
.endif

// Continues a Jenkins style string hash over a text.
.ifndef FROM_C_hash_string_append
	.section .text.hash_string_append,"ax",@progbits
	.globl hash_string_append
	.type hash_string_append,@function
hash_string_append:
	mov eax, edi
.L1707ed:
	movzx ecx, byte ptr [rsi]
	test ecx, ecx
	je .L170808
	add eax, ecx
	inc rsi
	imul ecx, eax, 1025
	mov eax, ecx
	shr eax, 6
	xor eax, ecx
	jmp .L1707ed
.L170808:
	ret
	.size hash_string_append, . - hash_string_append
.endif

// Returns the processor time stamp counter.
.ifndef FROM_C_read_cpu_timestamp
	.section .text.read_cpu_timestamp,"ax",@progbits
	.globl read_cpu_timestamp
	.type read_cpu_timestamp,@function
read_cpu_timestamp:
	rdtsc
	shl rdx, 32
	mov eax, eax
	or rax, rdx
	ret
	.size read_cpu_timestamp, . - read_cpu_timestamp
.endif

// Returns a cached record by hash, queuing the hash if missing.
.ifndef FROM_C_find_or_queue_cached_entry
	.section .text.find_or_queue_cached_entry,"ax",@progbits
	.globl find_or_queue_cached_entry
	.type find_or_queue_cached_entry,@function
find_or_queue_cached_entry:
	test edi, edi
	je .L173f12
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	push -48
	pop rax
	mov rcx, qword ptr [rip + cached_entry_queue]
.L173ee3:
	lea rdx, [rax + 56]
	cmp rdx, 3592
	je .L173f15
	mov rsi, qword ptr [rcx + rax + 48]
	mov rax, rdx
	cmp ebx, esi
	jne .L173ee3
	shr rsi, 32
	je .L173f3e
	xor eax, eax
	cmp byte ptr [rcx + rdx], 0
	lea rsi, [rcx + rdx]
	cmovne rax, rsi
	jmp .L173f40
.L173f12:
	xor eax, eax
	ret
.L173f15:
	call get_thread_text_buffer
	cmp dword ptr [rax], 0
	jne .L173f3e
	mov rax, qword ptr [rip + cached_entry_queue]
	push 1
	pop rcx
	lock
	xadd dword ptr [rip + runtime_int_2f3a60], ecx
	mov edx, ebx
	and ecx, 63
	imul rcx, rcx, 56
	mov qword ptr [rax + rcx], rdx
.L173f3e:
	xor eax, eax
.L173f40:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_or_queue_cached_entry, . - find_or_queue_cached_entry
.endif

// Returns elapsed time since the last call, capped at four frames.
.ifndef FROM_C_get_frame_delta_seconds
	.section .text.get_frame_delta_seconds,"ax",@progbits
	.globl get_frame_delta_seconds
	.type get_frame_delta_seconds,@function
get_frame_delta_seconds:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rdi]
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdi], ecx
	cmp eax, 4
	push 1
	pop rcx
	cmovb ecx, eax
	mov eax, dword ptr [rip + frame_time_microseconds]
	vcvtsi2ss xmm0, xmm15, rcx
	vcvtsi2ss xmm1, xmm15, rax
	vmulss xmm0, xmm0, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_2408b8]
	ret
	.size get_frame_delta_seconds, . - get_frame_delta_seconds
.endif

// Unsure: returns a stored value times 10000 when two conditions allow.
.ifndef FROM_C_get_script_time_offset
	.section .text.get_script_time_offset,"ax",@progbits
	.globl get_script_time_offset
	.type get_script_time_offset,@function
get_script_time_offset:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	cmp byte ptr [rip + byte_2f4710], 0
	jne .L1856f6
	call is_game_flag_set
	test eax, eax
	jne .L1856f6
	imul ebx, dword ptr [rip + script_time_offset_level], 10000
.L1856f6:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_script_time_offset, . - get_script_time_offset
.endif

// Stores the current frame number.
.ifndef FROM_C_record_effect_frame
	.section .text.record_effect_frame,"ax",@progbits
	.globl record_effect_frame
	.type record_effect_frame,@function
record_effect_frame:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2f4860], eax
	ret
	.size record_effect_frame, . - record_effect_frame
.endif

// Converts a base position plus two 16-bit grid offsets into floats.
.ifndef FROM_C_unpack_packed_position
	.section .text.unpack_packed_position,"ax",@progbits
	.globl unpack_packed_position
	.type unpack_packed_position,@function
unpack_packed_position:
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
	.size unpack_packed_position, . - unpack_packed_position
.endif

// Hashes three integers into a float 0..1.
.ifndef FROM_C_hash_noise_value
	.section .text.hash_noise_value,"ax",@progbits
	.globl hash_noise_value
	.type hash_noise_value,@function
hash_noise_value:
	imul eax, edi, 374761393
	imul ecx, esi, 668265263
	add ecx, eax
	imul eax, edx, 2246822519
	add eax, ecx
	mov ecx, eax
	shr ecx, 13
	xor ecx, eax
	imul eax, ecx, 1274126177
	movzx ecx, ax
	shr eax, 16
	xor ecx, eax
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm0, xmm0, dword ptr [rip + runtime_int_240900]
	ret
	.size hash_noise_value, . - hash_noise_value
.endif

// Reads a byte or integer field described by offset and size.
.ifndef FROM_C_read_byte_or_int_field
	.section .text.read_byte_or_int_field,"ax",@progbits
	.globl read_byte_or_int_field
	.type read_byte_or_int_field,@function
read_byte_or_int_field:
	cmp byte ptr [rsi + 2], 1
	movzx eax, word ptr [rsi]
	jne .L1b9cd0
	movzx eax, byte ptr [rdi + rax]
	ret
.L1b9cd0:
	mov eax, dword ptr [rdi + rax]
	ret
	.size read_byte_or_int_field, . - read_byte_or_int_field
.endif

// Writes a byte or integer field described by offset and size.
.ifndef FROM_C_write_byte_or_int_field
	.section .text.write_byte_or_int_field,"ax",@progbits
	.globl write_byte_or_int_field
	.type write_byte_or_int_field,@function
write_byte_or_int_field:
	cmp byte ptr [rsi + 2], 1
	jne .L1b9ce1
	movzx eax, word ptr [rsi]
	mov byte ptr [rdi + rax], dl
	ret
.L1b9ce1:
	movzx eax, word ptr [rsi]
	mov dword ptr [rdi + rax], edx
	ret
	.size write_byte_or_int_field, . - write_byte_or_int_field
.endif

// Combines several 64 bit keys into one hash.
.ifndef FROM_C_hash_key_list
	.section .text.hash_key_list,"ax",@progbits
	.globl hash_key_list
	.type hash_key_list,@function
hash_key_list:
	test esi, esi
	je .L1ba3de
	mov rax, qword ptr [rdi]
	jmp .L1ba3e0
.L1ba3de:
	xor eax, eax
.L1ba3e0:
	movabs rcx, -7070675565921424023
	movsxd rdx, esi
	push 1
	pop rsi
	movabs r8, 7286425919675154353
.L1ba3fa:
	cmp rsi, rdx
	jge .L1ba431
	mov r9, qword ptr [rdi + 8*rsi]
	add rax, r8
	inc rsi
	xor rax, r9
	imul rax, rcx
	xor r9, rax
	shr rax, 47
	xor rax, r9
	imul rax, rcx
	mov r9, rax
	shr r9, 47
	xor r9, rax
	imul r9, rcx
	mov rax, r9
	jmp .L1ba3fa
.L1ba431:
	ret
	.size hash_key_list, . - hash_key_list
.endif

// Copies up to 36 printable characters.
.ifndef FROM_C_copy_printable_ascii
	.section .text.copy_printable_ascii,"ax",@progbits
	.globl copy_printable_ascii
	.type copy_printable_ascii,@function
copy_printable_ascii:
	mov eax, edx
	xor ecx, ecx
	xor edx, edx
.L1baa2b:
	movsxd r8, ecx
	cmp rdx, rax
	jae .L1baa51
	cmp ecx, 36
	jge .L1baa51
	mov r9b, byte ptr [rsi + rdx]
	lea r10d, [r9 - 32]
	cmp r10b, 94
	ja .L1baa4c
	inc ecx
	mov byte ptr [rdi + r8], r9b
.L1baa4c:
	inc rdx
	jmp .L1baa2b
.L1baa51:
	mov byte ptr [rdi + r8], 0
	ret
	.size copy_printable_ascii, . - copy_printable_ascii
.endif

// Unsure: calls the virtual method at offset 24 of an object.
.ifndef FROM_C_call_object_method_24
	.section .text.call_object_method_24,"ax",@progbits
	.globl call_object_method_24
	.type call_object_method_24,@function
call_object_method_24:
	mov rax, qword ptr [rdi]
	jmp qword ptr [rax + 24]
	.size call_object_method_24, . - call_object_method_24
.endif

// Compares two 16 byte values.
.ifndef FROM_C_are_handles_equal_1bfc0d
	.section .text.are_handles_equal_1bfc0d,"ax",@progbits
	.globl are_handles_equal_1bfc0d
	.type are_handles_equal_1bfc0d,@function
are_handles_equal_1bfc0d:
	xor eax, eax
	mov rcx, qword ptr [rdi]
	cmp rcx, qword ptr [rsi]
	jne .L1bfc24
	mov rcx, qword ptr [rdi + 8]
	xor eax, eax
	cmp rcx, qword ptr [rsi + 8]
	sete al
.L1bfc24:
	ret
	.size are_handles_equal_1bfc0d, . - are_handles_equal_1bfc0d
.endif

// Returns the process time in microseconds, or an estimate from the frame count.
.ifndef FROM_C_get_time_microseconds_1cde3c
	.section .text.get_time_microseconds_1cde3c,"ax",@progbits
	.globl get_time_microseconds_1cde3c
	.type get_time_microseconds_1cde3c,@function
get_time_microseconds_1cde3c:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	lea rax, [rip + clock_gettime_function]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 32], xmm0
	cmp qword ptr [rax], 0
	je .L1cde87
	mov rax, qword ptr [rax]
	lea rbx, [rbp - 32]
	mov rdi, rbx
	call rax
	test eax, eax
	mov rax, qword ptr [rbx]
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1cde87
	imul eax, eax, 1000000
	add eax, dword ptr [rbp - 24]
	jmp .L1cde91
.L1cde87:
	imul eax, dword ptr [rip + menu_frame_counter], 33333
.L1cde91:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_time_microseconds_1cde3c, . - get_time_microseconds_1cde3c
.endif

// Returns the FNV-1a hash of a text.
.ifndef FROM_C_hash_string
	.section .text.hash_string,"ax",@progbits
	.globl hash_string
	.type hash_string,@function
hash_string:
	movabs rax, -3750763034362895579
	movabs rcx, 1099511628211
.L1fcdd5:
	movzx edx, byte ptr [rdi]
	test rdx, rdx
	je .L1fcde9
	xor rax, rdx
	inc rdi
	imul rax, rcx
	jmp .L1fcdd5
.L1fcde9:
	ret
	.size hash_string, . - hash_string
.endif

// Checks that two rectangles differ by less than 0.02.
.ifndef FROM_C_are_rects_nearly_equal
	.section .text.are_rects_nearly_equal,"ax",@progbits
	.globl are_rects_nearly_equal
	.type are_rects_nearly_equal,@function
are_rects_nearly_equal:
	vbroadcastss xmm4, dword ptr [rip + int_240984]
	vsubss xmm5, xmm0, xmm2
	xor eax, eax
	vandps xmm6, xmm5, xmm4
	vmovss xmm5, dword ptr [rip + int_240858]
	vucomiss xmm5, xmm6
	jbe .L20a971
	vblendps xmm0, xmm1, xmm0, 2
	vblendps xmm2, xmm3, xmm2, 2
	vsubps xmm0, xmm0, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_240858]
	vandps xmm0, xmm0, xmm4
	vcmpltps xmm0, xmm0, xmm2
	vpcmpeqd xmm2, xmm2, xmm2
	vshufps xmm0, xmm0, xmm0, 80
	vtestpd xmm0, xmm2
	jae .L20a971
	vsubps xmm0, xmm1, xmm3
	xor eax, eax
	vmovshdup xmm0, xmm0
	vandps xmm0, xmm0, xmm4
	vucomiss xmm5, xmm0
	seta al
.L20a971:
	ret
	.size are_rects_nearly_equal, . - are_rects_nearly_equal
.endif

// Picks a free or outdated slot for an id and marks it used.
.ifndef FROM_C_assign_cache_slot
	.section .text.assign_cache_slot,"ax",@progbits
	.globl assign_cache_slot
	.type assign_cache_slot,@function
assign_cache_slot:
	push rbp
	push rbx
	mov esi, esi
	xor r10d, r10d
	mov eax, 4294967295
.L20f849:
	cmp r10d, 2
	ja .L20f89d
	test eax, eax
	jns .L20f89d
	xor r11d, r11d
.L20f856:
	cmp r11, rsi
	jae .L20f898
	test eax, eax
	jns .L20f898
	mov ebx, dword ptr [rdx]
	bt ebx, r11d
	jb .L20f893
	test r10d, r10d
	je .L20f88a
	cmp r10d, 2
	je .L20f890
	mov ebx, dword ptr [rdi + 4*r11]
	cmp ebx, r8d
	setb bpl
	cmp ebx, r9d
	seta bl
	or bl, bpl
	jne .L20f890
	jmp .L20f893
.L20f88a:
	cmp dword ptr [rdi + 4*r11], ecx
	jne .L20f893
.L20f890:
	mov eax, r11d
.L20f893:
	inc r11
	jmp .L20f856
.L20f898:
	inc r10d
	jmp .L20f849
.L20f89d:
	test eax, eax
	js .L20f8b2
	mov esi, 1
	shlx esi, esi, eax
	or dword ptr [rdx], esi
	mov edx, eax
	mov dword ptr [rdi + 4*rdx], ecx
.L20f8b2:
	pop rbx
	pop rbp
	ret
	.size assign_cache_slot, . - assign_cache_slot
.endif
