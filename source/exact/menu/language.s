// The exact code of menu/language.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Loads language.json through the helper and reports its state.
.ifndef FROM_C_update_language_loading
	.section .text.update_language_loading,"ax",@progbits
	.globl update_language_loading
	.type update_language_loading,@function
update_language_loading:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ecx, dword ptr [rip + menu_language_choice]
	mov eax, dword ptr [rip + language_load_result]
	cmp ecx, dword ptr [rip + loaded_language_choice]
	je .L577ea
	mov ecx, dword ptr [rip + menu_language_choice]
	test ecx, ecx
	mov dword ptr [rip + loaded_language_choice], ecx
	setne dl
	cmp eax, 2
	sete sil
	and sil, dl
	cmp sil, 1
	jne .L577bc
	and dword ptr [rip + language_load_result], 0
	push 1
	pop rcx
	xor eax, eax
	jmp .L577ea
.L577bc:
	test ecx, ecx
	jne .L577ea
	lea rdi, [rip + aOffEnglish]
	call translate_text
	lea rdi, [rip + language_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	mov ecx, dword ptr [rip + loaded_language_choice]
	mov eax, dword ptr [rip + language_load_result]
.L577ea:
	test ecx, ecx
	je .L57995
	cmp eax, 2
	je .L57995
	call get_loader_file_channel
	test rax, rax
	je .L578b1
	cmp dword ptr [rip + language_load_result], 0
	mov rbx, rax
	je .L578da
	lea rdi, [rip + language_data_2e3a00]
	lea rdx, [rbp - 24]
	lea rcx, [rbp - 20]
	mov rsi, rbx
	call poll_loader_file_reply
	cmp eax, -2
	je .L5795a
	cmp eax, -1
	je .L57951
	cmp eax, 1
	jne .L57995
	mov r14, qword ptr [rip + language_file_data]
	mov ebx, dword ptr [rbp - 24]
	mov dword ptr [rip + language_load_result], 2
	test ebx, ebx
	je .L5799e
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [rip + language_load_started_frame], eax
	mov qword ptr [rip + active_translation_table], 0
	cmp ebx, -86
	je .L579fe
	cmp ebx, -27
	je .L579ec
	cmp ebx, -2
	je .L579f5
	cmp ebx, -22
	jne .L579e3
	lea rdi, [rip + aLoaderUpdateNe_0]
	jmp .L57a05
.L578b1:
	mov dword ptr [rip + language_load_result], 2
	call get_old_loader_block
	test rax, rax
	lea rax, [rip + aNoLoaderHelper]
	lea rdi, [rip + aLoaderUpdateNe_0]
	cmove rdi, rax
	jmp .L5797e
.L578da:
	call get_shared_file_buffer
	test rax, rax
	je .L5796d
	mov eax, dword ptr [rip + language_load_started_frame]
	test eax, eax
	je .L57903
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 90
	jb .L57995
.L57903:
	mov rax, qword ptr [rip + active_translation_table]
	mov rdx, qword ptr [rip + language_file_buffer]
	xor ecx, ecx
	lea rdi, [rip + language_data_2e3a00]
	cmp rdx, rax
	sete cl
	shl ecx, 20
	add rcx, rdx
	push 5
	pop rdx
	mov rsi, rbx
	mov r8d, 1048576
	xor r9d, r9d
	call send_loader_file_request
	test eax, eax
	je .L57995
	mov dword ptr [rip + language_load_result], 1
	lea rdi, [rip + aReading]
	jmp .L5797e
.L57951:
	and dword ptr [rip + language_load_result], 0
	jmp .L57995
.L5795a:
	lea rdi, [rip + aHelperNotAnswe_0]
	mov dword ptr [rip + language_load_result], 2
	jmp .L5797e
.L5796d:
	mov dword ptr [rip + language_load_result], 2
	lea rdi, [rip + aOutOfMemoryEng]
.L5797e:
	call translate_text
	lea rdi, [rip + language_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
.L57995:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L5799e:
	mov eax, dword ptr [rbp - 20]
	cmp rax, 1048576
	ja .L579bf
	cmp dword ptr [r14 + 4], eax
	jne .L579bf
	mov ecx, dword ptr [r14]
	lea rcx, [8*rcx + 8]
	cmp rcx, rax
	jbe .L57a31
.L579bf:
	mov dword ptr [rbp - 24], 4294967291
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [rip + language_load_started_frame], eax
	mov qword ptr [rip + active_translation_table], 0
	push -5
	pop rbx
.L579e3:
	lea rdi, [rip + aReadErrorEngli]
	jmp .L57a05
.L579ec:
	lea rdi, [rip + aLanguageJsonTo]
	jmp .L57a05
.L579f5:
	lea rdi, [rip + aNoLanguageJson]
	jmp .L57a05
.L579fe:
	lea rdi, [rip + aLanguageJsonIs]
.L57a05:
	call translate_text
	lea rdi, [rip + language_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	lea rdi, [rip + aLangLanguageJs]
	mov esi, ebx
	xor eax, eax
	call write_log_line
	jmp .L57995
.L57a31:
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + aTextsLoaded]
	or eax, 1
	mov dword ptr [rip + language_load_started_frame], eax
	mov qword ptr [rip + active_translation_table], r14
	call translate_text
	mov edx, dword ptr [r14]
	lea rdi, [rip + language_status_text]
	mov rsi, rax
	call set_spawn_status_text
	mov esi, dword ptr [r14]
	mov edx, dword ptr [rbp - 20]
	lea rdi, [rip + aLangDTextsDByt]
	xor eax, eax
	call write_log_line
	jmp .L57995
	.size update_language_loading, . - update_language_loading
.endif

// Puts a translated string into one of the game's text slots.
.ifndef FROM_C_set_game_text_translated
	.section .text.set_game_text_translated,"ax",@progbits
	.globl set_game_text_translated
	.type set_game_text_translated,@function
set_game_text_translated:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call hash_string_fnv
	cmp eax, dword ptr [rip + language_int_30ba54]
	jne .Lb7de7
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + language_int_30ba58]
	cmp ecx, 180
	jb .Lb7e40
.Lb7de7:
	mov dword ptr [rip + language_int_30ba54], eax
	mov edi, GAME_B3B1B18
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + language_int_30ba58], eax
	call read_game_global_pointer
	test rax, rax
	je .Lb7e40
	cmp byte ptr [GAME_B3A9500], 0
	je .Lb7e40
	mov r14, rax
	lea rsi, [rip + language_data_30ba60]
	push -1
	pop r8
	mov rdi, rbx
	mov edx, 256
	xor ecx, ecx
	call expand_color_tags_to_html
	mov ecx, GAME_CODE_5712040
	mov rdi, r14
	mov rsi, rax
	pop rbx
	pop r14
	pop rbp
	jmp rcx
.Lb7e40:
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_game_text_translated, . - set_game_text_translated
.endif

// Looks up the translation of a text and returns the original if none.
.ifndef FROM_C_translate_text
	.section .text.translate_text,"ax",@progbits
	.globl translate_text
	.type translate_text,@function
translate_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, qword ptr [rip + active_translation_table]
	mov rbx, rdi
	test r14, r14
	je .Lb7f16
	mov eax, dword ptr [rip + menu_language_choice]
	test rbx, rbx
	je .Lb7f16
	test eax, eax
	je .Lb7f16
	cmp byte ptr [rbx], 0
	je .Lb7f16
	mov r12d, dword ptr [r14]
	mov r15d, dword ptr [r14 + 4]
	mov rdi, rbx
	call hash_string_fnv
	cmp r15, 1048576
	ja .Lb7f16
	lea rcx, [8*r12 + 8]
	cmp rcx, r15
	ja .Lb7f16
	xor ecx, ecx
	mov edx, r12d
.Lb7ead:
	cmp ecx, edx
	jae .Lb7eca
	lea esi, [rcx + rdx]
	shr esi
	cmp dword ptr [r14 + 8*rsi + 8], eax
	lea edi, [rsi + 1]
	cmovb esi, edx
	cmovae edi, ecx
	mov edx, esi
	mov ecx, edi
	jmp .Lb7ead
.Lb7eca:
	cmp ecx, r12d
	jae .Lb7f16
	mov ecx, ecx
	cmp dword ptr [r14 + 8*rcx + 8], eax
	jne .Lb7f16
	mov eax, dword ptr [r14 + 8*rcx + 12]
	push -3
	pop rdx
	push -1
	pop rcx
.Lb7ee3:
	inc ecx
	add edx, 3
	cmp byte ptr [rbx + rcx], 0
	jne .Lb7ee3
	add r14, rax
	cmp ecx, 56
	push 120
	pop rcx
	cmovae ecx, edx
	xor edx, edx
.Lb7efc:
	cmp edx, ecx
	ja .Lb7f16
	lea esi, [rax + rdx]
	cmp esi, r15d
	jae .Lb7f16
	mov esi, edx
	inc edx
	cmp byte ptr [r14 + rsi], 0
	jne .Lb7efc
	mov rbx, r14
.Lb7f16:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size translate_text, . - translate_text
.endif

// Thunk to the text translation lookup.
.ifndef FROM_C_translate_text_1b6fda
	.section .text.translate_text_1b6fda,"ax",@progbits
	.globl translate_text_1b6fda
	.type translate_text_1b6fda,@function
translate_text_1b6fda:
	jmp translate_text
	.size translate_text_1b6fda, . - translate_text_1b6fda
.endif

// Returns the translated label at a table index.
.ifndef FROM_C_get_table_label
	.section .text.get_table_label,"ax",@progbits
	.globl get_table_label
	.type get_table_label,@function
get_table_label:
	movsxd rcx, edi
	mov eax, dword ptr [rip + open_menu_page_id]
	lea rsi, [rip + language_pointer_23eba0]
	imul rdx, rcx, 24
	cmp eax, 84
	lea rax, [rip + language_data_2250a0]
	lea rax, [rdx + rax + 8]
	lea rdx, [rsi + 8*rcx]
	cmovne rdx, rax
	cmp ecx, 2
	cmovge rdx, rax
	mov rdi, qword ptr [rdx]
	jmp translate_text
	.size get_table_label, . - get_table_label
.endif

// Returns the stored value for a text hash among 64 entries.
.ifndef FROM_C_lookup_name_override
	.section .text.lookup_name_override,"ax",@progbits
	.globl lookup_name_override
	.type lookup_name_override,@function
lookup_name_override:
	mov rcx, qword ptr [rip + cached_entry_queue]
	xor eax, eax
	xor esi, esi
.L1b7bbf:
	lea r8, [rsi + 56]
	cmp r8, 3640
	je .L1b7bdd
	mov rdx, qword ptr [rcx + rsi]
	mov rsi, r8
	cmp edi, edx
	jne .L1b7bbf
	shr rdx, 32
	mov eax, edx
.L1b7bdd:
	ret
	.size lookup_name_override, . - lookup_name_override
.endif
