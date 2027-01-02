// The exact code of menu/files.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Reads one row of a data list and builds its label.
.ifndef FROM_C_read_list_entry_row
	.section .text.read_list_entry_row,"ax",@progbits
	.globl read_list_entry_row
	.type read_list_entry_row,@function
read_list_entry_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rdx
	mov r14, rsi
	mov r15d, edi
	push 15
	pop rdi
	lea rdx, [rbp - 44]
	mov esi, r15d
	call get_data_table_record
	mov r12, rax
	xor ebx, ebx
	test r13, r13
	je .Leaa12
	test r12, r12
	je .Leaa16
	lea rsi, [r12 + 12]
	jmp .Leaa21
.Leaa12:
	xor eax, eax
	jmp .Leaa29
.Leaa16:
	mov edi, dword ptr [rbp - 44]
	call get_data_status_text
	mov rsi, rax
.Leaa21:
	mov rdi, r13
	call copy_label_text
.Leaa29:
	test r12, r12
	je .Leaa90
	mov ecx, dword ptr [r12 + 8]
	mov dword ptr [r14 + 8], ecx
	mov rcx, qword ptr [r12]
	mov qword ptr [r14], rcx
	mov ecx, dword ptr [r14]
	mov edx, ecx
	shr edx, 16
	cmp edx, r15d
	jne .Leaa90
	cmp ecx, dword ptr [r12]
	jne .Leaa90
	test rax, rax
	sete dl
	cmp cx, 327
	setne cl
	push 1
	pop rbx
	or cl, dl
	jne .Leaa90
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	call append_string
	mov esi, dword ptr [r14 + 8]
	mov rdi, rax
	call append_number
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	call append_string
.Leaa90:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_list_entry_row, . - read_list_entry_row
.endif

// Returns a record of a data file table, loading it through a cache.
.ifndef FROM_C_get_data_table_record
	.section .text.get_data_table_record,"ax",@progbits
	.globl get_data_table_record
	.type get_data_table_record,@function
get_data_table_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r14d, edi
	lea rax, [rip + data_268180]
	mov r15, rdx
	mov dword ptr [rbp - 60], esi
	mov ebx, edi
	imul r13, r14, 10
	movzx r12d, word ptr [r13 + rax + 4]
	shl r12d, 2
	add r12, qword ptr [rip + game_data_table_base]
	call is_data_unavailable
	test eax, eax
	je .Leaafd
	mov dword ptr [r15], 3
.Leaae9:
	xor ecx, ecx
.Leaaeb:
	mov rax, rcx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Leaafd:
	mov qword ptr [rbp - 88], r14
	mov r14d, dword ptr [rbp - 60]
	lea eax, [rbx + 1]
	imul ecx, ebx, 37
	lea rdi, [rip + data_268180]
	shl rax, 32
	mov r9d, r14d
	or r9, rax
	mov eax, r14d
	shr eax, 8
	xor eax, r14d
	xor eax, ecx
	lea rcx, [rip + files_data_2deba0]
	movzx r10d, al
	mov rcx, qword ptr [rcx + 8*r10]
	mov rax, rcx
	shr rax, 22
	cmp rax, r9
	jne .Leab55
	and dword ptr [r15], 0
	and ecx, 4194303
	add rcx, qword ptr [rip + data_table_memory]
	jmp .Leaaeb
.Leab55:
	add rdi, r13
	mov qword ptr [rbp - 48], rbx
	xor ebx, ebx
	mov r11, r12
	movzx r8d, word ptr [rdi + 2]
	push 2
	pop rcx
	mov r12, r15
	mov r15, qword ptr [rbp - 88]
	mov esi, r8d
	mov r13, r11
.Leab76:
	cmp ebx, esi
	jge .Leab96
	lea eax, [rbx + rsi]
	cdq
	idiv ecx
	cdqe
	cmp dword ptr [r13 + 4*rax], r14d
	lea edx, [rax + 1]
	cmovbe eax, esi
	cmova edx, ebx
	mov esi, eax
	mov ebx, edx
	jmp .Leab76
.Leab96:
	mov dword ptr [r12], 2
	test ebx, ebx
	je .Leaae9
	mov rax, qword ptr [rip + data_table_memory]
	lea edx, [rbx - 1]
	mov qword ptr [rbp - 96], rdi
	mov dword ptr [rbp - 56], r8d
	mov qword ptr [rbp - 112], r9
	mov qword ptr [rbp - 104], r10
	test rax, rax
	je .Leaca2
	lea rcx, [rip + cached_record_sizes]
	cmp edx, dword ptr [rcx + 4*r15]
	jae .Leaca2
	movzx ecx, word ptr [rdi]
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 72], rcx
	lea ecx, [rbx + rcx - 2]
	shl rcx, 9
	add rax, rcx
.Leabf3:
	movzx r8d, word ptr [rax]
	lea rcx, [rax + 2]
	lea rdi, [rax + 511]
	push 1
	pop rsi
	shlx rsi, rsi, r15
	movsxd r9, edx
	xor r10d, r10d
.Leac10:
	cmp r10d, r8d
	jae .Lead64
	test rcx, rcx
	je .Lead64
	cmp rcx, rdi
	jae .Lead64
	test esi, 497788
	je .Leac3d
	mov r11d, dword ptr [r13 + 4*r9]
	add r11d, r10d
	jmp .Leac40
.Leac3d:
	mov r11d, dword ptr [rcx]
.Leac40:
	cmp r11d, r14d
	je .Leae3f
	ja .Lead64
	mov r15, qword ptr [rbp - 96]
	mov rdx, r12
	xor r12d, r12d
	movzx r11d, byte ptr [r15 + 6]
	movzx r15d, byte ptr [r15 + 7]
	add rcx, r11
	mov r11, rcx
.Leac69:
	cmp r12d, r15d
	jae .Leac8b
	cmp r11, rdi
	jae .Leac8b
.Leac73:
	cmp r11, rdi
	jae .Leac83
	cmp byte ptr [r11], 0
	je .Leac83
	inc r11
	jmp .Leac73
.Leac83:
	inc r12d
	inc r11
	jmp .Leac69
.Leac8b:
	cmp r11, rdi
	mov ecx, 0
	mov r12, rdx
	cmovbe rcx, r11
	inc r10d
	jmp .Leac10
.Leaca2:
	mov dword ptr [rbp - 52], edx
	mov qword ptr [rbp - 80], r12
	call get_thread_text_buffer
	cmp dword ptr [rax], 0
	jne .Leacbd
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rip + data_table_last_status], eax
.Leacbd:
	cmp dword ptr [rip + data_load_status], 0
	mov rax, qword ptr [rbp - 96]
	je .Leae9e
	movzx esi, word ptr [rax]
	lea rax, [rip + files_data_2df42f]
	mov r12d, 512
	xor r15d, r15d
	lea rcx, [rip + cached_record_keys]
	mov edi, esi
	add edi, ebx
	or edi, 16777216
.Leacf2:
	cmp r15, 96
	je .Leadf2
	mov edx, dword ptr [r15 + rcx]
	inc rax
	add r15, 4
	add r12, -512
	cmp edx, edi
	jne .Leacf2
	mov al, byte ptr [rax]
	cmp al, 2
	jne .Leae9e
	mov qword ptr [rbp - 72], rsi
	call get_thread_text_buffer
	cmp dword ptr [rax], 0
	jne .Lead3c
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rcx, [rip + cached_record_last_used]
	mov dword ptr [r15 + rcx - 4], eax
.Lead3c:
	mov rax, qword ptr [rip + data_request_buffer]
	test rax, rax
	je .Leae9e
	sub rax, r12
	mov r12, qword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 88]
	mov edx, dword ptr [rbp - 52]
	mov cl, 1
	mov dword ptr [rbp - 48], ecx
	jmp .Leabf3
.Lead64:
	cmp byte ptr [rbp - 48], 0
	je .Leaae9
	sub rax, qword ptr [rip + data_request_buffer]
	mov ecx, 512
	lea rdi, [rip + cached_record_keys]
	cqo
	idiv rcx
	mov rcx, rax
	movzx eax, word ptr [rbp - 72]
	movsxd rdx, ecx
	mov ecx, dword ptr [rdi + 4*rdx]
	add eax, ebx
	or eax, 16777216
	cmp ecx, eax
	jne .Leae77
	lea rcx, [rip + cached_record_states]
	mov cl, byte ptr [rdx + rcx]
	cmp cl, 2
	jne .Leae77
	xor ecx, ecx
	test esi, 497788
	je .Leaaeb
	cmp ebx, dword ptr [rbp - 56]
	jge .Leaaeb
	xor ecx, ecx
	lock
	cmpxchg dword ptr [rdi + 4*rdx], ecx
	mov dword ptr [r12], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + last_data_request_frame], eax
	inc dword ptr [rip + data_request_count]
	jmp .Leaaeb
.Leadf2:
	mov ebx, edi
	call get_thread_text_buffer
	cmp dword ptr [rax], 0
	jne .Leae9e
	mov eax, dword ptr [rip + menu_frame_counter]
	mov r8d, ebx
	mov dword ptr [rip + last_data_request_frame], eax
	mov eax, dword ptr [rip + data_cache_next_slot]
	cmp eax, 16
	push 16
	pop rcx
	cmovb ecx, eax
	xor esi, esi
	lea rdx, [rip + data_request_slot_queue]
	shl ecx, 2
.Leae2c:
	cmp rcx, rsi
	je .Leae8d
	mov edi, dword ptr [rsi + rdx]
	add rsi, 4
	cmp edi, r8d
	jne .Leae2c
	jmp .Leae9e
.Leae3f:
	and dword ptr [r12], 0
	cmp byte ptr [rbp - 48], 0
	lea rsi, [rip + files_data_2deba0]
	jne .Leaaeb
	mov rdx, qword ptr [rbp - 112]
	mov rax, rcx
	sub rax, qword ptr [rip + data_table_memory]
	shl rdx, 22
	or rax, rdx
	mov rdx, qword ptr [rbp - 104]
	mov qword ptr [rsi + 8*rdx], rax
	jmp .Leaaeb
.Leae77:
	mov dword ptr [r12], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + last_data_request_frame], eax
	jmp .Leaea8
.Leae8d:
	cmp eax, 15
	ja .Leae9e
	mov dword ptr [rdx + 4*rax], r8d
	inc eax
	mov dword ptr [rip + data_cache_next_slot], eax
.Leae9e:
	mov rax, qword ptr [rbp - 80]
	mov dword ptr [rax], 1
.Leaea8:
	inc dword ptr [rip + data_request_count]
	jmp .Leaae9
	.size get_data_table_record, . - get_data_table_record
.endif

// Returns why list data cannot be shown.
.ifndef FROM_C_get_data_status_text
	.section .text.get_data_status_text,"ax",@progbits
	.globl get_data_status_text
	.type get_data_status_text,@function
get_data_status_text:
	cmp edi, 3
	jne .Leaf04
	push rbp
	mov rbp, rsp
	call get_data_shared_block
	test rax, rax
	pop rbp
	je .Leaf1a
	cmp dword ptr [rip + data_load_status], 0
	js .Leaf26
	cmp dword ptr [rip + has_data_argument_error], 0
	je .Leaf32
	lea rdi, [rip + aNeedsLoaderUpd]
	jmp translate_text
.Leaf04:
	cmp edi, 1
	lea rcx, [rip + data_25fea9]
	lea rax, [rip + data_25e0d0]
	cmove rax, rcx
	ret
.Leaf1a:
	lea rdi, [rip + aDataNotAvailab]
	jmp translate_text
.Leaf26:
	lea rdi, [rip + aDataFileDiffer]
	jmp translate_text
.Leaf32:
	lea rdi, [rip + aDataReadErrorS]
	jmp translate_text
	.size get_data_status_text, . - get_data_status_text
.endif

// Tells whether the data file cannot be used.
.ifndef FROM_C_is_data_unavailable
	.section .text.is_data_unavailable,"ax",@progbits
	.globl is_data_unavailable
	.type is_data_unavailable,@function
is_data_unavailable:
	push rbp
	mov rbp, rsp
	call get_data_shared_block
	test rax, rax
	sete al
	cmp dword ptr [rip + data_load_status], 0
	sets cl
	or cl, al
	cmp dword ptr [rip + data_load_failure_count], 3
	setge al
	or al, cl
	movzx eax, al
	pop rbp
	ret
	.size is_data_unavailable, . - is_data_unavailable
.endif

// Returns the loader's data block if its mark is right.
.ifndef FROM_C_get_data_shared_block
	.section .text.get_data_shared_block,"ax",@progbits
	.globl get_data_shared_block
	.type get_data_shared_block,@function
get_data_shared_block:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	xor eax, eax
	test rcx, rcx
	je .Leaff7
	add rcx, 64672
	je .Leaff7
	mov edx, dword ptr [rcx]
	xor eax, eax
	cmp edx, 827606088
	cmove rax, rcx
.Leaff7:
	ret
	.size get_data_shared_block, . - get_data_shared_block
.endif

// Opens a file and reads it into a buffer through kernel calls.
.ifndef FROM_C_read_file_into_buffer
	.section .text.read_file_into_buffer,"ax",@progbits
	.globl read_file_into_buffer
	.type read_file_into_buffer,@function
read_file_into_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	lea r12, [rip + file_open_function]
	push -1
	pop rbx
	cmp qword ptr [r12], 0
	je .Lfed32
	cmp qword ptr [r12 + 16], 0
	je .Lfed32
	cmp qword ptr [r12 + 48], 0
	je .Lfed32
	mov rax, qword ptr [r12]
	mov r15d, edx
	mov r14, rsi
	xor esi, esi
	xor edx, edx
	call rax
	mov ebx, eax
	test eax, eax
	js .Lfed32
	mov rax, qword ptr [r12 + 48]
	mov edx, r15d
	mov edi, ebx
	mov rsi, r14
	call rax
	mov r14, rax
	mov rax, qword ptr [r12 + 16]
	mov edi, ebx
	call rax
	mov ebx, r14d
.Lfed32:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_file_into_buffer, . - read_file_into_buffer
.endif

// Writes data to a temporary file and renames it over the target.
.ifndef FROM_C_write_file_atomically
	.section .text.write_file_atomically,"ax",@progbits
	.globl write_file_atomically
	.type write_file_atomically,@function
write_file_atomically:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea r13, [rip + file_open_function]
	push -1
	pop r12
	cmp qword ptr [r13], 0
	je .Lff90f
	cmp qword ptr [r13 + 8], 0
	je .Lff90f
	cmp qword ptr [r13 + 16], 0
	je .Lff90f
	cmp qword ptr [r13 + 24], 0
	je .Lff90f
	cmp qword ptr [r13 + 32], 0
	je .Lff90f
	mov rbx, rdi
	lea r12, [rbp - 112]
	mov r14, rsi
	mov r15d, edx
	mov rdi, r12
	mov rsi, rbx
	call append_string
	lea rsi, [rip + aTmp]
	mov rdi, rax
	call append_string
	mov rax, qword ptr [r13 + 24]
	lea rdi, [rip + aDataLeonida]
	mov esi, 511
	call rax
	mov rax, qword ptr [r13 + 24]
	lea rdi, [rip + aDataLeonidaCon_0]
	mov esi, 511
	call rax
	mov rax, qword ptr [r13]
	mov rdi, r12
	mov esi, 1537
	mov edx, 438
	call rax
	mov r12d, eax
	test eax, eax
	js .Lff90f
	mov rax, qword ptr [r13 + 8]
	movsxd r15, r15d
	mov edi, r12d
	mov rsi, r14
	mov rdx, r15
	call rax
	mov r14, rax
	mov rax, qword ptr [r13 + 16]
	mov edi, r12d
	call rax
	cmp r14, r15
	jne .Lff904
	mov rax, qword ptr [r13 + 32]
	lea rdi, [rbp - 112]
	mov rsi, rbx
	call rax
	mov r12d, eax
	jmp .Lff90f
.Lff904:
	test r14, r14
	push -2
	pop r12
	cmovs r12d, r14d
.Lff90f:
	mov eax, r12d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_file_atomically, . - write_file_atomically
.endif

// Returns a named block of the data file, requesting it if not loaded.
.ifndef FROM_C_get_data_file_entry
	.section .text.get_data_file_entry,"ax",@progbits
	.globl get_data_file_entry
	.type get_data_file_entry,@function
get_data_file_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdx
	mov r14d, esi
	call find_data_entry_index
	and dword ptr [rbx], 0
	cmp eax, -1
	je .L14e379
	test eax, eax
	js .L14e36f
	mov edx, eax
	lea rcx, [rip + outfit_pack_block_states]
	mov al, byte ptr [rdx + rcx]
	cmp al, 2
	jne .L14e364
	mov rcx, qword ptr [rip + outfit_pack_data]
	shl rdx, 4
	lea rdi, [rcx + rdx + 16]
	test r14d, r14d
	je .L14e383
	mov eax, dword ptr [rdi + 12]
	test eax, eax
	je .L14e388
	cmp eax, r14d
	jne .L14e379
	mov esi, dword ptr [rdi + 8]
	jmp .L14e396
.L14e364:
	mov sil, 1
	xor eax, eax
	lock
	cmpxchg byte ptr [rdx + rcx], sil
.L14e36f:
	mov dword ptr [rip + has_data_file_been_requested], 1
.L14e379:
	xor ecx, ecx
.L14e37b:
	mov rax, rcx
	pop rbx
	pop r14
	pop rbp
	ret
.L14e383:
	mov eax, dword ptr [rdi + 8]
	jmp .L14e39d
.L14e388:
	mov esi, dword ptr [rdi + 8]
	xor edx, edx
	mov eax, esi
	div r14d
	test edx, edx
	jne .L14e379
.L14e396:
	mov eax, esi
	xor edx, edx
	div r14d
.L14e39d:
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rdi + 4]
	add rcx, rax
	jmp .L14e37b
	.size get_data_file_entry, . - get_data_file_entry
.endif

// Finds a name's hash in the data file directory.
.ifndef FROM_C_find_data_entry_index
	.section .text.find_data_entry_index,"ax",@progbits
	.globl find_data_entry_index
	.type find_data_entry_index,@function
find_data_entry_index:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + outfit_pack_data]
	call hash_string_fnv
	test rbx, rbx
	je .L14e3dc
	mov edx, dword ptr [rbx + 4]
	add rbx, 16
	xor esi, esi
	push -1
	pop rcx
.L14e3ca:
	cmp rdx, rsi
	je .L14e3e3
	cmp dword ptr [rbx], eax
	je .L14e3e1
	inc rsi
	add rbx, 16
	jmp .L14e3ca
.L14e3dc:
	push -2
	pop rcx
	jmp .L14e3e3
.L14e3e1:
	mov ecx, esi
.L14e3e3:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_data_entry_index, . - find_data_entry_index
.endif

// Returns the message explaining why the data file is not ready.
.ifndef FROM_C_get_data_file_status_text
	.section .text.get_data_file_status_text,"ax",@progbits
	.globl get_data_file_status_text
	.type get_data_file_status_text,@function
get_data_file_status_text:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call find_data_entry_index
	mov r14d, dword ptr [rip + data_file_error_code]
	mov ebx, eax
	call get_outfit_packs_block
	test rax, rax
	sete al
	test ebx, ebx
	sets cl
	test al, cl
	je .L15176e
	lea rdi, [rip + aDataNotAvailab]
.L151765:
	pop rbx
	pop r14
	pop rbp
	jmp translate_text
.L15176e:
	test r14d, r14d
	je .L1517af
	cmp r14d, -22
	je .L151794
	cmp r14d, -12
	je .L15179d
	cmp r14d, -8
	je .L1517c2
	cmp r14d, -60
	jne .L1517a6
	lea rdi, [rip + aHelperNotAnswe]
	jmp .L151765
.L151794:
	lea rdi, [rip + aNeedsLoaderUpd]
	jmp .L151765
.L15179d:
	lea rdi, [rip + aOutOfMemory_0]
	jmp .L151765
.L1517a6:
	lea rdi, [rip + aDataReadErrorS]
	jmp .L151765
.L1517af:
	test ebx, ebx
	js .L1517cb
	mov eax, ebx
	lea rcx, [rip + outfit_pack_block_states]
	cmp byte ptr [rax + rcx], 2
	jne .L1517d0
.L1517c2:
	lea rdi, [rip + aDataFileDiffer]
	jmp .L151765
.L1517cb:
	cmp ebx, -2
	jne .L1517c2
.L1517d0:
	lea rdi, [rip + aLoading]
	jmp .L151765
	.size get_data_file_status_text, . - get_data_file_status_text
.endif

// Returns the address of record N in a table of the data file.
.ifndef FROM_C_get_data_table_record_1517d9
	.section .text.get_data_table_record_1517d9,"ax",@progbits
	.globl get_data_table_record_1517d9
	.type get_data_table_record_1517d9,@function
get_data_table_record_1517d9:
	mov ecx, esi
	mov eax, edx
	movzx edx, word ptr [rdi + 8*rcx + 20]
	cmp eax, edx
	jae .L1517f9
	mov edx, dword ptr [rdi + 8*rcx + 16]
	movzx ecx, word ptr [rdi + 8*rcx + 22]
	imul eax, ecx
	add rdx, rdi
	add rax, rdx
	ret
.L1517f9:
	xor eax, eax
	ret
	.size get_data_table_record_1517d9, . - get_data_table_record_1517d9
.endif

// Returns a string of the data file by group and index.
.ifndef FROM_C_get_data_string
	.section .text.get_data_string,"ax",@progbits
	.globl get_data_string
	.type get_data_string,@function
get_data_string:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_data_table_record_1517d9
	test rax, rax
	je .L1541cf
	mov eax, dword ptr [rax]
	add rbx, rax
	jmp .L1541d6
.L1541cf:
	lea rbx, [rip + data_265828]
.L1541d6:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_data_string, . - get_data_string
.endif

// Queues a change to the favorites for saving, or says they are busy.
.ifndef FROM_C_queue_favorite_change
	.section .text.queue_favorite_change,"ax",@progbits
	.globl queue_favorite_change
	.type queue_favorite_change,@function
queue_favorite_change:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	xor ebx, ebx
	test rdx, rdx
	je .L158f6c
	cmp dword ptr [rip + are_favorites_loaded], 0
	je .L158f49
	mov r9, r8
	mov r8d, ecx
	push -1
	pop rcx
	xor eax, eax
	lock
	cmpxchg dword ptr [rip + int_2ed75c], ecx
	jne .L158f49
	lea rbx, [rbp - 48]
	mov rcx, rdx
	mov r14d, edi
	mov rdi, rbx
	shr rcx, 32
	call pack_favorite_entry
	vmovups ymm0, ymmword ptr [rbx]
	vmovups ymmword ptr [rip + block_2ed760], ymm0
	mov dword ptr [rip + int_2ed75c], r14d
	push 1
	pop rbx
	jmp .L158f73
.L158f49:
	cmp dword ptr [rip + are_favorites_loaded], 0
	lea rax, [rip + aFavoritesAreNo]
	lea rdi, [rip + aFavoritesAreBu]
	cmove rdi, rax
	call translate_text
	mov rdi, rax
	jmp .L158f6e
.L158f6c:
	xor edi, edi
.L158f6e:
	call show_refusal_message
.L158f73:
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size queue_favorite_change, . - queue_favorite_change
.endif

// Packs a favorite's hash, kind and name into a record.
.ifndef FROM_C_pack_favorite_entry
	.section .text.pack_favorite_entry,"ax",@progbits
	.globl pack_favorite_entry
	.type pack_favorite_entry,@function
pack_favorite_entry:
	mov r10d, esi
	and r8d, 16777215
	mov dword ptr [rdi], edx
	mov dword ptr [rdi + 4], ecx
	mov rax, rdi
	lea rcx, [rdi + 12]
	vxorps xmm0, xmm0, xmm0
	shl r10d, 28
	or r8d, r10d
	cmp esi, 6
	mov esi, 1350565888
	cmovne esi, r8d
	xor edx, edx
	mov dword ptr [rdi + 8], esi
	and dword ptr [rdi + 28], 0
	vmovups xmmword ptr [rdi + 12], xmm0
.L158fbc:
	test r9, r9
	je .L158fe0
	cmp rdx, 18
	ja .L158fe0
	mov sil, byte ptr [r9 + rdx]
	test sil, sil
	je .L158fe0
	mov byte ptr [rcx + rdx], sil
	inc rdx
	jmp .L158fbc
.L158fd9:
	cmp byte ptr [r9 + rsi], -65
	jg .L158fe9
.L158fe0:
	mov rsi, rdx
	sub rdx, 1
	jae .L158fd9
.L158fe9:
	mov byte ptr [rcx + rsi], 0
	ret
	.size pack_favorite_entry, . - pack_favorite_entry
.endif

// Queues a read or write of the garage file for the helper.
.ifndef FROM_C_request_garage_file_io
	.section .text.request_garage_file_io,"ax",@progbits
	.globl request_garage_file_io
	.type request_garage_file_io,@function
request_garage_file_io:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_loader_file_channel
	mov ecx, dword ptr [rip + garage_last_io_kind]
	test ecx, ecx
	lea ecx, [rcx + rcx + 33]
	push 3
	pop rdx
	cmovne edx, ecx
	xor ecx, ecx
	test rax, rax
	je .L1bf37b
	cmp dword ptr [rip + outfit_file_request], 0
	jne .L1bf37b
	mov esi, dword ptr [rax + 8]
	cmp esi, dword ptr [rax + 12]
	jne .L1bf37b
	add edx, ebx
	test ebx, ebx
	mov dword ptr [rax + 4], edx
	mov rcx, qword ptr [rip + garage_file_buffer]
	mov qword ptr [rax + 16], rcx
	mov ecx, 10176
	mov dword ptr [rax + 24], 10176
	cmove ecx, ebx
	mov dword ptr [rax + 28], ecx
	mov ecx, dword ptr [rax + 8]
	or ecx, 1
	inc ecx
	mov dword ptr [rip + garage_io_sequence], ecx
	mov dword ptr [rax + 8], ecx
	mov dword ptr [rip + garage_io_operation], edx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2edb30], eax
	push 1
	pop rcx
.L1bf37b:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size request_garage_file_io, . - request_garage_file_io
.endif

// Validates the loaded garage file and clears it if damaged.
.ifndef FROM_C_check_loaded_garage_file
	.section .text.check_loaded_garage_file,"ax",@progbits
	.globl check_loaded_garage_file
	.type check_loaded_garage_file,@function
check_loaded_garage_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, qword ptr [rip + garage_file_buffer]
	mov ebx, edi
	cmp edi, 10176
	jne .L1bf402
	cmp dword ptr [r14], 827475788
	jne .L1bf402
	cmp word ptr [r14 + 4], 1
	jne .L1bf402
	cmp word ptr [r14 + 6], 10
	jne .L1bf402
	cmp dword ptr [r14 + 12], 250
	jne .L1bf402
	lea rdi, [r14 + 16]
	mov esi, 10160
	call compute_fnv1a_checksum
	cmp eax, dword ptr [r14 + 8]
	sete al
	jmp .L1bf404
.L1bf402:
	xor eax, eax
.L1bf404:
	lea r15, [r14 + 26]
	xor r12d, r12d
.L1bf40b:
	test al, 1
	je .L1bf44b
	cmp r12, 10
	jae .L1bf44b
	cmp word ptr [r15 - 2], 250
	ja .L1bf439
	cmp byte ptr [r15], 10
	ja .L1bf439
	mov rdi, qword ptr [r15 - 10]
	test rdi, rdi
	je .L1bf447
	call find_vehicle_table_index
	test eax, eax
	setns al
	jmp .L1bf43b
.L1bf439:
	xor eax, eax
.L1bf43b:
	inc r12
	add r15, 1016
	jmp .L1bf40b
.L1bf447:
	mov al, 1
	jmp .L1bf43b
.L1bf44b:
	test al, 1
	je .L1bf458
	lea rdi, [rip + data_25a6bf]
	jmp .L1bf478
.L1bf458:
	xor eax, eax
	mov ecx, 2544
	mov rdi, r14
	test ebx, ebx
	rep stosd dword ptr es:[rdi], eax
	lea rax, [rip + aDamagedFileNot]
	lea rdi, [rip + aNoCarsSavedYet]
	cmovg rdi, rax
.L1bf478:
	call translate_text
	mov rdi, rax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_garage_status_text
	.size check_loaded_garage_file, . - check_loaded_garage_file
.endif

// Builds the file name of a garage slot.
.ifndef FROM_C_get_garage_file_path
	.section .text.get_garage_file_path,"ax",@progbits
	.globl get_garage_file_path
	.type get_garage_file_path,@function
get_garage_file_path:
	lea eax, [rsi - 10]
	cmp eax, -9
	jae .L1bf49e
	lea rdi, [rip + aDataLeonidaCon_1]
	jmp .L1bf4fa
.L1bf49e:
	lea rcx, [rdi + 1]
	xor eax, eax
	lea rdx, [rip + aDataLeonidaCon_1]
.L1bf4ab:
	cmp rax, 27
	je .L1bf4c1
	mov r8b, byte ptr [rax + rdx]
	inc rax
	mov byte ptr [rcx - 1], r8b
	inc rcx
	jmp .L1bf4ab
.L1bf4c1:
	lea eax, [rsi + 1]
	mov byte ptr [rcx - 1], 95
	cmp esi, 8
	jle .L1bf4d3
	mov byte ptr [rcx], 49
	inc rcx
.L1bf4d3:
	xor esi, esi
	push 10
	pop r8
	xor edx, edx
	div r8d
	lea rax, [rip + files_data_2555c7]
	or dl, 48
	mov byte ptr [rcx], dl
.L1bf4ea:
	mov dl, byte ptr [rsi + rax]
	mov byte ptr [rcx + rsi + 1], dl
	inc rsi
	cmp rsi, 5
	jne .L1bf4ea
.L1bf4fa:
	mov rax, rdi
	ret
	.size get_garage_file_path, . - get_garage_file_path
.endif

// Writes a file, or hands the data to a shared buffer for another side to write.
.ifndef FROM_C_save_file_or_queue
	.section .text.save_file_or_queue,"ax",@progbits
	.globl save_file_or_queue
	.type save_file_or_queue,@function
save_file_or_queue:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, ecx
	mov r14, rdx
	mov r12, rsi
	mov r15d, edi
	call get_old_loader_block
	test rax, rax
	je .L1cdd65
	mov ecx, r15d
	mov esi, ebx
	xor edi, edi
	mov edx, dword ptr [rax + 4*rcx + 48]
	or edx, 1
	add edx, 2
	mov dword ptr [rax + 4*rcx + 48], edx
	mov rdx, rcx
	shl rdx, 9
	lea rdx, [rax + rdx + 80]
.L1cdd39:
	cmp rsi, rdi
	je .L1cdd4b
	mov r8b, byte ptr [r14 + rdi]
	mov byte ptr [rdx + rdi], r8b
	inc rdi
	jmp .L1cdd39
.L1cdd4b:
	mov dword ptr [rax + 4*rcx + 64], ebx
	mov edx, dword ptr [rax + 4*rcx + 48]
	inc edx
	mov dword ptr [rax + 4*rcx + 48], edx
	push 1
	pop rax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L1cdd65:
	mov rdi, r12
	mov rsi, r14
	mov edx, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp write_file_atomically
	.size save_file_or_queue, . - save_file_or_queue
.endif

// Reads a file, or copies the data delivered through the shared buffer.
.ifndef FROM_C_read_file_or_shared_copy
	.section .text.read_file_or_shared_copy,"ax",@progbits
	.globl read_file_or_shared_copy
	.type read_file_or_shared_copy,@function
read_file_or_shared_copy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, ecx
	mov r14, rdx
	mov r12, rsi
	mov r15d, edi
	call get_old_loader_block
	test rax, rax
	je .L1cf3b4
	mov ecx, r15d
	mov edx, dword ptr [rax + 4*rcx + 40]
	test edx, edx
	jle .L1cf3c9
	cmp edx, ebx
	cmovb ebx, edx
	shl rcx, 9
	lea rax, [rax + rcx + 80]
	xor ecx, ecx
.L1cf3a3:
	cmp rbx, rcx
	je .L1cf3d0
	mov dl, byte ptr [rax + rcx]
	mov byte ptr [r14 + rcx], dl
	inc rcx
	jmp .L1cf3a3
.L1cf3b4:
	mov rdi, r12
	mov rsi, r14
	mov edx, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp read_file_into_buffer
.L1cf3c9:
	cmp edx, 1
	sbb ebx, ebx
	or ebx, edx
.L1cf3d0:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_file_or_shared_copy, . - read_file_or_shared_copy
.endif
