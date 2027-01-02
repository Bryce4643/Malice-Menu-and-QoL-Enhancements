// The exact code of modhost/windows_files.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Unsure: calls a two-argument helper and handles a zero result.
.ifndef FROM_C_open_file_or_report
	.section .text.open_file_or_report,"ax",@progbits
	.globl open_file_or_report
	.type open_file_or_report,@function
open_file_or_report:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14, rdi
	call get_own_texture_resource
	test rax, rax
	je .L604b
	pop rbx
	pop r14
	pop rbp
	ret
.L604b:
	mov eax, GAME_6FA2B50
	mov rdi, r14
	mov esi, ebx
	pop rbx
	pop r14
	pop rbp
	jmp rax
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size open_file_or_report, . - open_file_or_report
.endif

// Walks mod files and fills the next entry of a folder listing with its name and data.
.ifndef FROM_C_find_next_directory_entry
	.section .text.find_next_directory_entry,"ax",@progbits
	.globl find_next_directory_entry
	.type find_next_directory_entry,@function
find_next_directory_entry:
.L37e7a:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov qword ptr [rbp - 72], rdx
	mov r14, rdi
	mov r15d, dword ptr [rsi]
	cmp r15d, 16777216
	mov qword ptr [rbp - 88], rdi
	jl .L37ec3
	mov qword ptr [rbp - 80], rsi
	lea ebx, [r15 - 16777216]
	cmp byte ptr [r14], 0
	je .L37f15
	mov rdi, r14
	call strlen
	inc rax
	jmp .L37f17
.L37ec3:
	cmp r15d, 255
	jg .L38027
	lea rcx, [rbp - 136]
	mov rdi, r14
	mov r14, qword ptr [rbp - 72]
	mov rdx, r14
	mov rbx, rsi
	call get_mod_file_entry
	test al, al
	je .L3801d
	mov rcx, qword ptr [rbp - 136]
	test rcx, rcx
	sete byte ptr [r14 + 112]
	je .L3826f
	mov eax, dword ptr [rcx + 104]
	mov rcx, qword ptr [rcx + 128]
	jmp .L38273
.L37f15:
	xor eax, eax
.L37f17:
	mov qword ptr [rbp - 48], rax
	cmp ebx, 63
	ja .L3800f
	mov r15d, ebx
	lea rbx, [rip + windows_files_data_22ed50]
	lea r12, [rbp - 240]
.L37f35:
	lea r13, [r15 + 2*r15]
	shl r13, 5
	cmp byte ptr [r13 + rbx], 0
	je .L37ffc
	add r13, rbx
	mov rdi, r13
	mov rsi, r14
	call is_path_inside_folder
	test al, al
	je .L37ffc
	mov rax, qword ptr [rbp - 48]
	cmp byte ptr [r13 + rax], 0
	je .L37ffc
	mov rbx, qword ptr [rbp - 48]
	lea rdi, [rbx + r13]
	lea rsi, [rip + text_15a785]
	call count_leading_delimiter_chars
	mov r14, rax
	add r14, rbx
	mov rdi, r12
	mov rsi, r13
	mov rdx, r14
	call memcpy_import
	mov byte ptr [rbp + r14 - 240], 0
	mov rdi, r12
	call does_folder_have_files
	test r15, r15
	je .L37fe9
	test al, al
	lea rbx, [rip + windows_files_data_22ed50]
	jne .L37ff0
	mov r14d, 1
	mov r13, rbx
.L37fc1:
	cmp byte ptr [r13], 0
	je .L37fd5
	mov rdi, r13
	mov rsi, r12
	call is_path_inside_folder
	jmp .L37fd7
.L37fd5:
	xor eax, eax
.L37fd7:
	cmp r14, r15
	jae .L37ff0
	inc r14
	add r13, 96
	test al, al
	je .L37fc1
	jmp .L37ff0
.L37fe9:
	lea rbx, [rip + windows_files_data_22ed50]
.L37ff0:
	test al, al
	je .L38280
	mov r14, qword ptr [rbp - 88]
.L37ffc:
	inc r15
	cmp r15d, 64
	jne .L37f35
	mov r15d, 16777280
.L3800f:
	xor eax, eax
.L38011:
	mov rcx, qword ptr [rbp - 80]
	mov dword ptr [rcx], r15d
	jmp .L38326
.L3801d:
	mov r15d, dword ptr [rbx]
	mov rsi, rbx
	mov r14, qword ptr [rbp - 88]
.L38027:
	mov qword ptr [rbp - 80], rsi
	add r15d, 4294967040
	cmp byte ptr [r14], 0
	je .L38045
	mov rdi, r14
	call strlen
	inc rax
	jmp .L38047
.L38045:
	xor eax, eax
.L38047:
	mov qword ptr [rbp - 96], rax
	mov rdi, r14
	lea rbx, [rbp - 56]
	lea r14, [rbp - 100]
	mov rsi, rbx
	mov rdx, r14
	call find_package_folder_range
	add r15d, dword ptr [rbx]
	cmp r15d, dword ptr [r14]
	jge .L38253
.L3806d:
	mov edi, r15d
	call get_package_file_name
	mov r12, rax
	mov rax, qword ptr [rbp - 96]
	lea rbx, [r12 + rax]
	mov rdi, rbx
	mov esi, 47
	call strchr
	mov r13, rax
	test rax, rax
	je .L3821d
	mov qword ptr [rbp - 120], rbx
	mov qword ptr [rbp - 112], r13
	sub r13, r12
	lea eax, [r15 + 1]
	mov dword ptr [rbp - 52], eax
	lea rbx, [rbp - 240]
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r13
	call memcpy_import
	mov byte ptr [rbp + r13 - 240], 0
	mov rdi, rbx
	lea rsi, [rbp - 140]
	lea rdx, [rbp - 52]
	call find_package_folder_range
	mov eax, dword ptr [rbp - 52]
	sub eax, dword ptr [rbp - 56]
	mov dword ptr [rbp - 60], eax
	mov qword ptr [rbp - 48], r13
	lea rax, [r13 - 1]
	mov qword ptr [rbp - 128], rax
	mov r13b, 1
	mov ebx, 1
	xor r14d, r14d
.L380fc:
	call get_file_slot_table
	mov rcx, r14
	shl rcx, 7
	lea rdx, [rcx + 8*r14]
	mov cl, byte ptr [rax + rdx]
	test cl, cl
	je .L381e9
	cmp dword ptr [rax + rdx + 116], 0
	jne .L381e9
	add rdx, rax
	mov rsi, qword ptr [rbp - 48]
	cmp byte ptr [rdx + rsi], 47
	jne .L381e9
	cmp qword ptr [rbp - 48], 0
	je .L3820e
	lea edx, [rcx - 65]
	mov esi, ecx
	or sil, 32
	cmp cl, 92
	movzx ecx, cl
	mov r8d, 47
	cmove ecx, r8d
	cmp dl, 26
	movzx edx, sil
	cmovae edx, ecx
	movzx ecx, byte ptr [r12]
	lea esi, [rcx - 65]
	mov edi, ecx
	or dil, 32
	cmp cl, 92
	cmove ecx, r8d
	cmp sil, 26
	movzx esi, dil
	cmovae esi, ecx
	cmp dl, sil
	jne .L381e9
	add rax, rbx
	xor ecx, ecx
	mov r9d, 47
	mov r10, qword ptr [rbp - 128]
.L38195:
	cmp r10, rcx
	je .L3820e
	movzx edx, byte ptr [rax + rcx]
	lea esi, [rdx - 65]
	mov edi, edx
	or dil, 32
	cmp dl, 92
	cmove edx, r9d
	cmp sil, 26
	movzx esi, dil
	cmovae esi, edx
	movzx edx, byte ptr [r12 + rcx + 1]
	lea edi, [rdx - 65]
	mov r8d, edx
	or r8b, 32
	cmp dl, 92
	cmove edx, r9d
	cmp dil, 26
	movzx edi, r8b
	cmovae edi, edx
	inc rcx
	cmp sil, dil
	je .L38195
	cmp rcx, qword ptr [rbp - 48]
	jae .L3820e
.L381e9:
	cmp r14, 255
	lea rax, [r14 + 1]
	setb r13b
	add rbx, 136
	mov r14, rax
	cmp rax, 256
	jne .L380fc
.L3820e:
	test r13b, 1
	mov r14d, dword ptr [rbp - 60]
	jne .L38242
	jmp .L382c0
.L3821d:
	mov rdi, r12
	call strlen
	mov r12, rax
	lea r14d, [r15 + 1]
	mov dword ptr [rbp - 52], r14d
	sub r14d, dword ptr [rbp - 56]
	mov edi, r15d
	call get_package_record
	test byte ptr [rax + 32], 2
	je .L382b4
.L38242:
	add r14d, dword ptr [rbp - 56]
	mov r15d, r14d
	cmp r14d, dword ptr [rbp - 100]
	jl .L3806d
.L38253:
	mov rsi, qword ptr [rbp - 80]
	mov dword ptr [rsi], 16777216
	mov rdi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 72]
	call .L37e7a
	jmp .L38326
.L3826f:
	xor eax, eax
	xor ecx, ecx
.L38273:
	mov qword ptr [r14 + 96], rax
	mov qword ptr [r14 + 104], rcx
	jmp .L38324
.L38280:
	mov rax, qword ptr [rbp - 48]
	lea rsi, [rax + rbp]
	add rsi, -240
	mov rbx, qword ptr [rbp - 72]
	mov rdi, rbx
	call copy_string_bounded_import
	mov byte ptr [rbx + 112], 1
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 96], xmm0
	add r15d, 16777217
	mov al, 1
	jmp .L38011
.L382b4:
	mov qword ptr [rbp - 48], r12
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 120], rbx
.L382c0:
	mov r12, qword ptr [rbp - 48]
	sub r12, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 72]
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 120]
	mov rdx, r12
	call memcpy_import
	mov byte ptr [rbx + r12], 0
	cmp qword ptr [rbp - 112], 0
	setne byte ptr [rbx + 112]
	je .L382f7
	mov qword ptr [rbx + 96], 0
	xor eax, eax
	jmp .L38312
.L382f7:
	mov edi, r15d
	call get_package_record
	mov rax, qword ptr [rax]
	mov qword ptr [rbx + 96], rax
	mov edi, r15d
	call get_package_record
	mov rax, qword ptr [rax + 8]
.L38312:
	mov qword ptr [rbx + 104], rax
	add r14d, 256
	mov rax, qword ptr [rbp - 80]
	mov dword ptr [rax], r14d
.L38324:
	mov al, 1
.L38326:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_next_directory_entry, . - find_next_directory_entry
.endif

// Tells whether a folder is among the created ones or contains any mod file.
.ifndef FROM_C_does_folder_exist
	.section .text.does_folder_exist,"ax",@progbits
	.globl does_folder_exist
	.type does_folder_exist,@function
does_folder_exist:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp byte ptr [rdi], 0
	je .L3838a
	mov rbx, rdi
	xor r14d, r14d
	lea r15, [rip + windows_files_data_22ed50]
.L38354:
	cmp byte ptr [r14 + r15], 0
	je .L3836b
	lea rdi, [r15 + r14]
	mov rsi, rbx
	call is_path_inside_folder
	test al, al
	jne .L3838a
.L3836b:
	add r14, 96
	cmp r14, 6144
	jne .L38354
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x59,0x00,0x00,0x00
.L3838a:
	mov al, 1
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size does_folder_exist, . - does_folder_exist
.endif

// Tells whether a path starts with a folder name followed by end or slash.
.ifndef FROM_C_is_path_inside_folder
	.section .text.is_path_inside_folder,"ax",@progbits
	.globl is_path_inside_folder
	.type is_path_inside_folder,@function
is_path_inside_folder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rsi
	mov rbx, rdi
	mov rdi, rsi
	call strlen
	mov r14, rax
	mov rdi, rbx
	mov rsi, r15
	mov rdx, rax
	call strncmp
	test eax, eax
	je .L383c8
	xor eax, eax
	jmp .L383d8
.L383c8:
	mov al, byte ptr [rbx + r14]
	test al, al
	sete cl
	cmp al, 47
	sete al
	or al, cl
.L383d8:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_path_inside_folder, . - is_path_inside_folder
.endif

// Tells whether at least one mod file lies under the given folder.
.ifndef FROM_C_does_folder_have_files
	.section .text.does_folder_have_files,"ax",@progbits
	.globl does_folder_have_files
	.type does_folder_have_files,@function
does_folder_have_files:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 120
	mov rbx, rdi
	lea rsi, [rbp - 36]
	mov dword ptr [rsi], 0
	lea rdx, [rbp - 144]
	lea rcx, [rbp - 48]
	call get_mod_file_entry
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .L38434
	lea r14, [rbp - 32]
	lea r15, [rbp - 28]
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	call find_package_folder_range
	mov eax, dword ptr [r14]
	cmp eax, dword ptr [r15]
	setl al
.L38434:
	add rsp, 120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size does_folder_have_files, . - does_folder_have_files
.endif

// Records a folder name in a table of 64 entries unless it is already there.
.ifndef FROM_C_create_virtual_folder
	.section .text.create_virtual_folder,"ax",@progbits
	.globl create_virtual_folder
	.type create_virtual_folder,@function
create_virtual_folder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	xor r12d, r12d
	lea r15, [rip + windows_files_data_22ed50]
.L38457:
	lea rdi, [r15 + r12]
	mov rsi, rbx
	call strcmp
	mov r14b, 1
	test eax, eax
	je .L3849f
	add r12, 96
	cmp r12, 6144
	jne .L38457
	xor eax, eax
.L38479:
	cmp byte ptr [rax + r15], 0
	je .L38491
	add rax, 96
	cmp rax, 6144
	jne .L38479
	xor r14d, r14d
	jmp .L3849f
.L38491:
	add r15, rax
	mov rdi, r15
	mov rsi, rbx
	call copy_string_bounded_import
.L3849f:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size create_virtual_folder, . - create_virtual_folder
.endif

// Clears the matching folder name from the table of created folders.
.ifndef FROM_C_remove_virtual_folder
	.section .text.remove_virtual_folder,"ax",@progbits
	.globl remove_virtual_folder
	.type remove_virtual_folder,@function
remove_virtual_folder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xor r14d, r14d
	lea r15, [rip + windows_files_data_22ed50]
.L384c2:
	cmp byte ptr [r14 + r15], 0
	je .L384d9
	lea rdi, [r15 + r14]
	mov rsi, rbx
	call strcmp
	test eax, eax
	je .L384ea
.L384d9:
	add r14, 96
	cmp r14, 6144
	jne .L384c2
	xor eax, eax
	jmp .L384f1
.L384ea:
	mov byte ptr [r14 + r15], 0
	mov al, 1
.L384f1:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_virtual_folder, . - remove_virtual_folder
.endif

// Matches a file name against a pattern with * and ? characters.
.ifndef FROM_C_match_wildcard_pattern
	.section .text.match_wildcard_pattern,"ax",@progbits
	.globl match_wildcard_pattern
	.type match_wildcard_pattern,@function
match_wildcard_pattern:
	push rbp
	mov rbp, rsp
	mov r8b, byte ptr [rsi]
	test r8b, r8b
	je .L385a2
	xor ecx, ecx
	mov eax, 47
	xor edx, edx
.L38515:
	movzx r9d, byte ptr [rdi]
	test r9d, r9d
	je .L38588
	cmp r9d, 63
	je .L38580
	cmp r9d, 42
	jne .L38535
	inc rdi
	mov rdx, rdi
	mov rcx, rsi
	jmp .L38596
.L38535:
	lea r10d, [r9 - 65]
	mov r11d, r9d
	or r11b, 32
	cmp r9b, 92
	movzx r9d, r9b
	cmove r9d, eax
	cmp r10b, 26
	movzx r10d, r11b
	cmovae r10d, r9d
	lea r9d, [r8 - 65]
	mov r11d, r8d
	or r11b, 32
	cmp r8b, 92
	movzx r8d, r8b
	cmove r8d, eax
	cmp r9b, 26
	movzx r9d, r11b
	cmovae r9d, r8d
	cmp r10b, r9b
	jne .L38588
.L38580:
	inc rdi
	inc rsi
	jmp .L38596
.L38588:
	test rdx, rdx
	je .L385b2
	inc rcx
	mov rdi, rdx
	mov rsi, rcx
.L38596:
	mov r8b, byte ptr [rsi]
	test r8b, r8b
	jne .L38515
.L385a2:
	mov al, byte ptr [rdi]
	inc rdi
	cmp al, 42
	je .L385a2
	test al, al
	sete al
.L385b0:
	pop rbp
	ret
.L385b2:
	xor eax, eax
	jmp .L385b0
	.size match_wildcard_pattern, . - match_wildcard_pattern
.endif

// Copies the temp path only if the buffer is large enough.
.ifndef FROM_C_check_temp_path_buffer
	.section .text.check_temp_path_buffer,"ax",@progbits
	.globl check_temp_path_buffer
	.type check_temp_path_buffer,@function
check_temp_path_buffer:
	mov eax, 20
	cmp edi, 20
	.byte 0x72,0x3a
	.size check_temp_path_buffer, . - check_temp_path_buffer
.endif

// Writes C:\GoodLoader\temp\ as wide text.
.ifndef FROM_C_copy_temp_directory_path
	.section .text.copy_temp_directory_path,"ax",@progbits
	.globl copy_temp_directory_path
	.type copy_temp_directory_path,@function
copy_temp_directory_path:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	lea rdi, [rip + aTemp]
	call create_virtual_folder
	xor eax, eax
	lea rcx, [rip + aCGoodloaderTem]
.La24dd:
	movsx edx, byte ptr [rax + rcx]
	mov word ptr [rbx + 2*rax], dx
	inc rax
	cmp rax, 20
	jne .La24dd
	mov eax, 19
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_a24f9
inside_a24f9:
	ret
	.size copy_temp_directory_path, . - copy_temp_directory_path
.endif

// Forwards GetFileAttributesA to the wide version.
.ifndef FROM_C_get_file_attributes_ansi
	.section .text.get_file_attributes_ansi,"ax",@progbits
	.globl get_file_attributes_ansi
	.type get_file_attributes_ansi,@function
get_file_attributes_ansi:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 552
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3bf5f8], 0
	je .La2569
.La2512:
	test rbx, rbx
	je .La254b
	lea r8, [rbp - 528]
	mov edi, 65001
	xor esi, esi
	mov rdx, rbx
	mov ecx, 4294967295
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	jle .La254b
	lea rcx, [rbp - 528]
	call qword ptr [rip + windows_files_long_3bf5f0]
	jmp .La255f
.La254b:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 3
	mov eax, 4294967295
.La255f:
	add rsp, 552
	pop rbx
	pop rbp
	ret
.La2569:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3bf5f0], rax
	mov byte ptr [rip + windows_files_byte_3bf5f8], 1
	jmp .La2512
	.size get_file_attributes_ansi, . - get_file_attributes_ansi
.endif

// Returns whether a path exists and sets the last error.
.ifndef FROM_C_path_file_exists_ansi
	.section .text.path_file_exists_ansi,"ax",@progbits
	.globl path_file_exists_ansi
	.type path_file_exists_ansi,@function
path_file_exists_ansi:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	lea rsi, [rbp - 112]
	call resolve_windows_path
	xor ebx, ebx
	test al, al
	je .La25c6
	lea rdi, [rbp - 112]
	call get_host_path_attributes
	xor r14d, r14d
	xor ebx, ebx
	cmp eax, -1
	sete r14b
	setne bl
	add r14d, r14d
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.La25c6:
	mov eax, ebx
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
	.size path_file_exists_ansi, . - path_file_exists_ansi
.endif

// Deletes a directory and sets the last error.
.ifndef FROM_C_remove_directory_ansi
	.section .text.remove_directory_ansi,"ax",@progbits
	.globl remove_directory_ansi
	.type remove_directory_ansi,@function
remove_directory_ansi:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 240
	lea rsi, [rbp - 128]
	call resolve_windows_path
	xor ebx, ebx
	test al, al
	je .La2652
	lea rdi, [rbp - 128]
	call get_host_path_attributes
	cmp eax, -1
	je .La2624
	lea rsi, [rbp - 20]
	mov dword ptr [rsi], 0
	lea rdi, [rbp - 128]
	lea rdx, [rbp - 248]
	call find_next_directory_entry
	test al, al
	je .La2635
	xor ebx, ebx
	mov r14d, 145
	jmp .La2646
.La2624:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	jmp .La2652
.La2635:
	lea rdi, [rbp - 128]
	call remove_virtual_folder
	mov ebx, 1
	xor r14d, r14d
.La2646:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.La2652:
	mov eax, ebx
	add rsp, 240
	pop rbx
	pop r14
	pop rbp
	ret
	.size remove_directory_ansi, . - remove_directory_ansi
.endif

// Moves a new file over an old one with an optional backup.
.ifndef FROM_C_replace_file_ansi
	.section .text.replace_file_ansi,"ax",@progbits
	.globl replace_file_ansi
	.type replace_file_ansi,@function
replace_file_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 296
	mov r14, rdx
	mov r15, rsi
	lea rsi, [rbp - 128]
	call resolve_windows_path
	xor ebx, ebx
	test al, al
	je .La272b
	lea rsi, [rbp - 224]
	mov rdi, r15
	call resolve_windows_path
	test al, al
	je .La272b
	test r14, r14
	je .La26b8
	lea rsi, [rbp - 320]
	mov rdi, r14
	call resolve_windows_path
	test al, al
	je .La272b
.La26b8:
	lea rdi, [rbp - 128]
	call get_host_path_attributes
	cmp eax, -1
	je .La271c
	lea rdi, [rbp - 224]
	call get_host_path_attributes
	cmp eax, -1
	je .La271c
	test r14, r14
	je .La26f0
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 320]
	call rename_virtual_file
	test al, al
	je .La273b
.La26f0:
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 128]
	call rename_virtual_file
	mov ebx, eax
	xor al, 1
	movzx eax, al
	lea r14d, [rax + 4*rax]
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx ebx, bl
	jmp .La272b
.La271c:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
.La272b:
	mov eax, ebx
	add rsp, 296
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.La273b:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	jmp .La272b
	.size replace_file_ansi, . - replace_file_ansi
.endif

// ANSI CreateFile entry.
.ifndef FROM_C_CreateFileA
	.section .text.CreateFileA,"ax",@progbits
	.globl CreateFileA
	.type CreateFileA,@function
CreateFileA:
	lea rax, [rip + create_file_ansi_to_wide]
	jmp call_function_with_windows_args
	lea rax, [rip + delete_file_ansi]
	jmp inside_434d7
	lea rax, [rip + copy_file_ansi]
	jmp inside_434d7
	lea rax, [rip + move_file_ansi]
	jmp inside_434d7
	lea rax, [rip + move_file_ex_ansi]
	jmp inside_434d7
	lea rax, [rip + replace_file_ansi_to_wide]
	jmp inside_434d7
	lea rax, [rip + create_directory_ansi]
	jmp inside_434d7
	lea rax, [rip + remove_directory_ansi_to_wide]
	jmp inside_434d7
	lea rax, [rip + get_file_attributes_ex_ansi]
	jmp inside_434d7
	lea rax, [rip + set_file_attributes_ansi]
	jmp inside_434d7
	lea rax, [rip + create_hard_link_ansi]
	jmp inside_434d7
	lea rax, [rip + create_symbolic_link_ansi]
	jmp inside_434d7
	lea rax, [rip + watch_directory_changes_ansi]
	jmp inside_434d7
	lea rax, [rip + create_file_mapping_ansi]
	jmp inside_434d7
	lea rax, [rip + open_file_mapping_ansi]
	jmp inside_434d7
	lea rax, [rip + open_event_ansi]
	jmp inside_434d7
	lea rax, [rip + create_waitable_timer_ansi]
	jmp inside_434d7
	lea rax, [rip + get_profile_int_ansi]
	jmp inside_434d7
	lea rax, [rip + write_profile_string_ansi]
	jmp inside_434d7
	lea rax, [rip + compare_strings_ignore_case_ansi]
	jmp inside_434d7
	.size CreateFileA, . - CreateFileA
.endif

// Converts the name and calls CreateFileW.
.ifndef FROM_C_create_file_ansi_to_wide
	.section .text.create_file_ansi_to_wide,"ax",@progbits
	.globl create_file_ansi_to_wide
	.type create_file_ansi_to_wide,@function
create_file_ansi_to_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	mov r12d, r9d
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 56], rcx
	mov dword ptr [rbp - 48], edx
	mov r13d, esi
	mov r14, rdi
	cmp byte ptr [rip + windows_files_byte_3bf608], 1
	jne .La2ef2
	mov rbx, qword ptr [rip + windows_files_long_3bf600]
.La2e80:
	lea r15, [rbp - 584]
	mov rdi, r15
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r15 + 520]
	mov rax, qword ptr [rbp + 16]
	mov qword ptr [rsp + 48], rax
	mov dword ptr [rsp + 40], r12d
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rsp + 32], eax
	mov edx, r13d
	mov r8d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 56]
	call rbx
	mov rbx, rax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La2edd
	cmp rdi, 65536
	jb .La2edd
	call free
.La2edd:
	mov rax, rbx
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La2ef2:
	lea rdi, [rip + aCreatefilew]
	call find_builtin_windows_function
	mov rbx, rax
	mov qword ptr [rip + windows_files_long_3bf600], rax
	mov byte ptr [rip + windows_files_byte_3bf608], 1
	jmp .La2e80
	.size create_file_ansi_to_wide, . - create_file_ansi_to_wide
.endif

// Converts the path and calls DeleteFileW.
.ifndef FROM_C_delete_file_ansi
	.section .text.delete_file_ansi,"ax",@progbits
	.globl delete_file_ansi
	.type delete_file_ansi,@function
delete_file_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 568
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3bf618], 1
	jne .La3032
	mov r14, qword ptr [rip + windows_files_long_3bf610]
.La2fe5:
	lea r15, [rbp - 552]
	mov rdi, r15
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r15 + 520]
	call r14
	mov ebx, eax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La3022
	cmp rdi, 65536
	jb .La3022
	call free
.La3022:
	mov eax, ebx
	add rsp, 568
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.La3032:
	lea rdi, [rip + aDeletefilew]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + windows_files_long_3bf610], rax
	mov byte ptr [rip + windows_files_byte_3bf618], 1
	jmp .La2fe5
	int3
	.size delete_file_ansi, . - delete_file_ansi
.endif

// Converts both paths and calls CopyFileW.
.ifndef FROM_C_copy_file_ansi
	.section .text.copy_file_ansi,"ax",@progbits
	.globl copy_file_ansi
	.type copy_file_ansi,@function
copy_file_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov ebx, edx
	mov r15, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_files_byte_3bf628], 1
	jne .La3115
	mov r12, qword ptr [rip + windows_files_long_3bf620]
.La3082:
	lea r14, [rbp - 568]
	mov rdi, r14
	mov rsi, r13
	mov edx, 4294967295
	call convert_ansi_argument
	mov r13, qword ptr [r14 + 520]
	lea r14, [rbp - 1096]
	mov rdi, r14
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r14 + 520]
	mov rcx, r13
	mov r8d, ebx
	call r12
	mov ebx, eax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La30e3
	cmp rdi, 65536
	jb .La30e3
	call free
.La30e3:
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rbp - 568]
	cmp rdi, rax
	je .La3101
	cmp rdi, 65536
	jb .La3101
	call free
.La3101:
	mov eax, ebx
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La3115:
	lea rdi, [rip + aCopyfilew]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_files_long_3bf620], rax
	mov byte ptr [rip + windows_files_byte_3bf628], 1
	jmp .La3082
	int3
	.size copy_file_ansi, . - copy_file_ansi
.endif

// Converts both paths and calls MoveFileW.
.ifndef FROM_C_move_file_ansi
	.section .text.move_file_ansi,"ax",@progbits
	.globl move_file_ansi
	.type move_file_ansi,@function
move_file_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov r14, rsi
	mov r12, rdi
	cmp byte ptr [rip + windows_files_byte_3bf638], 1
	jne .La31f1
	mov r15, qword ptr [rip + windows_files_long_3bf630]
.La3166:
	lea rbx, [rbp - 568]
	mov rdi, rbx
	mov rsi, r12
	mov edx, 4294967295
	call convert_ansi_argument
	mov r12, qword ptr [rbx + 520]
	lea r13, [rbp - 1096]
	mov rdi, r13
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r13 + 520]
	mov rcx, r12
	call r15
	mov r14d, eax
	mov rdi, qword ptr [r13 + 520]
	cmp rdi, r13
	je .La31c5
	cmp rdi, 65536
	jb .La31c5
	call free
.La31c5:
	mov rdi, qword ptr [rbp - 48]
	cmp rdi, rbx
	je .La31dc
	cmp rdi, 65536
	jb .La31dc
	call free
.La31dc:
	mov eax, r14d
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La31f1:
	lea rdi, [rip + aMovefilew]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_files_long_3bf630], rax
	mov byte ptr [rip + windows_files_byte_3bf638], 1
	jmp .La3166
	int3
	.size move_file_ansi, . - move_file_ansi
.endif

// Converts both paths and calls MoveFileExW.
.ifndef FROM_C_move_file_ex_ansi
	.section .text.move_file_ex_ansi,"ax",@progbits
	.globl move_file_ex_ansi
	.type move_file_ex_ansi,@function
move_file_ex_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov ebx, edx
	mov r15, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_files_byte_3bf648], 1
	jne .La32d7
	mov r12, qword ptr [rip + windows_files_long_3bf640]
.La3244:
	lea r14, [rbp - 568]
	mov rdi, r14
	mov rsi, r13
	mov edx, 4294967295
	call convert_ansi_argument
	mov r13, qword ptr [r14 + 520]
	lea r14, [rbp - 1096]
	mov rdi, r14
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r14 + 520]
	mov rcx, r13
	mov r8d, ebx
	call r12
	mov ebx, eax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La32a5
	cmp rdi, 65536
	jb .La32a5
	call free
.La32a5:
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rbp - 568]
	cmp rdi, rax
	je .La32c3
	cmp rdi, 65536
	jb .La32c3
	call free
.La32c3:
	mov eax, ebx
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La32d7:
	lea rdi, [rip + aMovefileexw]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_files_long_3bf640], rax
	mov byte ptr [rip + windows_files_byte_3bf648], 1
	jmp .La3244
	int3
	.size move_file_ex_ansi, . - move_file_ex_ansi
.endif

// Converts the paths and calls ReplaceFileW.
.ifndef FROM_C_replace_file_ansi_to_wide
	.section .text.replace_file_ansi_to_wide,"ax",@progbits
	.globl replace_file_ansi_to_wide
	.type replace_file_ansi_to_wide,@function
replace_file_ansi_to_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1672
	mov qword ptr [rbp - 64], r9
	mov qword ptr [rbp - 72], r8
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 56], rdx
	mov r14, rsi
	mov r15, rdi
	cmp byte ptr [rip + windows_files_byte_3bf658], 1
	jne .La341b
	mov rbx, qword ptr [rip + windows_files_long_3bf650]
.La3337:
	lea r12, [rbp - 600]
	mov rdi, r12
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov r12, qword ptr [r12 + 520]
	lea r15, [rbp - 1128]
	mov rdi, r15
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov r14, qword ptr [r15 + 520]
	lea r13, [rbp - 1656]
	mov rdi, r13
	mov rsi, qword ptr [rbp - 56]
	mov edx, 4294967295
	call convert_ansi_argument
	mov r8, qword ptr [r13 + 520]
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rsp + 40], rax
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rsp + 32], rax
	mov rcx, r12
	mov rdx, r14
	mov r9d, dword ptr [rbp - 44]
	call rbx
	mov r14d, eax
	mov rdi, qword ptr [r13 + 520]
	cmp rdi, r13
	je .La33ce
	cmp rdi, 65536
	jb .La33ce
	call free
.La33ce:
	mov rdi, qword ptr [rbp - 608]
	cmp rdi, r15
	je .La33e8
	cmp rdi, 65536
	jb .La33e8
	call free
.La33e8:
	mov rdi, qword ptr [rbp - 80]
	lea rax, [rbp - 600]
	cmp rdi, rax
	je .La3406
	cmp rdi, 65536
	jb .La3406
	call free
.La3406:
	mov eax, r14d
	add rsp, 1672
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La341b:
	lea rdi, [rip + aReplacefilew]
	call find_builtin_windows_function
	mov rbx, rax
	mov qword ptr [rip + windows_files_long_3bf650], rax
	mov byte ptr [rip + windows_files_byte_3bf658], 1
	jmp .La3337
	int3
	.size replace_file_ansi_to_wide, . - replace_file_ansi_to_wide
.endif

// Converts the path and calls CreateDirectoryW.
.ifndef FROM_C_create_directory_ansi
	.section .text.create_directory_ansi,"ax",@progbits
	.globl create_directory_ansi
	.type create_directory_ansi,@function
create_directory_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 560
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_files_byte_3bf668], 1
	jne .La34ba
	mov r15, qword ptr [rip + windows_files_long_3bf660]
.La3466:
	lea r12, [rbp - 560]
	mov rdi, r12
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r12 + 520]
	mov rdx, rbx
	call r15
	mov ebx, eax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La34a8
	cmp rdi, 65536
	jb .La34a8
	call free
.La34a8:
	mov eax, ebx
	add rsp, 560
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La34ba:
	lea rdi, [rip + aCreatedirector]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_files_long_3bf660], rax
	mov byte ptr [rip + windows_files_byte_3bf668], 1
	jmp .La3466
	int3
	.size create_directory_ansi, . - create_directory_ansi
.endif

// Converts the path and calls RemoveDirectoryW.
.ifndef FROM_C_remove_directory_ansi_to_wide
	.section .text.remove_directory_ansi_to_wide,"ax",@progbits
	.globl remove_directory_ansi_to_wide
	.type remove_directory_ansi_to_wide,@function
remove_directory_ansi_to_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 568
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3bf678], 1
	jne .La354a
	mov r14, qword ptr [rip + windows_files_long_3bf670]
.La34fd:
	lea r15, [rbp - 552]
	mov rdi, r15
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r15 + 520]
	call r14
	mov ebx, eax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La353a
	cmp rdi, 65536
	jb .La353a
	call free
.La353a:
	mov eax, ebx
	add rsp, 568
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.La354a:
	lea rdi, [rip + aRemovedirector]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + windows_files_long_3bf670], rax
	mov byte ptr [rip + windows_files_byte_3bf678], 1
	jmp .La34fd
	int3
	.size remove_directory_ansi_to_wide, . - remove_directory_ansi_to_wide
.endif

// Converts the path and calls GetFileAttributesExW.
.ifndef FROM_C_get_file_attributes_ex_ansi
	.section .text.get_file_attributes_ex_ansi,"ax",@progbits
	.globl get_file_attributes_ex_ansi
	.type get_file_attributes_ex_ansi,@function
get_file_attributes_ex_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	cmp byte ptr [rip + windows_files_byte_3bf688], 1
	jne .La35ee
	mov r12, qword ptr [rip + windows_files_long_3bf680]
.La3597:
	lea r13, [rbp - 568]
	mov rdi, r13
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r13 + 520]
	mov edx, r14d
	mov r8, rbx
	call r12
	mov ebx, eax
	mov rdi, qword ptr [r13 + 520]
	cmp rdi, r13
	je .La35da
	cmp rdi, 65536
	jb .La35da
	call free
.La35da:
	mov eax, ebx
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La35ee:
	lea rdi, [rip + aGetfileattribu_0]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_files_long_3bf680], rax
	mov byte ptr [rip + windows_files_byte_3bf688], 1
	jmp .La3597
	int3
	.size get_file_attributes_ex_ansi, . - get_file_attributes_ex_ansi
.endif

// Converts the path and calls SetFileAttributesW.
.ifndef FROM_C_set_file_attributes_ansi
	.section .text.set_file_attributes_ansi,"ax",@progbits
	.globl set_file_attributes_ansi
	.type set_file_attributes_ansi,@function
set_file_attributes_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 560
	mov ebx, esi
	mov r14, rdi
	cmp byte ptr [rip + windows_files_byte_3bf698], 1
	jne .La3688
	mov r15, qword ptr [rip + windows_files_long_3bf690]
.La3635:
	lea r12, [rbp - 560]
	mov rdi, r12
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r12 + 520]
	mov edx, ebx
	call r15
	mov ebx, eax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La3676
	cmp rdi, 65536
	jb .La3676
	call free
.La3676:
	mov eax, ebx
	add rsp, 560
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La3688:
	lea rdi, [rip + aSetfileattribu]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_files_long_3bf690], rax
	mov byte ptr [rip + windows_files_byte_3bf698], 1
	jmp .La3635
	int3
	.size set_file_attributes_ansi, . - set_file_attributes_ansi
.endif

// Converts both paths and calls CreateHardLinkW.
.ifndef FROM_C_create_hard_link_ansi
	.section .text.create_hard_link_ansi,"ax",@progbits
	.globl create_hard_link_ansi
	.type create_hard_link_ansi,@function
create_hard_link_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov rbx, rdx
	mov r15, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_files_byte_3bf6a8], 1
	jne .La376c
	mov r12, qword ptr [rip + windows_files_long_3bf6a0]
.La36d9:
	lea r14, [rbp - 568]
	mov rdi, r14
	mov rsi, r13
	mov edx, 4294967295
	call convert_ansi_argument
	mov r13, qword ptr [r14 + 520]
	lea r14, [rbp - 1096]
	mov rdi, r14
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r14 + 520]
	mov rcx, r13
	mov r8, rbx
	call r12
	mov ebx, eax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La373a
	cmp rdi, 65536
	jb .La373a
	call free
.La373a:
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rbp - 568]
	cmp rdi, rax
	je .La3758
	cmp rdi, 65536
	jb .La3758
	call free
.La3758:
	mov eax, ebx
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La376c:
	lea rdi, [rip + aCreatehardlink]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_files_long_3bf6a0], rax
	mov byte ptr [rip + windows_files_byte_3bf6a8], 1
	jmp .La36d9
	.size create_hard_link_ansi, . - create_hard_link_ansi
.endif

// Converts both paths and calls CreateSymbolicLinkW.
.ifndef FROM_C_create_symbolic_link_ansi
	.section .text.create_symbolic_link_ansi,"ax",@progbits
	.globl create_symbolic_link_ansi
	.type create_symbolic_link_ansi,@function
create_symbolic_link_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov ebx, edx
	mov r15, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_files_byte_3bf6b8], 1
	jne .La3851
	mov r12, qword ptr [rip + windows_files_long_3bf6b0]
.La37be:
	lea r14, [rbp - 568]
	mov rdi, r14
	mov rsi, r13
	mov edx, 4294967295
	call convert_ansi_argument
	mov r13, qword ptr [r14 + 520]
	lea r14, [rbp - 1096]
	mov rdi, r14
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r14 + 520]
	mov rcx, r13
	mov r8d, ebx
	call r12
	mov ebx, eax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La381f
	cmp rdi, 65536
	jb .La381f
	call free
.La381f:
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rbp - 568]
	cmp rdi, rax
	je .La383d
	cmp rdi, 65536
	jb .La383d
	call free
.La383d:
	mov eax, ebx
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La3851:
	lea rdi, [rip + aCreatesymbolic]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_files_long_3bf6b0], rax
	mov byte ptr [rip + windows_files_byte_3bf6b8], 1
	jmp .La37be
	int3
	.size create_symbolic_link_ansi, . - create_symbolic_link_ansi
.endif

// Converts the path and calls FindFirstChangeNotificationW.
.ifndef FROM_C_watch_directory_changes_ansi
	.section .text.watch_directory_changes_ansi,"ax",@progbits
	.globl watch_directory_changes_ansi
	.type watch_directory_changes_ansi,@function
watch_directory_changes_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov ebx, edx
	mov r14d, esi
	mov r15, rdi
	cmp byte ptr [rip + windows_files_byte_3bf6c8], 1
	jne .La38f9
	mov r12, qword ptr [rip + windows_files_long_3bf6c0]
.La38a0:
	lea r13, [rbp - 568]
	mov rdi, r13
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r13 + 520]
	mov edx, r14d
	mov r8d, ebx
	call r12
	mov rbx, rax
	mov rdi, qword ptr [r13 + 520]
	cmp rdi, r13
	je .La38e4
	cmp rdi, 65536
	jb .La38e4
	call free
.La38e4:
	mov rax, rbx
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La38f9:
	lea rdi, [rip + aFindfirstchang]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_files_long_3bf6c0], rax
	mov byte ptr [rip + windows_files_byte_3bf6c8], 1
	jmp .La38a0
	.size watch_directory_changes_ansi, . - watch_directory_changes_ansi
.endif

// Converts the strings and calls GetPrivateProfileIntW.
.ifndef FROM_C_get_profile_int_ansi
	.section .text.get_profile_int_ansi,"ax",@progbits
	.globl get_profile_int_ansi
	.type get_profile_int_ansi,@function
get_profile_int_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1640
	mov qword ptr [rbp - 56], rcx
	mov dword ptr [rbp - 44], edx
	mov rbx, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_files_byte_3bf718], 1
	jne .La3cd9
	mov r12, qword ptr [rip + windows_files_long_3bf710]
.La3c07:
	lea r14, [rbp - 584]
	mov rdi, r14
	mov rsi, r13
	mov edx, 4294967295
	call convert_ansi_argument
	mov r14, qword ptr [r14 + 520]
	lea r13, [rbp - 1112]
	mov rdi, r13
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov rbx, qword ptr [r13 + 520]
	lea r15, [rbp - 1640]
	mov rdi, r15
	mov rsi, qword ptr [rbp - 56]
	mov edx, 4294967295
	call convert_ansi_argument
	mov r9, qword ptr [r15 + 520]
	mov rcx, r14
	mov rdx, rbx
	mov r8d, dword ptr [rbp - 44]
	call r12
	mov r14d, eax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La3c8c
	cmp rdi, 65536
	jb .La3c8c
	call free
.La3c8c:
	mov rdi, qword ptr [rbp - 592]
	cmp rdi, r13
	je .La3ca6
	cmp rdi, 65536
	jb .La3ca6
	call free
.La3ca6:
	mov rdi, qword ptr [rbp - 64]
	lea rax, [rbp - 584]
	cmp rdi, rax
	je .La3cc4
	cmp rdi, 65536
	jb .La3cc4
	call free
.La3cc4:
	mov eax, r14d
	add rsp, 1640
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La3cd9:
	lea rdi, [rip + aGetprivateprof_0]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_files_long_3bf710], rax
	mov byte ptr [rip + windows_files_byte_3bf718], 1
	jmp .La3c07
	int3
	.size get_profile_int_ansi, . - get_profile_int_ansi
.endif

// Converts the strings and calls WritePrivateProfileStringW.
.ifndef FROM_C_write_profile_string_ansi
	.section .text.write_profile_string_ansi,"ax",@progbits
	.globl write_profile_string_ansi
	.type write_profile_string_ansi,@function
write_profile_string_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2168
	mov qword ptr [rbp - 56], rcx
	mov r13, rdx
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_files_byte_3bf728], 1
	jne .La3e47
	mov rax, qword ptr [rip + windows_files_long_3bf720]
	mov qword ptr [rbp - 48], rax
.La3d35:
	lea r15, [rbp - 1112]
	mov rdi, r15
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov r14, qword ptr [r15 + 520]
	lea r15, [rbp - 584]
	mov rdi, r15
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov r15, qword ptr [r15 + 520]
	lea rbx, [rbp - 1640]
	mov rdi, rbx
	mov rsi, r13
	mov edx, 4294967295
	call convert_ansi_argument
	mov r13, qword ptr [rbx + 520]
	lea r12, [rbp - 2168]
	mov rdi, r12
	mov rsi, qword ptr [rbp - 56]
	mov edx, 4294967295
	call convert_ansi_argument
	mov r9, qword ptr [r12 + 520]
	mov rcx, r14
	mov rdx, r15
	mov r8, r13
	call qword ptr [rbp - 48]
	mov r15d, eax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La3dd9
	cmp rdi, 65536
	jb .La3dd9
	call free
.La3dd9:
	mov rdi, qword ptr [rbp - 1120]
	cmp rdi, rbx
	je .La3df3
	cmp rdi, 65536
	jb .La3df3
	call free
.La3df3:
	mov rdi, qword ptr [rbp - 64]
	lea rax, [rbp - 584]
	cmp rdi, rax
	je .La3e11
	cmp rdi, 65536
	jb .La3e11
	call free
.La3e11:
	mov rdi, qword ptr [rbp - 592]
	lea rax, [rbp - 1112]
	cmp rdi, rax
	je .La3e32
	cmp rdi, 65536
	jb .La3e32
	call free
.La3e32:
	mov eax, r15d
	add rsp, 2168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La3e47:
	lea rdi, [rip + aWriteprivatepr_0]
	call find_builtin_windows_function
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rip + windows_files_long_3bf720], rax
	mov byte ptr [rip + windows_files_byte_3bf728], 1
	jmp .La3d35
	.size write_profile_string_ansi, . - write_profile_string_ansi
.endif

// Converts both paths and calls CreateDirectoryExW.
.ifndef FROM_C_create_directory_ex_ansi
	.section .text.create_directory_ex_ansi,"ax",@progbits
	.globl create_directory_ex_ansi
	.type create_directory_ex_ansi,@function
create_directory_ex_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov rbx, rdx
	mov r15, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_files_byte_3bf7d8], 1
	jne .La46b2
	mov r12, qword ptr [rip + windows_files_long_3bf7d0]
.La461f:
	lea r14, [rbp - 568]
	mov rdi, r14
	mov rsi, r13
	mov edx, 4294967295
	call convert_ansi_argument
	mov r13, qword ptr [r14 + 520]
	lea r14, [rbp - 1096]
	mov rdi, r14
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r14 + 520]
	mov rcx, r13
	mov r8, rbx
	call r12
	mov ebx, eax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La4680
	cmp rdi, 65536
	jb .La4680
	call free
.La4680:
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rbp - 568]
	cmp rdi, rax
	je .La469e
	cmp rdi, 65536
	jb .La469e
	call free
.La469e:
	mov eax, ebx
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La46b2:
	lea rdi, [rip + aCreatedirector_0]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_files_long_3bf7d0], rax
	mov byte ptr [rip + windows_files_byte_3bf7d8], 1
	jmp .La461f
	.size create_directory_ex_ansi, . - create_directory_ex_ansi
.endif

// Converts both paths and calls CopyFileExW.
.ifndef FROM_C_copy_file_ex_ansi
	.section .text.copy_file_ex_ansi,"ax",@progbits
	.globl copy_file_ex_ansi
	.type copy_file_ex_ansi,@function
copy_file_ex_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1144
	mov dword ptr [rbp - 44], r9d
	mov qword ptr [rbp - 56], r8
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], rdx
	mov r14, rsi
	mov r15, rdi
	cmp byte ptr [rip + windows_files_byte_3bf7e8], 1
	jne .La47b4
	mov rbx, qword ptr [rip + windows_files_long_3bf7e0]
.La4712:
	lea r13, [rbp - 600]
	mov rdi, r13
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov r15, qword ptr [r13 + 520]
	lea r12, [rbp - 1128]
	mov rdi, r12
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r12 + 520]
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rsp + 40], eax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rsp + 32], rax
	mov rcx, r15
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 72]
	call rbx
	mov ebx, eax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La4789
	cmp rdi, 65536
	jb .La4789
	call free
.La4789:
	mov rdi, qword ptr [rbp - 80]
	cmp rdi, r13
	je .La47a0
	cmp rdi, 65536
	jb .La47a0
	call free
.La47a0:
	mov eax, ebx
	add rsp, 1144
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La47b4:
	lea rdi, [rip + aCopyfileexw]
	call find_builtin_windows_function
	mov rbx, rax
	mov qword ptr [rip + windows_files_long_3bf7e0], rax
	mov byte ptr [rip + windows_files_byte_3bf7e8], 1
	jmp .La4712
	.size copy_file_ex_ansi, . - copy_file_ex_ansi
.endif

// Converts the path and calls GetDiskFreeSpaceExW.
.ifndef FROM_C_get_disk_space_ex_ansi
	.section .text.get_disk_space_ex_ansi,"ax",@progbits
	.globl get_disk_space_ex_ansi
	.type get_disk_space_ex_ansi,@function
get_disk_space_ex_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov qword ptr [rbp - 48], rcx
	mov rbx, rdx
	mov r15, rsi
	mov r12, rdi
	cmp byte ptr [rip + windows_files_byte_3bf7f8], 1
	jne .La4862
	mov r13, qword ptr [rip + windows_files_long_3bf7f0]
.La4807:
	lea r14, [rbp - 576]
	mov rdi, r14
	mov rsi, r12
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r14 + 520]
	mov rdx, r15
	mov r8, rbx
	mov r9, qword ptr [rbp - 48]
	call r13
	mov ebx, eax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La484e
	cmp rdi, 65536
	jb .La484e
	call free
.La484e:
	mov eax, ebx
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La4862:
	lea rdi, [rip + aGetdiskfreespa]
	call find_builtin_windows_function
	mov r13, rax
	mov qword ptr [rip + windows_files_long_3bf7f0], rax
	mov byte ptr [rip + windows_files_byte_3bf7f8], 1
	jmp .La4807
	int3
	.size get_disk_space_ex_ansi, . - get_disk_space_ex_ansi
.endif

// Converts the path and calls GetDiskFreeSpaceW.
.ifndef FROM_C_get_disk_space_ansi
	.section .text.get_disk_space_ansi,"ax",@progbits
	.globl get_disk_space_ansi
	.type get_disk_space_ansi,@function
get_disk_space_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 584
	mov r15, r8
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 48], rdx
	mov r12, rsi
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3bf808], 1
	jne .La4918
	mov r13, qword ptr [rip + windows_files_long_3bf800]
.La48b7:
	lea r14, [rbp - 584]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r14 + 520]
	mov qword ptr [rsp + 32], r15
	mov rdx, r12
	mov r8, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 56]
	call r13
	mov ebx, eax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La4904
	cmp rdi, 65536
	jb .La4904
	call free
.La4904:
	mov eax, ebx
	add rsp, 584
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La4918:
	lea rdi, [rip + aGetdiskfreespa_0]
	call find_builtin_windows_function
	mov r13, rax
	mov qword ptr [rip + windows_files_long_3bf800], rax
	mov byte ptr [rip + windows_files_byte_3bf808], 1
	jmp .La48b7
	int3
	.size get_disk_space_ansi, . - get_disk_space_ansi
.endif

// Converts the path and calls GetDriveTypeW.
.ifndef FROM_C_get_drive_type_ansi
	.section .text.get_drive_type_ansi,"ax",@progbits
	.globl get_drive_type_ansi
	.type get_drive_type_ansi,@function
get_drive_type_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 568
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3bf818], 1
	jne .La49a8
	mov r14, qword ptr [rip + windows_files_long_3bf810]
.La495b:
	lea r15, [rbp - 552]
	mov rdi, r15
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r15 + 520]
	call r14
	mov ebx, eax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La4998
	cmp rdi, 65536
	jb .La4998
	call free
.La4998:
	mov eax, ebx
	add rsp, 568
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.La49a8:
	lea rdi, [rip + aGetdrivetypew]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + windows_files_long_3bf810], rax
	mov byte ptr [rip + windows_files_byte_3bf818], 1
	jmp .La495b
	int3
	.size get_drive_type_ansi, . - get_drive_type_ansi
.endif

// Converts the path and calls GetCompressedFileSizeW.
.ifndef FROM_C_get_compressed_size_ansi
	.section .text.get_compressed_size_ansi,"ax",@progbits
	.globl get_compressed_size_ansi
	.type get_compressed_size_ansi,@function
get_compressed_size_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 560
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_files_byte_3bf828], 1
	jne .La4a44
	mov r15, qword ptr [rip + windows_files_long_3bf820]
.La49f0:
	lea r12, [rbp - 560]
	mov rdi, r12
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r12 + 520]
	mov rdx, rbx
	call r15
	mov ebx, eax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La4a32
	cmp rdi, 65536
	jb .La4a32
	call free
.La4a32:
	mov eax, ebx
	add rsp, 560
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La4a44:
	lea rdi, [rip + aGetcompressedf]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_files_long_3bf820], rax
	mov byte ptr [rip + windows_files_byte_3bf828], 1
	jmp .La49f0
	int3
	.size get_compressed_size_ansi, . - get_compressed_size_ansi
.endif

// Returns GetCurrentDirectoryW's result as UTF-8.
.ifndef FROM_C_get_current_directory_ansi
	.section .text.get_current_directory_ansi,"ax",@progbits
	.globl get_current_directory_ansi
	.type get_current_directory_ansi,@function
get_current_directory_ansi:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 560
	mov r14, rsi
	mov ebx, edi
	cmp byte ptr [rip + windows_files_byte_3bf858], 1
	jne .La4d70
	mov rax, qword ptr [rip + windows_files_long_3bf850]
.La4d2f:
	lea rdx, [rbp - 544]
	mov ecx, 260
	call rax
	lea edx, [rax - 260]
	xor ecx, ecx
	cmp edx, 4294967037
	jb .La4d62
	lea rdi, [rbp - 544]
	mov esi, eax
	mov rdx, r14
	mov ecx, ebx
	call copy_wide_result_ansi
	mov ecx, eax
.La4d62:
	mov eax, ecx
	add rsp, 560
	pop rbx
	pop r14
	pop rbp
	ret
.La4d70:
	lea rdi, [rip + aGetcurrentdire]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3bf850], rax
	mov byte ptr [rip + windows_files_byte_3bf858], 1
	jmp .La4d2f
	.size get_current_directory_ansi, . - get_current_directory_ansi
.endif

// Returns GetTempPathW's result as UTF-8.
.ifndef FROM_C_get_temp_path_ansi
	.section .text.get_temp_path_ansi,"ax",@progbits
	.globl get_temp_path_ansi
	.type get_temp_path_ansi,@function
get_temp_path_ansi:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 560
	mov r14, rsi
	mov ebx, edi
	cmp byte ptr [rip + windows_files_byte_3bf868], 1
	jne .La4e7b
	mov rax, qword ptr [rip + windows_files_long_3bf860]
.La4e3a:
	lea rdx, [rbp - 544]
	mov ecx, 260
	call rax
	lea edx, [rax - 260]
	xor ecx, ecx
	cmp edx, 4294967037
	jb .La4e6d
	lea rdi, [rbp - 544]
	mov esi, eax
	mov rdx, r14
	mov ecx, ebx
	call copy_wide_result_ansi
	mov ecx, eax
.La4e6d:
	mov eax, ecx
	add rsp, 560
	pop rbx
	pop r14
	pop rbp
	ret
.La4e7b:
	lea rdi, [rip + aGettemppathw]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3bf860], rax
	mov byte ptr [rip + windows_files_byte_3bf868], 1
	jmp .La4e3a
	.size get_temp_path_ansi, . - get_temp_path_ansi
.endif

// Calls GetTempFileNameW with converted strings.
.ifndef FROM_C_get_temp_file_name_ansi
	.section .text.get_temp_file_name_ansi,"ax",@progbits
	.globl get_temp_file_name_ansi
	.type get_temp_file_name_ansi,@function
get_temp_file_name_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1624
	mov qword ptr [rbp - 48], rcx
	mov r14d, edx
	mov r12, rsi
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3bf878], 1
	jne .La4f98
	mov r13, qword ptr [rip + windows_files_long_3bf870]
.La4ecc:
	lea r15, [rbp - 1104]
	mov rdi, r15
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov rbx, qword ptr [r15 + 520]
	lea r15, [rbp - 1632]
	mov rdi, r15
	mov rsi, r12
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r15 + 520]
	lea r9, [rbp - 576]
	mov rcx, rbx
	mov r8d, r14d
	call r13
	mov r14d, eax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La4f35
	cmp rdi, 65536
	jb .La4f35
	call free
.La4f35:
	mov rdi, qword ptr [rbp - 584]
	lea rax, [rbp - 1104]
	cmp rdi, rax
	je .La4f56
	cmp rdi, 65536
	jb .La4f56
	call free
.La4f56:
	test r14d, r14d
	je .La4f83
	xor esi, esi
.La4f5d:
	cmp word ptr [rbp + 2*rsi - 576], 0
	lea rsi, [rsi + 1]
	jne .La4f5d
	dec esi
	lea rdi, [rbp - 576]
	mov rdx, qword ptr [rbp - 48]
	mov ecx, 260
	call copy_wide_result_ansi
.La4f83:
	mov eax, r14d
	add rsp, 1624
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La4f98:
	lea rdi, [rip + aGettempfilenam]
	call find_builtin_windows_function
	mov r13, rax
	mov qword ptr [rip + windows_files_long_3bf870], rax
	mov byte ptr [rip + windows_files_byte_3bf878], 1
	jmp .La4ecc
	.size get_temp_file_name_ansi, . - get_temp_file_name_ansi
.endif

// Returns GetFinalPathNameByHandleW's result as UTF-8.
.ifndef FROM_C_get_final_path_name_ansi
	.section .text.get_final_path_name_ansi,"ax",@progbits
	.globl get_final_path_name_ansi
	.type get_final_path_name_ansi,@function
get_final_path_name_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 560
	mov r15d, ecx
	mov ebx, edx
	mov r14, rsi
	mov r12, rdi
	cmp byte ptr [rip + windows_files_byte_3bf898], 1
	jne .La50b3
	mov rax, qword ptr [rip + windows_files_long_3bf890]
.La5067:
	lea rdx, [rbp - 560]
	mov rcx, r12
	mov r8d, 260
	mov r9d, r15d
	call rax
	lea edx, [rax - 260]
	xor ecx, ecx
	cmp edx, 4294967037
	jb .La50a1
	lea rdi, [rbp - 560]
	mov esi, eax
	mov rdx, r14
	mov ecx, ebx
	call copy_wide_result_ansi
	mov ecx, eax
.La50a1:
	mov eax, ecx
	add rsp, 560
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La50b3:
	lea rdi, [rip + aGetfinalpathna]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3bf890], rax
	mov byte ptr [rip + windows_files_byte_3bf898], 1
	jmp .La5067
	.size get_final_path_name_ansi, . - get_final_path_name_ansi
.endif

// Calls GetFullPathNameW and returns the path and name part.
.ifndef FROM_C_get_full_path_name_ansi
	.section .text.get_full_path_name_ansi,"ax",@progbits
	.globl get_full_path_name_ansi
	.type get_full_path_name_ansi,@function
get_full_path_name_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov qword ptr [rbp - 48], rcx
	mov r14, rdx
	mov r15d, esi
	mov r12, rdi
	cmp byte ptr [rip + windows_files_byte_3bf8a8], 1
	jne .La51bb
	mov rbx, qword ptr [rip + windows_files_long_3bf8a0]
.La5104:
	lea r13, [rbp - 1104]
	mov rdi, r13
	mov rsi, r12
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r13 + 520]
	xor r12d, r12d
	lea r8, [rbp - 576]
	mov edx, 260
	xor r9d, r9d
	call rbx
	lea ecx, [rax - 260]
	cmp ecx, 4294967037
	mov rbx, r14
	jb .La515e
	lea rdi, [rbp - 576]
	mov esi, eax
	mov rdx, rbx
	mov ecx, r15d
	call copy_wide_result_ansi
	mov r12d, eax
.La515e:
	mov rdi, qword ptr [rbp - 584]
	cmp rdi, r13
	mov r14, qword ptr [rbp - 48]
	je .La517c
	cmp rdi, 65536
	jb .La517c
	call free
.La517c:
	cmp r12d, r15d
	jae .La51a6
	test r14, r14
	je .La51a6
	test r12d, r12d
	je .La51a6
	mov rdi, rbx
	mov esi, 92
	call strrchr
	lea rcx, [rax + 1]
	test rax, rax
	cmove rcx, rbx
	mov qword ptr [r14], rcx
.La51a6:
	mov eax, r12d
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La51bb:
	lea rdi, [rip + aGetfullpathnam]
	call find_builtin_windows_function
	mov rbx, rax
	mov qword ptr [rip + windows_files_long_3bf8a0], rax
	mov byte ptr [rip + windows_files_byte_3bf8a8], 1
	jmp .La5104
	.size get_full_path_name_ansi, . - get_full_path_name_ansi
.endif

// Reads an INI setting through GetPrivateProfileStringW and converts the result to narrow text.
.ifndef FROM_C_GetPrivateProfileStringA
	.section .text.GetPrivateProfileStringA,"ax",@progbits
	.globl GetPrivateProfileStringA
	.type GetPrivateProfileStringA,@function
GetPrivateProfileStringA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2216
	mov r12, r9
	mov r14d, r8d
	mov r15, rsi
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3bf8b8], 0
	je .La53cd
.La520a:
	xor r13d, r13d
	test rcx, rcx
	je .La53b8
	test r14d, r14d
	je .La53b8
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 96], r12
	mov qword ptr [rbp - 56], rcx
	mov edi, r14d
	add rdi, rdi
	call malloc
	test rax, rax
	je .La53b8
	mov r12, rax
	test rbx, rbx
	sete byte ptr [rbp - 41]
	test r15, r15
	sete byte ptr [rbp - 42]
	mov rax, qword ptr [rip + windows_files_long_3bf8b0]
	mov qword ptr [rbp - 80], rax
	lea r13, [rbp - 624]
	mov rdi, r13
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov rax, qword ptr [r13 + 520]
	mov qword ptr [rbp - 72], rax
	lea r13, [rbp - 1680]
	mov rdi, r13
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov rax, qword ptr [r13 + 520]
	mov qword ptr [rbp - 64], rax
	lea rbx, [rbp - 1152]
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 88]
	mov edx, 4294967295
	call convert_ansi_argument
	mov r15, qword ptr [rbx + 520]
	lea rbx, [rbp - 2208]
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 96]
	mov edx, 4294967295
	call convert_ansi_argument
	mov rax, qword ptr [rbx + 520]
	mov qword ptr [rsp + 40], rax
	mov dword ptr [rsp + 32], r14d
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	mov r8, r15
	mov r9, r12
	call qword ptr [rbp - 80]
	mov r15d, eax
	mov rdi, qword ptr [rbx + 520]
	cmp rdi, rbx
	je .La5315
	cmp rdi, 65536
	jb .La5315
	call free
.La5315:
	mov rdi, qword ptr [rbp - 632]
	lea rax, [rbp - 1152]
	cmp rdi, rax
	je .La5336
	cmp rdi, 65536
	jb .La5336
	call free
.La5336:
	mov rdi, qword ptr [rbp - 1160]
	cmp rdi, r13
	mov bl, byte ptr [rbp - 41]
	je .La5353
	cmp rdi, 65536
	jb .La5353
	call free
.La5353:
	or bl, byte ptr [rbp - 42]
	mov rdi, qword ptr [rbp - 104]
	lea rax, [rbp - 624]
	cmp rdi, rax
	je .La5374
	cmp rdi, 65536
	jb .La5374
	call free
.La5374:
	cmp r14d, 2
	setae al
	and bl, al
	movzx ebx, bl
	sub r14d, ebx
	lea r8, [rbp - 624]
	mov rdi, r12
	mov esi, r15d
	mov r15, qword ptr [rbp - 56]
	mov rdx, r15
	mov ecx, r14d
	call narrow_into_limited_buffer
	mov r13d, eax
	cmp bl, 1
	jne .La53b0
	lea eax, [r13 + 1]
	mov byte ptr [r15 + rax], 0
.La53b0:
	mov rdi, r12
	call free
.La53b8:
	mov eax, r13d
	add rsp, 2216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La53cd:
	lea rdi, [rip + aGetprivateprof]
	mov qword ptr [rbp - 56], rcx
	mov r13, rdx
	call find_builtin_windows_function
	mov rdx, r13
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rip + windows_files_long_3bf8b0], rax
	mov byte ptr [rip + windows_files_byte_3bf8b8], 1
	jmp .La520a
	.size GetPrivateProfileStringA, . - GetPrivateProfileStringA
.endif

// Starts a file search through FindFirstFileW with a converted pattern and result.
.ifndef FROM_C_FindFirstFileA
	.section .text.FindFirstFileA,"ax",@progbits
	.globl FindFirstFileA
	.type FindFirstFileA,@function
FindFirstFileA:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_a548b
inside_a548b:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 1152
	mov rbx, rdx
	mov r14, rdi
	cmp byte ptr [rip + windows_files_byte_3bf8d8], 1
	jne .La5522
	mov r15, qword ptr [rip + windows_files_long_3bf8d0]
.La54b3:
	lea r12, [rbp - 1152]
	mov rdi, r12
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r12 + 520]
	lea rdx, [rbp - 624]
	call r15
	mov r14, rax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La54fa
	cmp rdi, 65536
	jb .La54fa
	call free
.La54fa:
	cmp r14, -1
	je .La550f
	lea rdi, [rbp - 624]
	mov rsi, rbx
	call convert_find_data_to_narrow
.La550f:
	mov rax, r14
	add rsp, 1152
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La5522:
	lea rdi, [rip + aFindfirstfilew]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_files_long_3bf8d0], rax
	mov byte ptr [rip + windows_files_byte_3bf8d8], 1
	jmp .La54b3
	.size FindFirstFileA, . - FindFirstFileA
.endif

// Copies a wide file search record into the narrow one, converting the file name.
.ifndef FROM_C_convert_find_data_to_narrow
	.section .text.convert_find_data_to_narrow,"ax",@progbits
	.globl convert_find_data_to_narrow
	.type convert_find_data_to_narrow,@function
convert_find_data_to_narrow:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 28]
	movups xmmword ptr [rsi + 28], xmm2
	movups xmmword ptr [rsi + 16], xmm1
	movups xmmword ptr [rsi], xmm0
	add rdi, 44
	mov esi, 4294967295
	mov rax, rdi
.La556f:
	inc esi
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .La556f
	lea rdx, [rbx + 44]
	lea r8, [rbp - 9]
	mov ecx, 260
	call narrow_into_limited_buffer
	mov byte ptr [rbx + 304], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size convert_find_data_to_narrow, . - convert_find_data_to_narrow
.endif

// Gets the next search result through FindNextFileW and converts it to narrow form.
.ifndef FROM_C_FindNextFileA
	.section .text.FindNextFileA,"ax",@progbits
	.globl FindNextFileA
	.type FindNextFileA,@function
FindNextFileA:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 624
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_files_byte_3bf8e8], 1
	jne .La55f3
	mov rax, qword ptr [rip + windows_files_long_3bf8e0]
.La55bf:
	lea rdx, [rbp - 608]
	mov rcx, r14
	call rax
	test eax, eax
	je .La55e5
	lea rdi, [rbp - 608]
	mov rsi, rbx
	call convert_find_data_to_narrow
	mov eax, 1
	jmp .La55e7
.La55e5:
	xor eax, eax
.La55e7:
	add rsp, 624
	pop rbx
	pop r14
	pop rbp
	ret
.La55f3:
	lea rdi, [rip + aFindnextfilew]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3bf8e0], rax
	mov byte ptr [rip + windows_files_byte_3bf8e8], 1
	jmp .La55bf
	.size FindNextFileA, . - FindNextFileA
.endif

// Writes status and byte count into an OVERLAPPED, signals its event and queues a completion.
.ifndef FROM_C_complete_overlapped_operation
	.section .text.complete_overlapped_operation,"ax",@progbits
	.globl complete_overlapped_operation
	.type complete_overlapped_operation,@function
complete_overlapped_operation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rsi
	mov r15, rdi
	mov r13d, edx
	mov qword ptr [rsi], r13
	mov dword ptr [rbp - 44], ecx
	mov eax, ecx
	mov qword ptr [rsi + 8], rax
	mov rbx, qword ptr [rsi + 24]
	mov r12, rbx
	and r12, -2
	je .La63f4
	cmp byte ptr [rip + windows_files_byte_3bf988], 1
	jne .La647b
	mov rax, qword ptr [rip + windows_files_long_3bf980]
.La63ef:
	mov rcx, r12
	call rax
.La63f4:
	mov rdi, r15
	call get_file_handle_binding
	test rax, rax
	je .La646c
	test bl, 1
	jne .La646c
	mov r12, rax
	mov rdi, qword ptr [rax]
	test rdi, rdi
	je .La646c
	call look_up_handle_object
	test rax, rax
	je .La646c
	mov r15, rax
	cmp dword ptr [rax], 1448083465
	jne .La646c
	mov rbx, qword ptr [r12 + 8]
	mov edi, 40
	call malloc
	test rax, rax
	je .La646c
	mov qword ptr [rax], 0
	mov qword ptr [rax + 8], rbx
	mov qword ptr [rax + 16], r14
	mov qword ptr [rax + 24], r13
	mov ecx, dword ptr [rbp - 44]
	mov dword ptr [rax + 32], ecx
	mov rcx, qword ptr [r15 + 32]
	mov rdx, r15
	add rdx, 24
	test rcx, rcx
	cmovne rdx, rcx
	mov qword ptr [rdx], rax
	mov qword ptr [r15 + 32], rax
.La646c:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La647b:
	lea rdi, [rip + aSetevent]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3bf980], rax
	mov byte ptr [rip + windows_files_byte_3bf988], 1
	jmp .La63ef
	.size complete_overlapped_operation, . - complete_overlapped_operation
.endif

// Returns a table of names used by the function lookup.
.ifndef FROM_C_get_file_export_table
	.section .text.get_file_export_table,"ax",@progbits
	.globl get_file_export_table
	.type get_file_export_table,@function
get_file_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_files_pointer_1ee3e0]
	pop rbp
	ret
	int3
	lea rax, [rip + CreateIoCompletionPort]
	jmp inside_434d7
	lea rax, [rip + PostQueuedCompletionStatus]
	jmp inside_434d7
	lea rax, [rip + GetQueuedCompletionStatus]
	jmp inside_434d7
	lea rax, [rip + GetQueuedCompletionStatusEx]
	jmp inside_434d7
	lea rax, [rip + GetOverlappedResult]
	jmp inside_434d7
	lea rax, [rip + do_nothing_for_file_call]
	jmp inside_434d7
	lea rax, [rip + CancelIoEx]
	jmp inside_434d7
	lea rax, [rip + CancelSynchronousIo]
	jmp inside_434d7
	.size get_file_export_table, . - get_file_export_table
.endif

// Forwards a directory change request to a shared routine.
.ifndef FROM_C_ReadDirectoryChangesW
	.section .text.ReadDirectoryChangesW,"ax",@progbits
	.globl ReadDirectoryChangesW
	.type ReadDirectoryChangesW,@function
ReadDirectoryChangesW:
	lea rax, [rip + watch_directory_without_changes]
	jmp call_function_with_windows_args
	.size ReadDirectoryChangesW, . - ReadDirectoryChangesW
.endif

// Forwards an extended directory change request to a shared routine.
.ifndef FROM_C_ReadDirectoryChangesExW
	.section .text.ReadDirectoryChangesExW,"ax",@progbits
	.globl ReadDirectoryChangesExW
	.type ReadDirectoryChangesExW,@function
ReadDirectoryChangesExW:
	lea rax, [rip + forward_directory_watch_request]
	jmp call_function_with_windows_args
	lea rax, [rip + refuse_file_call_unsupported]
	jmp inside_434d7
	lea rax, [rip + refuse_query_with_three_outputs]
	jmp inside_434d7
	lea rax, [rip + refuse_file_call_bad_handle]
	jmp inside_434d7
	lea rax, [rip + refuse_second_unsupported_call]
	jmp inside_434d7
	.size ReadDirectoryChangesExW, . - ReadDirectoryChangesExW
.endif

// Creates a completion port or ties a file handle to one.
.ifndef FROM_C_CreateIoCompletionPort
	.section .text.CreateIoCompletionPort,"ax",@progbits
	.globl CreateIoCompletionPort
	.type CreateIoCompletionPort,@function
CreateIoCompletionPort:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdx
	mov rbx, rsi
	cmp rdi, -1
	je .La65ab
	call get_file_handle_binding
	mov r12d, 87
	test rax, rax
	je .La6631
	mov r15, rax
	cmp qword ptr [rax], 0
	jne .La6631
	test rbx, rbx
	je .La65be
	mov rdi, rbx
	call look_up_handle_object
	test rax, rax
	je .La6631
	cmp dword ptr [rax], 1448083465
	je .La661d
	jmp .La6631
.La65ab:
	mov r12d, 87
	xor r15d, r15d
	test rbx, rbx
	mov ebx, 0
	jne .La6633
.La65be:
	mov edi, 48
	call malloc
	mov r12d, 8
	test rax, rax
	je .La6631
	mov rbx, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 24], xmm0
	movups xmmword ptr [rax + 8], xmm0
	mov qword ptr [rax + 40], 0
	movabs rax, 5743050761
	mov qword ptr [rbx], rax
	mov rdi, rbx
	call store_object_in_free_slot
	test al, al
	je .La6629
	lea rax, [rip + free_completion_packets]
	mov qword ptr [rbx + 8], rax
	mov rdi, rbx
	call find_handle_of_object
	mov rbx, rax
	test r15, r15
	je .La6624
.La661d:
	mov qword ptr [r15], rbx
	mov qword ptr [r15 + 8], r14
.La6624:
	xor r12d, r12d
	jmp .La6633
.La6629:
	mov rdi, rbx
	call free
.La6631:
	xor ebx, ebx
.La6633:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r12d
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size CreateIoCompletionPort, . - CreateIoCompletionPort
.endif

// Frees every packet queued on a completion port.
.ifndef FROM_C_free_completion_packets
	.section .text.free_completion_packets,"ax",@progbits
	.globl free_completion_packets
	.type free_completion_packets,@function
free_completion_packets:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 24]
.La6658:
	test rdi, rdi
	je .La666f
	mov rax, qword ptr [rdi]
	mov qword ptr [rbx + 24], rax
	call free
	mov rdi, qword ptr [rbx + 24]
	jmp .La6658
.La666f:
	mov qword ptr [rbx + 32], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size free_completion_packets, . - free_completion_packets
.endif

// Appends a completion packet to a completion port.
.ifndef FROM_C_PostQueuedCompletionStatus
	.section .text.PostQueuedCompletionStatus,"ax",@progbits
	.globl PostQueuedCompletionStatus
	.type PostQueuedCompletionStatus,@function
PostQueuedCompletionStatus:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rcx
	mov r12, rdx
	mov r14d, esi
	call look_up_handle_object
	test rax, rax
	je .La66ea
	mov rbx, rax
	cmp dword ptr [rax], 1448083465
	jne .La66ea
	mov edi, 40
	call malloc
	test rax, rax
	je .La66fd
	xor r13d, r13d
	mov qword ptr [rax], r13
	mov qword ptr [rax + 8], r12
	mov qword ptr [rax + 16], r15
	mov qword ptr [rax + 24], r13
	mov dword ptr [rax + 32], r14d
	mov rcx, qword ptr [rbx + 32]
	mov rdx, rbx
	add rdx, 24
	test rcx, rcx
	cmovne rdx, rcx
	mov qword ptr [rdx], rax
	mov qword ptr [rbx + 32], rax
	jmp .La6703
.La66ea:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor ebx, ebx
	jmp .La6717
.La66fd:
	mov r13d, 8
.La6703:
	xor ebx, ebx
	test rax, rax
	setne bl
	call get_current_thread_block
	mov dword ptr [rax + 7820], r13d
.La6717:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size PostQueuedCompletionStatus, . - PostQueuedCompletionStatus
.endif

// Waits for one completion packet and returns its bytes, key and overlapped.
.ifndef FROM_C_GetQueuedCompletionStatus
	.section .text.GetQueuedCompletionStatus,"ax",@progbits
	.globl GetQueuedCompletionStatus
	.type GetQueuedCompletionStatus,@function
GetQueuedCompletionStatus:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test rsi, rsi
	je .La67d2
	mov r14, rdx
	test rdx, rdx
	je .La67d2
	mov rbx, rcx
	test rcx, rcx
	je .La67d2
	mov r15, rsi
	mov qword ptr [rbx], 0
	mov esi, r8d
	call wait_for_completion_packet
	test rax, rax
	je .La67e1
	mov rdi, qword ptr [rax + 24]
	mov rcx, qword ptr [rdi]
	mov rdx, qword ptr [rdi + 8]
	mov qword ptr [rbp - 56], rdx
	mov rdx, qword ptr [rdi + 16]
	mov qword ptr [rbp - 48], rdx
	mov r12, qword ptr [rdi + 24]
	mov r13d, dword ptr [rdi + 32]
	mov qword ptr [rax + 24], rcx
	test rcx, rcx
	jne .La679d
	mov qword ptr [rax + 32], 0
.La679d:
	call free
	mov dword ptr [r15], r13d
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [r14], rax
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx], rax
	xor eax, eax
	mov r14d, 0
	test r12, r12
	je .La67fc
	mov ecx, 3221225489
	cmp r12, rcx
	jne .La67e5
	mov r14d, 38
	jmp .La67fc
.La67d2:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.La67e1:
	xor ebx, ebx
	jmp .La6814
.La67e5:
	mov ecx, 3221225760
	cmp r12, rcx
	mov ecx, 995
	mov r14d, 5
	cmove r14d, ecx
.La67fc:
	xor ebx, ebx
	test r12, r12
	sete bl
	cmove r14d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.La6814:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size GetQueuedCompletionStatus, . - GetQueuedCompletionStatus
.endif

// Checks the port handle and waits until a packet is there or the time runs out.
.ifndef FROM_C_wait_for_completion_packet
	.section .text.wait_for_completion_packet,"ax",@progbits
	.globl wait_for_completion_packet
	.type wait_for_completion_packet,@function
wait_for_completion_packet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r15d, esi
	mov r14, rdi
	call look_up_handle_object
	test rax, rax
	je .La68de
	mov rbx, rax
	cmp dword ptr [rax], 1448083465
	jne .La68de
	lea rsi, [rbp - 40]
	mov qword ptr [rsi], r14
	mov qword ptr [rsi + 8], rbx
	inc dword ptr [rbx + 4]
	lea rdi, [rip + is_completion_wait_over]
	mov edx, r15d
	call wait_until_condition_true
	mov r15d, eax
	mov rdi, r14
	call look_up_handle_object
	dec dword ptr [rbx + 4]
	je .La68b9
	cmp rax, rbx
	sete al
	mov ecx, 258
	mov r14d, 735
	cmove r14d, ecx
	and al, r15b
	cmp al, 1
	jne .La68d0
	cmp qword ptr [rbx + 24], 0
	mov r14d, 258
	jne .La68ef
	jmp .La68d0
.La68ad:
	mov rax, qword ptr [rdi]
	mov qword ptr [rbx + 24], rax
	call free
.La68b9:
	mov rdi, qword ptr [rbx + 24]
	test rdi, rdi
	jne .La68ad
	mov rdi, rbx
	call free
	mov r14d, 735
.La68d0:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	jmp .La68ed
.La68de:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.La68ed:
	xor ebx, ebx
.La68ef:
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size wait_for_completion_packet, . - wait_for_completion_packet
.endif

// Wait condition: a packet is queued or the port handle has changed.
.ifndef FROM_C_is_completion_wait_over
	.section .text.is_completion_wait_over,"ax",@progbits
	.globl is_completion_wait_over
	.type is_completion_wait_over,@function
is_completion_wait_over:
	mov rcx, qword ptr [rdi + 8]
	mov al, 1
	cmp qword ptr [rcx + 24], 0
	.byte 0x74,0x01
	ret
	.size is_completion_wait_over, . - is_completion_wait_over
.endif

// Tests whether a handle no longer refers to the same completion port.
.ifndef FROM_C_has_completion_port_closed
	.section .text.has_completion_port_closed,"ax",@progbits
	.globl has_completion_port_closed
	.type has_completion_port_closed,@function
has_completion_port_closed:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	call look_up_handle_object
	cmp rax, qword ptr [rbx + 8]
	setne al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size has_completion_port_closed, . - has_completion_port_closed
.endif

// Waits and returns several completion packets at once.
.ifndef FROM_C_GetQueuedCompletionStatusEx
	.section .text.GetQueuedCompletionStatusEx,"ax",@progbits
	.globl GetQueuedCompletionStatusEx
	.type GetQueuedCompletionStatusEx,@function
GetQueuedCompletionStatusEx:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 48], 87
	test rsi, rsi
	je .La6a1a
	mov r14d, edx
	mov dword ptr [rbp - 44], 0
	test edx, edx
	je .La6a21
	test rcx, rcx
	je .La6a21
	mov r12, rsi
	mov dword ptr [rcx], 0
	mov esi, r8d
	mov rbx, rcx
	call wait_for_completion_packet
	test rax, rax
	je .La6a16
	mov dword ptr [rbp - 44], 1
	mov dword ptr [rbp - 48], 0
	cmp dword ptr [rbx], r14d
	jae .La6a21
	mov dword ptr [rbp - 52], r14d
.La699e:
	mov rdi, qword ptr [rax + 24]
	test rdi, rdi
	je .La6a21
	mov rcx, qword ptr [rdi]
	mov rdx, qword ptr [rdi + 8]
	mov qword ptr [rbp - 64], rdx
	mov r15, qword ptr [rdi + 16]
	mov r13, qword ptr [rdi + 24]
	mov edx, dword ptr [rdi + 32]
	mov dword ptr [rbp - 56], edx
	mov qword ptr [rax + 24], rcx
	test rcx, rcx
	jne .La69d1
	mov qword ptr [rax + 32], 0
.La69d1:
	mov r14, rax
	call free
	mov rax, r14
	mov edx, dword ptr [rbx]
	shl rdx, 5
	mov rsi, qword ptr [rbp - 64]
	mov qword ptr [r12 + rdx], rsi
	mov qword ptr [r12 + rdx + 8], r15
	mov qword ptr [r12 + rdx + 16], r13
	mov esi, dword ptr [rbp - 56]
	mov dword ptr [r12 + rdx + 24], esi
	mov dword ptr [r12 + rdx + 28], 0
	mov edx, dword ptr [rbx]
	inc edx
	mov dword ptr [rbx], edx
	mov r14d, dword ptr [rbp - 52]
	cmp edx, r14d
	jb .La699e
	jmp .La6a21
.La6a16:
	xor eax, eax
	jmp .La6a32
.La6a1a:
	mov dword ptr [rbp - 44], 0
.La6a21:
	call get_current_thread_block
	mov ecx, dword ptr [rbp - 48]
	mov dword ptr [rax + 7820], ecx
	mov eax, dword ptr [rbp - 44]
.La6a32:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size GetQueuedCompletionStatusEx, . - GetQueuedCompletionStatusEx
.endif

// Returns byte count and error of an overlapped operation, optionally waiting.
.ifndef FROM_C_GetOverlappedResult
	.section .text.GetOverlappedResult,"ax",@progbits
	.globl GetOverlappedResult
	.type GetOverlappedResult,@function
GetOverlappedResult:
	push rbp
	mov rbp, rsp
	xor eax, eax
	neg ecx
	sbb eax, eax
	mov ecx, eax
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_a6a53
inside_a6a53:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, ecx
	mov rbx, rdx
	mov r14, rsi
	call look_up_handle_object
	test rax, rax
	je .La6ad2
	test r14, r14
	je .La6ae3
	test rbx, rbx
	je .La6ae3
	mov rax, qword ptr [r14]
	cmp rax, 259
	jne .La6aad
	test r15d, r15d
	je .La6af4
	cmp r15d, -1
	mov edx, 100
	cmovne edx, r15d
	lea rdi, [rip + HasOverlappedIoCompleted]
	mov rsi, r14
	call wait_until_condition_true
	test al, al
	je .La6af4
	mov rax, qword ptr [r14]
.La6aad:
	mov ecx, dword ptr [r14 + 8]
	mov dword ptr [rbx], ecx
	xor ecx, ecx
	mov r14d, 0
	test rax, rax
	je .La6b2e
	mov edx, 3221225489
	cmp rax, rdx
	jne .La6b17
	mov r14d, 38
	jmp .La6b2e
.La6ad2:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	jmp .La6b13
.La6ae3:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .La6b13
.La6af4:
	dec r15d
	cmp r15d, -2
	mov eax, 258
	mov ebx, 996
	cmovb ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
.La6b13:
	xor ebx, ebx
	jmp .La6b46
.La6b17:
	mov edx, 3221225760
	cmp rax, rdx
	mov edx, 995
	mov r14d, 5
	cmove r14d, edx
.La6b2e:
	xor ebx, ebx
	test rax, rax
	sete bl
	cmove r14d, ecx
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.La6b46:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size GetOverlappedResult, . - GetOverlappedResult
.endif

// Tests that the overlapped status is no longer pending.
.ifndef FROM_C_HasOverlappedIoCompleted
	.section .text.HasOverlappedIoCompleted,"ax",@progbits
	.globl HasOverlappedIoCompleted
	.type HasOverlappedIoCompleted,@function
HasOverlappedIoCompleted:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	cmp rax, 259
	setne al
	pop rbp
	ret
	.size HasOverlappedIoCompleted, . - HasOverlappedIoCompleted
.endif

// Unsure: empty routine among the overlapped file functions.
.ifndef FROM_C_do_nothing_for_file_call
	.section .text.do_nothing_for_file_call,"ax",@progbits
	.globl do_nothing_for_file_call
	.type do_nothing_for_file_call,@function
do_nothing_for_file_call:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp inside_a6a53
	.size do_nothing_for_file_call, . - do_nothing_for_file_call
.endif

// Cancels watched operations of a handle and completes them as cancelled.
.ifndef FROM_C_CancelIoEx
	.section .text.CancelIoEx,"ax",@progbits
	.globl CancelIoEx
	.type CancelIoEx,@function
CancelIoEx:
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
	call look_up_handle_object
	test rax, rax
	je .La6bfb
	xor r15d, r15d
	lea r12, [rip + windows_files_data_3bf990]
	xor r13d, r13d
.La6b9a:
	cmp qword ptr [r13 + r12], r14
	jne .La6bcf
	mov rsi, qword ptr [r13 + r12 + 8]
	test rbx, rbx
	je .La6bb3
	cmp rsi, rbx
	mov rsi, rbx
	jne .La6bcf
.La6bb3:
	lea rax, [r12 + r13]
	xorps xmm0, xmm0
	movaps xmmword ptr [rax], xmm0
	mov rdi, r14
	mov edx, 3221225760
	xor ecx, ecx
	call complete_overlapped_operation
	mov r15b, 1
.La6bcf:
	add r13, 16
	cmp r13, 256
	jne .La6b9a
	xor eax, eax
	and r15b, 1
	mov ebx, 1168
	cmovne ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	movzx eax, r15b
	jmp .La6c0c
.La6bfb:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.La6c0c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size CancelIoEx, . - CancelIoEx
.endif

// Checks a thread handle and reports that there is nothing to cancel.
.ifndef FROM_C_CancelSynchronousIo
	.section .text.CancelSynchronousIo,"ax",@progbits
	.globl CancelSynchronousIo
	.type CancelSynchronousIo,@function
CancelSynchronousIo:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call get_thread_from_handle
	test rax, rax
	mov eax, 6
	mov ebx, 1168
	cmove ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size CancelSynchronousIo, . - CancelSynchronousIo
.endif

// Unsure: validates a directory watch request and waits or records it without reporting changes.
.ifndef FROM_C_watch_directory_without_changes
	.section .text.watch_directory_without_changes,"ax",@progbits
	.globl watch_directory_without_changes
	.type watch_directory_without_changes,@function
watch_directory_without_changes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, edx
	mov r12, rsi
	mov r14, rdi
	test r9, r9
	je .La6c6d
	mov dword ptr [r9], 0
.La6c6d:
	mov rdi, r14
	call get_file_handle_binding
	xor ebx, ebx
	test rax, rax
	je .La6cdc
	mov r13d, 87
	test r12, r12
	je .La6d0d
	test r15d, r15d
	je .La6d0d
	mov rax, qword ptr [rbp + 16]
	mov rcx, qword ptr [rbp + 24]
	or rcx, rax
	je .La6ce4
	mov ebx, 1
	test rax, rax
	je .La6d0a
	mov qword ptr [rax], 259
	mov qword ptr [rax + 8], 0
	xor ecx, ecx
	lea rdx, [rip + windows_files_data_3bf990]
.La6cbf:
	cmp qword ptr [rcx + rdx], 0
	je .La6d01
	cmp qword ptr [rcx + rdx + 8], rax
	je .La6d01
	add rcx, 16
	cmp rcx, 256
	jne .La6cbf
	jmp .La6d0a
.La6cdc:
	mov r13d, 6
	jmp .La6d0d
.La6ce4:
	lea rdi, [rip + report_wait_never_done]
	xor r13d, r13d
	xor esi, esi
	mov edx, 1000
	call wait_until_condition_true
	mov ebx, 1
	jmp .La6d0d
.La6d01:
	mov qword ptr [rcx + rdx], r14
	mov qword ptr [rcx + rdx + 8], rax
.La6d0a:
	xor r13d, r13d
.La6d0d:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r13d
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size watch_directory_without_changes, . - watch_directory_without_changes
.endif

// Wait condition that always returns false.
.ifndef FROM_C_report_wait_never_done
	.section .text.report_wait_never_done,"ax",@progbits
	.globl report_wait_never_done
	.type report_wait_never_done,@function
report_wait_never_done:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size report_wait_never_done, . - report_wait_never_done
.endif

// Unsure: passes its arguments on to the directory watch routine.
.ifndef FROM_C_forward_directory_watch_request
	.section .text.forward_directory_watch_request,"ax",@progbits
	.globl forward_directory_watch_request
	.type forward_directory_watch_request,@function
forward_directory_watch_request:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp watch_directory_without_changes
	.size forward_directory_watch_request, . - forward_directory_watch_request
.endif

// Sets error not supported and returns failure.
.ifndef FROM_C_refuse_file_call_unsupported
	.section .text.refuse_file_call_unsupported,"ax",@progbits
	.globl refuse_file_call_unsupported
	.type refuse_file_call_unsupported,@function
refuse_file_call_unsupported:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 50
	xor eax, eax
	pop rbp
	ret
	.size refuse_file_call_unsupported, . - refuse_file_call_unsupported
.endif

// Clears three output values and fails with invalid handle.
.ifndef FROM_C_refuse_query_with_three_outputs
	.section .text.refuse_query_with_three_outputs,"ax",@progbits
	.globl refuse_query_with_three_outputs
	.type refuse_query_with_three_outputs,@function
refuse_query_with_three_outputs:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov qword ptr [rbp - 24], rcx
	mov qword ptr [rbp - 16], r8
	mov qword ptr [rbp - 8], r9
	xor eax, eax
.La6d69:
	mov rcx, qword ptr [rbp + rax - 24]
	test rcx, rcx
	je .La6d79
	mov dword ptr [rcx], 0
.La6d79:
	add rax, 8
	cmp rax, 24
	jne .La6d69
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	add rsp, 32
	pop rbp
	ret
	.size refuse_query_with_three_outputs, . - refuse_query_with_three_outputs
.endif

// Sets error invalid handle and returns failure.
.ifndef FROM_C_refuse_file_call_bad_handle
	.section .text.refuse_file_call_bad_handle,"ax",@progbits
	.globl refuse_file_call_bad_handle
	.type refuse_file_call_bad_handle,@function
refuse_file_call_bad_handle:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	pop rbp
	ret
	.size refuse_file_call_bad_handle, . - refuse_file_call_bad_handle
.endif

// Sets error not supported and returns failure.
.ifndef FROM_C_refuse_second_unsupported_call
	.section .text.refuse_second_unsupported_call,"ax",@progbits
	.globl refuse_second_unsupported_call
	.type refuse_second_unsupported_call,@function
refuse_second_unsupported_call:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 50
	xor eax, eax
	pop rbp
	ret
	.size refuse_second_unsupported_call, . - refuse_second_unsupported_call
.endif

// Returns a table of names used by the function lookup.
.ifndef FROM_C_get_overlapped_export_table
	.section .text.get_overlapped_export_table,"ax",@progbits
	.globl get_overlapped_export_table
	.type get_overlapped_export_table,@function
get_overlapped_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_files_pointer_1ee4d0]
	pop rbp
	ret
	int3
	lea rax, [rip + read_console_character]
	jmp inside_434d7
	.size get_overlapped_export_table, . - get_overlapped_export_table
.endif

// Returns the table of exported file functions, used by the import lookup.
.ifndef FROM_C_get_file_export_table_bdaba
	.section .text.get_file_export_table_bdaba,"ax",@progbits
	.globl get_file_export_table_bdaba
	.type get_file_export_table_bdaba,@function
get_file_export_table_bdaba:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_files_pointer_1f27d0]
	pop rbp
	ret
	.size get_file_export_table_bdaba, . - get_file_export_table_bdaba
.endif

// Unsure: returns a pointer to extra data inside a file handle object, or null for other handles.
.ifndef FROM_C_get_file_handle_binding
	.section .text.get_file_handle_binding,"ax",@progbits
	.globl get_file_handle_binding
	.type get_file_handle_binding,@function
get_file_handle_binding:
	push rbp
	mov rbp, rsp
	call look_up_handle_object
	xor ecx, ecx
	test rax, rax
	je .Lbdae1
	cmp dword ptr [rax], 1448083461
	cmove rcx, rax
.Lbdae1:
	lea rax, [rcx + 192]
	test rcx, rcx
	cmove rax, rcx
	pop rbp
	ret
	.size get_file_handle_binding, . - get_file_handle_binding
.endif

// Returns true for a file handle that is not a directory, else sets invalid handle.
.ifndef FROM_C_check_handle_is_plain_file
	.section .text.check_handle_is_plain_file,"ax",@progbits
	.globl check_handle_is_plain_file
	.type check_handle_is_plain_file,@function
check_handle_is_plain_file:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call look_up_handle_object
	test rax, rax
	je .Lbdb15
	cmp dword ptr [rax], 1448083461
	jne .Lbdb15
	cmp byte ptr [rax + 128], 0
	je .Lbdb2d
.Lbdb15:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.Lbdb26:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lbdb2d:
	add rax, 24
	mov rdi, rbx
	mov rsi, rax
	call copy_string_bounded_import
	mov al, 1
	jmp .Lbdb26
	.size check_handle_is_plain_file, . - check_handle_is_plain_file
.endif

// Allocates a file handle object with its type mark and registers it.
.ifndef FROM_C_allocate_file_object
	.section .text.allocate_file_object,"ax",@progbits
	.globl allocate_file_object
	.type allocate_file_object,@function
allocate_file_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, 208
	call malloc
	test rax, rax
	je .Lbdc0c
	mov rbx, rax
	mov rdi, rax
	add rdi, 8
	mov edx, 200
	xor esi, esi
	call memset
	movabs rax, 5743050757
	mov qword ptr [rbx], rax
	mov rdi, rbx
	call store_object_in_free_slot
	test al, al
	jne .Lbdc0e
	mov rdi, rbx
	call free
.Lbdc0c:
	xor ebx, ebx
.Lbdc0e:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size allocate_file_object, . - allocate_file_object
.endif

// Unlinks a file object, frees it and deletes the file if marked delete-on-close.
.ifndef FROM_C_destroy_file_object
	.section .text.destroy_file_object,"ax",@progbits
	.globl destroy_file_object
	.type destroy_file_object,@function
destroy_file_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rcx, qword ptr [rip + long_3d82b8]
	test rcx, rcx
	je .Lbdc5f
	cmp rcx, rbx
	je .Lbdc4e
.Lbdc32:
	mov rax, rcx
	mov rcx, qword ptr [rcx + 184]
	test rcx, rcx
	je .Lbdc5f
	cmp rcx, rbx
	jne .Lbdc32
	add rax, 184
	jmp .Lbdc55
.Lbdc4e:
	lea rax, [rip + long_3d82b8]
.Lbdc55:
	mov rcx, qword ptr [rbx + 184]
	mov qword ptr [rax], rcx
.Lbdc5f:
	mov rdi, rbx
	call commit_written_file
	mov rdi, qword ptr [rbx + 136]
	call free
	cmp byte ptr [rbx + 162], 0
	je .Lbdc8e
	add rbx, 24
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp delete_virtual_file
.Lbdc8e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size destroy_file_object, . - destroy_file_object
.endif

// Table entry that forwards CreateFileW to the common trampoline.
.ifndef FROM_C_CreateFileW
	.section .text.CreateFileW,"ax",@progbits
	.globl CreateFileW
	.type CreateFileW,@function
CreateFileW:
	lea rax, [rip + create_file_or_console_handle]
	jmp call_function_with_windows_args
	.size CreateFileW, . - CreateFileW
.endif

// Table entry that forwards NtReadFile to the common trampoline.
.ifndef FROM_C_NtReadFile
	.section .text.NtReadFile,"ax",@progbits
	.globl NtReadFile
	.type NtReadFile,@function
NtReadFile:
	lea rax, [rip + read_file_native_call]
	jmp call_function_with_windows_args
	.size NtReadFile, . - NtReadFile
.endif

// Table entry that forwards NtWriteFile to the common trampoline.
.ifndef FROM_C_NtWriteFile
	.section .text.NtWriteFile,"ax",@progbits
	.globl NtWriteFile
	.type NtWriteFile,@function
NtWriteFile:
	lea rax, [rip + write_file_native_call]
	jmp call_function_with_windows_args
	lea rax, [rip + read_file]
	jmp inside_434d7
	lea rax, [rip + write_file]
	jmp inside_434d7
	lea rax, [rip + convert_status_to_win32_error]
	jmp inside_434d7
	lea rax, [rip + set_file_pointer_ex]
	jmp inside_434d7
	lea rax, [rip + set_file_pointer]
	jmp inside_434d7
	lea rax, [rip + get_file_size_ex]
	jmp inside_434d7
	lea rax, [rip + get_file_size]
	jmp inside_434d7
	lea rax, [rip + get_file_time]
	jmp inside_434d7
	lea rax, [rip + flush_file_buffers]
	jmp inside_434d7
	lea rax, [rip + lock_file_region]
	jmp inside_434d7
	lea rax, [rip + unlock_file_region]
	jmp inside_434d7
	lea rax, [rip + set_file_time]
	jmp inside_434d7
	lea rax, [rip + get_file_type]
	jmp inside_434d7
	lea rax, [rip + get_file_information_by_handle]
	jmp inside_434d7
	lea rax, [rip + get_file_information_by_handle_ex]
	jmp inside_434d7
	lea rax, [rip + set_file_information_by_handle]
	jmp inside_434d7
	lea rax, [rip + set_end_of_file]
	jmp inside_434d7
	lea rax, [rip + get_final_path_by_handle]
	jmp inside_434d7
	.size NtWriteFile, . - NtWriteFile
.endif

// Opens a file, console or device by wide path and returns a handle.
.ifndef FROM_C_create_file_or_console_handle
	.section .text.create_file_or_console_handle,"ax",@progbits
	.globl create_file_or_console_handle
	.type create_file_or_console_handle,@function
create_file_or_console_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov dword ptr [rbp - 52], r9d
	mov ebx, r8d
	mov r15d, esi
	mov r12, rdi
	lea rsi, [rip + aConout]
	call is_device_name
	mov r13d, eax
	lea rsi, [rip + aCon]
	mov rdi, r12
	call is_device_name
	mov r14d, eax
	test r13b, r13b
	jne .Lbddf1
	test r14b, r14b
	jne .Lbddf1
	lea rsi, [rip + aConin]
	mov rdi, r12
	call is_device_name
	test al, al
	je .Lbde1e
.Lbddf1:
	mov eax, r15d
	shr eax, 30
	and al, r14b
	or r13b, al
	movzx edi, r13b
	call create_standard_stream_handle
	xor r13d, r13d
	cmp rax, 1
	sbb r13, r13
	cmp rax, -1
	je .Lbde1e
	or r13, rax
	jmp .Lbe02c
.Lbde1e:
	lea rsi, [rip + aNul]
	mov rdi, r12
	call is_device_name
	test al, al
	je .Lbde71
	call allocate_file_object
	test rax, rax
	je .Lbe016
	mov rbx, rax
	mov byte ptr [rax + 132], 1
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov rdi, rbx
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp find_handle_of_object
.Lbde71:
	lea rsi, [rbp - 176]
	mov rdi, r12
	call resolve_windows_path
	mov r13, -1
	test al, al
	je .Lbe02c
	lea rdi, [rbp - 176]
	call get_host_path_attributes
	mov r14d, eax
	cmp eax, -1
	setne al
	mov r12d, r14d
	and r12d, 16
	shr r12d, 4
	and r12b, al
	cmp r14d, -1
	je .Lbded1
	cmp ebx, 1
	jne .Lbdeef
	call get_current_thread_block
	mov dword ptr [rax + 7820], 80
	jmp .Lbe02c
.Lbded1:
	cmp ebx, 5
	je .Lbdedb
	cmp ebx, 3
	jne .Lbdefd
.Lbdedb:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	jmp .Lbe02c
.Lbdeef:
	cmp ebx, 3
	je .Lbdefd
	test r12b, r12b
	jne .Lbdff4
.Lbdefd:
	call allocate_file_object
	test rax, rax
	je .Lbdff4
	lea rcx, [rip + destroy_file_object]
	mov qword ptr [rax + 8], rcx
	mov rcx, qword ptr [rip + long_3d82b8]
	mov qword ptr [rax + 184], rcx
	mov qword ptr [rip + long_3d82b8], rax
	mov qword ptr [rbp - 48], rax
	mov rdi, rax
	add rdi, 24
	lea r13, [rbp - 176]
	mov edx, 95
	mov rsi, r13
	call strncpy
	xorps xmm0, xmm0
	lea rsi, [rbp - 80]
	movaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 0
	mov rdi, r13
	call find_file_info
	mov r13d, eax
	cmp r14d, -1
	je .Lbdf8b
	cmp ebx, 5
	je .Lbdf77
	cmp ebx, 2
	jne .Lbdfc1
.Lbdf77:
	xor esi, esi
	cmp qword ptr [rbp - 80], 0
	setne sil
	mov rdi, qword ptr [rbp - 48]
	call mark_file_as_written
.Lbdf8b:
	lea rsi, [rip + data_15b0c2]
	lea rdi, [rbp - 176]
	xor edx, edx
	call write_virtual_file
	test al, al
	je .Lbe005
	cmp r14d, -1
	setne al
	cmp qword ptr [rbp - 80], 0
	setne cl
	and cl, al
	movzx esi, cl
	mov rdi, qword ptr [rbp - 48]
	call mark_file_as_written
.Lbdfc1:
	xor eax, eax
	mov rsi, qword ptr [rbp - 48]
	mov byte ptr [rsi + 128], r12b
	test r14b, 16
	jne .Lbe041
	mov ecx, 0
	cmp r14d, -1
	je .Lbe043
	xor ecx, ecx
	cmp ebx, 2
	je .Lbe043
	cmp ebx, 5
	je .Lbe043
	xor r13b, 1
	mov ecx, r13d
	jmp .Lbe043
.Lbdff4:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	jmp .Lbe02c
.Lbe005:
	mov rdi, qword ptr [rbp - 48]
	call find_handle_of_object
	mov rdi, rax
	call release_handle_object
.Lbe016:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	mov r13, -1
.Lbe02c:
	mov rax, r13
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbe041:
	xor ecx, ecx
.Lbe043:
	and r15d, 1073741830
	cmp r15d, 4
	sete byte ptr [rsi + 129]
	mov edx, dword ptr [rbp - 52]
	shr edx, 26
	and dl, 1
	cmp r14d, -1
	mov byte ptr [rsi + 130], cl
	mov byte ptr [rsi + 162], dl
	mov r14d, 183
	cmove r14d, eax
	add ebx, -2
	test ebx, 4294967293
	cmovne r14d, eax
	mov rbx, rsi
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov rdi, rbx
	call find_handle_of_object
	mov r13, rax
	jmp .Lbe02c
	.size create_file_or_console_handle, . - create_file_or_console_handle
.endif

// Checks a path against a device name, ignoring a leading \\.\ or \\?\ prefix.
.ifndef FROM_C_is_device_name
	.section .text.is_device_name,"ax",@progbits
	.globl is_device_name
	.type is_device_name,@function
is_device_name:
	test rdi, rdi
	.byte 0x74,0x66
	cmp word ptr [rdi], 92
	.byte 0x75,0x23
	cmp word ptr [rdi + 2], 92
	.byte 0x75,0x1c
	movzx eax, word ptr [rdi + 4]
	cmp eax, 63
	je .Lbe0c1
	cmp eax, 46
	.byte 0x75,0x0e
.Lbe0c1:
	xor eax, eax
	cmp word ptr [rdi + 6], 92
	sete al
	lea rdi, [rdi + 8*rax]
	.size is_device_name, . - is_device_name
.endif

// Flags a file object as written and updates the record for its path.
.ifndef FROM_C_mark_file_as_written
	.section .text.mark_file_as_written,"ax",@progbits
	.globl mark_file_as_written
	.type mark_file_as_written,@function
mark_file_as_written:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rbx, rdi
	mov byte ptr [rdi + 131], 1
	add rbx, 24
	mov rdi, rbx
	call find_written_file
	test rax, rax
	je .Lbe13e
	cmp dword ptr [rax + 120], 2
	jne .Lbe143
.Lbe13e:
	pop rbx
	pop r14
	pop rbp
	ret
.Lbe143:
	movzx esi, r14b
	inc esi
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp set_file_attribute_value
	.size mark_file_as_written, . - mark_file_as_written
.endif

// NtReadFile shape: calls the core read and stores the byte count.
.ifndef FROM_C_read_file_native_call
	.section .text.read_file_native_call,"ax",@progbits
	.globl read_file_native_call
	.type read_file_native_call,@function
read_file_native_call:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, r9
	mov rbx, r8
	mov edx, dword ptr [rbp + 16]
	mov rcx, qword ptr [rbp + 24]
	add r8, 8
	call read_from_file_handle
	mov ecx, eax
	mov qword ptr [rbx], rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size read_file_native_call, . - read_file_native_call
.endif

// Core read from a file or console handle, returning an NT status.
.ifndef FROM_C_read_from_file_handle
	.section .text.read_from_file_handle,"ax",@progbits
	.globl read_from_file_handle
	.type read_from_file_handle,@function
read_from_file_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, r8
	mov r15, rcx
	mov r12d, edx
	mov qword ptr [rbp - 48], rsi
	mov r14, rdi
	call look_up_handle_object
	test rax, rax
	je .Lbe266
	mov r13, rax
	cmp dword ptr [rax], 1448083461
	jne .Lbe266
	mov qword ptr [rbx], 0
	mov eax, 3221225489
	cmp byte ptr [r13 + 132], 0
	jne .Lbe2a0
	lea rsi, [rbp - 96]
	mov rdi, r13
	call get_info_of_mod_read_file
	mov ecx, eax
	mov eax, 3221225473
	test cl, cl
	je .Lbe2a0
	lea r14, [r13 + 120]
	test r15, r15
	cmove r15, r14
	mov rsi, qword ptr [r15]
	mov rcx, qword ptr [rbp - 96]
	xor r15d, r15d
	mov rax, rcx
	sub rax, rsi
	cmovae r15, rax
	mov eax, r12d
	cmp r15, rax
	cmovae r15, rax
	test r12d, r12d
	je .Lbe228
	mov eax, 3221225489
	cmp rcx, rsi
	jbe .Lbe2a0
.Lbe228:
	mov r12d, dword ptr [rbp - 80]
	test r12d, r12d
	js .Lbe2af
	mov qword ptr [rbp - 72], r13
	inc dword ptr [r13 + 4]
	cmp r15, 65535
	jbe .Lbe2dd
	mov edi, r12d
	mov r12, rsi
	mov rdx, qword ptr [rbp - 48]
	mov rcx, r15
	call get_package_entry_size
	cmp rax, r15
	jne .Lbe345
	jmp .Lbe3a2
.Lbe266:
	mov qword ptr [rbx], 0
	mov rdi, r14
	call look_up_handle_object
	mov rcx, rax
	mov eax, 3221225480
	test rcx, rcx
	je .Lbe2a0
	cmp dword ptr [rcx], 1448083467
	jne .Lbe2a0
	mov edi, 4294967295
	call wait_without_console_input
	xor ecx, ecx
	test al, al
	mov eax, 3221225480
	cmovne eax, ecx
.Lbe2a0:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbe2af:
	mov rdi, r13
	add rdi, 24
	mov r14, rsi
	call find_written_file
	mov rsi, qword ptr [rax + 96]
	add rsi, r14
	mov rdi, qword ptr [rbp - 48]
	mov rdx, r15
	call memcpy_import
	add r14, r15
	mov qword ptr [r13 + 120], r14
	jmp .Lbe3b1
.Lbe2dd:
	mov rax, qword ptr [r13 + 144]
	cmp rax, rsi
	ja .Lbe300
	lea rcx, [r15 + rsi]
	mov rdx, qword ptr [r13 + 152]
	add rdx, rax
	cmp rcx, rdx
	jbe .Lbe386
.Lbe300:
	mov qword ptr [rbp - 64], rsi
	mov edi, 65536
	call malloc
	test rax, rax
	mov qword ptr [rbp - 56], rax
	je .Lbe330
	mov ecx, 65536
	mov edi, r12d
	mov rsi, qword ptr [rbp - 64]
	mov rdx, rax
	call get_package_entry_size
	mov r12, rax
	jmp .Lbe337
.Lbe330:
	mov r12, -1
.Lbe337:
	cmp r12, r15
	jge .Lbe358
	mov rdi, qword ptr [rbp - 56]
	call free
.Lbe345:
	lea rdi, [rbp - 72]
	call release_file_object
	mov eax, 3221225861
	jmp .Lbe2a0
.Lbe358:
	mov rdi, qword ptr [r13 + 136]
	call free
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [r13 + 136], rcx
	mov rsi, qword ptr [rbp - 64]
	mov qword ptr [r13 + 144], rsi
	mov qword ptr [r13 + 152], r12
	mov rax, rsi
	jmp .Lbe38d
.Lbe386:
	mov rcx, qword ptr [r13 + 136]
.Lbe38d:
	mov r12, rsi
	sub rsi, rax
	add rsi, rcx
	mov rdi, qword ptr [rbp - 48]
	mov rdx, r15
	call memcpy_import
.Lbe3a2:
	add r12, r15
	mov qword ptr [r14], r12
	lea rdi, [rbp - 72]
	call release_file_object
.Lbe3b1:
	mov qword ptr [rbx], r15
	xor eax, eax
	jmp .Lbe2a0
	.size read_from_file_handle, . - read_from_file_handle
.endif

// Gets file information for a handle, logging when a mod reads a package picture itself.
.ifndef FROM_C_get_info_of_mod_read_file
	.section .text.get_info_of_mod_read_file,"ax",@progbits
	.globl get_info_of_mod_read_file
	.type get_info_of_mod_read_file,@function
get_info_of_mod_read_file:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rdi + 130], 0
	je .Lbe3e3
	lea rsi, [r14 + 24]
	lea rdi, [rip + aTheModReadsAPi]
	xor eax, eax
	call write_log_line_cc1cc
.Lbe3e3:
	cmp byte ptr [r14 + 128], 0
	jne .Lbe3f7
	cmp byte ptr [r14 + 130], 0
	je .Lbe3fe
.Lbe3f7:
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
.Lbe3fe:
	add r14, 24
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x2c,0x00,0x00,0x00
	int3
	.size get_info_of_mod_read_file, . - get_info_of_mod_read_file
.endif

// Drops one reference of a file object and frees it at zero.
.ifndef FROM_C_release_file_object
	.section .text.release_file_object,"ax",@progbits
	.globl release_file_object
	.type release_file_object,@function
release_file_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	dec dword ptr [rdi + 4]
	je .Lbe42a
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lbe42a:
	call destroy_file_object
	mov rdi, qword ptr [rbx]
	add rsp, 8
	pop rbx
	pop rbp
	jmp free
	.size release_file_object, . - release_file_object
.endif

// Gets size and attributes of a path, using package sizes for flagged entries.
.ifndef FROM_C_get_file_information_by_path
	.section .text.get_file_information_by_path,"ax",@progbits
	.globl get_file_information_by_path
	.type get_file_information_by_path,@function
get_file_information_by_path:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	call find_file_info
	mov r14d, eax
	test al, al
	je .Lbe47a
	mov edi, dword ptr [rbx + 16]
	test edi, edi
	js .Lbe47a
	call get_package_record
	test byte ptr [rax + 32], 4
	je .Lbe47a
	mov edi, dword ptr [rbx + 16]
	mov rsi, qword ptr [rbx]
	lea rdx, [rip + read_mod_package_file]
	call open_pc_picture_store
	mov qword ptr [rbx], rax
.Lbe47a:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_file_information_by_path, . - get_file_information_by_path
.endif

// NtWriteFile shape: calls the core write and stores the byte count.
.ifndef FROM_C_write_file_native_call
	.section .text.write_file_native_call,"ax",@progbits
	.globl write_file_native_call
	.type write_file_native_call,@function
write_file_native_call:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, r9
	mov rbx, r8
	mov edx, dword ptr [rbp + 16]
	mov rcx, qword ptr [rbp + 24]
	add r8, 8
	call write_to_file_handle
	mov ecx, eax
	mov qword ptr [rbx], rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size write_file_native_call, . - write_file_native_call
.endif

// Core write to a file or console handle, returning an NT status.
.ifndef FROM_C_write_to_file_handle
	.section .text.write_to_file_handle,"ax",@progbits
	.globl write_to_file_handle
	.type write_to_file_handle,@function
write_to_file_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, r8
	mov qword ptr [rbp - 64], rcx
	mov r14d, edx
	mov r12, rsi
	mov r15, rdi
	call look_up_handle_object
	xor r13d, r13d
	test rax, rax
	je .Lbe528
	cmp dword ptr [rax], 1448083461
	cmove r13, rax
.Lbe528:
	mov qword ptr [rbx], 0
	cmp byte ptr [rip + windows_files_byte_3d82c8], 0
	je .Lbe65d
.Lbe53c:
	test r13, r13
	je .Lbe559
	cmp byte ptr [r13 + 132], 0
	je .Lbe5a3
.Lbe54b:
	mov eax, r14d
	mov qword ptr [rbx], rax
	xor r12d, r12d
	jmp .Lbe64b
.Lbe559:
	mov r13, r12
	mov rdi, r15
	call look_up_handle_object
	mov r12d, 3221225480
	test rax, rax
	je .Lbe64b
	cmp dword ptr [rax], 1448083467
	jne .Lbe64b
	mov qword ptr [rsp + 32], 0
	mov rcx, r15
	mov rdx, r13
	mov r8d, r14d
	xor r9d, r9d
	call qword ptr [rip + windows_files_long_3d82c0]
	test eax, eax
	jne .Lbe54b
	jmp .Lbe64b
.Lbe5a3:
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 72], r13
	inc dword ptr [r13 + 4]
	lea rsi, [rbp - 96]
	mov rdi, r13
	call get_info_of_mod_read_file
	mov r12d, 3221225473
	test al, al
	je .Lbe642
	lea r15, [r13 + 24]
	mov rdi, r15
	call open_file_for_writing
	test rax, rax
	je .Lbe642
	mov qword ptr [rbp - 48], r15
	cmp byte ptr [r13 + 129], 0
	je .Lbe5ea
	mov r15, qword ptr [rbp - 96]
	jmp .Lbe603
.Lbe5ea:
	mov rax, qword ptr [rbp - 64]
	test rax, rax
	je .Lbe5ff
	mov r15, qword ptr [rax]
	mov rax, r15
	shr rax, 32
	je .Lbe603
.Lbe5ff:
	mov r15, qword ptr [r13 + 120]
.Lbe603:
	test r14d, r14d
	je .Lbe61b
	cmp r15, qword ptr [rbp - 96]
	jae .Lbe61b
	mov rdi, r13
	mov esi, 1
	call mark_file_as_written
.Lbe61b:
	mov r14d, r14d
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	mov rdx, qword ptr [rbp - 56]
	mov rcx, r14
	call write_virtual_file_range
	test al, al
	je .Lbe642
	add r15, r14
	mov qword ptr [r13 + 120], r15
	mov qword ptr [rbx], r14
	xor r12d, r12d
.Lbe642:
	lea rdi, [rbp - 72]
	call release_file_object
.Lbe64b:
	mov eax, r12d
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbe65d:
	lea rdi, [rip + aWriteconsolea]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3d82c0], rax
	mov byte ptr [rip + windows_files_byte_3d82c8], 1
	jmp .Lbe53c
	.size write_to_file_handle, . - write_to_file_handle
.endif

// ReadFile: reads with optional overlapped structure and sets the last error.
.ifndef FROM_C_read_file
	.section .text.read_file,"ax",@progbits
	.globl read_file
	.type read_file,@function
read_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, r8
	mov r15, rcx
	mov r14, rdi
	lea rcx, [r8 + 16]
	test r8, r8
	cmove rcx, r8
	lea r8, [rbp - 32]
	call read_from_file_handle
	test r15, r15
	je .Lbe6ae
	mov ecx, dword ptr [rbp - 32]
	mov dword ptr [r15], ecx
.Lbe6ae:
	test rbx, rbx
	je .Lbe6c9
	test eax, eax
	jne .Lbe6c9
	mov ecx, dword ptr [rbp - 32]
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	call complete_overlapped_operation
	jmp .Lbe71f
.Lbe6c9:
	test eax, eax
	je .Lbe71f
	test rbx, rbx
	setne dl
	cmp eax, 3221225489
	setne cl
	or cl, dl
	cmp eax, 3221225480
	je .Lbe6f7
	cmp eax, 3221225489
	jne .Lbe705
	test cl, cl
	je .Lbe71f
	mov r14d, 38
	jmp .Lbe701
.Lbe6f7:
	test cl, cl
	je .Lbe71f
	mov r14d, 6
.Lbe701:
	xor ebx, ebx
	jmp .Lbe727
.Lbe705:
	cmp eax, 3221225861
	mov eax, 1117
	mov r14d, 5
	cmove r14d, eax
	xor ebx, ebx
	test cl, cl
	jne .Lbe727
.Lbe71f:
	xor r14d, r14d
	mov ebx, 1
.Lbe727:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size read_file, . - read_file
.endif

// Maps the NT status of a file operation to a Windows error code.
.ifndef FROM_C_convert_status_to_win32_error
	.section .text.convert_status_to_win32_error,"ax",@progbits
	.globl convert_status_to_win32_error
	.type convert_status_to_win32_error,@function
convert_status_to_win32_error:
	push rbp
	mov rbp, rsp
	cmp edi, 3221225480
	je .Lbe775
	mov eax, edi
	cmp edi, 3221225489
	je .Lbe76e
	test eax, eax
	je .Lbe77a
	cmp eax, 3221225861
	mov ecx, 1117
	mov eax, 5
	cmove eax, ecx
	jmp .Lbe77a
.Lbe76e:
	mov eax, 38
	jmp .Lbe77a
.Lbe775:
	mov eax, 6
.Lbe77a:
	pop rbp
	ret
	.size convert_status_to_win32_error, . - convert_status_to_win32_error
.endif

// WriteFile: writes with optional overlapped structure and sets the last error.
.ifndef FROM_C_write_file
	.section .text.write_file,"ax",@progbits
	.globl write_file
	.type write_file,@function
write_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, r8
	mov r12, rcx
	mov r15, rdi
	lea rcx, [r8 + 16]
	test r8, r8
	cmove rcx, r8
	lea r8, [rbp - 40]
	call write_to_file_handle
	mov r14d, eax
	test r12, r12
	je .Lbe7b7
	mov eax, dword ptr [rbp - 40]
	mov dword ptr [r12], eax
.Lbe7b7:
	test rbx, rbx
	je .Lbe7d1
	test r14d, r14d
	jne .Lbe7d1
	mov ecx, dword ptr [rbp - 40]
	mov rdi, r15
	mov rsi, rbx
	xor edx, edx
	call complete_overlapped_operation
.Lbe7d1:
	xor r15d, r15d
	cmp r14d, 3221225480
	sete r15b
	add r15d, 5
	xor ebx, ebx
	test r14d, r14d
	sete bl
	cmove r15d, r14d
	call get_current_thread_block
	mov dword ptr [rax + 7820], r15d
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size write_file, . - write_file
.endif

// Moves the file position from start, current or end.
.ifndef FROM_C_set_file_pointer_ex
	.section .text.set_file_pointer_ex,"ax",@progbits
	.globl set_file_pointer_ex
	.type set_file_pointer_ex,@function
set_file_pointer_ex:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r12d, ecx
	mov rbx, rdx
	mov r14, rsi
	call look_up_handle_object
	test rax, rax
	je .Lbe848
	mov r15, rax
	cmp dword ptr [rax], 1448083461
	jne .Lbe848
	test r12d, r12d
	je .Lbe866
	cmp r12d, 1
	jne .Lbe86b
	mov rcx, qword ptr [r15 + 120]
	jmp .Lbe897
.Lbe848:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Lbe857:
	xor eax, eax
.Lbe859:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lbe866:
	mov ecx, r12d
	jmp .Lbe897
.Lbe86b:
	cmp byte ptr [r15 + 128], 0
	jne .Lbe88f
	mov rdi, r15
	add rdi, 24
	lea rsi, [rbp - 56]
	call get_file_information_by_path
	test al, al
	je .Lbe88f
	mov rcx, qword ptr [rbp - 56]
	jmp .Lbe897
.Lbe88f:
	movzx ecx, byte ptr [r15 + 130]
.Lbe897:
	add rcx, r14
	js .Lbe8af
	mov qword ptr [r15 + 120], rcx
	mov eax, 1
	test rbx, rbx
	je .Lbe859
	mov qword ptr [rbx], rcx
	jmp .Lbe859
.Lbe8af:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lbe857
	.size set_file_pointer_ex, . - set_file_pointer_ex
.endif

// SetFilePointer with the position split into low and high halves.
.ifndef FROM_C_set_file_pointer
	.section .text.set_file_pointer,"ax",@progbits
	.globl set_file_pointer
	.type set_file_pointer,@function
set_file_pointer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdx, rdx
	je .Lbe8ed
	mov rbx, rdx
	mov eax, dword ptr [rdx]
	shl rax, 32
	mov esi, esi
	or rsi, rax
	lea rdx, [rbp - 16]
	call set_file_pointer_ex
	test eax, eax
	je .Lbe911
	mov eax, dword ptr [rbp - 12]
	mov dword ptr [rbx], eax
	jmp .Lbe8fd
.Lbe8ed:
	movsxd rsi, esi
	lea rdx, [rbp - 16]
	call set_file_pointer_ex
	test eax, eax
	je .Lbe911
.Lbe8fd:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, dword ptr [rbp - 16]
	jmp .Lbe916
.Lbe911:
	mov eax, 4294967295
.Lbe916:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_file_pointer, . - set_file_pointer
.endif

// Returns the 64-bit size of an open file.
.ifndef FROM_C_get_file_size_ex
	.section .text.get_file_size_ex,"ax",@progbits
	.globl get_file_size_ex
	.type get_file_size_ex,@function
get_file_size_ex:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, rsi
	call look_up_handle_object
	mov r12d, 6
	xor r15d, r15d
	test rax, rax
	je .Lbe985
	mov r14, rax
	cmp dword ptr [rax], 1448083461
	jne .Lbe985
	cmp byte ptr [r14 + 128], 0
	jne .Lbe971
	mov rdi, r14
	add rdi, 24
	lea rsi, [rbp - 56]
	call get_file_information_by_path
	test al, al
	je .Lbe971
	mov rax, qword ptr [rbp - 56]
	jmp .Lbe979
.Lbe971:
	movzx eax, byte ptr [r14 + 130]
.Lbe979:
	mov qword ptr [rbx], rax
	xor r12d, r12d
	mov r15d, 1
.Lbe985:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r12d
	mov eax, r15d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_file_size_ex, . - get_file_size_ex
.endif

// Returns a file's size as low and high 32-bit halves.
.ifndef FROM_C_get_file_size
	.section .text.get_file_size,"ax",@progbits
	.globl get_file_size
	.type get_file_size,@function
get_file_size:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	lea rsi, [rbp - 16]
	call get_file_size_ex
	test eax, eax
	je .Lbe9cb
	mov rax, qword ptr [rbp - 16]
	test rbx, rbx
	je .Lbe9d0
	mov rcx, rax
	shr rcx, 32
	mov dword ptr [rbx], ecx
	jmp .Lbe9d0
.Lbe9cb:
	mov eax, 4294967295
.Lbe9d0:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_file_size, . - get_file_size
.endif

// Fills creation, access and write times of an open file.
.ifndef FROM_C_get_file_time
	.section .text.get_file_time,"ax",@progbits
	.globl get_file_time
	.type get_file_time,@function
get_file_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, rcx
	mov r15, rdx
	mov r12, rsi
	call look_up_handle_object
	test rax, rax
	je .Lbea66
	mov rbx, rax
	cmp dword ptr [rax], 1448083461
	jne .Lbea66
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 56], r15
	mov qword ptr [rbp - 48], r14
	mov r14, rbx
	add r14, 24
	xor r12d, r12d
	movabs r13, 134100000000000000
.Lbea26:
	mov r15, qword ptr [rbp + r12 - 64]
	test r15, r15
	je .Lbea3f
	cmp byte ptr [rbx + 128], 0
	je .Lbea4b
.Lbea39:
	mov rax, r13
.Lbea3c:
	mov qword ptr [r15], rax
.Lbea3f:
	add r12, 8
	cmp r12, 24
	jne .Lbea26
	jmp .Lbea79
.Lbea4b:
	mov rdi, r14
	lea rsi, [rbp - 88]
	call find_file_info
	test al, al
	je .Lbea39
	mov rax, qword ptr [rbp - 80]
	test rax, rax
	jne .Lbea3c
	jmp .Lbea39
.Lbea66:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	jmp .Lbea7e
.Lbea79:
	mov eax, 1
.Lbea7e:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_file_time, . - get_file_time
.endif

// Checks a file handle and flushes its pending writes.
.ifndef FROM_C_flush_file_buffers
	.section .text.flush_file_buffers,"ax",@progbits
	.globl flush_file_buffers
	.type flush_file_buffers,@function
flush_file_buffers:
	push rbp
	mov rbp, rsp
	call look_up_handle_object
	test rax, rax
	je .Lbeaab
	cmp dword ptr [rax], 1448083461
	jne .Lbeaab
	mov rdi, rax
	call commit_written_file
.Lbeaab:
	mov eax, 1
	pop rbp
	ret
	.size flush_file_buffers, . - flush_file_buffers
.endif

// Clears the written flag and syncs the path when no other handle still writes it.
.ifndef FROM_C_commit_written_file
	.section .text.commit_written_file,"ax",@progbits
	.globl commit_written_file
	.type commit_written_file,@function
commit_written_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp byte ptr [rdi + 131], 0
	je .Lbeb1d
	mov rbx, rdi
	mov byte ptr [rdi + 131], 0
	mov r15, qword ptr [rip + long_3d82b8]
	test r15, r15
	je .Lbeb05
	lea r14, [rbx + 24]
.Lbeadf:
	cmp byte ptr [r15 + 131], 0
	je .Lbeaf9
	lea rdi, [r15 + 24]
	mov rsi, r14
	call strcmp
	test eax, eax
	je .Lbeb1d
.Lbeaf9:
	mov r15, qword ptr [r15 + 184]
	test r15, r15
	jne .Lbeadf
.Lbeb05:
	add rbx, 24
	mov rdi, rbx
	xor esi, esi
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_file_attribute_value
.Lbeb1d:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size commit_written_file, . - commit_written_file
.endif

// Locks part of a file, waiting or failing on conflict.
.ifndef FROM_C_lock_file_region
	.section .text.lock_file_region,"ax",@progbits
	.globl lock_file_region
	.type lock_file_region,@function
lock_file_region:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13, r9
	mov r15d, r8d
	mov r12d, ecx
	mov r14d, esi
	call look_up_handle_object
	test rax, rax
	je .Lbebd4
	mov rbx, rax
	mov eax, dword ptr [rax]
	test r13, r13
	je .Lbebdb
	cmp eax, 1448083461
	jne .Lbebdb
	mov r13, qword ptr [r13 + 16]
	shl r15, 32
	mov eax, r12d
	or rax, r15
	lea rdi, [rbp - 80]
	mov qword ptr [rdi], rbx
	mov r15d, r14d
	shr r15b
	and r15b, 1
	mov byte ptr [rdi + 8], r15b
	mov qword ptr [rdi + 16], r13
	add rax, r13
	mov r12, -1
	cmovae r12, rax
	mov qword ptr [rdi + 24], r12
	mov qword ptr [rbp - 48], rbx
	inc dword ptr [rbx + 4]
	call check_no_conflicting_lock
	test al, al
	je .Lbebfd
.Lbebad:
	mov byte ptr [rbx + 160], 1
	mov byte ptr [rbx + 161], r15b
	mov qword ptr [rbx + 168], r13
	mov qword ptr [rbx + 176], r12
	mov r15d, 1
	xor r12d, r12d
	jmp .Lbec36
.Lbebd4:
	mov ebx, 6
	jmp .Lbebed
.Lbebdb:
	cmp eax, 1448083461
	mov eax, 87
	mov ebx, 6
	cmove ebx, eax
.Lbebed:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor r15d, r15d
	jmp .Lbec4b
.Lbebfd:
	xor r15d, r15d
	mov r12d, 33
	test r14b, 1
	jne .Lbec36
	lea rdi, [rip + check_no_conflicting_lock]
	lea rsi, [rbp - 80]
	mov edx, 4294967295
	call wait_until_condition_true
	test al, al
	je .Lbec36
	mov r15b, byte ptr [rbp - 72]
	mov r13, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 56]
	jmp .Lbebad
.Lbec36:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r12d
	lea rdi, [rbp - 48]
	call release_file_object
.Lbec4b:
	mov eax, r15d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size lock_file_region, . - lock_file_region
.endif

// Looks through open files for a lock that collides with the requested one.
.ifndef FROM_C_check_no_conflicting_lock
	.section .text.check_no_conflicting_lock,"ax",@progbits
	.globl check_no_conflicting_lock
	.type check_no_conflicting_lock,@function
check_no_conflicting_lock:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rip + long_3d82b8]
	mov al, 1
	test r15, r15
	je .Lbece0
	mov r12, qword ptr [rdi]
	mov r13b, byte ptr [rdi + 8]
	mov rbx, qword ptr [rdi + 16]
	mov r14, qword ptr [rdi + 24]
	lea rax, [r12 + 24]
	mov qword ptr [rbp - 48], rax
.Lbec91:
	cmp r15, r12
	je .Lbecd2
	cmp byte ptr [r15 + 160], 0
	je .Lbecd2
	test r13b, r13b
	jne .Lbecaf
	cmp byte ptr [r15 + 161], 0
	je .Lbecd2
.Lbecaf:
	cmp qword ptr [r15 + 176], rbx
	jbe .Lbecd2
	cmp qword ptr [r15 + 168], r14
	jae .Lbecd2
	lea rdi, [r15 + 24]
	mov rsi, qword ptr [rbp - 48]
	call strcmp
	test eax, eax
	je .Lbecef
.Lbecd2:
	mov r15, qword ptr [r15 + 184]
	test r15, r15
	jne .Lbec91
	mov al, 1
.Lbece0:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbecef:
	xor eax, eax
	jmp .Lbece0
	.size check_no_conflicting_lock, . - check_no_conflicting_lock
.endif

// Releases a handle's file lock, failing if it had none.
.ifndef FROM_C_unlock_file_region
	.section .text.unlock_file_region,"ax",@progbits
	.globl unlock_file_region
	.type unlock_file_region,@function
unlock_file_region:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call look_up_handle_object
	test rax, rax
	je .Lbed36
	cmp dword ptr [rax], 1448083461
	jne .Lbed36
	movzx ebx, byte ptr [rax + 160]
	xor ecx, ecx
	test ebx, ebx
	mov byte ptr [rax + 160], 0
	mov r14d, 158
	cmovne r14d, ecx
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	jmp .Lbed47
.Lbed36:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor ebx, ebx
.Lbed47:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size unlock_file_region, . - unlock_file_region
.endif

// Sets the write time of an open file.
.ifndef FROM_C_set_file_time
	.section .text.set_file_time,"ax",@progbits
	.globl set_file_time
	.type set_file_time,@function
set_file_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rcx
	call look_up_handle_object
	xor ebx, ebx
	mov r15d, 6
	test rax, rax
	je .Lbeda6
	cmp dword ptr [rax], 1448083461
	jne .Lbeda6
	mov ebx, 1
	xor r15d, r15d
	test r14, r14
	je .Lbeda6
	cmp byte ptr [rax + 132], 0
	jne .Lbeda6
	add rax, 24
	mov rsi, qword ptr [r14]
	mov rdi, rax
	call set_virtual_file_time
	movzx ebx, al
	xor al, 1
	movzx eax, al
	lea r15d, [rax + 4*rax]
.Lbeda6:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r15d
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_file_time, . - set_file_time
.endif

// Returns disk or character type for a handle.
.ifndef FROM_C_get_file_type
	.section .text.get_file_type,"ax",@progbits
	.globl get_file_type
	.type get_file_type,@function
get_file_type:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call look_up_handle_object
	test rax, rax
	je .Lbedff
	mov r14, rax
	cmp dword ptr [rax], 1448083461
	jne .Lbedff
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	cmp byte ptr [r14 + 132], 1
	mov eax, 2
	sbb eax, 0
	jmp .Lbee3b
.Lbedff:
	mov rdi, rbx
	call look_up_handle_object
	test rax, rax
	je .Lbee2a
	cmp dword ptr [rax], 1448083467
	jne .Lbee2a
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, 2
	jmp .Lbee3b
.Lbee2a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.Lbee3b:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_file_type, . - get_file_type
.endif

// Fills attributes, times, size and link count of an open file.
.ifndef FROM_C_get_file_information_by_handle
	.section .text.get_file_information_by_handle,"ax",@progbits
	.globl get_file_information_by_handle
	.type get_file_information_by_handle,@function
get_file_information_by_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rsi
	call look_up_handle_object
	test rax, rax
	je .Lbee86
	mov r14, rax
	cmp dword ptr [rax], 1448083461
	jne .Lbee86
	cmp byte ptr [r14 + 128], 0
	jne .Lbee99
	lea rdi, [r14 + 24]
	lea rsi, [rbp - 48]
	call get_file_information_by_path
	test al, al
	je .Lbee99
	mov r15, qword ptr [rbp - 48]
	jmp .Lbeea1
.Lbee86:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	jmp .Lbeef9
.Lbee99:
	movzx r15d, byte ptr [r14 + 130]
.Lbeea1:
	cmp byte ptr [r14 + 128], 0
	je .Lbef04
.Lbeeab:
	movabs rax, 134100000000000000
.Lbeeb5:
	cmp byte ptr [r14 + 128], 0
	mov ecx, 128
	mov edx, 16
	cmove edx, ecx
	mov rcx, r15
	shr rcx, 32
	mov dword ptr [rbx], edx
	mov qword ptr [rbx + 4], rax
	mov qword ptr [rbx + 12], rax
	mov qword ptr [rbx + 20], rax
	mov eax, 1
	mov dword ptr [rbx + 28], eax
	mov dword ptr [rbx + 32], ecx
	mov dword ptr [rbx + 36], r15d
	mov qword ptr [rbx + 40], 1
	mov dword ptr [rbx + 48], eax
.Lbeef9:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lbef04:
	mov rdi, r14
	add rdi, 24
	lea rsi, [rbp - 48]
	call find_file_info
	test al, al
	je .Lbeeab
	mov rax, qword ptr [rbp - 40]
	test rax, rax
	jne .Lbeeb5
	jmp .Lbeeab
	.size get_file_information_by_handle, . - get_file_information_by_handle
.endif

// Returns one of several file information classes for a handle.
.ifndef FROM_C_get_file_information_by_handle_ex
	.section .text.get_file_information_by_handle_ex,"ax",@progbits
	.globl get_file_information_by_handle_ex
	.type get_file_information_by_handle_ex,@function
get_file_information_by_handle_ex:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15d, ecx
	mov rbx, rdx
	mov r12d, esi
	call look_up_handle_object
	test rax, rax
	je .Lbefa2
	mov r14, rax
	cmp dword ptr [rax], 1448083461
	jne .Lbefa2
	mov al, byte ptr [r14 + 128]
	test al, al
	mov ecx, 128
	mov r13d, 16
	cmove r13d, ecx
	test r12d, r12d
	jne .Lbefb8
	cmp r15d, 40
	jb .Lbefb8
	test al, al
	je .Lbf062
.Lbef7d:
	movabs rax, 134100000000000000
.Lbef87:
	mov ecx, r13d
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], rax
	mov qword ptr [rbx + 24], rax
	mov qword ptr [rbx + 32], rcx
	jmp .Lbf04e
.Lbefa2:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Lbefb1:
	xor eax, eax
	jmp .Lbf053
.Lbefb8:
	cmp r12d, 1
	jne .Lbefdf
	cmp r15d, 24
	jb .Lbefdf
	test al, al
	jne .Lbefff
	lea rdi, [r14 + 24]
	lea rsi, [rbp - 64]
	call get_file_information_by_path
	test al, al
	je .Lbefff
	mov r15, qword ptr [rbp - 64]
	jmp .Lbf007
.Lbefdf:
	cmp r12d, 9
	jne .Lbf08c
	cmp r15d, 8
	jb .Lbf08c
	mov dword ptr [rbx], r13d
	mov dword ptr [rbx + 4], 0
	jmp .Lbf04e
.Lbefff:
	movzx r15d, byte ptr [r14 + 130]
.Lbf007:
	cmp byte ptr [r14 + 128], 0
	jne .Lbf02b
	mov rdi, r14
	add rdi, 24
	lea rsi, [rbp - 64]
	call get_file_information_by_path
	test al, al
	je .Lbf02b
	mov rax, qword ptr [rbp - 64]
	jmp .Lbf033
.Lbf02b:
	movzx eax, byte ptr [r14 + 130]
.Lbf033:
	movzx ecx, byte ptr [r14 + 128]
	shl rcx, 40
	or rcx, 1
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], rcx
.Lbf04e:
	mov eax, 1
.Lbf053:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbf062:
	add r14, 24
	lea rsi, [rbp - 64]
	mov rdi, r14
	call find_file_info
	test al, al
	je .Lbef7d
	mov rax, qword ptr [rbp - 56]
	test rax, rax
	jne .Lbef87
	jmp .Lbef7d
.Lbf08c:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 50
	jmp .Lbefb1
	.size get_file_information_by_handle_ex, . - get_file_information_by_handle_ex
.endif

// Applies basic info, rename, delete-on-close or end-of-file to a handle.
.ifndef FROM_C_set_file_information_by_handle
	.section .text.set_file_information_by_handle,"ax",@progbits
	.globl set_file_information_by_handle
	.type set_file_information_by_handle,@function
set_file_information_by_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	mov r15, rdx
	mov r14d, esi
	mov r12, rdi
	call look_up_handle_object
	test rax, rax
	je .Lbf12a
	mov rbx, rax
	cmp dword ptr [rax], 1448083461
	jne .Lbf12a
	cmp r14d, 3
	jle .Lbf151
	cmp r14d, 4
	je .Lbf17a
	cmp r14d, 21
	je .Lbf17a
	cmp r14d, 22
	jne .Lbf15c
.Lbf0f2:
	mov r12d, dword ptr [r15 + 16]
	lea rdi, [rbp - 672]
	xor r14d, r14d
	mov edx, 520
	xor esi, esi
	call memset
	cmp r12, 520
	jb .Lbf1e5
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lbf139
.Lbf12a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Lbf139:
	xor r14d, r14d
.Lbf13c:
	mov eax, r14d
	add rsp, 632
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbf151:
	test r14d, r14d
	je .Lbf1a3
	cmp r14d, 3
	je .Lbf0f2
.Lbf15c:
	lea eax, [r14 - 7]
	cmp eax, -3
	ja .Lbf22d
	call get_current_thread_block
	mov dword ptr [rax + 7820], 50
	jmp .Lbf139
.Lbf17a:
	add rbx, 24
	mov rdi, rbx
	call delete_virtual_file
.Lbf186:
	mov ebx, eax
	xor al, 1
	movzx r14d, al
	add r14d, r14d
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx r14d, bl
	jmp .Lbf13c
.Lbf1a3:
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 16]
	movaps xmmword ptr [rbp - 656], xmm1
	movaps xmmword ptr [rbp - 672], xmm0
	cmp qword ptr [rbp - 656], 0
	jle .Lbf25f
	lea rcx, [rbp - 656]
	mov rdi, r12
	call set_file_time
	xor r14d, r14d
	test eax, eax
	setne r14b
	jmp .Lbf13c
.Lbf1e5:
	add r15, 20
	lea r13, [rbp - 672]
	mov rdi, r13
	mov rsi, r15
	mov rdx, r12
	call memcpy_import
	lea rsi, [rbp - 144]
	mov rdi, r13
	call resolve_windows_path
	test al, al
	je .Lbf13c
	add rbx, 24
	lea rsi, [rbp - 144]
	mov rdi, rbx
	call rename_virtual_file
	jmp .Lbf186
.Lbf22d:
	mov r15, qword ptr [r15]
	cmp r14d, 5
	jne .Lbf280
	cmp byte ptr [rbx + 128], 0
	jne .Lbf26a
	mov rdi, rbx
	add rdi, 24
	lea rsi, [rbp - 672]
	call get_file_information_by_path
	test al, al
	je .Lbf26a
	mov rax, qword ptr [rbp - 672]
	jmp .Lbf271
.Lbf25f:
	mov r14d, 1
	jmp .Lbf13c
.Lbf26a:
	movzx eax, byte ptr [rbx + 130]
.Lbf271:
	mov r14d, 1
	cmp r15, rax
	jae .Lbf13c
.Lbf280:
	mov rdi, rbx
	mov rsi, r15
	call set_file_length
	mov r14d, eax
	jmp .Lbf13c
	.size set_file_information_by_handle, . - set_file_information_by_handle
.endif

// Truncates or extends an open file to a given size.
.ifndef FROM_C_set_file_length
	.section .text.set_file_length,"ax",@progbits
	.globl set_file_length
	.type set_file_length,@function
set_file_length:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rdi
	mov qword ptr [rbp - 24], rdi
	inc dword ptr [rdi + 4]
	mov r14, rsi
	cmp byte ptr [rdi + 128], 0
	jne .Lbf2cb
	lea rdi, [rbx + 24]
	lea rsi, [rbp - 48]
	call get_file_information_by_path
	test al, al
	je .Lbf2cb
	mov rax, qword ptr [rbp - 48]
	jmp .Lbf2d2
.Lbf2cb:
	movzx eax, byte ptr [rbx + 130]
.Lbf2d2:
	cmp rax, r14
	jbe .Lbf2e4
	mov rdi, rbx
	mov esi, 1
	call mark_file_as_written
.Lbf2e4:
	add rbx, 24
	mov rdi, rbx
	mov rsi, r14
	call resize_virtual_file
	mov ebx, eax
	xor al, 1
	movzx eax, al
	lea r14d, [rax + 4*rax]
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx ebx, bl
	lea rdi, [rbp - 24]
	call release_file_object
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_file_length, . - set_file_length
.endif

// Cuts the file at the current position.
.ifndef FROM_C_set_end_of_file
	.section .text.set_end_of_file,"ax",@progbits
	.globl set_end_of_file
	.type set_end_of_file,@function
set_end_of_file:
	push rbp
	mov rbp, rsp
	call look_up_handle_object
	test rax, rax
	je .Lbf344
	cmp dword ptr [rax], 1448083461
	jne .Lbf344
	mov rsi, qword ptr [rax + 120]
	mov rdi, rax
	pop rbp
	jmp set_file_length
.Lbf344:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	pop rbp
	ret
	.size set_end_of_file, . - set_end_of_file
.endif

// Builds the Windows-style full path of an open file under C:\GoodLoader.
.ifndef FROM_C_get_final_path_by_handle
	.section .text.get_final_path_by_handle,"ax",@progbits
	.globl get_final_path_by_handle
	.type get_final_path_by_handle,@function
get_final_path_by_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r14d, ecx
	mov r15d, edx
	mov rbx, rsi
	call look_up_handle_object
	test rax, rax
	je .Lbf398
	cmp dword ptr [rax], 1448083461
	jne .Lbf398
	test r14b, 7
	je .Lbf3ba
	call get_current_thread_block
	mov dword ptr [rax + 7820], 3
	jmp .Lbf3a7
.Lbf398:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Lbf3a7:
	xor r14d, r14d
.Lbf3aa:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lbf3ba:
	lea rcx, [rip + windows_files_text_1bc004]
	mov qword ptr [rbp - 64], rcx
	lea rcx, [rip + aCGoodloader_4]
	mov qword ptr [rbp - 56], rcx
	add rax, 24
	mov qword ptr [rbp - 48], rax
	mov r14d, 1
	xor r12d, r12d
.Lbf3e1:
	mov rdi, qword ptr [rbp + r12 - 64]
	call strlen
	add r14d, eax
	add r12, 8
	cmp r12, 24
	jne .Lbf3e1
	mov r12d, 122
	test rbx, rbx
	je .Lbf449
	cmp r14d, r15d
	ja .Lbf449
	xor eax, eax
	xor r14d, r14d
.Lbf40d:
	mov rcx, qword ptr [rbp + rax - 64]
.Lbf412:
	movzx edx, byte ptr [rcx]
	mov si, 92
	cmp edx, 47
	je .Lbf424
	test edx, edx
	je .Lbf433
	mov esi, edx
.Lbf424:
	mov edx, r14d
	inc r14d
	mov word ptr [rbx + 2*rdx], si
	inc rcx
	jmp .Lbf412
.Lbf433:
	add rax, 8
	cmp rax, 24
	jne .Lbf40d
	mov eax, r14d
	mov word ptr [rbx + 2*rax], 0
	xor r12d, r12d
.Lbf449:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r12d
	jmp .Lbf3aa
	.size get_final_path_by_handle, . - get_final_path_by_handle
.endif

// Returns an event handle for watching an existing directory.
.ifndef FROM_C_find_first_change_notification
	.section .text.find_first_change_notification,"ax",@progbits
	.globl find_first_change_notification
	.type find_first_change_notification,@function
find_first_change_notification:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 136
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3d9d28], 0
	je .Lcf124
.Lcf0c4:
	lea rsi, [rbp - 112]
	mov rdi, rbx
	call resolve_windows_path
	test al, al
	je .Lcf104
	lea rdi, [rbp - 112]
	call get_host_path_attributes
	test al, 16
	je .Lcf104
	lea rdi, [rbp - 112]
	call get_host_path_attributes
	cmp eax, -1
	je .Lcf104
	xor ecx, ecx
	mov edx, 1
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + windows_files_long_3d9d20]
	jmp .Lcf11a
.Lcf104:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	mov rax, -1
.Lcf11a:
	add rsp, 136
	pop rbx
	pop rbp
	ret
.Lcf124:
	lea rdi, [rip + aCreateeventw]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3d9d20], rax
	mov byte ptr [rip + windows_files_byte_3d9d28], 1
	jmp .Lcf0c4
	.size find_first_change_notification, . - find_first_change_notification
.endif

// Succeeds if the watch handle is valid.
.ifndef FROM_C_find_next_change_notification
	.section .text.find_next_change_notification,"ax",@progbits
	.globl find_next_change_notification
	.type find_next_change_notification,@function
find_next_change_notification:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call look_up_handle_object
	xor ecx, ecx
	xor ebx, ebx
	test rax, rax
	setne bl
	mov r14d, 6
	cmovne r14d, ecx
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_next_change_notification, . - find_next_change_notification
.endif

// Closes a watch handle.
.ifndef FROM_C_find_close_change_notification
	.section .text.find_close_change_notification,"ax",@progbits
	.globl find_close_change_notification
	.type find_close_change_notification,@function
find_close_change_notification:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call release_handle_object
	mov ebx, eax
	xor eax, eax
	test bl, bl
	mov r14d, 6
	cmovne r14d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx eax, bl
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_close_change_notification, . - find_close_change_notification
.endif

// Unsure: returns 4, the bit mask of drive C.
.ifndef FROM_C_get_logical_drives
	.section .text.get_logical_drives,"ax",@progbits
	.globl get_logical_drives
	.type get_logical_drives,@function
get_logical_drives:
	push rbp
	mov rbp, rsp
	mov eax, 4
	pop rbp
	ret
	.size get_logical_drives, . - get_logical_drives
.endif

// Returns C: with backslash as the only drive string.
.ifndef FROM_C_get_logical_drive_strings
	.section .text.get_logical_drive_strings,"ax",@progbits
	.globl get_logical_drive_strings
	.type get_logical_drive_strings,@function
get_logical_drive_strings:
	push rbp
	mov rbp, rsp
	mov eax, 5
	cmp edi, 5
	jb .Ld2ef0
	test rsi, rsi
	je .Ld2ef0
	movabs rax, 395140792387
	mov qword ptr [rsi], rax
	mov word ptr [rsi + 8], 0
	mov eax, 4
.Ld2ef0:
	pop rbp
	ret
	.size get_logical_drive_strings, . - get_logical_drive_strings
.endif

// Reports drive C as fixed and others as having no root.
.ifndef FROM_C_get_drive_type
	.section .text.get_drive_type,"ax",@progbits
	.globl get_drive_type
	.type get_drive_type,@function
get_drive_type:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Ld2f1f
	movzx ecx, word ptr [rdi]
	and ecx, -33
	mov eax, 1
	cmp cx, 67
	jne .Ld2f24
	xor eax, eax
	cmp word ptr [rdi + 2], 58
	sete al
	lea eax, [2*rax + 1]
	jmp .Ld2f24
.Ld2f1f:
	mov eax, 3
.Ld2f24:
	pop rbp
	ret
	.size get_drive_type, . - get_drive_type
.endif

// Reports fixed free and total disk sizes.
.ifndef FROM_C_get_disk_free_space_ex
	.section .text.get_disk_free_space_ex,"ax",@progbits
	.globl get_disk_free_space_ex
	.type get_disk_free_space_ex,@function
get_disk_free_space_ex:
	push rbp
	mov rbp, rsp
	movabs rax, 68719476736
	test rsi, rsi
	je .Ld2f3c
	mov qword ptr [rsi], rax
.Ld2f3c:
	test rdx, rdx
	je .Ld2f4e
	movabs rsi, 549755813888
	mov qword ptr [rdx], rsi
.Ld2f4e:
	test rcx, rcx
	je .Ld2f56
	mov qword ptr [rcx], rax
.Ld2f56:
	mov eax, 1
	pop rbp
	ret
	.size get_disk_free_space_ex, . - get_disk_free_space_ex
.endif

// Reports fixed cluster and sector counts.
.ifndef FROM_C_get_disk_free_space
	.section .text.get_disk_free_space,"ax",@progbits
	.globl get_disk_free_space
	.type get_disk_free_space,@function
get_disk_free_space:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .Ld2f6c
	mov dword ptr [rsi], 8
.Ld2f6c:
	test rdx, rdx
	je .Ld2f77
	mov dword ptr [rdx], 512
.Ld2f77:
	test rcx, rcx
	je .Ld2f82
	mov dword ptr [rcx], 16777216
.Ld2f82:
	test r8, r8
	je .Ld2f8e
	mov dword ptr [r8], 134217728
.Ld2f8e:
	mov eax, 1
	pop rbp
	ret
	.size get_disk_free_space, . - get_disk_free_space
.endif

// Returns the device path of drive C.
.ifndef FROM_C_query_dos_device
	.section .text.query_dos_device,"ax",@progbits
	.globl query_dos_device
	.type query_dos_device,@function
query_dos_device:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, 2
	test rdi, rdi
	je .Ld2ffd
	movzx ecx, word ptr [rdi]
	xor ebx, ebx
	test cx, cx
	je .Ld3001
	add rdi, 2
	lea rax, [rip + aC_0]
.Ld2fbc:
	movzx r8d, cx
	lea r9d, [rcx - 65]
	lea r10d, [r8 + 32]
	cmp r9w, 26
	cmovae r10d, r8d
	movzx r8d, word ptr [rax]
	lea r9d, [r8 - 65]
	lea r11d, [r8 + 32]
	cmp r9w, 26
	cmovae r11d, r8d
	cmp r10d, r11d
	jne .Ld300a
	add rax, 2
	movzx ecx, word ptr [rdi]
	add rdi, 2
	test cx, cx
	jne .Ld2fbc
	jmp .Ld3008
.Ld2ffd:
	xor ebx, ebx
	jmp .Ld306a
.Ld3001:
	lea rax, [rip + aC_0]
.Ld3008:
	xor ecx, ecx
.Ld300a:
	movzx edi, cx
	add ecx, -65
	lea r8d, [rdi + 32]
	cmp cx, 26
	cmovae r8d, edi
	movzx eax, word ptr [rax]
	lea ecx, [rax - 65]
	lea edi, [rax + 32]
	cmp cx, 26
	cmovae edi, eax
	cmp r8d, edi
	jne .Ld306a
	mov r14d, 122
	cmp edx, 25
	jb .Ld306a
	movaps xmm0, xmmword ptr [rip + windows_files_block_1bc450]
	movups xmmword ptr [rsi + 32], xmm0
	movaps xmm0, xmmword ptr [rip + windows_files_block_1bc440]
	movups xmmword ptr [rsi + 16], xmm0
	movaps xmm0, xmmword ptr [rip + windows_files_block_1bc430]
	movups xmmword ptr [rsi], xmm0
	mov word ptr [rsi + 48], 0
	mov ebx, 25
	xor r14d, r14d
.Ld306a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size query_dos_device, . - query_dos_device
.endif

// Turns a wide Windows path under C:\GoodLoader into the real console path.
.ifndef FROM_C_translate_windows_path
	.section .text.translate_windows_path,"ax",@progbits
	.globl translate_windows_path
	.type translate_windows_path,@function
translate_windows_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	test rdi, rdi
	je .Ld8f83
	mov r15, rdx
	mov r13, rsi
	mov rdx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	xor ebx, ebx
	lea r14, [rbp - 592]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, r14
	mov r9d, 520
	call convert_utf16_if_no_length
	test eax, eax
	jle .Ld8f85
.Ld8dad:
	movzx eax, byte ptr [r14]
	cmp eax, 47
	je .Ld8dbc
	test eax, eax
	jne .Ld8dc0
	jmp .Ld8dc5
.Ld8dbc:
	mov byte ptr [r14], 92
.Ld8dc0:
	inc r14
	jmp .Ld8dad
.Ld8dc5:
	mov eax, dword ptr [rbp - 592]
	cmp eax, 1547656284
	sete cl
	cmp eax, 1547648860
	sete dl
	or dl, cl
	cmp eax, 1546542172
	sete al
	or al, dl
	movzx ebx, al
	lea r14, [4*rbx - 592]
	add r14, rbp
	lea rsi, [rip + aCGoodloader_6]
	mov edx, 14
	mov rdi, r14
	call strcasecmp
	test eax, eax
	je .Ld8e5b
	lea rsi, [rip + aCGoodloader_6]
	mov edx, 13
	mov rdi, r14
	call strcasecmp
	test eax, eax
	jne .Ld8e33
	cmp byte ptr [rbp + 4*rbx - 579], 0
	je .Ld8f54
.Ld8e33:
	mov rdi, r14
	mov esi, 58
	call strchr
	test rax, rax
	jne .Ld8f83
	mov qword ptr [rbp - 48], r15
	mov r15b, byte ptr [r14]
	cmp r15b, 92
	jne .Ld8e6d
	jmp .Ld8f83
.Ld8e5b:
	mov qword ptr [rbp - 48], r15
	lea r14, [4*rbx - 578]
	add r14, rbp
	mov r15b, byte ptr [r14]
.Ld8e6d:
	test r15b, r15b
	je .Ld8f41
	mov qword ptr [rbp - 64], r13
	mov r12, r14
	mov qword ptr [rbp - 56], r14
	mov r13, r14
.Ld8e84:
	mov rdi, r13
	mov esi, 92
	call strchr
	mov r14, rax
	test rax, rax
	je .Ld8ea1
	mov rbx, r14
	sub rbx, r13
	jmp .Ld8eac
.Ld8ea1:
	mov rdi, r13
	call strlen
	mov rbx, rax
.Ld8eac:
	test rbx, rbx
	je .Ld8f12
	cmp rbx, 1
	je .Ld8ef2
	cmp rbx, 2
	jne .Ld8ef8
	cmp r15b, 46
	jne .Ld8ef8
	cmp byte ptr [r13 + 1], 46
	jne .Ld8ef8
	cmp r12, qword ptr [rbp - 56]
	je .Ld8f83
	dec r12
	mov rax, r12
.Ld8eda:
	mov r12, rax
	cmp rax, qword ptr [rbp - 56]
	jbe .Ld8f12
	lea rax, [r12 - 1]
	cmp byte ptr [r12 - 1], 92
	jne .Ld8eda
	jmp .Ld8f12
.Ld8ef2:
	cmp r15b, 46
	je .Ld8f12
.Ld8ef8:
	mov rdi, r12
	mov rsi, r13
	mov rdx, rbx
	call memmove
	add r12, rbx
	inc r12
	mov byte ptr [r12 - 1], 92
.Ld8f12:
	test r14, r14
	je .Ld8f2a
	mov r13, r14
	inc r13
	mov r15b, byte ptr [r14 + 1]
	test r15b, r15b
	jne .Ld8e84
.Ld8f2a:
	mov byte ptr [r12], 0
	mov r14, qword ptr [rbp - 56]
	cmp r12, r14
	jbe .Ld8f4a
	dec r12
	mov r13, qword ptr [rbp - 64]
	jmp .Ld8f44
.Ld8f41:
	mov r12, r14
.Ld8f44:
	mov r15, qword ptr [rbp - 48]
	jmp .Ld8f62
.Ld8f4a:
	mov r13, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 48]
	jmp .Ld8f67
.Ld8f54:
	lea r14, [4*rbx - 579]
	add r14, rbp
	mov r12, r14
.Ld8f62:
	mov byte ptr [r12], 0
.Ld8f67:
	mov rdi, r14
	call strlen
	cmp rax, r15
	jae .Ld8f83
	mov rdi, r13
	mov rsi, r14
	call copy_string_bounded_import
	mov bl, 1
	jmp .Ld8f85
.Ld8f83:
	xor ebx, ebx
.Ld8f85:
	mov eax, ebx
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size translate_windows_path, . - translate_windows_path
.endif

// Returns Windows file attributes for a translated path.
.ifndef FROM_C_get_host_path_attributes
	.section .text.get_host_path_attributes,"ax",@progbits
	.globl get_host_path_attributes
	.type get_host_path_attributes,@function
get_host_path_attributes:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14, rdi
	lea rsi, [rbp - 40]
	call find_file_info
	mov ebx, 128
	test al, al
	jne .Ld8fd5
	mov rdi, r14
	call has_named_picture
	test al, al
	jne .Ld8fd5
	mov rdi, r14
	call does_folder_exist
	movzx ebx, al
	dec ebx
	or ebx, 16
.Ld8fd5:
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_host_path_attributes, . - get_host_path_attributes
.endif

// Translates a Windows path and normalizes its case and separators.
.ifndef FROM_C_resolve_windows_path
	.section .text.resolve_windows_path,"ax",@progbits
	.globl resolve_windows_path
	.type resolve_windows_path,@function
resolve_windows_path:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov edx, 96
	call translate_windows_path
	mov r14d, eax
	test al, al
	je .Ld9033
	mov cl, byte ptr [rbx]
	test cl, cl
	je .Ld9042
	inc rbx
	mov eax, 47
.Ld9009:
	lea edx, [rcx - 65]
	mov esi, ecx
	or sil, 32
	cmp cl, 92
	movzx ecx, cl
	cmove ecx, eax
	cmp dl, 26
	movzx edx, sil
	cmovae edx, ecx
	mov byte ptr [rbx - 1], dl
	mov cl, byte ptr [rbx]
	inc rbx
	test cl, cl
	jne .Ld9009
	jmp .Ld9042
.Ld9033:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 3
.Ld9042:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size resolve_windows_path, . - resolve_windows_path
.endif

// Returns the table of exported file and folder functions.
.ifndef FROM_C_get_directory_export_table
	.section .text.get_directory_export_table,"ax",@progbits
	.globl get_directory_export_table
	.type get_directory_export_table,@function
get_directory_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_files_pointer_1f5e78]
	pop rbp
	ret
	int3
	lea rax, [rip + get_file_attributes]
	jmp inside_434d7
	lea rax, [rip + get_file_attributes_ex]
	jmp inside_434d7
	lea rax, [rip + create_directory]
	jmp inside_434d7
	lea rax, [rip + delete_file]
	jmp inside_434d7
	lea rax, [rip + move_file]
	jmp inside_434d7
	lea rax, [rip + move_file_thunk]
	jmp inside_434d7
	lea rax, [rip + copy_file]
	jmp inside_434d7
	lea rax, [rip + copy_file_ex]
	jmp inside_434d7
	lea rax, [rip + copy_file_with_parameters]
	jmp inside_434d7
	lea rax, [rip + create_directory_ex]
	jmp inside_434d7
	lea rax, [rip + get_temp_file_name]
	jmp inside_434d7
	lea rax, [rip + find_first_file]
	jmp inside_434d7
	lea rax, [rip + find_first_file_thunk]
	jmp inside_434d7
	lea rax, [rip + find_next_file]
	jmp inside_434d7
	lea rax, [rip + find_close]
	jmp inside_434d7
	lea rax, [rip + get_current_directory]
	jmp inside_434d7
	lea rax, [rip + set_current_directory]
	jmp inside_434d7
	lea rax, [rip + get_full_path_name]
	jmp inside_434d7
	lea rax, [rip + get_system_directory]
	jmp inside_434d7
	lea rax, [rip + get_windows_directory]
	jmp inside_434d7
	.size get_directory_export_table, . - get_directory_export_table
.endif

// Returns the attributes of a file or -1.
.ifndef FROM_C_get_file_attributes
	.section .text.get_file_attributes,"ax",@progbits
	.globl get_file_attributes
	.type get_file_attributes,@function
get_file_attributes:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	lea rsi, [rbp - 112]
	call resolve_windows_path
	mov ebx, 4294967295
	test al, al
	je .Ld9189
	lea rdi, [rbp - 112]
	call get_host_path_attributes
	mov ebx, eax
	xor r14d, r14d
	cmp eax, -1
	sete r14b
	add r14d, r14d
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.Ld9189:
	mov eax, ebx
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_file_attributes, . - get_file_attributes
.endif

// Fills attributes, times and size of a path.
.ifndef FROM_C_get_file_attributes_ex
	.section .text.get_file_attributes_ex,"ax",@progbits
	.globl get_file_attributes_ex
	.type get_file_attributes_ex,@function
get_file_attributes_ex:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 120
	mov rbx, rdx
	mov r15, rdi
	call get_file_attributes
	cmp eax, -1
	je .Ld91f2
	mov r14d, eax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	mov qword ptr [rbp - 32], 0
	lea rsi, [rbp - 144]
	mov rdi, r15
	call resolve_windows_path
	test al, al
	je .Ld91f9
	lea rdi, [rbp - 144]
	lea r15, [rbp - 48]
	mov rsi, r15
	call find_file_info
	mov rax, qword ptr [r15]
	mov rcx, qword ptr [r15 + 8]
	jmp .Ld91fd
.Ld91f2:
	xor eax, eax
	jmp .Ld92a6
.Ld91f9:
	xor ecx, ecx
	xor eax, eax
.Ld91fd:
	mov dword ptr [rbx], r14d
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 4], xmm0
	mov qword ptr [rbx + 20], 0
	ror rax, 32
	mov qword ptr [rbx + 28], rax
	test rcx, rcx
	movabs rax, 134100000000000000
	cmovne rax, rcx
	mov rcx, rax
	shr rcx, 32
	movdqa xmm0, xmmword ptr [rip + block_16b670]
	mov edx, 2
	movdqa xmm1, xmmword ptr [rip + block_16c1e0]
	movdqa xmm2, xmmword ptr [rip + windows_files_block_16c100]
	pshufd xmm3, xmm2, 245
	movdqa xmm4, xmmword ptr [rip + block_16b5c0]
.Ld9259:
	movdqa xmm5, xmm0
	pxor xmm5, xmm1
	movdqa xmm6, xmm2
	pcmpgtd xmm6, xmm5
	pshufd xmm5, xmm5, 245
	pcmpeqd xmm5, xmm3
	pand xmm5, xmm6
	movd esi, xmm5
	test sil, 1
	je .Ld9284
	mov dword ptr [rbx + 4*rdx - 4], eax
.Ld9284:
	pextrb esi, xmm5, 8
	test sil, 1
	je .Ld9293
	mov dword ptr [rbx + 4*rdx], ecx
.Ld9293:
	paddq xmm0, xmm4
	add rdx, 2
	cmp rdx, 8
	jne .Ld9259
	mov eax, 1
.Ld92a6:
	add rsp, 120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_file_attributes_ex, . - get_file_attributes_ex
.endif

// Creates a folder, failing if it already exists.
.ifndef FROM_C_create_directory
	.section .text.create_directory,"ax",@progbits
	.globl create_directory
	.type create_directory,@function
create_directory:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	lea rsi, [rbp - 112]
	call resolve_windows_path
	xor ebx, ebx
	test al, al
	je .Ld930d
	lea rdi, [rbp - 112]
	call get_host_path_attributes
	cmp eax, -1
	je .Ld92ea
	call get_current_thread_block
	mov dword ptr [rax + 7820], 183
	jmp .Ld930d
.Ld92ea:
	lea rdi, [rbp - 112]
	call create_virtual_folder
	mov ebx, eax
	xor al, 1
	movzx eax, al
	lea r14d, [rax + 4*rax]
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx ebx, bl
.Ld930d:
	mov eax, ebx
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
	.size create_directory, . - create_directory
.endif

// Deletes a file, refusing folders.
.ifndef FROM_C_delete_file
	.section .text.delete_file,"ax",@progbits
	.globl delete_file
	.type delete_file,@function
delete_file:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	lea rsi, [rbp - 112]
	call resolve_windows_path
	xor ebx, ebx
	test al, al
	je .Ld9379
	lea rdi, [rbp - 112]
	call get_host_path_attributes
	cmp eax, -1
	je .Ld9356
	and eax, 16
	je .Ld9356
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	jmp .Ld9379
.Ld9356:
	lea rdi, [rbp - 112]
	call delete_virtual_file
	mov ebx, eax
	xor al, 1
	movzx r14d, al
	add r14d, r14d
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx ebx, bl
.Ld9379:
	mov eax, ebx
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
	.size delete_file, . - delete_file
.endif

// Renames a file or folder.
.ifndef FROM_C_move_file
	.section .text.move_file,"ax",@progbits
	.globl move_file
	.type move_file,@function
move_file:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 192
	mov r14, rsi
	lea rsi, [rbp - 208]
	call resolve_windows_path
	xor ebx, ebx
	test al, al
	je .Ld93e1
	lea rsi, [rbp - 112]
	mov rdi, r14
	call resolve_windows_path
	test al, al
	je .Ld93e1
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 112]
	call rename_virtual_file
	mov ebx, eax
	xor al, 1
	movzx r14d, al
	add r14d, r14d
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx ebx, bl
.Ld93e1:
	mov eax, ebx
	add rsp, 192
	pop rbx
	pop r14
	pop rbp
	ret
	.size move_file, . - move_file
.endif

// Passes its arguments on to the rename routine.
.ifndef FROM_C_move_file_thunk
	.section .text.move_file_thunk,"ax",@progbits
	.globl move_file_thunk
	.type move_file_thunk,@function
move_file_thunk:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x8b,0xff,0xff,0xff
	.size move_file_thunk, . - move_file_thunk
.endif

// Copies a file, optionally refusing to overwrite.
.ifndef FROM_C_copy_file
	.section .text.copy_file,"ax",@progbits
	.globl copy_file
	.type copy_file,@function
copy_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 232
	mov r14d, edx
	mov r15, rsi
	lea rsi, [rbp - 256]
	call resolve_windows_path
	xor ebx, ebx
	test al, al
	je .Ld94ee
	lea rsi, [rbp - 160]
	mov rdi, r15
	call resolve_windows_path
	test al, al
	je .Ld94ee
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 56]
	call find_file_info
	test al, al
	je .Ld947a
	test r14d, r14d
	je .Ld948b
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 56]
	call find_file_info
	test al, al
	je .Ld948b
	call get_current_thread_block
	mov dword ptr [rax + 7820], 80
	jmp .Ld94ee
.Ld947a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	jmp .Ld94ee
.Ld948b:
	lea rsi, [rbp - 32]
	mov qword ptr [rsi], 0
	lea rdi, [rbp - 256]
	call load_whole_file
	test rax, rax
	je .Ld94da
	mov rbx, rax
	mov rdx, qword ptr [rbp - 32]
	lea rdi, [rbp - 160]
	mov rsi, rax
	call write_virtual_file
	mov r14d, eax
	mov rdi, rbx
	call free
	movzx ebx, r14b
	xor r14b, 1
	movzx eax, r14b
	lea r14d, [rax + 4*rax]
	jmp .Ld94e2
.Ld94da:
	mov r14d, 5
	xor ebx, ebx
.Ld94e2:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.Ld94ee:
	mov eax, ebx
	add rsp, 232
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_file, . - copy_file
.endif

// CopyFileEx: honors the cancel flag and fail-if-exists flag.
.ifndef FROM_C_copy_file_ex
	.section .text.copy_file_ex,"ax",@progbits
	.globl copy_file_ex
	.type copy_file_ex,@function
copy_file_ex:
	test r8, r8
	.byte 0x74,0x1d
	cmp dword ptr [r8], 0
	.byte 0x74,0x17
	.size copy_file_ex, . - copy_file_ex
.endif

// Sets request aborted and returns false.
.ifndef FROM_C_fail_copy_aborted
	.section .text.fail_copy_aborted,"ax",@progbits
	.globl fail_copy_aborted
	.type fail_copy_aborted,@function
fail_copy_aborted:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1235
	xor eax, eax
	pop rbp
	ret
	.globl inside_d9520
inside_d9520:
	and r9d, 1
	mov edx, r9d
	jmp copy_file
	.size fail_copy_aborted, . - fail_copy_aborted
.endif

// CopyFile2 shape: copies and returns a result code.
.ifndef FROM_C_copy_file_with_parameters
	.section .text.copy_file_with_parameters,"ax",@progbits
	.globl copy_file_with_parameters
	.type copy_file_with_parameters,@function
copy_file_with_parameters:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rdx
	xor ebx, ebx
	mov edx, 0
	test rax, rax
	je .Ld9547
	mov edx, dword ptr [rax + 4]
	and edx, 1
.Ld9547:
	call copy_file
	test eax, eax
	jne .Ld9560
	call get_current_thread_block
	mov ebx, 2147942400
	or ebx, dword ptr [rax + 7820]
.Ld9560:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size copy_file_with_parameters, . - copy_file_with_parameters
.endif

// Creates a folder, ignoring the template argument.
.ifndef FROM_C_create_directory_ex
	.section .text.create_directory_ex,"ax",@progbits
	.globl create_directory_ex
	.type create_directory_ex,@function
create_directory_ex:
	push rbp
	mov rbp, rsp
	mov rdi, rsi
	pop rbp
	jmp create_directory
	.size create_directory_ex, . - create_directory_ex
.endif

// Builds a temporary file name and creates the file if it is new.
.ifndef FROM_C_get_temp_file_name
	.section .text.get_temp_file_name,"ax",@progbits
	.globl get_temp_file_name
	.type get_temp_file_name,@function
get_temp_file_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov rbx, rcx
	mov r14d, edx
	movzx ecx, word ptr [rdi]
	test cx, cx
	je .Ld95c8
	xor edx, edx
.Ld9597:
	mov word ptr [rbx + 2*rdx], cx
	lea rax, [rdx + 1]
	cmp rdx, 244
	ja .Ld95b5
	movzx ecx, word ptr [rdi + 2*rdx + 2]
	mov rdx, rax
	test cx, cx
	jne .Ld9597
.Ld95b5:
	cmp word ptr [rbx + 2*rax - 2], 92
	je .Ld95ca
	mov word ptr [rbx + 2*rax], 92
	inc rax
	jmp .Ld95ca
.Ld95c8:
	xor eax, eax
.Ld95ca:
	test rsi, rsi
	je .Ld95f7
	lea rdx, [rbx + 2*rax]
	xor ecx, ecx
.Ld95d5:
	movzx edi, word ptr [rsi + 2*rcx]
	test di, di
	je .Ld95f4
	mov word ptr [rdx + 2*rcx], di
	lea rdi, [rcx + 1]
	cmp rcx, 2
	mov rcx, rdi
	jb .Ld95d5
	add rax, rdi
	jmp .Ld95f7
.Ld95f4:
	add rax, rcx
.Ld95f7:
	movzx ecx, r14w
	mov dword ptr [rbp - 44], ecx
	lea r13, [rbx + 2*rax]
	xor r12d, r12d
.Ld9605:
	mov r15d, dword ptr [rbp - 44]
	test r14d, r14d
	jne .Ld962f
	mov eax, dword ptr [rip + windows_files_int_3e1b34]
	test eax, eax
	je .Ld961c
	inc eax
	jmp .Ld9624
.Ld961c:
	call get_mod_tick_count
	or eax, 1
.Ld9624:
	movzx r15d, ax
	mov dword ptr [rip + windows_files_int_3e1b34], r15d
.Ld962f:
	mov esi, 16
	lea rdi, [rbp - 64]
	lea rdx, [rip + aXTmp]
	mov ecx, r15d
	xor eax, eax
	call measure_text_length_import
	test eax, eax
	js .Ld9664
	inc eax
	xor ecx, ecx
.Ld9651:
	movsx edx, byte ptr [rbp + rcx - 64]
	mov word ptr [r13 + 2*rcx], dx
	inc rcx
	cmp rax, rcx
	jne .Ld9651
.Ld9664:
	test r14d, r14d
	jne .Ld96de
	mov rdi, rbx
	lea rsi, [rbp - 160]
	call resolve_windows_path
	test al, al
	je .Ld96db
	test r15d, r15d
	je .Ld9692
	lea rdi, [rbp - 160]
	call get_host_path_attributes
	cmp eax, -1
	je .Ld96b3
.Ld9692:
	inc r12d
	cmp r12d, 65535
	jne .Ld9605
	call get_current_thread_block
	mov dword ptr [rax + 7820], 80
	jmp .Ld96db
.Ld96b3:
	lea rsi, [rip + data_15b0c2]
	lea rdi, [rbp - 160]
	xor edx, edx
	call write_virtual_file
	test al, al
	jne .Ld96de
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
.Ld96db:
	xor r15d, r15d
.Ld96de:
	mov eax, r15d
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_temp_file_name, . - get_temp_file_name
.endif

// Lists a folder by pattern and returns a search handle with the first entry.
.ifndef FROM_C_find_first_file
	.section .text.find_first_file,"ax",@progbits
	.globl find_first_file
	.type find_first_file,@function
find_first_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	mov r15d, ecx
	mov r13, rdx
	lea rbx, [rbp - 272]
	mov rsi, rbx
	call resolve_windows_path
	mov r12, -1
	test al, al
	je .Ld9985
	mov rdi, rbx
	mov esi, 47
	call strrchr
	mov r14, rax
	lea rsi, [rax + 1]
	test rax, rax
	cmove rsi, rbx
	lea rdi, [rbp - 176]
	call copy_string_bounded_import
	test r14, r14
	je .Ld975a
	mov byte ptr [r14], 0
	jmp .Ld9761
.Ld975a:
	mov byte ptr [rbp - 272], 0
.Ld9761:
	cmp dword ptr [rbp - 176], 2764330
	jne .Ld9776
	mov word ptr [rbp - 176], 42
.Ld9776:
	lea rdi, [rbp - 272]
	call does_folder_exist
	test al, al
	je .Ld995d
	mov dword ptr [rbp - 44], r15d
	mov edi, 40
	call malloc
	test rax, rax
	je .Ld9976
	mov r15, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 24], xmm0
	movups xmmword ptr [rax + 8], xmm0
	movabs rax, 5743050758
	mov qword ptr [r15], rax
	mov rdi, r15
	call store_object_in_free_slot
	test al, al
	je .Ld996e
	mov qword ptr [rbp - 80], r13
	mov rax, r15
	add rax, 8
	lea rcx, [rip + free_find_entries]
	mov qword ptr [rax], rcx
	lea r12, [rbp - 400]
	xorps xmm0, xmm0
	movaps xmmword ptr [r12 + 96], xmm0
	movaps xmmword ptr [r12 + 80], xmm0
	movaps xmmword ptr [r12 + 64], xmm0
	movaps xmmword ptr [r12 + 48], xmm0
	movaps xmmword ptr [r12 + 32], xmm0
	movaps xmmword ptr [r12 + 16], xmm0
	movaps xmmword ptr [r12], xmm0
	mov qword ptr [r12 + 112], 0
	mov byte ptr [r12 + 112], 1
	lea rax, [rip + text_15b13b]
	mov qword ptr [rbp - 64], rax
	lea rax, [rip + text_15fc06]
	mov qword ptr [rbp - 56], rax
	xor r13d, r13d
	lea rbx, [rbp - 176]
.Ld9843:
	mov r14, qword ptr [rbp + r13 - 64]
	mov rdi, rbx
	mov rsi, r14
	call match_wildcard_pattern
	test al, al
	je .Ld986d
	mov rdi, r12
	mov rsi, r14
	call copy_string_bounded_import
	mov rdi, r15
	mov rsi, r12
	call append_find_entry
.Ld986d:
	add r13, 8
	cmp r13, 16
	jne .Ld9843
	movsxd rax, dword ptr [r15 + 32]
	mov qword ptr [rbp - 72], rax
	lea rsi, [rbp - 64]
	mov dword ptr [rsi], 0
	lea rdi, [rbp - 272]
	lea rdx, [rbp - 400]
	call find_next_directory_entry
	test al, al
	je .Ld98f8
	lea r12, [rbp - 176]
	lea r13, [rbp - 400]
	lea rbx, [rbp - 272]
	lea r14, [rbp - 64]
.Ld98b9:
	mov rdi, r12
	mov rsi, r13
	call match_wildcard_pattern
	test al, al
	je .Ld98e6
	cmp dword ptr [rbp - 44], 1
	jne .Ld98d7
	cmp byte ptr [rbp - 288], 0
	je .Ld98e6
.Ld98d7:
	mov rdi, r15
	mov rsi, r13
	call append_find_entry
	test al, al
	je .Ld98f8
.Ld98e6:
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r13
	call find_next_directory_entry
	test al, al
	jne .Ld98b9
.Ld98f8:
	mov eax, dword ptr [r15 + 32]
	mov rcx, qword ptr [rbp - 72]
	cmp eax, ecx
	jle .Ld9922
	imul rdi, rcx, 120
	add rdi, qword ptr [r15 + 24]
	sub eax, ecx
	movsxd rsi, eax
	lea rcx, [rip + compare_find_entries]
	mov edx, 120
	call import_thunk_libc_0a0
.Ld9922:
	mov rdi, r15
	call find_handle_of_object
	mov r12, rax
	mov rdi, rax
	mov rsi, qword ptr [rbp - 80]
	call find_next_file
	test eax, eax
	jne .Ld9985
	mov rdi, r12
	call release_handle_object
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	mov r12, -1
	jmp .Ld9985
.Ld995d:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 3
	jmp .Ld9985
.Ld996e:
	mov rdi, r15
	call free
.Ld9976:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
.Ld9985:
	mov rax, r12
	add rsp, 360
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_first_file, . - find_first_file
.endif

// Frees the memory of a search.
.ifndef FROM_C_free_find_entries
	.section .text.free_find_entries,"ax",@progbits
	.globl free_find_entries
	.type free_find_entries,@function
free_find_entries:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rdi + 24]
	pop rbp
	jmp free
	.size free_find_entries, . - free_find_entries
.endif

// Appends a directory entry to a growing search result list.
.ifndef FROM_C_append_find_entry
	.section .text.append_find_entry,"ax",@progbits
	.globl append_find_entry
	.type append_find_entry,@function
append_find_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov eax, dword ptr [rdi + 32]
	test al, 31
	je .Ld99c6
	mov r15, qword ptr [r14 + 24]
	jmp .Ld9a0c
.Ld99c6:
	cdqe
	imul rdi, rax, 120
	add rdi, 3840
	call malloc
	test rax, rax
	je .Ld9a32
	mov r15, rax
	movsxd rax, dword ptr [r14 + 32]
	mov r12, qword ptr [r14 + 24]
	test rax, rax
	je .Ld99fc
	imul rdx, rax, 120
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
.Ld99fc:
	mov rdi, r12
	call free
	mov qword ptr [r14 + 24], r15
	mov eax, dword ptr [r14 + 32]
.Ld9a0c:
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 32], ecx
	cdqe
	imul rdi, rax, 120
	add rdi, r15
	mov ecx, 15
	mov rsi, rbx
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov al, 1
.Ld9a29:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Ld9a32:
	xor eax, eax
	jmp .Ld9a29
	.size append_find_entry, . - append_find_entry
.endif

// Returns the next entry of a search.
.ifndef FROM_C_find_next_file
	.section .text.find_next_file,"ax",@progbits
	.globl find_next_file
	.type find_next_file,@function
find_next_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	call look_up_handle_object
	mov r14d, 6
	test rax, rax
	je .Ld9a6b
	cmp dword ptr [rax], 1448083462
	jne .Ld9a6b
	movsxd r15, dword ptr [rax + 36]
	mov r14d, 18
	cmp r15d, dword ptr [rax + 32]
	jne .Ld9a84
.Ld9a6b:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	xor eax, eax
.Ld9a79:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Ld9a84:
	mov r14, qword ptr [rax + 24]
	lea ecx, [r15 + 1]
	mov dword ptr [rax + 36], ecx
	mov edx, 592
	mov rdi, rbx
	xor esi, esi
	call memset
	imul rax, r15, 120
	cmp byte ptr [r14 + rax + 112], 0
	mov ecx, 128
	mov edx, 16
	cmove edx, ecx
	mov dword ptr [rbx], edx
	mov rcx, qword ptr [r14 + rax + 96]
	ror rcx, 32
	mov qword ptr [rbx + 28], rcx
	mov rdx, qword ptr [r14 + rax + 104]
	test rdx, rdx
	movabs rcx, 134100000000000000
	cmovne rcx, rdx
	mov rdx, rcx
	shr rdx, 32
	movdqa xmm0, xmmword ptr [rip + block_16b670]
	mov esi, 2
	movdqa xmm1, xmmword ptr [rip + block_16c1e0]
	movdqa xmm2, xmmword ptr [rip + windows_files_block_16c100]
	pshufd xmm3, xmm2, 245
	movdqa xmm4, xmmword ptr [rip + block_16b5c0]
.Ld9b0b:
	movdqa xmm5, xmm0
	pxor xmm5, xmm1
	movdqa xmm6, xmm2
	pcmpgtd xmm6, xmm5
	pshufd xmm5, xmm5, 245
	pcmpeqd xmm5, xmm3
	pand xmm5, xmm6
	movd edi, xmm5
	test dil, 1
	je .Ld9b36
	mov dword ptr [rbx + 4*rsi - 4], ecx
.Ld9b36:
	pextrb edi, xmm5, 8
	test dil, 1
	je .Ld9b45
	mov dword ptr [rbx + 4*rsi], edx
.Ld9b45:
	paddq xmm0, xmm4
	add rsi, 2
	cmp rsi, 8
	jne .Ld9b0b
	add r14, rax
	add rbx, 44
	mov edi, 65001
	xor esi, esi
	mov rdx, r14
	mov ecx, 4294967295
	mov r8, rbx
	mov r9d, 260
	call convert_utf8_to_utf16
	mov eax, 1
	jmp .Ld9a79
	int3
	.size find_next_file, . - find_next_file
.endif

// Unsure: passes its arguments to a comparison routine.
.ifndef FROM_C_compare_find_entries
	.section .text.compare_find_entries,"ax",@progbits
	.globl compare_find_entries
	.type compare_find_entries,@function
compare_find_entries:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp strstr
	.size compare_find_entries, . - compare_find_entries
.endif

// Passes its arguments on to the folder search.
.ifndef FROM_C_find_first_file_thunk
	.section .text.find_first_file_thunk,"ax",@progbits
	.globl find_first_file_thunk
	.type find_first_file_thunk,@function
find_first_file_thunk:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	xor ecx, ecx
	pop rbp
	jmp find_first_file
	.size find_first_file_thunk, . - find_first_file_thunk
.endif

// Closes a search handle.
.ifndef FROM_C_find_close
	.section .text.find_close,"ax",@progbits
	.globl find_close
	.type find_close,@function
find_close:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call release_handle_object
	mov ebx, eax
	xor eax, eax
	test bl, bl
	mov r14d, 6
	cmovne r14d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx eax, bl
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_close, . - find_close
.endif

// Returns C:\GoodLoader as the current folder.
.ifndef FROM_C_get_current_directory
	.section .text.get_current_directory,"ax",@progbits
	.globl get_current_directory
	.type get_current_directory,@function
get_current_directory:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov r14d, edi
	movabs rax, 26021477658750796
	lea rdi, [rbp - 32]
	mov qword ptr [rdi + 7], rax
	movabs rax, 5504647168282868291
	mov qword ptr [rdi], rax
	mov byte ptr [rdi + 13], 0
	call strlen
	mov rcx, rax
	inc eax
	cmp eax, r14d
	ja .Ld9c29
	cmp eax, 1
	adc eax, 0
	xor edx, edx
.Ld9c16:
	movzx esi, byte ptr [rbp + rdx - 32]
	mov word ptr [rbx + 2*rdx], si
	inc rdx
	cmp rax, rdx
	jne .Ld9c16
	mov eax, ecx
.Ld9c29:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_current_directory, . - get_current_directory
.endif

// Succeeds only for the root folder.
.ifndef FROM_C_set_current_directory
	.section .text.set_current_directory,"ax",@progbits
	.globl set_current_directory
	.type set_current_directory,@function
set_current_directory:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	lea rsi, [rbp - 112]
	call resolve_windows_path
	xor ebx, ebx
	test al, al
	je .Ld9c6a
	xor ebx, ebx
	xor eax, eax
	cmp byte ptr [rbp - 112], 0
	sete bl
	setne al
	lea r14d, [rax + 2*rax]
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.Ld9c6a:
	mov eax, ebx
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_current_directory, . - set_current_directory
.endif

// Makes a full C:\GoodLoader path from a path.
.ifndef FROM_C_get_full_path_name
	.section .text.get_full_path_name,"ax",@progbits
	.globl get_full_path_name
	.type get_full_path_name,@function
get_full_path_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 560
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	lea rsi, [rbp - 304]
	mov edx, 260
	call translate_windows_path
	test al, al
	je .Ld9d2e
	movabs rax, 26021477658750796
	lea r12, [rbp - 592]
	mov qword ptr [r12 + 7], rax
	movabs rax, 5504647168282868291
	mov qword ptr [r12], rax
	lea rsi, [rbp - 304]
	mov rdi, r12
	call import_thunk_libc_2e8
	mov rdi, r12
	call strlen
	mov rcx, rax
	inc eax
	cmp eax, r15d
	ja .Ld9d0d
	cmp eax, 1
	adc eax, 0
	xor edx, edx
.Ld9cf6:
	movzx esi, byte ptr [rbp + rdx - 592]
	mov word ptr [r14 + 2*rdx], si
	inc rdx
	cmp rax, rdx
	jne .Ld9cf6
	mov eax, ecx
.Ld9d0d:
	test rbx, rbx
	je .Ld9d3f
	cmp eax, r15d
	jae .Ld9d3f
.Ld9d17:
	mov qword ptr [rbx], r14
.Ld9d1a:
	add r14, 2
	movzx ecx, word ptr [r14 - 2]
	cmp ecx, 92
	je .Ld9d17
	test ecx, ecx
	jne .Ld9d1a
	jmp .Ld9d3f
.Ld9d2e:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 3
	xor eax, eax
.Ld9d3f:
	add rsp, 560
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_full_path_name, . - get_full_path_name
.endif

// Returns C:\Windows\System32.
.ifndef FROM_C_get_system_directory
	.section .text.get_system_directory,"ax",@progbits
	.globl get_system_directory
	.type get_system_directory,@function
get_system_directory:
	push rbp
	mov rbp, rsp
	mov eax, 20
	cmp esi, 20
	jb .Ld9d7c
	xor eax, eax
	lea rcx, [rip + aCWindowsSystem_0]
.Ld9d66:
	movzx edx, byte ptr [rax + rcx]
	mov word ptr [rdi + 2*rax], dx
	inc rax
	cmp rax, 20
	jne .Ld9d66
	mov eax, 19
.Ld9d7c:
	pop rbp
	ret
	.size get_system_directory, . - get_system_directory
.endif

// Returns C:\Windows.
.ifndef FROM_C_get_windows_directory
	.section .text.get_windows_directory,"ax",@progbits
	.globl get_windows_directory
	.type get_windows_directory,@function
get_windows_directory:
	push rbp
	mov rbp, rsp
	mov eax, 11
	cmp esi, 11
	jb .Ld9dab
	xor eax, eax
	lea rcx, [rip + aCWindows]
.Ld9d95:
	movzx edx, byte ptr [rax + rcx]
	mov word ptr [rdi + 2*rax], dx
	inc rax
	cmp rax, 11
	jne .Ld9d95
	mov eax, 10
.Ld9dab:
	pop rbp
	ret
	.size get_windows_directory, . - get_windows_directory
.endif

// Maps a folder number to a known folder and returns its wide path.
.ifndef FROM_C_SHGetFolderPathW
	.section .text.SHGetFolderPathW,"ax",@progbits
	.globl SHGetFolderPathW
	.type SHGetFolderPathW,@function
SHGetFolderPathW:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14d, 2147942487
	test r8, r8
	je .Ldf763
	mov rbx, r8
	mov word ptr [r8], 0
	movzx ecx, sil
	xor eax, eax
	lea rdx, [rip + windows_files_data_1bc490]
.Ldf6ea:
	cmp dword ptr [rax + rdx], ecx
	je .Ldf6fb
	add rax, 8
	cmp rax, 64
	jne .Ldf6ea
	jmp .Ldf763
.Ldf6fb:
	mov eax, dword ptr [rax + rdx + 4]
	lea rdi, [rbp - 40]
	mov dword ptr [rdi], eax
	mov dword ptr [rdi + 4], 0
	xor eax, eax
	mov qword ptr [rdi + 8], rax
	lea rcx, [rbp - 24]
	mov qword ptr [rcx], rax
	call SHGetKnownFolderPath
	mov r14d, eax
	test eax, eax
	jne .Ldf763
	mov rdi, qword ptr [rbp - 24]
	movzx eax, word ptr [rdi]
	xor r14d, r14d
	test ax, ax
	je .Ldf756
	xor edx, edx
.Ldf736:
	mov word ptr [rbx + 2*rdx], ax
	lea rcx, [rdx + 1]
	cmp rdx, 257
	ja .Ldf758
	movzx eax, word ptr [rdi + 2*rdx + 2]
	mov rdx, rcx
	test ax, ax
	jne .Ldf736
	jmp .Ldf758
.Ldf756:
	xor ecx, ecx
.Ldf758:
	mov word ptr [rbx + 2*rcx], 0
	call free_a8957
.Ldf763:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size SHGetFolderPathW, . - SHGetFolderPathW
.endif

// Builds the user folder path for a known folder id, or logs an unknown one.
.ifndef FROM_C_SHGetKnownFolderPath
	.section .text.SHGetKnownFolderPath,"ax",@progbits
	.globl SHGetKnownFolderPath
	.type SHGetKnownFolderPath,@function
SHGetKnownFolderPath:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 640
	mov rbx, rcx
	mov qword ptr [rcx], 0
	mov esi, dword ptr [rdi]
	mov r14d, 8
	lea r12, [rip + windows_files_data_1f7470]
.Ldf79a:
	cmp esi, dword ptr [r14 + r12 - 8]
	je .Ldf7ce
	add r14, 16
	cmp r14, 152
	jne .Ldf79a
	movzx edx, word ptr [rdi + 4]
	movzx ecx, word ptr [rdi + 6]
	lea rdi, [rip + aTheModAsksForA]
	xor eax, eax
	call write_log_line_cc1cc
	mov eax, 2147942402
	jmp .Ldf89c
.Ldf7ce:
	lea r15, [rbp - 672]
	mov edx, 260
	mov rdi, r15
	xor esi, esi
	call memset
	mov dword ptr [r15], 1919251317
	mov byte ptr [r15 + 4], 92
	mov r14, qword ptr [r14 + r12]
	mov rdi, r15
	mov rsi, r14
	call import_thunk_libc_2e8
	lea rsi, [rbp - 128]
	mov rdi, r15
	call normalize_file_path
	test al, al
	je .Ldf818
	lea rdi, [rbp - 128]
	call create_virtual_folder
.Ldf818:
	movabs rax, 26021477658750796
	lea r15, [rbp - 400]
	mov qword ptr [r15 + 7], rax
	movabs rax, 5504647168282868291
	mov qword ptr [r15], rax
	lea rsi, [rbp - 672]
	mov rdi, r15
	call import_thunk_libc_2e8
	mov rdi, r15
	call strlen
	cmp byte ptr [r14], 1
	mov r14, rax
	sbb r14, 0
	lea rdi, [2*r14 + 2]
	call malloc_a8935
	test rax, rax
	je .Ldf897
	test r14, r14
	je .Ldf889
	xor ecx, ecx
.Ldf875:
	movsx edx, byte ptr [rbp + rcx - 400]
	mov word ptr [rax + 2*rcx], dx
	inc rcx
	cmp r14, rcx
	jne .Ldf875
.Ldf889:
	mov word ptr [rax + 2*r14], 0
	mov qword ptr [rbx], rax
	xor eax, eax
	jmp .Ldf89c
.Ldf897:
	mov eax, 2147942414
.Ldf89c:
	add rsp, 640
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size SHGetKnownFolderPath, . - SHGetKnownFolderPath
.endif

// Maps a folder number to a known folder and returns its narrow path.
.ifndef FROM_C_SHGetFolderPathA
	.section .text.SHGetFolderPathA,"ax",@progbits
	.globl SHGetFolderPathA
	.type SHGetFolderPathA,@function
SHGetFolderPathA:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14d, 2147942487
	test r8, r8
	je .Ldf964
	mov rbx, r8
	mov byte ptr [r8], 0
	movzx ecx, sil
	xor eax, eax
	lea rdx, [rip + windows_files_data_1bc4d0]
.Ldf8ee:
	cmp dword ptr [rax + rdx], ecx
	je .Ldf8ff
	add rax, 8
	cmp rax, 64
	jne .Ldf8ee
	jmp .Ldf964
.Ldf8ff:
	mov eax, dword ptr [rax + rdx + 4]
	lea rdi, [rbp - 40]
	mov dword ptr [rdi], eax
	mov dword ptr [rdi + 4], 0
	xor eax, eax
	mov qword ptr [rdi + 8], rax
	lea rcx, [rbp - 24]
	mov qword ptr [rcx], rax
	call SHGetKnownFolderPath
	mov r14d, eax
	test eax, eax
	jne .Ldf964
	mov rdi, qword ptr [rbp - 24]
	movzx eax, word ptr [rdi]
	xor r14d, r14d
	test ax, ax
	je .Ldf959
	xor ecx, ecx
.Ldf93a:
	mov byte ptr [rbx + rcx], al
	lea rdx, [rcx + 1]
	cmp rcx, 257
	ja .Ldf95b
	movzx eax, word ptr [rdi + 2*rcx + 2]
	mov rcx, rdx
	test ax, ax
	jne .Ldf93a
	jmp .Ldf95b
.Ldf959:
	xor edx, edx
.Ldf95b:
	mov byte ptr [rbx + rdx], 0
	call free_a8957
.Ldf964:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size SHGetFolderPathA, . - SHGetFolderPathA
.endif

// Returns the fixed table of functions this part offers.
.ifndef FROM_C_get_volume_export_table
	.section .text.get_volume_export_table,"ax",@progbits
	.globl get_volume_export_table
	.type get_volume_export_table,@function
get_volume_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_files_pointer_1f7500]
	pop rbp
	ret
	int3
	lea rax, [rip + GetDriveTypeA]
	jmp inside_434d7
	lea rax, [rip + GetLogicalDriveStringsA]
	jmp inside_434d7
	.size get_volume_export_table, . - get_volume_export_table
.endif

// Forwards to the volume information routine.
.ifndef FROM_C_GetVolumeInformationW
	.section .text.GetVolumeInformationW,"ax",@progbits
	.globl GetVolumeInformationW
	.type GetVolumeInformationW,@function
GetVolumeInformationW:
	lea rax, [rip + fill_volume_information_wide]
	jmp call_function_with_windows_args
	.size GetVolumeInformationW, . - GetVolumeInformationW
.endif

// Forwards to the volume information routine.
.ifndef FROM_C_GetVolumeInformationA
	.section .text.GetVolumeInformationA,"ax",@progbits
	.globl GetVolumeInformationA
	.type GetVolumeInformationA,@function
GetVolumeInformationA:
	lea rax, [rip + fill_volume_information_narrow]
	jmp call_function_with_windows_args
	lea rax, [rip + GetVolumePathNameW]
	jmp inside_434d7
	lea rax, [rip + GetVolumePathNameA]
	jmp inside_434d7
	lea rax, [rip + GetLongPathNameW]
	jmp inside_434d7
	lea rax, [rip + GetLongPathNameA]
	jmp inside_434d7
	lea rax, [rip + SearchPathW]
	jmp inside_434d7
	lea rax, [rip + SearchPathA]
	jmp inside_434d7
	lea rax, [rip + succeed_and_clear_error_e1794]
	jmp inside_434d7
	lea rax, [rip + get_fixed_static_object]
	jmp inside_434d7
	lea rax, [rip + clear_wide_output_text]
	jmp inside_434d7
	lea rax, [rip + clear_narrow_output_text]
	jmp inside_434d7
	lea rax, [rip + PathIsFileSpecW]
	jmp inside_434d7
	lea rax, [rip + refuse_with_access_denied]
	jmp inside_434d7
	lea rax, [rip + refuse_as_not_supported]
	jmp inside_434d7
	lea rax, [rip + ReplaceFileA]
	jmp inside_434d7
	lea rax, [rip + GetFileAttributesExA]
	jmp inside_434d7
	lea rax, [rip + GetCompressedFileSizeW]
	jmp inside_434d7
	lea rax, [rip + LockFile]
	jmp inside_434d7
	lea rax, [rip + UnlockFile]
	jmp inside_434d7
	lea rax, [rip + CreateFileMappingA]
	jmp inside_434d7
	lea rax, [rip + OpenFileMappingA]
	jmp inside_434d7
	.size GetVolumeInformationA, . - GetVolumeInformationA
.endif

// Converts the path and calls the wide drive type routine.
.ifndef FROM_C_GetDriveTypeA
	.section .text.GetDriveTypeA,"ax",@progbits
	.globl GetDriveTypeA
	.type GetDriveTypeA,@function
GetDriveTypeA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1080
	mov r14, rdi
	cmp byte ptr [rip + windows_files_byte_3e1cf0], 1
	jne .Le0de1
	mov rbx, qword ptr [rip + windows_files_long_3e1ce8]
.Le0d87:
	test r14, r14
	je .Le0dc5
	lea r15, [rbp - 1072]
	mov qword ptr [r15 + 1040], 0
	mov edi, 65001
	xor esi, esi
	mov rdx, r14
	mov ecx, 4294967295
	mov r8, r15
	mov r9d, 520
	call convert_utf8_to_utf16
	test eax, eax
	jle .Le0dca
	mov qword ptr [rbp - 32], r15
	jmp .Le0dce
.Le0dc5:
	xor r15d, r15d
	jmp .Le0dce
.Le0dca:
	mov r15, qword ptr [rbp - 32]
.Le0dce:
	mov rcx, r15
	call rbx
	add rsp, 1080
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Le0de1:
	lea rdi, [rip + aGetdrivetypew_0]
	call find_builtin_windows_function
	mov rbx, rax
	mov qword ptr [rip + windows_files_long_3e1ce8], rax
	mov byte ptr [rip + windows_files_byte_3e1cf0], 1
	jmp .Le0d87
	.size GetDriveTypeA, . - GetDriveTypeA
.endif

// Writes the single drive C into the buffer.
.ifndef FROM_C_GetLogicalDriveStringsA
	.section .text.GetLogicalDriveStringsA,"ax",@progbits
	.globl GetLogicalDriveStringsA
	.type GetLogicalDriveStringsA,@function
GetLogicalDriveStringsA:
	push rbp
	mov rbp, rsp
	mov eax, 5
	cmp edi, 5
	jb .Le0e6a
	test rsi, rsi
	je .Le0e6a
	mov byte ptr [rsi + 4], 0
	mov dword ptr [rsi], 6044227
	mov eax, 4
.Le0e6a:
	pop rbp
	ret
	.size GetLogicalDriveStringsA, . - GetLogicalDriveStringsA
.endif

// Answers volume name, serial number and NTFS for the known drives, wide.
.ifndef FROM_C_fill_volume_information_wide
	.section .text.fill_volume_information_wide,"ax",@progbits
	.globl fill_volume_information_wide
	.type fill_volume_information_wide,@function
fill_volume_information_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, r9
	mov r14, r8
	mov r15, rcx
	test rdi, rdi
	je .Le0ea3
	movzx eax, word ptr [rdi]
	add eax, -67
	cmp eax, 32
	ja .Le0f14
	movabs rcx, 4328521729
	bt rcx, rax
	jae .Le0f14
.Le0ea3:
	test rsi, rsi
	je .Le0eb8
	test edx, edx
	je .Le0eb8
	lea rdi, [rip + data_15b0c2]
	call copy_text_to_wide_output
.Le0eb8:
	test r15, r15
	je .Le0ec4
	mov dword ptr [r15], 305441741
.Le0ec4:
	test r14, r14
	je .Le0ed0
	mov dword ptr [r14], 255
.Le0ed0:
	mov rsi, qword ptr [rbp + 16]
	test rbx, rbx
	je .Le0edf
	mov dword ptr [rbx], 6
.Le0edf:
	mov ebx, 1
	test rsi, rsi
	je .Le0f25
	mov edx, dword ptr [rbp + 24]
	test edx, edx
	je .Le0f25
	cmp edx, 4
	ja .Le0f06
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Le0f23
.Le0f06:
	lea rdi, [rip + aNtfs]
	call copy_text_to_wide_output
	jmp .Le0f25
.Le0f14:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 3
.Le0f23:
	xor ebx, ebx
.Le0f25:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_volume_information_wide, . - fill_volume_information_wide
.endif

// Answers volume name, serial number and NTFS for the known drives, narrow.
.ifndef FROM_C_fill_volume_information_narrow
	.section .text.fill_volume_information_narrow,"ax",@progbits
	.globl fill_volume_information_narrow
	.type fill_volume_information_narrow,@function
fill_volume_information_narrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, r9
	mov r14, r8
	mov r15, rcx
	test rdi, rdi
	je .Le0fee
	movzx eax, byte ptr [rdi]
	add eax, -67
	cmp eax, 32
	ja .Le105f
	movabs rcx, 4328521729
	bt rcx, rax
	jae .Le105f
.Le0fee:
	test rsi, rsi
	je .Le1003
	test edx, edx
	je .Le1003
	lea rdi, [rip + data_15b0c2]
	call copy_text_to_narrow_output
.Le1003:
	test r15, r15
	je .Le100f
	mov dword ptr [r15], 305441741
.Le100f:
	test r14, r14
	je .Le101b
	mov dword ptr [r14], 255
.Le101b:
	mov rsi, qword ptr [rbp + 16]
	test rbx, rbx
	je .Le102a
	mov dword ptr [rbx], 6
.Le102a:
	mov ebx, 1
	test rsi, rsi
	je .Le1070
	mov edx, dword ptr [rbp + 24]
	test edx, edx
	je .Le1070
	cmp edx, 4
	ja .Le1051
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Le106e
.Le1051:
	lea rdi, [rip + aNtfs]
	call copy_text_to_narrow_output
	jmp .Le1070
.Le105f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 3
.Le106e:
	xor ebx, ebx
.Le1070:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_volume_information_narrow, . - fill_volume_information_narrow
.endif

// Returns the drive root as wide text.
.ifndef FROM_C_GetVolumePathNameW
	.section .text.GetVolumePathNameW,"ax",@progbits
	.globl GetVolumePathNameW
	.type GetVolumePathNameW,@function
GetVolumePathNameW:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Le1119
	test rsi, rsi
	je .Le1119
	cmp edx, 3
	ja .Le112c
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
	jmp .Le1128
.Le1119:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Le1128:
	xor eax, eax
	jmp .Le113d
.Le112c:
	lea rdi, [rip + aC_7]
	call copy_text_to_wide_output
	mov eax, 1
.Le113d:
	pop rbp
	ret
	.size GetVolumePathNameW, . - GetVolumePathNameW
.endif

// Returns the drive root as narrow text.
.ifndef FROM_C_GetVolumePathNameA
	.section .text.GetVolumePathNameA,"ax",@progbits
	.globl GetVolumePathNameA
	.type GetVolumePathNameA,@function
GetVolumePathNameA:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Le1163
	test rsi, rsi
	je .Le1163
	cmp edx, 3
	ja .Le1176
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
	jmp .Le1172
.Le1163:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Le1172:
	xor eax, eax
	jmp .Le1187
.Le1176:
	lea rdi, [rip + aC_7]
	call copy_text_to_narrow_output
	mov eax, 1
.Le1187:
	pop rbp
	ret
	.size GetVolumePathNameA, . - GetVolumePathNameA
.endif

// Checks that a wide path exists and copies it unchanged.
.ifndef FROM_C_GetLongPathNameW
	.section .text.GetLongPathNameW,"ax",@progbits
	.globl GetLongPathNameW
	.type GetLongPathNameW,@function
GetLongPathNameW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r15d, edx
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3e1d00], 0
	je .Le1228
.Le11aa:
	test rbx, rbx
	je .Le11f9
	mov rcx, rbx
	call qword ptr [rip + windows_files_long_3e1cf8]
	cmp eax, -1
	je .Le120a
	xor eax, eax
	xor edx, edx
.Le11c1:
	inc eax
	cmp word ptr [rbx + rdx], 0
	lea rdx, [rdx + 2]
	jne .Le11c1
	test r14, r14
	je .Le121b
	lea r12d, [rax - 1]
	cmp r12d, r15d
	jae .Le121b
	movabs rax, 8589934590
	and rdx, rax
	mov rdi, r14
	mov rsi, rbx
	call memmove
	mov eax, r12d
	jmp .Le121b
.Le11f9:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Le1219
.Le120a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
.Le1219:
	xor eax, eax
.Le121b:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le1228:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3e1cf8], rax
	mov byte ptr [rip + windows_files_byte_3e1d00], 1
	jmp .Le11aa
	.size GetLongPathNameW, . - GetLongPathNameW
.endif

// Checks that a narrow path exists and copies it unchanged.
.ifndef FROM_C_GetLongPathNameA
	.section .text.GetLongPathNameA,"ax",@progbits
	.globl GetLongPathNameA
	.type GetLongPathNameA,@function
GetLongPathNameA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov r15d, edx
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3e1d10], 0
	je .Le1326
.Le1271:
	test rbx, rbx
	je .Le12b7
	mov r13, qword ptr [rip + windows_files_long_3e1d08]
	lea r12, [rbp - 1088]
	mov qword ptr [r12 + 1040], 0
	mov edi, 65001
	xor esi, esi
	mov rdx, rbx
	mov ecx, 4294967295
	mov r8, r12
	mov r9d, 520
	call convert_utf8_to_utf16
	test eax, eax
	jle .Le12c8
	mov qword ptr [rbp - 48], r12
	jmp .Le12cc
.Le12b7:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Le1312
.Le12c8:
	mov r12, qword ptr [rbp - 48]
.Le12cc:
	mov rcx, r12
	call r13
	cmp eax, -1
	je .Le1303
	xor eax, eax
.Le12d9:
	cmp byte ptr [rbx + rax], 0
	lea rax, [rax + 1]
	jne .Le12d9
	test r14, r14
	je .Le1314
	lea r12, [rax - 1]
	cmp r12d, r15d
	jae .Le1314
	mov edx, eax
	mov rdi, r14
	mov rsi, rbx
	call memmove
	mov eax, r12d
	jmp .Le1314
.Le1303:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
.Le1312:
	xor eax, eax
.Le1314:
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le1326:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3e1d08], rax
	mov byte ptr [rip + windows_files_byte_3e1d10], 1
	jmp .Le1271
	.size GetLongPathNameA, . - GetLongPathNameA
.endif

// Searches for a file and returns its full path and file part, wide.
.ifndef FROM_C_SearchPathW
	.section .text.SearchPathW,"ax",@progbits
	.globl SearchPathW
	.type SearchPathW,@function
SearchPathW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 1072
	test rsi, rsi
	je .Le138d
	mov rbx, r9
	mov r14, r8
	mov r12d, ecx
	lea rcx, [rbp - 1088]
	call find_file_in_search_path
	mov ecx, 4294967036
	add eax, ecx
	cmp eax, ecx
	ja .Le13b2
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	jmp .Le139c
.Le138d:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Le139c:
	xor r15d, r15d
.Le139f:
	mov eax, r15d
	add rsp, 1072
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le13b2:
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	xor r15d, r15d
	lea rdx, [rbp - 1088]
	lea r8, [rbp - 560]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r9d, 520
	call convert_utf16_if_no_length
	test eax, eax
	jle .Le139f
	lea rdi, [rbp - 560]
	mov rsi, r14
	mov edx, r12d
	call copy_text_to_wide_output
	mov r15d, eax
	test r14, r14
	je .Le139f
	test rbx, rbx
	je .Le139f
	cmp r15d, r12d
	jae .Le139f
.Le1409:
	mov qword ptr [rbx], r14
.Le140c:
	add r14, 2
	movzx eax, word ptr [r14 - 2]
	cmp eax, 92
	je .Le1409
	test eax, eax
	jne .Le140c
	jmp .Le139f
	.size SearchPathW, . - SearchPathW
.endif

// Tries each search folder for a file and returns its full path.
.ifndef FROM_C_find_file_in_search_path
	.section .text.find_file_in_search_path,"ax",@progbits
	.globl find_file_in_search_path
	.type find_file_in_search_path,@function
find_file_in_search_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov qword ptr [rbp - 48], rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	cmp byte ptr [rip + windows_files_byte_3e1d20], 0
	je .Le15ed
.Le1451:
	cmp byte ptr [rip + windows_files_byte_3e1d30], 0
	je .Le160c
.Le145e:
	xor eax, eax
	mov rcx, r15
.Le1463:
	movzx edx, word ptr [rcx]
	mov sil, 1
	cmp edx, 46
	je .Le1488
	test edx, edx
	je .Le1490
	cmp dx, 92
	setne sil
	cmp dx, 47
	setne dl
	and dl, sil
	and al, dl
	mov esi, eax
.Le1488:
	add rcx, 2
	mov eax, esi
	jmp .Le1463
.Le1490:
	test r12, r12
	lea rdi, [rip + data_1a055e]
	cmovne rdi, r12
	test r14, r14
	sete r12b
	or r12b, al
	lea r13, [r15 + 2]
	lea rax, [r14 + 2]
	mov qword ptr [rbp - 56], rax
	lea rsi, [rbp - 1104]
	mov ebx, 519
.Le14c0:
	xor eax, eax
.Le14c2:
	movzx ecx, word ptr [rdi + 2*rax]
	test ecx, ecx
	je .Le14e4
	cmp ecx, 59
	je .Le14e4
	cmp rax, 519
	je .Le14ec
	mov word ptr [rbp + 2*rax - 1104], cx
	inc rax
	jmp .Le14c2
.Le14e4:
	test eax, eax
	jne .Le14f1
	xor eax, eax
	jmp .Le14ff
.Le14ec:
	mov eax, 519
.Le14f1:
	mov ecx, eax
	inc eax
	mov word ptr [rbp + 2*rcx - 1104], 92
.Le14ff:
	test r15, r15
	je .Le153d
	movzx edx, word ptr [r15]
	test dx, dx
	je .Le153d
	mov ecx, eax
	cmp eax, 520
	cmovb eax, ebx
	mov r8, r13
.Le151a:
	cmp rcx, 518
	ja .Le153d
	mov word ptr [rbp + 2*rcx - 1104], dx
	inc rcx
	movzx edx, word ptr [r8]
	add r8, 2
	test dx, dx
	jne .Le151a
	mov eax, ecx
.Le153d:
	test r12b, 1
	jne .Le157d
	movzx edx, word ptr [r14]
	test dx, dx
	je .Le157d
	mov ecx, eax
	cmp eax, 520
	cmovb eax, ebx
	mov r8, qword ptr [rbp - 56]
.Le155a:
	cmp rcx, 518
	ja .Le157d
	mov word ptr [rbp + 2*rcx - 1104], dx
	inc rcx
	movzx edx, word ptr [r8]
	add r8, 2
	test dx, dx
	jne .Le155a
	mov eax, ecx
.Le157d:
	mov eax, eax
	mov word ptr [rbp + 2*rax - 1104], 0
	mov rcx, rsi
	call qword ptr [rip + windows_files_long_3e1d18]
	cmp eax, -1
	je .Le15a4
	mov rcx, rsi
	call qword ptr [rip + windows_files_long_3e1d18]
	test al, 16
	je .Le15c2
.Le15a4:
	add rdi, 2
	movzx eax, word ptr [rdi - 2]
	test eax, eax
	je .Le15b5
	cmp eax, 59
	jne .Le15a4
.Le15b5:
	test ax, ax
	jne .Le14c0
	xor eax, eax
	jmp .Le15db
.Le15c2:
	lea rcx, [rbp - 1104]
	mov edx, 260
	mov r8, qword ptr [rbp - 48]
	xor r9d, r9d
	call qword ptr [rip + windows_files_long_3e1d28]
.Le15db:
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le15ed:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3e1d18], rax
	mov byte ptr [rip + windows_files_byte_3e1d20], 1
	jmp .Le1451
.Le160c:
	lea rdi, [rip + aGetfullpathnam]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3e1d28], rax
	mov byte ptr [rip + windows_files_byte_3e1d30], 1
	jmp .Le145e
	.size find_file_in_search_path, . - find_file_in_search_path
.endif

// Searches for a file and returns its full path and file part, narrow.
.ifndef FROM_C_SearchPathA
	.section .text.SearchPathA,"ax",@progbits
	.globl SearchPathA
	.type SearchPathA,@function
SearchPathA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 3704
	mov rbx, rsi
	test rsi, rsi
	je .Le16a9
	mov r14, r8
	mov r12, rdx
	mov rsi, rdi
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 56], r9
	lea r15, [rbp - 1632]
	mov rdi, r15
	call convert_argument_to_wide
	mov r13, qword ptr [r15 + 1040]
	lea r15, [rbp - 2680]
	mov qword ptr [r15 + 1040], 0
	mov edi, 65001
	xor esi, esi
	mov rdx, rbx
	mov ecx, 4294967295
	mov r8, r15
	mov r9d, 520
	call convert_utf8_to_utf16
	test eax, eax
	jle .Le16ba
	mov qword ptr [rbp - 1640], r15
	jmp .Le16c1
.Le16a9:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Le1706
.Le16ba:
	mov r15, qword ptr [rbp - 1640]
.Le16c1:
	lea rbx, [rbp - 3728]
	mov rdi, rbx
	mov rsi, r12
	call convert_argument_to_wide
	mov rdx, qword ptr [rbx + 1040]
	lea rcx, [rbp - 576]
	mov rdi, r13
	mov rsi, r15
	call find_file_in_search_path
	mov ecx, 4294967036
	add eax, ecx
	cmp eax, ecx
	ja .Le171e
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
.Le1706:
	xor r12d, r12d
.Le1709:
	mov eax, r12d
	add rsp, 3704
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le171e:
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	xor r12d, r12d
	lea rdx, [rbp - 576]
	lea r8, [rbp - 1632]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r9d, 520
	call convert_utf16_if_no_length
	test eax, eax
	jle .Le1709
	lea rdi, [rbp - 1632]
	mov rsi, r14
	mov ebx, dword ptr [rbp - 44]
	mov edx, ebx
	call copy_text_to_narrow_output
	mov r12d, eax
	test r14, r14
	je .Le1709
	mov rcx, qword ptr [rbp - 56]
	test rcx, rcx
	je .Le1709
	cmp r12d, ebx
	jae .Le1709
.Le177b:
	mov qword ptr [rcx], r14
.Le177e:
	inc r14
	movzx eax, byte ptr [r14 - 1]
	cmp eax, 92
	je .Le177b
	test eax, eax
	jne .Le177e
	jmp .Le1709
	.size SearchPathA, . - SearchPathA
.endif

// Returns false for no path, else tests it for backslashes.
.ifndef FROM_C_PathIsFileSpecW
	.section .text.PathIsFileSpecW,"ax",@progbits
	.globl PathIsFileSpecW
	.type PathIsFileSpecW,@function
PathIsFileSpecW:
	test rdi, rdi
	.byte 0x74,0x19
	.size PathIsFileSpecW, . - PathIsFileSpecW
.endif

// Unsure: scans a wide path for a backslash and returns a flag.
.ifndef FROM_C_check_path_for_backslash
	.section .text.check_path_for_backslash,"ax",@progbits
	.globl check_path_for_backslash
	.type check_path_for_backslash,@function
check_path_for_backslash:
	push rbp
	mov rbp, rsp
	mov rax, rdi
.Le1808:
	movzx ecx, word ptr [rax]
	test ecx, ecx
	je .Le1822
	cmp ecx, 92
	je .Le181e
	add rax, 2
	jmp .Le1808
	.globl inside_e181a
inside_e181a:
	xor eax, eax
	jmp .Le1825
.Le181e:
	mov al, 1
	jmp .Le1824
.Le1822:
	xor eax, eax
.Le1824:
	pop rbp
.Le1825:
	test rdi, rdi
	setne cl
	or cl, al
	movzx eax, cl
	ret
	.size check_path_for_backslash, . - check_path_for_backslash
.endif

// Converts three paths and calls the wide file replace.
.ifndef FROM_C_ReplaceFileA
	.section .text.ReplaceFileA,"ax",@progbits
	.globl ReplaceFileA
	.type ReplaceFileA,@function
ReplaceFileA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 3224
	mov qword ptr [rbp - 56], r9
	mov qword ptr [rbp - 64], r8
	mov dword ptr [rbp - 44], ecx
	mov r12, rdx
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_files_byte_3e1d40], 1
	jne .Le1917
	mov r13, qword ptr [rip + windows_files_long_3e1d38]
.Le189b:
	lea r15, [rbp - 3208]
	mov rdi, r15
	mov rsi, r14
	call convert_argument_to_wide
	mov r14, qword ptr [r15 + 1040]
	lea r15, [rbp - 2160]
	mov rdi, r15
	mov rsi, rbx
	call convert_argument_to_wide
	mov rbx, qword ptr [r15 + 1040]
	lea r15, [rbp - 1112]
	mov rdi, r15
	mov rsi, r12
	call convert_argument_to_wide
	mov r8, qword ptr [r15 + 1040]
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rsp + 40], rax
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rsp + 32], rax
	mov rcx, r14
	mov rdx, rbx
	mov r9d, dword ptr [rbp - 44]
	call r13
	add rsp, 3224
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le1917:
	lea rdi, [rip + aReplacefilew_0]
	call find_builtin_windows_function
	mov r13, rax
	mov qword ptr [rip + windows_files_long_3e1d38], rax
	mov byte ptr [rip + windows_files_byte_3e1d40], 1
	jmp .Le189b
	.size ReplaceFileA, . - ReplaceFileA
.endif

// Converts the path and calls the wide attribute query.
.ifndef FROM_C_GetFileAttributesExA
	.section .text.GetFileAttributesExA,"ax",@progbits
	.globl GetFileAttributesExA
	.type GetFileAttributesExA,@function
GetFileAttributesExA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	cmp byte ptr [rip + windows_files_byte_3e1d50], 0
	je .Le19e3
.Le1963:
	test r15, r15
	je .Le19ae
	test rbx, rbx
	je .Le19ae
	mov r13, qword ptr [rip + windows_files_long_3e1d48]
	lea r12, [rbp - 1088]
	mov qword ptr [r12 + 1040], 0
	mov edi, 65001
	xor esi, esi
	mov rdx, r15
	mov ecx, 4294967295
	mov r8, r12
	mov r9d, 520
	call convert_utf8_to_utf16
	test eax, eax
	jle .Le19c1
	mov qword ptr [rbp - 48], r12
	jmp .Le19c5
.Le19ae:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	jmp .Le19d1
.Le19c1:
	mov r12, qword ptr [rbp - 48]
.Le19c5:
	mov rcx, r12
	mov edx, r14d
	mov r8, rbx
	call r13
.Le19d1:
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le19e3:
	lea rdi, [rip + aGetfileattribu_1]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3e1d48], rax
	mov byte ptr [rip + windows_files_byte_3e1d50], 1
	jmp .Le1963
	.size GetFileAttributesExA, . - GetFileAttributesExA
.endif

// Returns a file size from its attributes, low and high part.
.ifndef FROM_C_GetCompressedFileSizeW
	.section .text.GetCompressedFileSizeW,"ax",@progbits
	.globl GetCompressedFileSizeW
	.type GetCompressedFileSizeW,@function
GetCompressedFileSizeW:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_files_byte_3e1d60], 0
	je .Le1a60
.Le1a1c:
	mov esi, 4294967295
	test r14, r14
	je .Le1a55
	lea r8, [rbp - 52]
	mov rcx, r14
	xor edx, edx
	call qword ptr [rip + windows_files_long_3e1d58]
	test eax, eax
	je .Le1a55
	test rbx, rbx
	je .Le1a43
	mov eax, dword ptr [rbp - 24]
	mov dword ptr [rbx], eax
.Le1a43:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov esi, dword ptr [rbp - 20]
.Le1a55:
	mov eax, esi
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
.Le1a60:
	lea rdi, [rip + aGetfileattribu_1]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3e1d58], rax
	mov byte ptr [rip + windows_files_byte_3e1d60], 1
	jmp .Le1a1c
	.size GetCompressedFileSizeW, . - GetCompressedFileSizeW
.endif

// Locks a file range through the extended lock call.
.ifndef FROM_C_LockFile
	.section .text.LockFile,"ax",@progbits
	.globl LockFile
	.type LockFile,@function
LockFile:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov r14d, r8d
	mov ebx, ecx
	mov r12d, edx
	mov r13d, esi
	mov r15, rdi
	cmp byte ptr [rip + windows_files_byte_3e1d70], 1
	jne .Le1aea
	mov rax, qword ptr [rip + windows_files_long_3e1d68]
.Le1aab:
	xorps xmm0, xmm0
	lea rcx, [rbp - 80]
	movaps xmmword ptr [rcx + 16], xmm0
	movaps xmmword ptr [rcx], xmm0
	mov dword ptr [rcx + 16], r13d
	mov dword ptr [rcx + 20], r12d
	mov qword ptr [rsp + 40], rcx
	mov dword ptr [rsp + 32], r14d
	mov rcx, r15
	mov edx, 3
	xor r8d, r8d
	mov r9d, ebx
	call rax
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le1aea:
	lea rdi, [rip + aLockfileex]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3e1d68], rax
	mov byte ptr [rip + windows_files_byte_3e1d70], 1
	jmp .Le1aab
	.size LockFile, . - LockFile
.endif

// Unlocks a file range through the extended unlock call.
.ifndef FROM_C_UnlockFile
	.section .text.UnlockFile,"ax",@progbits
	.globl UnlockFile
	.type UnlockFile,@function
UnlockFile:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	cmp byte ptr [rip + windows_files_byte_3e1d80], 1
	jne .Le1b3f
	mov rax, qword ptr [rip + windows_files_long_3e1d78]
.Le1b22:
	mov qword ptr [rsp + 32], 0
	mov rcx, rbx
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	add rsp, 40
	pop rbx
	pop rbp
	ret
.Le1b3f:
	lea rdi, [rip + aUnlockfileex]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_files_long_3e1d78], rax
	mov byte ptr [rip + windows_files_byte_3e1d80], 1
	jmp .Le1b22
	.size UnlockFile, . - UnlockFile
.endif
