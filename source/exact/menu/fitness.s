// The exact code of menu/fitness.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Unsure: sends per character rows of hashed values through two natives.
.ifndef FROM_C_apply_character_stat_rows
	.section .text.apply_character_stat_rows,"ax",@progbits
	.globl apply_character_stat_rows
	.type apply_character_stat_rows,@function
apply_character_stat_rows:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r15d, edi
	lea rax, [rip + data_244908]
	lea r14, [rbp - 144]
	movsxd rbx, esi
	movsxd r12, edx
	mov eax, dword ptr [rax + 4*r15]
	mov qword ptr [r14], rax
	mov qword ptr [r14 + 8], rbx
	mov qword ptr [r14 + 16], r12
	push 3
	pop rdx
	lea r13, [rbp - 112]
	mov edi, NATIVE_SET_CHARACTER_STAT_VALUE
	mov rsi, r14
	mov rcx, r13
	call call_native_guarded
	lea eax, [rbx + 30]
	mov edi, NATIVE_SET_CHARACTER_STAT_VALUE
	mov rsi, r14
	cdqe
	mov qword ptr [r14 + 8], rax
	push 3
	pop rdx
	mov rcx, r13
	call call_native_guarded
	lea rax, [rip + fitness_data_240c20]
	lea rcx, [rip + data_2443b8]
	xor r14d, r14d
	mov r13d, dword ptr [rax + 4*rbx]
	mov ebx, dword ptr [rcx + 4*r15]
	push 2
	pop r15
.L160cb6:
	cmp r14d, 2
	je .L160d00
	test r14d, r14d
	mov eax, 2280921924
	mov ecx, 3776492670
	mov edi, NATIVE_STAT_ID_SET_INT
	lea rsi, [rbp - 80]
	mov edx, r15d
	cmove eax, ecx
	lea rcx, [rbp - 112]
	mov dword ptr [rbp - 64], eax
	mov dword ptr [rbp - 60], r13d
	mov dword ptr [rbp - 56], ebx
	or dword ptr [rbp - 52], -1
	lea rax, [rbp - 64]
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 72], r12
	call call_native_guarded
	inc r14d
	jmp .L160cb6
.L160d00:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_character_stat_rows, . - apply_character_stat_rows
.endif

// Replaces the value of entries matching either of two keys in a pair list.
.ifndef FROM_C_replace_keyed_stat_value
	.section .text.replace_keyed_stat_value,"ax",@progbits
	.globl replace_keyed_stat_value
	.type replace_keyed_stat_value,@function
replace_keyed_stat_value:
	mov r8, qword ptr [rdi + 104]
	mov r9, qword ptr [rip + stat_history_base]
	mov r10, qword ptr [rip + stat_history_size]
	xor eax, eax
	mov rdi, r8
	sub rdi, r9
	cmp rdi, r10
	jae .L1612c5
	mov rdi, qword ptr [r8 + 8]
	mov r11, rdi
	sub r11, r9
	cmp r11, r10
	jae .L1612c5
	mov r9d, dword ptr [r8 + 16]
	add rdi, 40
	cmp r9d, 32
	push 32
	pop r10
	cmovb r10d, r9d
	xor r8d, r8d
	cmp r9d, 4097
	cmovb r8d, r10d
	jmp .L1612ca
.L1612c5:
	xor r8d, r8d
	xor edi, edi
.L1612ca:
	test rdi, rdi
	je .L1612f0
	cmp eax, r8d
	jae .L1612f0
	mov r9d, dword ptr [rdi + 4]
	cmp r9d, esi
	je .L1612e2
	cmp r9d, edx
	jne .L1612e8
.L1612e2:
	cmp dword ptr [rdi], ecx
	je .L1612e8
	mov dword ptr [rdi], ecx
.L1612e8:
	inc eax
	add rdi, 8
	jmp .L1612ca
.L1612f0:
	ret
	.size replace_keyed_stat_value, . - replace_keyed_stat_value
.endif

// Sets a stat's progress value to a percentage within its level.
.ifndef FROM_C_set_stat_progress_percent
	.section .text.set_stat_progress_percent,"ax",@progbits
	.globl set_stat_progress_percent
	.type set_stat_progress_percent,@function
set_stat_progress_percent:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13d, esi
	lea rax, [rip + data_2406f4]
	mov r12, rdx
	mov ebx, ecx
	mov r14d, edi
	movzx eax, byte ptr [r13 + rax]
	mov edx, dword ptr [rdx + rax]
	push 3
	pop rcx
	xor esi, esi
	call get_stat_curve_value
	mov r15d, eax
	lea eax, [r15 - 1]
	cmp eax, 999
	ja .L161388
	lea rax, [rip + data_265827]
	movzx edx, byte ptr [r13 + rax]
	push 1
	pop rcx
	mov edi, r14d
	mov rsi, r12
	call find_or_add_stat_pair
	test rax, rax
	je .L161388
	mov rcx, rax
	mov eax, r14d
	lea rdx, [rip + stat_record_table]
	mov rsi, qword ptr [rdx + 8*rax]
	mov eax, ebx
	sar eax, 31
	andn eax, eax, ebx
	push 100
	pop rdi
	cmp eax, edi
	cmovge eax, edi
	xor edx, edx
	imul eax, r15d
	imul eax, eax, 3600
	div edi
	add eax, dword ptr [rsi + 96]
	mov dword ptr [rcx], eax
.L161388:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_stat_progress_percent, . - set_stat_progress_percent
.endif

// Probes and caches the highest level of a character's stat.
.ifndef FROM_C_get_stat_max_level
	.section .text.get_stat_max_level,"ax",@progbits
	.globl get_stat_max_level
	.type get_stat_max_level,@function
get_stat_max_level:
	mov ecx, edi
	lea rdi, [rip + stat_record_table]
	movsxd rsi, esi
	mov rdx, rcx
	shl rdx, 4
	lea rax, [rdi + rdx]
	mov eax, dword ptr [rax + 4*rsi + 40]
	test eax, eax
	je .L1613b7
	ret
.L1613b7:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	lea rax, [rdx + rdi + 40]
	lea rdi, [rip + data_2440e0]
	lea rdx, [rip + fitness_data_2408b4]
	mov qword ptr [rbp - 64], rsi
	mov r13d, dword ptr [rdi + 4*rcx]
	movzx ebx, byte ptr [rsi + rdx]
	mov qword ptr [rbp - 56], rax
	push 1
	pop r12
	push 4
	pop r14
	lea r15, [rbp - 128]
.L1613f7:
	cmp r12, 8
	je .L161447
	vxorps xmm0, xmm0, xmm0
	lea rax, [rbp - 41]
	mov edi, NATIVE_GET_PLAYER_FITNESS_LEVEL_ENTRY
	lea rsi, [rbp - 96]
	mov edx, r14d
	mov rcx, r15
	mov qword ptr [rbp - 96], r13
	mov qword ptr [rbp - 88], rbx
	mov qword ptr [rbp - 80], r12
	mov byte ptr [rbp - 41], 0
	mov qword ptr [rbp - 72], rax
	vmovups ymmword ptr [rbp - 128], ymm0
	vzeroupper
	call call_native_guarded
	cmp byte ptr [rbp - 41], 0
	je .L16144c
	cmp qword ptr [rbp - 128], 0
	je .L16144c
	inc r12
	jmp .L1613f7
.L161447:
	push 8
	pop rdx
	jmp .L16144f
.L16144c:
	mov edx, r12d
.L16144f:
	mov rcx, qword ptr [rbp - 64]
	xor eax, eax
	mov rsi, qword ptr [rbp - 56]
	cmp ecx, 1
	adc eax, 4
	cmp edx, eax
	cmovb eax, edx
	mov dword ptr [rsi + 4*rcx], eax
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_stat_max_level, . - get_stat_max_level
.endif

// Writes a character's stat level, updates the game and notifies.
.ifndef FROM_C_set_fitness_level
	.section .text.set_fitness_level,"ax",@progbits
	.globl set_fitness_level
	.type set_fitness_level,@function
set_fitness_level:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	movsxd r12, esi
	lea rax, [rip + data_2406f4]
	mov ebx, ecx
	mov r14d, esi
	mov r15d, edi
	mov dword ptr [rbp - 52], r8d
	mov dword ptr [rbp - 44], edi
	movzx eax, byte ptr [r12 + rax]
	mov ecx, dword ptr [rdx + rax]
	mov dword ptr [rdx + rax], ebx
	mov dword ptr [rbp - 56], ecx
	cmp r12d, 1
	jg .L161555
	and qword ptr [rdx + rax + 4], 0
	mov r13, rdx
	test r14d, r14d
	jne .L161555
	mov eax, ebx
	mov dword ptr [rbp - 48], r14d
	sar eax, 31
	andn eax, eax, ebx
	cmp eax, 4
	push 4
	pop r14
	mov edi, dword ptr [rbp - 44]
	cmovl r14d, eax
	xor esi, esi
	call get_stat_max_level
	mov ecx, dword ptr [r13 + 4]
	cmp ecx, 16
	ja .L16150d
	dec eax
	and ecx, 3
	cmp ebx, eax
	mov eax, 0
	cmovl eax, ecx
	lea eax, [rax + 4*r14]
	mov dword ptr [r13 + 4], eax
.L16150d:
	lea rax, [rip + data_244908]
	lea rsi, [rbp - 80]
	lea rdx, [r15 + 4*r15]
	lea rcx, [rip + aPzdPdd]
	mov eax, dword ptr [rax + 4*r15]
	add rcx, rdx
	mov qword ptr [rsi], rax
	mov eax, r14d
	mov qword ptr [rsi + 8], 29
	movzx eax, byte ptr [rax + rcx]
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_CHARACTER_STAT_VALUE
	call call_native_guarded
	mov r14d, dword ptr [rbp - 48]
.L161555:
	lea rax, [rip + data_2443b8]
	lea rsi, [rbp - 80]
	lea r8, [rip + fitness_data_241e80]
	movsxd rdx, ebx
	mov eax, dword ptr [rax + 4*r15]
	mov qword ptr [rsi], rax
	mov eax, dword ptr [r8 + 4*r12]
	mov qword ptr [rsi + 8], rax
	mov qword ptr [rsi + 16], rdx
	push 3
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_STAT_HUMAN_ATTRIBUTE_CHANGED
	call call_native_guarded
	cmp dword ptr [rbp - 52], 0
	mov r15d, dword ptr [rbp - 56]
	je .L1615ba
	cmp ebx, r15d
	jle .L1615ba
	lea rax, [rip + fitness_pointer_224a90]
	mov rdi, qword ptr [rax + 8*r12]
	call translate_text
	test rax, rax
	je .L1615ba
	mov rdi, rax
	call set_game_text_translated
.L1615ba:
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rip + aFitnessCharDRo]
	mov edx, r14d
	mov ecx, r15d
	mov r8d, ebx
	xor eax, eax
	call write_log_line
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_fitness_level, . - set_fitness_level
.endif

// Sets the progress within a fitness level as a percentage.
.ifndef FROM_C_set_fitness_level_progress
	.section .text.set_fitness_level_progress,"ax",@progbits
	.globl set_fitness_level_progress
	.type set_fitness_level_progress,@function
set_fitness_level_progress:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, esi
	movsxd rsi, esi
	lea rax, [rip + data_2406f4]
	mov rbx, rdx
	mov r12d, ecx
	mov r14d, edi
	movzx r13d, byte ptr [rsi + rax]
	mov edx, dword ptr [rdx + r13]
	push 2
	pop rcx
	call get_stat_curve_value
	mov ecx, eax
	lea eax, [rcx - 100001]
	cmp eax, 4294867296
	jae .L161636
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L161636:
	mov eax, r12d
	sar eax, 31
	andn eax, eax, r12d
	cmp eax, 100
	push 100
	pop rdi
	cmovge eax, edi
	cmp r15d, 1
	jg .L161697
	lea esi, [rax + 2*rax]
	xor edx, edx
	mov eax, esi
	imul eax, ecx
	div edi
	mov di, 100
	xor edx, edx
	mov r8d, eax
	mov eax, esi
	mov rsi, rbx
	div di
	mov edi, r14d
	movzx eax, ax
	imul ecx, eax
	mov dword ptr [rbx + r13 + 8], eax
	xor eax, eax
	sub r8d, ecx
	test r15d, r15d
	setne al
	mov dword ptr [rbx + r13 + 4], r8d
	mov ecx, r8d
	lea edx, [8*rax + 88]
	jmp .L1616ae
.L161697:
	imul ecx, eax
	xor edx, edx
	mov eax, ecx
	div edi
	mov dword ptr [rbx + 48], eax
	push 104
	pop rdx
	mov edi, r14d
	mov rsi, rbx
	mov ecx, eax
.L1616ae:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp collapse_stat_history
	.size set_fitness_level_progress, . - set_fitness_level_progress
.endif

// Asks the game for a level's curve data and returns one value from it.
.ifndef FROM_C_get_stat_curve_value
	.section .text.get_stat_curve_value,"ax",@progbits
	.globl get_stat_curve_value
	.type get_stat_curve_value,@function
get_stat_curve_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov eax, edi
	lea r9, [rip + data_2440e0]
	mov ebx, ecx
	movsxd r8, esi
	lea rsi, [rip + fitness_data_2408b4]
	lea r15, [rbp - 25]
	movsxd rdx, edx
	vxorps xmm0, xmm0, xmm0
	mov ecx, dword ptr [r9 + 4*rax]
	lea rax, [rbp - 96]
	mov byte ptr [r15], 0
	mov qword ptr [rax], rcx
	movzx ecx, byte ptr [r8 + rsi]
	mov qword ptr [rax + 8], rcx
	lea rcx, [rbp - 64]
	mov qword ptr [rax + 16], rdx
	mov qword ptr [rax + 24], r15
	vmovups ymmword ptr [rcx], ymm0
	push 4
	pop rdx
	mov edi, NATIVE_GET_PLAYER_FITNESS_LEVEL_ENTRY
	mov rsi, rax
	vzeroupper
	call call_native_guarded
	xor r14d, r14d
	cmp byte ptr [r15], 0
	je .L161748
	mov r15, qword ptr [rbp - 64]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L161748
	mov eax, ebx
	mov r14d, dword ptr [r15 + 4*rax]
.L161748:
	mov eax, r14d
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_stat_curve_value, . - get_stat_curve_value
.endif

// Finds the value of a key in a stat list, optionally appending it.
.ifndef FROM_C_find_or_add_stat_pair
	.section .text.find_or_add_stat_pair,"ax",@progbits
	.globl find_or_add_stat_pair
	.type find_or_add_stat_pair,@function
find_or_add_stat_pair:
	mov rsi, qword ptr [rsi + 104]
	mov r8, qword ptr [rip + stat_history_base]
	mov r9, qword ptr [rip + stat_history_size]
	mov rax, rsi
	sub rax, r8
	cmp rax, r9
	jae .L1617a3
	push rbx
	mov rax, qword ptr [rsi + 8]
	mov r10, rax
	sub r10, r8
	cmp r10, r9
	jae .L16179f
	mov r8d, dword ptr [rsi + 16]
	mov r10d, dword ptr [rax + 8]
	cmp r8d, r10d
	seta r9b
	cmp r10d, 65
	setae r11b
	or r11b, r9b
	je .L1617a6
.L16179f:
	xor eax, eax
.L1617a1:
	pop rbx
	ret
.L1617a3:
	xor eax, eax
	ret
.L1617a6:
	lea r9, [rax + 40]
	mov r11d, 4294967294
	xor ebx, ebx
.L1617b2:
	cmp r8, rbx
	je .L1617ce
	add r11d, 2
	cmp dword ptr [rax + 8*rbx + 44], edx
	lea rbx, [rbx + 1]
	jne .L1617b2
	mov eax, r11d
	lea rax, [r9 + 4*rax]
	jmp .L1617a1
.L1617ce:
	xor eax, eax
	test ecx, ecx
	je .L1617a1
	cmp r8d, r10d
	jae .L1617a1
	mov eax, edi
	lea rcx, [rip + stat_record_table]
	mov rax, qword ptr [rcx + 8*rax]
	mov ecx, dword ptr [rax + 96]
	mov eax, r8d
	add eax, eax
	lea rax, [r9 + 4*rax]
	mov dword ptr [rax], ecx
	mov dword ptr [rax + 4], edx
	lea edx, [r8 + 1]
	mov dword ptr [rsi + 16], edx
	jmp .L1617a1
	.size find_or_add_stat_pair, . - find_or_add_stat_pair
.endif

// Reduces a stat list to a single newest value.
.ifndef FROM_C_collapse_stat_history
	.section .text.collapse_stat_history,"ax",@progbits
	.globl collapse_stat_history
	.type collapse_stat_history,@function
collapse_stat_history:
	mov eax, edx
	mov r8, qword ptr [rip + stat_history_size]
	mov rdx, qword ptr [rsi + rax - 8]
	mov rsi, qword ptr [rip + stat_history_base]
	mov rax, rdx
	sub rax, rsi
	cmp rax, r8
	jae .L16184d
	mov rax, qword ptr [rdx + 8]
	mov r9, rax
	sub r9, rsi
	cmp r9, r8
	jae .L16184d
	mov esi, dword ptr [rdx + 16]
	mov r8d, dword ptr [rax + 8]
	cmp esi, r8d
	seta r9b
	cmp r8d, 4097
	setae r10b
	or r10b, r9b
	je .L16184e
.L16184d:
	ret
.L16184e:
	test esi, esi
	je .L161879
	lea edx, [rsi - 1]
	xor edi, edi
.L161857:
	cmp rdx, rdi
	je .L161866
	and dword ptr [rax + 8*rdi + 44], 0
	inc rdi
	jmp .L161857
.L161866:
	mov edx, ecx
	sar edx, 31
	andn ecx, edx, ecx
	lea edx, [rsi + rsi - 1]
	mov dword ptr [rax + 4*rdx + 40], ecx
	ret
.L161879:
	test ecx, ecx
	jle .L16184d
	test r8d, r8d
	je .L16184d
	mov esi, edi
	lea r8, [rip + stat_record_table]
	mov rsi, qword ptr [r8 + 8*rsi]
	mov esi, dword ptr [rsi + 96]
	mov dword ptr [rax + 40], esi
	mov dword ptr [rax + 44], ecx
	mov dword ptr [rdx + 16], 1
	ret
	.size collapse_stat_history, . - collapse_stat_history
.endif
