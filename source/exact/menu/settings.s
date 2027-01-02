// The exact code of menu/settings.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Loads, applies, saves and deletes config.json through the helper.
.ifndef FROM_C_update_config_load_save
	.section .text.update_config_load_save,"ax",@progbits
	.globl update_config_load_save
	.type update_config_load_save,@function
update_config_load_save:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	call get_loader_file_channel
	mov r15, qword ptr [rip + language_file_buffer]
	mov r13, rax
	lea r12, [r15 + 2097152]
	test r15, r15
	mov rbx, r12
	cmove rbx, r15
	cmp byte ptr [rip + settings_byte_2f657c], 0
	jne .L6b229
	mov byte ptr [rip + settings_byte_2f657c], 1
	mov dword ptr [rip + settings_int_2f658c], 4
	mov eax, dword ptr [rip + is_config_autosave_enabled]
	mov dword ptr [rip + config_autosave_saved_value], eax
.L6b229:
	test r13, r13
	je .L6b281
	call get_shared_file_buffer
	test rax, rax
	je .L6b297
	cmp dword ptr [rip + config_operation], 0
	je .L6b2da
	lea rdi, [rip + settings_data_2f6598]
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 76]
	mov rsi, r13
	call poll_loader_file_reply
	mov r15d, eax
	cmp eax, -2
	je .L6b43f
	cmp r15d, -1
	jne .L6b27a
	mov eax, dword ptr [rip + config_saved_buffer_choice]
	mov dword ptr [rip + settings_int_2f658c], eax
.L6b27a:
	xor ecx, ecx
	jmp .L6b45f
.L6b281:
	cmp dword ptr [rip + config_theme_value], 0
	je .L6b727
	lea rdi, [rip + aNeedsTheLoader]
	jmp .L6b2ab
.L6b297:
	cmp dword ptr [rip + config_theme_value], 0
	je .L6b727
	lea rdi, [rip + aOutOfMemory]
.L6b2ab:
	mov dword ptr [rip + config_theme_value], 0
	call translate_text
	lea rdi, [rip + config_status_text]
	push -1
	pop rdx
	mov rsi, rax
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_spawn_status_text
.L6b2da:
	mov eax, dword ptr [rip + config_request_sent_at]
	test eax, eax
	je .L6b3c0
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	js .L6b727
	mov eax, dword ptr [rip + ghost_mode_stage]
	or eax, dword ptr [rip + integrity_block_frame]
	jne .L6b727
	xor edi, edi
	xor esi, esi
	mov rdx, rbx
	xor r14d, r14d
	call sync_named_settings
	mov edx, dword ptr [rip + config_buffer_toggle]
	mov ecx, edx
	xor ecx, 1
	mov dword ptr [rip + config_buffer_toggle], ecx
	je .L6b339
	mov r14d, dword ptr [rip + menu_frame_counter]
	add r14d, 15
	or r14d, 1
.L6b339:
	inc dword ptr [rip + game_native_call_count]
	mov dword ptr [rip + config_request_sent_at], r14d
	cmp edx, 1
	jne .L6b3b7
	cmp dword ptr [rip + settings_int_2f6588], 0
	lea rcx, [rip + aLoadedOnStartR]
	lea rdi, [rip + aLoadedRows]
	mov qword ptr [rbp - 56], r13
	lea rdx, [rip + settings_data_24a6ce]
	lea r13, [rip + data_265828]
	mov r14d, eax
	cmove rdi, rcx
	cmove r13, rdx
	call translate_text
	lea rdi, [rip + config_status_text]
	mov rsi, rax
	mov edx, r14d
	call set_spawn_status_text
	mov ecx, dword ptr [r12]
	mov rsi, r13
	mov r13, qword ptr [rbp - 56]
	lea rdi, [rip + aConfigAppliedS]
	mov edx, r14d
	xor eax, eax
	call write_log_line
	mov r14d, dword ptr [rip + config_request_sent_at]
.L6b3b7:
	test r14d, r14d
	jne .L6b727
.L6b3c0:
	cmp dword ptr [rip + config_theme_value], 0
	mov r12d, dword ptr [rip + settings_int_2f658c]
	sete al
	test r12d, r12d
	setne cl
	or cl, al
	jne .L6b3f3
	mov r12d, dword ptr [rip + config_theme_value]
	mov dword ptr [rip + settings_int_2f658c], r12d
	mov dword ptr [rip + config_theme_value], 0
.L6b3f3:
	test r12d, r12d
	je .L6b739
	lea rax, [rbx + 4]
	mov qword ptr [rbp - 48], rax
	cmp r12d, 1
	jne .L6b7c5
	add r15, 2113424
	lea rdi, [rbp - 48]
	xor edx, edx
	mov rsi, r15
	call sync_named_settings
	mov esi, eax
	lea rdi, [rip + aConfigSavingDR]
	xor eax, eax
	call write_log_line
	mov r12d, dword ptr [rip + settings_int_2f658c]
	jmp .L6b7c5
.L6b43f:
	lea rdi, [rip + aHelperNotAnswe]
	call translate_text
	lea rdi, [rip + config_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	mov cl, 1
.L6b45f:
	mov r13d, dword ptr [rbp - 48]
	cmp r15d, 1
	sete al
	test r13d, r13d
	setne r14b
	and r14b, al
	cmp r14b, 1
	jne .L6b4e2
	mov dword ptr [rbp - 56], ecx
	cmp r13d, -22
	je .L6b4a1
	cmp r13d, -37
	je .L6b498
	cmp r13d, -86
	jne .L6b4aa
	lea rdi, [rip + aConfigJsonIsNo]
	jmp .L6b4b1
.L6b498:
	lea rdi, [rip + aNotLoadedTheGa]
	jmp .L6b4b1
.L6b4a1:
	lea rdi, [rip + aLoaderUpdateNe_1]
	jmp .L6b4b1
.L6b4aa:
	lea rdi, [rip + aFileError]
.L6b4b1:
	call translate_text
	lea rdi, [rip + config_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	mov esi, dword ptr [rip + config_operation]
	lea rdi, [rip + aConfigOpDResD]
	mov edx, r13d
	xor eax, eax
	call write_log_line
	mov ecx, dword ptr [rbp - 56]
.L6b4e2:
	mov edx, dword ptr [rip + config_saved_buffer_choice]
	cmp edx, 6
	jne .L6b505
	or cl, r14b
	je .L6b52b
	or dword ptr [rip + settings_int_2f6660], -1
	vpcmpeqd ymm0, ymm0, ymm0
	vmovdqu ymmword ptr [rip + config_values_buffer], ymm0
.L6b505:
	mov ecx, dword ptr [rip + config_operation]
	cmp ecx, 9
	sete al
	and r14b, al
	cmp r14b, 1
	jne .L6b531
	xor eax, eax
	mov dword ptr [rip + settings_int_2f658c], 7
	jmp .L6b5d3
.L6b52b:
	mov ecx, dword ptr [rip + config_operation]
.L6b531:
	test r13d, r13d
	mov dword ptr [rbp - 60], edx
	mov dword ptr [rbp - 56], r13d
	setne dl
	cmp r15d, 1
	setne al
	or dl, al
	jne .L6b5c2
	cmp ecx, 9
	setne dl
	cmp ecx, 6
	setne cl
	xor eax, eax
	test dl, cl
	jne .L6b5c2
	cmp dword ptr [rip + is_job_save_loaded], 0
	jne .L6b5c2
	mov dword ptr [rbp - 64], r15d
	mov qword ptr [rbp - 72], r12
	xor r14d, r14d
	lea r12, [rip + settings_pointer_23baf0]
	lea r15, [rip + config_values_buffer]
.L6b57d:
	cmp r14, 36
	je .L6b5ae
	mov rdi, qword ptr [r12 + 4*r14]
	mov r13, qword ptr [r12 + 4*r14 + 8]
	vzeroupper
	call hash_string_fnv
	mov rdi, rbx
	mov esi, eax
	xor edx, edx
	call lookup_value_by_hash
	mov dword ptr [r14 + r15], eax
	mov dword ptr [r13], eax
	add r14, 4
	jmp .L6b57d
.L6b5ae:
	mov dword ptr [rip + is_job_save_loaded], 1
	xor eax, eax
	mov r12, qword ptr [rbp - 72]
	mov r15d, dword ptr [rbp - 64]
.L6b5c2:
	mov r13d, dword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 60]
	test r13d, r13d
	setne cl
	or cl, al
	je .L6b624
.L6b5d3:
	test r13d, r13d
	setne cl
	add edx, -8
	or cl, al
	cmp edx, -2
	setae al
	or al, cl
	jne .L6b71b
	cmp dword ptr [rip + config_operation], 8
	lea rax, [rip + data_25970d]
	lea rdi, [rip + data_259566]
	cmove rdi, rax
	vzeroupper
	call translate_text
	lea rdi, [rip + config_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	jmp .L6b71b
.L6b624:
	mov r14d, dword ptr [rip + config_operation]
	cmp r14d, 9
	je .L6b649
	cmp r14d, 6
	mov r13d, dword ptr [rbp - 56]
	setne cl
	cmp edx, 7
	sete dl
	or dl, cl
	mov edx, dword ptr [rbp - 60]
	jne .L6b5d3
.L6b649:
	lea rdi, [rip + aLoadonstart]
	vzeroupper
	call hash_string_fnv
	mov rdi, rbx
	mov esi, eax
	xor edx, edx
	call lookup_value_by_hash
	xor ecx, ecx
	test eax, eax
	setne cl
	mov dword ptr [rip + is_config_autosave_enabled], ecx
	mov eax, dword ptr [rip + is_config_autosave_enabled]
	mov dword ptr [rip + config_autosave_saved_value], eax
	xor eax, eax
	cmp r14d, 6
	sete al
	mov dword ptr [rip + settings_int_2f6588], eax
	jne .L6b6a2
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [rip + config_request_sent_at], eax
	push 6
	pop rsi
	jmp .L6b703
.L6b6a2:
	cmp dword ptr [rip + is_config_autosave_enabled], 0
	je .L6b6cd
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov eax, 301
	cmp ecx, 301
	jb .L6b6c7
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
.L6b6c7:
	mov dword ptr [rip + config_request_sent_at], eax
.L6b6cd:
	cmp dword ptr [rip + is_config_autosave_enabled], 0
	lea rax, [rip + data_258fe4]
	lea rdi, [rip + aLoadingOnStart]
	cmove rdi, rax
	call translate_text
	lea rdi, [rip + config_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	mov esi, dword ptr [rip + config_operation]
.L6b703:
	mov edx, dword ptr [r12]
	mov ecx, dword ptr [rip + is_config_autosave_enabled]
	lea rdi, [rip + aConfigOpDDKeys]
	xor eax, eax
	call write_log_line
.L6b71b:
	test r15d, r15d
	je .L6b727
	and dword ptr [rip + config_operation], 0
.L6b727:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L6b739:
	mov eax, dword ptr [rip + is_config_autosave_enabled]
	cmp eax, dword ptr [rip + config_autosave_saved_value]
	jne .L6b78b
	mov ecx, dword ptr [rip + is_job_save_loaded]
	xor eax, eax
	lea rdx, [rip + settings_pointer_23baf0]
	lea rsi, [rip + config_values_buffer]
	xor edi, edi
	xor r8d, r8d
.L6b762:
	test ecx, ecx
	je .L6b78f
	cmp r8, 9
	jae .L6b78f
	mov r9, qword ptr [rdx + 4*rdi + 8]
	xor r10d, r10d
	mov r9d, dword ptr [r9]
	cmp r9d, dword ptr [rdi + rsi]
	setne r10b
	inc r8
	add rdi, 4
	add eax, r10d
	jmp .L6b762
.L6b78b:
	push 5
	jmp .L6b7b4
.L6b78f:
	test eax, eax
	je .L6b727
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + config_change_seen_at]
	cmp eax, 600
	jb .L6b727
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + config_change_seen_at], eax
	push 6
.L6b7b4:
	pop r12
	lea rax, [rbx + 4]
	mov dword ptr [rip + settings_int_2f658c], r12d
	mov qword ptr [rbp - 48], rax
.L6b7c5:
	mov eax, r12d
	and eax, -5
	cmp eax, 1
	jne .L6b80c
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + aLoadonstart_0]
	call append_string
	cmp dword ptr [rip + is_config_autosave_enabled], 0
	lea rcx, [rip + aFalse]
	lea rsi, [rip + aTrue]
	mov rdi, rax
	cmove rsi, rcx
	call append_string
	mov r12d, dword ptr [rip + settings_int_2f658c]
	mov qword ptr [rbp - 48], rax
.L6b80c:
	cmp r12d, 6
	jne .L6b8a3
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], r13
	xor r12d, r12d
	lea r13, [rip + settings_pointer_23baf0]
	lea r15, [rip + data_26581c]
.L6b82f:
	cmp r12, 36
	je .L6b894
	mov rcx, qword ptr [r13 + 4*r12 + 8]
	mov rsi, qword ptr [r13 + 4*r12]
	mov rdi, rax
	mov r14d, dword ptr [rcx]
	lea rcx, [rip + config_values_buffer]
	mov dword ptr [r12 + rcx], r14d
	call append_string
	test r14d, r14d
	lea rsi, [rip + settings_data_25e3f6]
	lea rcx, [rip + settings_text_25feb2]
	mov rdi, rax
	cmovs rsi, rcx
	call append_string
	mov esi, r14d
	mov rdi, rax
	neg esi
	cmovs esi, r14d
	call append_number
	mov rdi, rax
	mov rsi, r15
	call append_string
	add r12, 4
	jmp .L6b82f
.L6b894:
	mov r12d, dword ptr [rip + settings_int_2f658c]
	mov r13, qword ptr [rbp - 56]
	mov qword ptr [rbp - 48], rax
.L6b8a3:
	lea ecx, [r12 - 2]
	mov dl, 39
	cmp ecx, 6
	setb al
	shr dl, cl
	test al, dl
	je .L6b8c7
	mov eax, ecx
	lea rsi, [rip + settings_data_2c73cc]
	xor r9d, r9d
	mov edx, dword ptr [rsi + 4*rax]
	jmp .L6b8d5
.L6b8c7:
	mov r9d, dword ptr [rbp - 48]
	sub r9d, ebx
	add r9d, -4
	push 7
	pop rdx
.L6b8d5:
	lea rdi, [rip + settings_data_2f6598]
	mov rsi, r13
	mov rcx, rbx
	mov r8d, 16384
	call send_loader_file_request
	test eax, eax
	je .L6b727
	cmp r12d, 3
	jne .L6b918
	mov dword ptr [rip + is_config_autosave_enabled], 0
	vpcmpeqd ymm0, ymm0, ymm0
	or dword ptr [rip + settings_int_2f6660], -1
	vmovdqu ymmword ptr [rip + config_values_buffer], ymm0
.L6b918:
	mov eax, dword ptr [rip + is_config_autosave_enabled]
	and dword ptr [rip + settings_int_2f658c], 0
	mov dword ptr [rip + config_saved_buffer_choice], r12d
	mov dword ptr [rip + config_autosave_saved_value], eax
	jmp .L6b727
	.size update_config_load_save, . - update_config_load_save
.endif

// Returns the value stored for a key hash, or a default.
.ifndef FROM_C_lookup_value_by_hash
	.section .text.lookup_value_by_hash,"ax",@progbits
	.globl lookup_value_by_hash
	.type lookup_value_by_hash,@function
lookup_value_by_hash:
	mov eax, edx
	mov edx, dword ptr [rdi]
	mov ecx, 2047
	cmp edx, ecx
	cmovb ecx, edx
	xor edx, edx
.L1a9b52:
	cmp rcx, rdx
	je .L1a9b69
	lea r8, [rdx + 1]
	cmp dword ptr [rdi + 8*rdx + 8], esi
	mov rdx, r8
	jne .L1a9b52
	mov eax, dword ptr [rdi + 8*r8 + 4]
.L1a9b69:
	ret
	.size lookup_value_by_hash, . - lookup_value_by_hash
.endif

// Unsure: maps option labels to key names and writes or reads their values.
.ifndef FROM_C_sync_named_settings
	.section .text.sync_named_settings,"ax",@progbits
	.globl sync_named_settings
	.type sync_named_settings,@function
sync_named_settings:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	xor r14d, r14d
	lea r12, [rip + pointer_2381d0]
	lea r15, [rbp - 128]
	lea r13, [rip + settings_data_27e8c0]
	xor ebx, ebx
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], rdi
	mov dword ptr [rbp - 44], 0
.L1a9ba8:
	cmp rbx, 256
	je .L1aa22a
	imul rax, rbx, 24
	cmp qword ptr [rax + r12], 0
	lea eax, [rbx - 200]
	sete cl
	cmp eax, 5
	setae dl
	xor eax, eax
	test cl, dl
	jne .L1a9bda
	mov edi, ebx
	call get_page_row_count
.L1a9bda:
	cmp rbx, 198
	push 7
	pop rcx
	cmove eax, ecx
	xor ecx, ecx
.L1a9be9:
	cmp rcx, 37
	je .L1a9c00
	movzx edx, byte ptr [rcx + r13]
	cmp rbx, rdx
	cmove eax, r14d
	inc rcx
	jmp .L1a9be9
.L1a9c00:
	cmp rbx, 50
	mov edx, ebx
	lea esi, [rbx - 134]
	lea r14, [rbp - 384]
	setne cl
	and edx, 254
	mov dword ptr [rbp - 76], esi
	cmp edx, 126
	setne dl
	xor r13d, r13d
	and dl, cl
	mov byte ptr [rbp - 45], dl
	mov edx, eax
	sar edx, 31
	andn eax, edx, eax
	mov dword ptr [rbp - 80], eax
.L1a9c3a:
	cmp r13d, dword ptr [rbp - 80]
	je .L1aa218
	mov edi, ebx
	mov esi, r13d
	mov rdx, r15
	mov rcx, r14
	call get_page_row
	test eax, eax
	je .L1aa204
	mov rax, qword ptr [rbp - 112]
	mov cl, byte ptr [rbp - 126]
	test rax, rax
	sete dl
	test cl, cl
	setne sil
	or sil, dl
	jne .L1a9c8b
	mov dl, byte ptr [rbp - 128]
	lea esi, [rdx - 2]
	cmp sil, 2
	ja .L1a9c8b
	cmp dl, 2
	sete dl
	or dl, byte ptr [rbp - 45]
	jmp .L1a9c8d
.L1a9c8b:
	xor edx, edx
.L1a9c8d:
	lea rsi, [rip + settings_pointer_23bb80]
	xor edi, edi
.L1a9c96:
	cmp rdi, 43
	ja .L1a9cb0
	test dl, 1
	je .L1a9cb0
	cmp rax, qword ptr [rsi]
	setne dl
	inc rdi
	add rsi, 8
	jmp .L1a9c96
.L1a9cb0:
	test dl, 1
	je .L1aa204
	cmp dword ptr [rbp - 76], 3
	mov r14, qword ptr [rbp - 120]
	ja .L1a9cf1
	lea rcx, [rip + settings_pointer_239e70]
	cmp qword ptr [rbp - 88], rcx
	je .L1a9d56
.L1a9cd4:
	push 119
	pop rsi
	push 29
	pop rcx
	lea rdx, [rip + world_engine_state_mode]
.L1a9ce1:
	cmp rax, rdx
	je .L1a9e16
.L1a9cea:
	mov ecx, esi
	jmp .L1a9e16
.L1a9cf1:
	movzx edx, bl
	lea esi, [rdx - 178]
	cmp esi, 58
	jbe .L1a9d3f
.L1a9cff:
	cmp edx, 81
	je .L1a9d9e
	cmp edx, 87
	je .L1a9ddc
	cmp edx, 117
	je .L1a9dca
	cmp edx, 167
	je .L1a9e0f
	cmp edx, 165
	je .L1a9d93
	cmp edx, 166
	je .L1a9d97
	mov esi, ebx
	cmp edx, 119
	je .L1a9cd4
	jmp .L1a9cea
.L1a9d3f:
	movabs rdi, 432345564227567619
	bt rdi, rsi
	jae .L1a9d84
	push 66
	jmp .L1a9e15
.L1a9d56:
	lea rcx, [rip + settings_data_22ed21]
	xor edx, edx
.L1a9d5f:
	cmp rdx, 7
	je .L1a9cd4
	cmp rdx, 3
	ja .L1a9d7b
	movzx esi, byte ptr [rcx]
	cmp rbx, rsi
	jne .L1a9d7b
	mov r14, qword ptr [rcx + 7]
.L1a9d7b:
	inc rdx
	add rcx, 48
	jmp .L1a9d5f
.L1a9d84:
	mov edi, 144
	bt rdi, rsi
	jae .L1a9cff
.L1a9d93:
	push 33
	jmp .L1a9e15
.L1a9d97:
	mov ecx, 209
	jmp .L1a9e16
.L1a9d9e:
	lea rdx, [rip + vehicle_size_percent]
	cmp rax, rdx
	je .L1a9e13
	lea rdx, [rip + ped_size_option]
	cmp rax, rdx
	je .L1a9e13
	cmp cl, 30
	jne .L1aa20c
	cmp dword ptr [rbp - 124], 2
	push 81
	pop rsi
	push 37
	jmp .L1a9e06
.L1a9dca:
	push 117
	pop rsi
	push 37
	pop rcx
	lea rdx, [rip + int_2ce9e8]
	jmp .L1a9ce1
.L1a9ddc:
	lea rdx, [rip + int_2df830]
	cmp rax, rdx
	je .L1a9e0f
	lea rdx, [rip + world_engine_saved_option]
	cmp rax, rdx
	je .L1a9e0f
	cmp cl, 45
	jne .L1aa210
	cmp dword ptr [rbp - 124], 40
	push 87
	pop rsi
	push 29
.L1a9e06:
	pop rcx
	jne .L1a9cea
	jmp .L1a9e16
.L1a9e0f:
	push 29
	jmp .L1a9e15
.L1a9e13:
	push 37
.L1a9e15:
	pop rcx
.L1a9e16:
	lea rdx, [rip + settings_pointer_23ed70]
	xor esi, esi
.L1a9e1f:
	cmp rsi, 21
	je .L1a9e37
	cmp qword ptr [rdx], rax
	je .L1a9eb0
	inc rsi
	add rdx, 8
	jmp .L1a9e1f
.L1a9e37:
	xor eax, eax
	xor edx, edx
.L1a9e3b:
	cmp rax, 255
	ja .L1a9e90
	test rdx, rdx
	jne .L1a9e90
	imul rdx, rax, 24
	mov rsi, qword ptr [rdx + r12]
	test rsi, rsi
	je .L1a9e89
	add rdx, r12
	xor r8d, r8d
	movsxd rdi, dword ptr [rdx + 8]
	xor edx, edx
.L1a9e61:
	cmp r8, rdi
	jge .L1a9e8b
	test rdx, rdx
	jne .L1a9e8b
	cmp byte ptr [rsi], 1
	jne .L1a9e7e
	movzx edx, byte ptr [rsi + 1]
	cmp ecx, edx
	jne .L1a9e7e
	mov rdx, qword ptr [rsi + 8]
	jmp .L1a9e80
.L1a9e7e:
	xor edx, edx
.L1a9e80:
	inc r8
	add rsi, 48
	jmp .L1a9e61
.L1a9e89:
	xor edx, edx
.L1a9e8b:
	inc rax
	jmp .L1a9e3b
.L1a9e90:
	lea rdi, [rbp - 192]
	test rdx, rdx
	je .L1a9ecd
	lea r15, [rbp - 136]
	mov rsi, r15
	push 1
	pop rcx
	call make_setting_key_name
	jmp .L1a9ee0
.L1a9eb0:
	lea rdi, [rip + aGodmode]
	call skip_to_nth_string
	lea rdi, [rbp - 192]
	mov rsi, rax
	call append_string
	jmp .L1a9ef0
.L1a9ecd:
	lea rsi, [rip + data_25181d]
	call append_string
	lea r15, [rbp - 136]
.L1a9ee0:
	mov rdi, rax
	mov rsi, r15
	mov rdx, r14
	xor ecx, ecx
	call make_setting_key_name
.L1a9ef0:
	cmp byte ptr [rip + byte_2ee878], 1
	mov r15, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 64]
	jne .L1a9f48
	lea rax, [rip + is_model_option_one_enabled]
	lea rdx, [rip + is_model_option_two_enabled]
	cmp r15, rax
	sete al
	cmp r15, rdx
	sete r14b
	or r14b, al
	test rcx, rcx
	je .L1a9f58
	test r14b, r14b
	je .L1a9f4d
	lea rax, [rip + is_model_option_one_enabled]
	xor r14d, r14d
	cmp r15, rax
	je .L1aa0e1
	cmp dword ptr [rip + is_model_option_two_disabled], 0
	jmp .L1aa0eb
.L1a9f48:
	test rcx, rcx
	je .L1a9f55
.L1a9f4d:
	mov r14d, dword ptr [r15]
	jmp .L1aa0ef
.L1a9f55:
	xor r14d, r14d
.L1a9f58:
	lea rdi, [rbp - 192]
	call hash_string_fnv
	mov rdi, qword ptr [rbp - 56]
	mov esi, eax
	mov edx, 2147483648
	call lookup_value_by_hash
	mov ecx, eax
	lea rdx, [rip + int_2f4808]
	neg ecx
	seto cl
	cmp r15, rdx
	sete dl
	and dl, cl
	cmp dl, 1
	jne .L1a9fab
	lea rdi, [rip + aBulletsnoslowm]
	call hash_string_fnv
	mov rdi, qword ptr [rbp - 56]
	mov esi, eax
	mov edx, 2147483648
	call lookup_value_by_hash
.L1a9fab:
	mov ecx, eax
	neg ecx
	jno .L1aa08a
	lea rax, [rip + int_2cb424]
	cmp r15, rax
	je .L1a9fd2
	mov eax, 2147483648
	lea rcx, [rip + int_2cb420]
	cmp r15, rcx
	jne .L1a9fee
.L1a9fd2:
	lea rdi, [rip + aViewcamerafov]
	call hash_string_fnv
	mov rdi, qword ptr [rbp - 56]
	mov esi, eax
	mov edx, 2147483648
	call lookup_value_by_hash
.L1a9fee:
	mov ecx, eax
	lea rdx, [rip + int_2cb888]
	neg ecx
	seto cl
	cmp r15, rdx
	sete dl
	and dl, cl
	cmp dl, 1
	jne .L1aa025
	lea rdi, [rip + aDrivingflyingt]
	call hash_string_fnv
	mov rdi, qword ptr [rbp - 56]
	mov esi, eax
	mov edx, 2147483648
	call lookup_value_by_hash
.L1aa025:
	mov ecx, eax
	neg ecx
	jno .L1aa08a
	lea rax, [rip + speedometer_position_setting]
	cmp r15, rax
	je .L1aa043
	lea rax, [rip + speedometer_size_percent]
	cmp r15, rax
	jne .L1aa07a
.L1aa043:
	lea rax, [rip + speedometer_position_setting]
	lea rdi, [rip + aDrivingvicebac]
	cmp r15, rax
	lea rax, [rip + aDrivingvicesiz]
	cmove rdi, rax
	call hash_string_fnv
	mov rdi, qword ptr [rbp - 56]
	mov esi, eax
	mov edx, 2147483648
	call lookup_value_by_hash
	mov ecx, eax
	neg ecx
	jno .L1aa08a
.L1aa07a:
	lea r15, [rbp - 128]
	lea r14, [rbp - 384]
	jmp .L1aa204
.L1aa08a:
	inc dword ptr [rbp - 44]
	test r14b, r14b
	je .L1aa0bb
	xor ecx, ecx
	test eax, eax
	lea rax, [rip + is_model_option_one_enabled]
	lea r14, [rbp - 384]
	sete cl
	cmp r15, rax
	je .L1aa1e1
	mov dword ptr [rip + is_model_option_two_disabled], ecx
	jmp .L1aa200
.L1aa0bb:
	movzx edx, byte ptr [rbp - 128]
	xor ecx, ecx
	cmp edx, 2
	je .L1aa1e9
	lea r14, [rbp - 384]
	cmp edx, 3
	jne .L1aa0d9
	mov ecx, dword ptr [rbp - 104]
.L1aa0d9:
	mov edx, dword ptr [rbp - 100]
	jmp .L1aa1f3
.L1aa0e1:
	cmp dword ptr [rip + is_model_option_one_disabled], 0
	mov r15, rax
.L1aa0eb:
	sete r14b
.L1aa0ef:
	cmp dword ptr [rip + ghost_mode_stage], 0
	je .L1aa13f
	lea rax, [rip + is_player_control_blocked]
	cmp r15, rax
	je .L1aa110
	lea rax, [rip + is_invisibility_enabled]
	cmp r15, rax
	jne .L1aa13f
.L1aa110:
	test r14d, r14d
	push 1
	pop r14
	jne .L1aa13f
	lea rax, [rip + is_player_control_blocked]
	lea rsi, [rip + saved_invisibility_switch]
	lea rdx, [rip + saved_invincibility_switch]
	cmp r15, rax
	cmove rsi, rdx
	xor r14d, r14d
	cmp dword ptr [rsi], 0
	setne r14b
.L1aa13f:
	mov rdi, qword ptr [rcx]
	cmp rdi, qword ptr [rbp - 72]
	jae .L1aa34d
	lea rsi, [rbp - 192]
	call append_string
	mov rdi, rax
	lea rsi, [rip + settings_data_25e3f6]
	call append_string
	mov cl, byte ptr [rbp - 128]
	test r14d, r14d
	sets dl
	cmp cl, 2
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L1aa18c
	mov byte ptr [rax], 45
	inc rax
	neg r14d
	mov cl, byte ptr [rbp - 128]
.L1aa18c:
	lea r15, [rbp - 128]
	cmp cl, 2
	jne .L1aa1b4
	test r14d, r14d
	lea rsi, [rip + aTrue]
	lea rcx, [rip + aFalse]
	mov rdi, rax
	cmove rsi, rcx
	call append_string
	jmp .L1aa1bf
.L1aa1b4:
	mov rdi, rax
	mov esi, r14d
	call append_number
.L1aa1bf:
	mov rdi, rax
	lea rsi, [rip + data_26581c]
	call append_string
	mov rcx, qword ptr [rbp - 64]
	inc dword ptr [rbp - 44]
	lea r14, [rbp - 384]
	mov qword ptr [rcx], rax
	jmp .L1aa204
.L1aa1e1:
	mov dword ptr [rip + is_model_option_one_disabled], ecx
	jmp .L1aa200
.L1aa1e9:
	push 1
	pop rdx
	lea r14, [rbp - 384]
.L1aa1f3:
	cmp eax, edx
	cmovl edx, eax
	cmp eax, ecx
	cmovl edx, ecx
	mov dword ptr [r15], edx
.L1aa200:
	lea r15, [rbp - 128]
.L1aa204:
	inc r13d
	jmp .L1a9c3a
.L1aa20c:
	push 81
	jmp .L1aa212
.L1aa210:
	push 87
.L1aa212:
	pop rsi
	jmp .L1a9cea
.L1aa218:
	inc rbx
	xor r14d, r14d
	lea r13, [rip + settings_data_27e8c0]
	jmp .L1a9ba8
.L1aa22a:
	mov rbx, qword ptr [rip + collectibles_item_table]
	xor r12d, r12d
	mov r15, rbx
.L1aa237:
	cmp r12, 127
	ja .L1aa366
	test rbx, rbx
	je .L1aa366
	mov r14d, 128
	sub r14d, r12d
	cmp r14d, 30
	push 30
	pop rax
	lea rdi, [rbp - 192]
	lea rsi, [rip + aInteractivemap]
	cmovae r14d, eax
	call append_string
	mov rdi, rax
	movzx eax, r12b
	mov cl, 30
	div cl
	movzx esi, al
	call append_number
	mov rdx, qword ptr [rbp - 64]
	test rdx, rdx
	je .L1aa29a
	mov rax, qword ptr [rbp - 72]
	cmp qword ptr [rdx], rax
	jae .L1aa34d
.L1aa29a:
	mov r14d, r14d
	xor r13d, r13d
	xor eax, eax
.L1aa2a2:
	test rdx, rdx
	je .L1aa2c3
	cmp rax, r14
	jae .L1aa2c3
	xor ecx, ecx
	cmp dword ptr [r15 + 4*rax], 0
	setne cl
	shlx ecx, ecx, eax
	inc rax
	or r13d, ecx
	jmp .L1aa2a2
.L1aa2c3:
	test rdx, rdx
	je .L1aa317
	mov rdi, qword ptr [rdx]
	lea rsi, [rbp - 192]
	call append_string
	mov rdi, rax
	lea rsi, [rip + settings_data_25e3f6]
	call append_string
	mov rdi, rax
	mov esi, r13d
	call append_number
	mov rdi, rax
	lea rsi, [rip + data_26581c]
	call append_string
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rcx], rax
.L1aa307:
	inc dword ptr [rbp - 44]
.L1aa30a:
	add r12, 30
	add r15, 120
	jmp .L1aa237
.L1aa317:
	lea rdi, [rbp - 192]
	call hash_string_fnv
	mov rdi, qword ptr [rbp - 56]
	mov esi, eax
	push -1
	pop rdx
	call lookup_value_by_hash
	test eax, eax
	js .L1aa30a
	xor ecx, ecx
.L1aa337:
	cmp rcx, r14
	jae .L1aa307
	shrx edx, eax, ecx
	and edx, 1
	mov dword ptr [r15 + 4*rcx], edx
	inc rcx
	jmp .L1aa337
.L1aa34d:
	mov r12d, dword ptr [rbp - 44]
.L1aa351:
	mov eax, r12d
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1aa366:
	mov r12d, dword ptr [rbp - 44]
	lea r15, [rip + theme_palette_colors]
	xor ebx, ebx
	lea r13, [rbp - 192]
.L1aa37a:
	cmp rbx, 11
	je .L1aa351
	mov rdi, r13
	lea rsi, [rip + aOwncolor]
	call append_string
	mov rdi, rax
	mov esi, ebx
	call append_number
	mov rax, qword ptr [rbp - 64]
	test rax, rax
	je .L1aa3e8
	mov rdi, qword ptr [rax]
	cmp rdi, qword ptr [rbp - 72]
	jae .L1aa351
	mov r14d, dword ptr [r15]
	mov rsi, r13
	call append_string
	mov rdi, rax
	lea rsi, [rip + settings_data_25e3f6]
	call append_string
	mov rdi, rax
	mov esi, r14d
	call append_number
	mov rdi, rax
	lea rsi, [rip + data_26581c]
	call append_string
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rcx], rax
	jmp .L1aa40a
.L1aa3e8:
	mov rdi, r13
	call hash_string_fnv
	mov rdi, qword ptr [rbp - 56]
	mov esi, eax
	push -1
	pop rdx
	call lookup_value_by_hash
	test eax, eax
	js .L1aa40d
	and eax, 16777215
	mov dword ptr [r15], eax
.L1aa40a:
	inc r12d
.L1aa40d:
	inc rbx
	add r15, 4
	jmp .L1aa37a
	.size sync_named_settings, . - sync_named_settings
.endif

// Fills a row of the settings and theme pages.
.ifndef FROM_C_build_settings_row
	.section .text.build_settings_row,"ax",@progbits
	.globl build_settings_row
	.type build_settings_row,@function
build_settings_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, edi
	mov rbx, rdx
	mov edx, esi
	mov r15, rcx
	xor eax, 53
	xor edx, 4
	or edx, eax
	jne .L1b66dc
	mov word ptr [rbx], 36097
	mov dword ptr [rbx + 36], 1795287611
	lea rax, [rip + aHeaderFooter]
.L1b66d3:
	mov qword ptr [rbx + 8], rax
	jmp .L1b6839
.L1b66dc:
	mov ecx, esi
	xor ecx, 5
	or eax, ecx
	jne .L1b672a
	lea rax, [rip + aMenuHue]
	mov byte ptr [rbx], 3
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + theme_accent_setting]
	mov dword ptr [rbx + 36], 2232273166
	mov qword ptr [rbx + 16], rax
	mov dword ptr [rbx + 28], 360
	xor eax, eax
	cmp dword ptr [rip + settings_counter_value], 666661
	setae al
	lea eax, [4*rax + 1]
	mov dword ptr [rbx + 32], eax
	jmp .L1b6839
.L1b672a:
	lea r14d, [rsi - 2]
	cmp esi, 6
	mov r12d, edi
	cmovb r14d, esi
	cmp edi, 53
	cmovne r14d, esi
	cmp edi, 224
	je .L1b674d
	cmp r12d, 52
	jne .L1b677d
.L1b674d:
	xor ecx, ecx
	cmp r12d, 224
	push 13
	pop rax
	cmovne eax, ecx
	mov ecx, r14d
	lea rdx, [rip + settings_data_2820d0]
	add rax, rcx
	mov ecx, 2054975
	movzx r14d, byte ptr [rdx + rax]
	bt rcx, rax
	jae .L1b67cd
	push 52
	pop r12
.L1b677d:
	cmp r12d, 52
	jne .L1b67a4
	cmp r14d, 14
	jne .L1b67a4
	lea rax, [rip + aDisableAllMods_0]
	mov byte ptr [rbx + 2], 63
	mov qword ptr [rbx + 8], rax
	mov dword ptr [rbx + 36], 3961557169
	jmp .L1b6839
.L1b67a4:
	cmp r12d, 52
	jne .L1b6812
	cmp r14d, 17
	jne .L1b6812
	mov word ptr [rbx], 37889
	and dword ptr [rbx + 4], 0
	lea rax, [rip + aEnabledMods]
	mov qword ptr [rbx + 8], rax
	mov dword ptr [rbx + 36], 2326320663
	jmp .L1b6839
.L1b67cd:
	push 1
	pop rcx
	shlx r15, rcx, rax
	xor eax, eax
	lea rdi, [rip + aOpenMenu]
	test r15b, 64
	sete al
	and r14d, 63
	lea eax, [rax + 4*rax + 1]
	mov esi, r14d
	mov byte ptr [rbx], al
	call skip_to_nth_string
	mov qword ptr [rbx + 8], rax
	push 1
	pop r13
	test r15b, 64
	je .L1b683d
	mov byte ptr [rbx + 1], -32
	mov dword ptr [rbx + 36], 2260748321
	jmp .L1b683d
.L1b6812:
	cmp r12d, 52
	jne .L1b684f
	cmp r14d, 16
	jne .L1b684f
	mov word ptr [rbx], 43265
	and dword ptr [rbx + 4], 0
	lea rax, [rip + aNavigation]
	mov qword ptr [rbx + 8], rax
	mov dword ptr [rbx + 36], 2080573969
.L1b6839:
	push 1
	pop r13
.L1b683d:
	mov eax, r13d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1b684f:
	cmp r12d, 52
	jne .L1b686b
	cmp r14d, 3
	jne .L1b686b
	lea rax, [rip + aSaveSettingsNo]
	mov byte ptr [rbx + 2], 49
	jmp .L1b66d3
.L1b686b:
	cmp r12d, 52
	jne .L1b68a1
	lea eax, [r14 - 4]
	cmp eax, 4
	ja .L1b68a1
	cmp r14d, 8
	je .L1b68ee
	cmp r14d, 4
	jne .L1b690c
	lea rax, [rip + aLoadOnStart]
	mov byte ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + is_config_autosave_enabled]
	jmp .L1b68c2
.L1b68a1:
	cmp r12d, 52
	jne .L1b68cb
	cmp r14d, 9
	jne .L1b68cb
	lea rax, [rip + aLanguageFile]
	mov byte ptr [rbx], 2
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + menu_language_choice]
.L1b68c2:
	mov qword ptr [rbx + 16], rax
	jmp .L1b6839
.L1b68cb:
	cmp r12d, 52
	jne .L1b693a
	cmp r14d, 10
	jne .L1b693a
	lea rax, [rip + aLanguage]
	mov byte ptr [rbx], 5
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + language_status_text]
	jmp .L1b6903
.L1b68ee:
	lea rax, [rip + aSavedSettings]
	mov byte ptr [rbx], 5
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + config_status_text]
.L1b6903:
	mov qword ptr [rbx + 40], rax
	jmp .L1b6839
.L1b690c:
	add r14d, -5
	mov byte ptr [rbx + 2], 47
	lea rax, [rip + aSaveSettings]
	lea rdi, [rip + settings_data_28212c]
	movzx eax, byte ptr [r14 + rax]
	mov esi, r14d
	shl eax, 8
	mov dword ptr [rbx + 4], eax
	call skip_to_nth_string
	jmp .L1b66d3
.L1b693a:
	cmp r12d, 52
	jne .L1b697c
	cmp r14d, 12
	jb .L1b697c
	mov byte ptr [rbx], 4
	jne .L1b69e1
	lea rax, [rip + aOpenMenuLeftBu]
	lea rdx, [rip + menu_open_first_button]
	lea rcx, [rip + pointer_224670]
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], rdx
	mov qword ptr [rbx + 40], rcx
	mov dword ptr [rbx + 28], 6
	jmp .L1b6839
.L1b697c:
	cmp r12d, 52
	je .L1b6992
	cmp r12d, 53
	jne .L1b6a0e
	cmp r14d, 3
	ja .L1b6a0e
.L1b6992:
	lea esi, [r14 + 3]
	cmp r12d, 52
	mov byte ptr [rbx], 1
	lea rax, [rip + settings_data_282164]
	lea rdi, [rip + aTheme]
	cmove esi, r14d
	mov al, byte ptr [rsi + rax]
	mov byte ptr [rbx + 1], al
	lea rax, [rip + settings_data_282170]
	mov eax, dword ptr [rax + 4*rsi]
	mov dword ptr [rbx + 36], eax
.L1b69c2:
	call skip_to_nth_string
.L1b69c7:
	mov qword ptr [rbx + 8], rax
.L1b69cb:
	push 1
	pop r13
	cmp byte ptr [rbx], 0
	jne .L1b683d
	mov byte ptr [rbx + 2], 47
	jmp .L1b683d
.L1b69e1:
	lea rax, [rip + aOpenMenuRightB]
	lea rdx, [rip + menu_open_second_button]
	lea rcx, [rip + pointer_224640]
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], rdx
	mov qword ptr [rbx + 40], rcx
	mov dword ptr [rbx + 28], 4
	jmp .L1b6839
.L1b6a0e:
	cmp r12d, 193
	jne .L1b6a87
	call get_theme_tab_index
	test eax, eax
	js .L1b6b00
	mov edx, dword ptr [rip + menu_sub_tab_index]
	mov edi, eax
	mov esi, r14d
	call get_group_item_id
	test eax, eax
	js .L1b6b06
	mov r14d, eax
	or eax, 2560
	lea rdi, [rip + aLeonidaDefault]
	mov esi, r14d
	mov dword ptr [rbx + 4], eax
	call skip_to_nth_string
	mov qword ptr [rbx + 8], rax
	cmp r14d, 32
	jne .L1b6a6d
	cmp dword ptr [rip + is_theme_editing_ready], 0
	je .L1b6b8c
.L1b6a6d:
	call get_selected_theme_id
	cmp r14d, eax
	jne .L1b69cb
	lea rax, [rip + aActive]
	jmp .L1b6cea
.L1b6a87:
	cmp r12d, 53
	jne .L1b6ab0
	cmp r14d, 5
	je .L1b6b37
	cmp r14d, 4
	jne .L1b6b60
	mov byte ptr [rbx], 6
	lea rax, [rip + aManage]
	jmp .L1b66d3
.L1b6ab0:
	xor r13d, r13d
	lea eax, [r12 - 54]
	cmp eax, 5
	ja .L1b683d
	lea rcx, [rip + jpt_1B6ACF]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rdi, [rip + aHeader_0]
	mov esi, r14d
	call skip_to_nth_string
	movabs rcx, 4299163713
	mov qword ptr [rbx + 8], rax
	bt rcx, r14
	jae .L1b6cf3
	mov byte ptr [rbx], 6
	jmp .L1b6839
.L1b6b00:
	cmp r14d, 6
	jbe .L1b6b0e
.L1b6b06:
	xor r13d, r13d
	jmp .L1b683d
.L1b6b0e:
	mov word ptr [rbx], 49409
	mov dword ptr [rbx + 4], r14d
	mov eax, r14d
	lea rcx, [rip + settings_data_2821c0]
	lea rdx, [rip + pointer_23d950]
	mov ecx, dword ptr [rcx + 4*rax]
	mov dword ptr [rbx + 36], ecx
	mov rax, qword ptr [rdx + 8*rax]
	jmp .L1b66d3
.L1b6b37:
	mov dword ptr [rbx + 4], 1536
	lea rax, [rip + aResetTheme]
	lea rcx, [rip + aPressAgainRese]
	cmp dword ptr [rip + int_2f6d44], 0
	cmove rcx, rax
	mov qword ptr [rbx + 8], rcx
	jmp .L1b69cb
.L1b6b60:
	lea rax, [rip + aThemeFile]
	mov byte ptr [rbx], 5
	mov qword ptr [rbx + 8], rax
	cmp dword ptr [rip + theme_apply_due_at], 0
	je .L1b6ca3
	lea rdi, [rip + aSaving]
.L1b6b82:
	call translate_text
	jmp .L1b6cea
.L1b6b8c:
	lea rax, [rip + aOpenPhotoStudi]
	jmp .L1b6cea
	mov eax, r14d
	lea rdi, [rip + aWhite]
	or eax, 512
	jmp .L1b6c72
	call get_theme_traits
	lea rdi, [rbp - 52]
	mov r15, rax
	call build_theme_page_layout
	cmp r14d, eax
	jae .L1b683d
	mov eax, r14d
	lea rdi, [rip + aPreview_0]
	movzx r14d, byte ptr [rbp + rax - 52]
	mov esi, r14d
	call skip_to_nth_string
	mov qword ptr [rbx + 8], rax
	cmp r14d, 6
	je .L1b6d59
	cmp r14d, 1
	je .L1b6d59
	test r14d, r14d
	jne .L1b6da7
	movzx edi, byte ptr [r15]
	call get_shifted_accent_color
	mov edi, eax
	call format_hex_color_1b9a5a
	lea r14, [rip + settings_data_2f6d50]
	mov rsi, rax
	mov rdi, r14
	call append_string
	test byte ptr [r15 + 1], 1
	je .L1b6c57
	lea rsi, [rip + settings_text_2656ea]
	mov rdi, rax
	call append_string
	movzx edi, byte ptr [r15]
	mov r12, rax
	inc edi
	call get_shifted_accent_color
	mov edi, eax
	call format_hex_color_1b9a5a
	mov rdi, r12
	mov rsi, rax
	call append_string
.L1b6c57:
	mov byte ptr [rbx], 5
	mov qword ptr [rbx + 40], r14
	jmp .L1b69cb
	mov eax, r14d
	lea rdi, [rip + aLeonidaDefault_0]
	or eax, 256
.L1b6c72:
	mov dword ptr [rbx + 4], eax
	jmp .L1b6c9b
	mov word ptr [rbx], 513
	mov dword ptr [rbx + 36], 3625356968
	call get_theme_settings_block
	mov ecx, r14d
	lea rdi, [rip + aTitleFont]
	lea rax, [rax + 4*rcx + 8]
	mov qword ptr [rbx + 16], rax
.L1b6c9b:
	mov esi, r14d
	jmp .L1b69c2
.L1b6ca3:
	call get_old_loader_block
	test rax, rax
	je .L1b6cc2
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rax + 4]
	cmp ecx, 300
	jae .L1b6d4d
.L1b6cc2:
	xor esi, esi
	cmp dword ptr [rip + theme_save_state], 0
	js .L1b6cde
	mov eax, dword ptr [rip + theme_save_state]
	cmp eax, 8
	jg .L1b6cde
	mov esi, dword ptr [rip + theme_save_state]
.L1b6cde:
	lea rdi, [rip + settings_text_282580]
	call skip_to_nth_string
.L1b6cea:
	mov qword ptr [rbx + 40], rax
	jmp .L1b69cb
.L1b6cf3:
	mov eax, r14d
	lea r13, [rip + data_27f5d0]
	lea rax, [rax + 2*rax]
	add r13, rax
	cmp r12d, 54
	jne .L1b6d33
	mov word ptr [rbx], 14081
	mov dword ptr [rbx + 36], 2232273166
	movzx edi, byte ptr [r13]
	call get_shifted_accent_color
	mov rdi, r15
	mov esi, eax
	call format_hex_color
	mov qword ptr [rbx + 40], r15
	jmp .L1b69cb
.L1b6d33:
	call get_theme_traits
	cmp rax, r13
	je .L1b6d98
	or r14d, 768
	mov dword ptr [rbx + 4], r14d
	jmp .L1b69cb
.L1b6d4d:
	lea rdi, [rip + aHelperNotRunni_0]
	jmp .L1b6b82
.L1b6d59:
	cmp r14b, 1
	lea rax, [rip + theme_color_edit_value]
	lea rcx, [rip + theme_flag_edit_value]
	lea rdx, [rip + settings_pointer_23e030]
	mov byte ptr [rbx], 4
	mov dword ptr [rbx + 28], 1
	cmove rcx, rax
	lea rax, [rip + pointer_23e020]
	cmove rdx, rax
	mov qword ptr [rbx + 16], rcx
	mov qword ptr [rbx + 40], rdx
	jmp .L1b69cb
.L1b6d98:
	lea rax, [rip + aEditing]
	mov byte ptr [rbx], 5
	jmp .L1b6903
.L1b6da7:
	cmp r14b, 5
	ja .L1b6df6
	mov byte ptr [rbx], 3
	push 100
	pop rax
	mov ecx, 255
	cmove ecx, eax
	xor eax, eax
	mov dword ptr [rbx + 28], ecx
	cmp dword ptr [rip + settings_counter_value], 666661
	setae al
	lea eax, [4*rax + 1]
	mov dword ptr [rbx + 32], eax
	lea eax, [r14 - 2]
	cmp al, 2
	ja .L1b6e1a
	movzx eax, al
	lea rcx, [rip + settings_pointer_23fbc0]
	mov rax, qword ptr [rcx + 8*rax]
	mov qword ptr [rbx + 16], rax
	jmp .L1b69cb
.L1b6df6:
	mov eax, r14d
	and al, -2
	cmp al, 8
	jne .L1b6e42
	cmp r14b, 8
	mov byte ptr [rbx], 1
	sete al
	xor al, 57
	mov byte ptr [rbx + 1], al
	mov dword ptr [rbx + 36], 2232273166
	jmp .L1b69cb
.L1b6e1a:
	lea rax, [rip + color_edit_alpha]
	mov qword ptr [rbx + 16], rax
	test byte ptr [r15 + 1], 8
	je .L1b69cb
	cmp byte ptr [r15], 0
	je .L1b6e59
.L1b6e36:
	lea rax, [rip + aOpacityBoth]
	jmp .L1b69c7
.L1b6e42:
	xor eax, eax
	cmp r14b, 7
	setne al
	or eax, 4
	shl eax, 8
	mov dword ptr [rbx + 4], eax
	jmp .L1b69cb
.L1b6e59:
	call theme_shows_header_option
	test eax, eax
	jne .L1b69cb
	jmp .L1b6e36
	.size build_settings_row, . - build_settings_row
.endif

// Turns a label into a camelCase key, skipping brackets.
.ifndef FROM_C_make_setting_key_name
	.section .text.make_setting_key_name,"ax",@progbits
	.globl make_setting_key_name
	.type make_setting_key_name,@function
make_setting_key_name:
	push rbp
	push r15
	push r14
	push rbx
	mov rax, rdi
	mov edi, 1
	xor r8d, r8d
	mov r10d, edi
.L1b9b5c:
	mov r9b, byte ptr [rdx]
	test r9b, r9b
	je .L1b9c26
	cmp rax, rsi
	jae .L1b9c26
	lea r11d, [r9 - 97]
	lea ebx, [r9 - 65]
	cmp r11b, 26
	setb bpl
	cmp bl, 26
	setb r14b
	or r14b, bpl
	mov bpl, 1
	jne .L1b9b9c
	lea ebp, [r9 - 48]
	cmp bpl, 10
	setb bpl
.L1b9b9c:
	cmp r9b, 41
	sete r14b
	test r8d, r8d
	setne r15b
	and r15b, r14b
	movzx r14d, r15b
	neg r14d
	cmp r9b, 40
	cmove r14d, edi
	add r8d, r14d
	setne r14b
	xor bpl, 1
	or bpl, r14b
	jne .L1b9bf9
	test r10d, r10d
	je .L1b9c0b
	cmp r9b, 77
	jne .L1b9bfe
	cmp byte ptr [rdx + 1], 101
	jne .L1b9bfe
	cmp byte ptr [rdx + 2], 110
	jne .L1b9bfe
	cmp byte ptr [rdx + 3], 117
	jne .L1b9bfe
	movzx r10d, byte ptr [rdx + 4]
	test r10b, -33
	jne .L1b9bfe
	add rdx, 3
.L1b9bf9:
	mov r10d, edi
	jmp .L1b9c16
.L1b9bfe:
	test ecx, ecx
	je .L1b9c1e
	cmp bl, 26
	jae .L1b9c0b
.L1b9c07:
	xor r9b, 32
.L1b9c0b:
	mov byte ptr [rax], r9b
	inc rax
	xor ecx, ecx
	xor r10d, r10d
.L1b9c16:
	inc rdx
	jmp .L1b9b5c
.L1b9c1e:
	cmp r11b, 25
	jbe .L1b9c07
	jmp .L1b9c0b
.L1b9c26:
	mov byte ptr [rax], 0
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size make_setting_key_name, . - make_setting_key_name
.endif

// Saves the 76 byte layout settings to layout.cfg and logs the result.
.ifndef FROM_C_save_layout_file
	.section .text.save_layout_file,"ax",@progbits
	.globl save_layout_file
	.type save_layout_file,@function
save_layout_file:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + layout_save_due_at], 0
	lea rsi, [rip + aDataLeonidaCon_2]
	push 1
	pop rdi
	movabs rdx, 627065227360
	push 76
	pop rcx
	call save_file_or_queue
	mov esi, eax
	lea rdi, [rip + aLayoutCfgSaveD]
	xor eax, eax
	pop rbp
	jmp write_log_line
	.size save_layout_file, . - save_layout_file
.endif
