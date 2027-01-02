// The exact code of menu/menu_search.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Copies a UTF-8 safe truncated name into a string pool and returns its offset.
.ifndef FROM_C_push_item_name_string
	.section .text.push_item_name_string,"ax",@progbits
	.globl push_item_name_string
	.type push_item_name_string,@function
push_item_name_string:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rcx, rdi
	cmp esi, 47
	push 47
	pop rbx
	cmovl ebx, esi
	mov ax, 65535
.Lfc03f:
	test ebx, ebx
	jle .Lfc097
	mov edx, ebx
	cmp byte ptr [rcx + rdx], -65
	jg .Lfc04f
	dec ebx
	jmp .Lfc03f
.Lfc04f:
	mov r14d, dword ptr [rip + item_name_string_used]
	lea esi, [r14 + rbx - 32768]
	cmp esi, 4294934527
	jb .Lfc097
	mov r15, qword ptr [rip + item_name_strings]
	movzx r12d, r14w
	mov rsi, rcx
	mov rdi, r12
	add rdi, r15
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xb7,0x3f,0xf0,0xff
.else
	.byte 0x67,0xe8,0x92,0x3d,0xf0,0xff
.endif
	lea eax, [r12 + rbx]
	mov byte ptr [r15 + rax], 0
	lea eax, [r14 + rbx + 1]
	mov dword ptr [rip + item_name_string_used], eax
	mov eax, r14d
.Lfc097:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size push_item_name_string, . - push_item_name_string
.endif

// Counts entries of one kind across the search result groups.
.ifndef FROM_C_count_search_matches
	.section .text.count_search_matches,"ax",@progbits
	.globl count_search_matches
	.type count_search_matches,@function
count_search_matches:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edi
	call get_saved_item_count
	mov r14, qword ptr [rip + favorite_vehicle_list]
	mov r12d, eax
	xor r15d, r15d
	add r14, 16
.Lfcf29:
	sub r12, 1
	jb .Lfcf42
	mov rdi, r14
	mov esi, ebx
	call is_saved_item_of_kind
	add r15d, eax
	add r14, 32
	jmp .Lfcf29
.Lfcf42:
	mov eax, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size count_search_matches, . - count_search_matches
.endif

// Case-insensitively checks a prefix, returning 2 for an exact match.
.ifndef FROM_C_match_text_prefix
	.section .text.match_text_prefix,"ax",@progbits
	.globl match_text_prefix
	.type match_text_prefix,@function
match_text_prefix:
	xor eax, eax
	xor edx, edx
	mov rcx, rdi
.L171a8c:
	cmp byte ptr [rcx], 0
	je .L171ac6
	lea r9, [rdi + rdx]
	xor r8d, r8d
.L171a98:
	mov r10b, byte ptr [rsi + r8]
	test r10b, r10b
	je .L171abe
	mov r11b, byte ptr [r9 + r8]
	test r11b, r11b
	je .L171ab6
	xor r11b, r10b
	inc r8
	test r11b, -33
	je .L171a98
.L171ab6:
	inc rcx
	inc rdx
	jmp .L171a8c
.L171abe:
	cmp rcx, rdi
	je .L171ac7
	push 1
	pop rax
.L171ac6:
	ret
.L171ac7:
	xor eax, eax
	cmp byte ptr [rdi + r8], 1
	adc eax, 1
	ret
	.size match_text_prefix, . - match_text_prefix
.endif

// Finds an entry in a sorted name table.
.ifndef FROM_C_find_entry_by_name
	.section .text.find_entry_by_name,"ax",@progbits
	.globl find_entry_by_name
	.type find_entry_by_name,@function
find_entry_by_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_thread_text_buffer
	cmp dword ptr [rax], 0
	mov esi, dword ptr [rip + menu_page_key_cache_id]
	lea rdi, [rip + block_2c9a90]
	mov edx, ebx
	je .L1b79da
	call get_cached_item_index
	jmp .L1b79df
.L1b79da:
	call find_or_note_missing_key
.L1b79df:
	movsxd rcx, eax
	xor eax, eax
	mov rdx, rcx
	shl rdx, 5
	add rdx, qword ptr [rip + long_2f36f8]
	test ecx, ecx
	cmovns rax, rdx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_entry_by_name, . - find_entry_by_name
.endif

// Walks menu pages and collects up to 120 options that match the typed search text.
.ifndef FROM_C_build_menu_search_results
	.section .text.build_menu_search_results,"ax",@progbits
	.globl build_menu_search_results
	.type build_menu_search_results,@function
build_menu_search_results:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 776
	vxorps xmm0, xmm0, xmm0
	mov r15, rdi
	xor eax, eax
	mov qword ptr [rbp - 56], rdx
	mov dword ptr [rbp - 44], esi
	vmovups xmmword ptr [rdi + 1504], xmm0
	mov dword ptr [rdi + 1520], esi
.L1c89f8:
	cmp rax, 256
	je .L1c8a0b
	or word ptr [r15 + 2*rax], -1
	inc rax
	jmp .L1c89f8
.L1c8a0b:
	call get_thread_text_buffer
	xor ebx, ebx
	cmp qword ptr [rbp - 56], 0
	mov r13d, 0
	mov dword ptr [rax], 1
	je .L1c8a37
	mov edi, dword ptr [rbp - 44]
	call get_page_row_count
	mov ecx, eax
	sar ecx, 31
	andn r13d, ecx, eax
.L1c8a37:
	lea r14, [rbp - 120]
	lea r12, [rbp - 368]
.L1c8a42:
	cmp r13d, ebx
	je .L1c8acf
	mov edi, dword ptr [rbp - 44]
	mov esi, ebx
	mov rdx, r14
	mov rcx, r12
	call get_page_row
	test eax, eax
	je .L1c8ac8
	mov rdi, r14
	call is_option_selectable
	test eax, eax
	je .L1c8ac8
	mov rdi, qword ptr [rbp - 112]
	call translate_text
	test rax, rax
	je .L1c8ab6
	movzx ecx, byte ptr [rax]
	test ecx, ecx
	je .L1c8aba
	cmp ecx, 46
	jne .L1c8a97
	cmp byte ptr [rax + 1], 46
	jne .L1c8a97
	cmp byte ptr [rax + 2], 46
	jne .L1c8a97
	cmp byte ptr [rax + 3], 0
	je .L1c8aba
.L1c8a97:
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rax
	call contains_text_ignore_case
	test eax, eax
	je .L1c8ac8
	mov esi, dword ptr [rbp - 44]
	mov rdi, r15
	mov edx, ebx
	call add_search_result
	jmp .L1c8ac8
.L1c8ab6:
	xor eax, eax
	jmp .L1c8ac1
.L1c8aba:
	xor eax, eax
	test cl, cl
	setne al
.L1c8ac1:
	or dword ptr [r15 + 1516], eax
.L1c8ac8:
	inc ebx
	jmp .L1c8a42
.L1c8acf:
	mov eax, dword ptr [r15 + 1504]
	mov dword ptr [r15 + 1508], eax
	and word ptr [r15], 0
	mov byte ptr [rbp - 624], 0
	push 1
	pop rcx
	xor edx, edx
	lea r13, [rbp - 120]
	lea r12, [rbp - 368]
.L1c8af9:
	movsxd rax, ecx
	cmp rdx, rax
	jge .L1c8cf1
	movzx eax, byte ptr [rbp + rdx - 624]
	mov dword ptr [rbp - 48], ecx
	mov qword ptr [rbp - 72], rdx
	movzx r14d, ax
	mov dword ptr [rbp - 60], eax
	mov edi, r14d
	call get_page_row_count
	mov ecx, eax
	xor ebx, ebx
	sar ecx, 31
	andn eax, ecx, eax
	mov dword ptr [rbp - 64], eax
.L1c8b32:
	cmp ebx, dword ptr [rbp - 64]
	je .L1c8ce2
	mov edi, r14d
	mov esi, ebx
	mov rdx, r13
	mov rcx, r12
	call get_page_row
	test eax, eax
	je .L1c8c85
	mov rdi, r13
	call is_option_selectable
	test eax, eax
	je .L1c8c85
	mov r12b, byte ptr [rbp - 120]
	mov al, byte ptr [rbp - 119]
	cmp r12b, 1
	sete cl
	cmp al, -65
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1c8bdc
	movzx ecx, al
	lea rsi, [rip + pointer_2381d0]
	imul rdx, rcx, 24
	cmp qword ptr [rdx + rsi], 0
	jne .L1c8ba2
	lea edx, [rcx - 52]
	cmp edx, 2
	jb .L1c8ba2
	cmp ecx, 224
	jne .L1c8bdc
.L1c8ba2:
	cmp qword ptr [rbp - 56], 0
	je .L1c8c1c
.L1c8ba9:
	cmp word ptr [r15 + 2*rcx], 0
	jns .L1c8bdc
	mov edx, dword ptr [rbp - 48]
	cmp edx, 255
	jg .L1c8bdc
	mov esi, dword ptr [rbp - 60]
	mov word ptr [r15 + 2*rcx], si
	mov word ptr [r15 + 2*rcx + 512], bx
	movsxd rcx, edx
	inc edx
	mov dword ptr [rbp - 48], edx
	mov byte ptr [rbp + rcx - 624], al
.L1c8bdc:
	cmp qword ptr [rbp - 56], 0
	je .L1c8c37
	cmp dword ptr [rbp - 44], r14d
	je .L1c8c7e
	mov rdi, qword ptr [rbp - 112]
	call translate_text
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rax
	call contains_text_ignore_case
	lea r12, [rbp - 368]
	test eax, eax
	je .L1c8c85
.L1c8c0d:
	mov rdi, r15
	mov esi, r14d
	mov edx, ebx
	call add_search_result
	jmp .L1c8c85
.L1c8c1c:
	cmp ecx, 61
	ja .L1c8ba9
	mov edx, ecx
	movabs rsi, 2310346608841064450
	bt rsi, rdx
	jae .L1c8ba9
.L1c8c37:
	mov rdi, r13
	call is_setting_value_on
	test eax, eax
	je .L1c8c7e
	mov rax, qword ptr [rbp - 104]
	cmp dword ptr [rax], 0
	je .L1c8c7e
	cmp r12b, 4
	jne .L1c8c58
	cmp byte ptr [rbp - 118], 0
	jne .L1c8c7e
.L1c8c58:
	mov ecx, dword ptr [r15 + 2600]
	mov edx, ecx
	sar edx, 31
	andn ecx, edx, ecx
	xor edx, edx
.L1c8c6b:
	cmp rcx, rdx
	je .L1c8c8c
	cmp qword ptr [r15 + 8*rdx + 1640], rax
	lea rdx, [rdx + 1]
	jne .L1c8c6b
.L1c8c7e:
	lea r12, [rbp - 368]
.L1c8c85:
	inc ebx
	jmp .L1c8b32
.L1c8c8c:
	xor r12d, r12d
.L1c8c8f:
	movsxd rax, dword ptr [r15 + 1504]
	cmp r12, rax
	jge .L1c8cd6
	movzx edi, byte ptr [r15 + 4*r12 + 1024]
	movzx esi, word ptr [r15 + 4*r12 + 1026]
	lea rdx, [rbp - 168]
	lea rcx, [rbp - 816]
	call get_page_row
	test eax, eax
	je .L1c8cd1
	mov rax, qword ptr [rbp - 152]
	cmp rax, qword ptr [rbp - 104]
	je .L1c8c7e
.L1c8cd1:
	inc r12
	jmp .L1c8c8f
.L1c8cd6:
	lea r12, [rbp - 368]
	jmp .L1c8c0d
.L1c8ce2:
	mov rdx, qword ptr [rbp - 72]
	mov ecx, dword ptr [rbp - 48]
	inc rdx
	jmp .L1c8af9
.L1c8cf1:
	call get_thread_text_buffer
	and dword ptr [rax], 0
	add rsp, 776
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_menu_search_results, . - build_menu_search_results
.endif

// Checks whether one text contains another, ignoring letter case.
.ifndef FROM_C_contains_text_ignore_case
	.section .text.contains_text_ignore_case,"ax",@progbits
	.globl contains_text_ignore_case
	.type contains_text_ignore_case,@function
contains_text_ignore_case:
	test rdi, rdi
	sete dl
	test rsi, rsi
	sete cl
	xor eax, eax
	or cl, dl
	jne .L1c8d90
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp byte ptr [rsi], 0
	mov r14, rsi
	je .L1c8d82
	mov r15, rdi
.L1c8d44:
	xor eax, eax
	cmp byte ptr [r15], 0
	je .L1c8d82
	xor r13d, r13d
.L1c8d4f:
	mov bl, byte ptr [r14 + r13]
	test bl, bl
	je .L1c8d7f
	mov al, byte ptr [r15 + r13]
	test al, al
	je .L1c8d7a
	movsx edi, al
	call to_lower_char
	movsx edi, bl
	mov r12d, eax
	call to_lower_char
	inc r13
	cmp r12b, al
	je .L1c8d4f
.L1c8d7a:
	inc r15
	jmp .L1c8d44
.L1c8d7f:
	push 1
	pop rax
.L1c8d82:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1c8d90:
	ret
	.size contains_text_ignore_case, . - contains_text_ignore_case
.endif

// Stores a page and row pair in the result list, or counts overflow past 120.
.ifndef FROM_C_add_search_result
	.section .text.add_search_result,"ax",@progbits
	.globl add_search_result
	.type add_search_result,@function
add_search_result:
	movsxd rax, dword ptr [rdi + 1504]
	cmp rax, 119
	jg .L1c8db8
	lea ecx, [rax + 1]
	mov byte ptr [rdi + 4*rax + 1024], sil
	mov dword ptr [rdi + 1504], ecx
	mov word ptr [rdi + 4*rax + 1026], dx
	ret
.L1c8db8:
	inc dword ptr [rdi + 1512]
	ret
	.size add_search_result, . - add_search_result
.endif

// Unsure: does a staged build of sorted index tables for a long list, using binary search.
.ifndef FROM_C_advance_page_index_build
	.section .text.advance_page_index_build,"ax",@progbits
	.globl advance_page_index_build
	.type advance_page_index_build,@function
advance_page_index_build:
	mov eax, dword ptr [rip + item_index_build_state]
	cmp eax, 1
	jne .L1c9600
	mov eax, dword ptr [rip + page_index_build_cursor]
	cmp eax, dword ptr [rip + open_submenu_index]
	jne .L1c9600
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r8d, 8660
	add r8, qword ptr [rip + game_data_table_base]
	mov eax, dword ptr [rip + selected_item_category]
	mov ecx, dword ptr [rip + page_index_build_limit]
	xor r9d, r9d
	mov esi, 614
	mov dword ptr [rbp - 56], eax
	push 2
	pop rdi
.L1c91dc:
	cmp r9d, esi
	jge .L1c91ff
	lea eax, [r9 + rsi]
	cdq
	idiv edi
	cdqe
	cmp dword ptr [r8 + 4*rax], ecx
	lea edx, [rax + 1]
	cmovbe eax, esi
	cmova edx, r9d
	mov esi, eax
	mov r9d, edx
	jmp .L1c91dc
.L1c91ff:
	mov ebx, dword ptr [rip + page_index_build_position]
	lea edx, [r9 - 1]
	mov qword ptr [rbp - 72], 0
	push 1
	pop rax
	lea rsi, [rip + page_index_build_step]
	xor edi, edi
	mov dword ptr [rbp - 60], eax
	mov qword ptr [rbp - 88], r8
	mov qword ptr [rbp - 80], r9
.L1c9228:
	test r9d, r9d
	jle .L1c938c
	cmp rdx, 613
	ja .L1c938c
	cmp rdi, 63
	ja .L1c938c
	mov r12d, dword ptr [rip + page_index_build_limit]
	mov r14d, dword ptr [rip + page_index_build_step]
	cmp r12d, r14d
	jae .L1c938c
	lea rax, [r8 + 4*rdx + 4]
	mov ecx, dword ptr [rax - 4]
	cmp ecx, r12d
	cmova r12d, ecx
	cmp rdx, 613
	cmovae rax, rsi
	cmp ecx, r14d
	jae .L1c938c
	mov rcx, qword ptr [rip + page_index_built_bits]
	bt rcx, rdi
	jb .L1c9381
	mov eax, dword ptr [rax]
	mov qword ptr [rbp - 48], rdi
	mov qword ptr [rbp - 96], rdx
	cmp eax, r14d
	cmovb r14d, eax
	push 12
	pop rdi
	mov esi, r12d
	lea rdx, [rbp - 64]
	call get_data_table_record
	test rax, rax
	je .L1c9350
	push 1
	pop rax
	mov rcx, qword ptr [rbp - 48]
	shlx rax, rax, rcx
	mov qword ptr [rbp - 104], rax
.L1c92cc:
	cmp r12d, r14d
	jae .L1c9343
	cmp ebx, 2559
	ja .L1c9343
	push 12
	pop rdi
	mov esi, r12d
	lea rdx, [rbp - 64]
	call get_data_table_record
	test rax, rax
	je .L1c9343
	mov r13d, dword ptr [rax]
	mov r15d, dword ptr [rax + 4]
	mov edi, GAME_E95FB08
	mov eax, GAME_CODE_82DEB0
	mov esi, r13d
	call rax
	test rax, rax
	jne .L1c933e
	mov ecx, dword ptr [rbp - 56]
	mov eax, 526
	mov rdx, qword ptr [rip + model_entry_table]
	mov esi, ebx
	bextr eax, r15d, eax
	cmp ecx, 2
	cmove eax, ecx
	inc ebx
	mov rcx, rax
	shl rcx, 32
	or rcx, r13
	mov qword ptr [rdx + 8*rsi], rcx
	lea rdx, [rip + category_count_work_buffer]
	inc dword ptr [rdx + 4*rax]
.L1c933e:
	inc r12d
	jmp .L1c92cc
.L1c9343:
	mov rax, qword ptr [rbp - 104]
	or qword ptr [rip + page_index_built_bits], rax
	jmp .L1c936a
.L1c9350:
	xor eax, eax
	cmp dword ptr [rbp - 64], 1
	mov rcx, qword ptr [rbp - 72]
	mov dword ptr [rbp - 60], 0
	setne al
	or ecx, eax
	mov qword ptr [rbp - 72], rcx
.L1c936a:
	mov r8, qword ptr [rbp - 88]
	mov r9, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + page_index_build_step]
.L1c9381:
	inc rdx
	inc rdi
	jmp .L1c9228
.L1c938c:
	mov eax, dword ptr [rbp - 60]
	or eax, dword ptr [rbp - 72]
	mov dword ptr [rip + page_index_build_position], ebx
	je .L1c95f2
	mov r12, qword ptr [rip + model_entry_table]
	mov eax, ebx
	xor r14d, r14d
	sar eax, 31
	andn r13d, eax, ebx
.L1c93b2:
	cmp r13, r14
	je .L1c9412
	mov r15d, dword ptr [r12 + 8*r14]
	mov edi, r15d
	call find_model_group_record
	test rax, rax
	lea rdx, [rip + menu_search_data_26c2a0]
	setne cl
	cmp rax, rdx
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L1c93ef
	lea rcx, [rip + data_26bd60]
	sub rax, rcx
	shr rax, 5
	inc eax
	jmp .L1c9402
.L1c93ef:
	mov edi, r15d
	lea rsi, [rbp - 108]
	call find_item_name_hash
	mov r12, qword ptr [rip + model_entry_table]
.L1c9402:
	mov rcx, qword ptr [rip + long_303208]
	mov dword ptr [rcx + 4*r14], eax
	inc r14
	jmp .L1c93b2
.L1c9412:
	mov rsi, qword ptr [rip + long_303208]
	movsxd rax, ebx
	mov qword ptr [rbp - 56], rax
.L1c9420:
	mov eax, ebx
	mov ecx, ebx
	cdq
	push 2
	pop rdi
	idiv edi
	inc ecx
	cmp ecx, 3
	jb .L1c94d5
	mov ebx, eax
	cdqe
	xor ecx, ecx
.L1c943b:
	cmp rax, qword ptr [rbp - 56]
	jge .L1c9420
	mov rdx, qword ptr [r12 + 8*rax]
	mov r8d, dword ptr [rsi + 4*rax]
	mov r10d, ecx
	mov r9, rdx
	shr r9, 32
.L1c9453:
	lea r11d, [rbx + r10]
	cmp r11d, ebx
	jl .L1c94c0
	mov r15d, r10d
	mov r14, qword ptr [r12 + 8*r15]
	mov r15d, dword ptr [rsi + 4*r15]
	mov r13, r14
	shr r13, 32
	cmp r9d, r13d
	jne .L1c94a4
	test r8d, r8d
	sete r13b
	test r15d, r15d
	setne dil
	cmp r13b, dil
	je .L1c94ab
	xor edi, edi
	cmp edx, r14d
	setb dil
	xor r13d, r13d
	cmp r8d, r15d
	setb r13b
	cmovne edi, r13d
	test dil, dil
	je .L1c94c0
	jmp .L1c94b0
.L1c94a4:
	cmp r9d, r13d
	jae .L1c94c0
	jmp .L1c94b0
.L1c94ab:
	test r15d, r15d
	jne .L1c94c0
.L1c94b0:
	movsxd rdi, r11d
	sub r10d, ebx
	mov qword ptr [r12 + 8*rdi], r14
	mov dword ptr [rsi + 4*rdi], r15d
	jmp .L1c9453
.L1c94c0:
	movsxd rdi, r11d
	inc rax
	inc ecx
	mov qword ptr [r12 + 8*rdi], rdx
	mov dword ptr [rsi + 4*rdi], r8d
	jmp .L1c943b
.L1c94d5:
	mov eax, dword ptr [rip + category_count_work_buffer]
	and dword ptr [rip + category_model_starts], 0
	mov rcx, qword ptr [rip + item_group_start_offsets]
	mov rdx, qword ptr [rip + long_2e1580]
	xor r9d, r9d
	xor edi, edi
	mov dword ptr [rip + menu_search_int_2e10dc], eax
	add eax, dword ptr [rip + menu_search_data_2e15b4]
	mov qword ptr [rbp - 56], rcx
	mov dword ptr [rip + menu_search_int_2e10e0], eax
	mov rax, qword ptr [rip + item_group_sizes]
.L1c9512:
	cmp rdi, 3
	je .L1c95dc
	lea rcx, [rip + name_sort_bucket_starts]
	lea r8, [rip + category_model_starts]
	mov qword ptr [rbp - 48], rdi
	mov r15d, r9d
	mov dword ptr [rcx + 4*rdi], r9d
	mov ebx, dword ptr [r8 + 4*rdi]
	lea rcx, [rip + category_count_work_buffer]
	movsxd r14, dword ptr [rcx + 4*rdi]
	xor edi, edi
	movsxd r12, ebx
	add r14, r12
	lea r13, [rsi + 4*r12]
.L1c9550:
	lea r8, [r12 + rdi]
	cmp r8, r14
	jge .L1c95b9
	movsxd r8, r15d
	test rdi, rdi
	je .L1c9580
	mov r10d, dword ptr [r13 + 4*rdi]
	cmp r10d, dword ptr [r13 + 4*rdi - 4]
	setne r11b
	cmp r15d, 1024
	setl cl
	test r11b, cl
	jne .L1c958d
	jmp .L1c95a9
.L1c9580:
	cmp r15d, 1023
	jg .L1c95a9
	mov r10d, dword ptr [rsi + 4*r12]
.L1c958d:
	mov r11, qword ptr [rbp - 56]
	lea ecx, [rbx + rdi]
	inc r15d
	mov word ptr [r11 + 2*r8], cx
	mov word ptr [rax + 2*r8], 1
	mov dword ptr [rdx + 4*r8], r10d
	jmp .L1c95b4
.L1c95a9:
	cmp r15d, r9d
	jle .L1c95b4
	inc word ptr [rax + 2*r8 - 2]
.L1c95b4:
	inc rdi
	jmp .L1c9550
.L1c95b9:
	mov r8, qword ptr [rbp - 48]
	mov edi, r15d
	lea rcx, [rip + name_sort_bucket_counts]
	sub edi, r9d
	mov r9d, r15d
	mov dword ptr [rcx + 4*r8], edi
	mov rdi, r8
	inc rdi
	jmp .L1c9512
.L1c95dc:
	mov dword ptr [rip + item_index_build_state], 2
	mov eax, dword ptr [rip + item_index_version]
	mov dword ptr [rip + item_index_built_version], eax
.L1c95f2:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1c9600:
	ret
	.size advance_page_index_build, . - advance_page_index_build
.endif

// Reads a row's label and says whether it is usable and selectable.
.ifndef FROM_C_get_row_label_state
	.section .text.get_row_label_state,"ax",@progbits
	.globl get_row_label_state
	.type get_row_label_state,@function
get_row_label_state:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov rbx, rdx
	lea rcx, [rip + menu_search_data_303240]
	lea rdx, [rbp - 56]
	call get_menu_row
	test eax, eax
	je .L1cd5c4
	mov rdi, qword ptr [rbp - 48]
	call translate_text
	mov rcx, rax
	mov qword ptr [rbx], rax
	push 1
	pop rax
	test rcx, rcx
	je .L1cd5c6
	movzx edx, byte ptr [rcx]
	test edx, edx
	je .L1cd5c6
	cmp edx, 46
	jne .L1cd5b0
	cmp byte ptr [rcx + 1], 46
	jne .L1cd5b0
	cmp byte ptr [rcx + 2], 46
	jne .L1cd5b0
	cmp byte ptr [rcx + 3], 0
	je .L1cd5c6
.L1cd5b0:
	lea rdi, [rbp - 56]
	call is_option_selectable
	cmp eax, 1
	push 3
	pop rax
	sbb eax, 0
	jmp .L1cd5c6
.L1cd5c4:
	xor eax, eax
.L1cd5c6:
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size get_row_label_state, . - get_row_label_state
.endif

// Opens the page and row of a chosen search result and rebuilds the history.
.ifndef FROM_C_jump_to_search_result
	.section .text.jump_to_search_result,"ax",@progbits
	.globl jump_to_search_result
	.type jump_to_search_result,@function
jump_to_search_result:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	mov eax, edi
	mov rdi, qword ptr [rip + menu_search_data]
	cmp eax, dword ptr [rdi + 1504]
	jae .L1cd7c7
	mov ecx, eax
	movzx ebx, byte ptr [rdi + 4*rcx + 1024]
	movzx r14d, word ptr [rdi + 4*rcx + 1026]
	cmp eax, dword ptr [rdi + 1508]
	jge .L1cd712
	mov dword ptr [rbp - 44], r14d
	mov dword ptr [rbp - 48], ebx
	call restore_saved_menu_position
.L1cd68a:
	mov ebx, dword ptr [rbp - 48]
	mov edi, ebx
	call get_page_row_count
	mov r14d, dword ptr [rbp - 44]
	mov esi, r14d
	cmp eax, r14d
	jg .L1cd6af
	push -1
	pop rsi
	push 1
	pop rdx
	mov edi, ebx
	call step_to_selectable_row
	mov esi, eax
.L1cd6af:
	mov edi, ebx
	call set_page_selection_keep_scroll
	inc dword ptr [rip + game_native_call_count]
	push 3
	pop rdi
	call play_ui_sound
	lea rdi, [rip + aSearchGoPDRD]
	mov esi, ebx
	mov edx, r14d
	xor eax, eax
	call write_log_line
	mov esi, dword ptr [rip + selected_menu_row]
	lea rdx, [rbp - 96]
	lea rcx, [rbp - 352]
	mov edi, ebx
	call get_menu_row
	test eax, eax
	je .L1cd7c7
	cmp byte ptr [rbp - 96], 1
	jne .L1cd7c7
	movzx edi, byte ptr [rbp - 95]
	mov esi, dword ptr [rbp - 92]
	call open_menu_page
	jmp .L1cd7c7
.L1cd712:
	lea rdx, [rbp - 160]
	mov esi, ebx
	call build_parent_index_path
	test eax, eax
	je .L1cd7c7
	and dword ptr [rip + menu_tab_depth], 0
	mov dword ptr [rbp - 48], ebx
	movsxd rbx, eax
	mov dword ptr [rbp - 44], r14d
	mov dword ptr [rip + menu_page_number], 4294967295
	push 1
	pop r15
	lea r12, [rbp - 352]
.L1cd74e:
	cmp r15, rbx
	jge .L1cd68a
	mov rax, qword ptr [rip + menu_search_data]
	movsxd r13, dword ptr [rbp + 4*r15 - 160]
	mov r14d, dword ptr [rbp + 4*r15 - 164]
	movzx esi, word ptr [rax + 2*r13 + 512]
	mov edi, r14d
	call set_page_selection_keep_scroll
	mov rax, qword ptr [rip + menu_search_data]
	mov edi, r14d
	lea rdx, [rbp - 96]
	mov rcx, r12
	movzx esi, word ptr [rax + 2*r13 + 512]
	call get_menu_row
	test eax, eax
	je .L1cd7c1
	cmp byte ptr [rbp - 96], 1
	jne .L1cd7c1
	movzx eax, byte ptr [rbp - 95]
	cmp r13d, eax
	jne .L1cd7c1
	mov esi, dword ptr [rbp - 92]
	mov edi, r13d
	call open_menu_page
	inc r15
	jmp .L1cd74e
.L1cd7c1:
	inc dword ptr [rip + game_native_call_count]
.L1cd7c7:
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size jump_to_search_result, . - jump_to_search_result
.endif

// Says whether a label is neither empty nor a lone dot or three dots.
.ifndef FROM_C_is_real_label
	.section .text.is_real_label,"ax",@progbits
	.globl is_real_label
	.type is_real_label,@function
is_real_label:
	test rdi, rdi
	je .L1fe1c9
	movzx eax, byte ptr [rdi]
	test eax, eax
	je .L1fe1cf
	cmp eax, 46
	jne .L1fe1cc
	push 1
	pop rax
	cmp byte ptr [rdi + 1], 46
	jne .L1fe1cf
	cmp byte ptr [rdi + 2], 46
	jne .L1fe1cf
	xor eax, eax
	cmp byte ptr [rdi + 3], 0
	setne al
	ret
.L1fe1c9:
	xor eax, eax
	ret
.L1fe1cc:
	push 1
	pop rax
.L1fe1cf:
	ret
	.size is_real_label, . - is_real_label
.endif
