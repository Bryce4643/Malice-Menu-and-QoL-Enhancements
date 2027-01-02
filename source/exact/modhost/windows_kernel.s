// The exact code of modhost/windows_kernel.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Resolves a requested library to the built-in core or a mod file and loads it.
.ifndef FROM_C_load_library_by_name
	.section .text.load_library_by_name,"ax",@progbits
	.globl load_library_by_name
	.type load_library_by_name,@function
load_library_by_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rdi
	lea rdi, [rip + aViseCoreDll]
	mov rsi, rbx
	call is_same_dll_name
	test al, al
	je .L53ea4
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	jmp ensure_vise_core_ready
.L53ea4:
	lea r14, [rbp - 40]
	mov rdi, r14
	mov rsi, rbx
	call find_mod_file_by_name
	cmp qword ptr [r14], 0
	je .L53ec2
	lea rdi, [rbp - 40]
	call load_mod_library
.L53ec2:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size load_library_by_name, . - load_library_by_name
.endif

// Unsure: forwards zero to a routine.
.ifndef FROM_C_forward_reset_call
	.section .text.forward_reset_call,"ax",@progbits
	.globl forward_reset_call
	.type forward_reset_call,@function
forward_reset_call:
	push rbp
	mov rbp, rsp
	xor edi, edi
	pop rbp
	jmp give_mods_frame_turn
	.size forward_reset_call, . - forward_reset_call
.endif

// Returns a table of Windows functions.
.ifndef FROM_C_get_time_export_table
	.section .text.get_time_export_table,"ax",@progbits
	.globl get_time_export_table
	.type get_time_export_table,@function
get_time_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_kernel_pointer_1edbe0]
	pop rbp
	ret
	int3
	lea rax, [rip + get_process_times]
	jmp inside_434d7
	lea rax, [rip + check_temp_path_buffer]
	jmp inside_434d7
	lea rax, [rip + get_file_attributes_ansi]
	jmp inside_434d7
	lea rax, [rip + path_file_exists_ansi]
	jmp inside_434d7
	lea rax, [rip + remove_directory_ansi]
	jmp inside_434d7
	lea rax, [rip + replace_file_ansi]
	jmp inside_434d7
	lea rax, [rip + get_system_directory_ansi]
	jmp inside_434d7
	lea rax, [rip + return_true_winapi]
	jmp inside_434d7
	lea rax, [rip + succeed_and_clear_error]
	jmp inside_434d7
	lea rax, [rip + fail_access_denied]
	jmp inside_434d7
	lea rax, [rip + fail_invalid_handle]
	jmp inside_434d7
	lea rax, [rip + fail_no_more_files]
	jmp inside_434d7
	lea rax, [rip + fail_not_supported]
	jmp inside_434d7
	lea rax, [rip + return_false_winapi]
	jmp inside_434d7
	.size get_time_export_table, . - get_time_export_table
.endif

// Returns the start time and the time run so far.
.ifndef FROM_C_get_process_times
	.section .text.get_process_times,"ax",@progbits
	.globl get_process_times
	.type get_process_times,@function
get_process_times:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, r8
	mov r14, rcx
	mov r15, rdx
	mov r12, rsi
	cmp byte ptr [rip + windows_kernel_byte_3bf5e8], 1
	jne .La24a0
	mov rax, qword ptr [rip + windows_kernel_long_3bf5e0]
.La2477:
	mov qword ptr [r12], rax
	xor eax, eax
	mov qword ptr [r15], rax
	mov qword ptr [r14], rax
	call get_default_file_time
	sub rax, qword ptr [rip + windows_kernel_long_3bf5e0]
	mov qword ptr [rbx], rax
	mov eax, 1
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La24a0:
	call get_default_file_time
	mov qword ptr [rip + windows_kernel_long_3bf5e0], rax
	mov byte ptr [rip + windows_kernel_byte_3bf5e8], 1
	jmp .La2477
	.size get_process_times, . - get_process_times
.endif

// Returns C:\Windows\System32.
.ifndef FROM_C_get_system_directory_ansi
	.section .text.get_system_directory_ansi,"ax",@progbits
	.globl get_system_directory_ansi
	.type get_system_directory_ansi,@function
get_system_directory_ansi:
	push rbp
	mov rbp, rsp
	mov eax, 20
	cmp esi, 20
	jb .La2770
	movaps xmm0, xmmword ptr [rip + windows_kernel_block_1a0680]
	movups xmmword ptr [rdi], xmm0
	mov dword ptr [rdi + 16], 3289965
	mov eax, 19
.La2770:
	pop rbp
	ret
	.size get_system_directory_ansi, . - get_system_directory_ansi
.endif

// Returns one.
.ifndef FROM_C_return_true_winapi
	.section .text.return_true_winapi,"ax",@progbits
	.globl return_true_winapi
	.type return_true_winapi,@function
return_true_winapi:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size return_true_winapi, . - return_true_winapi
.endif

// Clears the last error and returns true.
.ifndef FROM_C_succeed_and_clear_error
	.section .text.succeed_and_clear_error,"ax",@progbits
	.globl succeed_and_clear_error
	.type succeed_and_clear_error,@function
succeed_and_clear_error:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, 1
	pop rbp
	ret
	.size succeed_and_clear_error, . - succeed_and_clear_error
.endif

// Sets error 5 and returns false.
.ifndef FROM_C_fail_access_denied
	.section .text.fail_access_denied,"ax",@progbits
	.globl fail_access_denied
	.type fail_access_denied,@function
fail_access_denied:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	pop rbp
	ret
	.size fail_access_denied, . - fail_access_denied
.endif

// Sets error 6 and returns false.
.ifndef FROM_C_fail_invalid_handle
	.section .text.fail_invalid_handle,"ax",@progbits
	.globl fail_invalid_handle
	.type fail_invalid_handle,@function
fail_invalid_handle:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	pop rbp
	ret
	.size fail_invalid_handle, . - fail_invalid_handle
.endif

// Sets error 18 and returns false.
.ifndef FROM_C_fail_no_more_files
	.section .text.fail_no_more_files,"ax",@progbits
	.globl fail_no_more_files
	.type fail_no_more_files,@function
fail_no_more_files:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 18
	xor eax, eax
	pop rbp
	ret
	.size fail_no_more_files, . - fail_no_more_files
.endif

// Sets error 50 and returns false.
.ifndef FROM_C_fail_not_supported
	.section .text.fail_not_supported,"ax",@progbits
	.globl fail_not_supported
	.type fail_not_supported,@function
fail_not_supported:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 50
	xor eax, eax
	pop rbp
	ret
	.size fail_not_supported, . - fail_not_supported
.endif

// Returns zero.
.ifndef FROM_C_return_false_winapi
	.section .text.return_false_winapi,"ax",@progbits
	.globl return_false_winapi
	.type return_false_winapi,@function
return_false_winapi:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_false_winapi, . - return_false_winapi
.endif

// Returns the table of ANSI Windows functions.
.ifndef FROM_C_get_ansi_export_table
	.section .text.get_ansi_export_table,"ax",@progbits
	.globl get_ansi_export_table
	.type get_ansi_export_table,@function
get_ansi_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_kernel_pointer_1ede10]
	pop rbp
	ret
	.size get_ansi_export_table, . - get_ansi_export_table
.endif

// Turns a listed ANSI function name into its W name.
.ifndef FROM_C_make_wide_function_name
	.section .text.make_wide_function_name,"ax",@progbits
	.globl make_wide_function_name
	.type make_wide_function_name,@function
make_wide_function_name:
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
	xor r12d, r12d
	lea r13, [rip + windows_kernel_pointer_1ede20]
.La2826:
	mov rdi, qword ptr [r12 + r13]
	mov rsi, r14
	call strcmp
	mov r15d, eax
	test eax, eax
	je .La2848
	add r12, 8
	cmp r12, 208
	jne .La2826
	jmp .La2860
.La2848:
	mov rdi, rbx
	mov rsi, r14
	call copy_string_bounded_import
	mov rdi, rbx
	call strlen
	mov byte ptr [rbx + rax - 1], 87
.La2860:
	test r15d, r15d
	sete al
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size make_wide_function_name, . - make_wide_function_name
.endif

// Calls GetModuleFileNameW and returns the path as UTF-8.
.ifndef FROM_C_get_module_file_name_ansi
	.section .text.get_module_file_name_ansi,"ax",@progbits
	.globl get_module_file_name_ansi
	.type get_module_file_name_ansi,@function
get_module_file_name_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 560
	mov ebx, edx
	mov r14, rsi
	mov r12, rdi
	cmp byte ptr [rip + windows_kernel_byte_3bf848], 0
	je .La4bfb
.La4b89:
	xor r15d, r15d
	test ebx, ebx
	je .La4be8
	lea rdx, [rbp - 560]
	mov rcx, r12
	mov r8d, 260
	call qword ptr [rip + windows_kernel_long_3bf840]
	test eax, eax
	je .La4be8
	lea rdi, [rbp - 560]
	lea r12, [rbp - 33]
	mov esi, eax
	mov rdx, r14
	mov ecx, ebx
	mov r8, r12
	call narrow_into_limited_buffer
	mov r15d, eax
	xor eax, eax
	cmp byte ptr [r12], 0
	mov r14d, 122
	cmovne r14d, eax
	cmove r15d, ebx
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.La4be8:
	mov eax, r15d
	add rsp, 560
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La4bfb:
	lea rdi, [rip + aGetmodulefilen]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_kernel_long_3bf840], rax
	mov byte ptr [rip + windows_kernel_byte_3bf848], 1
	jmp .La4b89
	.size get_module_file_name_ansi, . - get_module_file_name_ansi
.endif

// Returns GetWindowsDirectoryW's result as UTF-8.
.ifndef FROM_C_get_windows_directory_ansi
	.section .text.get_windows_directory_ansi,"ax",@progbits
	.globl get_windows_directory_ansi
	.type get_windows_directory_ansi,@function
get_windows_directory_ansi:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 560
	mov ebx, esi
	mov r14, rdi
	cmp byte ptr [rip + windows_kernel_byte_3bf888], 1
	jne .La501e
	mov rax, qword ptr [rip + windows_kernel_long_3bf880]
.La4fdd:
	lea rcx, [rbp - 544]
	mov edx, 260
	call rax
	lea edx, [rax - 260]
	xor ecx, ecx
	cmp edx, 4294967037
	jb .La5010
	lea rdi, [rbp - 544]
	mov esi, eax
	mov rdx, r14
	mov ecx, ebx
	call copy_wide_result_ansi
	mov ecx, eax
.La5010:
	mov eax, ecx
	add rsp, 560
	pop rbx
	pop r14
	pop rbp
	ret
.La501e:
	lea rdi, [rip + aGetwindowsdire]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_kernel_long_3bf880], rax
	mov byte ptr [rip + windows_kernel_byte_3bf888], 1
	jmp .La4fdd
	.size get_windows_directory_ansi, . - get_windows_directory_ansi
.endif

// Gets the first module entry through Module32FirstW and converts its names to narrow text.
.ifndef FROM_C_Module32First
	.section .text.Module32First,"ax",@progbits
	.globl Module32First
	.type Module32First,@function
Module32First:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1128
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_kernel_byte_3bf8f8], 1
	jne .La572d
	mov r15, qword ptr [rip + windows_kernel_long_3bf8f0]
.La563d:
	lea r13, [rbp - 1128]
	xor r12d, r12d
	mov edx, 1080
	mov rdi, r13
	xor esi, esi
	call memset
	mov dword ptr [r13], 1080
	mov rcx, r14
	mov rdx, r13
	call r15
	test eax, eax
	je .La5718
	lea r14, [rbp - 1080]
	mov rax, qword ptr [r14 - 24]
	mov ecx, dword ptr [r14 - 16]
	mov rdx, qword ptr [r14 - 8]
	mov dword ptr [rbx], 568
	movups xmm0, xmmword ptr [r14 - 44]
	movups xmmword ptr [rbx + 4], xmm0
	xor esi, esi
	mov dword ptr [rbx + 20], esi
	mov qword ptr [rbx + 24], rax
	mov dword ptr [rbx + 32], ecx
	mov dword ptr [rbx + 36], esi
	mov qword ptr [rbx + 40], rdx
	lea r15, [rbx + 48]
	mov edx, 520
	mov rdi, r15
	xor esi, esi
	call memset
	mov esi, 4294967295
	mov rax, r14
.La56bf:
	inc esi
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .La56bf
	lea r8, [rbp - 41]
	mov rdi, r14
	mov rdx, r15
	mov ecx, 256
	call narrow_into_limited_buffer
	mov esi, 4294967295
	lea rdi, [rbp - 568]
	mov rax, rdi
.La56ee:
	inc esi
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .La56ee
	add rbx, 304
	lea r8, [rbp - 41]
	mov rdx, rbx
	mov ecx, 260
	call narrow_into_limited_buffer
	mov r12d, 1
.La5718:
	mov eax, r12d
	add rsp, 1128
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La572d:
	lea rdi, [rip + aModule32firstw]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_kernel_long_3bf8f0], rax
	mov byte ptr [rip + windows_kernel_byte_3bf8f8], 1
	jmp .La563d
	.size Module32First, . - Module32First
.endif

// Gets the next module entry through Module32NextW and converts its names to narrow text.
.ifndef FROM_C_Module32Next
	.section .text.Module32Next,"ax",@progbits
	.globl Module32Next
	.type Module32Next,@function
Module32Next:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1128
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_kernel_byte_3bf908], 1
	jne .La586d
	mov r15, qword ptr [rip + windows_kernel_long_3bf900]
.La577d:
	lea r13, [rbp - 1128]
	xor r12d, r12d
	mov edx, 1080
	mov rdi, r13
	xor esi, esi
	call memset
	mov dword ptr [r13], 1080
	mov rcx, r14
	mov rdx, r13
	call r15
	test eax, eax
	je .La5858
	lea r14, [rbp - 1080]
	mov rax, qword ptr [r14 - 24]
	mov ecx, dword ptr [r14 - 16]
	mov rdx, qword ptr [r14 - 8]
	mov dword ptr [rbx], 568
	movups xmm0, xmmword ptr [r14 - 44]
	movups xmmword ptr [rbx + 4], xmm0
	xor esi, esi
	mov dword ptr [rbx + 20], esi
	mov qword ptr [rbx + 24], rax
	mov dword ptr [rbx + 32], ecx
	mov dword ptr [rbx + 36], esi
	mov qword ptr [rbx + 40], rdx
	lea r15, [rbx + 48]
	mov edx, 520
	mov rdi, r15
	xor esi, esi
	call memset
	mov esi, 4294967295
	mov rax, r14
.La57ff:
	inc esi
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .La57ff
	lea r8, [rbp - 41]
	mov rdi, r14
	mov rdx, r15
	mov ecx, 256
	call narrow_into_limited_buffer
	mov esi, 4294967295
	lea rdi, [rbp - 568]
	mov rax, rdi
.La582e:
	inc esi
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .La582e
	add rbx, 304
	lea r8, [rbp - 41]
	mov rdx, rbx
	mov ecx, 260
	call narrow_into_limited_buffer
	mov r12d, 1
.La5858:
	mov eax, r12d
	add rsp, 1128
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La586d:
	lea rdi, [rip + aModule32nextw]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_kernel_long_3bf900], rax
	mov byte ptr [rip + windows_kernel_byte_3bf908], 1
	jmp .La577d
	.size Module32Next, . - Module32Next
.endif

// Creates the console handle object for one standard stream.
.ifndef FROM_C_create_standard_stream_handle
	.section .text.create_standard_stream_handle,"ax",@progbits
	.globl create_standard_stream_handle
	.type create_standard_stream_handle,@function
create_standard_stream_handle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp byte ptr [rip + windows_kernel_byte_3bff70], 0
	je .La781f
	mov ebx, edi
	mov edi, 32
	call malloc
	test rax, rax
	je .La781f
	mov r14, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 8], xmm0
	mov qword ptr [rax + 24], 0
	movabs rax, 5743050763
	mov qword ptr [r14], rax
	mov rdi, r14
	call store_object_in_free_slot
	test al, al
	je .La7817
	mov dword ptr [r14 + 24], ebx
	mov rdi, r14
	pop rbx
	pop r14
	pop rbp
	jmp find_handle_of_object
.La7817:
	mov rdi, r14
	call free
.La781f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size create_standard_stream_handle, . - create_standard_stream_handle
.endif

// Waits for the given time on a condition that never becomes true.
.ifndef FROM_C_wait_without_console_input
	.section .text.wait_without_console_input,"ax",@progbits
	.globl wait_without_console_input
	.type wait_without_console_input,@function
wait_without_console_input:
	push rbp
	mov rbp, rsp
	mov edx, edi
	lea rdi, [rip + report_no_console_input]
	xor esi, esi
	pop rbp
	jmp wait_until_condition_true
	.size wait_without_console_input, . - wait_without_console_input
.endif

// Returns a table of names used by the function lookup.
.ifndef FROM_C_get_console_export_table
	.section .text.get_console_export_table,"ax",@progbits
	.globl get_console_export_table
	.type get_console_export_table,@function
get_console_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_kernel_pointer_1ee658]
	pop rbp
	ret
	int3
	.size get_console_export_table, . - get_console_export_table
.endif

// Wait condition that always returns false.
.ifndef FROM_C_report_no_console_input
	.section .text.report_no_console_input,"ax",@progbits
	.globl report_no_console_input
	.type report_no_console_input,@function
report_no_console_input:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	lea rax, [rip + AllocConsole]
	jmp inside_434d7
	lea rax, [rip + FreeConsole]
	jmp inside_434d7
	lea rax, [rip + AttachConsole]
	jmp inside_434d7
	lea rax, [rip + AllocConsoleWithOptions]
	jmp inside_434d7
	lea rax, [rip + report_console_call_success]
	jmp inside_434d7
	lea rax, [rip + GetStdHandle]
	jmp inside_434d7
	lea rax, [rip + SetStdHandle]
	jmp inside_434d7
	lea rax, [rip + GetConsoleMode]
	jmp inside_434d7
	lea rax, [rip + SetConsoleMode]
	jmp inside_434d7
	lea rax, [rip + GetConsoleCP]
	jmp inside_434d7
	lea rax, [rip + GetConsoleOutputCP]
	jmp inside_434d7
	lea rax, [rip + SetConsoleCP]
	jmp inside_434d7
	lea rax, [rip + SetConsoleOutputCP]
	jmp inside_434d7
	lea rax, [rip + WriteConsoleA]
	jmp inside_434d7
	lea rax, [rip + WriteConsoleW]
	jmp inside_434d7
	lea rax, [rip + ReadConsoleA]
	jmp inside_434d7
	lea rax, [rip + ReadConsoleW]
	jmp inside_434d7
	lea rax, [rip + GetNumberOfConsoleInputEvents]
	jmp inside_434d7
	lea rax, [rip + PeekConsoleInputW]
	jmp inside_434d7
	lea rax, [rip + ReadConsoleInputW]
	jmp inside_434d7
	lea rax, [rip + FlushConsoleInputBuffer]
	jmp inside_434d7
	lea rax, [rip + GetConsoleTitleA]
	jmp inside_434d7
	lea rax, [rip + GetConsoleTitleW]
	jmp inside_434d7
	lea rax, [rip + SetConsoleTitleA]
	jmp inside_434d7
	lea rax, [rip + SetConsoleTitleW]
	jmp inside_434d7
	lea rax, [rip + GetConsoleScreenBufferInfo]
	jmp inside_434d7
	.size report_no_console_input, . - report_no_console_input
.endif

// Stores the console text color.
.ifndef FROM_C_SetConsoleTextAttribute
	.section .text.SetConsoleTextAttribute,"ax",@progbits
	.globl SetConsoleTextAttribute
	.type SetConsoleTextAttribute,@function
SetConsoleTextAttribute:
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
	mov ebx, edx
	mov rdi, rcx
	call find_console_handle
	test rax, rax
	je .La79ff
	mov word ptr [rip + windows_kernel_short_3bffa4], bx
	mov eax, 1
	jmp .La7a01
.La79ff:
	xor eax, eax
.La7a01:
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
	int3
	lea rax, [rip + SetConsoleCursorPosition]
	jmp inside_434d7
	lea rax, [rip + GetConsoleCursorInfo]
	jmp inside_434d7
	lea rax, [rip + GetCurrentConsoleFontEx]
	jmp inside_434d7
	lea rax, [rip + FillConsoleOutputCharacterW]
	jmp inside_434d7
	lea rax, [rip + accept_console_setting]
	jmp inside_434d7
	lea rax, [rip + sleep_then_succeed]
	jmp inside_434d7
	.size SetConsoleTextAttribute, . - SetConsoleTextAttribute
.endif

// Sets up the pretend console state, failing if one already exists.
.ifndef FROM_C_AllocConsole
	.section .text.AllocConsole,"ax",@progbits
	.globl AllocConsole
	.type AllocConsole,@function
AllocConsole:
	cmp byte ptr [rip + windows_kernel_byte_3bff70], 0
	.byte 0x74,0x17
	.size AllocConsole, . - AllocConsole
.endif

// Sets error access denied and returns failure.
.ifndef FROM_C_refuse_second_console
	.section .text.refuse_second_console,"ax",@progbits
	.globl refuse_second_console
	.type refuse_second_console,@function
refuse_second_console:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	pop rbp
	ret
	.globl inside_a7ab2
inside_a7ab2:
	mov byte ptr [rip + windows_kernel_byte_3bff70], 1
	movaps xmm0, xmmword ptr [rip + windows_kernel_block_16ba60]
	movups xmmword ptr [rip + windows_kernel_data_3bff94], xmm0
	mov word ptr [rip + windows_kernel_short_3bffa4], 7
	mov eax, 1
	xor ecx, ecx
	test cl, cl
	jne .La7aeb
	mov byte ptr [rip + windows_kernel_byte_3bff92], 0
	mov word ptr [rip + windows_kernel_short_3bff90], 0
.La7aeb:
	ret
	.size refuse_second_console, . - refuse_second_console
.endif

// Marks the pretend console as gone.
.ifndef FROM_C_FreeConsole
	.section .text.FreeConsole,"ax",@progbits
	.globl FreeConsole
	.type FreeConsole,@function
FreeConsole:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movzx ebx, byte ptr [rip + windows_kernel_byte_3bff70]
	call get_current_thread_block
	xor ecx, ecx
	mov edx, 87
	test ebx, ebx
	cmovne edx, ecx
	mov dword ptr [rax + 7820], edx
	je .La7b19
	mov byte ptr [rip + windows_kernel_byte_3bff70], 0
.La7b19:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size FreeConsole, . - FreeConsole
.endif

// Always fails with access denied or invalid handle depending on the console state.
.ifndef FROM_C_AttachConsole
	.section .text.AttachConsole,"ax",@progbits
	.globl AttachConsole
	.type AttachConsole,@function
AttachConsole:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	cmp byte ptr [rip + windows_kernel_byte_3bff70], 1
	adc ebx, 5
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size AttachConsole, . - AttachConsole
.endif

// Creates a console and reports the result, checking the output pointer.
.ifndef FROM_C_AllocConsoleWithOptions
	.section .text.AllocConsoleWithOptions,"ax",@progbits
	.globl AllocConsoleWithOptions
	.type AllocConsoleWithOptions,@function
AllocConsoleWithOptions:
	test rsi, rsi
	.byte 0x74,0x1e
	.size AllocConsoleWithOptions, . - AllocConsoleWithOptions
.endif

// Allocates the console and stores whether it was new.
.ifndef FROM_C_report_console_allocation_result
	.section .text.report_console_allocation_result,"ax",@progbits
	.globl report_console_allocation_result
	.type report_console_allocation_result,@function
report_console_allocation_result:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call AllocConsole
	xor ecx, ecx
	cmp eax, 1
	adc ecx, 1
	mov dword ptr [rbx], ecx
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_a7b6b
inside_a7b6b:
	xor eax, eax
	ret
	.size report_console_allocation_result, . - report_console_allocation_result
.endif

// Unsure: console related routine that only returns zero.
.ifndef FROM_C_report_console_call_success
	.section .text.report_console_call_success,"ax",@progbits
	.globl report_console_call_success
	.type report_console_call_success,@function
report_console_call_success:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size report_console_call_success, . - report_console_call_success
.endif

// Returns the handle of standard input, output or error, creating it when needed.
.ifndef FROM_C_GetStdHandle
	.section .text.GetStdHandle,"ax",@progbits
	.globl GetStdHandle
	.type GetStdHandle,@function
GetStdHandle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, 4294967286
	sub eax, edi
	add edi, 12
	cmp edi, 3
	mov ebx, 4294967295
	cmovb ebx, eax
	test ebx, ebx
	js .La7bd6
	mov r14d, ebx
	lea r15, [rip + windows_kernel_byte_3bff70]
	cmp byte ptr [r14 + r15 + 32], 0
	jne .La7bcf
	cmp byte ptr [rip + windows_kernel_byte_3bff70], 0
	je .La7bcf
	mov rdi, qword ptr [r15 + 8*r14 + 8]
	call look_up_handle_object
	test rax, rax
	jne .La7bcf
	mov edi, ebx
	call create_standard_stream_handle
	mov qword ptr [r15 + 8*r14 + 8], rax
.La7bcf:
	mov rax, qword ptr [r15 + 8*r14 + 8]
	jmp .La7bec
.La7bd6:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	mov rax, -1
.La7bec:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size GetStdHandle, . - GetStdHandle
.endif

// Replaces one of the standard handles.
.ifndef FROM_C_SetStdHandle
	.section .text.SetStdHandle,"ax",@progbits
	.globl SetStdHandle
	.type SetStdHandle,@function
SetStdHandle:
	mov ecx, 4294967286
	sub ecx, edi
	add edi, 12
	cmp edi, 3
	mov eax, 4294967295
	cmovb eax, ecx
	test eax, eax
	.byte 0x78,0x19
	mov eax, eax
	lea rcx, [rip + windows_kernel_byte_3bff70]
	mov qword ptr [rcx + 8*rax + 8], rsi
	mov byte ptr [rax + rcx + 32], 1
	mov eax, 1
	ret
	.size SetStdHandle, . - SetStdHandle
.endif

// Sets error invalid handle for an unknown standard stream.
.ifndef FROM_C_refuse_bad_standard_handle
	.section .text.refuse_bad_standard_handle,"ax",@progbits
	.globl refuse_bad_standard_handle
	.type refuse_bad_standard_handle,@function
refuse_bad_standard_handle:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	pop rbp
	ret
	.size refuse_bad_standard_handle, . - refuse_bad_standard_handle
.endif

// Returns the stored input or output console mode.
.ifndef FROM_C_GetConsoleMode
	.section .text.GetConsoleMode,"ax",@progbits
	.globl GetConsoleMode
	.type GetConsoleMode,@function
GetConsoleMode:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_console_handle
	test rax, rax
	je .La7c70
	xor ecx, ecx
	cmp dword ptr [rax + 24], 0
	setne cl
	lea rax, [rip + windows_kernel_byte_3bff70]
	mov eax, dword ptr [rax + 4*rcx + 36]
	mov dword ptr [rbx], eax
	mov eax, 1
	jmp .La7c72
.La7c70:
	xor eax, eax
.La7c72:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetConsoleMode, . - GetConsoleMode
.endif

// Looks up a handle and checks that it is a console handle.
.ifndef FROM_C_find_console_handle
	.section .text.find_console_handle,"ax",@progbits
	.globl find_console_handle
	.type find_console_handle,@function
find_console_handle:
	push rbp
	mov rbp, rsp
	call look_up_handle_object
	test rax, rax
	je .La7c8f
	cmp dword ptr [rax], 1448083467
	je .La7ca0
.La7c8f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.La7ca0:
	pop rbp
	ret
	.size find_console_handle, . - find_console_handle
.endif

// Stores the input or output console mode.
.ifndef FROM_C_SetConsoleMode
	.section .text.SetConsoleMode,"ax",@progbits
	.globl SetConsoleMode
	.type SetConsoleMode,@function
SetConsoleMode:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call find_console_handle
	test rax, rax
	je .La7ccf
	xor ecx, ecx
	cmp dword ptr [rax + 24], 0
	setne cl
	lea rax, [rip + windows_kernel_byte_3bff70]
	mov dword ptr [rax + 4*rcx + 36], ebx
	mov eax, 1
	jmp .La7cd1
.La7ccf:
	xor eax, eax
.La7cd1:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size SetConsoleMode, . - SetConsoleMode
.endif

// Returns the console input code page.
.ifndef FROM_C_GetConsoleCP
	.section .text.GetConsoleCP,"ax",@progbits
	.globl GetConsoleCP
	.type GetConsoleCP,@function
GetConsoleCP:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + windows_kernel_byte_3bff70], 0
	mov eax, 65001
	je .La7cf0
	mov eax, dword ptr [rip + windows_kernel_int_3bff9c]
.La7cf0:
	pop rbp
	ret
	.size GetConsoleCP, . - GetConsoleCP
.endif

// Returns the console output code page.
.ifndef FROM_C_GetConsoleOutputCP
	.section .text.GetConsoleOutputCP,"ax",@progbits
	.globl GetConsoleOutputCP
	.type GetConsoleOutputCP,@function
GetConsoleOutputCP:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + windows_kernel_byte_3bff70], 0
	mov eax, 65001
	je .La7d0a
	mov eax, dword ptr [rip + windows_kernel_int_3bffa0]
.La7d0a:
	pop rbp
	ret
	.size GetConsoleOutputCP, . - GetConsoleOutputCP
.endif

// Stores the console input code page.
.ifndef FROM_C_SetConsoleCP
	.section .text.SetConsoleCP,"ax",@progbits
	.globl SetConsoleCP
	.type SetConsoleCP,@function
SetConsoleCP:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edi
	movzx ebx, byte ptr [rip + windows_kernel_byte_3bff70]
	call get_current_thread_block
	xor ecx, ecx
	mov edx, 6
	test ebx, ebx
	cmovne edx, ecx
	mov dword ptr [rax + 7820], edx
	je .La7d3d
	mov dword ptr [rip + windows_kernel_int_3bff9c], r14d
.La7d3d:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size SetConsoleCP, . - SetConsoleCP
.endif

// Stores the console output code page.
.ifndef FROM_C_SetConsoleOutputCP
	.section .text.SetConsoleOutputCP,"ax",@progbits
	.globl SetConsoleOutputCP
	.type SetConsoleOutputCP,@function
SetConsoleOutputCP:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edi
	movzx ebx, byte ptr [rip + windows_kernel_byte_3bff70]
	call get_current_thread_block
	xor ecx, ecx
	mov edx, 6
	test ebx, ebx
	cmovne edx, ecx
	mov dword ptr [rax + 7820], edx
	je .La7d75
	mov dword ptr [rip + windows_kernel_int_3bffa0], r14d
.La7d75:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size SetConsoleOutputCP, . - SetConsoleOutputCP
.endif

// Writes narrow text to a console output handle.
.ifndef FROM_C_WriteConsoleA
	.section .text.WriteConsoleA,"ax",@progbits
	.globl WriteConsoleA
	.type WriteConsoleA,@function
WriteConsoleA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r14d, edx
	mov r15, rsi
	call find_console_handle
	test rax, rax
	je .La7df4
	mov r12, rax
	cmp dword ptr [rax + 24], 0
	je .La7df4
	mov qword ptr [rbp - 48], rbx
	test r14d, r14d
	je .La7de1
	xor ebx, ebx
.La7db1:
	mov r13d, r14d
	sub r13d, ebx
	cmp r13d, 64
	mov eax, 64
	cmovae r13d, eax
	mov edi, dword ptr [r12 + 24]
	mov esi, ebx
	add rsi, r15
	mov rdx, r13
	call write_console_bytes
	add r13d, ebx
	mov ebx, r13d
	cmp r13d, r14d
	jb .La7db1
.La7de1:
	mov eax, 1
	mov rcx, qword ptr [rbp - 48]
	test rcx, rcx
	je .La7e05
	mov dword ptr [rcx], r14d
	jmp .La7e05
.La7df4:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.La7e05:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size WriteConsoleA, . - WriteConsoleA
.endif

// Converts wide text in pieces and writes it to a console output handle.
.ifndef FROM_C_WriteConsoleW
	.section .text.WriteConsoleW,"ax",@progbits
	.globl WriteConsoleW
	.type WriteConsoleW,@function
WriteConsoleW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov rbx, rcx
	mov r14d, edx
	mov qword ptr [rbp - 56], rsi
	call find_console_handle
	test rax, rax
	je .La7edb
	mov r15, rax
	cmp dword ptr [rax + 24], 0
	je .La7edb
	mov qword ptr [rbp - 64], rbx
	test r14d, r14d
	je .La7ec8
	xor r13d, r13d
	mov dword ptr [rbp - 44], r14d
.La7e5d:
	sub r14d, r13d
	cmp r14d, 64
	jb .La7e89
	lea ecx, [r13 + 63]
	mov rdx, qword ptr [rbp - 56]
	movzx ecx, word ptr [rdx + 2*rcx]
	and ecx, 64512
	xor r14d, r14d
	cmp ecx, 55296
	setne r14b
	add r14d, 63
.La7e89:
	mov ebx, dword ptr [r15 + 24]
	mov ecx, r13d
	mov rdx, qword ptr [rbp - 56]
	lea rdi, [rdx + 2*rcx]
	mov esi, r14d
	mov ecx, 256
	lea r12, [rbp - 320]
	mov rdx, r12
	call convert_utf16_to_utf8_a7116
	mov edi, ebx
	mov rsi, r12
	mov rdx, rax
	call write_console_bytes
	add r13d, r14d
	mov r14d, dword ptr [rbp - 44]
	cmp r13d, r14d
	jb .La7e5d
.La7ec8:
	mov rax, qword ptr [rbp - 64]
	test rax, rax
	je .La7ed4
	mov dword ptr [rax], r14d
.La7ed4:
	mov eax, 1
	jmp .La7eec
.La7edb:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.La7eec:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size WriteConsoleW, . - WriteConsoleW
.endif

// Waits forever on console input, which never arrives.
.ifndef FROM_C_ReadConsoleA
	.section .text.ReadConsoleA,"ax",@progbits
	.globl ReadConsoleA
	.type ReadConsoleA,@function
ReadConsoleA:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rcx
	call find_console_handle
	test rax, rax
	je .La7f17
	cmp dword ptr [rax + 24], 0
	je .La7f2f
.La7f17:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.La7f28:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.La7f2f:
	lea rdi, [rip + report_no_console_input]
	xor esi, esi
	mov edx, 4294967295
	call wait_until_condition_true
	mov eax, 1
	test rbx, rbx
	je .La7f28
	mov dword ptr [rbx], 0
	jmp .La7f28
	.size ReadConsoleA, . - ReadConsoleA
.endif

// Waits forever on wide console input, which never arrives.
.ifndef FROM_C_ReadConsoleW
	.section .text.ReadConsoleW,"ax",@progbits
	.globl ReadConsoleW
	.type ReadConsoleW,@function
ReadConsoleW:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rcx
	call find_console_handle
	test rax, rax
	je .La7f6d
	cmp dword ptr [rax + 24], 0
	je .La7f85
.La7f6d:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.La7f7e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.La7f85:
	lea rdi, [rip + report_no_console_input]
	xor esi, esi
	mov edx, 4294967295
	call wait_until_condition_true
	mov eax, 1
	test rbx, rbx
	je .La7f7e
	mov dword ptr [rbx], 0
	jmp .La7f7e
	.size ReadConsoleW, . - ReadConsoleW
.endif

// Reports that no console input is waiting.
.ifndef FROM_C_GetNumberOfConsoleInputEvents
	.section .text.GetNumberOfConsoleInputEvents,"ax",@progbits
	.globl GetNumberOfConsoleInputEvents
	.type GetNumberOfConsoleInputEvents,@function
GetNumberOfConsoleInputEvents:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_console_handle
	test rax, rax
	je .La7fca
	mov dword ptr [rbx], 0
	mov eax, 1
	jmp .La7fcc
.La7fca:
	xor eax, eax
.La7fcc:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetNumberOfConsoleInputEvents, . - GetNumberOfConsoleInputEvents
.endif

// Reports zero console input records.
.ifndef FROM_C_PeekConsoleInputW
	.section .text.PeekConsoleInputW,"ax",@progbits
	.globl PeekConsoleInputW
	.type PeekConsoleInputW,@function
PeekConsoleInputW:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rcx
	call find_console_handle
	test rax, rax
	je .La7ff3
	mov dword ptr [rbx], 0
	mov eax, 1
	jmp .La7ff5
.La7ff3:
	xor eax, eax
.La7ff5:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size PeekConsoleInputW, . - PeekConsoleInputW
.endif

// Waits forever for console input records.
.ifndef FROM_C_ReadConsoleInputW
	.section .text.ReadConsoleInputW,"ax",@progbits
	.globl ReadConsoleInputW
	.type ReadConsoleInputW,@function
ReadConsoleInputW:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rcx
	call find_console_handle
	test rax, rax
	je .La802f
	lea rdi, [rip + report_no_console_input]
	xor esi, esi
	mov edx, 4294967295
	call wait_until_condition_true
	mov dword ptr [rbx], 0
	mov eax, 1
	jmp .La8031
.La802f:
	xor eax, eax
.La8031:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size ReadConsoleInputW, . - ReadConsoleInputW
.endif

// Succeeds when the handle is a console handle.
.ifndef FROM_C_FlushConsoleInputBuffer
	.section .text.FlushConsoleInputBuffer,"ax",@progbits
	.globl FlushConsoleInputBuffer
	.type FlushConsoleInputBuffer,@function
FlushConsoleInputBuffer:
	push rbp
	mov rbp, rsp
	call find_console_handle
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size FlushConsoleInputBuffer, . - FlushConsoleInputBuffer
.endif

// Returns the stored console title as narrow text.
.ifndef FROM_C_GetConsoleTitleA
	.section .text.GetConsoleTitleA,"ax",@progbits
	.globl GetConsoleTitleA
	.type GetConsoleTitleA,@function
GetConsoleTitleA:
	push rbp
	mov rbp, rsp
	mov rdx, rdi
	mov rax, -1
	lea rcx, [rip + windows_kernel_byte_3bff70]
.La8062:
	cmp word ptr [rcx + 2*rax + 60], 0
	lea rax, [rax + 1]
	jne .La8062
	mov ecx, esi
	lea rdi, [rip + windows_kernel_data_3bffaa]
	mov rsi, rax
	pop rbp
	jmp convert_utf16_to_utf8_a7116
	.size GetConsoleTitleA, . - GetConsoleTitleA
.endif

// Copies the stored console title as UTF-16 into a limited buffer.
.ifndef FROM_C_GetConsoleTitleW
	.section .text.GetConsoleTitleW,"ax",@progbits
	.globl GetConsoleTitleW
	.type GetConsoleTitleW,@function
GetConsoleTitleW:
	push rbp
	mov rbp, rsp
	mov rdx, rdi
	mov rax, -1
	lea rcx, [rip + windows_kernel_byte_3bff70]
.La8095:
	cmp word ptr [rcx + 2*rax + 60], 0
	lea rax, [rax + 1]
	jne .La8095
	mov ecx, esi
	lea rdi, [rip + windows_kernel_data_3bffaa]
	mov rsi, rax
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_a80b3
inside_a80b3:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rcx
	mov rbx, rdx
	mov qword ptr [rbp - 48], 0
	test rsi, rsi
	je .La812e
	mov r12, rsi
	mov r13, rdi
	xor r15d, r15d
.La80dd:
	mov rdi, r13
	mov rsi, r12
	lea rdx, [rbp - 48]
	call decode_utf16_character
	cmp eax, 65536
	jb .La8119
	cmp r15, r14
	jae .La810c
	lea ecx, [rax + 67043328]
	shr ecx, 10
	add ecx, 4294957056
	mov word ptr [rbx + 2*r15], cx
.La810c:
	inc r15
	and eax, 1023
	or eax, 56320
.La8119:
	cmp r15, r14
	jae .La8123
	mov word ptr [rbx + 2*r15], ax
.La8123:
	inc r15
	cmp qword ptr [rbp - 48], r12
	jb .La80dd
	jmp .La8131
.La812e:
	xor r15d, r15d
.La8131:
	test r14, r14
	je .La8147
	lea rax, [r14 - 1]
	cmp r15, r14
	cmovb rax, r15
	mov word ptr [rbx + 2*rax], 0
.La8147:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size GetConsoleTitleW, . - GetConsoleTitleW
.endif

// Stores a narrow console title.
.ifndef FROM_C_SetConsoleTitleA
	.section .text.SetConsoleTitleA,"ax",@progbits
	.globl SetConsoleTitleA
	.type SetConsoleTitleA,@function
SetConsoleTitleA:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .La8197
	cmp byte ptr [rip + windows_kernel_byte_3bff70], 0
	je .La819e
	mov rsi, -1
.La8174:
	cmp byte ptr [rdi + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .La8174
	lea rdx, [rip + windows_kernel_data_3bffaa]
	mov ecx, 128
	call convert_utf8_to_utf16_a81b7
	mov eax, 1
	jmp .La81b0
.La8197:
	mov ebx, 87
	jmp .La81a3
.La819e:
	mov ebx, 6
.La81a3:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
.La81b0:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size SetConsoleTitleA, . - SetConsoleTitleA
.endif

// Stores a wide console title.
.ifndef FROM_C_SetConsoleTitleW
	.section .text.SetConsoleTitleW,"ax",@progbits
	.globl SetConsoleTitleW
	.type SetConsoleTitleW,@function
SetConsoleTitleW:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .La829c
	cmp byte ptr [rip + windows_kernel_byte_3bff70], 0
	je .La82a3
	mov rsi, -1
.La8278:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .La8278
	lea rdx, [rip + windows_kernel_data_3bffaa]
	mov ecx, 128
	call inside_a80b3
	mov eax, 1
	jmp .La82b5
.La829c:
	mov ebx, 87
	jmp .La82a8
.La82a3:
	mov ebx, 6
.La82a8:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
.La82b5:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size SetConsoleTitleW, . - SetConsoleTitleW
.endif

// Fills fixed screen size with the stored cursor and color.
.ifndef FROM_C_GetConsoleScreenBufferInfo
	.section .text.GetConsoleScreenBufferInfo,"ax",@progbits
	.globl GetConsoleScreenBufferInfo
	.type GetConsoleScreenBufferInfo,@function
GetConsoleScreenBufferInfo:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_console_handle
	test rax, rax
	je .La8302
	movzx eax, word ptr [rip + windows_kernel_short_3bffa4]
	mov ecx, dword ptr [rip + windows_kernel_int_3bffa6]
	mov edx, 1966200
	mov dword ptr [rbx], edx
	mov dword ptr [rbx + 4], ecx
	mov word ptr [rbx + 8], ax
	movabs rax, 8163285425717248
	mov qword ptr [rbx + 10], rax
	mov dword ptr [rbx + 18], edx
	mov eax, 1
	jmp .La8304
.La8302:
	xor eax, eax
.La8304:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetConsoleScreenBufferInfo, . - GetConsoleScreenBufferInfo
.endif

// Stores the console cursor position.
.ifndef FROM_C_SetConsoleCursorPosition
	.section .text.SetConsoleCursorPosition,"ax",@progbits
	.globl SetConsoleCursorPosition
	.type SetConsoleCursorPosition,@function
SetConsoleCursorPosition:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call find_console_handle
	test rax, rax
	je .La832a
	mov dword ptr [rip + windows_kernel_int_3bffa6], ebx
	mov eax, 1
	jmp .La832c
.La832a:
	xor eax, eax
.La832c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size SetConsoleCursorPosition, . - SetConsoleCursorPosition
.endif

// Returns a fixed visible cursor of size 25.
.ifndef FROM_C_GetConsoleCursorInfo
	.section .text.GetConsoleCursorInfo,"ax",@progbits
	.globl GetConsoleCursorInfo
	.type GetConsoleCursorInfo,@function
GetConsoleCursorInfo:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_console_handle
	test rax, rax
	je .La835a
	movabs rax, 4294967321
	mov qword ptr [rbx], rax
	mov eax, 1
	jmp .La835c
.La835a:
	xor eax, eax
.La835c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetConsoleCursorInfo, . - GetConsoleCursorInfo
.endif

// Fills a fixed console font description.
.ifndef FROM_C_GetCurrentConsoleFontEx
	.section .text.GetCurrentConsoleFontEx,"ax",@progbits
	.globl GetCurrentConsoleFontEx
	.type GetCurrentConsoleFontEx,@function
GetCurrentConsoleFontEx:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdx
	call find_console_handle
	test rax, rax
	je .La83c5
	mov qword ptr [rbx], 84
	mov dword ptr [rbx + 8], 1048584
	movabs rax, 1717986918454
	mov qword ptr [rbx + 12], rax
	movups xmm0, xmmword ptr [rip + windows_kernel_block_1bb860]
	movups xmmword ptr [rbx + 20], xmm0
	movups xmm0, xmmword ptr [rip + windows_kernel_block_1bb870]
	movups xmmword ptr [rbx + 36], xmm0
	movups xmm0, xmmword ptr [rip + windows_kernel_block_1bb880]
	movups xmmword ptr [rbx + 52], xmm0
	movups xmm0, xmmword ptr [rip + windows_kernel_block_1bb890]
	movups xmmword ptr [rbx + 68], xmm0
	mov eax, 1
	jmp .La83c7
.La83c5:
	xor eax, eax
.La83c7:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetCurrentConsoleFontEx, . - GetCurrentConsoleFontEx
.endif

// Pretends to fill console cells and reports the requested count.
.ifndef FROM_C_FillConsoleOutputCharacterW
	.section .text.FillConsoleOutputCharacterW,"ax",@progbits
	.globl FillConsoleOutputCharacterW
	.type FillConsoleOutputCharacterW,@function
FillConsoleOutputCharacterW:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, r8
	mov r14d, edx
	call find_console_handle
	test rax, rax
	je .La83f4
	mov eax, 1
	test rbx, rbx
	je .La83f6
	mov dword ptr [rbx], r14d
	jmp .La83f6
.La83f4:
	xor eax, eax
.La83f6:
	pop rbx
	pop r14
	pop rbp
	ret
	.size FillConsoleOutputCharacterW, . - FillConsoleOutputCharacterW
.endif

// Unsure: console routine that only returns success.
.ifndef FROM_C_accept_console_setting
	.section .text.accept_console_setting,"ax",@progbits
	.globl accept_console_setting
	.type accept_console_setting,@function
accept_console_setting:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size accept_console_setting, . - accept_console_setting
.endif

// Unsure: calls Sleep with its argument and returns success.
.ifndef FROM_C_sleep_then_succeed
	.section .text.sleep_then_succeed,"ax",@progbits
	.globl sleep_then_succeed
	.type sleep_then_succeed,@function
sleep_then_succeed:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, esi
	lea rdi, [rip + aSleep]
	call find_builtin_windows_function
	mov ecx, ebx
	call rax
	mov eax, 1
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size sleep_then_succeed, . - sleep_then_succeed
.endif

// Returns a table of names used by the function lookup.
.ifndef FROM_C_get_environment_export_table
	.section .text.get_environment_export_table,"ax",@progbits
	.globl get_environment_export_table
	.type get_environment_export_table,@function
get_environment_export_table:
	push rbp
	mov rbp, rsp
	call get_environment_array
	lea rax, [rip + windows_kernel_pointer_1f1db0]
	pop rbp
	ret
	.size get_environment_export_table, . - get_environment_export_table
.endif

// Returns the environment array, creating it on first use.
.ifndef FROM_C_get_environment_array
	.section .text.get_environment_array,"ax",@progbits
	.globl get_environment_array
	.type get_environment_array,@function
get_environment_array:
	mov rax, qword ptr [rip + long_3d7a20]
	test rax, rax
	.byte 0x74,0x01
	ret
	.size get_environment_array, . - get_environment_array
.endif

// Sets the 25 built in environment variables.
.ifndef FROM_C_fill_default_environment
	.section .text.fill_default_environment,"ax",@progbits
	.globl fill_default_environment
	.type fill_default_environment,@function
fill_default_environment:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor r14d, r14d
	lea r15, [rip + windows_kernel_pointer_1f1dc0]
.Lb9bd6:
	mov rbx, qword ptr [r14 + r15]
	mov rdi, rbx
	mov esi, 61
	call strchr
	lea rcx, [rax + 1]
	mov rdx, rax
	sub rdx, rbx
	mov edi, 4294967295
	mov rsi, rbx
	call store_environment_entry
	add r14, 8
	cmp r14, 200
	jne .Lb9bd6
	mov rax, qword ptr [rip + long_3d7a20]
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_default_environment, . - fill_default_environment
.endif

// Adds, replaces or removes one variable in both narrow and wide arrays.
.ifndef FROM_C_store_environment_entry
	.section .text.store_environment_entry,"ax",@progbits
	.globl store_environment_entry
	.type store_environment_entry,@function
store_environment_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r13, rdx
	mov qword ptr [rbp - 72], rsi
	mov r14d, edi
	mov qword ptr [rbp - 80], rcx
	mov rdi, rcx
	call strlen
	mov r15, rax
	lea r12, [rax + r13]
	lea rdi, [rax + r13]
	add rdi, 2
	mov qword ptr [rbp - 88], rdi
	call malloc_a8935
	mov rbx, rax
	lea rdi, [2*r12 + 4]
	call malloc_a8935
	test rbx, rbx
	je .Lb9e17
	test rax, rax
	je .Lb9e17
	mov qword ptr [rbp - 64], rax
	test r14d, r14d
	js .Lb9ccf
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 72]
	mov rdx, r13
	call memcpy_import
	mov byte ptr [rbx + r13], 61
	lea rdi, [rbx + r13]
	inc rdi
	inc r15
	mov rsi, qword ptr [rbp - 80]
	mov rdx, r15
	call memcpy_import
	inc r12
	mov rdi, rbx
	mov rsi, r12
	mov r15, qword ptr [rbp - 64]
	mov rdx, r15
	mov rcx, qword ptr [rbp - 88]
	call convert_utf8_to_utf16_a81b7
	jmp .Lb9dfa
.Lb9ccf:
	movsxd r14, dword ptr [rip + windows_kernel_int_3d7a28]
	inc r14
	movsxd rax, dword ptr [rip + windows_kernel_int_3d7a38]
	cmp r14d, eax
	jl .Lb9d8c
	lea rdi, [8*rax + 256]
	mov qword ptr [rbp - 48], rdi
	call malloc_a8935
	mov qword ptr [rbp - 56], rax
	mov rdi, qword ptr [rbp - 48]
	call malloc_a8935
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rax
	test rdx, rdx
	mov rax, qword ptr [rbp - 64]
	je .Lb9e17
	test rcx, rcx
	je .Lb9e17
	mov rsi, qword ptr [rip + long_3d7a20]
	test rsi, rsi
	je .Lb9d5f
	shl r14, 3
	mov qword ptr [rbp - 48], rcx
	mov rdi, qword ptr [rbp - 56]
	mov rdx, r14
	call memcpy_import
	mov rsi, qword ptr [rip + long_3d7a30]
	mov rdi, qword ptr [rbp - 48]
	mov rdx, r14
	call memcpy_import
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
.Lb9d5f:
	mov qword ptr [rip + long_3d7a20], rdx
	mov qword ptr [rip + long_3d7a30], rcx
	add dword ptr [rip + windows_kernel_int_3d7a38], 32
	movsxd rax, dword ptr [rip + windows_kernel_int_3d7a28]
	xor ecx, ecx
	mov qword ptr [rdx + 8*rax], rcx
	mov rdx, qword ptr [rip + long_3d7a30]
	mov qword ptr [rdx + 8*rax], rcx
.Lb9d8c:
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 72]
	mov rdx, r13
	call memcpy_import
	mov byte ptr [rbx + r13], 61
	lea rdi, [rbx + r13]
	inc rdi
	inc r15
	mov rsi, qword ptr [rbp - 80]
	mov rdx, r15
	call memcpy_import
	inc r12
	mov rdi, rbx
	mov rsi, r12
	mov r15, qword ptr [rbp - 64]
	mov rdx, r15
	mov rcx, qword ptr [rbp - 88]
	call convert_utf8_to_utf16_a81b7
	movsxd r14, dword ptr [rip + windows_kernel_int_3d7a28]
	lea rax, [r14 + 1]
	mov dword ptr [rip + windows_kernel_int_3d7a28], eax
	mov rax, qword ptr [rip + long_3d7a20]
	xor ecx, ecx
	mov qword ptr [rax + 8*r14 + 8], rcx
	mov rax, qword ptr [rip + long_3d7a30]
	mov qword ptr [rax + 8*r14 + 8], rcx
.Lb9dfa:
	mov rax, qword ptr [rip + long_3d7a20]
	movsxd rcx, r14d
	mov qword ptr [rax + 8*rcx], rbx
	mov rax, qword ptr [rip + long_3d7a30]
	mov qword ptr [rax + 8*rcx], r15
	mov al, 1
	jmp .Lb9e2c
.Lb9e17:
	mov rdi, rbx
	mov rbx, rax
	call free_a8957
	mov rdi, rbx
	call free_a8957
	xor eax, eax
.Lb9e2c:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + GetEnvironmentVariableA]
	jmp inside_434d7
	lea rax, [rip + GetEnvironmentVariableW]
	jmp inside_434d7
	lea rax, [rip + SetEnvironmentVariableA]
	jmp inside_434d7
	lea rax, [rip + SetEnvironmentVariableW]
	jmp inside_434d7
	lea rax, [rip + ExpandEnvironmentStringsA]
	jmp inside_434d7
	lea rax, [rip + ExpandEnvironmentStringsW]
	jmp inside_434d7
	lea rax, [rip + GetEnvironmentStringsW]
	jmp inside_434d7
	lea rax, [rip + GetEnvironmentStringsA]
	jmp inside_434d7
	lea rax, [rip + FreeEnvironmentStringsW]
	jmp inside_434d7
	lea rax, [rip + get_environ_variable_pointer]
	jmp inside_434d7
	lea rax, [rip + get_wenviron_variable_pointer]
	jmp inside_434d7
	lea rax, [rip + get_narrow_environment]
	jmp inside_434d7
	lea rax, [rip + get_wide_environment]
	jmp inside_434d7
	lea rax, [rip + getenv]
	jmp inside_434d7
	lea rax, [rip + _wgetenv]
	jmp inside_434d7
	lea rax, [rip + getenv_s]
	jmp inside_434d7
	lea rax, [rip + _wgetenv_s]
	jmp inside_434d7
	lea rax, [rip + _dupenv_s]
	jmp inside_434d7
	lea rax, [rip + _wdupenv_s]
	jmp inside_434d7
	lea rax, [rip + _putenv]
	jmp inside_434d7
	lea rax, [rip + _wputenv]
	jmp inside_434d7
	lea rax, [rip + _putenv_s]
	jmp inside_434d7
	lea rax, [rip + _wputenv_s]
	jmp inside_434d7
	lea rax, [rip + _searchenv_s]
	jmp inside_434d7
	lea rax, [rip + _wsearchenv_s]
	jmp inside_434d7
	lea rax, [rip + inside_bb36e]
	jmp inside_434d7
	lea rax, [rip + inside_bb5f0]
	jmp inside_434d7
	.size store_environment_entry, . - store_environment_entry
.endif

// Copies a variable's value into a narrow buffer.
.ifndef FROM_C_GetEnvironmentVariableA
	.section .text.GetEnvironmentVariableA,"ax",@progbits
	.globl GetEnvironmentVariableA
	.type GetEnvironmentVariableA,@function
GetEnvironmentVariableA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	mov r15d, edx
	mov r14, rsi
	mov rsi, rdi
	lea rbx, [rbp - 648]
	mov rdi, rbx
	call copy_narrow_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	call find_environment_value
	mov r12, rax
	call get_current_thread_block
	test r12, r12
	je .Lba019
	mov dword ptr [rax + 7820], 0
	mov rdi, r12
	call strlen
	mov rdi, r12
	mov rsi, rax
	xor edx, edx
	xor ecx, ecx
	call copy_utf8_text_bounded
	mov r13, rax
	test r14, r14
	je .Lba014
	mov r15d, r15d
	cmp r13, r15
	jae .Lba014
	mov rdi, r12
	call strlen
	mov rdi, r12
	mov rsi, rax
	mov rdx, r14
	mov rcx, r15
	call copy_utf8_text_bounded
	mov r13, rax
	jmp .Lba026
.Lba014:
	inc r13
	jmp .Lba026
.Lba019:
	mov dword ptr [rax + 7820], 203
	xor r13d, r13d
.Lba026:
	mov rdi, qword ptr [rbp - 48]
	cmp rdi, rbx
	je .Lba034
	call free_a8957
.Lba034:
	mov eax, r13d
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size GetEnvironmentVariableA, . - GetEnvironmentVariableA
.endif

// Returns the value of a variable, handling special names.
.ifndef FROM_C_find_environment_value
	.section .text.find_environment_value,"ax",@progbits
	.globl find_environment_value
	.type find_environment_value,@function
find_environment_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	test rdi, rdi
	je .Lba16e
	mov rbx, rdi
	call strlen
	test rax, rax
	je .Lba16e
	mov r14, rax
	mov rdi, rbx
	mov rsi, rax
	call find_environment_index
	test eax, eax
	js .Lba16e
	mov rcx, qword ptr [rip + long_3d7a20]
	mov eax, eax
	mov r15, qword ptr [rcx + 8*rax]
	lea rbx, [r15 + r14]
	inc rbx
	lea rsi, [rip + aCGoodloader_3]
	mov edx, 14
	mov rdi, rbx
	call strcasecmp
	test eax, eax
	jne .Lba170
	add r15, r14
	add r15, 15
	lea rsi, [rbp - 128]
	mov rdi, r15
	call normalize_file_path
	test al, al
	je .Lba170
	lea rdi, [rbp - 128]
	call create_virtual_folder
	jmp .Lba170
.Lba16e:
	xor ebx, ebx
.Lba170:
	mov rax, rbx
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_environment_value, . - find_environment_value
.endif

// Finds the array position of a variable name.
.ifndef FROM_C_find_environment_index
	.section .text.find_environment_index,"ax",@progbits
	.globl find_environment_index
	.type find_environment_index,@function
find_environment_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov qword ptr [rbp - 48], rdi
	call get_environment_array
	mov r12, rax
	mov r14d, dword ptr [rip + windows_kernel_int_3d7a28]
	mov eax, 4294967295
	test r14d, r14d
	jle .Lba1e0
	xor r15d, r15d
.Lba1af:
	mov r13, qword ptr [r12 + 8*r15]
	mov rdi, r13
	mov rsi, qword ptr [rbp - 48]
	mov rdx, rbx
	call strcasecmp
	test eax, eax
	jne .Lba1ce
	cmp byte ptr [r13 + rbx], 61
	je .Lba1dd
.Lba1ce:
	inc r15
	cmp r14, r15
	jne .Lba1af
	mov eax, 4294967295
	jmp .Lba1e0
.Lba1dd:
	mov eax, r15d
.Lba1e0:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_environment_index, . - find_environment_index
.endif

// Copies a variable's value into a wide buffer.
.ifndef FROM_C_GetEnvironmentVariableW
	.section .text.GetEnvironmentVariableW,"ax",@progbits
	.globl GetEnvironmentVariableW
	.type GetEnvironmentVariableW,@function
GetEnvironmentVariableW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	mov r15d, edx
	mov r14, rsi
	mov rsi, rdi
	lea rbx, [rbp - 648]
	mov rdi, rbx
	call copy_wide_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	call find_environment_value
	mov r12, rax
	call get_current_thread_block
	test r12, r12
	je .Lba288
	mov dword ptr [rax + 7820], 0
	mov rdi, r12
	call strlen
	mov rdi, r12
	mov rsi, rax
	xor edx, edx
	xor ecx, ecx
	call convert_utf8_to_utf16_a81b7
	mov r13, rax
	test r14, r14
	je .Lba283
	mov r15d, r15d
	cmp r13, r15
	jae .Lba283
	mov rdi, r12
	call strlen
	mov rdi, r12
	mov rsi, rax
	mov rdx, r14
	mov rcx, r15
	call convert_utf8_to_utf16_a81b7
	mov r13, rax
	jmp .Lba295
.Lba283:
	inc r13
	jmp .Lba295
.Lba288:
	mov dword ptr [rax + 7820], 203
	xor r13d, r13d
.Lba295:
	mov rdi, qword ptr [rbp - 48]
	cmp rdi, rbx
	je .Lba2a3
	call free_a8957
.Lba2a3:
	mov eax, r13d
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size GetEnvironmentVariableW, . - GetEnvironmentVariableW
.endif

// Sets or removes a variable from narrow text.
.ifndef FROM_C_SetEnvironmentVariableA
	.section .text.SetEnvironmentVariableA,"ax",@progbits
	.globl SetEnvironmentVariableA
	.type SetEnvironmentVariableA,@function
SetEnvironmentVariableA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 1216
	mov r15, rsi
	mov rsi, rdi
	lea rbx, [rbp - 640]
	mov rdi, rbx
	call copy_narrow_argument_to_utf8
	lea r14, [rbp - 1248]
	mov rdi, r14
	mov rsi, r15
	call copy_narrow_argument_to_utf8
	mov rsi, qword ptr [r14 + 600]
	test r15, r15
	je .Lba3bd
	test rsi, rsi
	jne .Lba3bd
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	xor r15d, r15d
	jmp .Lba3e8
.Lba3bd:
	mov rdi, qword ptr [rbp - 40]
	call set_environment_value
	mov r15d, eax
	xor eax, eax
	test r15b, r15b
	mov r12d, 87
	cmovne r12d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r12d
	movzx r15d, r15b
.Lba3e8:
	mov rdi, qword ptr [rbp - 648]
	cmp rdi, r14
	je .Lba3f9
	call free_a8957
.Lba3f9:
	mov rdi, qword ptr [rbp - 40]
	cmp rdi, rbx
	je .Lba407
	call free_a8957
.Lba407:
	mov eax, r15d
	add rsp, 1216
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size SetEnvironmentVariableA, . - SetEnvironmentVariableA
.endif

// Validates a name and sets or removes the variable.
.ifndef FROM_C_set_environment_value
	.section .text.set_environment_value,"ax",@progbits
	.globl set_environment_value
	.type set_environment_value,@function
set_environment_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Lba44f
	mov rbx, rsi
	mov r14, rdi
	call strlen
	test rax, rax
	je .Lba44f
	mov r15, rax
	lea rdi, [r14 + 1]
	mov esi, 61
	call strchr
	test rax, rax
	je .Lba45e
.Lba44f:
	xor ebx, ebx
.Lba451:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lba45e:
	mov rdi, r14
	mov rsi, r15
	call find_environment_index
	test rbx, rbx
	je .Lba488
	mov edi, eax
	mov rsi, r14
	mov rdx, r15
	mov rcx, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp store_environment_entry
.Lba488:
	mov bl, 1
	test eax, eax
	js .Lba451
	mov ecx, dword ptr [rip + windows_kernel_int_3d7a28]
	lea edx, [rcx - 1]
	mov dword ptr [rip + windows_kernel_int_3d7a28], edx
	sub ecx, eax
	movsxd r14, ecx
	mov rcx, qword ptr [rip + long_3d7a20]
	mov r15d, eax
	lea rdi, [rcx + 8*r15]
	lea rsi, [rcx + 8*r15]
	add rsi, 8
	shl r14, 3
	mov rdx, r14
	call memmove
	mov rax, qword ptr [rip + long_3d7a30]
	lea rdi, [rax + 8*r15]
	lea rsi, [rax + 8*r15]
	add rsi, 8
	mov rdx, r14
	call memmove
	jmp .Lba451
	.size set_environment_value, . - set_environment_value
.endif

// Sets or removes a variable from wide text.
.ifndef FROM_C_SetEnvironmentVariableW
	.section .text.SetEnvironmentVariableW,"ax",@progbits
	.globl SetEnvironmentVariableW
	.type SetEnvironmentVariableW,@function
SetEnvironmentVariableW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 1216
	mov r15, rsi
	mov rsi, rdi
	lea rbx, [rbp - 640]
	mov rdi, rbx
	call copy_wide_argument_to_utf8
	lea r14, [rbp - 1248]
	mov rdi, r14
	mov rsi, r15
	call copy_wide_argument_to_utf8
	mov rsi, qword ptr [r14 + 600]
	test r15, r15
	je .Lba542
	test rsi, rsi
	jne .Lba542
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	xor r15d, r15d
	jmp .Lba56d
.Lba542:
	mov rdi, qword ptr [rbp - 40]
	call set_environment_value
	mov r15d, eax
	xor eax, eax
	test r15b, r15b
	mov r12d, 87
	cmovne r12d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r12d
	movzx r15d, r15b
.Lba56d:
	mov rdi, qword ptr [rbp - 648]
	cmp rdi, r14
	je .Lba57e
	call free_a8957
.Lba57e:
	mov rdi, qword ptr [rbp - 40]
	cmp rdi, rbx
	je .Lba58c
	call free_a8957
.Lba58c:
	mov eax, r15d
	add rsp, 1216
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size SetEnvironmentVariableW, . - SetEnvironmentVariableW
.endif

// Replaces variable names between percent signs in narrow text.
.ifndef FROM_C_ExpandEnvironmentStringsA
	.section .text.ExpandEnvironmentStringsA,"ax",@progbits
	.globl ExpandEnvironmentStringsA
	.type ExpandEnvironmentStringsA,@function
ExpandEnvironmentStringsA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 776
	mov ebx, edx
	mov r14, rsi
	mov rsi, rdi
	lea r12, [rbp - 816]
	mov rdi, r12
	call copy_narrow_argument_to_utf8
	test r14, r14
	mov qword ptr [rbp - 72], rbx
	mov r15d, ebx
	mov qword ptr [rbp - 64], r15
	cmove r15, r14
	mov rbx, qword ptr [r12 + 600]
	xor r12d, r12d
	test rbx, rbx
	je .Lba808
.Lba5f0:
	movzx eax, byte ptr [rbx]
	cmp eax, 37
	mov qword ptr [rbp - 56], rbx
	je .Lba609
	test eax, eax
	jne .Lba728
	jmp .Lba808
.Lba609:
	lea r13, [rbx + 1]
	mov rdi, r13
	mov esi, 37
	call strchr
	not rbx
	add rbx, rax
	test rax, rax
	cmove rbx, rax
	lea rcx, [rbx - 1]
	cmp rcx, 126
	ja .Lba728
	mov qword ptr [rbp - 80], rax
	lea rdi, [rbp - 208]
	mov rsi, r13
	mov rdx, rbx
	call memcpy_import
	mov byte ptr [rbp + rbx - 208], 0
	lea rdi, [rbp - 208]
	call find_environment_value
	test rax, rax
	je .Lba728
	mov r13, rax
	mov rdi, rax
	call strlen
	mov qword ptr [rbp - 48], 0
	test rax, rax
	je .Lba71c
	mov rbx, rax
.Lba687:
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rbp - 48]
	call decode_utf8_character
	cmp eax, 127
	ja .Lba6a9
	cmp r12, r15
	jae .Lba6a4
	mov byte ptr [r14 + r12], al
.Lba6a4:
	inc r12
	jmp .Lba712
.Lba6a9:
	cmp eax, 65536
	mov edx, 3
	sbb edx, 0
	cmp eax, 2048
	mov ecx, 1
	cmovb edx, ecx
	cmp r12, r15
	jae .Lba6e1
	mov esi, 32640
	mov ecx, edx
	shr esi, cl
	lea ecx, [rdx + rdx]
	lea ecx, [rcx + 2*rcx]
	mov edi, eax
	shr edi, cl
	or edi, esi
	mov byte ptr [r14 + r12], dil
.Lba6e1:
	inc r12
	mov esi, edx
	inc esi
	lea ecx, [rdx + 2*rdx]
	lea ecx, [2*rcx - 6]
.Lba6f2:
	cmp r12, r15
	jae .Lba705
	mov edx, eax
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [r14 + r12], dl
.Lba705:
	inc r12
	dec esi
	add ecx, -6
	cmp esi, 1
	ja .Lba6f2
.Lba712:
	cmp qword ptr [rbp - 48], rbx
	jb .Lba687
.Lba71c:
	mov rbx, qword ptr [rbp - 80]
	inc rbx
	jmp .Lba5f0
.Lba728:
	mov rbx, qword ptr [rbp - 56]
	lea rdi, [rbx + 1]
	mov esi, 37
	call strchr
	test rax, rax
	je .Lba747
	mov r13, rax
	sub r13, rbx
	jmp .Lba752
.Lba747:
	mov rdi, rbx
	call strlen
	mov r13, rax
.Lba752:
	lea rbx, [rbp - 48]
	mov qword ptr [rbp - 48], 0
	test r13, r13
	je .Lba7fc
.Lba767:
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r13
	mov rdx, rbx
	call decode_utf8_character
	cmp eax, 127
	ja .Lba789
	cmp r12, r15
	jae .Lba784
	mov byte ptr [r14 + r12], al
.Lba784:
	inc r12
	jmp .Lba7f2
.Lba789:
	cmp eax, 65536
	mov edx, 3
	sbb edx, 0
	cmp eax, 2048
	mov ecx, 1
	cmovb edx, ecx
	cmp r12, r15
	jae .Lba7c1
	mov esi, 32640
	mov ecx, edx
	shr esi, cl
	lea ecx, [rdx + rdx]
	lea ecx, [rcx + 2*rcx]
	mov edi, eax
	shr edi, cl
	or edi, esi
	mov byte ptr [r14 + r12], dil
.Lba7c1:
	inc r12
	mov esi, edx
	inc esi
	lea ecx, [rdx + 2*rdx]
	lea ecx, [2*rcx - 6]
.Lba7d2:
	cmp r12, r15
	jae .Lba7e5
	mov edx, eax
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [r14 + r12], dl
.Lba7e5:
	inc r12
	dec esi
	add ecx, -6
	cmp esi, 1
	ja .Lba7d2
.Lba7f2:
	cmp qword ptr [rbp - 48], r13
	jb .Lba767
.Lba7fc:
	mov rbx, qword ptr [rbp - 56]
	add rbx, r13
	jmp .Lba5f0
.Lba808:
	cmp r12, r15
	jae .Lba812
	mov byte ptr [r14 + r12], 0
.Lba812:
	inc r12
	mov rax, qword ptr [rbp - 72]
	test eax, eax
	je .Lba82f
	cmp r12, qword ptr [rbp - 64]
	jbe .Lba82f
	test r14, r14
	je .Lba82f
	dec eax
	mov byte ptr [r14 + rax], 0
.Lba82f:
	mov rdi, qword ptr [rbp - 216]
	lea rax, [rbp - 816]
	cmp rdi, rax
	je .Lba847
	call free_a8957
.Lba847:
	mov eax, r12d
	add rsp, 776
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size ExpandEnvironmentStringsA, . - ExpandEnvironmentStringsA
.endif

// Replaces variable names between percent signs in wide text.
.ifndef FROM_C_ExpandEnvironmentStringsW
	.section .text.ExpandEnvironmentStringsW,"ax",@progbits
	.globl ExpandEnvironmentStringsW
	.type ExpandEnvironmentStringsW,@function
ExpandEnvironmentStringsW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 776
	mov ebx, edx
	mov r14, rsi
	mov rsi, rdi
	lea r12, [rbp - 816]
	mov rdi, r12
	call copy_wide_argument_to_utf8
	test r14, r14
	mov qword ptr [rbp - 64], rbx
	mov eax, ebx
	mov r15, rax
	cmove r15, r14
	mov rbx, qword ptr [r12 + 600]
	test rbx, rbx
	mov qword ptr [rbp - 56], rax
	je .Lbaa25
	xor r12d, r12d
.Lba8af:
	movzx eax, byte ptr [rbx]
	cmp eax, 37
	je .Lba8c4
	test eax, eax
	jne .Lba99b
	jmp .Lbaa28
.Lba8c4:
	lea rdi, [rbx + 1]
	mov qword ptr [rbp - 80], rdi
	mov esi, 37
	call strchr
	mov r13, rbx
	not r13
	add r13, rax
	test rax, rax
	mov qword ptr [rbp - 72], rax
	cmove r13, rax
	lea rax, [r13 - 1]
	cmp rax, 126
	ja .Lba99b
	lea rdi, [rbp - 208]
	mov rsi, qword ptr [rbp - 80]
	mov rdx, r13
	call memcpy_import
	mov byte ptr [rbp + r13 - 208], 0
	lea rdi, [rbp - 208]
	call find_environment_value
	test rax, rax
	je .Lba99b
	mov r13, rax
	mov rdi, rax
	call strlen
	mov qword ptr [rbp - 48], 0
	test rax, rax
	je .Lba98f
	mov rbx, rax
.Lba940:
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rbp - 48]
	call decode_utf8_character
	cmp eax, 65536
	jb .Lba97c
	cmp r12, r15
	jae .Lba96f
	lea ecx, [rax + 67043328]
	shr ecx, 10
	add ecx, 4294957056
	mov word ptr [r14 + 2*r12], cx
.Lba96f:
	inc r12
	and eax, 1023
	or eax, 56320
.Lba97c:
	cmp r12, r15
	jae .Lba986
	mov word ptr [r14 + 2*r12], ax
.Lba986:
	inc r12
	cmp qword ptr [rbp - 48], rbx
	jb .Lba940
.Lba98f:
	mov rbx, qword ptr [rbp - 72]
	inc rbx
	jmp .Lba8af
.Lba99b:
	lea rdi, [rbx + 1]
	mov esi, 37
	call strchr
	test rax, rax
	je .Lba9b6
	mov r13, rax
	sub r13, rbx
	jmp .Lba9c1
.Lba9b6:
	mov rdi, rbx
	call strlen
	mov r13, rax
.Lba9c1:
	mov qword ptr [rbp - 48], 0
	test r13, r13
	je .Lbaa1d
.Lba9ce:
	mov rdi, rbx
	mov rsi, r13
	lea rdx, [rbp - 48]
	call decode_utf8_character
	cmp eax, 65536
	jb .Lbaa0a
	cmp r12, r15
	jae .Lba9fd
	lea ecx, [rax + 67043328]
	shr ecx, 10
	add ecx, 4294957056
	mov word ptr [r14 + 2*r12], cx
.Lba9fd:
	inc r12
	and eax, 1023
	or eax, 56320
.Lbaa0a:
	cmp r12, r15
	jae .Lbaa14
	mov word ptr [r14 + 2*r12], ax
.Lbaa14:
	inc r12
	cmp qword ptr [rbp - 48], r13
	jb .Lba9ce
.Lbaa1d:
	add rbx, r13
	jmp .Lba8af
.Lbaa25:
	xor r12d, r12d
.Lbaa28:
	cmp r12, r15
	mov rax, qword ptr [rbp - 64]
	jae .Lbaa38
	mov word ptr [r14 + 2*r12], 0
.Lbaa38:
	inc r12
	test eax, eax
	je .Lbaa53
	cmp r12, qword ptr [rbp - 56]
	jbe .Lbaa53
	test r14, r14
	je .Lbaa53
	dec eax
	mov word ptr [r14 + 2*rax], 0
.Lbaa53:
	mov rdi, qword ptr [rbp - 216]
	lea rax, [rbp - 816]
	cmp rdi, rax
	je .Lbaa6b
	call free_a8957
.Lbaa6b:
	mov eax, r12d
	add rsp, 776
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size ExpandEnvironmentStringsW, . - ExpandEnvironmentStringsW
.endif

// Returns all variables as one wide block.
.ifndef FROM_C_GetEnvironmentStringsW
	.section .text.GetEnvironmentStringsW,"ax",@progbits
	.globl GetEnvironmentStringsW
	.type GetEnvironmentStringsW,@function
GetEnvironmentStringsW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	call get_environment_array
	mov r15, qword ptr [rax]
	test r15, r15
	je .Lbaad2
	mov r14, rax
	add r14, 8
	mov ebx, 1
.Lbaaa7:
	mov rdi, r15
	call strlen
	mov rdi, r15
	mov rsi, rax
	xor edx, edx
	xor ecx, ecx
	call convert_utf8_to_utf16_a81b7
	add rbx, rax
	inc rbx
	mov r15, qword ptr [r14]
	add r14, 8
	test r15, r15
	jne .Lbaaa7
	jmp .Lbaad7
.Lbaad2:
	mov ebx, 1
.Lbaad7:
	lea rdi, [2*rbx + 2]
	call malloc_a8935
	mov r14, rax
	call get_environment_array
	test r14, r14
	je .Lbab3b
	mov r15, rax
	mov r13, qword ptr [rax]
	mov r12, r14
	test r13, r13
	je .Lbab33
	add r15, 8
	mov r12, r14
.Lbab06:
	mov rdi, r13
	call strlen
	mov rdi, r13
	mov rsi, rax
	mov rdx, r12
	mov rcx, rbx
	call convert_utf8_to_utf16_a81b7
	lea r12, [r12 + 2*rax]
	add r12, 2
	mov r13, qword ptr [r15]
	add r15, 8
	test r13, r13
	jne .Lbab06
.Lbab33:
	mov dword ptr [r12], 0
.Lbab3b:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size GetEnvironmentStringsW, . - GetEnvironmentStringsW
.endif

// Returns all variables as one narrow block.
.ifndef FROM_C_GetEnvironmentStringsA
	.section .text.GetEnvironmentStringsA,"ax",@progbits
	.globl GetEnvironmentStringsA
	.type GetEnvironmentStringsA,@function
GetEnvironmentStringsA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	call get_environment_array
	mov r15, qword ptr [rax]
	test r15, r15
	je .Lbab9f
	mov r14, rax
	add r14, 8
	mov ebx, 1
.Lbab74:
	mov rdi, r15
	call strlen
	mov rdi, r15
	mov rsi, rax
	xor edx, edx
	xor ecx, ecx
	call copy_utf8_text_bounded
	add rbx, rax
	inc rbx
	mov r15, qword ptr [r14]
	add r14, 8
	test r15, r15
	jne .Lbab74
	jmp .Lbaba4
.Lbab9f:
	mov ebx, 1
.Lbaba4:
	lea rdi, [rbx + 1]
	call malloc_a8935
	mov r14, rax
	call get_environment_array
	test r14, r14
	je .Lbac01
	mov r15, rax
	mov r13, qword ptr [rax]
	mov r12, r14
	test r13, r13
	je .Lbabfa
	add r15, 8
	mov r12, r14
.Lbabcf:
	mov rdi, r13
	call strlen
	mov rdi, r13
	mov rsi, rax
	mov rdx, r12
	mov rcx, rbx
	call copy_utf8_text_bounded
	add r12, rax
	inc r12
	mov r13, qword ptr [r15]
	add r15, 8
	test r13, r13
	jne .Lbabcf
.Lbabfa:
	mov word ptr [r12], 0
.Lbac01:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size GetEnvironmentStringsA, . - GetEnvironmentStringsA
.endif

// Returns success.
.ifndef FROM_C_FreeEnvironmentStringsW
	.section .text.FreeEnvironmentStringsW,"ax",@progbits
	.globl FreeEnvironmentStringsW
	.type FreeEnvironmentStringsW,@function
FreeEnvironmentStringsW:
	push rbp
	mov rbp, rsp
	call free_a8957
	mov eax, 1
	pop rbp
	ret
	.size FreeEnvironmentStringsW, . - FreeEnvironmentStringsW
.endif

// Returns a table of names used by the function lookup.
.ifndef FROM_C_get_system_info_export_table
	.section .text.get_system_info_export_table,"ax",@progbits
	.globl get_system_info_export_table
	.type get_system_info_export_table,@function
get_system_info_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_kernel_pointer_1f20a0]
	pop rbp
	ret
	lea rax, [rip + GetVersion]
	jmp inside_434d7
	lea rax, [rip + GetVersionExW]
	jmp inside_434d7
	lea rax, [rip + GetVersionExA]
	jmp inside_434d7
	lea rax, [rip + RtlGetVersion]
	jmp inside_434d7
	.size get_system_info_export_table, . - get_system_info_export_table
.endif

// Adds a comparison to a version condition mask.
.ifndef FROM_C_VerSetConditionMask
	.section .text.VerSetConditionMask,"ax",@progbits
	.globl VerSetConditionMask
	.type VerSetConditionMask,@function
VerSetConditionMask:
	push rbp
	mov rbp, rsp
	mov rax, rcx
	and r8b, 7
	movzx r8d, r8b
	xor ecx, ecx
	xor r9d, r9d
.Lbb8b8:
	mov r10, r8
	shl r10, cl
	bt edx, r9d
	mov r11d, 0
	cmovb r11, r10
	or rax, r11
	inc r9
	add rcx, 3
	cmp r9, 8
	jne .Lbb8b8
	pop rbp
	ret
	lea rax, [rip + VerifyVersionInfoW]
	jmp inside_434d7
	lea rax, [rip + VerifyVersionInfoA]
	jmp inside_434d7
	lea rax, [rip + report_record_length_48]
	jmp inside_434d7
	lea rax, [rip + IsWow64Process]
	jmp inside_434d7
	lea rax, [rip + IsWow64Process2]
	jmp inside_434d7
	lea rax, [rip + GetComputerNameW]
	jmp inside_434d7
	lea rax, [rip + GetComputerNameA]
	jmp inside_434d7
	lea rax, [rip + GetComputerNameExW]
	jmp inside_434d7
	lea rax, [rip + GetComputerNameExA]
	jmp inside_434d7
	lea rax, [rip + GetLogicalProcessorInformation]
	jmp inside_434d7
	lea rax, [rip + GetLogicalProcessorInformationEx]
	jmp inside_434d7
	lea rax, [rip + report_zero_node_value]
	jmp inside_434d7
	lea rax, [rip + clear_optional_output]
	jmp inside_434d7
	inc ecx
	mov eax, 1
	cmp cx, 2
	jb inside_bba25
	.size VerSetConditionMask, . - VerSetConditionMask
.endif

// Unsure: fails with invalid parameter.
.ifndef FROM_C_refuse_system_query_first
	.section .text.refuse_system_query_first,"ax",@progbits
	.globl refuse_system_query_first
	.type refuse_system_query_first,@function
refuse_system_query_first:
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
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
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
	.globl inside_bba25
inside_bba25:
	ret
	.size refuse_system_query_first, . - refuse_system_query_first
.endif

// Returns one processor group.
.ifndef FROM_C_GetActiveProcessorGroupCount
	.section .text.GetActiveProcessorGroupCount,"ax",@progbits
	.globl GetActiveProcessorGroupCount
	.type GetActiveProcessorGroupCount,@function
GetActiveProcessorGroupCount:
	push rbp
	mov rbp, rsp
	mov ax, 1
	pop rbp
	ret
	lea rax, [rip + GetNumaHighestNodeNumber]
	jmp inside_434d7
	test cl, cl
	.byte 0x75,0x12
	test rdx, rdx
	.byte 0x74,0x0d
	mov qword ptr [rdx], 1
	mov eax, 1
	ret
	.size GetActiveProcessorGroupCount, . - GetActiveProcessorGroupCount
.endif

// Unsure: fails with invalid parameter.
.ifndef FROM_C_refuse_system_query_second
	.section .text.refuse_system_query_second,"ax",@progbits
	.globl refuse_system_query_second
	.type refuse_system_query_second,@function
refuse_system_query_second:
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
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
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
	test cl, cl
	.byte 0x75,0x0e
	test rdx, rdx
	.byte 0x74,0x09
	mov byte ptr [rdx], 0
	mov eax, 1
	ret
	.size refuse_system_query_second, . - refuse_system_query_second
.endif

// Unsure: fails with invalid parameter.
.ifndef FROM_C_refuse_system_query_third
	.section .text.refuse_system_query_third,"ax",@progbits
	.globl refuse_system_query_third
	.type refuse_system_query_third,@function
refuse_system_query_third:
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
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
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
	lea rax, [rip + GetProcessAffinityMask]
	jmp inside_434d7
	lea rax, [rip + SetProcessAffinityMask]
	jmp inside_434d7
	lea rax, [rip + SetThreadAffinityMask]
	jmp inside_434d7
	lea rax, [rip + return_thirty_two]
	jmp inside_434d7
	lea rax, [rip + GetThreadPriorityBoost]
	jmp inside_434d7
	lea rax, [rip + SetThreadPriorityBoost]
	jmp inside_434d7
	lea rax, [rip + SetThreadIdealProcessor]
	jmp inside_434d7
	lea rax, [rip + SetThreadIdealProcessorEx]
	jmp inside_434d7
	lea rax, [rip + GetThreadDescription]
	jmp inside_434d7
	lea rax, [rip + check_current_process_handle]
	jmp inside_434d7
	.size refuse_system_query_third, . - refuse_system_query_third
.endif

// Returns Windows 10.0 build 22631.
.ifndef FROM_C_GetVersion
	.section .text.GetVersion,"ax",@progbits
	.globl GetVersion
	.type GetVersion,@function
GetVersion:
	push rbp
	mov rbp, rsp
	mov eax, 1483145226
	pop rbp
	ret
	.size GetVersion, . - GetVersion
.endif

// Fills the wide version record.
.ifndef FROM_C_GetVersionExW
	.section .text.GetVersionExW,"ax",@progbits
	.globl GetVersionExW
	.type GetVersionExW,@function
GetVersionExW:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .Lbbded
	mov rbx, rdi
	mov r14d, dword ptr [rdi]
	mov eax, r14d
	or eax, 8
	cmp eax, 284
	jne .Lbbded
	mov rdi, rbx
	xor esi, esi
	mov rdx, r14
	call memset
	mov dword ptr [rbx], r14d
	movaps xmm0, xmmword ptr [rip + windows_kernel_block_16b130]
	movups xmmword ptr [rbx + 4], xmm0
	mov eax, 1
	cmp r14d, 284
	jne .Lbbdfe
	mov word ptr [rbx + 280], 256
	mov byte ptr [rbx + 282], 1
	jmp .Lbbdfe
.Lbbded:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lbbdfe:
	pop rbx
	pop r14
	pop rbp
	ret
	.size GetVersionExW, . - GetVersionExW
.endif

// Fills the narrow version record.
.ifndef FROM_C_GetVersionExA
	.section .text.GetVersionExA,"ax",@progbits
	.globl GetVersionExA
	.type GetVersionExA,@function
GetVersionExA:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .Lbbe5d
	mov rbx, rdi
	mov r14d, dword ptr [rdi]
	mov eax, r14d
	or eax, 8
	cmp eax, 156
	jne .Lbbe5d
	mov rdi, rbx
	xor esi, esi
	mov rdx, r14
	call memset
	mov dword ptr [rbx], r14d
	movaps xmm0, xmmword ptr [rip + windows_kernel_block_16b130]
	movups xmmword ptr [rbx + 4], xmm0
	mov eax, 1
	cmp r14d, 156
	jne .Lbbe6e
	mov word ptr [rbx + 152], 256
	mov byte ptr [rbx + 154], 1
	jmp .Lbbe6e
.Lbbe5d:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lbbe6e:
	pop rbx
	pop r14
	pop rbp
	ret
	.size GetVersionExA, . - GetVersionExA
.endif

// Fills the version record and returns a status code.
.ifndef FROM_C_RtlGetVersion
	.section .text.RtlGetVersion,"ax",@progbits
	.globl RtlGetVersion
	.type RtlGetVersion,@function
RtlGetVersion:
	push rbp
	mov rbp, rsp
	call GetVersionExW
	xor ecx, ecx
	test eax, eax
	mov eax, 3221225485
	cmovne eax, ecx
	pop rbp
	ret
	.size RtlGetVersion, . - RtlGetVersion
.endif

// Compares the pretended Windows version with a wanted one.
.ifndef FROM_C_VerifyVersionInfoW
	.section .text.VerifyVersionInfoW,"ax",@progbits
	.globl VerifyVersionInfoW
	.type VerifyVersionInfoW,@function
VerifyVersionInfoW:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	test rdi, rdi
	je .Lbc00e
	test esi, esi
	je .Lbc00e
	test rdx, rdx
	je .Lbc00e
	movabs rax, 97199404875780
	mov qword ptr [rbp - 48], rax
	mov eax, dword ptr [rdi + 12]
	mov dword ptr [rbp - 40], eax
	movabs rax, 8589934600
	mov qword ptr [rbp - 36], rax
	mov eax, dword ptr [rdi + 16]
	mov dword ptr [rbp - 28], eax
	movabs rax, 4294967424
	mov qword ptr [rbp - 24], rax
	movzx eax, byte ptr [rdi + 282]
	mov dword ptr [rbp - 16], eax
	mov eax, 8
	lea r8, [rip + jpt_BBF2D]
.Lbbef8:
	mov ecx, dword ptr [rbp + rax - 56]
	test ecx, esi
	je .Lbbf61
	bsf ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov r9, rdx
	shr r9, cl
	and r9d, 7
	dec r9d
	cmp r9d, 4
	ja .Lbc078
	mov ecx, dword ptr [rbp + rax - 52]
	mov r10d, dword ptr [rbp + rax - 48]
	movsxd r9, dword ptr [r8 + 4*r9]
	add r9, r8
	jmp r9
	cmp ecx, r10d
	je .Lbbf61
	jmp .Lbc078
	cmp ecx, r10d
	jbe .Lbbf61
	jmp .Lbc078
	cmp ecx, r10d
	jae .Lbbf61
	jmp .Lbc078
	cmp ecx, r10d
	jb .Lbbf61
	jmp .Lbc078
	cmp ecx, r10d
	jbe .Lbc078
.Lbbf61:
	add rax, 12
	cmp rax, 44
	jne .Lbbef8
	test sil, 64
	jne .Lbc01f
.Lbbf75:
	movabs rax, 42949672962
	mov qword ptr [rbp - 96], rax
	mov eax, dword ptr [rdi + 4]
	mov dword ptr [rbp - 88], eax
	mov qword ptr [rbp - 84], 1
	mov eax, dword ptr [rdi + 8]
	mov dword ptr [rbp - 76], eax
	mov qword ptr [rbp - 72], 32
	movzx eax, word ptr [rdi + 276]
	mov dword ptr [rbp - 64], eax
	mov qword ptr [rbp - 60], 16
	movzx eax, word ptr [rdi + 278]
	mov dword ptr [rbp - 52], eax
	xor edi, edi
	mov eax, 8
.Lbbfc2:
	mov ecx, dword ptr [rbp + rax - 104]
	test ecx, esi
	je .Lbbfee
	bsf ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov r8, rdx
	shr r8, cl
	and r8d, 7
	test edi, edi
	cmove edi, r8d
	mov ecx, dword ptr [rbp + rax - 100]
	mov r8d, dword ptr [rbp + rax - 96]
	cmp ecx, r8d
	jne .Lbc04b
.Lbbfee:
	add rax, 12
	cmp rax, 56
	jne .Lbbfc2
	cmp edi, 6
	jae .Lbc078
	mov eax, 1
	mov ecx, 43
	bt ecx, edi
	jae .Lbc078
	jmp .Lbc089
.Lbc00e:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lbc087
.Lbc01f:
	movzx ecx, word ptr [rdi + 280]
	mov eax, ecx
	and eax, 256
	mov r8d, edx
	and r8d, 1835008
	cmp r8d, 1572864
	jne .Lbc06f
	cmp ax, cx
	je .Lbbf75
	jmp .Lbc078
.Lbc04b:
	add edi, -2
	cmp edi, 3
	ja .Lbc078
	lea rax, [rip + jpt_BC061]
	movsxd rdx, dword ptr [rax + 4*rdi]
	add rdx, rax
	jmp rdx
	mov eax, 1
	cmp ecx, r8d
	jbe .Lbc078
	jmp .Lbc089
.Lbc06f:
	test ax, ax
	jne .Lbbf75
.Lbc078:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1150
.Lbc087:
	xor eax, eax
.Lbc089:
	add rsp, 96
	pop rbp
	ret
	mov eax, 1
	cmp ecx, r8d
	jae .Lbc078
	jmp .Lbc089
	mov eax, 1
	cmp ecx, r8d
	ja .Lbc078
	jmp .Lbc089
	mov eax, 1
	cmp ecx, r8d
	jb .Lbc078
	jmp .Lbc089
	.size VerifyVersionInfoW, . - VerifyVersionInfoW
.endif

// Narrow form of the version comparison.
.ifndef FROM_C_VerifyVersionInfoA
	.section .text.VerifyVersionInfoA,"ax",@progbits
	.globl VerifyVersionInfoA
	.type VerifyVersionInfoA,@function
VerifyVersionInfoA:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	test rdi, rdi
	je .Lbc237
	test esi, esi
	je .Lbc237
	test rdx, rdx
	je .Lbc237
	movabs rax, 97199404875780
	mov qword ptr [rbp - 48], rax
	mov eax, dword ptr [rdi + 12]
	mov dword ptr [rbp - 40], eax
	movabs rax, 8589934600
	mov qword ptr [rbp - 36], rax
	mov eax, dword ptr [rdi + 16]
	mov dword ptr [rbp - 28], eax
	movabs rax, 4294967424
	mov qword ptr [rbp - 24], rax
	movzx eax, byte ptr [rdi + 154]
	mov dword ptr [rbp - 16], eax
	mov eax, 8
	lea r8, [rip + jpt_BC156]
.Lbc121:
	mov ecx, dword ptr [rbp + rax - 56]
	test ecx, esi
	je .Lbc18a
	bsf ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov r9, rdx
	shr r9, cl
	and r9d, 7
	dec r9d
	cmp r9d, 4
	ja .Lbc2a1
	mov ecx, dword ptr [rbp + rax - 52]
	mov r10d, dword ptr [rbp + rax - 48]
	movsxd r9, dword ptr [r8 + 4*r9]
	add r9, r8
	jmp r9
	cmp ecx, r10d
	je .Lbc18a
	jmp .Lbc2a1
	cmp ecx, r10d
	jbe .Lbc18a
	jmp .Lbc2a1
	cmp ecx, r10d
	jae .Lbc18a
	jmp .Lbc2a1
	cmp ecx, r10d
	jb .Lbc18a
	jmp .Lbc2a1
	cmp ecx, r10d
	jbe .Lbc2a1
.Lbc18a:
	add rax, 12
	cmp rax, 44
	jne .Lbc121
	test sil, 64
	jne .Lbc248
.Lbc19e:
	movabs rax, 42949672962
	mov qword ptr [rbp - 96], rax
	mov eax, dword ptr [rdi + 4]
	mov dword ptr [rbp - 88], eax
	mov qword ptr [rbp - 84], 1
	mov eax, dword ptr [rdi + 8]
	mov dword ptr [rbp - 76], eax
	mov qword ptr [rbp - 72], 32
	movzx eax, word ptr [rdi + 148]
	mov dword ptr [rbp - 64], eax
	mov qword ptr [rbp - 60], 16
	movzx eax, word ptr [rdi + 150]
	mov dword ptr [rbp - 52], eax
	xor edi, edi
	mov eax, 8
.Lbc1eb:
	mov ecx, dword ptr [rbp + rax - 104]
	test ecx, esi
	je .Lbc217
	bsf ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov r8, rdx
	shr r8, cl
	and r8d, 7
	test edi, edi
	cmove edi, r8d
	mov ecx, dword ptr [rbp + rax - 100]
	mov r8d, dword ptr [rbp + rax - 96]
	cmp ecx, r8d
	jne .Lbc274
.Lbc217:
	add rax, 12
	cmp rax, 56
	jne .Lbc1eb
	cmp edi, 6
	jae .Lbc2a1
	mov eax, 1
	mov ecx, 43
	bt ecx, edi
	jae .Lbc2a1
	jmp .Lbc2b2
.Lbc237:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lbc2b0
.Lbc248:
	movzx ecx, word ptr [rdi + 152]
	mov eax, ecx
	and eax, 256
	mov r8d, edx
	and r8d, 1835008
	cmp r8d, 1572864
	jne .Lbc298
	cmp ax, cx
	je .Lbc19e
	jmp .Lbc2a1
.Lbc274:
	add edi, -2
	cmp edi, 3
	ja .Lbc2a1
	lea rax, [rip + jpt_BC28A]
	movsxd rdx, dword ptr [rax + 4*rdi]
	add rdx, rax
	jmp rdx
	mov eax, 1
	cmp ecx, r8d
	jbe .Lbc2a1
	jmp .Lbc2b2
.Lbc298:
	test ax, ax
	jne .Lbc19e
.Lbc2a1:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1150
.Lbc2b0:
	xor eax, eax
.Lbc2b2:
	add rsp, 96
	pop rbp
	ret
	mov eax, 1
	cmp ecx, r8d
	jae .Lbc2a1
	jmp .Lbc2b2
	mov eax, 1
	cmp ecx, r8d
	ja .Lbc2a1
	jmp .Lbc2b2
	mov eax, 1
	cmp ecx, r8d
	jb .Lbc2a1
	jmp .Lbc2b2
	.size VerifyVersionInfoA, . - VerifyVersionInfoA
.endif

// Unsure: writes 48 as a length and succeeds.
.ifndef FROM_C_report_record_length_48
	.section .text.report_record_length_48,"ax",@progbits
	.globl report_record_length_48
	.type report_record_length_48,@function
report_record_length_48:
	push rbp
	mov rbp, rsp
	test r8, r8
	je .Lbc2f3
	mov dword ptr [r8], 48
	mov eax, 1
	jmp .Lbc2f5
.Lbc2f3:
	xor eax, eax
.Lbc2f5:
	pop rbp
	ret
	.size report_record_length_48, . - report_record_length_48
.endif

// Reports that the process is not under WOW64.
.ifndef FROM_C_IsWow64Process
	.section .text.IsWow64Process,"ax",@progbits
	.globl IsWow64Process
	.type IsWow64Process,@function
IsWow64Process:
	test rsi, rsi
	.byte 0x74,0x0c
	mov dword ptr [rsi], 0
	mov eax, 1
	ret
	.size IsWow64Process, . - IsWow64Process
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_missing_wow64_output
	.section .text.refuse_missing_wow64_output,"ax",@progbits
	.globl refuse_missing_wow64_output
	.type refuse_missing_wow64_output,@function
refuse_missing_wow64_output:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_missing_wow64_output, . - refuse_missing_wow64_output
.endif

// Reports a native x64 machine.
.ifndef FROM_C_IsWow64Process2
	.section .text.IsWow64Process2,"ax",@progbits
	.globl IsWow64Process2
	.type IsWow64Process2,@function
IsWow64Process2:
	test rsi, rsi
	.byte 0x74,0x15
	mov word ptr [rsi], 0
	mov eax, 1
	test rdx, rdx
	je .Lbc338
	mov word ptr [rdx], 34404
.Lbc338:
	ret
	.size IsWow64Process2, . - IsWow64Process2
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_missing_machine_output
	.section .text.refuse_missing_machine_output,"ax",@progbits
	.globl refuse_missing_machine_output
	.type refuse_missing_machine_output,@function
refuse_missing_machine_output:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_missing_machine_output, . - refuse_missing_machine_output
.endif

// Returns the wide computer name GAMEPC.
.ifndef FROM_C_GetComputerNameW
	.section .text.GetComputerNameW,"ax",@progbits
	.globl GetComputerNameW
	.type GetComputerNameW,@function
GetComputerNameW:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .Lbc37a
	test rdi, rdi
	je .Lbc363
	cmp dword ptr [rsi], 7
	jae .Lbc38d
.Lbc363:
	mov dword ptr [rsi], 7
	call get_current_thread_block
	mov dword ptr [rax + 7820], 111
	jmp .Lbc389
.Lbc37a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Lbc389:
	xor eax, eax
.Lbc38b:
	pop rbp
	ret
.Lbc38d:
	xor eax, eax
	lea rcx, [rip + aGamepc]
.Lbc396:
	movsx edx, byte ptr [rax + rcx]
	mov word ptr [rdi + 2*rax], dx
	inc rax
	cmp rax, 7
	jne .Lbc396
	mov dword ptr [rsi], 6
	mov eax, 1
	jmp .Lbc38b
	.size GetComputerNameW, . - GetComputerNameW
.endif

// Returns the narrow computer name GAMEPC.
.ifndef FROM_C_GetComputerNameA
	.section .text.GetComputerNameA,"ax",@progbits
	.globl GetComputerNameA
	.type GetComputerNameA,@function
GetComputerNameA:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .Lbc3de
	test rdi, rdi
	je .Lbc3c7
	cmp dword ptr [rsi], 7
	jae .Lbc3f1
.Lbc3c7:
	mov dword ptr [rsi], 7
	call get_current_thread_block
	mov dword ptr [rax + 7820], 111
	jmp .Lbc3ed
.Lbc3de:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Lbc3ed:
	xor eax, eax
.Lbc3ef:
	pop rbp
	ret
.Lbc3f1:
	mov dword ptr [rdi + 3], 4411461
	mov dword ptr [rdi], 1162690887
	mov dword ptr [rsi], 6
	mov eax, 1
	jmp .Lbc3ef
	.size GetComputerNameA, . - GetComputerNameA
.endif

// Returns a wide computer or domain name by kind.
.ifndef FROM_C_GetComputerNameExW
	.section .text.GetComputerNameExW,"ax",@progbits
	.globl GetComputerNameExW
	.type GetComputerNameExW,@function
GetComputerNameExW:
	push rbp
	mov rbp, rsp
	cmp edi, 7
	ja .Lbc440
	test rdx, rdx
	je .Lbc440
	and edi, 2147483651
	cmp edi, 2
	jne .Lbc451
	test rsi, rsi
	je .Lbc469
	cmp dword ptr [rdx], 0
	je .Lbc469
	mov word ptr [rsi], 0
	mov dword ptr [rdx], 0
	mov eax, 1
	jmp .Lbc480
.Lbc440:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lbc47e
.Lbc451:
	mov rdi, rsi
	mov rsi, rdx
	call GetComputerNameW
	mov ecx, eax
	mov eax, 1
	test ecx, ecx
	jne .Lbc480
	jmp .Lbc46f
.Lbc469:
	mov dword ptr [rdx], 1
.Lbc46f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 234
.Lbc47e:
	xor eax, eax
.Lbc480:
	pop rbp
	ret
	.size GetComputerNameExW, . - GetComputerNameExW
.endif

// Returns a narrow computer or domain name by kind.
.ifndef FROM_C_GetComputerNameExA
	.section .text.GetComputerNameExA,"ax",@progbits
	.globl GetComputerNameExA
	.type GetComputerNameExA,@function
GetComputerNameExA:
	push rbp
	mov rbp, rsp
	cmp edi, 7
	ja .Lbc4b0
	test rdx, rdx
	je .Lbc4b0
	and edi, 2147483651
	cmp edi, 2
	jne .Lbc4c1
	test rsi, rsi
	je .Lbc4e2
	cmp dword ptr [rdx], 0
	je .Lbc4e2
	mov byte ptr [rsi], 0
	mov dword ptr [rdx], 0
	jmp .Lbc50e
.Lbc4b0:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lbc4f7
.Lbc4c1:
	test rsi, rsi
	je .Lbc4cb
	cmp dword ptr [rdx], 7
	jae .Lbc4fb
.Lbc4cb:
	mov dword ptr [rdx], 7
	call get_current_thread_block
	mov dword ptr [rax + 7820], 111
	jmp .Lbc4e8
.Lbc4e2:
	mov dword ptr [rdx], 1
.Lbc4e8:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 234
.Lbc4f7:
	xor eax, eax
.Lbc4f9:
	pop rbp
	ret
.Lbc4fb:
	mov dword ptr [rsi + 3], 4411461
	mov dword ptr [rsi], 1162690887
	mov dword ptr [rdx], 6
.Lbc50e:
	mov eax, 1
	jmp .Lbc4f9
	.size GetComputerNameExA, . - GetComputerNameExA
.endif

// Fills fixed processor information records.
.ifndef FROM_C_GetLogicalProcessorInformation
	.section .text.GetLogicalProcessorInformation,"ax",@progbits
	.globl GetLogicalProcessorInformation
	.type GetLogicalProcessorInformation,@function
GetLogicalProcessorInformation:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .Lbc542
	test rdi, rdi
	je .Lbc52b
	cmp dword ptr [rsi], 223
	ja .Lbc555
.Lbc52b:
	mov dword ptr [rsi], 224
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
	jmp .Lbc551
.Lbc542:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Lbc551:
	xor eax, eax
.Lbc553:
	pop rbp
	ret
.Lbc555:
	mov dword ptr [rsi], 224
	mov qword ptr [rdi], 1
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 8], xmm0
	mov qword ptr [rdi + 24], 0
	add rdi, 32
	xor eax, eax
	lea rcx, [rip + windows_kernel_data_1bbfe0]
.Lbc57e:
	mov qword ptr [rdi], 1
	mov dword ptr [rdi + 8], 2
	movups xmmword ptr [rdi + 12], xmm0
	mov dword ptr [rdi + 28], 0
	mov edx, dword ptr [rax + rcx + 8]
	mov dword ptr [rdi + 24], edx
	mov rdx, qword ptr [rax + rcx]
	mov qword ptr [rdi + 16], rdx
	add rdi, 32
	add rax, 12
	cmp rax, 36
	jne .Lbc57e
	mov eax, 1
	mov qword ptr [rdi], rax
	mov dword ptr [rdi + 8], 2
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 12], xmm0
	xor ecx, ecx
	mov dword ptr [rdi + 28], ecx
	mov dword ptr [rdi + 24], ecx
	movabs rdx, 36028797023162371
	mov qword ptr [rdi + 16], rdx
	mov qword ptr [rdi + 32], rax
	mov dword ptr [rdi + 40], 1
	movups xmmword ptr [rdi + 44], xmm0
	mov dword ptr [rdi + 60], ecx
	mov qword ptr [rdi + 64], rax
	mov dword ptr [rdi + 72], 3
	movups xmmword ptr [rdi + 76], xmm0
	mov dword ptr [rdi + 92], ecx
	mov eax, 1
	jmp .Lbc553
	.size GetLogicalProcessorInformation, . - GetLogicalProcessorInformation
.endif

// Fills extended processor topology records.
.ifndef FROM_C_GetLogicalProcessorInformationEx
	.section .text.GetLogicalProcessorInformationEx,"ax",@progbits
	.globl GetLogicalProcessorInformationEx
	.type GetLogicalProcessorInformationEx,@function
GetLogicalProcessorInformationEx:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 87
	test rdx, rdx
	je .Lbc865
	cmp edi, 5
	jae .Lbc73f
.Lbc62c:
	xor eax, eax
	mov ecx, 0
	test rsi, rsi
	je .Lbc63a
	mov ecx, dword ptr [rdx]
.Lbc63a:
	test edi, edi
	je .Lbc646
	cmp edi, 65535
	jne .Lbc673
.Lbc646:
	mov eax, 48
	cmp ecx, 48
	jb .Lbc673
	xorps xmm0, xmm0
	movups xmmword ptr [rsi], xmm0
	movups xmmword ptr [rsi + 16], xmm0
	movups xmmword ptr [rsi + 32], xmm0
	mov dword ptr [rsi + 4], 48
	mov word ptr [rsi + 30], 1
	mov qword ptr [rsi + 32], 1
.Lbc673:
	xor r9d, r9d
	lea r10, [rip + windows_kernel_data_1bbfe0]
	xorps xmm0, xmm0
	movabs r8, 240518168578
.Lbc68a:
	cmp edi, 65535
	je .Lbc697
	cmp edi, 2
	jne .Lbc6de
.Lbc697:
	lea r11d, [rax + 56]
	cmp r11d, ecx
	ja .Lbc6db
	lea rbx, [r10 + r9]
	mov eax, eax
	movups xmmword ptr [rsi + rax + 36], xmm0
	movups xmmword ptr [rsi + rax + 20], xmm0
	mov dword ptr [rsi + rax + 52], 0
	mov qword ptr [rsi + rax], r8
	mov r14, qword ptr [rbx]
	mov qword ptr [rsi + rax + 8], r14
	mov ebx, dword ptr [rbx + 8]
	mov dword ptr [rsi + rax + 16], ebx
	mov word ptr [rsi + rax + 38], 1
	mov qword ptr [rsi + rax + 40], 1
.Lbc6db:
	mov eax, r11d
.Lbc6de:
	add r9, 12
	cmp r9, 36
	jne .Lbc68a
	cmp edi, 65535
	je .Lbc6f5
	cmp edi, 2
	jne .Lbc750
.Lbc6f5:
	lea r9d, [rax + 56]
	cmp r9d, ecx
	ja .Lbc753
	mov eax, eax
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + rax + 36], xmm0
	xor r10d, r10d
	mov dword ptr [rsi + rax + 52], r10d
	movups xmmword ptr [rsi + rax + 20], xmm0
	mov qword ptr [rsi + rax], r8
	movabs r8, 36028797023162371
	mov qword ptr [rsi + rax + 8], r8
	mov dword ptr [rsi + rax + 16], r10d
	mov word ptr [rsi + rax + 38], 1
	mov qword ptr [rsi + rax + 40], 1
	jmp .Lbc753
.Lbc73f:
	cmp edi, 65535
	je .Lbc62c
	jmp .Lbc865
.Lbc750:
	mov r9d, eax
.Lbc753:
	cmp edi, 65535
	je .Lbc760
	cmp edi, 1
	jne .Lbc7a2
.Lbc760:
	lea r8d, [r9 + 48]
	cmp r8d, ecx
	ja .Lbc7a5
	mov eax, r9d
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + rax + 24], xmm0
	movups xmmword ptr [rsi + rax + 8], xmm0
	mov qword ptr [rsi + rax + 40], 0
	movabs r9, 206158430209
	mov qword ptr [rsi + rax], r9
	mov word ptr [rsi + rax + 30], 1
	mov qword ptr [rsi + rax + 32], 1
	jmp .Lbc7a5
.Lbc7a2:
	mov r8d, r9d
.Lbc7a5:
	cmp edi, 65535
	je .Lbc7b2
	cmp edi, 3
	jne .Lbc7f6
.Lbc7b2:
	lea eax, [r8 + 48]
	cmp eax, ecx
	ja .Lbc7f9
	mov r8d, r8d
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + r8 + 24], xmm0
	movups xmmword ptr [rsi + r8 + 8], xmm0
	mov qword ptr [rsi + r8 + 40], 0
	movabs r9, 206158430211
	mov qword ptr [rsi + r8], r9
	mov word ptr [rsi + r8 + 30], 1
	mov qword ptr [rsi + r8 + 32], 1
	jmp .Lbc7f9
.Lbc7f6:
	mov eax, r8d
.Lbc7f9:
	cmp edi, 65535
	je .Lbc806
	cmp edi, 4
	jne .Lbc853
.Lbc806:
	lea edi, [rax + 80]
	cmp edi, ecx
	ja .Lbc855
	mov eax, eax
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + rax + 9], xmm0
	movups xmmword ptr [rsi + rax + 25], xmm0
	movups xmmword ptr [rsi + rax + 56], xmm0
	movups xmmword ptr [rsi + rax + 41], xmm0
	movabs r8, 343597383684
	mov qword ptr [rsi + rax], r8
	mov r8b, 1
	mov byte ptr [rsi + rax + 10], r8b
	mov byte ptr [rsi + rax + 8], r8b
	mov word ptr [rsi + rax + 32], 257
	mov qword ptr [rsi + rax + 72], 1
	jmp .Lbc855
.Lbc853:
	mov edi, eax
.Lbc855:
	mov dword ptr [rdx], edi
	mov eax, 1
	mov ebx, 122
	cmp edi, ecx
	jbe .Lbc872
.Lbc865:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
.Lbc872:
	pop rbx
	pop r14
	pop rbp
	ret
	.size GetLogicalProcessorInformationEx, . - GetLogicalProcessorInformationEx
.endif

// Unsure: system query that returns zero.
.ifndef FROM_C_report_zero_node_value
	.section .text.report_zero_node_value,"ax",@progbits
	.globl report_zero_node_value
	.type report_zero_node_value,@function
report_zero_node_value:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size report_zero_node_value, . - report_zero_node_value
.endif

// Unsure: writes zero through a pointer if given.
.ifndef FROM_C_clear_optional_output
	.section .text.clear_optional_output,"ax",@progbits
	.globl clear_optional_output
	.type clear_optional_output,@function
clear_optional_output:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Lbc88e
	mov dword ptr [rdi], 0
.Lbc88e:
	pop rbp
	ret
	.size clear_optional_output, . - clear_optional_output
.endif

// Reports node zero as highest.
.ifndef FROM_C_GetNumaHighestNodeNumber
	.section .text.GetNumaHighestNodeNumber,"ax",@progbits
	.globl GetNumaHighestNodeNumber
	.type GetNumaHighestNodeNumber,@function
GetNumaHighestNodeNumber:
	test rdi, rdi
	.byte 0x74,0x0c
	mov dword ptr [rdi], 0
	mov eax, 1
	ret
	.size GetNumaHighestNodeNumber, . - GetNumaHighestNodeNumber
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_missing_node_output
	.section .text.refuse_missing_node_output,"ax",@progbits
	.globl refuse_missing_node_output
	.type refuse_missing_node_output,@function
refuse_missing_node_output:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_missing_node_output, . - refuse_missing_node_output
.endif

// Reports process and system masks of 1.
.ifndef FROM_C_GetProcessAffinityMask
	.section .text.GetProcessAffinityMask,"ax",@progbits
	.globl GetProcessAffinityMask
	.type GetProcessAffinityMask,@function
GetProcessAffinityMask:
	test rsi, rsi
	.byte 0x74,0x16
	test rdx, rdx
	.byte 0x74,0x11
	mov eax, 1
	mov qword ptr [rdx], rax
	mov qword ptr [rsi], rax
	mov eax, 1
	ret
	.size GetProcessAffinityMask, . - GetProcessAffinityMask
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_missing_affinity_output
	.section .text.refuse_missing_affinity_output,"ax",@progbits
	.globl refuse_missing_affinity_output
	.type refuse_missing_affinity_output,@function
refuse_missing_affinity_output:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_missing_affinity_output, . - refuse_missing_affinity_output
.endif

// Unsure: clears the last error and succeeds.
.ifndef FROM_C_SetProcessAffinityMask
	.section .text.SetProcessAffinityMask,"ax",@progbits
	.globl SetProcessAffinityMask
	.type SetProcessAffinityMask,@function
SetProcessAffinityMask:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, 1
	pop rbp
	ret
	.size SetProcessAffinityMask, . - SetProcessAffinityMask
.endif

// Succeeds only for the current process handle.
.ifndef FROM_C_check_current_process_handle
	.section .text.check_current_process_handle,"ax",@progbits
	.globl check_current_process_handle
	.type check_current_process_handle,@function
check_current_process_handle:
	cmp rdi, -1
	.byte 0x74,0x17
	.size check_current_process_handle, . - check_current_process_handle
.endif

// Fails with invalid handle.
.ifndef FROM_C_refuse_foreign_process_handle
	.section .text.refuse_foreign_process_handle,"ax",@progbits
	.globl refuse_foreign_process_handle
	.type refuse_foreign_process_handle,@function
refuse_foreign_process_handle:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	pop rbp
	ret
	.globl inside_bca59
inside_bca59:
	mov eax, 1
	ret
	.size refuse_foreign_process_handle, . - refuse_foreign_process_handle
.endif

// Returns the processor cycle counter.
.ifndef FROM_C_QueryProcessCycleTime
	.section .text.QueryProcessCycleTime,"ax",@progbits
	.globl QueryProcessCycleTime
	.type QueryProcessCycleTime,@function
QueryProcessCycleTime:
	test rsi, rsi
	.byte 0x74,0x12
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rsi], rdx
	mov eax, 1
	ret
	.size QueryProcessCycleTime, . - QueryProcessCycleTime
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_missing_cycle_output
	.section .text.refuse_missing_cycle_output,"ax",@progbits
	.globl refuse_missing_cycle_output
	.type refuse_missing_cycle_output,@function
refuse_missing_cycle_output:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_missing_cycle_output, . - refuse_missing_cycle_output
.endif

// Stores the system time count if a pointer is given.
.ifndef FROM_C_QueryInterruptTime
	.section .text.QueryInterruptTime,"ax",@progbits
	.globl QueryInterruptTime
	.type QueryInterruptTime,@function
QueryInterruptTime:
	test rdi, rdi
	.byte 0x74,0x1e
	.size QueryInterruptTime, . - QueryInterruptTime
.endif

// Writes the clock in 100 ns units.
.ifndef FROM_C_store_interrupt_time
	.section .text.store_interrupt_time,"ax",@progbits
	.globl store_interrupt_time
	.type store_interrupt_time,@function
store_interrupt_time:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_mod_microsecond_counter
	add rax, rax
	lea rax, [rax + 4*rax]
	mov qword ptr [rbx], rax
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_bcbf7
inside_bcbf7:
	ret
	.size store_interrupt_time, . - store_interrupt_time
.endif

// Checks the pointer and returns the clock.
.ifndef FROM_C_QueryUnbiasedInterruptTime
	.section .text.QueryUnbiasedInterruptTime,"ax",@progbits
	.globl QueryUnbiasedInterruptTime
	.type QueryUnbiasedInterruptTime,@function
QueryUnbiasedInterruptTime:
	test rdi, rdi
	.byte 0x74,0x24
	.size QueryUnbiasedInterruptTime, . - QueryUnbiasedInterruptTime
.endif

// Writes the clock in 100 ns units and succeeds.
.ifndef FROM_C_store_unbiased_interrupt_time
	.section .text.store_unbiased_interrupt_time,"ax",@progbits
	.globl store_unbiased_interrupt_time
	.type store_unbiased_interrupt_time,@function
store_unbiased_interrupt_time:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_mod_microsecond_counter
	add rax, rax
	lea rax, [rax + 4*rax]
	mov qword ptr [rbx], rax
	mov eax, 1
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_bcc21
inside_bcc21:
	xor eax, eax
	ret
	.size store_unbiased_interrupt_time, . - store_unbiased_interrupt_time
.endif

// Reports idle, kernel and user time as half the clock.
.ifndef FROM_C_GetSystemTimes
	.section .text.GetSystemTimes,"ax",@progbits
	.globl GetSystemTimes
	.type GetSystemTimes,@function
GetSystemTimes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	call get_mod_microsecond_counter
	add rax, rax
	lea rax, [rax + 4*rax]
	test r15, r15
	je .Lbcc51
	mov rcx, rax
	shr rcx
	mov qword ptr [r15], rcx
.Lbcc51:
	test r14, r14
	je .Lbcc5f
	mov rcx, rax
	shr rcx
	mov qword ptr [r14], rcx
.Lbcc5f:
	test rbx, rbx
	je .Lbcc6a
	shr rax
	mov qword ptr [rbx], rax
.Lbcc6a:
	mov eax, 1
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size GetSystemTimes, . - GetSystemTimes
.endif

// Unsure: fills a fixed 56 byte system description.
.ifndef FROM_C_fill_system_information_record
	.section .text.fill_system_information_record,"ax",@progbits
	.globl fill_system_information_record
	.type fill_system_information_record,@function
fill_system_information_record:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Lbccd0
	movabs rax, 322122547256
	mov qword ptr [rdi], rax
	movabs rax, 17179869184
	mov qword ptr [rdi + 8], rax
	movabs rcx, 4294967296
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rdi + 24], rax
	mov qword ptr [rdi + 32], rcx
	movabs rax, 140737488355328
	mov qword ptr [rdi + 40], rax
	movabs rax, 139637976727552
	mov qword ptr [rdi + 48], rax
.Lbccd0:
	pop rbp
	ret
	.size fill_system_information_record, . - fill_system_information_record
.endif

// Fills a narrow process entry for game.exe.
.ifndef FROM_C_Process32First
	.section .text.Process32First,"ax",@progbits
	.globl Process32First
	.type Process32First,@function
Process32First:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	call look_up_handle_object
	test rax, rax
	je .Lbcfae
	mov r15d, 87
	test rbx, rbx
	je .Lbcfb4
	mov r14d, dword ptr [rbx]
	cmp r14, 304
	jb .Lbcfb4
	xor r15d, r15d
	mov rdi, rbx
	xor esi, esi
	mov rdx, r14
	call memset
	mov dword ptr [rbx], r14d
	mov eax, 1
	mov dword ptr [rbx + 8], eax
	mov dword ptr [rbx + 28], eax
	mov dword ptr [rbx + 36], 8
	mov cl, 103
	lea rdx, [rip + aGameExe]
.Lbcf99:
	mov byte ptr [rbx + r15 + 44], cl
	mov cl, byte ptr [r15 + rdx + 1]
	inc r15
	cmp r15, 8
	jne .Lbcf99
	jmp .Lbcfc2
.Lbcfae:
	mov r15d, 6
.Lbcfb4:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r15d
	xor eax, eax
.Lbcfc2:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size Process32First, . - Process32First
.endif

// Fills a wide process entry for game.exe.
.ifndef FROM_C_Process32FirstW
	.section .text.Process32FirstW,"ax",@progbits
	.globl Process32FirstW
	.type Process32FirstW,@function
Process32FirstW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	call look_up_handle_object
	test rax, rax
	je .Lbd042
	mov r15d, 87
	test rbx, rbx
	je .Lbd048
	mov r14d, dword ptr [rbx]
	cmp r14, 564
	jb .Lbd048
	xor r15d, r15d
	mov rdi, rbx
	xor esi, esi
	mov rdx, r14
	call memset
	mov dword ptr [rbx], r14d
	mov eax, 1
	mov dword ptr [rbx + 8], eax
	mov dword ptr [rbx + 28], eax
	mov dword ptr [rbx + 36], 8
	mov dl, 103
	lea rcx, [rip + aGameExe]
.Lbd029:
	movsx edx, dl
	mov word ptr [rbx + 2*r15 + 44], dx
	mov dl, byte ptr [r15 + rcx + 1]
	inc r15
	cmp r15, 8
	jne .Lbd029
	jmp .Lbd056
.Lbd042:
	mov r15d, 6
.Lbd048:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r15d
	xor eax, eax
.Lbd056:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size Process32FirstW, . - Process32FirstW
.endif

// Reports that there are no more processes.
.ifndef FROM_C_Process32Next
	.section .text.Process32Next,"ax",@progbits
	.globl Process32Next
	.type Process32Next,@function
Process32Next:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 18
	xor eax, eax
	pop rbp
	ret
	.size Process32Next, . - Process32Next
.endif

// Returns a list with the single process id 1.
.ifndef FROM_C_EnumProcesses
	.section .text.EnumProcesses,"ax",@progbits
	.globl EnumProcesses
	.type EnumProcesses,@function
EnumProcesses:
	test rdi, rdi
	.byte 0x74,0x22
	test rdx, rdx
	.byte 0x74,0x1d
	mov dword ptr [rdx], 0
	mov eax, 1
	cmp esi, 4
	jb .Lbd09e
	mov dword ptr [rdi], 1
	mov dword ptr [rdx], 4
.Lbd09e:
	ret
	.size EnumProcesses, . - EnumProcesses
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_missing_process_list
	.section .text.refuse_missing_process_list,"ax",@progbits
	.globl refuse_missing_process_list
	.type refuse_missing_process_list,@function
refuse_missing_process_list:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_missing_process_list, . - refuse_missing_process_list
.endif

// Unsure: returns success only.
.ifndef FROM_C_report_query_success
	.section .text.report_query_success,"ax",@progbits
	.globl report_query_success
	.type report_query_success,@function
report_query_success:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size report_query_success, . - report_query_success
.endif

// Reports session 1 for process 1.
.ifndef FROM_C_ProcessIdToSessionId
	.section .text.ProcessIdToSessionId,"ax",@progbits
	.globl ProcessIdToSessionId
	.type ProcessIdToSessionId,@function
ProcessIdToSessionId:
	cmp edi, 1
	.byte 0x75,0x11
	test rsi, rsi
	.byte 0x74,0x0c
	mov dword ptr [rsi], 1
	mov eax, 1
	ret
	.size ProcessIdToSessionId, . - ProcessIdToSessionId
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_unknown_process_id
	.section .text.refuse_unknown_process_id,"ax",@progbits
	.globl refuse_unknown_process_id
	.type refuse_unknown_process_id,@function
refuse_unknown_process_id:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_unknown_process_id, . - refuse_unknown_process_id
.endif

// Reports mains power and no battery data.
.ifndef FROM_C_GetSystemPowerStatus
	.section .text.GetSystemPowerStatus,"ax",@progbits
	.globl GetSystemPowerStatus
	.type GetSystemPowerStatus,@function
GetSystemPowerStatus:
	test rdi, rdi
	.byte 0x74,0x1a
	movabs rax, -4278222847
	mov qword ptr [rdi], rax
	mov dword ptr [rdi + 8], 4294967295
	mov eax, 1
	ret
	.size GetSystemPowerStatus, . - GetSystemPowerStatus
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_missing_power_output
	.section .text.refuse_missing_power_output,"ax",@progbits
	.globl refuse_missing_power_output
	.type refuse_missing_power_output,@function
refuse_missing_power_output:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_missing_power_output, . - refuse_missing_power_output
.endif

// Unsure: creates a manual reset event that starts unsignalled.
.ifndef FROM_C_create_unsignalled_notification_event
	.section .text.create_unsignalled_notification_event,"ax",@progbits
	.globl create_unsignalled_notification_event
	.type create_unsignalled_notification_event,@function
create_unsignalled_notification_event:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	cmp byte ptr [rip + windows_kernel_byte_3d7a98], 1
	jne .Lbd151
	mov rax, qword ptr [rip + windows_kernel_long_3d7a90]
.Lbd13c:
	xor ecx, ecx
	mov edx, 1
	xor r8d, r8d
	xor r9d, r9d
	call rax
	add rsp, 32
	pop rbp
	ret
.Lbd151:
	lea rdi, [rip + aCreateeventw]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_kernel_long_3d7a90], rax
	mov byte ptr [rip + windows_kernel_byte_3d7a98], 1
	jmp .Lbd13c
	.size create_unsignalled_notification_event, . - create_unsignalled_notification_event
.endif

// Stores the execution state flags and returns them.
.ifndef FROM_C_SetThreadExecutionState
	.section .text.SetThreadExecutionState,"ax",@progbits
	.globl SetThreadExecutionState
	.type SetThreadExecutionState,@function
SetThreadExecutionState:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + windows_kernel_int_1f26b0]
	test edi, edi
	jns .Lbd181
	mov dword ptr [rip + windows_kernel_int_1f26b0], edi
.Lbd181:
	pop rbp
	ret
	.size SetThreadExecutionState, . - SetThreadExecutionState
.endif

// Reports that the process has no package.
.ifndef FROM_C_GetCurrentPackageFullName
	.section .text.GetCurrentPackageFullName,"ax",@progbits
	.globl GetCurrentPackageFullName
	.type GetCurrentPackageFullName,@function
GetCurrentPackageFullName:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Lbd199
	mov dword ptr [rdi], 0
	mov eax, 15700
	jmp .Lbd19e
.Lbd199:
	mov eax, 87
.Lbd19e:
	pop rbp
	ret
	.size GetCurrentPackageFullName, . - GetCurrentPackageFullName
.endif

// Reports that a process has no package.
.ifndef FROM_C_GetPackageFullName
	.section .text.GetPackageFullName,"ax",@progbits
	.globl GetPackageFullName
	.type GetPackageFullName,@function
GetPackageFullName:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .Lbd1b6
	mov dword ptr [rsi], 0
	mov eax, 15700
	jmp .Lbd1bb
.Lbd1b6:
	mov eax, 87
.Lbd1bb:
	pop rbp
	ret
	.size GetPackageFullName, . - GetPackageFullName
.endif

// Reports that the process is in no job.
.ifndef FROM_C_IsProcessInJob
	.section .text.IsProcessInJob,"ax",@progbits
	.globl IsProcessInJob
	.type IsProcessInJob,@function
IsProcessInJob:
	test rsi, rsi
	.byte 0x74,0x0c
	mov dword ptr [rsi], 0
	mov eax, 1
	ret
	.size IsProcessInJob, . - IsProcessInJob
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_missing_job_output
	.section .text.refuse_missing_job_output,"ax",@progbits
	.globl refuse_missing_job_output
	.type refuse_missing_job_output,@function
refuse_missing_job_output:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_missing_job_output, . - refuse_missing_job_output
.endif

// Unsure: fails with access denied.
.ifndef FROM_C_refuse_call_access_denied
	.section .text.refuse_call_access_denied,"ax",@progbits
	.globl refuse_call_access_denied
	.type refuse_call_access_denied,@function
refuse_call_access_denied:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	pop rbp
	ret
	.size refuse_call_access_denied, . - refuse_call_access_denied
.endif

// Unsure: succeeds when the third argument is not null.
.ifndef FROM_C_accept_nonnull_setting
	.section .text.accept_nonnull_setting,"ax",@progbits
	.globl accept_nonnull_setting
	.type accept_nonnull_setting,@function
accept_nonnull_setting:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .Lbd225
	mov eax, 256
	cmp rcx, rax
	cmovb rax, rcx
	mov rdi, rdx
	xor esi, esi
	mov rdx, rax
	call memset
	mov eax, 1
	jmp .Lbd236
.Lbd225:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lbd236:
	pop rbp
	ret
	.size accept_nonnull_setting, . - accept_nonnull_setting
.endif

// Fails with not supported.
.ifndef FROM_C_refuse_call_not_supported
	.section .text.refuse_call_not_supported,"ax",@progbits
	.globl refuse_call_not_supported
	.type refuse_call_not_supported,@function
refuse_call_not_supported:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 50
	xor eax, eax
	pop rbp
	ret
	.size refuse_call_not_supported, . - refuse_call_not_supported
.endif

// Unsure: empty routine.
.ifndef FROM_C_do_nothing_system_call
	.section .text.do_nothing_system_call,"ax",@progbits
	.globl do_nothing_system_call
	.type do_nothing_system_call,@function
do_nothing_system_call:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size do_nothing_system_call, . - do_nothing_system_call
.endif

// Looks up ExitProcess once and calls it with a fail-fast status code.
.ifndef FROM_C_fail_fast_exit_process
	.section .text.fail_fast_exit_process,"ax",@progbits
	.globl fail_fast_exit_process
	.type fail_fast_exit_process,@function
fail_fast_exit_process:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	cmp byte ptr [rip + windows_kernel_byte_3d7aa8], 1
	jne .Lbd27a
	mov rax, qword ptr [rip + windows_kernel_long_3d7aa0]
.Lbd26d:
	mov ecx, 3221227010
	call rax
	add rsp, 32
	pop rbp
	ret
.Lbd27a:
	lea rdi, [rip + aExitprocess]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_kernel_long_3d7aa0], rax
	mov byte ptr [rip + windows_kernel_byte_3d7aa8], 1
	jmp .Lbd26d
	.size fail_fast_exit_process, . - fail_fast_exit_process
.endif

// Sets last error 1314 (privilege not held) and returns false.
.ifndef FROM_C_fail_with_privilege_not_held
	.section .text.fail_with_privilege_not_held,"ax",@progbits
	.globl fail_with_privilege_not_held
	.type fail_with_privilege_not_held,@function
fail_with_privilege_not_held:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1314
	xor eax, eax
	pop rbp
	ret
	.size fail_with_privilege_not_held, . - fail_with_privilege_not_held
.endif

// Returns a table of exported kernel32 functions.
.ifndef FROM_C_get_kernel_misc_export_table
	.section .text.get_kernel_misc_export_table,"ax",@progbits
	.globl get_kernel_misc_export_table
	.type get_kernel_misc_export_table,@function
get_kernel_misc_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_kernel_pointer_1f33b0]
	pop rbp
	ret
	int3
	lea rax, [rip + heap_alloc]
	jmp inside_434d7
	lea rax, [rip + heap_free]
	jmp inside_434d7
	lea rax, [rip + heap_realloc]
	jmp inside_434d7
	lea rax, [rip + heap_size]
	jmp inside_434d7
	lea rax, [rip + get_process_heap]
	jmp inside_434d7
	lea rax, [rip + get_process_heaps]
	jmp inside_434d7
	lea rax, [rip + heap_create]
	jmp inside_434d7
	lea rax, [rip + heap_destroy]
	jmp inside_434d7
	lea rax, [rip + heap_walk_no_more_items]
	jmp inside_434d7
	lea rax, [rip + heap_compact]
	jmp inside_434d7
	lea rax, [rip + heap_query_information]
	jmp inside_434d7
	lea rax, [rip + report_heap_success]
	jmp inside_434d7
	lea rax, [rip + compare_file_time]
	jmp inside_434d7
	lea rax, [rip + get_system_info]
	jmp inside_434d7
	lea rax, [rip + get_system_time_as_file_time]
	jmp inside_434d7
	lea rax, [rip + query_performance_frequency]
	jmp inside_434d7
	lea rax, [rip + query_performance_counter]
	jmp inside_434d7
	lea rax, [rip + get_tick_count]
	jmp inside_434d7
	lea rax, [rip + get_tick_count_64]
	jmp inside_434d7
	lea rax, [rip + return_zero_kernel_stub]
	jmp inside_434d7
	lea rax, [rip + get_last_error]
	jmp inside_434d7
	lea rax, [rip + set_last_error]
	jmp inside_434d7
	lea rax, [rip + get_current_process]
	jmp inside_434d7
	lea rax, [rip + return_true_kernel_stub]
	jmp inside_434d7
	lea rax, [rip + get_exit_code_process]
	jmp inside_434d7
	lea rax, [rip + terminate_process]
	jmp inside_434d7
	lea rax, [rip + exit_process]
	jmp inside_434d7
	lea rax, [rip + encode_pointer]
	jmp inside_434d7
	lea rax, [rip + get_startup_info]
	jmp inside_434d7
	lea rax, [rip + get_command_line_ansi]
	jmp inside_434d7
	lea rax, [rip + get_command_line_wide]
	jmp inside_434d7
	lea rax, [rip + is_processor_feature_present]
	jmp inside_434d7
	lea rax, [rip + return_false_debugger_stub]
	jmp inside_434d7
	lea rax, [rip + return_zero_process_stub]
	jmp inside_434d7
	lea rax, [rip + output_debug_string]
	jmp inside_434d7
	lea rax, [rip + wide_string_length]
	jmp inside_434d7
	lea rax, [rip + compare_string_ordinal]
	jmp inside_434d7
	.size get_kernel_misc_export_table, . - get_kernel_misc_export_table
.endif

// Compares two file times.
.ifndef FROM_C_compare_file_time
	.section .text.compare_file_time,"ax",@progbits
	.globl compare_file_time
	.type compare_file_time,@function
compare_file_time:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	xor ecx, ecx
	cmp rax, qword ptr [rsi]
	seta cl
	mov eax, 4294967295
	cmovae eax, ecx
	pop rbp
	ret
	.size compare_file_time, . - compare_file_time
.endif

// Fills processor type, page size, address range and processor count.
.ifndef FROM_C_get_system_info
	.section .text.get_system_info,"ax",@progbits
	.globl get_system_info
	.type get_system_info,@function
get_system_info:
	push rbp
	mov rbp, rsp
	movabs rax, 17592186044425
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], 65536
	movabs rax, 140737488289791
	mov qword ptr [rdi + 16], rax
	mov qword ptr [rdi + 24], 1
	movaps xmm0, xmmword ptr [rip + windows_kernel_block_16b990]
	movups xmmword ptr [rdi + 32], xmm0
	pop rbp
	ret
	.size get_system_info, . - get_system_info
.endif

// Returns the current time as a Windows file time.
.ifndef FROM_C_get_system_time_as_file_time
	.section .text.get_system_time_as_file_time,"ax",@progbits
	.globl get_system_time_as_file_time
	.type get_system_time_as_file_time,@function
get_system_time_as_file_time:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	call throttle_busy_polling_thread
	xorps xmm0, xmm0
	lea r14, [rbp - 32]
	movaps xmmword ptr [r14], xmm0
	mov rdi, r14
	xor esi, esi
	call snprintf_import
	mov eax, dword ptr [r14 + 8]
	imul rcx, qword ptr [r14], 1000000
	add rcx, rax
	lea rax, [rcx + 4*rcx]
	movabs rcx, 116444736000000000
	lea rax, [rcx + 2*rax]
	mov qword ptr [rbx], rax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_system_time_as_file_time, . - get_system_time_as_file_time
.endif

// Reports ten million ticks per second.
.ifndef FROM_C_query_performance_frequency
	.section .text.query_performance_frequency,"ax",@progbits
	.globl query_performance_frequency
	.type query_performance_frequency,@function
query_performance_frequency:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi], 10000000
	mov eax, 1
	pop rbp
	ret
	.size query_performance_frequency, . - query_performance_frequency
.endif

// Returns a counter in 100 ns units since first use.
.ifndef FROM_C_query_performance_counter
	.section .text.query_performance_counter,"ax",@progbits
	.globl query_performance_counter
	.type query_performance_counter,@function
query_performance_counter:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call throttle_busy_polling_thread
	cmp byte ptr [rip + windows_kernel_byte_3d8300], 0
	je .Lcc7fa
.Lcc7cd:
	call get_mod_microsecond_counter
	sub rax, qword ptr [rip + windows_kernel_long_3d82f8]
	lea rax, [rax + 4*rax]
	movabs rcx, 36000000000
	lea rax, [rcx + 2*rax]
	mov qword ptr [rbx], rax
	mov eax, 1
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lcc7fa:
	call get_mod_microsecond_counter
	mov qword ptr [rip + windows_kernel_long_3d82f8], rax
	mov byte ptr [rip + windows_kernel_byte_3d8300], 1
	jmp .Lcc7cd
	.size query_performance_counter, . - query_performance_counter
.endif

// Returns the millisecond tick count.
.ifndef FROM_C_get_tick_count
	.section .text.get_tick_count,"ax",@progbits
	.globl get_tick_count
	.type get_tick_count,@function
get_tick_count:
	push rbp
	mov rbp, rsp
	call throttle_busy_polling_thread
	call get_mod_tick_count
	mov eax, eax
	pop rbp
	ret
	.size get_tick_count, . - get_tick_count
.endif

// Returns the millisecond tick count for the 64-bit call.
.ifndef FROM_C_get_tick_count_64
	.section .text.get_tick_count_64,"ax",@progbits
	.globl get_tick_count_64
	.type get_tick_count_64,@function
get_tick_count_64:
	push rbp
	mov rbp, rsp
	call throttle_busy_polling_thread
	pop rbp
	jmp get_mod_tick_count
	.size get_tick_count_64, . - get_tick_count_64
.endif

// Stub that returns zero.
.ifndef FROM_C_return_zero_kernel_stub
	.section .text.return_zero_kernel_stub,"ax",@progbits
	.globl return_zero_kernel_stub
	.type return_zero_kernel_stub,@function
return_zero_kernel_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_kernel_stub, . - return_zero_kernel_stub
.endif

// Returns the thread's last error.
.ifndef FROM_C_get_last_error
	.section .text.get_last_error,"ax",@progbits
	.globl get_last_error
	.type get_last_error,@function
get_last_error:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7820]
	pop rbp
	ret
	.size get_last_error, . - get_last_error
.endif

// Stores the thread's last error.
.ifndef FROM_C_set_last_error
	.section .text.set_last_error,"ax",@progbits
	.globl set_last_error
	.type set_last_error,@function
set_last_error:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_last_error, . - set_last_error
.endif

// Returns the pseudo handle of the process.
.ifndef FROM_C_get_current_process
	.section .text.get_current_process,"ax",@progbits
	.globl get_current_process
	.type get_current_process,@function
get_current_process:
	push rbp
	mov rbp, rsp
	mov rax, -1
	pop rbp
	ret
	.size get_current_process, . - get_current_process
.endif

// Stub that reports success.
.ifndef FROM_C_return_true_kernel_stub
	.section .text.return_true_kernel_stub,"ax",@progbits
	.globl return_true_kernel_stub
	.type return_true_kernel_stub,@function
return_true_kernel_stub:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size return_true_kernel_stub, . - return_true_kernel_stub
.endif

// Reports the process as still running.
.ifndef FROM_C_get_exit_code_process
	.section .text.get_exit_code_process,"ax",@progbits
	.globl get_exit_code_process
	.type get_exit_code_process,@function
get_exit_code_process:
	push rbp
	mov rbp, rsp
	mov dword ptr [rsi], 259
	mov eax, 1
	pop rbp
	ret
	.size get_exit_code_process, . - get_exit_code_process
.endif

// Logs that the mod closes the game and ends it.
.ifndef FROM_C_terminate_process
	.section .text.terminate_process,"ax",@progbits
	.globl terminate_process
	.type terminate_process,@function
terminate_process:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	lea rdi, [rip + aTheModClosesTh]
	xor eax, eax
	call write_log_line_cc1cc
	test ebx, ebx
	jne .Lcc8ab
	call note_game_ended_itself
.Lcc8ab:
	ud2
	.size terminate_process, . - terminate_process
.endif

// Logs the exit code a mod passed and ends the game.
.ifndef FROM_C_exit_process
	.section .text.exit_process,"ax",@progbits
	.globl exit_process
	.type exit_process,@function
exit_process:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	lea rdi, [rip + aTheModClosesTh]
	mov esi, ebx
	xor eax, eax
	call write_log_line_cc1cc
	test ebx, ebx
	jne .Lcc8ce
	call note_game_ended_itself
.Lcc8ce:
	ud2
	.size exit_process, . - exit_process
.endif

// Returns the pointer unchanged.
.ifndef FROM_C_encode_pointer
	.section .text.encode_pointer,"ax",@progbits
	.globl encode_pointer
	.type encode_pointer,@function
encode_pointer:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	pop rbp
	ret
	.size encode_pointer, . - encode_pointer
.endif

// Fills an empty startup information structure.
.ifndef FROM_C_get_startup_info
	.section .text.get_startup_info,"ax",@progbits
	.globl get_startup_info
	.type get_startup_info,@function
get_startup_info:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 84], xmm0
	movups xmmword ptr [rdi + 68], xmm0
	movups xmmword ptr [rdi + 52], xmm0
	movups xmmword ptr [rdi + 36], xmm0
	movups xmmword ptr [rdi + 20], xmm0
	movups xmmword ptr [rdi + 4], xmm0
	mov dword ptr [rdi + 100], 0
	mov dword ptr [rdi], 104
	pop rbp
	ret
	.size get_startup_info, . - get_startup_info
.endif

// Returns game.exe as the command line.
.ifndef FROM_C_get_command_line_ansi
	.section .text.get_command_line_ansi,"ax",@progbits
	.globl get_command_line_ansi
	.type get_command_line_ansi,@function
get_command_line_ansi:
	push rbp
	mov rbp, rsp
	lea rax, [rip + aGameExe]
	pop rbp
	ret
	.size get_command_line_ansi, . - get_command_line_ansi
.endif

// Returns game.exe as the wide command line.
.ifndef FROM_C_get_command_line_wide
	.section .text.get_command_line_wide,"ax",@progbits
	.globl get_command_line_wide
	.type get_command_line_wide,@function
get_command_line_wide:
	push rbp
	mov rbp, rsp
	lea rax, [rip + aGameExe_2]
	pop rbp
	ret
	.size get_command_line_wide, . - get_command_line_wide
.endif

// Answers processor feature queries from a fixed bit mask.
.ifndef FROM_C_is_processor_feature_present
	.section .text.is_processor_feature_present,"ax",@progbits
	.globl is_processor_feature_present
	.type is_processor_feature_present,@function
is_processor_feature_present:
	push rbp
	mov rbp, rsp
	cmp edi, 64
	setb al
	movabs rcx, 2134867343176
	bt rcx, rdi
	setb cl
	and cl, al
	movzx eax, cl
	pop rbp
	ret
	.size is_processor_feature_present, . - is_processor_feature_present
.endif

// Stub that returns zero.
.ifndef FROM_C_return_false_debugger_stub
	.section .text.return_false_debugger_stub,"ax",@progbits
	.globl return_false_debugger_stub
	.type return_false_debugger_stub,@function
return_false_debugger_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_false_debugger_stub, . - return_false_debugger_stub
.endif

// Second stub that returns zero.
.ifndef FROM_C_return_zero_process_stub
	.section .text.return_zero_process_stub,"ax",@progbits
	.globl return_zero_process_stub
	.type return_zero_process_stub,@function
return_zero_process_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_process_stub, . - return_zero_process_stub
.endif

// Converts DOS date and time words to a file time.
.ifndef FROM_C_DosDateTimeToFileTime
	.section .text.DosDateTimeToFileTime,"ax",@progbits
	.globl DosDateTimeToFileTime
	.type DosDateTimeToFileTime,@function
DosDateTimeToFileTime:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 176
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
	mov rsi, r8
	movzx eax, dx
	movzx r8d, cx
	mov r9d, r8d
	shr r9d, 9
	add r9d, 1980
	lea rdi, [rbp - 192]
	mov word ptr [rdi], r9w
	shr r8d, 5
	and r8d, 15
	mov word ptr [rdi + 2], r8w
	xor r8d, r8d
	mov word ptr [rdi + 4], r8w
	and ecx, 31
	mov word ptr [rdi + 6], cx
	mov ecx, eax
	shr ecx, 11
	mov word ptr [rdi + 8], cx
	shr eax, 5
	and eax, 63
	mov word ptr [rdi + 10], ax
	lea eax, [rdx + rdx]
	and eax, 62
	mov word ptr [rdi + 12], ax
	mov word ptr [rdi + 14], r8w
	call system_time_to_file_time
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
	add rsp, 176
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + format_date_or_time]
	jmp inside_434d7
	lea rax, [rip + get_time_format_ex]
	jmp inside_434d7
	.size DosDateTimeToFileTime, . - DosDateTimeToFileTime
.endif

// Validates a calendar time and converts it to a file time.
.ifndef FROM_C_system_time_to_file_time
	.section .text.system_time_to_file_time,"ax",@progbits
	.globl system_time_to_file_time
	.type system_time_to_file_time,@function
system_time_to_file_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .Lcd424
	mov rbx, rsi
	test rsi, rsi
	je .Lcd424
	movzx eax, word ptr [rdi]
	cmp rax, 1601
	jb .Lcd424
	movzx esi, word ptr [rdi + 2]
	test esi, esi
	je .Lcd424
	cmp si, 12
	ja .Lcd424
	movzx edx, word ptr [rdi + 6]
	test edx, edx
	je .Lcd424
	cmp dx, 31
	ja .Lcd424
	movzx r14d, word ptr [rdi + 8]
	cmp r14, 23
	ja .Lcd424
	movzx r15d, word ptr [rdi + 10]
	cmp r15, 59
	ja .Lcd424
	movzx r12d, word ptr [rdi + 12]
	cmp r12, 59
	ja .Lcd424
	movzx r13d, word ptr [rdi + 14]
	cmp r13, 1000
	jb .Lcd444
.Lcd424:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lcd435:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcd444:
	mov rdi, rax
	call count_days_from_date
	imul rax, rax, 86400
	imul rcx, r14, 3600
	imul rdx, r15, 60
	add rdx, rcx
	add rdx, r12
	add rdx, rax
	imul rax, rdx, 1000
	add rax, r13
	imul rax, rax, 10000
	mov qword ptr [rbx], rax
	mov eax, 1
	jmp .Lcd435
	.size system_time_to_file_time, . - system_time_to_file_time
.endif

// Computes the day number of a year, month and day.
.ifndef FROM_C_count_days_from_date
	.section .text.count_days_from_date,"ax",@progbits
	.globl count_days_from_date
	.type count_days_from_date,@function
count_days_from_date:
	push rbp
	mov rbp, rsp
	mov ecx, edx
	cmp esi, 3
	sbb rdi, 0
	lea eax, [rsi + 9]
	lea r8d, [rsi - 3]
	cmp esi, 3
	cmovb r8d, eax
	movabs rdx, -6640827866535438581
	mov rax, rdi
	imul rdx
	add rdx, rdi
	mov rax, rdx
	shr rax, 63
	sar rdx, 8
	add rdx, rax
	imul eax, edx, 4294966896
	add eax, edi
	imul rsi, rdx, 146097
	imul edx, eax, 365
	imul rdi, rax, 1374389535
	mov r9d, eax
	shr r9d, 2
	shr rdi, 37
	imul eax, r8d, 153
	add eax, 2
	mov r8d, 3435973837
	imul r8, rax
	shr r8, 34
	mov eax, ecx
	add rax, rsi
	add rax, r8
	add rax, r9
	add rax, rdx
	sub rax, rdi
	add rax, -584695
	pop rbp
	ret
	.size count_days_from_date, . - count_days_from_date
.endif

// Stores the current time into a SYSTEMTIME.
.ifndef FROM_C_get_system_time
	.section .text.get_system_time,"ax",@progbits
	.globl get_system_time
	.type get_system_time,@function
get_system_time:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_local_time_value
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rdx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_system_time, . - get_system_time
.endif

// Gets the current time through GetLocalTime.
.ifndef FROM_C_get_local_time_value
	.section .text.get_local_time_value,"ax",@progbits
	.globl get_local_time_value
	.type get_local_time_value,@function
get_local_time_value:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	cmp byte ptr [rip + windows_kernel_byte_3d8310], 1
	jne .Lcd566
	mov rax, qword ptr [rip + windows_kernel_long_3d8308]
.Lcd54a:
	xorps xmm0, xmm0
	lea rsi, [rbp - 16]
	movaps xmmword ptr [rsi], xmm0
	mov rcx, rsi
	call rax
	mov rax, qword ptr [rsi]
	mov rdx, qword ptr [rsi + 8]
	add rsp, 48
	pop rbp
	ret
.Lcd566:
	lea rdi, [rip + aGetlocaltime]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_kernel_long_3d8308], rax
	mov byte ptr [rip + windows_kernel_byte_3d8310], 1
	jmp .Lcd54a
	.size get_local_time_value, . - get_local_time_value
.endif

// Splits a file time into calendar fields.
.ifndef FROM_C_file_time_to_system_time
	.section .text.file_time_to_system_time,"ax",@progbits
	.globl file_time_to_system_time
	.type file_time_to_system_time,@function
file_time_to_system_time:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .Lcd773
	test rsi, rsi
	je .Lcd773
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	js .Lcd773
	movabs rcx, 3777893186295716171
	mov rax, rdi
	mul rcx
	mov rcx, rdx
	shr rcx, 11
	movabs rdx, -6709238516040760861
	mov rax, rdi
	mul rdx
	mov rdi, rdx
	shr rdi, 39
	lea r8d, [rdi + 584694]
	movabs rdx, 874512311642527
	mov rax, rcx
	mul rdx
	shr rdx, 12
	imul rax, rdx, 86400000
	sub rcx, rax
	imul rdx, r8, 15051803
	shr rdx, 41
	imul eax, edx, 146097
	neg eax
	add eax, edi
	add eax, 584694
	imul r9, rax, 2941759
	shr r9, 32
	imul r8, rax, 470373
	shr r8, 34
	add r8d, eax
	sub r8d, r9d
	cmp eax, 146096
	adc r8d, -1
	imul r10, r8, 1729753953
	shr r10, 32
	mov r11d, r8d
	mov ebx, 3855821599
	imul rbx, r8
	mov r9d, r8d
	sub r9d, r10d
	shr r9d
	add r9d, r10d
	shr r9d, 8
	shr r11d, 2
	imul r8, r11, 1506180313
	shr r8, 39
	shr rbx, 47
	imul r10d, r9d, 4294966931
	sub eax, r8d
	add eax, ebx
	add eax, r10d
	lea r11d, [rax + 4*rax]
	add r11d, 2
	mov r10d, 3593175255
	imul r10, r11
	shr r10, 39
	lea ebx, [r10 - 9]
	lea r8d, [r10 + 3]
	cmp r11d, 1530
	cmovae r8d, ebx
	imul edx, edx, 400
	add edx, r9d
	cmp r8d, 3
	adc dx, 0
	mov r9d, edi
	inc r9d
	imul r9, r9, 613566757
	shr r9, 32
	lea r11d, [8*r9]
	sub r9d, r11d
	add edi, r9d
	inc edi
	imul r9d, r10d, 153
	add r9d, 2
	mov r10d, 3435973837
	imul r10, r9
	shr r10, 34
	sub eax, r10d
	inc eax
	imul r9, rcx, 39093747
	shr r9, 47
	imul r10, rcx, 146601551
	shr r10, 43
	imul r11d, r10d, 2185
	shr r11d, 17
	imul r11d, r11d, 60
	sub r10d, r11d
	imul r11, rcx, 68719477
	shr r11, 36
	imul rbx, r11, 71582789
	shr rbx, 32
	imul ebx, ebx, 60
	imul r14d, r11d, 1000
	sub r11d, ebx
	sub ecx, r14d
	mov word ptr [rsi], dx
	mov word ptr [rsi + 2], r8w
	mov word ptr [rsi + 4], di
	mov word ptr [rsi + 6], ax
	mov word ptr [rsi + 8], r9w
	mov word ptr [rsi + 10], r10w
	mov word ptr [rsi + 12], r11w
	mov word ptr [rsi + 14], cx
	mov eax, 1
	jmp .Lcd784
.Lcd773:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lcd784:
	pop rbx
	pop r14
	pop rbp
	ret
	.size file_time_to_system_time, . - file_time_to_system_time
.endif

// Converts a UTC time to local time of a time zone.
.ifndef FROM_C_convert_utc_to_zone_time
	.section .text.convert_utc_to_zone_time,"ax",@progbits
	.globl convert_utc_to_zone_time
	.type convert_utc_to_zone_time,@function
convert_utc_to_zone_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	lea rsi, [rbp - 32]
	mov rdi, r14
	call system_time_to_file_time
	test eax, eax
	je .Lcd7ea
	test r15, r15
	lea rdi, [rip + windows_kernel_data_1bc220]
	cmovne rdi, r15
	lea r15, [rbp - 32]
	mov rsi, qword ptr [r15]
	movzx edx, word ptr [r14]
	mov ecx, 1
	call get_time_zone_bias
	neg eax
	cdqe
	imul rax, rax, 600000000
	add qword ptr [r15], rax
	mov rdi, r15
	mov rsi, rbx
	call file_time_to_system_time
	jmp .Lcd7ec
.Lcd7ea:
	xor eax, eax
.Lcd7ec:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size convert_utc_to_zone_time, . - convert_utc_to_zone_time
.endif

// Returns the standard or daylight bias valid at a given time.
.ifndef FROM_C_get_time_zone_bias
	.section .text.get_time_zone_bias,"ax",@progbits
	.globl get_time_zone_bias
	.type get_time_zone_bias,@function
get_time_zone_bias:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	cmp word ptr [rdi + 70], 0
	je .Lcd89e
	cmp word ptr [rbx + 154], 0
	je .Lcd89e
	mov r14, rsi
	lea r12, [rbx + 68]
	lea rdi, [rbx + 152]
	movzx r13d, dx
	mov esi, r13d
	mov dword ptr [rbp - 44], ecx
	call compute_transition_time
	mov qword ptr [rbp - 56], rax
	movsxd rax, dword ptr [rbx]
	movsxd rcx, dword ptr [rbx + 84]
	add rcx, rax
	imul r15, rcx, 600000000
	mov rdi, r12
	mov esi, r13d
	call compute_transition_time
	mov edx, dword ptr [rbx]
	mov ecx, dword ptr [rbx + 168]
	lea esi, [rcx + rdx]
	movsxd rsi, esi
	imul rsi, rsi, 600000000
	xor edi, edi
	cmp byte ptr [rbp - 44], 0
	cmove r15, rdi
	cmove rsi, rdi
	add r15, qword ptr [rbp - 56]
	add rsi, rax
	cmp r15, rsi
	jae .Lcd8a2
	cmp rsi, r14
	seta sil
	cmp r15, r14
	setbe al
	and al, sil
	jmp .Lcd8b2
.Lcd89e:
	mov ecx, dword ptr [rbx]
	jmp .Lcd8bb
.Lcd8a2:
	cmp rsi, r14
	seta sil
	cmp r15, r14
	setbe al
	or al, sil
.Lcd8b2:
	test al, al
	jne .Lcd8b9
	mov ecx, dword ptr [rbx + 84]
.Lcd8b9:
	add ecx, edx
.Lcd8bb:
	mov eax, ecx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_time_zone_bias, . - get_time_zone_bias
.endif

// Turns a time zone transition rule into a file time for a year.
.ifndef FROM_C_compute_transition_time
	.section .text.compute_transition_time,"ax",@progbits
	.globl compute_transition_time
	.type compute_transition_time,@function
compute_transition_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 48], xmm0
	mov qword ptr [rbp - 32], 0
	cmp word ptr [rdi], 0
	je .Lcd906
	lea rdi, [rbp - 48]
	lea rbx, [rbp - 32]
	mov rsi, rbx
	call system_time_to_file_time
	mov rax, qword ptr [rbx]
	jmp .Lcdb38
.Lcd906:
	movzx edx, si
	movzx ebx, word ptr [rdi + 2]
	cmp ebx, 3
	mov ecx, edx
	sbb ecx, 0
	lea r11d, [rbx + 9]
	lea r14d, [rbx - 3]
	cmp ebx, 3
	mov eax, 4294966896
	movsxd r10, ecx
	mov ecx, r11d
	cmovae ecx, r14d
	imul rsi, r10, 1374389535
	mov r8, rsi
	sar r8, 39
	shr rsi, 63
	add esi, r8d
	mov r8d, 4294966896
	imul r8d, esi
	add r10d, r8d
	imul rsi, rsi, 146097
	imul r9d, r10d, 365
	imul r8, r10, 1374389535
	shr r10d, 2
	shr r8, 37
	imul ecx, ecx, 153
	add ecx, 2
	mov r15d, 3435973837
	imul rcx, r15
	shr rcx, 34
	add rcx, rsi
	lea rsi, [rcx + r10]
	add rsi, r9
	sub rsi, r8
	add rsi, -584694
	cmp ebx, 12
	jne .Lcd9e7
	mov r11d, edx
	shr r11d, 4
	imul r11d, r11d, 2622
	shr r11d, 16
	imul eax, r11d
	add eax, edx
	imul rdx, r11, 146097
	imul ebx, eax, 365
	imul r14, rax, 1374389535
	mov r11d, eax
	shr r11d, 2
	add r11, rdx
	add r11, rbx
	shr r14, 37
	sub r11, r14
	add r11, -584388
	jmp .Lcda53
.Lcd9e7:
	cmp bx, 2
	cmovae r11d, r14d
	sbb edx, 0
	movsxd rdx, edx
	imul rbx, rdx, 1374389535
	mov r14, rbx
	shr r14, 63
	sar rbx, 39
	add ebx, r14d
	imul eax, ebx
	add edx, eax
	imul r11d, r11d, 153
	imul rax, rbx, 146097
	imul ebx, edx, 365
	imul r14, rdx, 1374389535
	shr edx, 2
	shr r14, 37
	add r11d, 155
	imul r11, r15
	shr r11, 34
	add r11, rax
	add r11, rdx
	add r11, rbx
	sub r11, r14
	add r11, -584694
.Lcda53:
	movzx ebx, word ptr [rdi + 4]
	inc rsi
	movabs rdx, 5270498306774157605
	mov rax, rsi
	imul rdx
	mov rax, rdx
	shr rax, 63
	shr rdx
	add edx, eax
	lea eax, [8*rdx]
	sub eax, edx
	sub eax, esi
	add eax, ebx
	add eax, 7
	imul rdx, rax, 613566757
	shr rdx, 32
	mov esi, eax
	sub esi, edx
	shr esi
	add esi, edx
	shr esi, 2
	lea edx, [8*rsi]
	sub esi, edx
	add esi, eax
	movzx eax, word ptr [rdi + 6]
	lea rdx, [8*rax]
	sub rdx, rax
	add rcx, rdx
	add rcx, r9
	add rcx, r10
	add rcx, rsi
	mov rsi, rcx
	sub rsi, r8
	lea rax, [rsi - 584701]
	dec r11
	cmp rax, r11
	cmovl r11, rax
	add r11, r8
	sub rcx, r11
	add rcx, -584695
	movabs rdx, 2635249153387078803
	mov rax, rcx
	mul rdx
	sub rcx, rdx
	shr rcx
	add rcx, rdx
	shr rcx, 2
	lea rax, [8*rcx]
	sub rcx, rax
	lea rax, [rsi + rcx]
	add rax, -584701
	imul rax, rax, 1440
	movzx ecx, word ptr [rdi + 8]
	imul rcx, rcx, 60
	movzx edx, word ptr [rdi + 10]
	add rdx, rcx
	add rdx, rax
	imul rax, rdx, 600000000
.Lcdb38:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size compute_transition_time, . - compute_transition_time
.endif

// Converts a time zone local time back to UTC.
.ifndef FROM_C_convert_zone_time_to_utc
	.section .text.convert_zone_time_to_utc,"ax",@progbits
	.globl convert_zone_time_to_utc
	.type convert_zone_time_to_utc,@function
convert_zone_time_to_utc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	lea rsi, [rbp - 32]
	mov rdi, r14
	call system_time_to_file_time
	test eax, eax
	je .Lcdb9f
	test r15, r15
	lea rdi, [rip + windows_kernel_data_1bc220]
	cmovne rdi, r15
	lea r15, [rbp - 32]
	mov rsi, qword ptr [r15]
	movzx edx, word ptr [r14]
	xor ecx, ecx
	call get_time_zone_bias
	cdqe
	imul rax, rax, 600000000
	add qword ptr [r15], rax
	mov rdi, r15
	mov rsi, rbx
	call file_time_to_system_time
	jmp .Lcdba1
.Lcdb9f:
	xor eax, eax
.Lcdba1:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size convert_zone_time_to_utc, . - convert_zone_time_to_utc
.endif

// Copies a file time unchanged.
.ifndef FROM_C_copy_file_time_to_local
	.section .text.copy_file_time_to_local,"ax",@progbits
	.globl copy_file_time_to_local
	.type copy_file_time_to_local,@function
copy_file_time_to_local:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	mov qword ptr [rsi], rax
	mov eax, 1
	pop rbp
	ret
	.size copy_file_time_to_local, . - copy_file_time_to_local
.endif

// Fills an empty time zone and returns zero.
.ifndef FROM_C_get_time_zone_information
	.section .text.get_time_zone_information,"ax",@progbits
	.globl get_time_zone_information
	.type get_time_zone_information,@function
get_time_zone_information:
	push rbp
	mov rbp, rsp
	lea rsi, [rip + windows_kernel_data_1bc220]
	mov edx, 172
	call memcpy_import
	xor eax, eax
	pop rbp
	ret
	.size get_time_zone_information, . - get_time_zone_information
.endif

// Unsure: stub that returns 259.
.ifndef FROM_C_return_status_259
	.section .text.return_status_259,"ax",@progbits
	.globl return_status_259
	.type return_status_259,@function
return_status_259:
	push rbp
	mov rbp, rsp
	mov eax, 259
	pop rbp
	ret
	.size return_status_259, . - return_status_259
.endif

// Sets privilege not held and returns false.
.ifndef FROM_C_refuse_set_time
	.section .text.refuse_set_time,"ax",@progbits
	.globl refuse_set_time
	.type refuse_set_time,@function
refuse_set_time:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1314
	xor eax, eax
	pop rbp
	ret
	.size refuse_set_time, . - refuse_set_time
.endif

// Converts a file time to DOS date and time words.
.ifndef FROM_C_file_time_to_dos_date_time
	.section .text.file_time_to_dos_date_time,"ax",@progbits
	.globl file_time_to_dos_date_time
	.type file_time_to_dos_date_time,@function
file_time_to_dos_date_time:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdx
	mov r14, rsi
	lea rsi, [rbp - 32]
	call file_time_to_system_time
	test eax, eax
	je .Lcdc68
	movzx eax, word ptr [rbp - 32]
	movzx ecx, ax
	cmp ecx, 1980
	jb .Lcdc68
	cmp ecx, 2108
	jae .Lcdc68
	shl eax, 9
	add eax, 4294936576
	movzx ecx, word ptr [rbp - 30]
	shl ecx, 5
	or ecx, eax
	or cx, word ptr [rbp - 26]
	mov word ptr [r14], cx
	movzx eax, word ptr [rbp - 24]
	shl eax, 11
	movzx ecx, word ptr [rbp - 22]
	shl ecx, 5
	or ecx, eax
	movzx eax, word ptr [rbp - 20]
	shr eax
	or eax, ecx
	mov word ptr [rbx], ax
	mov eax, 1
	jmp .Lcdc79
.Lcdc68:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lcdc79:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size file_time_to_dos_date_time, . - file_time_to_dos_date_time
.endif

// Creates a module snapshot; process and thread lists are not supported.
.ifndef FROM_C_create_toolhelp_snapshot
	.section .text.create_toolhelp_snapshot,"ax",@progbits
	.globl create_toolhelp_snapshot
	.type create_toolhelp_snapshot,@function
create_toolhelp_snapshot:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	test bl, 24
	je .Ld22aa
	mov edi, 32
	call malloc
	test rax, rax
	je .Ld22aa
	mov r14, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 8], xmm0
	mov qword ptr [rax + 24], 0
	movabs rax, 5743050759
	mov qword ptr [r14], rax
	mov rdi, r14
	call store_object_in_free_slot
	mov rdi, r14
	test al, al
	je .Ld22a5
	pop rbx
	pop r14
	pop rbp
	jmp find_handle_of_object
.Ld22a5:
	call free
.Ld22aa:
	lea rdi, [rip + aListOfProcesse]
	mov esi, ebx
	xor eax, eax
	call write_log_line_cc1cc
	mov rax, -1
	pop rbx
	pop r14
	pop rbp
	ret
	.size create_toolhelp_snapshot, . - create_toolhelp_snapshot
.endif

// Stub that returns zero.
.ifndef FROM_C_return_zero_com_stub
	.section .text.return_zero_com_stub,"ax",@progbits
	.globl return_zero_com_stub
	.type return_zero_com_stub,@function
return_zero_com_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_com_stub, . - return_zero_com_stub
.endif

// Clears the output and returns class not registered.
.ifndef FROM_C_fail_create_com_object
	.section .text.fail_create_com_object,"ax",@progbits
	.globl fail_create_com_object
	.type fail_create_com_object,@function
fail_create_com_object:
	push rbp
	mov rbp, rsp
	test r8, r8
	je .Ld2e1a
	mov qword ptr [r8], 0
.Ld2e1a:
	mov eax, 2147746132
	pop rbp
	ret
	.size fail_create_com_object, . - fail_create_com_object
.endif

// Sets invalid handle and returns false.
.ifndef FROM_C_fail_with_invalid_handle
	.section .text.fail_with_invalid_handle,"ax",@progbits
	.globl fail_with_invalid_handle
	.type fail_with_invalid_handle,@function
fail_with_invalid_handle:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	pop rbp
	ret
	.size fail_with_invalid_handle, . - fail_with_invalid_handle
.endif

// Succeeds if the handle is known, else sets invalid handle.
.ifndef FROM_C_check_process_handle_valid
	.section .text.check_process_handle_valid,"ax",@progbits
	.globl check_process_handle_valid
	.type check_process_handle_valid,@function
check_process_handle_valid:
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
	.size check_process_handle_valid, . - check_process_handle_valid
.endif

// Sets not supported and returns false.
.ifndef FROM_C_fail_not_supported_d33f8
	.section .text.fail_not_supported_d33f8,"ax",@progbits
	.globl fail_not_supported_d33f8
	.type fail_not_supported_d33f8,@function
fail_not_supported_d33f8:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 50
	xor eax, eax
	pop rbp
	ret
	.size fail_not_supported_d33f8, . - fail_not_supported_d33f8
.endif

// Clears the output and returns access denied status.
.ifndef FROM_C_deny_native_open_call
	.section .text.deny_native_open_call,"ax",@progbits
	.globl deny_native_open_call
	.type deny_native_open_call,@function
deny_native_open_call:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Ld341f
	mov qword ptr [rdi], 0
.Ld341f:
	mov eax, 3221225506
	pop rbp
	ret
	.size deny_native_open_call, . - deny_native_open_call
.endif

// Compares two 16-byte identifiers.
.ifndef FROM_C_is_equal_guid
	.section .text.is_equal_guid,"ax",@progbits
	.globl is_equal_guid
	.type is_equal_guid,@function
is_equal_guid:
	push rbp
	mov rbp, rsp
	movdqu xmm0, xmmword ptr [rdi]
	movdqu xmm1, xmmword ptr [rsi]
	pxor xmm1, xmm0
	xor eax, eax
	ptest xmm1, xmm1
	sete al
	pop rbp
	ret
	.size is_equal_guid, . - is_equal_guid
.endif

// Returns the table of exported process, registry and network functions.
.ifndef FROM_C_get_refused_functions_export_table
	.section .text.get_refused_functions_export_table,"ax",@progbits
	.globl get_refused_functions_export_table
	.type get_refused_functions_export_table,@function
get_refused_functions_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_kernel_pointer_1f6288]
	pop rbp
	ret
	.size get_refused_functions_export_table, . - get_refused_functions_export_table
.endif

// Refuses to start a program and logs it.
.ifndef FROM_C_CreateProcessA
	.section .text.CreateProcessA,"ax",@progbits
	.globl CreateProcessA
	.type CreateProcessA,@function
CreateProcessA:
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
	mov rax, qword ptr [rbp + 88]
	test rax, rax
	je .Ldb0f8
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
.Ldb0f8:
	mov rax, qword ptr [rbp + 8]
	mov rdi, rcx
	mov rsi, rdx
	mov rdx, rax
	call log_refused_program_start
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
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
	.size CreateProcessA, . - CreateProcessA
.endif

// Refuses to start a program and logs it.
.ifndef FROM_C_CreateProcessW
	.section .text.CreateProcessW,"ax",@progbits
	.globl CreateProcessW
	.type CreateProcessW,@function
CreateProcessW:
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
	mov rax, qword ptr [rbp + 88]
	test rax, rax
	je .Ldb1bc
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
.Ldb1bc:
	mov rax, qword ptr [rbp + 8]
	mov rdi, rcx
	mov rsi, rdx
	mov rdx, rax
	call log_refused_program_start_wide
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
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
	.size CreateProcessW, . - CreateProcessW
.endif

// Refuses to create a named pipe and logs it.
.ifndef FROM_C_CreateNamedPipeA
	.section .text.CreateNamedPipeA,"ax",@progbits
	.globl CreateNamedPipeA
	.type CreateNamedPipeA,@function
CreateNamedPipeA:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 504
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
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 208], 0
	cmp rcx, 65536
	jb .Ldb2cf
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldb2cf:
	lea rdx, [rip + aANamedPipeS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	mov rax, -1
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
	add rsp, 504
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size CreateNamedPipeA, . - CreateNamedPipeA
.endif

// Refuses to create a named pipe and logs it.
.ifndef FROM_C_CreateNamedPipeW
	.section .text.CreateNamedPipeW,"ax",@progbits
	.globl CreateNamedPipeW
	.type CreateNamedPipeW,@function
CreateNamedPipeW:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 480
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
	lea rbx, [rbp - 312]
	mov rdi, rbx
	mov rsi, rcx
	call convert_wide_name_for_log
	lea rdx, [rip + aANamedPipeS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	mov rax, -1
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
	add rsp, 480
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	test rcx, rcx
	je .Ldb453
	mov qword ptr [rcx], 0
.Ldb453:
	test rdx, rdx
	.byte 0x74,0x07
	mov qword ptr [rdx], 0
	.size CreateNamedPipeW, . - CreateNamedPipeW
.endif

// Refuses to create an anonymous pipe and logs it.
.ifndef FROM_C_refuse_create_pipe
	.section .text.refuse_create_pipe,"ax",@progbits
	.globl refuse_create_pipe
	.type refuse_create_pipe,@function
refuse_create_pipe:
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
	mov rsi, qword ptr [rbp + 8]
	lea rdi, [rip + aAPipe]
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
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
	.size refuse_create_pipe, . - refuse_create_pipe
.endif

// Reports that the named pipe does not exist.
.ifndef FROM_C_WaitNamedPipeA
	.section .text.WaitNamedPipeA,"ax",@progbits
	.globl WaitNamedPipeA
	.type WaitNamedPipeA,@function
WaitNamedPipeA:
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
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	xor eax, eax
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
	.size WaitNamedPipeA, . - WaitNamedPipeA
.endif

// Reports that the named pipe does not exist.
.ifndef FROM_C_WaitNamedPipeW
	.section .text.WaitNamedPipeW,"ax",@progbits
	.globl WaitNamedPipeW
	.type WaitNamedPipeW,@function
WaitNamedPipeW:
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
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	xor eax, eax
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
	.size WaitNamedPipeW, . - WaitNamedPipeW
.endif

// Fails a named pipe call and logs it.
.ifndef FROM_C_CallNamedPipeA
	.section .text.CallNamedPipeA,"ax",@progbits
	.globl CallNamedPipeA
	.type CallNamedPipeA,@function
CallNamedPipeA:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 504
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
	mov rax, qword ptr [rbp + 56]
	test rax, rax
	je .Ldb699
	mov dword ptr [rax], 0
.Ldb699:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 208], 0
	cmp rcx, 65536
	jb .Ldb6fb
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldb6fb:
	lea rdx, [rip + aANamedPipeS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	xor eax, eax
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
	add rsp, 504
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size CallNamedPipeA, . - CallNamedPipeA
.endif

// Fails a named pipe call and logs it.
.ifndef FROM_C_CallNamedPipeW
	.section .text.CallNamedPipeW,"ax",@progbits
	.globl CallNamedPipeW
	.type CallNamedPipeW,@function
CallNamedPipeW:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 480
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
	mov rax, qword ptr [rbp + 56]
	test rax, rax
	je .Ldb7df
	mov dword ptr [rax], 0
.Ldb7df:
	lea rbx, [rbp - 312]
	mov rdi, rbx
	mov rsi, rcx
	call convert_wide_name_for_log
	lea rdx, [rip + aANamedPipeS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	xor eax, eax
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
	add rsp, 480
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size CallNamedPipeW, . - CallNamedPipeW
.endif

// Refuses to start a program and logs it.
.ifndef FROM_C_CreateProcessAsUserA
	.section .text.CreateProcessAsUserA,"ax",@progbits
	.globl CreateProcessAsUserA
	.type CreateProcessAsUserA,@function
CreateProcessAsUserA:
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
	mov rsi, r8
	mov rdi, rdx
	mov rdx, qword ptr [rbp + 8]
	call log_refused_program_start
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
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
	.size CreateProcessAsUserA, . - CreateProcessAsUserA
.endif

// Refuses to start a program and logs it.
.ifndef FROM_C_CreateProcessAsUserW
	.section .text.CreateProcessAsUserW,"ax",@progbits
	.globl CreateProcessAsUserW
	.type CreateProcessAsUserW,@function
CreateProcessAsUserW:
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
	mov rsi, r8
	mov rdi, rdx
	mov rdx, qword ptr [rbp + 8]
	call log_refused_program_start_wide
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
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
	.size CreateProcessAsUserW, . - CreateProcessAsUserW
.endif

// Refuses to start a program and logs it.
.ifndef FROM_C_WinExec
	.section .text.WinExec,"ax",@progbits
	.globl WinExec
	.type WinExec,@function
WinExec:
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
	mov rdx, qword ptr [rbp + 8]
	mov rdi, rcx
	mov rsi, rcx
	call log_refused_program_start
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	mov eax, 5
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
	.size WinExec, . - WinExec
.endif

// Refuses to open a file or address and logs it.
.ifndef FROM_C_ShellExecuteA
	.section .text.ShellExecuteA,"ax",@progbits
	.globl ShellExecuteA
	.type ShellExecuteA,@function
ShellExecuteA:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 504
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
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 208], 0
	cmp r8, 65536
	jb .Ldbb28
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	mov rcx, r8
	xor eax, eax
	call measure_text_length_import
.Ldbb28:
	lea rdx, [rip + aOpeningS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	mov eax, 5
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
	add rsp, 504
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size ShellExecuteA, . - ShellExecuteA
.endif

// Refuses to open a file or address and logs it.
.ifndef FROM_C_ShellExecuteW
	.section .text.ShellExecuteW,"ax",@progbits
	.globl ShellExecuteW
	.type ShellExecuteW,@function
ShellExecuteW:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 480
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
	mov rsi, r8
	lea rbx, [rbp - 312]
	mov rdi, rbx
	call convert_wide_name_for_log
	lea rdx, [rip + aOpeningS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	mov eax, 5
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
	add rsp, 480
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size ShellExecuteW, . - ShellExecuteW
.endif

// Refuses to open and reports access denied.
.ifndef FROM_C_ShellExecuteExA
	.section .text.ShellExecuteExA,"ax",@progbits
	.globl ShellExecuteExA
	.type ShellExecuteExA,@function
ShellExecuteExA:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 496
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
	test rcx, rcx
	je .Ldbda3
	mov rbx, rcx
	mov rcx, qword ptr [rcx + 24]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 208], 0
	cmp rcx, 65536
	jb .Ldbd5a
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldbd5a:
	lea rdx, [rip + aOpeningS]
	lea r14, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, r14
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
	mov qword ptr [rbx + 56], 5
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	jmp .Ldbdb2
.Ldbda3:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Ldbdb2:
	xor eax, eax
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
	add rsp, 496
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size ShellExecuteExA, . - ShellExecuteExA
.endif

// Refuses to open and reports access denied.
.ifndef FROM_C_ShellExecuteExW
	.section .text.ShellExecuteExW,"ax",@progbits
	.globl ShellExecuteExW
	.type ShellExecuteExW,@function
ShellExecuteExW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 488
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
	test rcx, rcx
	je .Ldbeaf
	mov rbx, rcx
	mov rsi, qword ptr [rcx + 24]
	lea r14, [rbp - 328]
	mov rdi, r14
	call convert_wide_name_for_log
	lea rdx, [rip + aOpeningS]
	lea r15, [rbp - 528]
	mov esi, 200
	mov rdi, r15
	mov rcx, r14
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r15
	call log_refused_action_once
	mov qword ptr [rbx + 56], 5
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	jmp .Ldbebe
.Ldbeaf:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Ldbebe:
	xor eax, eax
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
	add rsp, 488
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	test rcx, rcx
	je inside_dbfb6
	.size ShellExecuteExW, . - ShellExecuteExW
.endif

// Calls the callback for every resource type in a module, giving wide names.
.ifndef FROM_C_EnumResourceTypesW
	.section .text.EnumResourceTypesW,"ax",@progbits
	.globl EnumResourceTypesW
	.type EnumResourceTypesW,@function
EnumResourceTypesW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	test rsi, rsi
	je .Ldebd6
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	call find_module_by_address
	test rax, rax
	je .Ldebc5
	cmp qword ptr [rax + 16], r15
	je .Ldebfd
.Ldebc5:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1812
	jmp .Ldebe5
.Ldebd6:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Ldebe5:
	xor r12d, r12d
.Ldebe8:
	mov eax, r12d
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldebfd:
	cmp qword ptr [rax + 32], 0
	je .Ldebc5
	mov rsi, qword ptr [rax + 24]
	lea rdx, [rbp - 96]
	mov rdi, r15
	call locate_resource_directory
	test al, al
	je .Ldebc5
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 72]
	movzx edx, word ptr [rax + 12]
	movzx esi, word ptr [rax + 14]
	add esi, edx
	add rcx, -16
	shr rcx, 3
	add rax, 16
	xor edx, edx
	cmp rcx, rsi
	cmovb esi, edx
	mov qword ptr [rbp - 48], rsi
	mov ecx, 0
	cmovae rcx, rax
	mov qword ptr [rbp - 64], rcx
	jb .Ldec9a
	cmp dword ptr [rbp - 48], 0
	je .Ldec9a
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 56], rax
	xor r12d, r12d
	xor r13d, r13d
.Ldec64:
	mov rax, qword ptr [rbp - 64]
	mov edx, dword ptr [rax + 8*r13]
	lea rdi, [rbp - 616]
	lea rsi, [rbp - 96]
	call format_resource_name_wide
	mov rdx, qword ptr [rbp - 104]
	mov rcx, r15
	mov r8, rbx
	call r14
	test eax, eax
	je .Ldebe8
	inc r13
	cmp qword ptr [rbp - 56], r13
	jne .Ldec64
.Ldec9a:
	xor r12d, r12d
	cmp dword ptr [rbp - 48], 0
	setne r12b
	mov ebx, 1813
	mov eax, 0
	cmovne ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	jmp .Ldebe8
	.size EnumResourceTypesW, . - EnumResourceTypesW
.endif

// Turns a resource entry into a wide name or keeps its number.
.ifndef FROM_C_format_resource_name_wide
	.section .text.format_resource_name_wide,"ax",@progbits
	.globl format_resource_name_wide
	.type format_resource_name_wide,@function
format_resource_name_wide:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 512
	mov rbx, rdi
	test edx, edx
	js .Ldece2
	mov eax, edx
	mov qword ptr [rbx + 512], rax
	jmp .Lded48
.Ldece2:
	and edx, 2147483647
	mov rcx, qword ptr [rsi + 24]
	lea rax, [rcx - 2]
	cmp rax, rdx
	jb .Lded1f
	mov rsi, qword ptr [rsi + 8]
	movzx r14d, word ptr [rsi + rdx]
	lea eax, [r14 - 256]
	movzx eax, ax
	cmp eax, 65281
	jb .Lded1f
	lea eax, [r14 + r14]
	sub rcx, rdx
	add rcx, -2
	cmp rcx, rax
	jae .Lded54
.Lded1f:
	xor r14d, r14d
.Lded22:
	mov word ptr [rbp + 2*r14 - 528], 0
	lea rsi, [rbp - 528]
	mov edx, 512
	mov rdi, rbx
	call memcpy_import
	mov qword ptr [rbx + 512], rbx
.Lded48:
	add rsp, 512
	pop rbx
	pop r14
	pop rbp
	ret
.Lded54:
	add rsi, rdx
	add rsi, 2
	lea rdi, [rbp - 528]
	mov rdx, rax
	call memcpy_import
	jmp .Lded22
	.size format_resource_name_wide, . - format_resource_name_wide
.endif

// Calls the callback for every resource type in a module, giving narrow names.
.ifndef FROM_C_EnumResourceTypesA
	.section .text.EnumResourceTypesA,"ax",@progbits
	.globl EnumResourceTypesA
	.type EnumResourceTypesA,@function
EnumResourceTypesA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	test rsi, rsi
	je .Ldedaf
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	call find_module_by_address
	test rax, rax
	je .Lded9e
	cmp qword ptr [rax + 16], r15
	je .Ldedd6
.Lded9e:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1812
	jmp .Ldedbe
.Ldedaf:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Ldedbe:
	xor r12d, r12d
.Ldedc1:
	mov eax, r12d
	add rsp, 360
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldedd6:
	cmp qword ptr [rax + 32], 0
	je .Lded9e
	mov rsi, qword ptr [rax + 24]
	lea rdx, [rbp - 96]
	mov rdi, r15
	call locate_resource_directory
	test al, al
	je .Lded9e
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 72]
	movzx edx, word ptr [rax + 12]
	movzx esi, word ptr [rax + 14]
	add esi, edx
	add rcx, -16
	shr rcx, 3
	add rax, 16
	xor edx, edx
	cmp rcx, rsi
	cmovb esi, edx
	mov qword ptr [rbp - 48], rsi
	mov ecx, 0
	cmovae rcx, rax
	mov qword ptr [rbp - 64], rcx
	jb .Ldee73
	cmp dword ptr [rbp - 48], 0
	je .Ldee73
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 56], rax
	xor r12d, r12d
	xor r13d, r13d
.Ldee3d:
	mov rax, qword ptr [rbp - 64]
	mov edx, dword ptr [rax + 8*r13]
	lea rdi, [rbp - 360]
	lea rsi, [rbp - 96]
	call format_resource_name_narrow
	mov rdx, qword ptr [rbp - 104]
	mov rcx, r15
	mov r8, rbx
	call r14
	test eax, eax
	je .Ldedc1
	inc r13
	cmp qword ptr [rbp - 56], r13
	jne .Ldee3d
.Ldee73:
	xor r12d, r12d
	cmp dword ptr [rbp - 48], 0
	setne r12b
	mov ebx, 1813
	mov eax, 0
	cmovne ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	jmp .Ldedc1
	int3
	.size EnumResourceTypesA, . - EnumResourceTypesA
.endif

// Turns a resource entry into a narrow name or keeps its number.
.ifndef FROM_C_format_resource_name_narrow
	.section .text.format_resource_name_narrow,"ax",@progbits
	.globl format_resource_name_narrow
	.type format_resource_name_narrow,@function
format_resource_name_narrow:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 528
	mov rbx, rdi
	test edx, edx
	js .Ldeebf
	mov eax, edx
	mov qword ptr [rbx + 256], rax
	jmp .Ldef40
.Ldeebf:
	and edx, 2147483647
	mov rcx, qword ptr [rsi + 24]
	lea rax, [rcx - 2]
	cmp rax, rdx
	jb .Ldeefc
	mov rsi, qword ptr [rsi + 8]
	movzx r14d, word ptr [rsi + rdx]
	lea eax, [r14 - 256]
	movzx eax, ax
	cmp eax, 65281
	jb .Ldeefc
	lea eax, [r14 + r14]
	sub rcx, rdx
	add rcx, -2
	cmp rcx, rax
	jae .Ldef4c
.Ldeefc:
	xor r14d, r14d
.Ldeeff:
	mov word ptr [rbp + 2*r14 - 528], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	lea rdx, [rbp - 528]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, rbx
	mov r9d, 256
	call convert_utf16_if_no_length
	test eax, eax
	jg .Ldef39
	mov byte ptr [rbx], 0
.Ldef39:
	mov qword ptr [rbx + 256], rbx
.Ldef40:
	add rsp, 528
	pop rbx
	pop r14
	pop rbp
	ret
.Ldef4c:
	add rsi, rdx
	add rsi, 2
	lea rdi, [rbp - 528]
	mov rdx, rax
	call memcpy_import
	jmp .Ldeeff
	.size format_resource_name_narrow, . - format_resource_name_narrow
.endif

// Calls the callback for every resource of one type, wide names.
.ifndef FROM_C_EnumResourceNamesW
	.section .text.EnumResourceNamesW,"ax",@progbits
	.globl EnumResourceNamesW
	.type EnumResourceNamesW,@function
EnumResourceNamesW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	test rdx, rdx
	je .Ldefaa
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	call find_module_by_address
	test rax, rax
	je .Ldef99
	cmp qword ptr [rax + 16], r12
	je .Ldefd1
.Ldef99:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1812
	jmp .Ldefb9
.Ldefaa:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Ldefb9:
	xor r13d, r13d
.Ldefbc:
	mov eax, r13d
	add rsp, 632
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldefd1:
	cmp qword ptr [rax + 32], 0
	je .Ldef99
	mov rsi, qword ptr [rax + 24]
	lea rdx, [rbp - 112]
	mov rdi, r12
	call locate_resource_directory
	test al, al
	je .Ldef99
	lea rcx, [rbp - 44]
	mov dword ptr [rcx], 0
	lea rdi, [rbp - 112]
	xor r13d, r13d
	xor esi, esi
	mov rdx, r15
	call find_resource_directory_entry
	test al, al
	je .Ldf012
	mov eax, dword ptr [rbp - 44]
	test eax, eax
	js .Ldf023
.Ldf012:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1813
	jmp .Ldefbc
.Ldf023:
	and eax, 2147483647
	mov rcx, qword ptr [rbp - 88]
	lea rdx, [rcx - 16]
	xor edi, edi
	mov r8d, 0
	cmp rdx, rax
	jae .Ldf05f
.Ldf03d:
	xor r13d, r13d
	test r8d, r8d
	setne r13b
	mov ebx, 1813
	cmovne ebx, edi
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	jmp .Ldefbc
.Ldf05f:
	mov rdx, qword ptr [rbp - 104]
	add rdx, rax
	add rdx, 16
	movzx esi, word ptr [rdx - 4]
	movzx r8d, word ptr [rdx - 2]
	add r8d, esi
	sub rcx, rax
	add rcx, -16
	shr rcx, 3
	xor eax, eax
	cmp rcx, r8
	cmovb r8d, eax
	cmovae rax, rdx
	mov qword ptr [rbp - 72], rax
	jb .Ldf03d
	test r8d, r8d
	je .Ldf03d
	mov qword ptr [rbp - 56], r8
	mov eax, r8d
	mov qword ptr [rbp - 64], rax
	xor r13d, r13d
	xor ecx, ecx
.Ldf0a9:
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 80], rcx
	mov edx, dword ptr [rax + 8*rcx]
	lea rdi, [rbp - 632]
	lea rsi, [rbp - 112]
	call format_resource_name_wide
	mov r8, qword ptr [rbp - 120]
	mov rcx, r12
	mov rdx, r15
	mov r9, rbx
	call r14
	test eax, eax
	je .Ldefbc
	mov rcx, qword ptr [rbp - 80]
	inc rcx
	cmp qword ptr [rbp - 64], rcx
	jne .Ldf0a9
	xor edi, edi
	mov r8, qword ptr [rbp - 56]
	jmp .Ldf03d
	.size EnumResourceNamesW, . - EnumResourceNamesW
.endif

// Calls the callback for every resource of one type, narrow names.
.ifndef FROM_C_EnumResourceNamesA
	.section .text.EnumResourceNamesA,"ax",@progbits
	.globl EnumResourceNamesA
	.type EnumResourceNamesA,@function
EnumResourceNamesA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 888
	mov r13, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	lea rdi, [rbp - 896]
	call convert_resource_name
	test r14, r14
	je .Ldf150
	mov rbx, qword ptr [rbp - 384]
	mov rdi, r12
	call find_module_by_address
	test rax, rax
	je .Ldf13f
	cmp qword ptr [rax + 16], r12
	je .Ldf177
.Ldf13f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1812
	jmp .Ldf15f
.Ldf150:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Ldf15f:
	xor r13d, r13d
.Ldf162:
	mov eax, r13d
	add rsp, 888
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldf177:
	cmp qword ptr [rax + 32], 0
	je .Ldf13f
	mov rsi, qword ptr [rax + 24]
	lea rdx, [rbp - 112]
	mov rdi, r12
	call locate_resource_directory
	test al, al
	je .Ldf13f
	mov qword ptr [rbp - 80], r13
	lea rcx, [rbp - 44]
	mov dword ptr [rcx], 0
	lea rdi, [rbp - 112]
	xor r13d, r13d
	xor esi, esi
	mov rdx, rbx
	call find_resource_directory_entry
	test al, al
	je .Ldf1bc
	mov eax, dword ptr [rbp - 44]
	test eax, eax
	js .Ldf1cd
.Ldf1bc:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1813
	jmp .Ldf162
.Ldf1cd:
	and eax, 2147483647
	mov rcx, qword ptr [rbp - 88]
	lea rdx, [rcx - 16]
	xor edi, edi
	mov r8d, 0
	cmp rdx, rax
	jae .Ldf209
.Ldf1e7:
	xor r13d, r13d
	test r8d, r8d
	setne r13b
	mov ebx, 1813
	cmovne ebx, edi
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	jmp .Ldf162
.Ldf209:
	mov rdx, qword ptr [rbp - 104]
	add rdx, rax
	add rdx, 16
	movzx esi, word ptr [rdx - 4]
	movzx r8d, word ptr [rdx - 2]
	add r8d, esi
	sub rcx, rax
	add rcx, -16
	shr rcx, 3
	xor eax, eax
	cmp rcx, r8
	cmovb r8d, eax
	cmovae rax, rdx
	mov qword ptr [rbp - 72], rax
	jb .Ldf1e7
	test r8d, r8d
	je .Ldf1e7
	mov qword ptr [rbp - 56], r8
	mov eax, r8d
	mov qword ptr [rbp - 64], rax
	xor r13d, r13d
	xor ebx, ebx
.Ldf253:
	mov rax, qword ptr [rbp - 72]
	mov edx, dword ptr [rax + 8*rbx]
	lea rdi, [rbp - 376]
	lea rsi, [rbp - 112]
	call format_resource_name_narrow
	mov r8, qword ptr [rbp - 120]
	mov rcx, r12
	mov rdx, r15
	mov r9, qword ptr [rbp - 80]
	call r14
	test eax, eax
	je .Ldf162
	inc rbx
	cmp qword ptr [rbp - 64], rbx
	jne .Ldf253
	xor edi, edi
	mov r8, qword ptr [rbp - 56]
	jmp .Ldf1e7
	.size EnumResourceNamesA, . - EnumResourceNamesA
.endif

// Calls the callback for every language of one resource, wide names.
.ifndef FROM_C_EnumResourceLanguagesW
	.section .text.EnumResourceLanguagesW,"ax",@progbits
	.globl EnumResourceLanguagesW
	.type EnumResourceLanguagesW,@function
EnumResourceLanguagesW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	test rcx, rcx
	je .Ldf2e8
	mov rbx, r8
	mov r14, rcx
	mov r15, rdx
	mov r12, rsi
	mov r13, rdi
	mov qword ptr [rbp - 96], rsi
	mov qword ptr [rbp - 88], rdx
	call find_module_by_address
	test rax, rax
	je .Ldf2d7
	cmp qword ptr [rax + 16], r13
	je .Ldf30d
.Ldf2d7:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1812
	jmp .Ldf2f7
.Ldf2e8:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Ldf2f7:
	xor ebx, ebx
.Ldf2f9:
	mov eax, ebx
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldf30d:
	cmp qword ptr [rax + 32], 0
	je .Ldf2d7
	mov rsi, qword ptr [rax + 24]
	lea rdx, [rbp - 128]
	mov rdi, r13
	call locate_resource_directory
	test al, al
	je .Ldf2d7
	mov qword ptr [rbp - 72], rbx
	lea rax, [rbp - 44]
	mov dword ptr [rax], 0
	xor eax, eax
	mov bl, 1
	xor esi, esi
.Ldf33c:
	mov rdx, qword ptr [rbp + 8*rax - 96]
	lea rdi, [rbp - 128]
	lea rcx, [rbp - 44]
	call find_resource_directory_entry
	test al, al
	je .Ldf3a1
	mov esi, dword ptr [rbp - 44]
	test esi, esi
	jns .Ldf3a1
	and esi, 2147483647
	mov eax, 1
	xor edi, edi
	test bl, 1
	mov ebx, 0
	jne .Ldf33c
	mov rax, qword ptr [rbp - 104]
	lea rcx, [rax - 16]
	cmp rcx, rsi
	jae .Ldf3be
.Ldf37d:
	xor eax, eax
	xor ebx, ebx
	test edi, edi
	setne bl
	mov r14d, 1813
	cmovne r14d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	jmp .Ldf2f9
.Ldf3a1:
	movzx eax, bl
	and eax, 1
	mov ebx, 1814
	sub ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	jmp .Ldf2f7
.Ldf3be:
	mov rcx, qword ptr [rbp - 120]
	add rcx, rsi
	add rcx, 16
	movzx edx, word ptr [rcx - 4]
	movzx edi, word ptr [rcx - 2]
	add edi, edx
	sub rax, rsi
	add rax, -16
	shr rax, 3
	xor edx, edx
	cmp rax, rdi
	cmovb edi, edx
	cmovae rdx, rcx
	mov qword ptr [rbp - 64], rdx
	jb .Ldf37d
	test edi, edi
	je .Ldf37d
	mov eax, edi
	mov qword ptr [rbp - 56], rax
	xor ebx, ebx
	xor esi, esi
.Ldf3fe:
	mov rax, qword ptr [rbp - 64]
	movzx r9d, word ptr [rax + 8*rsi]
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rsp + 32], rax
	mov rcx, r13
	mov rdx, r12
	mov r8, r15
	call r14
	test eax, eax
	je .Ldf2f9
	inc rsi
	cmp qword ptr [rbp - 56], rsi
	jne .Ldf3fe
	jmp .Ldf37d
	.size EnumResourceLanguagesW, . - EnumResourceLanguagesW
.endif

// Calls the callback for every language of one resource, narrow names.
.ifndef FROM_C_EnumResourceLanguagesA
	.section .text.EnumResourceLanguagesA,"ax",@progbits
	.globl EnumResourceLanguagesA
	.type EnumResourceLanguagesA,@function
EnumResourceLanguagesA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1176
	mov qword ptr [rbp - 72], r8
	mov r14, rcx
	mov r15, rdx
	mov r12, rsi
	mov r13, rdi
	lea rbx, [rbp - 1168]
	mov rdi, rbx
	call convert_resource_name
	mov rbx, qword ptr [rbx + 512]
	lea rdi, [rbp - 648]
	mov rsi, r15
	call convert_resource_name
	test r14, r14
	je .Ldf4b3
	mov rax, qword ptr [rbp - 136]
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 88], rax
	mov rdi, r13
	call find_module_by_address
	test rax, rax
	je .Ldf4a2
	cmp qword ptr [rax + 16], r13
	je .Ldf4d8
.Ldf4a2:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1812
	jmp .Ldf4c2
.Ldf4b3:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Ldf4c2:
	xor ebx, ebx
.Ldf4c4:
	mov eax, ebx
	add rsp, 1176
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldf4d8:
	cmp qword ptr [rax + 32], 0
	je .Ldf4a2
	mov rsi, qword ptr [rax + 24]
	lea rdx, [rbp - 128]
	mov rdi, r13
	call locate_resource_directory
	test al, al
	je .Ldf4a2
	lea rax, [rbp - 44]
	mov dword ptr [rax], 0
	xor eax, eax
	mov bl, 1
	xor esi, esi
.Ldf503:
	mov rdx, qword ptr [rbp + 8*rax - 96]
	lea rdi, [rbp - 128]
	lea rcx, [rbp - 44]
	call find_resource_directory_entry
	test al, al
	je .Ldf568
	mov esi, dword ptr [rbp - 44]
	test esi, esi
	jns .Ldf568
	and esi, 2147483647
	mov eax, 1
	xor edi, edi
	test bl, 1
	mov ebx, 0
	jne .Ldf503
	mov rax, qword ptr [rbp - 104]
	lea rcx, [rax - 16]
	cmp rcx, rsi
	jae .Ldf585
.Ldf544:
	xor eax, eax
	xor ebx, ebx
	test edi, edi
	setne bl
	mov r14d, 1813
	cmovne r14d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	jmp .Ldf4c4
.Ldf568:
	movzx eax, bl
	and eax, 1
	mov ebx, 1814
	sub ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	jmp .Ldf4c2
.Ldf585:
	mov rcx, qword ptr [rbp - 120]
	add rcx, rsi
	add rcx, 16
	movzx edx, word ptr [rcx - 4]
	movzx edi, word ptr [rcx - 2]
	add edi, edx
	sub rax, rsi
	add rax, -16
	shr rax, 3
	xor edx, edx
	cmp rax, rdi
	cmovb edi, edx
	cmovae rdx, rcx
	mov qword ptr [rbp - 64], rdx
	jb .Ldf544
	test edi, edi
	je .Ldf544
	mov eax, edi
	mov qword ptr [rbp - 56], rax
	xor ebx, ebx
	xor esi, esi
.Ldf5c5:
	mov rax, qword ptr [rbp - 64]
	movzx r9d, word ptr [rax + 8*rsi]
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rsp + 32], rax
	mov rcx, r13
	mov rdx, r12
	mov r8, r15
	call r14
	test eax, eax
	je .Ldf4c4
	inc rsi
	cmp qword ptr [rbp - 56], rsi
	jne .Ldf5c5
	jmp .Ldf544
	.size EnumResourceLanguagesA, . - EnumResourceLanguagesA
.endif

// Returns the fixed table of functions this part offers.
.ifndef FROM_C_get_resource_export_table_df5f9
	.section .text.get_resource_export_table_df5f9,"ax",@progbits
	.globl get_resource_export_table_df5f9
	.type get_resource_export_table_df5f9,@function
get_resource_export_table_df5f9:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_kernel_pointer_1f72f0]
	pop rbp
	ret
	lea rax, [rip + SHGetFolderPathW]
	jmp inside_434d7
	lea rax, [rip + SHGetFolderPathA]
	jmp inside_434d7
	lea rax, [rip + allocate_global_block]
	jmp inside_434d7
	lea rax, [rip + GlobalFree]
	jmp inside_434d7
	lea rax, [rip + GlobalLock]
	jmp inside_434d7
	lea rax, [rip + GlobalUnlock]
	jmp inside_434d7
	lea rax, [rip + GlobalSize]
	jmp inside_434d7
	lea rax, [rip + GlobalReAlloc]
	jmp inside_434d7
	lea rax, [rip + GlobalFlags]
	jmp inside_434d7
	lea rax, [rip + GlobalHandle]
	jmp inside_434d7
	lea rax, [rip + CoTaskMemAlloc]
	jmp inside_434d7
	lea rax, [rip + reallocate_shared_block]
	jmp inside_434d7
	lea rax, [rip + CoTaskMemFree]
	jmp inside_434d7
	lea rax, [rip + get_current_system_time]
	jmp inside_434d7
	lea rax, [rip + SHGetKnownFolderPath]
	jmp inside_434d7
	.size get_resource_export_table_df5f9, . - get_resource_export_table_df5f9
.endif

// Splits the current time into year, month, day and time fields.
.ifndef FROM_C_get_current_system_time
	.section .text.get_current_system_time,"ax",@progbits
	.globl get_current_system_time
	.type get_current_system_time,@function
get_current_system_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call get_default_file_time
	mov rsi, rax
	movabs rcx, 3777893186295716171
	mul rcx
	mov rcx, rdx
	shr rcx, 11
	movabs rdx, -6709238516040760861
	mov rax, rsi
	mul rdx
	mov rsi, rdx
	movabs rdx, 874512311642527
	mov rax, rcx
	mul rdx
	shr rsi, 39
	shr rdx, 12
	imul rax, rdx, 86400000
	sub rcx, rax
	lea eax, [rsi + 584694]
	imul rdx, rax, 15051803
	shr rdx, 41
	imul eax, edx, 146097
	neg eax
	add eax, esi
	add eax, 584694
	imul r8, rax, 2941759
	shr r8, 32
	imul rdi, rax, 470373
	shr rdi, 34
	add edi, eax
	sub edi, r8d
	cmp eax, 146096
	adc edi, -1
	imul r9, rdi, 1729753953
	shr r9, 32
	mov r10d, edi
	mov r11d, 3855821599
	imul r11, rdi
	mov r8d, edi
	sub r8d, r9d
	shr r8d
	add r8d, r9d
	shr r8d, 8
	shr r10d, 2
	imul rdi, r10, 1506180313
	shr rdi, 39
	shr r11, 47
	imul r9d, r8d, 4294966931
	sub eax, edi
	add eax, r11d
	add eax, r9d
	lea r9d, [rax + 4*rax]
	add r9d, 2
	mov r10d, 3593175255
	imul r10, r9
	shr r10, 39
	lea r11d, [r10 - 9]
	lea edi, [r10 + 3]
	cmp r9d, 1530
	cmovae edi, r11d
	imul edx, edx, 400
	cmp edi, 3
	adc edx, r8d
	mov r8d, esi
	inc r8d
	imul r8, r8, 613566757
	shr r8, 32
	lea r9d, [8*r8]
	sub r8d, r9d
	lea r9d, [rsi + r8]
	inc r9d
	imul esi, r10d, 153
	add esi, 2
	mov r11d, 3435973837
	imul r11, rsi
	shr r11, 34
	imul rsi, rcx, 39093747
	shr rsi, 47
	imul r8, rcx, 146601551
	shr r8, 43
	imul r10d, r8d, 2185
	shr r10d, 17
	imul r10d, r10d, 60
	sub r8d, r10d
	imul r10, rcx, 68719477
	shr r10, 36
	imul r14, r10, 71582789
	shr r14, 32
	imul r14d, r14d, 60
	imul r15d, r10d, 1000
	sub r10d, r14d
	sub ecx, r15d
	sub eax, r11d
	inc eax
	shl rax, 48
	shl r9, 32
	or r9, rax
	shl edi, 16
	or rdi, r9
	movzx eax, dx
	or rax, rdi
	shl rcx, 48
	shl r10, 32
	or r10, rcx
	shl r8d, 16
	or r8, r10
	or r8, rsi
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], r8
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_current_system_time, . - get_current_system_time
.endif

// Adds a wide name to the local atom table.
.ifndef FROM_C_AddAtomW
	.section .text.AddAtomW,"ax",@progbits
	.globl AddAtomW
	.type AddAtomW,@function
AddAtomW:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	lea rbx, [rbp - 452]
	mov rdi, rbx
	mov rsi, rcx
	call make_atom_key_wide
	cmp byte ptr [rbx + 256], 0
	je .Ldfe97
	lea rsi, [rbp - 452]
	xor edi, edi
	call add_atom_to_table
	jmp .Ldfeb4
.Ldfe97:
	movzx eax, word ptr [rbp - 194]
	test ax, ax
	jne .Ldfeb4
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Ldfeb4:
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size AddAtomW, . - AddAtomW
.endif

// Adds a narrow name to the local atom table.
.ifndef FROM_C_AddAtomA
	.section .text.AddAtomA,"ax",@progbits
	.globl AddAtomA
	.type AddAtomA,@function
AddAtomA:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	lea rbx, [rbp - 452]
	mov rdi, rbx
	mov rsi, rcx
	call make_atom_key_narrow
	cmp byte ptr [rbx + 256], 0
	je .Ldff71
	lea rsi, [rbp - 452]
	xor edi, edi
	call add_atom_to_table
	jmp .Ldff8e
.Ldff71:
	movzx eax, word ptr [rbp - 194]
	test ax, ax
	jne .Ldff8e
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Ldff8e:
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size AddAtomA, . - AddAtomA
.endif

// Adds a wide name to the global atom table.
.ifndef FROM_C_GlobalAddAtomW
	.section .text.GlobalAddAtomW,"ax",@progbits
	.globl GlobalAddAtomW
	.type GlobalAddAtomW,@function
GlobalAddAtomW:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	lea rbx, [rbp - 452]
	mov rdi, rbx
	mov rsi, rcx
	call make_atom_key_wide
	cmp byte ptr [rbx + 256], 0
	je .Le004e
	lea rsi, [rbp - 452]
	mov edi, 1
	call add_atom_to_table
	jmp .Le006b
.Le004e:
	movzx eax, word ptr [rbp - 194]
	test ax, ax
	jne .Le006b
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Le006b:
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	.size GlobalAddAtomW, . - GlobalAddAtomW
.endif

// Adds a narrow name to the global atom table.
.ifndef FROM_C_GlobalAddAtomA
	.section .text.GlobalAddAtomA,"ax",@progbits
	.globl GlobalAddAtomA
	.type GlobalAddAtomA,@function
GlobalAddAtomA:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	lea rbx, [rbp - 452]
	mov rdi, rbx
	mov rsi, rcx
	call make_atom_key_narrow
	cmp byte ptr [rbx + 256], 0
	je .Le012c
	lea rsi, [rbp - 452]
	mov edi, 1
	call add_atom_to_table
	jmp .Le0149
.Le012c:
	movzx eax, word ptr [rbp - 194]
	test ax, ax
	jne .Le0149
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Le0149:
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	.size GlobalAddAtomA, . - GlobalAddAtomA
.endif

// Looks up a wide name in the local atom table.
.ifndef FROM_C_FindAtomW
	.section .text.FindAtomW,"ax",@progbits
	.globl FindAtomW
	.type FindAtomW,@function
FindAtomW:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	lea rbx, [rbp - 452]
	mov rdi, rbx
	mov rsi, rcx
	call make_atom_key_wide
	cmp byte ptr [rbx + 256], 0
	je .Le0207
	lea rsi, [rbp - 452]
	xor edi, edi
	call find_atom_in_table
	jmp .Le020e
.Le0207:
	movzx eax, word ptr [rbp - 194]
.Le020e:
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size FindAtomW, . - FindAtomW
.endif

// Looks up a narrow name in the local atom table.
.ifndef FROM_C_FindAtomA
	.section .text.FindAtomA,"ax",@progbits
	.globl FindAtomA
	.type FindAtomA,@function
FindAtomA:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	lea rbx, [rbp - 452]
	mov rdi, rbx
	mov rsi, rcx
	call make_atom_key_narrow
	cmp byte ptr [rbx + 256], 0
	je .Le02cb
	lea rsi, [rbp - 452]
	xor edi, edi
	call find_atom_in_table
	jmp .Le02d2
.Le02cb:
	movzx eax, word ptr [rbp - 194]
.Le02d2:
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size FindAtomA, . - FindAtomA
.endif

// Looks up a wide name in the global atom table.
.ifndef FROM_C_GlobalFindAtomW
	.section .text.GlobalFindAtomW,"ax",@progbits
	.globl GlobalFindAtomW
	.type GlobalFindAtomW,@function
GlobalFindAtomW:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	lea rbx, [rbp - 452]
	mov rdi, rbx
	mov rsi, rcx
	call make_atom_key_wide
	cmp byte ptr [rbx + 256], 0
	je .Le0392
	lea rsi, [rbp - 452]
	mov edi, 1
	call find_atom_in_table
	jmp .Le0399
.Le0392:
	movzx eax, word ptr [rbp - 194]
.Le0399:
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	.size GlobalFindAtomW, . - GlobalFindAtomW
.endif

// Looks up a narrow name in the global atom table.
.ifndef FROM_C_GlobalFindAtomA
	.section .text.GlobalFindAtomA,"ax",@progbits
	.globl GlobalFindAtomA
	.type GlobalFindAtomA,@function
GlobalFindAtomA:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	lea rbx, [rbp - 452]
	mov rdi, rbx
	mov rsi, rcx
	call make_atom_key_narrow
	cmp byte ptr [rbx + 256], 0
	je .Le045a
	lea rsi, [rbp - 452]
	mov edi, 1
	call find_atom_in_table
	jmp .Le0461
.Le045a:
	movzx eax, word ptr [rbp - 194]
.Le0461:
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	.size GlobalFindAtomA, . - GlobalFindAtomA
.endif

// Lowers the use count of a local atom.
.ifndef FROM_C_DeleteAtom
	.section .text.DeleteAtom,"ax",@progbits
	.globl DeleteAtom
	.type DeleteAtom,@function
DeleteAtom:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 168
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
	movzx eax, cx
	cmp eax, 49152
	jae .Le0509
	xor ebx, ebx
	jmp .Le0566
.Le0509:
	mov ebx, ecx
	mov r14d, 6
	cmp eax, 49215
	ja .Le055a
	mov eax, ebx
	and eax, 16383
	mov r15d, eax
	shl r15d, 4
	lea rcx, [rip + windows_kernel_data_3e1db0]
	add r15, rcx
	mov rdi, qword ptr [r15]
	test rdi, rdi
	je .Le055a
	shl eax, 4
	xor r14d, r14d
	dec dword ptr [rax + rcx + 8]
	mov ebx, 0
	jne .Le055a
	call free
	mov qword ptr [r15], 0
	xor r14d, r14d
	xor ebx, ebx
.Le055a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.Le0566:
	mov eax, ebx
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size DeleteAtom, . - DeleteAtom
.endif

// Lowers the use count of a global atom.
.ifndef FROM_C_GlobalDeleteAtom
	.section .text.GlobalDeleteAtom,"ax",@progbits
	.globl GlobalDeleteAtom
	.type GlobalDeleteAtom,@function
GlobalDeleteAtom:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 168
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
	movzx eax, cx
	cmp eax, 49152
	jae .Le0617
	xor ebx, ebx
	jmp .Le067d
.Le0617:
	mov ebx, ecx
	mov r14d, 6
	cmp eax, 49215
	ja .Le0671
	mov eax, ebx
	and eax, 16383
	mov edx, eax
	shl edx, 4
	lea rcx, [rip + windows_kernel_data_3e1db0]
	lea r15, [rdx + rcx]
	add r15, 1024
	mov rdi, qword ptr [r15]
	test rdi, rdi
	je .Le0671
	shl eax, 4
	xor r14d, r14d
	dec dword ptr [rax + rcx + 1032]
	mov ebx, 0
	jne .Le0671
	call free
	mov qword ptr [r15], 0
	xor r14d, r14d
	xor ebx, ebx
.Le0671:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.Le067d:
	mov eax, ebx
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size GlobalDeleteAtom, . - GlobalDeleteAtom
.endif

// Copies the name of a local atom as wide text.
.ifndef FROM_C_GetAtomNameW
	.section .text.GetAtomNameW,"ax",@progbits
	.globl GetAtomNameW
	.type GetAtomNameW,@function
GetAtomNameW:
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
	test rdx, rdx
	je .Le0761
	mov ebx, r8d
	test r8d, r8d
	jle .Le0761
	mov r14, rdx
	mov eax, ecx
	movzx ecx, cx
	lea edx, [rax - 1]
	movzx edx, dx
	cmp edx, 49150
	ja .Le0772
	lea rdx, [rip + aU]
	lea r15, [rbp - 216]
	mov esi, 8
	mov rdi, r15
	xor eax, eax
	call measure_text_length_import
	jmp .Le0798
.Le0761:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Le07c0
.Le0772:
	and eax, 65472
	cmp eax, 49152
	jne .Le07b0
	add ecx, 4294918144
	shl rcx, 4
	lea rax, [rip + windows_kernel_data_3e1db0]
	mov r15, qword ptr [rcx + rax]
	test r15, r15
	je .Le07b0
.Le0798:
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_wide_output
	cmp eax, ebx
	jb .Le07c2
	mov ebx, 122
	jmp .Le07b5
.Le07b0:
	mov ebx, 6
.Le07b5:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
.Le07c0:
	xor eax, eax
.Le07c2:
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
	int3
	.size GetAtomNameW, . - GetAtomNameW
.endif

// Copies the name of a local atom as narrow text.
.ifndef FROM_C_GetAtomNameA
	.section .text.GetAtomNameA,"ax",@progbits
	.globl GetAtomNameA
	.type GetAtomNameA,@function
GetAtomNameA:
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
	test rdx, rdx
	je .Le08a5
	mov ebx, r8d
	test r8d, r8d
	jle .Le08a5
	mov r14, rdx
	mov eax, ecx
	movzx ecx, cx
	lea edx, [rax - 1]
	movzx edx, dx
	cmp edx, 49150
	ja .Le08b6
	lea rdx, [rip + aU]
	lea r15, [rbp - 216]
	mov esi, 8
	mov rdi, r15
	xor eax, eax
	call measure_text_length_import
	jmp .Le08dc
.Le08a5:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Le0904
.Le08b6:
	and eax, 65472
	cmp eax, 49152
	jne .Le08f4
	add ecx, 4294918144
	shl rcx, 4
	lea rax, [rip + windows_kernel_data_3e1db0]
	mov r15, qword ptr [rcx + rax]
	test r15, r15
	je .Le08f4
.Le08dc:
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_narrow_output
	cmp eax, ebx
	jb .Le0906
	mov ebx, 122
	jmp .Le08f9
.Le08f4:
	mov ebx, 6
.Le08f9:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
.Le0904:
	xor eax, eax
.Le0906:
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
	int3
	.size GetAtomNameA, . - GetAtomNameA
.endif

// Copies the name of a global atom as wide text.
.ifndef FROM_C_GlobalGetAtomNameW
	.section .text.GlobalGetAtomNameW,"ax",@progbits
	.globl GlobalGetAtomNameW
	.type GlobalGetAtomNameW,@function
GlobalGetAtomNameW:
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
	test rdx, rdx
	je .Le09e9
	mov ebx, r8d
	test r8d, r8d
	jle .Le09e9
	mov r14, rdx
	mov eax, ecx
	movzx ecx, cx
	lea edx, [rax - 1]
	movzx edx, dx
	cmp edx, 49150
	ja .Le09fa
	lea rdx, [rip + aU]
	lea r15, [rbp - 216]
	mov esi, 8
	mov rdi, r15
	xor eax, eax
	call measure_text_length_import
	jmp .Le0a24
.Le09e9:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Le0a4c
.Le09fa:
	and eax, 65472
	cmp eax, 49152
	jne .Le0a3c
	add ecx, 4294918144
	shl rcx, 4
	lea rax, [rip + windows_kernel_data_3e1db0]
	mov r15, qword ptr [rcx + rax + 1024]
	test r15, r15
	je .Le0a3c
.Le0a24:
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_wide_output
	cmp eax, ebx
	jb .Le0a4e
	mov ebx, 122
	jmp .Le0a41
.Le0a3c:
	mov ebx, 6
.Le0a41:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
.Le0a4c:
	xor eax, eax
.Le0a4e:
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
	int3
	.size GlobalGetAtomNameW, . - GlobalGetAtomNameW
.endif

// Copies the name of a global atom as narrow text.
.ifndef FROM_C_GlobalGetAtomNameA
	.section .text.GlobalGetAtomNameA,"ax",@progbits
	.globl GlobalGetAtomNameA
	.type GlobalGetAtomNameA,@function
GlobalGetAtomNameA:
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
	test rdx, rdx
	je .Le0b31
	mov ebx, r8d
	test r8d, r8d
	jle .Le0b31
	mov r14, rdx
	mov eax, ecx
	movzx ecx, cx
	lea edx, [rax - 1]
	movzx edx, dx
	cmp edx, 49150
	ja .Le0b42
	lea rdx, [rip + aU]
	lea r15, [rbp - 216]
	mov esi, 8
	mov rdi, r15
	xor eax, eax
	call measure_text_length_import
	jmp .Le0b6c
.Le0b31:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Le0b94
.Le0b42:
	and eax, 65472
	cmp eax, 49152
	jne .Le0b84
	add ecx, 4294918144
	shl rcx, 4
	lea rax, [rip + windows_kernel_data_3e1db0]
	mov r15, qword ptr [rcx + rax + 1024]
	test r15, r15
	je .Le0b84
.Le0b6c:
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_narrow_output
	cmp eax, ebx
	jb .Le0b96
	mov ebx, 122
	jmp .Le0b89
.Le0b84:
	mov ebx, 6
.Le0b89:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
.Le0b94:
	xor eax, eax
.Le0b96:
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
	int3
	lea rax, [rip + MulDiv]
	jmp inside_434d7
	lea rax, [rip + lstrcmp]
	jmp inside_434d7
	lea rax, [rip + IsBadCodePtr]
	jmp inside_434d7
	lea rax, [rip + IsBadStringPtrA]
	jmp inside_434d7
	lea rax, [rip + IsBadStringPtrW]
	jmp inside_434d7
	lea rax, [rip + fill_fixed_version_block_first]
	jmp inside_434d7
	lea rax, [rip + fill_fixed_version_block_second]
	jmp inside_434d7
	lea rax, [rip + enumerate_three_fixed_names]
	jmp inside_434d7
	lea rax, [rip + answer_zero_stub]
	jmp inside_434d7
	lea rax, [rip + GetStringTypeA_e2113]
	jmp inside_434d7
	lea rax, [rip + return_given_value]
	jmp inside_434d7
	lea rax, [rip + DebugBreak]
	jmp inside_434d7
	lea rax, [rip + return_fixed_seven]
	jmp inside_434d7
	.size GlobalGetAtomNameA, . - GlobalGetAtomNameA
.endif

// Returns no stack frames and clears the hash.
.ifndef FROM_C_CaptureStackBackTrace
	.section .text.CaptureStackBackTrace,"ax",@progbits
	.globl CaptureStackBackTrace
	.type CaptureStackBackTrace,@function
CaptureStackBackTrace:
	push rbp
	mov rbp, rsp
	test r9, r9
	je .Le0c92
	mov dword ptr [r9], 0
.Le0c92:
	xor eax, eax
	pop rbp
	ret
	lea rax, [rip + GetSystemTimeAdjustment]
	jmp inside_434d7
	lea rax, [rip + GetDynamicTimeZoneInformation]
	jmp inside_434d7
	.size CaptureStackBackTrace, . - CaptureStackBackTrace
.endif

// Succeeds when an output is given, else reports a bad parameter.
.ifndef FROM_C_GetTimeZoneInformationForYear
	.section .text.GetTimeZoneInformationForYear,"ax",@progbits
	.globl GetTimeZoneInformationForYear
	.type GetTimeZoneInformationForYear,@function
GetTimeZoneInformationForYear:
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
	test r8, r8
	je .Le0d0f
	mov edx, 172
	mov rdi, r8
	xor esi, esi
	call memset
	mov eax, 1
	jmp .Le0d20
.Le0d0f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Le0d20:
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
	.size GetTimeZoneInformationForYear, . - GetTimeZoneInformationForYear
.endif

// Unsure: clears the last error and returns success.
.ifndef FROM_C_succeed_and_clear_error_e1794
	.section .text.succeed_and_clear_error_e1794,"ax",@progbits
	.globl succeed_and_clear_error_e1794
	.type succeed_and_clear_error_e1794,@function
succeed_and_clear_error_e1794:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, 1
	pop rbp
	ret
	.size succeed_and_clear_error_e1794, . - succeed_and_clear_error_e1794
.endif

// Unsure: returns a fixed static address, or reports a bad parameter.
.ifndef FROM_C_get_fixed_static_object
	.section .text.get_fixed_static_object,"ax",@progbits
	.globl get_fixed_static_object
	.type get_fixed_static_object,@function
get_fixed_static_object:
	test rdi, rdi
	.byte 0x74,0x08
	lea rax, [rip + windows_kernel_data_3e1d34]
	ret
	.size get_fixed_static_object, . - get_fixed_static_object
.endif

// Sets the bad parameter error and returns zero.
.ifndef FROM_C_report_bad_parameter_null
	.section .text.report_bad_parameter_null,"ax",@progbits
	.globl report_bad_parameter_null
	.type report_bad_parameter_null,@function
report_bad_parameter_null:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size report_bad_parameter_null, . - report_bad_parameter_null
.endif

// Sets the access denied error and returns failure.
.ifndef FROM_C_refuse_with_access_denied
	.section .text.refuse_with_access_denied,"ax",@progbits
	.globl refuse_with_access_denied
	.type refuse_with_access_denied,@function
refuse_with_access_denied:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	pop rbp
	ret
	.size refuse_with_access_denied, . - refuse_with_access_denied
.endif

// Sets the not supported error and returns failure.
.ifndef FROM_C_refuse_as_not_supported
	.section .text.refuse_as_not_supported,"ax",@progbits
	.globl refuse_as_not_supported
	.type refuse_as_not_supported,@function
refuse_as_not_supported:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 50
	xor eax, eax
	pop rbp
	ret
	.size refuse_as_not_supported, . - refuse_as_not_supported
.endif

// Turns a wide name or small number into an atom lookup key.
.ifndef FROM_C_make_atom_key_wide
	.section .text.make_atom_key_wide,"ax",@progbits
	.globl make_atom_key_wide
	.type make_atom_key_wide,@function
make_atom_key_wide:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov r14, rdi
	mov edx, 256
	xor esi, esi
	call memset
	mov word ptr [r14 + 258], 0
	cmp rbx, 65536
	jb .Le1cda
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, rbx
	mov ecx, 4294967295
	mov r8, r14
	mov r9d, 256
	call convert_utf16_if_no_length
	test eax, eax
	setg byte ptr [r14 + 256]
	jg .Le1cf6
	jmp .Le1ce2
.Le1cda:
	mov byte ptr [r14 + 256], 0
.Le1ce2:
	xor eax, eax
	cmp rbx, 49152
	cmovae ebx, eax
	mov word ptr [r14 + 258], bx
.Le1cf6:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size make_atom_key_wide, . - make_atom_key_wide
.endif

// Raises the count of an existing atom or stores it in a free slot.
.ifndef FROM_C_add_atom_to_table
	.section .text.add_atom_to_table,"ax",@progbits
	.globl add_atom_to_table
	.type add_atom_to_table,@function
add_atom_to_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rsi
	mov r15d, edi
	call find_atom_in_table
	mov r12d, r15d
	test ax, ax
	je .Le1d42
	mov ebx, eax
	movzx eax, ax
	shl eax, 4
	shl r12, 10
	lea rcx, [rip + windows_kernel_data_3e1db0]
	add rcx, r12
	inc dword ptr [rax + rcx - 786424]
	jmp .Le1dce
.Le1d42:
	shl r12, 10
	mov bx, 49152
	xor r13d, r13d
	lea r15, [rip + windows_kernel_data_3e1db0]
.Le1d54:
	lea rax, [r12 + r13]
	cmp qword ptr [r15 + rax], 0
	je .Le1d70
	inc ebx
	add r13, 16
	cmp r13, 1024
	jne .Le1d54
	jmp .Le1dbd
.Le1d70:
	mov rdi, r14
	call strlen
	inc rax
	mov qword ptr [rbp - 48], rax
	mov rdi, rax
	call malloc
	add r15, r12
	mov qword ptr [r13 + r15], rax
	test rax, rax
	je .Le1dbd
	mov rdi, rax
	mov rsi, r14
	mov rdx, qword ptr [rbp - 48]
	call memcpy_import
	mov dword ptr [r13 + r15 + 8], 1
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	jmp .Le1dce
.Le1dbd:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	xor ebx, ebx
.Le1dce:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_atom_to_table, . - add_atom_to_table
.endif

// Searches an atom table for a name and returns its number.
.ifndef FROM_C_find_atom_in_table
	.section .text.find_atom_in_table,"ax",@progbits
	.globl find_atom_in_table
	.type find_atom_in_table,@function
find_atom_in_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rsi
	mov r15d, edi
	shl r15, 10
	mov bx, 49152
	xor r12d, r12d
	lea r13, [rip + windows_kernel_data_3e1db0]
.Le1e05:
	lea rax, [r15 + r12]
	mov rdi, qword ptr [r13 + rax]
	test rdi, rdi
	je .Le1e1f
	mov rsi, r14
	call strstr
	test eax, eax
	je .Le1e3f
.Le1e1f:
	inc ebx
	add r12, 16
	cmp r12, 1024
	jne .Le1e05
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	xor ebx, ebx
.Le1e3f:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_atom_in_table, . - find_atom_in_table
.endif

// Turns a narrow name or small number into an atom lookup key.
.ifndef FROM_C_make_atom_key_narrow
	.section .text.make_atom_key_narrow,"ax",@progbits
	.globl make_atom_key_narrow
	.type make_atom_key_narrow,@function
make_atom_key_narrow:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov edx, 256
	xor esi, esi
	call memset
	mov word ptr [r14 + 258], 0
	cmp rbx, 65536
	jb .Le1ea3
	mov rdi, rbx
	call strlen
	cmp rax, 256
	setb byte ptr [r14 + 256]
	jae .Le1eab
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp copy_string_bounded_import
.Le1ea3:
	mov byte ptr [r14 + 256], 0
.Le1eab:
	xor eax, eax
	cmp rbx, 49152
	cmovae ebx, eax
	mov word ptr [r14 + 258], bx
	pop rbx
	pop r14
	pop rbp
	ret
	.size make_atom_key_narrow, . - make_atom_key_narrow
.endif

// Unsure: fills a 12 or 32 byte block with fixed version numbers.
.ifndef FROM_C_fill_fixed_version_block_first
	.section .text.fill_fixed_version_block_first,"ax",@progbits
	.globl fill_fixed_version_block_first
	.type fill_fixed_version_block_first,@function
fill_fixed_version_block_first:
	cmp edi, 1
	.byte 0x75,0x38
	test rdx, rdx
	.byte 0x74,0x33
	mov ecx, dword ptr [rdx]
	cmp ecx, 12
	je .Le202a
	cmp ecx, 32
	.byte 0x75,0x27
.Le202a:
	movabs rax, 1692169870377733
	mov qword ptr [rdx + 4], rax
	mov eax, 1
	cmp ecx, 32
	jne .Le2050
	mov dword ptr [rdx + 12], 1033
	xorps xmm0, xmm0
	movups xmmword ptr [rdx + 16], xmm0
.Le2050:
	ret
	.size fill_fixed_version_block_first, . - fill_fixed_version_block_first
.endif

// Sets the bad parameter error and returns zero.
.ifndef FROM_C_report_bad_version_request_first
	.section .text.report_bad_version_request_first,"ax",@progbits
	.globl report_bad_version_request_first
	.type report_bad_version_request_first,@function
report_bad_version_request_first:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size report_bad_version_request_first, . - report_bad_version_request_first
.endif

// Unsure: twin that fills a block with fixed version numbers.
.ifndef FROM_C_fill_fixed_version_block_second
	.section .text.fill_fixed_version_block_second,"ax",@progbits
	.globl fill_fixed_version_block_second
	.type fill_fixed_version_block_second,@function
fill_fixed_version_block_second:
	cmp edi, 1
	.byte 0x75,0x38
	test rdx, rdx
	.byte 0x74,0x33
	mov ecx, dword ptr [rdx]
	cmp ecx, 12
	je .Le207e
	cmp ecx, 32
	.byte 0x75,0x27
.Le207e:
	movabs rax, 1692169870377733
	mov qword ptr [rdx + 4], rax
	mov eax, 1
	cmp ecx, 32
	jne .Le20a4
	mov dword ptr [rdx + 12], 1033
	xorps xmm0, xmm0
	movups xmmword ptr [rdx + 16], xmm0
.Le20a4:
	ret
	.size fill_fixed_version_block_second, . - fill_fixed_version_block_second
.endif

// Sets the bad parameter error and returns zero.
.ifndef FROM_C_report_bad_version_request_second
	.section .text.report_bad_version_request_second,"ax",@progbits
	.globl report_bad_version_request_second
	.type report_bad_version_request_second,@function
report_bad_version_request_second:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size report_bad_version_request_second, . - report_bad_version_request_second
.endif

// Unsure: returns zero.
.ifndef FROM_C_answer_zero_stub
	.section .text.answer_zero_stub,"ax",@progbits
	.globl answer_zero_stub
	.type answer_zero_stub,@function
answer_zero_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size answer_zero_stub, . - answer_zero_stub
.endif

// Unsure: returns its argument unchanged.
.ifndef FROM_C_return_given_value
	.section .text.return_given_value,"ax",@progbits
	.globl return_given_value
	.type return_given_value,@function
return_given_value:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	pop rbp
	ret
	.size return_given_value, . - return_given_value
.endif

// Raises a breakpoint exception.
.ifndef FROM_C_DebugBreak
	.section .text.DebugBreak,"ax",@progbits
	.globl DebugBreak
	.type DebugBreak,@function
DebugBreak:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	cmp byte ptr [rip + windows_kernel_byte_3e25c8], 1
	jne .Le21ab
	mov rax, qword ptr [rip + windows_kernel_long_3e25c0]
.Le2196:
	mov ecx, 2147483651
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	add rsp, 32
	pop rbp
	ret
.Le21ab:
	lea rdi, [rip + aRaiseexception]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_kernel_long_3e25c0], rax
	mov byte ptr [rip + windows_kernel_byte_3e25c8], 1
	jmp .Le2196
	.size DebugBreak, . - DebugBreak
.endif

// Unsure: returns the number seven.
.ifndef FROM_C_return_fixed_seven
	.section .text.return_fixed_seven,"ax",@progbits
	.globl return_fixed_seven
	.type return_fixed_seven,@function
return_fixed_seven:
	push rbp
	mov rbp, rsp
	mov eax, 7
	pop rbp
	ret
	.size return_fixed_seven, . - return_fixed_seven
.endif

// Returns a fixed clock increment with adjustment off.
.ifndef FROM_C_GetSystemTimeAdjustment
	.section .text.GetSystemTimeAdjustment,"ax",@progbits
	.globl GetSystemTimeAdjustment
	.type GetSystemTimeAdjustment,@function
GetSystemTimeAdjustment:
	test rdi, rdi
	.byte 0x74,0x1f
	test rsi, rsi
	.byte 0x74,0x1a
	test rdx, rdx
	.byte 0x74,0x15
	mov eax, 156250
	mov dword ptr [rsi], eax
	mov dword ptr [rdi], eax
	mov dword ptr [rdx], 1
	mov eax, 1
	ret
	.size GetSystemTimeAdjustment, . - GetSystemTimeAdjustment
.endif

// Sets the bad parameter error and returns zero.
.ifndef FROM_C_report_bad_time_adjustment_request
	.section .text.report_bad_time_adjustment_request,"ax",@progbits
	.globl report_bad_time_adjustment_request
	.type report_bad_time_adjustment_request,@function
report_bad_time_adjustment_request:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size report_bad_time_adjustment_request, . - report_bad_time_adjustment_request
.endif

// Fills a time zone block named UTC.
.ifndef FROM_C_GetDynamicTimeZoneInformation
	.section .text.GetDynamicTimeZoneInformation,"ax",@progbits
	.globl GetDynamicTimeZoneInformation
	.type GetDynamicTimeZoneInformation,@function
GetDynamicTimeZoneInformation:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .Le223d
	mov r14, rdi
	xor ebx, ebx
	mov edx, 432
	xor esi, esi
	call memset
	movabs rax, 287768313941
	mov qword ptr [r14 + 172], rax
	jmp .Le2251
.Le223d:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	mov ebx, 4294967295
.Le2251:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size GetDynamicTimeZoneInformation, . - GetDynamicTimeZoneInformation
.endif

// Puts an object into the first free handle slot.
.ifndef FROM_C_store_object_in_free_slot
	.section .text.store_object_in_free_slot,"ax",@progbits
	.globl store_object_in_free_slot
	.type store_object_in_free_slot,@function
store_object_in_free_slot:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + data_3e3860]
.Lef7b0:
	mov rdx, qword ptr [rax + rcx]
	test rdx, rdx
	je .Lef7c7
	add rax, 8
	cmp rax, 2048
	jne .Lef7b0
	jmp .Lef7cb
.Lef7c7:
	mov qword ptr [rax + rcx], rdi
.Lef7cb:
	test rdx, rdx
	sete al
	pop rbp
	ret
	.size store_object_in_free_slot, . - store_object_in_free_slot
.endif

// Returns the object behind a handle value.
.ifndef FROM_C_look_up_handle_object
	.section .text.look_up_handle_object,"ax",@progbits
	.globl look_up_handle_object
	.type look_up_handle_object,@function
look_up_handle_object:
	push rbp
	mov rbp, rsp
	mov ecx, edi
	and ecx, 3
	lea rdx, [rdi - 256]
	mov rsi, rdx
	shr rsi, 2
	xor eax, eax
	neg rcx
	mov ecx, 0
	sbb ecx, ecx
	or ecx, esi
	cmp rdi, 256
	mov esi, 4294967295
	cmovb ecx, esi
	cmp rdx, 1024
	cmovae ecx, esi
	test ecx, ecx
	js .Lef822
	mov eax, ecx
	lea rcx, [rip + data_3e3860]
	mov rax, qword ptr [rcx + 8*rax]
.Lef822:
	pop rbp
	ret
	.size look_up_handle_object, . - look_up_handle_object
.endif

// Returns the handle value that refers to an object.
.ifndef FROM_C_find_handle_of_object
	.section .text.find_handle_of_object,"ax",@progbits
	.globl find_handle_of_object
	.type find_handle_of_object,@function
find_handle_of_object:
	push rbp
	mov rbp, rsp
	mov ecx, 256
	lea rdx, [rip + data_3e3860]
	xor eax, eax
.Lef836:
	cmp qword ptr [rdx], rdi
	je .Lef84e
	add rcx, 4
	add rdx, 8
	cmp rcx, 1280
	jne .Lef836
	jmp .Lef851
.Lef84e:
	mov rax, rcx
.Lef851:
	pop rbp
	ret
	.size find_handle_of_object, . - find_handle_of_object
.endif

// Frees a handle slot and destroys the object when unused.
.ifndef FROM_C_release_handle_object
	.section .text.release_handle_object,"ax",@progbits
	.globl release_handle_object
	.type release_handle_object,@function
release_handle_object:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, edi
	and eax, 3
	lea rcx, [rdi - 256]
	mov rdx, rcx
	shr rdx, 2
	xor ebx, ebx
	neg rax
	mov eax, 0
	sbb eax, eax
	or eax, edx
	cmp rdi, 256
	mov edx, 4294967295
	cmovb eax, edx
	cmp rcx, 1024
	cmovae eax, edx
	test eax, eax
	js .Lef975
	mov eax, eax
	lea rcx, [rip + data_3e3860]
	mov r14, qword ptr [rcx + 8*rax]
	test r14, r14
	je .Lef973
	mov qword ptr [rcx + 8*rax], 0
	dec dword ptr [r14 + 4]
	mov bl, 1
	jne .Lef975
	mov rax, qword ptr [r14 + 8]
	test rax, rax
	je .Lef960
	mov rdi, r14
	call rax
.Lef960:
	mov rdi, qword ptr [r14 + 16]
	call free
	mov rdi, r14
	call free
	jmp .Lef975
.Lef973:
	xor ebx, ebx
.Lef975:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size release_handle_object, . - release_handle_object
.endif

// Forwards to the handle duplication routine.
.ifndef FROM_C_DuplicateHandle
	.section .text.DuplicateHandle,"ax",@progbits
	.globl DuplicateHandle
	.type DuplicateHandle,@function
DuplicateHandle:
	lea rax, [rip + duplicate_object_handle]
	jmp call_function_with_windows_args
	lea rax, [rip + CreateThread]
	jmp inside_434d7
	lea rax, [rip + GetExitCodeThread]
	jmp inside_434d7
	lea rax, [rip + inside_f087c]
	jmp inside_434d7
	lea rax, [rip + get_current_thread_id_after_call]
	jmp inside_434d7
	lea rax, [rip + inside_f08d5]
	jmp inside_434d7
	lea rax, [rip + GetCurrentThread]
	jmp inside_434d7
	lea rax, [rip + return_fixed_one]
	jmp inside_434d7
	lea rax, [rip + IsThreadAFiber]
	jmp inside_434d7
	lea rax, [rip + return_fixed_zero]
	jmp inside_434d7
	lea rax, [rip + SetThreadPriority]
	jmp inside_434d7
	lea rax, [rip + GetThreadPriority]
	jmp inside_434d7
	lea rax, [rip + GetThreadId]
	jmp inside_434d7
	lea rax, [rip + SuspendThread]
	jmp inside_434d7
	lea rax, [rip + ResumeThread]
	jmp inside_434d7
	lea rax, [rip + TerminateThread]
	jmp inside_434d7
	lea rax, [rip + inside_f0aaa]
	jmp inside_434d7
	lea rax, [rip + run_thread_end_request]
	jmp inside_434d7
	lea rax, [rip + SwitchToThread]
	jmp inside_434d7
	lea rax, [rip + create_event_object]
	jmp inside_434d7
	lea rax, [rip + open_object_by_name]
	jmp inside_434d7
	lea rax, [rip + create_mutex_object]
	jmp inside_434d7
	lea rax, [rip + SetEvent]
	jmp inside_434d7
	lea rax, [rip + ResetEvent]
	jmp inside_434d7
	lea rax, [rip + CreateMutexA]
	jmp inside_434d7
	lea rax, [rip + ReleaseMutex]
	jmp inside_434d7
	lea rax, [rip + create_timer_object]
	jmp inside_434d7
	lea rax, [rip + SetWaitableTimer]
	jmp inside_434d7
	.size DuplicateHandle, . - DuplicateHandle
.endif

// Releases a handle and sets the last error.
.ifndef FROM_C_CloseHandle
	.section .text.CloseHandle,"ax",@progbits
	.globl CloseHandle
	.type CloseHandle,@function
CloseHandle:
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
	.size CloseHandle, . - CloseHandle
.endif

// Returns zero flags for a valid handle.
.ifndef FROM_C_GetHandleInformation
	.section .text.GetHandleInformation,"ax",@progbits
	.globl GetHandleInformation
	.type GetHandleInformation,@function
GetHandleInformation:
	test rsi, rsi
	.byte 0x74,0x59
	mov ecx, edi
	and ecx, 3
	lea rdx, [rdi - 256]
	mov r8, rdx
	shr r8, 2
	xor eax, eax
	neg rcx
	sbb eax, eax
	or eax, r8d
	cmp rdi, 256
	mov ecx, 4294967295
	cmovb eax, ecx
	cmp rdx, 1024
	cmovae eax, ecx
	test eax, eax
	js .Lf04b6
	mov eax, eax
	lea rcx, [rip + data_3e3860]
	cmp qword ptr [rcx + 8*rax], 0
	sete al
	jmp .Lf04b8
.Lf04b6:
	mov al, 1
.Lf04b8:
	cmp rdi, -2
	.byte 0x74,0x1b
	test al, al
	.byte 0x74,0x17
	.size GetHandleInformation, . - GetHandleInformation
.endif

// Sets the invalid handle error.
.ifndef FROM_C_report_invalid_information_handle
	.section .text.report_invalid_information_handle,"ax",@progbits
	.globl report_invalid_information_handle
	.type report_invalid_information_handle,@function
report_invalid_information_handle:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	pop rbp
	ret
	.globl inside_f04d9
inside_f04d9:
	mov dword ptr [rsi], 0
	mov eax, 1
	ret
	.size report_invalid_information_handle, . - report_invalid_information_handle
.endif

// Creates a second handle for an object, also for the current thread.
.ifndef FROM_C_duplicate_object_handle
	.section .text.duplicate_object_handle,"ax",@progbits
	.globl duplicate_object_handle
	.type duplicate_object_handle,@function
duplicate_object_handle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rcx
	mov ecx, esi
	and ecx, 3
	lea rdx, [rsi - 256]
	mov rdi, rdx
	shr rdi, 2
	xor eax, eax
	neg rcx
	sbb eax, eax
	or eax, edi
	cmp rsi, 256
	mov ecx, 4294967295
	cmovb eax, ecx
	cmp rdx, 1024
	cmovae eax, ecx
	test eax, eax
	js .Lf062d
	cmp rsi, -2
	je .Lf0644
	mov eax, eax
	lea rcx, [rip + data_3e3860]
	mov rdi, qword ptr [rcx + 8*rax]
	test rdi, rdi
	je .Lf0633
	mov eax, dword ptr [rbp + 16]
	test al, 1
	jne .Lf068e
	call add_handle_for_object
	mov rcx, rax
	mov qword ptr [rbx], rax
	xor eax, eax
	test rcx, rcx
	setne al
	jmp .Lf069e
.Lf062d:
	cmp rsi, -2
	je .Lf0644
.Lf0633:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	jmp .Lf068a
.Lf0644:
	call create_thread_object
	mov r14, rax
	call get_current_thread_block
	test r14, r14
	je .Lf0680
	mov qword ptr [r14 + 24], rax
	mov ecx, 256
	lea rdx, [rip + data_3e3860]
	xor eax, eax
.Lf0668:
	cmp qword ptr [rdx], r14
	je .Lf0693
	add rcx, 4
	add rdx, 8
	cmp rcx, 1280
	jne .Lf0668
	jmp .Lf0696
.Lf0680:
	mov dword ptr [rax + 7820], 5
.Lf068a:
	xor eax, eax
	jmp .Lf069e
.Lf068e:
	mov qword ptr [rbx], rsi
	jmp .Lf0699
.Lf0693:
	mov rax, rcx
.Lf0696:
	mov qword ptr [rbx], rax
.Lf0699:
	mov eax, 1
.Lf069e:
	pop rbx
	pop r14
	pop rbp
	ret
	.size duplicate_object_handle, . - duplicate_object_handle
.endif

// Puts an object in a free handle slot and raises its count.
.ifndef FROM_C_add_handle_for_object
	.section .text.add_handle_for_object,"ax",@progbits
	.globl add_handle_for_object
	.type add_handle_for_object,@function
add_handle_for_object:
	push rbp
	mov rbp, rsp
	mov eax, 256
	lea rcx, [rip + data_3e3860]
.Lf0711:
	cmp qword ptr [rcx], 0
	je .Lf073a
	add rax, 4
	add rcx, 8
	cmp rax, 1280
	jne .Lf0711
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	jmp .Lf0740
.Lf073a:
	mov qword ptr [rcx], rdi
	inc dword ptr [rdi + 4]
.Lf0740:
	pop rbp
	ret
	.size add_handle_for_object, . - add_handle_for_object
.endif

// Unsure: returns the number one.
.ifndef FROM_C_return_fixed_one
	.section .text.return_fixed_one,"ax",@progbits
	.globl return_fixed_one
	.type return_fixed_one,@function
return_fixed_one:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size return_fixed_one, . - return_fixed_one
.endif

// Unsure: returns zero.
.ifndef FROM_C_return_fixed_zero
	.section .text.return_fixed_zero,"ax",@progbits
	.globl return_fixed_zero
	.type return_fixed_zero,@function
return_fixed_zero:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_fixed_zero, . - return_fixed_zero
.endif

// Searches handle slots for an object with the same name.
.ifndef FROM_C_find_object_by_name
	.section .text.find_object_by_name,"ax",@progbits
	.globl find_object_by_name
	.type find_object_by_name,@function
find_object_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	xor r15d, r15d
	lea r12, [rip + data_3e3860]
.Lf0c91:
	mov r14, qword ptr [r15 + r12]
	test r14, r14
	je .Lf0cd7
	mov r13, qword ptr [r14 + 16]
	test r13, r13
	je .Lf0cd7
	mov rdi, rbx
	call skip_object_name_prefix
	movzx ecx, word ptr [r13]
	test cx, cx
	je .Lf0cd0
	add r13, 2
.Lf0cb9:
	cmp cx, word ptr [rax]
	jne .Lf0cd2
	add rax, 2
	movzx ecx, word ptr [r13]
	add r13, 2
	test cx, cx
	jne .Lf0cb9
.Lf0cd0:
	xor ecx, ecx
.Lf0cd2:
	cmp cx, word ptr [rax]
	je .Lf0ce7
.Lf0cd7:
	add r15, 8
	cmp r15, 2048
	jne .Lf0c91
	xor r14d, r14d
.Lf0ce7:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_object_by_name, . - find_object_by_name
.endif

// Skips a leading namespace prefix of an object name.
.ifndef FROM_C_skip_object_name_prefix
	.section .text.skip_object_name_prefix,"ax",@progbits
	.globl skip_object_name_prefix
	.type skip_object_name_prefix,@function
skip_object_name_prefix:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	lea rcx, [rip + aG_0]
	mov qword ptr [rbp - 16], rcx
	lea rcx, [rip + windows_kernel_text_1a058e]
	mov qword ptr [rbp - 8], rcx
	xor ecx, ecx
.Lf0d18:
	mov rdx, qword ptr [rbp + rcx - 16]
	movzx edi, word ptr [rdx]
	xor esi, esi
.Lf0d22:
	test di, di
	je .Lf0d43
	cmp word ptr [rax + 2*rsi], di
	jne .Lf0d37
	movzx edi, word ptr [rdx + 2*rsi + 2]
	inc rsi
	jmp .Lf0d22
.Lf0d37:
	add rcx, 8
	cmp rcx, 16
	jne .Lf0d18
	jmp .Lf0d47
.Lf0d43:
	lea rax, [rax + 2*rsi]
.Lf0d47:
	pop rbp
	ret
	.size skip_object_name_prefix, . - skip_object_name_prefix
.endif
