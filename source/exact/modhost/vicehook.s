// The exact code of modhost/vicehook.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Copies game memory to a mod buffer after range checks.
.ifndef FROM_C_read_game_memory_for_mod
	.section .text.read_game_memory_for_mod,"ax",@progbits
	.globl read_game_memory_for_mod
	.type read_game_memory_for_mod,@function
read_game_memory_for_mod:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor ebx, ebx
	test rsi, rsi
	je .L6b67b
	mov r14, rdx
	lea rax, [rdx - 67108865]
	cmp rax, -67108864
	jb .L6b67b
	mov r15, rsi
	mov rsi, r14
	call translate_image_address
	test rax, rax
	je .L6b67b
	mov r12, rax
	mov rdi, rax
	mov rsi, r14
	call is_memory_readable
	test al, al
	je .L6b67b
	mov rdi, r15
	mov rsi, r12
	mov rdx, r14
	call copy_bytes_and_succeed
	test eax, eax
	je .L6b67b
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	call replace_person_pointers_in_copy
	mov ebx, 1
.L6b67b:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_game_memory_for_mod, . - read_game_memory_for_mod
.endif

// Copies mod data into the game image after range checks.
.ifndef FROM_C_write_game_image_memory
	.section .text.write_game_image_memory,"ax",@progbits
	.globl write_game_image_memory
	.type write_game_image_memory,@function
write_game_image_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor ebx, ebx
	test rsi, rsi
	je .L6b6ec
	mov r14, rdx
	lea rax, [rdx - 67108865]
	cmp rax, -67108864
	jb .L6b6ec
	mov r15, rsi
	mov r12, rdi
	call get_game_image_base
	mov r13, r12
	sub r13, rax
	call get_game_image_size
	cmp r13, rax
	jb .L6b6ec
	mov rdi, r12
	mov rsi, r14
	call is_memory_writable
	test al, al
	je .L6b6ec
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	call copy_bytes_and_succeed
	xor ebx, ebx
	test eax, eax
	setne bl
.L6b6ec:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_game_image_memory, . - write_game_image_memory
.endif

// Stores a mod callback in one of eight slots and subscribes it.
.ifndef FROM_C_register_event_callback
	.section .text.register_event_callback,"ax",@progbits
	.globl register_event_callback
	.type register_event_callback,@function
register_event_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rcx
	mov r14, rdx
	xor r15d, r15d
	lea r12, [rip + vicehook_data_3603b0]
.L6b718:
	test r14, r14
	je .L6b724
	cmp qword ptr [r15 + r12], 0
	je .L6b733
.L6b724:
	add r15, 24
	cmp r15, 192
	jne .L6b718
	jmp .L6b75d
.L6b733:
	lea rcx, [r12 + r15]
	lea rdx, [rip + dispatch_event_callback]
	call export_register_event_callback
	mov qword ptr [r15 + r12], r14
	mov qword ptr [r15 + r12 + 8], rbx
	mov dword ptr [r15 + r12 + 16], eax
	test eax, eax
	jne .L6b75f
	mov qword ptr [r15 + r12], 0
.L6b75d:
	xor eax, eax
.L6b75f:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size register_event_callback, . - register_event_callback
.endif

// Switches to a mod thread block and calls the stored callback.
.ifndef FROM_C_dispatch_event_callback
	.section .text.dispatch_event_callback,"ax",@progbits
	.globl dispatch_event_callback
	.type dispatch_event_callback,@function
dispatch_event_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	mov rdi, qword ptr [rdx]
	call find_current_caller_mod
	lea rdi, [rbp - 28]
	mov esi, eax
	mov edx, 5
	call enter_mod_context
	cmp qword ptr [rbx], 0
	je .L6b7b9
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	test al, al
	je .L6b7b9
	mov r8, qword ptr [rbx + 8]
	mov rcx, r15
	mov rdx, r14
	call qword ptr [rbx]
.L6b7b9:
	lea rdi, [rbp - 28]
	call leave_mod_context
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size dispatch_event_callback, . - dispatch_event_callback
.endif

// Frees the callback slot with the given id.
.ifndef FROM_C_unregister_event_callback
	.section .text.unregister_event_callback,"ax",@progbits
	.globl unregister_event_callback
	.type unregister_event_callback,@function
unregister_event_callback:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + vicehook_data_3603b0]
.L6b7da:
	cmp qword ptr [rax + rcx], 0
	je .L6b7e7
	cmp dword ptr [rax + rcx + 16], edi
	je .L6b7f7
.L6b7e7:
	add rax, 24
	cmp rax, 192
	jne .L6b7da
	xor eax, eax
	pop rbp
	ret
.L6b7f7:
	mov qword ptr [rax + rcx], 0
	pop rbp
	jmp export_unregister_event_callback
	.size unregister_event_callback, . - unregister_event_callback
.endif

// Logs that watching natives is not possible for DLLs.
.ifndef FROM_C_refuse_native_watch
	.section .text.refuse_native_watch,"ax",@progbits
	.globl refuse_native_watch
	.type refuse_native_watch,@function
refuse_native_watch:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + aNativewatch0xL]
	xor eax, eax
	call write_log_line_cc1cc
	xor eax, eax
	pop rbp
	ret
	.size refuse_native_watch, . - refuse_native_watch
.endif

// False when the name is one of the two plugin reload functions.
.ifndef FROM_C_is_not_reload_function_name
	.section .text.is_not_reload_function_name,"ax",@progbits
	.globl is_not_reload_function_name
	.type is_not_reload_function_name,@function
is_not_reload_function_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	lea rax, [rip + aPluginsreload]
	mov qword ptr [rbp - 32], rax
	lea rax, [rip + aRequestpluginr]
	mov qword ptr [rbp - 24], rax
	xor r14d, r14d
.L6b845:
	mov rsi, qword ptr [rbp + r14 - 32]
	mov rdi, rbx
	call strcmp
	test eax, eax
	je .L6b863
	lea rcx, [r14 + 8]
	cmp r14, 8
	mov r14, rcx
	jne .L6b845
.L6b863:
	test eax, eax
	setne al
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	lea rax, [rip + get_host_description_text]
	jmp inside_434d7
	lea rax, [rip + get_log_file_path]
	jmp inside_434d7
	lea rax, [rip + get_game_edition_text]
	jmp inside_434d7
	lea rax, [rip + get_fixed_build_number]
	jmp inside_434d7
	lea rax, [rip + export_get_game_version]
	jmp inside_434d7
	lea rax, [rip + get_loader_version_text]
	jmp inside_434d7
	lea rax, [rip + get_pattern_status_text]
	jmp inside_434d7
	.size is_not_reload_function_name, . - is_not_reload_function_name
.endif

// Always returns zero.
.ifndef FROM_C_gameStoryKnown
	.section .text.gameStoryKnown,"ax",@progbits
	.globl gameStoryKnown
	.type gameStoryKnown,@function
gameStoryKnown:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	lea rax, [rip + get_game_module_range]
	jmp inside_434d7
	lea rax, [rip + load_api_module_by_name]
	jmp inside_434d7
	lea rax, [rip + forward_to_host_query_270]
	jmp inside_434d7
	lea rax, [rip + count_loaded_mods]
	jmp inside_434d7
	lea rax, [rip + get_module_name_text]
	jmp inside_434d7
	lea rax, [rip + return_empty_text_first]
	jmp inside_434d7
	lea rax, [rip + refuse_mod_reload]
	jmp inside_434d7
	lea rax, [rip + ignore_reload_call]
	jmp inside_434d7
	lea rax, [rip + check_mod_info_header]
	jmp inside_434d7
	.size gameStoryKnown, . - gameStoryKnown
.endif

// Returns the loader and game version text.
.ifndef FROM_C_get_host_description_text
	.section .text.get_host_description_text,"ax",@progbits
	.globl get_host_description_text
	.type get_host_description_text,@function
get_host_description_text:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	lea rdi, [rip + aGoodloaderEboo]
	pop rbp
	jmp copy_text_to_buffer
	.size get_host_description_text, . - get_host_description_text
.endif

// Returns the path of the ViceHook log.
.ifndef FROM_C_get_log_file_path
	.section .text.get_log_file_path,"ax",@progbits
	.globl get_log_file_path
	.type get_log_file_path,@function
get_log_file_path:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	lea rdi, [rip + aCGoodloaderVic]
	pop rbp
	jmp copy_text_to_buffer
	.size get_log_file_path, . - get_log_file_path
.endif

// Returns the game edition and version text.
.ifndef FROM_C_get_game_edition_text
	.section .text.get_game_edition_text,"ax",@progbits
	.globl get_game_edition_text
	.type get_game_edition_text,@function
get_game_edition_text:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	lea rdi, [rip + aXboxSeries1021]
	pop rbp
	jmp copy_text_to_buffer
	.size get_game_edition_text, . - get_game_edition_text
.endif

// Returns a fixed number.
.ifndef FROM_C_get_fixed_build_number
	.section .text.get_fixed_build_number,"ax",@progbits
	.globl get_fixed_build_number
	.type get_fixed_build_number,@function
get_fixed_build_number:
	push rbp
	mov rbp, rsp
	mov eax, 1794606036
	pop rbp
	ret
	.size get_fixed_build_number, . - get_fixed_build_number
.endif

// Formats the loader version.
.ifndef FROM_C_get_loader_version_text
	.section .text.get_loader_version_text,"ax",@progbits
	.globl get_loader_version_text
	.type get_loader_version_text,@function
get_loader_version_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov ebx, esi
	mov r14, rdi
	call export_get_game_version
	mov r8d, eax
	shr r8d, 8
	mov r9d, 255
	and r8d, r9d
	and r9d, eax
	mov ecx, eax
	shr ecx, 16
	lea rdx, [rip + aUUUDevGoodload]
	lea r15, [rbp - 80]
	mov esi, 48
	mov rdi, r15
	xor eax, eax
	call measure_text_length_import
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_loader_version_text, . - get_loader_version_text
.endif

// Returns a fixed text about engine patterns.
.ifndef FROM_C_get_pattern_status_text
	.section .text.get_pattern_status_text,"ax",@progbits
	.globl get_pattern_status_text
	.type get_pattern_status_text,@function
get_pattern_status_text:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	lea rdi, [rip + a0Of0EnginePatt]
	pop rbp
	jmp copy_text_to_buffer
	.size get_pattern_status_text, . - get_pattern_status_text
.endif

// Returns the game base and also its size if wanted.
.ifndef FROM_C_get_game_module_range
	.section .text.get_game_module_range,"ax",@progbits
	.globl get_game_module_range
	.type get_game_module_range,@function
get_game_module_range:
	test rdi, rdi
	je get_game_image_base
	.size get_game_module_range, . - get_game_module_range
.endif

// Stores the game image size and returns its base.
.ifndef FROM_C_store_size_return_base
	.section .text.store_size_return_base,"ax",@progbits
	.globl store_size_return_base
	.type store_size_return_base,@function
store_size_return_base:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_game_image_size
	mov qword ptr [rbx], rax
	add rsp, 8
	pop rbx
	pop rbp
	jmp get_game_image_base
	.size store_size_return_base, . - store_size_return_base
.endif

// Loads a built-in module by name.
.ifndef FROM_C_load_api_module_by_name
	.section .text.load_api_module_by_name,"ax",@progbits
	.globl load_api_module_by_name
	.type load_api_module_by_name,@function
load_api_module_by_name:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp load_builtin_module_by_name
	.size load_api_module_by_name, . - load_api_module_by_name
.endif

// Copies the name of a loaded module and a status number.
.ifndef FROM_C_get_module_name_text
	.section .text.get_module_name_text,"ax",@progbits
	.globl get_module_name_text
	.type get_module_name_text,@function
get_module_name_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rcx
	mov ebx, edx
	mov r14, rsi
	call get_loaded_mod_by_index
	test r15, r15
	je .L6ba59
	xor ecx, ecx
	test rax, rax
	mov edx, 127
	cmovne edx, ecx
	mov dword ptr [r15], edx
.L6ba59:
	test rax, rax
	je .L6ba75
	mov rdi, qword ptr [rax]
	mov rsi, r14
	mov edx, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp copy_text_to_buffer
.L6ba75:
	lea rdi, [rip + data_15b0c2]
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	mov eax, 4294967295
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_module_name_text, . - get_module_name_text
.endif

// Returns an empty text.
.ifndef FROM_C_return_empty_text_first
	.section .text.return_empty_text_first,"ax",@progbits
	.globl return_empty_text_first
	.type return_empty_text_first,@function
return_empty_text_first:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + data_15b0c2]
	pop rbp
	jmp copy_text_to_buffer
	.size return_empty_text_first, . - return_empty_text_first
.endif

// Logs that reloading mods is not possible.
.ifndef FROM_C_refuse_mod_reload
	.section .text.refuse_mod_reload,"ax",@progbits
	.globl refuse_mod_reload
	.type refuse_mod_reload,@function
refuse_mod_reload:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aTheModAsksToRe]
	xor eax, eax
	pop rbp
	jmp write_log_line_cc1cc
	.size refuse_mod_reload, . - refuse_mod_reload
.endif

// Does nothing.
.ifndef FROM_C_ignore_reload_call
	.section .text.ignore_reload_call,"ax",@progbits
	.globl ignore_reload_call
	.type ignore_reload_call,@function
ignore_reload_call:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size ignore_reload_call, . - ignore_reload_call
.endif

// Checks size and version of a structure before using it.
.ifndef FROM_C_check_mod_info_header
	.section .text.check_mod_info_header,"ax",@progbits
	.globl check_mod_info_header
	.type check_mod_info_header,@function
check_mod_info_header:
	mov eax, 1
	test rdi, rdi
	.byte 0x74,0x2b
	cmp dword ptr [rdi], 32
	.byte 0x72,0x26
	cmp dword ptr [rdi + 4], 1
	.byte 0x75,0x20
	.size check_mod_info_header, . - check_mod_info_header
.endif

// Returns 3 if the structure names another game base.
.ifndef FROM_C_check_mod_info_base
	.section .text.check_mod_info_base,"ax",@progbits
	.globl check_mod_info_base
	.type check_mod_info_base,@function
check_mod_info_base:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 8]
	call get_game_image_base
	xor ecx, ecx
	cmp rbx, rax
	setne cl
	lea eax, [rcx + 2*rcx]
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_6baf5
inside_6baf5:
	ret
	.size check_mod_info_base, . - check_mod_info_base
.endif

// Returns zero.
.ifndef FROM_C_return_zero_first
	.section .text.return_zero_first,"ax",@progbits
	.globl return_zero_first
	.type return_zero_first,@function
return_zero_first:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	lea rax, [rip + return_zero_second]
	jmp inside_434d7
	lea rax, [rip + report_empty_count]
	jmp inside_434d7
	lea rax, [rip + hold_game_saves_start]
	jmp inside_434d7
	lea rax, [rip + open_refused_rpf_handle]
	jmp inside_434d7
	lea rax, [rip + get_rpf_handle_state]
	jmp inside_434d7
	lea rax, [rip + get_rpf_handle_error]
	jmp inside_434d7
	lea rax, [rip + get_rpf_refusal_text]
	jmp inside_434d7
	.size return_zero_first, . - return_zero_first
.endif

// Returns zero.
.ifndef FROM_C_return_zero_second
	.section .text.return_zero_second,"ax",@progbits
	.globl return_zero_second
	.type return_zero_second,@function
return_zero_second:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_second, . - return_zero_second
.endif

// Sets the output count to zero.
.ifndef FROM_C_report_empty_count
	.section .text.report_empty_count,"ax",@progbits
	.globl report_empty_count
	.type report_empty_count,@function
report_empty_count:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .L6bb69
	mov dword ptr [rsi], 0
.L6bb69:
	xor eax, eax
	pop rbp
	ret
	.size report_empty_count, . - report_empty_count
.endif

// Handles a reload request or reload key for a ViceHook plugin.
.ifndef FROM_C_request_plugin_reload
	.section .text.request_plugin_reload,"ax",@progbits
	.globl request_plugin_reload
	.type request_plugin_reload,@function
request_plugin_reload:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r14d, edx
	mov r15d, esi
	mov ebx, edi
	call ensure_vicehook_keys_loaded
	test r14d, r14d
	je .L869a4
	xor r14d, r14d
	test ebx, ebx
	je .L869ff
	cmp dword ptr [rip + vicehook_int_3865d4], ebx
	jne .L869ff
	mov dword ptr [rip + vicehook_int_3865d4], 0
	mov r14b, 1
	jmp .L869ff
.L869a4:
	mov eax, dword ptr [rip + vicehook_int_3865dc]
	cmp eax, ebx
	sete cl
	mov r12d, dword ptr [rip + vicehook_int_3865d8]
	cmp r12d, ebx
	sete dl
	xor r14d, r14d
	test ebx, ebx
	je .L869ff
	or cl, dl
	je .L869ff
	mov dword ptr [rip + vicehook_int_3865d4], ebx
	test r15b, r15b
	jne .L869e4
	cmp eax, ebx
	jne .L869e4
	lea rdi, [rip + aRequestpluginr]
	call find_script_api_function
	call rax
.L869e4:
	mov r14b, 1
	test r15b, r15b
	jne .L869ff
	cmp r12d, ebx
	jne .L869ff
	lea rdi, [rip + aTheKeyOfViceho]
	xor eax, eax
	call write_log_line_cc1cc
.L869ff:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size request_plugin_reload, . - request_plugin_reload
.endif

// Loads the ViceHook key settings once.
.ifndef FROM_C_ensure_vicehook_keys_loaded
	.section .text.ensure_vicehook_keys_loaded,"ax",@progbits
	.globl ensure_vicehook_keys_loaded
	.type ensure_vicehook_keys_loaded,@function
ensure_vicehook_keys_loaded:
	cmp byte ptr [rip + vicehook_byte_3865e0], 0
	jne inside_86bd6
	.size ensure_vicehook_keys_loaded, . - ensure_vicehook_keys_loaded
.endif

// Reads the reload and console keys from ViceHook.ini.
.ifndef FROM_C_load_vicehook_keys
	.section .text.load_vicehook_keys,"ax",@progbits
	.globl load_vicehook_keys
	.type load_vicehook_keys,@function
load_vicehook_keys:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea rbx, [rip + vicehook_pointer_1ec7f0]
	lea r13, [rip + aCGoodloaderVic_0]
	lea r12, [rip + aKeys]
	lea rcx, [rbp - 80]
	xor r14d, r14d
	xor r15d, r15d
.L86a4c:
	mov rdx, qword ptr [rbx + 8*r15]
	mov rdi, r13
	mov rsi, r12
	mov r8d, 32
	call read_ini_string
	test al, al
	je .L86baa
	mov r13b, byte ptr [rbp - 80]
	cmp r13b, 48
	jne .L86a93
	mov al, byte ptr [rbp - 79]
	and al, -33
	cmp al, 88
	jne .L86af8
	lea rdi, [rbp - 80]
	xor esi, esi
	mov edx, 16
	call import_thunk_libc_1a8
	mov ecx, 255
	jmp .L86abb
.L86a93:
	mov eax, r13d
	and al, -33
	cmp al, 70
	jne .L86af8
	cmp byte ptr [rbp - 79], 0
	je .L86af8
	lea rdi, [rbp - 79]
	xor esi, esi
	mov edx, 10
	call import_thunk_libc_1a8
	add rax, 111
	mov ecx, 136
.L86abb:
	xor r13d, r13d
	test rax, rax
	jle .L86b91
	cmp rax, rcx
	jge .L86b91
	lea ecx, [rax - 8]
	cmp ecx, 246
	ja .L86b91
	lea ecx, [rax - 219]
	cmp ecx, -24
	mov ecx, 0
	cmovae eax, ecx
	mov r13d, eax
	jmp .L86b91
.L86af8:
	lea r12, [rbp - 80]
	mov rdi, r12
	lea rsi, [rip + a0]
	call strstr
	test eax, eax
	je .L86b77
	mov rdi, r12
	lea rsi, [rip + aInsert]
	call strstr
	test eax, eax
	je .L86b7c
	mov rdi, r12
	lea rsi, [rip + aHome]
	call strstr
	test eax, eax
	je .L86b7c
	mov r13d, 8
	lea r12, [rbp - 112]
.L86b3f:
	lea eax, [r13 - 219]
	cmp eax, -25
	ja .L86b6b
	mov edi, r13d
	mov rsi, r12
	mov edx, 24
	call format_key_name
	mov rdi, r12
	lea rsi, [rbp - 80]
	call strstr
	test eax, eax
	je .L86b91
.L86b6b:
	inc r13d
	cmp r13d, 255
	jne .L86b3f
.L86b77:
	xor r13d, r13d
	jmp .L86b91
.L86b7c:
	and r13b, -33
	xor eax, eax
	cmp r13b, 73
	sete al
	lea r13d, [rax + 8*rax]
	add r13d, 36
.L86b91:
	lea rax, [rip + vicehook_int_3865d8]
	mov dword ptr [rax + 4*r15], r13d
	lea r13, [rip + aCGoodloaderVic_0]
	lea r12, [rip + aKeys]
.L86baa:
	or r14b, byte ptr [rip + vicehook_byte_3865e0]
	mov r15d, 1
	test r14b, 1
	mov r14b, 1
	lea rcx, [rbp - 80]
	je .L86a4c
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_86bd6
inside_86bd6:
	mov byte ptr [rip + vicehook_byte_3865e0], 1
	ret
	.size load_vicehook_keys, . - load_vicehook_keys
.endif

// Per frame work for ViceHook: timing of mods and update checks.
.ifndef FROM_C_update_vicehook_frame
	.section .text.update_vicehook_frame,"ax",@progbits
	.globl update_vicehook_frame
	.type update_vicehook_frame,@function
update_vicehook_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	cmp byte ptr [rip + vicehook_byte_386d30], 0
	jne .L86c48
	lea rdi, [rip + aCGoodloaderVic_0]
	lea rsi, [rip + aD_1]
	lea rdx, [rip + vicehook_data_1a05fe]
	lea rcx, [rbp - 80]
	mov r8d, 8
	call read_ini_string
	test al, al
	je .L86c48
	cmp word ptr [rbp - 80], 49
	jne .L86c48
	cmp byte ptr [rip + vicehook_byte_386d10], 0
	jne .L86c41
	lea rdi, [rip + aPerfOnTheTimeE]
	xor eax, eax
	call write_log_line_cc1cc
.L86c41:
	mov byte ptr [rip + vicehook_byte_386d10], 1
.L86c48:
	mov byte ptr [rip + vicehook_byte_386d30], 1
	rdtsc
	mov rbx, rdx
	mov r14, rax
	call get_crash_time_stamp
	mov r15, rax
	mov r13d, dword ptr [rip + int_203d50]
	cmp r13d, 32
	mov r12d, 32
	cmovb r12d, r13d
	mov rcx, rax
	sub rcx, qword ptr [rip + vicehook_long_386d38]
	lea rax, [rip + data_2a3260]
	cmp rcx, 500001
	jb .L86cd6
	lea rcx, [rip + vicehook_data_386618]
	xor edx, edx
	xorpd xmm0, xmm0
.L86c9b:
	mov rsi, qword ptr [rdx + rax]
	mov qword ptr [rcx - 8], rsi
	movupd xmmword ptr [rcx], xmm0
	movupd xmmword ptr [rcx + 16], xmm0
	add rdx, 8
	add rcx, 56
	cmp rdx, 256
	jne .L86c9b
	mov qword ptr [rip + vicehook_long_386d40], 0
	xor ecx, ecx
	mov dword ptr [rip + vicehook_int_386d48], ecx
	mov dword ptr [rip + vicehook_int_386d4c], ecx
.L86cd6:
	mov qword ptr [rip + vicehook_long_386d38], r15
	test r13d, r13d
	je .L86d28
	mov ecx, r12d
	shl rcx, 3
	lea rdx, [rip + vicehook_data_386630]
	xor esi, esi
.L86cf2:
	mov r8, qword ptr [rsi + rax]
	mov rdi, r8
	sub rdi, qword ptr [rdx - 32]
	mov qword ptr [rdx - 32], r8
	add qword ptr [rdx - 24], rdi
	add qword ptr [rdx - 8], rdi
	cmp rdi, qword ptr [rdx - 16]
	jbe .L86d13
	mov qword ptr [rdx - 16], rdi
.L86d13:
	cmp rdi, qword ptr [rdx]
	jbe .L86d1b
	mov qword ptr [rdx], rdi
.L86d1b:
	add rsi, 8
	add rdx, 56
	cmp rcx, rsi
	jne .L86cf2
.L86d28:
	inc dword ptr [rip + vicehook_int_386d4c]
	inc dword ptr [rip + vicehook_int_386d48]
	mov rax, qword ptr [rip + vicehook_long_386d40]
	mov rcx, r15
	sub rcx, rax
	test rax, rax
	je .L86d53
	cmp rcx, 1000000
	jb .L87329
.L86d53:
	shl rbx, 32
	or r14, rbx
	test rax, rax
	je .L86daf
	mov rdx, r14
	sub rdx, qword ptr [rip + vicehook_long_386d50]
	movq xmm0, rdx
	movdqa xmm1, xmmword ptr [rip + block_16b380]
	punpckldq xmm0, xmm1
	movapd xmm2, xmmword ptr [rip + block_16b100]
	subpd xmm0, xmm2
	haddpd xmm0, xmm0
	movq xmm3, rcx
	punpckldq xmm3, xmm1
	subpd xmm3, xmm2
	haddpd xmm3, xmm3
	mulsd xmm0, qword ptr [rip + long_16d310]
	divsd xmm0, xmm3
	movsd qword ptr [rip + vicehook_long_386d58], xmm0
.L86daf:
	test r13d, r13d
	mov qword ptr [rbp - 64], r15
	mov qword ptr [rbp - 72], r14
	mov dword ptr [rbp - 48], r12d
	mov dword ptr [rbp - 52], r13d
	je .L86f61
	mov r15d, r12d
	lea r13, [rip + vicehook_data_386618]
	lea rbx, [rip + data_203ea0]
	movsd xmm0, qword ptr [rip + vicehook_long_386d58]
	xor ecx, ecx
	xorpd xmm4, xmm4
	movapd xmm5, xmmword ptr [rip + block_16b380]
	movapd xmm6, xmmword ptr [rip + block_16b100]
	movss xmm7, dword ptr [rip + int_16c888]
	lea rdx, [rip + vicehook_data_386610]
	xor r12d, r12d
.L86e09:
	ucomisd xmm0, xmm4
	jbe .L86e5b
	movsd xmm1, qword ptr [r13 + 8]
	unpcklps xmm1, xmm5
	subpd xmm1, xmm6
	haddpd xmm1, xmm1
	divsd xmm1, xmm0
	cvtsd2ss xmm1, xmm1
	mov eax, dword ptr [rip + vicehook_int_386d4c]
	test eax, eax
	je .L86e70
	movsd xmm2, qword ptr [r13]
	unpcklps xmm2, xmm5
	subpd xmm2, xmm6
	haddpd xmm2, xmm2
	divsd xmm2, xmm0
	mov eax, eax
	xorps xmm3, xmm3
	cvtsi2sd xmm3, rax
	divsd xmm2, xmm3
	cvtsd2ss xmm2, xmm2
	jmp .L86e74
.L86e5b:
	imul rax, r12, 56
	add rax, rdx
	add rax, 8
	pxor xmm1, xmm1
	xorpd xmm2, xmm2
	jmp .L86e77
.L86e70:
	xorpd xmm2, xmm2
.L86e74:
	mov rax, r13
.L86e77:
	movss dword ptr [r13 + 32], xmm2
	movdqa xmm3, xmm1
	maxss xmm3, dword ptr [r13 + 40]
	movss dword ptr [r13 + 36], xmm3
	movd dword ptr [r13 + 40], xmm1
	mov qword ptr [r13 + 8], rcx
	mov qword ptr [rax], rcx
	ucomiss xmm2, xmm7
	jbe .L86f37
	cmp byte ptr [r13 + 44], 0
	jne .L86f37
	mov byte ptr [r13 + 44], 1
	cvttss2si rcx, xmm2
	mulss xmm2, dword ptr [rip + int_16c9f0]
	cvttss2si r8, xmm2
	mov eax, r8d
	imul rax, rax, 1374389535
	shr rax, 37
	imul eax, eax, 100
	sub r8d, eax
	mov esi, 16
	lea rdi, [rbp - 304]
	mov r14, rdx
	lea rdx, [rip + aU02u]
	xor eax, eax
	call measure_text_length_import
	lea rdi, [rip + aSTakesSMsOfEve]
	mov rsi, rbx
	lea rdx, [rbp - 304]
	xor eax, eax
	call write_log_line_cc1cc
	mov rdx, r14
	xor ecx, ecx
	movss xmm7, dword ptr [rip + int_16c888]
	movapd xmm6, xmmword ptr [rip + block_16b100]
	movapd xmm5, xmmword ptr [rip + block_16b380]
	xorpd xmm4, xmm4
	movsd xmm0, qword ptr [rip + vicehook_long_386d58]
.L86f37:
	inc r12
	add r13, 56
	add rbx, 192
	dec r15
	jne .L86e09
	mov rax, qword ptr [rip + vicehook_long_386d40]
	mov r14, qword ptr [rbp - 72]
	mov r15, qword ptr [rbp - 64]
	mov r13d, dword ptr [rbp - 52]
.L86f61:
	test rax, rax
	je .L8712b
	call get_game_tick_time
	sub eax, dword ptr [rip + vicehook_int_386d60]
	cmp eax, 10000
	jb .L87311
	mov rcx, qword ptr [rip + vicehook_long_386d40]
	test rcx, rcx
	setne al
	test r13d, r13d
	je .L8712d
	cmp byte ptr [rip + vicehook_byte_386d10], 0
	je .L8712d
	test rcx, rcx
	je .L8712d
	mov r12d, dword ptr [rbp - 48]
	mov cl, 1
	mov ebx, 1
	lea r13, [rip + vicehook_data_386630]
	lea r15, [rip + data_203ea0]
.L86fc5:
	mov rdx, qword ptr [r13 - 8]
	test rdx, rdx
	je .L87108
	mov eax, dword ptr [rip + vicehook_int_386d48]
	pxor xmm1, xmm1
	test eax, eax
	je .L87021
	movsd xmm0, qword ptr [rip + vicehook_long_386d58]
	ucomisd xmm0, qword ptr [rip + long_16d148]
	jbe .L87021
	movq xmm1, rdx
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x62,0x0d,0x81,0x43,0x0e,0x00
.else
	.byte 0x66,0x0f,0x62,0x0d,0x22,0x44,0x0e,0x00
.endif
	subpd xmm1, xmmword ptr [rip + block_16b100]
	haddpd xmm1, xmm1
	mov eax, eax
	xorps xmm2, xmm2
	cvtsi2sd xmm2, rax
	divsd xmm1, xmm0
	divsd xmm1, xmm2
	cvtsd2ss xmm1, xmm1
.L87021:
	cvttss2si rcx, xmm1
	mulss xmm1, dword ptr [rip + int_16c9f0]
	cvttss2si r8, xmm1
	mov eax, r8d
	imul rax, rax, 1374389535
	shr rax, 37
	imul eax, eax, 100
	sub r8d, eax
	mov esi, 16
	lea rdi, [rbp - 304]
	lea rdx, [rip + aU02u]
	xor eax, eax
	call measure_text_length_import
	movsd xmm0, qword ptr [rip + vicehook_long_386d58]
	ucomisd xmm0, qword ptr [rip + long_16d148]
	movsd xmm1, qword ptr [r13]
.if GAME_VERSION == 1002
	.byte 0x0f,0x14,0x0d,0x02,0x43,0x0e,0x00
.else
	.byte 0x0f,0x14,0x0d,0xa3,0x43,0x0e,0x00
.endif
	subpd xmm1, xmmword ptr [rip + block_16b100]
	ja .L8708e
	xorpd xmm0, xmm0
	jmp .L8709d
.L8708e:
	haddpd xmm1, xmm1
	divsd xmm1, xmm0
	xorps xmm0, xmm0
	cvtsd2ss xmm0, xmm1
.L8709d:
	cvttss2si rcx, xmm0
	mulss xmm0, dword ptr [rip + int_16c9f0]
	cvttss2si r8, xmm0
	mov eax, r8d
	imul rax, rax, 1374389535
	shr rax, 37
	imul eax, eax, 100
	sub r8d, eax
	mov esi, 16
	lea r14, [rbp - 416]
	mov rdi, r14
	lea rdx, [rip + aU02u]
	xor eax, eax
	call measure_text_length_import
	mov r8d, dword ptr [rip + vicehook_int_386d48]
	lea rdi, [rip + aPerfSSMsAFrame]
	mov rsi, r15
	lea rdx, [rbp - 304]
	mov rcx, r14
	xor eax, eax
	call write_log_line_cc1cc
	mov cl, byte ptr [rip + vicehook_byte_386d10]
.L87108:
	mov al, 1
	test cl, cl
	je .L8712d
	lea rdx, [rbx + 1]
	add r13, 56
	add r15, 192
	cmp rbx, r12
	mov rbx, rdx
	jb .L86fc5
	jmp .L8712d
.L8712b:
	xor eax, eax
.L8712d:
	mov edx, dword ptr [rip + vicehook_int_386d48]
	movsd xmm0, qword ptr [rip + vicehook_long_386d58]
	mov ecx, edx
	cmp dword ptr [rbp - 52], 0
	je .L871cf
	pxor xmm1, xmm1
	ucomisd xmm0, xmm1
	seta dil
	test edx, edx
	setne sil
	xorps xmm1, xmm1
	cvtsi2sd xmm1, rcx
	and sil, dil
	mov edi, dword ptr [rbp - 48]
	lea r8, [rip + vicehook_data_386628]
	xor r9d, r9d
	movapd xmm2, xmmword ptr [rip + block_16b380]
	movapd xmm3, xmmword ptr [rip + block_16b100]
	movss xmm4, dword ptr [rip + int_16c578]
	lea r10, [rip + long_203d40]
.L87190:
	xorpd xmm5, xmm5
	test sil, sil
	je .L871b5
	movsd xmm5, qword ptr [r8]
	unpcklps xmm5, xmm2
	subpd xmm5, xmm3
	haddpd xmm5, xmm5
	divsd xmm5, xmm0
	divsd xmm5, xmm1
	cvtsd2ss xmm5, xmm5
.L871b5:
	mulss xmm5, xmm4
	cvttss2si r11, xmm5
	mov dword ptr [r10 + 4*r9 + 48], r11d
	inc r9
	add r8, 56
	cmp rdi, r9
	jne .L87190
.L871cf:
	mov rsi, qword ptr [rip + long_2056d0]
	mov rdi, qword ptr [rip + vicehook_long_386d68]
	pxor xmm1, xmm1
	ucomisd xmm0, xmm1
	seta r8b
	mov qword ptr [rip + vicehook_long_386d68], rsi
	test edx, edx
	setne dl
	and dl, r8b
	je .L87239
	sub rsi, rdi
	movq xmm2, rsi
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x62,0x15,0x76,0x41,0x0e,0x00
.else
	.byte 0x66,0x0f,0x62,0x15,0x17,0x42,0x0e,0x00
.endif
	subpd xmm2, xmmword ptr [rip + block_16b100]
	haddpd xmm2, xmm2
	xorps xmm1, xmm1
	cvtsi2sd xmm1, rcx
	divsd xmm2, xmm0
	divsd xmm2, xmm1
	cvtsd2ss xmm2, xmm2
	mulss xmm2, dword ptr [rip + int_16c578]
	cvttss2si rcx, xmm2
	jmp .L87243
.L87239:
	xorps xmm1, xmm1
	cvtsi2sd xmm1, rcx
	xor ecx, ecx
.L87243:
	mov dword ptr [rip + vicehook_int_203df0], ecx
	lea rcx, [rip + vicehook_data_203df4]
	xor esi, esi
	lea rdi, [rip + long_299940]
	lea r8, [rip + vicehook_data_386d70]
	movdqa xmm2, xmmword ptr [rip + block_16b380]
	movapd xmm3, xmmword ptr [rip + block_16b100]
	movss xmm4, dword ptr [rip + int_16c578]
	mov r15, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 72]
.L87280:
	mov r9, qword ptr [rsi + rdi]
	mov r10, qword ptr [rsi + r8]
	mov qword ptr [rsi + r8], r9
	mov r11d, 0
	test dl, dl
	je .L872bf
	sub r9, r10
	movq xmm5, r9
	punpckldq xmm5, xmm2
	subpd xmm5, xmm3
	haddpd xmm5, xmm5
	divsd xmm5, xmm0
	divsd xmm5, xmm1
	cvtsd2ss xmm5, xmm5
	mulss xmm5, xmm4
	cvttss2si r11, xmm5
.L872bf:
	mov dword ptr [rcx], r11d
	add rsi, 8
	add rcx, 4
	cmp rsi, 24
	jne .L87280
	test al, al
	je .L872db
	lock
	inc dword ptr [rip + vicehook_int_203d5c]
.L872db:
	mov eax, 24
	lea rcx, [rip + vicehook_data_386610]
	xorpd xmm0, xmm0
.L872eb:
	movupd xmmword ptr [rax + rcx], xmm0
	add rax, 56
	cmp rax, 1816
	jne .L872eb
	mov dword ptr [rip + vicehook_int_386d48], 0
	call get_game_tick_time
	mov dword ptr [rip + vicehook_int_386d60], eax
.L87311:
	mov dword ptr [rip + vicehook_int_386d4c], 0
	mov qword ptr [rip + vicehook_long_386d40], r15
	mov qword ptr [rip + vicehook_long_386d50], r14
.L87329:
	cmp byte ptr [rip + vicehook_byte_386d8c], 0
	je .L874a6
.L87336:
	mov eax, dword ptr [rip + vicehook_int_386d24]
	test eax, eax
	jne .L8735d
	call get_game_tick_time
	sub eax, dword ptr [rip + vicehook_int_386d88]
	cmp eax, 15000
	jb .L87357
	call should_start_update_check
.L87357:
	mov eax, dword ptr [rip + vicehook_int_386d24]
.L8735d:
	cmp eax, 1
	jne .L87494
	call get_game_tick_time
	sub eax, dword ptr [rip + vicehook_int_386d28]
	cmp eax, 1000
	jb .L87494
	mov dword ptr [rip + vicehook_int_386d24], 2
	lea rdi, [rip + aGethookversion]
	call find_script_api_function
	call rax
	mov r8d, eax
	shr r8d, 8
	mov r9d, 255
	and r8d, r9d
	and r9d, eax
	mov ecx, eax
	shr ecx, 16
	lea rdx, [rip + aUUU]
	xor r15d, r15d
	lea r14, [rbp - 144]
	mov esi, 24
	mov rdi, r14
	xor eax, eax
	call measure_text_length_import
	lea r12, [rbp - 56]
	mov dword ptr [r12], 1
	lea rdi, [rip + aUpdateCheckNoA]
	lea rsi, [rip + aVicehook]
	xor eax, eax
	call write_log_line_cc1cc
	lea rax, [rbp - 416]
	lea rbx, [rbp - 120]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], r14
	lea rax, [rbp - 304]
	mov qword ptr [rbx + 16], rax
	lea rax, [rbp - 41]
	mov qword ptr [rbx + 24], rax
	mov qword ptr [rbx + 32], r12
.L87416:
	call get_file_slot_table
	cmp byte ptr [rax + r15], 0
	je .L87438
	cmp dword ptr [rax + r15 + 116], 0
	jne .L87438
	add rax, r15
	mov rdi, rbx
	mov rsi, rax
	call report_unanswered_update_check
.L87438:
	add r15, 136
	cmp r15, 34816
	jne .L87416
	call get_package_file_count
	test eax, eax
	jle .L8748b
	xor ebx, ebx
	lea r14, [rbp - 120]
.L87457:
	mov edi, ebx
	call get_package_record
	test byte ptr [rax + 32], 2
	jne .L87480
	mov edi, ebx
	call get_package_file_name
	mov r15, rax
	mov edi, ebx
	call get_package_record
	mov rdi, r14
	mov rsi, r15
	call report_unanswered_update_check
.L87480:
	inc ebx
	call get_package_file_count
	cmp ebx, eax
	jl .L87457
.L8748b:
	mov eax, dword ptr [rbp - 56]
	add dword ptr [rip + vicehook_int_386d2c], eax
.L87494:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L874a6:
	call get_game_tick_time
	mov dword ptr [rip + vicehook_int_386d88], eax
	mov byte ptr [rip + vicehook_byte_386d8c], 1
	jmp .L87336
	.size update_vicehook_frame, . - update_vicehook_frame
.endif

// Returns the configured reload or console key.
.ifndef FROM_C_get_vicehook_key
	.section .text.get_vicehook_key,"ax",@progbits
	.globl get_vicehook_key
	.type get_vicehook_key,@function
get_vicehook_key:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call ensure_vicehook_keys_loaded
	mov eax, ebx
	lea rcx, [rip + vicehook_int_3865d8]
	mov eax, dword ptr [rcx + 4*rax]
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_8765f
inside_8765f:
	ret
	.size get_vicehook_key, . - get_vicehook_key
.endif

// Changes a ViceHook key and saves it to the INI.
.ifndef FROM_C_set_vicehook_key
	.section .text.set_vicehook_key,"ax",@progbits
	.globl set_vicehook_key
	.type set_vicehook_key,@function
set_vicehook_key:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14d, esi
	mov ebx, edi
	call ensure_vicehook_keys_loaded
	call is_on_script_thread
	mov ecx, eax
	xor eax, eax
	cmp ebx, 1
	ja .L87761
	test cl, cl
	je .L87761
	test r14d, r14d
	je .L876ef
	lea ecx, [r14 - 8]
	cmp ecx, 246
	ja .L87761
	lea ecx, [r14 - 219]
	cmp ecx, -25
	ja .L87761
	mov ecx, 1
	sub ecx, ebx
	lea rdx, [rip + vicehook_int_3865d8]
	cmp dword ptr [rdx + 4*rcx], r14d
	je .L87761
	lea rdi, [rbp - 24]
	mov qword ptr [rdi], 1701736302
	lea rdx, [rip + a0x02x]
	mov esi, 8
	mov ecx, r14d
	xor eax, eax
	call measure_text_length_import
	jmp .L876f7
.L876ef:
	mov qword ptr [rbp - 24], 1701736302
.L876f7:
	mov eax, ebx
	lea rcx, [rip + vicehook_int_3865d8]
	mov dword ptr [rcx + 4*rax], r14d
	lea rcx, [rip + vicehook_pointer_1ec7f0]
	mov rsi, qword ptr [rcx + 8*rax]
	lea rdi, [rip + aKeys]
	lea r14, [rbp - 24]
	mov rdx, r14
	call write_vicehook_ini_value
	cmp ebx, 1
	lea rcx, [rip + aReloadKey]
	lea rsi, [rip + aConsoleKey]
	cmove rsi, rcx
	lea rdx, [rip + data_15b0c2]
	lea rcx, [rip + aVicehookIniCou]
	test al, al
	cmovne rcx, rdx
	lea rdi, [rip + aSSS_0]
	mov rdx, r14
	xor eax, eax
	call write_log_line_cc1cc
	mov eax, 1
.L87761:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_vicehook_key, . - set_vicehook_key
.endif

// Returns the average and peak frame time measured for a mod.
.ifndef FROM_C_get_mod_frame_time
	.section .text.get_mod_frame_time,"ax",@progbits
	.globl get_mod_frame_time
	.type get_mod_frame_time,@function
get_mod_frame_time:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call get_loaded_mod_by_index
	movss xmm0, dword ptr [rip + int_16c684]
	test rax, rax
	je .L8789e
	mov rdi, qword ptr [rax + 16]
	call find_current_caller_mod
	movss xmm0, dword ptr [rip + int_16c684]
	test eax, eax
	je .L8789e
	dec eax
	test rbx, rbx
	je .L8788d
	imul rcx, rax, 56
	lea rdx, [rip + vicehook_data_386610]
	movss xmm0, dword ptr [rcx + rdx + 44]
	movss dword ptr [rbx], xmm0
.L8788d:
	imul rax, rax, 56
	lea rcx, [rip + vicehook_data_386610]
	movss xmm0, dword ptr [rax + rcx + 40]
.L8789e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_mod_frame_time, . - get_mod_frame_time
.endif

// Turns the per mod performance logging on or off.
.ifndef FROM_C_set_perf_logging
	.section .text.set_perf_logging,"ax",@progbits
	.globl set_perf_logging
	.type set_perf_logging,@function
set_perf_logging:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test edi, edi
	setne bl
	cmp byte ptr [rip + vicehook_byte_386d10], bl
	je .L878d3
	test edi, edi
	lea rax, [rip + aPerfOnTheTimeE]
	lea rdi, [rip + aPerfOff]
	cmovne rdi, rax
	xor eax, eax
	call write_log_line_cc1cc
.L878d3:
	mov byte ptr [rip + vicehook_byte_386d10], bl
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_perf_logging, . - set_perf_logging
.endif

// Writes a zip with a system report and logs for support.
.ifndef FROM_C_create_support_bundle
	.section .text.create_support_bundle,"ax",@progbits
	.globl create_support_bundle
	.type create_support_bundle,@function
create_support_bundle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 72], rdi
	movaps xmm0, xmmword ptr [rip + vicehook_block_1a06c0]
	movaps xmmword ptr [rbp - 176], xmm0
	movabs rax, 12794408796713077
	mov qword ptr [rbp - 161], rax
	cmp byte ptr [rip + vicehook_byte_386d20], 1
	jne .L88140
	mov rax, qword ptr [rip + vicehook_long_386d18]
.L8792e:
	xorps xmm6, xmm6
	lea rsi, [rbp - 64]
	movaps xmmword ptr [rsi], xmm6
	mov rcx, rsi
	call rax
	movzx ecx, word ptr [rsi]
	mov eax, ecx
	shl eax, 25
	add eax, 2281701376
	movzx r8d, word ptr [rsi + 2]
	mov edx, r8d
	shl edx, 21
	movzx r9d, word ptr [rsi + 6]
	mov edi, r9d
	shl edi, 16
	or edi, edx
	or edi, eax
	movzx eax, word ptr [rsi + 8]
	mov r10d, eax
	shl r10d, 11
	movzx edx, word ptr [rsi + 10]
	mov r11d, edx
	shl r11d, 5
	or r11d, r10d
	movzx esi, word ptr [rsi + 12]
	mov r10d, esi
	shr r10d
	or r10d, r11d
	or r10d, edi
	mov dword ptr [rbp - 280], r10d
	movups xmmword ptr [rbp - 276], xmm6
	movups xmmword ptr [rbp - 264], xmm6
	mov dil, 1
	mov byte ptr [rbp - 248], dil
	movups xmmword ptr [rbp - 240], xmm6
	xor r13d, r13d
	mov qword ptr [rbp - 224], r13
	mov byte ptr [rbp - 216], dil
	lea r15, [rbp - 208]
	mov qword ptr [r15 + 16], r13
	movaps xmmword ptr [r15], xmm6
	mov byte ptr [r15 + 24], dil
	mov qword ptr [rbp - 128], r13
	movaps xmmword ptr [rbp - 144], xmm6
	mov byte ptr [rbp - 120], dil
	mov qword ptr [rbp - 96], r13
	movaps xmmword ptr [rbp - 112], xmm6
	mov byte ptr [rbp - 88], dil
	mov dword ptr [rsp + 16], esi
	mov dword ptr [rsp + 8], edx
	mov dword ptr [rsp], eax
	lea rdx, [rip + aVicehookSuppor]
	lea rbx, [rbp - 1056]
	mov esi, 512
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov ecx, 511
	cmp eax, ecx
	mov edx, 511
	cmovb edx, eax
	test eax, eax
	cmovs edx, r13d
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	lea rdi, [rip + aGethookbuild]
	call find_script_api_function
	lea r14, [rbp - 544]
	mov rcx, r14
	mov edx, 256
	call rax
	lea rbx, [rip + aSS_3]
	lea rcx, [rip + aVicehook]
	lea r12, [rbp - 1056]
	mov esi, 512
	mov rdi, r12
	mov rdx, rbx
	mov r8, r14
	xor eax, eax
	call measure_text_length_import
	mov ecx, 511
	cmp eax, ecx
	mov edx, 511
	cmovb edx, eax
	test eax, eax
	cmovs edx, r13d
	mov rdi, r15
	mov rsi, r12
	call append_to_zip_buffer
	lea rdi, [rip + aGetgamebuildna]
	call find_script_api_function
	mov rcx, r14
	mov edx, 256
	call rax
	lea rcx, [rip + aGame]
	mov esi, 512
	mov rdi, r12
	mov rdx, rbx
	mov r8, r14
	xor eax, eax
	call measure_text_length_import
	mov ecx, 511
	cmp eax, ecx
	mov edx, 511
	cmovb edx, eax
	test eax, eax
	cmovs edx, r13d
	mov rdi, r15
	mov rsi, r12
	call append_to_zip_buffer
	lea rdi, [rip + aGetlayername]
	call find_script_api_function
	lea r12, [rbp - 544]
	mov rcx, r12
	mov edx, 256
	call rax
	lea rcx, [rip + aLayer]
	lea r14, [rbp - 1056]
	mov esi, 512
	mov rdi, r14
	mov rdx, rbx
	mov r8, r12
	xor eax, eax
	call measure_text_length_import
	mov r12d, 511
	cmp eax, r12d
	mov edx, 511
	cmovb edx, eax
	test eax, eax
	cmovs edx, r13d
	mov rdi, r15
	mov rsi, r14
	call append_to_zip_buffer
	call forward_to_host_query_270
	lea rdx, [rip + aNativesBoundDP]
	lea rbx, [rbp - 1056]
	mov esi, 512
	mov rdi, rbx
	mov ecx, eax
	xor eax, eax
	call measure_text_length_import
	cmp eax, r12d
	mov edx, 511
	cmovb edx, eax
	test eax, eax
	cmovs edx, r13d
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	cmp dword ptr [rip + int_203d50], 0
	je .L87cc5
	lea r12, [rip + vicehook_data_386638]
	lea rbx, [rip + vicehook_data_203f04]
	xor r14d, r14d
.L87bb3:
	mov eax, dword ptr [rbx - 4]
	cmp eax, 2
	lea r15, [rip + aStarting]
	lea rcx, [rip + aFailed]
	cmove r15, rcx
	cmp eax, 1
	lea rax, [rip + aLoaded_0]
	cmove r15, rax
	cmp byte ptr [rbx], 0
	lea r13, [rip + text_168893]
	lea rax, [rip + data_15b0c2]
	cmove r13, rax
	lea rax, [rbx - 100]
	mov qword ptr [rbp - 152], rax
	movss xmm0, dword ptr [r12]
	cvttss2si rcx, xmm0
	mulss xmm0, dword ptr [rip + int_16c9f0]
	cvttss2si r8, xmm0
	mov eax, r8d
	imul rax, rax, 1374389535
	shr rax, 37
	imul eax, eax, 100
	sub r8d, eax
	mov esi, 16
	lea rdi, [rbp - 544]
	lea rdx, [rip + aU02u]
	xor eax, eax
	call measure_text_length_import
	lea rax, [rbp - 544]
	mov qword ptr [rsp + 8], rax
	mov qword ptr [rsp], rbx
	mov esi, 512
	lea rdi, [rbp - 1056]
	lea rdx, [rip + aSSSSSMsAFrame]
	mov rcx, qword ptr [rbp - 152]
	mov r8, r15
	mov r9, r13
	xor eax, eax
	call measure_text_length_import
	mov ecx, 511
	cmp eax, ecx
	mov edx, 511
	cmovb edx, eax
	test eax, eax
	mov eax, 0
	cmovs edx, eax
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 1056]
	call append_to_zip_buffer
	cmp r14, 30
	ja .L87cc5
	inc r14
	mov eax, dword ptr [rip + int_203d50]
	add r12, 56
	add rbx, 192
	cmp r14, rax
	jb .L87bb3
.L87cc5:
	mov r14, qword ptr [rip + inside_98]
	xor r12d, r12d
	mov rax, r14
	sub rax, 32768
	cmovae r12, rax
	cmp r12, r14
	jae .L87d15
	mov r12d, 32768
	cmp r14, r12
	cmovb r12, r14
	neg r12
	lea rax, [rip + data_1fbd40]
.L87cf8:
	lea ecx, [r14 + r12]
	and ecx, 32767
	cmp byte ptr [rcx + rax], 1
	je .L87d12
	inc r12
	jne .L87cf8
	jmp .L87dd4
.L87d12:
	add r12, r14
.L87d15:
	cmp r12, r14
	jae .L87dd4
	xor ebx, ebx
	lea r13, [rip + data_1fbd40]
	lea r15, [rbp - 112]
.L87d2b:
	mov eax, r12d
	and eax, 32767
	mov cl, byte ptr [rax + r13]
	mov byte ptr [rbp - 1056], cl
	mov eax, 0
	cmp cl, 1
	je .L87dc6
	cmp ebx, 1
	jg .L87d58
	xor eax, eax
	cmp cl, 32
	sete al
	add ebx, eax
	jmp .L87dc4
.L87d58:
	xor edx, edx
	cmp cl, 2
	jne .L87d88
	cmp ebx, 3
	sete dl
	lea rsi, [rip + data_15b0c2]
	lea rax, [rip + vicehook_text_162b6d]
	cmove rsi, rax
	add edx, edx
	mov rdi, r15
	call append_to_zip_buffer
	mov eax, 4
	jmp .L87dc6
.L87d88:
	cmp ebx, 2
	lea rsi, [rip + data_15b0c2]
	lea rax, [rip + text_15d2fa]
	cmove rsi, rax
	mov eax, 3
	cmove ebx, eax
	sete dl
	mov rdi, r15
	call append_to_zip_buffer
	mov edx, 1
	mov rdi, r15
	lea rsi, [rbp - 1056]
	call append_to_zip_buffer
.L87dc4:
	mov eax, ebx
.L87dc6:
	inc r12
	mov ebx, eax
	cmp r14, r12
	jne .L87d2b
.L87dd4:
	mov rdx, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 200]
	lea rsi, [rip + aInfoTxt]
	lea r15, [rbp - 280]
	mov rdi, r15
	call add_zip_entry
	mov rdx, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 104]
	lea rsi, [rip + aVicehookLog]
	mov rdi, r15
	call add_zip_entry
	xorps xmm0, xmm0
	lea rbx, [rbp - 544]
	movaps xmmword ptr [rbx + 80], xmm0
	movaps xmmword ptr [rbx + 64], xmm0
	movaps xmmword ptr [rbx + 48], xmm0
	movaps xmmword ptr [rbx + 32], xmm0
	movaps xmmword ptr [rbx + 16], xmm0
	movaps xmmword ptr [rbx], xmm0
	xor r13d, r13d
	lea r14, [rbp - 176]
.L87e3a:
	call get_file_slot_table
	cmp byte ptr [rax + r13], 0
	je .L87e73
	mov r12, rax
	cmp dword ptr [rax + r13 + 116], 0
	jne .L87e73
	add r12, r13
	mov edx, 22
	mov rdi, r12
	mov rsi, r14
	call strncmp
	test eax, eax
	jne .L87e73
	mov rdi, rbx
	mov rsi, r12
	call copy_string_bounded_import
.L87e73:
	add r13, 136
	cmp r13, 34816
	jne .L87e3a
	call get_package_file_count
	test eax, eax
	jle .L87ee4
	xor ebx, ebx
	lea r14, [rbp - 176]
	lea r12, [rbp - 544]
.L87e9c:
	mov edi, ebx
	call get_package_record
	test byte ptr [rax + 32], 2
	jne .L87ed9
	mov edi, ebx
	call get_package_file_name
	mov r13, rax
	mov edi, ebx
	call get_package_record
	mov edx, 22
	mov rdi, r13
	mov rsi, r14
	call strncmp
	test eax, eax
	jne .L87ed9
	mov rdi, r12
	mov rsi, r13
	call copy_string_bounded_import
.L87ed9:
	inc ebx
	call get_package_file_count
	cmp ebx, eax
	jl .L87e9c
.L87ee4:
	cmp byte ptr [rbp - 544], 0
	je .L87ef9
	lea rdi, [rbp - 544]
	call delete_virtual_file
.L87ef9:
	lea rax, [rbp - 288]
	mov qword ptr [rax], 0
	lea rcx, [rbp - 144]
	lea rbx, [rbp - 1056]
	mov qword ptr [rbx], rcx
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], r15
	xor r14d, r14d
.L87f23:
	call get_file_slot_table
	cmp byte ptr [rax + r14], 0
	je .L87f4a
	cmp dword ptr [rax + r14 + 116], 0
	jne .L87f4a
	mov rsi, rax
	add rsi, r14
	mov edx, dword ptr [rax + r14 + 104]
	mov rdi, rbx
	call add_file_to_support_bundle
.L87f4a:
	add r14, 136
	cmp r14, 34816
	jne .L87f23
	call get_package_file_count
	test eax, eax
	jle .L87fa3
	xor ebx, ebx
	lea r14, [rbp - 1056]
.L87f6c:
	mov edi, ebx
	call get_package_record
	test byte ptr [rax + 32], 2
	jne .L87f98
	mov edi, ebx
	call get_package_file_name
	mov r15, rax
	mov edi, ebx
	call get_package_record
	mov rdx, qword ptr [rax]
	mov rdi, r14
	mov rsi, r15
	call add_file_to_support_bundle
.L87f98:
	inc ebx
	call get_package_file_count
	cmp ebx, eax
	jl .L87f6c
.L87fa3:
	mov rdx, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 136]
	lea rsi, [rip + aModsTxt]
	lea rdi, [rbp - 280]
	call add_zip_entry
	movzx r8d, word ptr [rbp - 64]
	movzx r9d, word ptr [rbp - 62]
	movzx eax, word ptr [rbp - 58]
	movzx ecx, word ptr [rbp - 56]
	movzx edx, word ptr [rbp - 54]
	movzx esi, word ptr [rbp - 52]
	mov dword ptr [rsp + 24], esi
	mov dword ptr [rsp + 16], edx
	mov dword ptr [rsp + 8], ecx
	mov dword ptr [rsp], eax
	lea rdx, [rip + aS04u02u02u02u0]
	xor r15d, r15d
	lea rdi, [rbp - 544]
	lea rcx, [rbp - 176]
	mov esi, 96
	xor eax, eax
	call measure_text_length_import
	cmp byte ptr [rbp - 184], 0
	je .L880d1
	cmp byte ptr [rbp - 120], 0
	je .L880d1
	cmp byte ptr [rbp - 88], 0
	je .L880d1
	lea rdi, [rbp - 280]
	call finish_zip_archive
	test rax, rax
	je .L880d1
	mov rbx, rax
	mov rsi, qword ptr [rax]
	mov rdx, qword ptr [rax + 8]
	lea r14, [rbp - 544]
	mov rdi, r14
	call write_virtual_file
	test al, al
	je .L880d1
	mov rdi, r14
	mov esi, 47
	call strrchr
	lea r8, [rax + 1]
	test rax, rax
	cmove r8, r14
	lea rdx, [rip + aSlogsS]
	lea rcx, [rip + aCGoodloader_1]
	lea r15, [rbp - 1056]
	mov esi, 111
	mov rdi, r15
	xor eax, eax
	call measure_text_length_import
	mov edx, dword ptr [rbp - 276]
	mov ecx, dword ptr [rbx + 8]
	lea rdi, [rip + aSupportbundleS]
	mov rsi, r14
	xor eax, eax
	call write_log_line_cc1cc
	mov rdi, r15
	mov rsi, qword ptr [rbp - 72]
	mov edx, dword ptr [rbp - 44]
	call copy_text_to_buffer
	mov r15d, 1
	jmp .L880f2
.L880d1:
	lea rdi, [rip + aSupportbundleN]
	xor eax, eax
	call write_log_line_cc1cc
	lea rdi, [rip + data_15b0c2]
	mov rsi, qword ptr [rbp - 72]
	mov edx, dword ptr [rbp - 44]
	call copy_text_to_buffer
.L880f2:
	mov rdi, qword ptr [rbp - 112]
	call free
	mov rdi, qword ptr [rbp - 144]
	call free
	mov rdi, qword ptr [rbp - 208]
	call free
	mov rdi, qword ptr [rbp - 240]
	call free
	mov rdi, qword ptr [rbp - 272]
	call free
	mov eax, r15d
	add rsp, 1048
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L88140:
	lea rdi, [rip + aGetlocaltime]
	call find_builtin_windows_function
	mov qword ptr [rip + vicehook_long_386d18], rax
	mov byte ptr [rip + vicehook_byte_386d20], 1
	jmp .L8792e
	int3
	.size create_support_bundle, . - create_support_bundle
.endif

// Reads once whether update checks are allowed from ViceHook.ini.
.ifndef FROM_C_read_update_check_choice
	.section .text.read_update_check_choice,"ax",@progbits
	.globl read_update_check_choice
	.type read_update_check_choice,@function
read_update_check_choice:
	mov eax, dword ptr [rip + vicehook_int_1ec800]
	cmp eax, -2
	jne .L887f2
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rdi, [rip + aCGoodloaderVic_0]
	lea rsi, [rip + aUpdates]
	lea rdx, [rip + aCheck]
	lea rcx, [rbp - 8]
	mov r8d, 8
	call read_ini_string
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .L887e7
	cmp word ptr [rbp - 8], 48
	je .L887e0
	cmp word ptr [rbp - 8], 49
	jne .L887e7
.L887e0:
	movsx eax, byte ptr [rbp - 8]
	add eax, -48
.L887e7:
	mov dword ptr [rip + vicehook_int_1ec800], eax
	add rsp, 16
	pop rbp
.L887f2:
	ret
	.size read_update_check_choice, . - read_update_check_choice
.endif

// Saves the yes or no answer for update checks.
.ifndef FROM_C_set_update_check_choice
	.section .text.set_update_check_choice,"ax",@progbits
	.globl set_update_check_choice
	.type set_update_check_choice,@function
set_update_check_choice:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor eax, eax
	test edi, edi
	setne al
	mov dword ptr [rip + vicehook_int_1ec800], eax
	lea rax, [rip + a1_0]
	lea rdx, [rip + a0]
	cmovne rdx, rax
	lea rsi, [rip + aCheck]
	lea rdi, [rip + aUpdates]
	lea rax, [rip + aYes]
	lea rbx, [rip + aNo]
	cmovne rbx, rax
	call write_vicehook_ini_value
	lea rdi, [rip + aUpdateCheckThe]
	mov rsi, rbx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp write_log_line_cc1cc
	.size set_update_check_choice, . - set_update_check_choice
.endif

// Starts an update check if allowed and not done recently.
.ifndef FROM_C_should_start_update_check
	.section .text.should_start_update_check,"ax",@progbits
	.globl should_start_update_check
	.type should_start_update_check,@function
should_start_update_check:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call read_update_check_choice
	xor ebx, ebx
	cmp eax, 1
	jne .L888a2
	mov eax, dword ptr [rip + vicehook_int_386d24]
	cmp eax, 1
	je .L888a2
	cmp eax, 2
	jne .L88888
	call get_game_tick_time
	sub eax, dword ptr [rip + vicehook_int_386d28]
	cmp eax, 60000
	jb .L888a2
.L88888:
	mov dword ptr [rip + vicehook_int_386d24], 1
	call get_game_tick_time
	mov dword ptr [rip + vicehook_int_386d28], eax
	mov ebx, 1
.L888a2:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size should_start_update_check, . - should_start_update_check
.endif

// Returns the update check state and number of results.
.ifndef FROM_C_get_update_check_state
	.section .text.get_update_check_state,"ax",@progbits
	.globl get_update_check_state
	.type get_update_check_state,@function
get_update_check_state:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L888bc
	mov eax, dword ptr [rip + vicehook_int_386d2c]
	mov dword ptr [rdi], eax
.L888bc:
	mov eax, dword ptr [rip + vicehook_int_386d24]
	pop rbp
	ret
	.size get_update_check_state, . - get_update_check_state
.endif

// Unsure: collects plugin versions and release links after an update check.
.ifndef FROM_C_build_update_notice_text
	.section .text.build_update_notice_text,"ax",@progbits
	.globl build_update_notice_text
	.type build_update_notice_text,@function
build_update_notice_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 408
	mov qword ptr [rbp - 40], rdi
	mov dword ptr [rbp - 28], esi
	cmp dword ptr [rip + vicehook_int_386d2c], 0
	je .L88a57
	lea r14, [rbp - 40]
	mov qword ptr [rbp - 56], r14
	lea rax, [rbp - 28]
	mov qword ptr [rbp - 48], rax
	lea rdi, [rip + aGethookversion]
	call find_script_api_function
	call rax
	mov r8d, eax
	shr r8d, 8
	mov r9d, 255
	and r8d, r9d
	and r9d, eax
	mov ecx, eax
	shr ecx, 16
	lea rdx, [rip + aUUU]
	lea rbx, [rbp - 80]
	mov esi, 24
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov dword ptr [rbp - 32], 1
	mov r14, qword ptr [r14]
	test r14, r14
	je .L889b0
	cmp dword ptr [rbp - 28], 0
	jle .L889b0
	lea rdi, [r14 + 9]
	mov edx, 507
	xor esi, esi
	call memset
	movabs rax, 7741528641202514262
	mov qword ptr [r14], rax
	mov byte ptr [r14 + 8], 0
	add r14, 64
	lea rdx, [rip + aS_5]
	lea rcx, [rbp - 80]
	mov esi, 24
	mov rdi, r14
	xor eax, eax
	call measure_text_length_import
	mov edi, 313
	add rdi, qword ptr [rbp - 40]
	lea rdx, [rip + aHttpsGithubCom]
	lea rcx, [rip + a0x000nullViceh]
	mov esi, 200
	xor eax, eax
	call measure_text_length_import
.L889b0:
	lea rax, [rbp - 240]
	lea r14, [rbp - 120]
	mov qword ptr [r14], rax
	mov qword ptr [r14 + 8], rbx
	lea rax, [rbp - 400]
	mov qword ptr [r14 + 16], rax
	lea rax, [rbp - 56]
	mov qword ptr [r14 + 24], rax
	lea rax, [rbp - 32]
	mov qword ptr [r14 + 32], rax
	xor ebx, ebx
.L889df:
	call get_file_slot_table
	cmp byte ptr [rax + rbx], 0
	je .L889ff
	cmp dword ptr [rax + rbx + 116], 0
	jne .L889ff
	add rax, rbx
	mov rdi, r14
	mov rsi, rax
	call read_plugin_update_manifest
.L889ff:
	add rbx, 136
	cmp rbx, 34816
	jne .L889df
	call get_package_file_count
	test eax, eax
	jle .L88a52
	xor ebx, ebx
	lea r14, [rbp - 120]
.L88a1e:
	mov edi, ebx
	call get_package_record
	test byte ptr [rax + 32], 2
	jne .L88a47
	mov edi, ebx
	call get_package_file_name
	mov r15, rax
	mov edi, ebx
	call get_package_record
	mov rdi, r14
	mov rsi, r15
	call read_plugin_update_manifest
.L88a47:
	inc ebx
	call get_package_file_count
	cmp ebx, eax
	jl .L88a1e
.L88a52:
	mov eax, dword ptr [rbp - 32]
	jmp .L88a59
.L88a57:
	xor eax, eax
.L88a59:
	add rsp, 408
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size build_update_notice_text, . - build_update_notice_text
.endif

// Reads version and GitHub repository from a plugin's manifest file.
.ifndef FROM_C_read_plugin_update_manifest
	.section .text.read_plugin_update_manifest,"ax",@progbits
	.globl read_plugin_update_manifest
	.type read_plugin_update_manifest,@function
read_plugin_update_manifest:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r14, rsi
	mov rbx, rdi
	lea rsi, [rip + aManifestIni]
	mov rdi, r14
	call has_file_suffix
	test al, al
	je .L88c37
	mov r15, qword ptr [rbx]
	mov rdi, r14
	call strlen
	lea ecx, [rax - 13]
	lea rdx, [rip + aSAsi]
	mov esi, 111
	mov rdi, r15
	mov r8, r14
	xor eax, eax
	call measure_text_length_import
	mov rdi, qword ptr [rbx]
	lea rsi, [rbp - 64]
	call find_file_info
	test al, al
	je .L88c37
	mov r15, qword ptr [rbx]
	mov rdi, r15
	mov esi, 47
	call strrchr
	lea rsi, [rax + 1]
	test rax, rax
	cmove rsi, r15
	lea rdi, [rbp - 160]
	call copy_string_bounded_import
	lea rdx, [rip + aSS_1]
	lea rcx, [rip + aCGoodloader_1]
	mov esi, 111
	mov rdi, r15
	mov r8, r14
	xor eax, eax
	call measure_text_length_import
	mov rdi, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	lea r14, [rip + aP]
	lea rdx, [rip + aV_0]
	mov rsi, r14
	mov r8d, 24
	call read_ini_string
	mov rdi, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 16]
	lea rdx, [rip + aGithub]
	mov rsi, r14
	mov r8d, 160
	call read_ini_string
	mov rdi, qword ptr [rbx + 8]
	call is_valid_version_string
	test al, al
	je .L88c37
	mov r14, qword ptr [rbx + 16]
	mov rdi, r14
	call is_valid_github_repo
	test al, al
	je .L88c37
	mov r12, qword ptr [rbx + 24]
	mov rcx, qword ptr [rbx + 32]
	movsxd rax, dword ptr [rcx]
	lea edx, [rax + 1]
	mov dword ptr [rcx], edx
	mov rcx, qword ptr [r12]
	mov rdi, qword ptr [rcx]
	test rdi, rdi
	je .L88c37
	mov rcx, qword ptr [r12 + 8]
	cmp dword ptr [rcx], eax
	jle .L88c37
	mov rbx, qword ptr [rbx + 8]
	mov rcx, rax
	shl rcx, 9
	lea r13, [rcx + 4*rax]
	add rdi, r13
	mov edx, 516
	xor esi, esi
	call memset
	mov rax, qword ptr [r12]
	mov rdi, qword ptr [rax]
	add rdi, r13
	lea r15, [rip + aS_5]
	lea rcx, [rbp - 160]
	mov esi, 64
	mov rdx, r15
	xor eax, eax
	call measure_text_length_import
	mov rax, qword ptr [r12]
	mov rax, qword ptr [rax]
	lea rdi, [rax + r13]
	add rdi, 64
	mov esi, 24
	mov rdx, r15
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rax, qword ptr [r12]
	mov rax, qword ptr [rax]
	lea rdi, [rax + r13]
	add rdi, 313
	lea rdx, [rip + aHttpsGithubCom]
	mov esi, 200
	mov rcx, r14
	xor eax, eax
	call measure_text_length_import
.L88c37:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_plugin_update_manifest, . - read_plugin_update_manifest
.endif

// Checks that a string is a dotted version number.
.ifndef FROM_C_is_valid_version_string
	.section .text.is_valid_version_string,"ax",@progbits
	.globl is_valid_version_string
	.type is_valid_version_string,@function
is_valid_version_string:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov al, byte ptr [rdi]
	and al, -33
	xor r14d, r14d
	cmp al, 86
	sete r14b
	add r14, rdi
	lea rbx, [rbp - 40]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 10
	call import_thunk_libc_1a8
	mov rcx, qword ptr [rbx]
	xor ebx, ebx
	cmp rcx, r14
	je .L88cde
	test rax, rax
	js .L88cde
	cmp rax, 255
	jg .L88cde
	xor r12d, r12d
	lea r14, [rbp - 40]
	xor ebx, ebx
.L88c99:
	cmp r12d, 2
	je .L88cdc
	cmp byte ptr [rcx], 46
	jne .L88cde
	mov r15, rcx
	inc r15
	cmp r12d, 2
	setae bl
	mov rdi, r15
	mov rsi, r14
	mov edx, 10
	call import_thunk_libc_1a8
	mov rcx, qword ptr [rbp - 40]
	cmp rcx, r15
	je .L88cde
	test rax, rax
	js .L88cde
	inc r12d
	cmp rax, 255
	jle .L88c99
	jmp .L88cde
.L88cdc:
	mov bl, 1
.L88cde:
	and bl, 1
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_valid_version_string, . - is_valid_version_string
.endif

// Checks that a string looks like owner slash repository.
.ifndef FROM_C_is_valid_github_repo
	.section .text.is_valid_github_repo,"ax",@progbits
	.globl is_valid_github_repo
	.type is_valid_github_repo,@function
is_valid_github_repo:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov esi, 47
	call strchr
	mov rdi, rax
	xor eax, eax
	test rdi, rdi
	je .L88d2f
	cmp rdi, rbx
	je .L88d2f
	cmp byte ptr [rdi + 1], 0
	je .L88d2d
	inc rdi
	mov esi, 47
	call strchr
	test rax, rax
	sete al
	jmp .L88d2f
.L88d2d:
	xor eax, eax
.L88d2f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_valid_github_repo, . - is_valid_github_repo
.endif

// Logs plugins whose GitHub update check got no answer.
.ifndef FROM_C_report_unanswered_update_check
	.section .text.report_unanswered_update_check,"ax",@progbits
	.globl report_unanswered_update_check
	.type report_unanswered_update_check,@function
report_unanswered_update_check:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 120
	mov r14, rsi
	mov rbx, rdi
	lea rsi, [rip + aManifestIni]
	mov rdi, r14
	call has_file_suffix
	test al, al
	je .L88e56
	mov r15, qword ptr [rbx]
	mov rdi, r14
	call strlen
	lea ecx, [rax - 13]
	lea rdx, [rip + aSAsi]
	mov esi, 111
	mov rdi, r15
	mov r8, r14
	xor eax, eax
	call measure_text_length_import
	mov rdi, qword ptr [rbx]
	lea rsi, [rbp - 48]
	call find_file_info
	test al, al
	je .L88e56
	mov r15, qword ptr [rbx]
	mov rdi, r15
	mov esi, 47
	call strrchr
	lea rsi, [rax + 1]
	test rax, rax
	cmove rsi, r15
	lea rdi, [rbp - 144]
	call copy_string_bounded_import
	lea rdx, [rip + aSS_1]
	lea rcx, [rip + aCGoodloader_1]
	mov esi, 111
	mov rdi, r15
	mov r8, r14
	xor eax, eax
	call measure_text_length_import
	mov rdi, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	lea r14, [rip + aP]
	lea rdx, [rip + aV_0]
	mov rsi, r14
	mov r8d, 24
	call read_ini_string
	mov rdi, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 16]
	lea rdx, [rip + aGithub]
	mov rsi, r14
	mov r8d, 160
	call read_ini_string
	mov rdi, qword ptr [rbx + 8]
	call is_valid_version_string
	test al, al
	je .L88e56
	mov rdi, qword ptr [rbx + 16]
	call is_valid_github_repo
	test al, al
	je .L88e56
	mov rax, qword ptr [rbx + 32]
	inc dword ptr [rax]
	lea rdi, [rip + aUpdateCheckNoA]
	lea rsi, [rbp - 144]
	xor eax, eax
	call write_log_line_cc1cc
.L88e56:
	add rsp, 120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size report_unanswered_update_check, . - report_unanswered_update_check
.endif
