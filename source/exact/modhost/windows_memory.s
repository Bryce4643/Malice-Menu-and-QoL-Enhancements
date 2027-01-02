// The exact code of modhost/windows_memory.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Returns its second argument unchanged.
.ifndef FROM_C_return_second_argument
	.section .text.return_second_argument,"ax",@progbits
	.globl return_second_argument
	.type return_second_argument,@function
return_second_argument:
	push rbp
	mov rbp, rsp
	mov rax, rsi
	pop rbp
	ret
	.size return_second_argument, . - return_second_argument
.endif

// True if the argument is not null.
.ifndef FROM_C_is_argument_not_null
	.section .text.is_argument_not_null,"ax",@progbits
	.globl is_argument_not_null
	.type is_argument_not_null,@function
is_argument_not_null:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	setne al
	pop rbp
	ret
	.size is_argument_not_null, . - is_argument_not_null
.endif

// Converts the name and calls CreateFileMappingW.
.ifndef FROM_C_create_file_mapping_ansi
	.section .text.create_file_mapping_ansi,"ax",@progbits
	.globl create_file_mapping_ansi
	.type create_file_mapping_ansi,@function
create_file_mapping_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	mov rbx, r9
	mov dword ptr [rbp - 44], r8d
	mov dword ptr [rbp - 52], ecx
	mov dword ptr [rbp - 48], edx
	mov r12, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_memory_byte_3bf6d8], 1
	jne .La39bc
	mov r14, qword ptr [rip + windows_memory_long_3bf6d0]
.La394f:
	lea r15, [rbp - 584]
	mov rdi, r15
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov rax, qword ptr [r15 + 520]
	mov qword ptr [rsp + 40], rax
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rsp + 32], eax
	mov rcx, r13
	mov rdx, r12
	mov r8d, dword ptr [rbp - 48]
	mov r9d, dword ptr [rbp - 52]
	call r14
	mov rbx, rax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La39a7
	cmp rdi, 65536
	jb .La39a7
	call free
.La39a7:
	mov rax, rbx
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La39bc:
	lea rdi, [rip + aCreatefilemapp]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + windows_memory_long_3bf6d0], rax
	mov byte ptr [rip + windows_memory_byte_3bf6d8], 1
	jmp .La394f
	.size create_file_mapping_ansi, . - create_file_mapping_ansi
.endif

// Converts the name and calls OpenFileMappingW.
.ifndef FROM_C_open_file_mapping_ansi
	.section .text.open_file_mapping_ansi,"ax",@progbits
	.globl open_file_mapping_ansi
	.type open_file_mapping_ansi,@function
open_file_mapping_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov r15, rdx
	mov ebx, esi
	mov r14d, edi
	cmp byte ptr [rip + windows_memory_byte_3bf6e8], 1
	jne .La3a62
	mov r12, qword ptr [rip + windows_memory_long_3bf6e0]
.La3a0a:
	lea r13, [rbp - 568]
	mov rdi, r13
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov r8, qword ptr [r13 + 520]
	mov ecx, r14d
	mov edx, ebx
	call r12
	mov rbx, rax
	mov rdi, qword ptr [r13 + 520]
	cmp rdi, r13
	je .La3a4d
	cmp rdi, 65536
	jb .La3a4d
	call free
.La3a4d:
	mov rax, rbx
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La3a62:
	lea rdi, [rip + aOpenfilemappin]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_memory_long_3bf6e0], rax
	mov byte ptr [rip + windows_memory_byte_3bf6e8], 1
	jmp .La3a0a
	int3
	.size open_file_mapping_ansi, . - open_file_mapping_ansi
.endif

// Reports 16 GB of memory.
.ifndef FROM_C_GetPhysicallyInstalledSystemMemory
	.section .text.GetPhysicallyInstalledSystemMemory,"ax",@progbits
	.globl GetPhysicallyInstalledSystemMemory
	.type GetPhysicallyInstalledSystemMemory,@function
GetPhysicallyInstalledSystemMemory:
	test rdi, rdi
	.byte 0x74,0x0d
	mov qword ptr [rdi], 16777216
	mov eax, 1
	ret
	.size GetPhysicallyInstalledSystemMemory, . - GetPhysicallyInstalledSystemMemory
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_missing_memory_output
	.section .text.refuse_missing_memory_output,"ax",@progbits
	.globl refuse_missing_memory_output
	.type refuse_missing_memory_output,@function
refuse_missing_memory_output:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_missing_memory_output, . - refuse_missing_memory_output
.endif

// Fills process memory counters with fixed sizes.
.ifndef FROM_C_GetProcessMemoryInfo
	.section .text.GetProcessMemoryInfo,"ax",@progbits
	.globl GetProcessMemoryInfo
	.type GetProcessMemoryInfo,@function
GetProcessMemoryInfo:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test rsi, rsi
	je .Lbcd75
	mov r14d, edx
	cmp edx, 71
	jbe .Lbcd75
	mov rbx, rsi
	mov r12d, 2147483648
	xor eax, eax
	cmp r14d, 80
	setae al
	lea r15d, [8*rax + 72]
	xor r13d, r13d
	mov rdi, rsi
	xor esi, esi
	mov rdx, r15
	call memset
	mov dword ptr [rbx], r15d
	movaps xmm0, xmmword ptr [rip + windows_memory_block_16b820]
	movaps xmmword ptr [rbp - 64], xmm0
.Lbcd51:
	mov eax, dword ptr [rbp + r13 - 64]
	mov qword ptr [rbx + rax], r12
	add r13, 4
	cmp r13, 16
	jne .Lbcd51
	mov eax, 1
	cmp r14d, 79
	jbe .Lbcd86
	mov qword ptr [rbx + 72], r12
	jmp .Lbcd86
.Lbcd75:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
	xor eax, eax
.Lbcd86:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size GetProcessMemoryInfo, . - GetProcessMemoryInfo
.endif

// Reports fixed working set limits.
.ifndef FROM_C_GetProcessWorkingSetSize
	.section .text.GetProcessWorkingSetSize,"ax",@progbits
	.globl GetProcessWorkingSetSize
	.type GetProcessWorkingSetSize,@function
GetProcessWorkingSetSize:
	test rsi, rsi
	.byte 0x74,0x19
	test rdx, rdx
	.byte 0x74,0x14
	mov qword ptr [rsi], 204800
	mov qword ptr [rdx], 1413120
	mov eax, 1
	ret
	.size GetProcessWorkingSetSize, . - GetProcessWorkingSetSize
.endif

// Fails with invalid parameter.
.ifndef FROM_C_refuse_missing_working_set_output
	.section .text.refuse_missing_working_set_output,"ax",@progbits
	.globl refuse_missing_working_set_output
	.type refuse_missing_working_set_output,@function
refuse_missing_working_set_output:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size refuse_missing_working_set_output, . - refuse_missing_working_set_output
.endif

// Calls VirtualAlloc for the own process only.
.ifndef FROM_C_VirtualAllocEx
	.section .text.VirtualAllocEx,"ax",@progbits
	.globl VirtualAllocEx
	.type VirtualAllocEx,@function
VirtualAllocEx:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov ebx, r8d
	mov r14d, ecx
	mov r15, rdx
	mov r12, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_memory_byte_3d7a68], 0
	je .Lbce2d
.Lbcdf3:
	cmp r13, -1
	je .Lbce0c
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	jmp .Lbce1e
.Lbce0c:
	mov rcx, r12
	mov rdx, r15
	mov r8d, r14d
	mov r9d, ebx
	call qword ptr [rip + windows_memory_long_3d7a60]
.Lbce1e:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbce2d:
	lea rdi, [rip + aVirtualalloc]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_memory_long_3d7a60], rax
	mov byte ptr [rip + windows_memory_byte_3d7a68], 1
	jmp .Lbcdf3
	.size VirtualAllocEx, . - VirtualAllocEx
.endif

// Calls VirtualQuery for the own process only.
.ifndef FROM_C_VirtualQueryEx
	.section .text.VirtualQueryEx,"ax",@progbits
	.globl VirtualQueryEx
	.type VirtualQueryEx,@function
VirtualQueryEx:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	cmp byte ptr [rip + windows_memory_byte_3d7a78], 0
	je .Lbcea2
.Lbce6d:
	cmp r12, -1
	je .Lbce86
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	jmp .Lbce95
.Lbce86:
	mov rcx, r15
	mov rdx, r14
	mov r8, rbx
	call qword ptr [rip + windows_memory_long_3d7a70]
.Lbce95:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lbcea2:
	lea rdi, [rip + aVirtualquery]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_memory_long_3d7a70], rax
	mov byte ptr [rip + windows_memory_byte_3d7a78], 1
	jmp .Lbce6d
	.size VirtualQueryEx, . - VirtualQueryEx
.endif

// Calls VirtualProtect for the own process only.
.ifndef FROM_C_VirtualProtectEx
	.section .text.VirtualProtectEx,"ax",@progbits
	.globl VirtualProtectEx
	.type VirtualProtectEx,@function
VirtualProtectEx:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, r8
	mov r14d, ecx
	mov r15, rdx
	mov r12, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_memory_byte_3d7a88], 0
	je .Lbcf21
.Lbcee7:
	cmp r13, -1
	je .Lbcf00
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	jmp .Lbcf12
.Lbcf00:
	mov rcx, r12
	mov rdx, r15
	mov r8d, r14d
	mov r9, rbx
	call qword ptr [rip + windows_memory_long_3d7a80]
.Lbcf12:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbcf21:
	lea rdi, [rip + aVirtualprotect]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_memory_long_3d7a80], rax
	mov byte ptr [rip + windows_memory_byte_3d7a88], 1
	jmp .Lbcee7
	.size VirtualProtectEx, . - VirtualProtectEx
.endif

// HeapAlloc: allocates a sized block and links it into its heap's list.
.ifndef FROM_C_heap_alloc
	.section .text.heap_alloc,"ax",@progbits
	.globl heap_alloc
	.type heap_alloc,@function
heap_alloc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor r13d, r13d
	test rdi, -65537
	setne r13b
	shl r13d, 4
	mov rax, -17
	sub rax, r13
	cmp rax, rdx
	jb .Lcc4d7
	mov rbx, rdx
	mov r15d, esi
	mov r12, rdi
	lea rdi, [rdx + r13]
	add rdi, 16
	call malloc
	test rax, rax
	je .Lcc4d7
	mov r14, rax
	test r12, -65537
	je .Lcc4b1
	mov rcx, qword ptr [r12]
	mov qword ptr [rax], rcx
	mov qword ptr [rax + 8], r12
	mov qword ptr [rcx + 8], rax
	mov qword ptr [r12], rax
.Lcc4b1:
	add r14, r13
	mov qword ptr [rax + r13], rbx
	mov qword ptr [rax + r13 + 8], rax
	test r15b, 8
	je .Lcc4d1
	lea rdi, [r14 + 16]
	xor esi, esi
	mov rdx, rbx
	call memset
.Lcc4d1:
	add r14, 16
	jmp .Lcc4da
.Lcc4d7:
	xor r14d, r14d
.Lcc4da:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size heap_alloc, . - heap_alloc
.endif

// HeapFree: unlinks a block from its heap list and frees it.
.ifndef FROM_C_heap_free
	.section .text.heap_free,"ax",@progbits
	.globl heap_free
	.type heap_free,@function
heap_free:
	test rdx, rdx
	.byte 0x74,0x29
	test rdi, -65537
	.byte 0x74,0x12
	mov rax, qword ptr [rdx - 8]
	mov rcx, qword ptr [rax]
	mov rax, qword ptr [rax + 8]
	mov qword ptr [rcx + 8], rax
	mov qword ptr [rax], rcx
	.size heap_free, . - heap_free
.endif

// Frees the block and reports success.
.ifndef FROM_C_release_heap_block
	.section .text.release_heap_block,"ax",@progbits
	.globl release_heap_block
	.type release_heap_block,@function
release_heap_block:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rdx - 8]
	call free
	pop rbp
	.globl inside_cc51a
inside_cc51a:
	mov eax, 1
	ret
	.size release_heap_block, . - release_heap_block
.endif

// HeapReAlloc: resizes a block in place or moves it.
.ifndef FROM_C_heap_realloc
	.section .text.heap_realloc,"ax",@progbits
	.globl heap_realloc
	.type heap_realloc,@function
heap_realloc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdx, rdx
	je .Lcc5af
	mov r14, rcx
	mov rbx, rdx
	mov r15, rdi
	mov r13, qword ptr [rdx - 16]
	cmp r13, rcx
	jae .Lcc54d
	test sil, 16
	je .Lcc55e
	jmp .Lcc5af
.Lcc54d:
	test sil, 16
	jne .Lcc5c3
	mov rax, r13
	shr rax
	cmp rax, r14
	jb .Lcc5c3
.Lcc55e:
	mov rdi, r15
	mov rdx, r14
	call heap_alloc
	test rax, rax
	je .Lcc5af
	mov r12, rax
	cmp r13, r14
	cmovb r14, r13
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r14
	call memcpy_import
	test r15, -65537
	je .Lcc5a1
	mov rax, qword ptr [rbx - 8]
	mov rcx, qword ptr [rax]
	mov rax, qword ptr [rax + 8]
	mov qword ptr [rcx + 8], rax
	mov qword ptr [rax], rcx
.Lcc5a1:
	mov rdi, qword ptr [rbx - 8]
	call free
	mov rbx, r12
	jmp .Lcc5b1
.Lcc5af:
	xor ebx, ebx
.Lcc5b1:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcc5c3:
	mov qword ptr [rbx - 16], r14
	jmp .Lcc5b1
	.size heap_realloc, . - heap_realloc
.endif

// Returns the stored size of a heap block.
.ifndef FROM_C_heap_size
	.section .text.heap_size,"ax",@progbits
	.globl heap_size
	.type heap_size,@function
heap_size:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdx - 16]
	pop rbp
	ret
	.size heap_size, . - heap_size
.endif

// Returns the fixed handle of the process heap.
.ifndef FROM_C_get_process_heap
	.section .text.get_process_heap,"ax",@progbits
	.globl get_process_heap
	.type get_process_heap,@function
get_process_heap:
	push rbp
	mov rbp, rsp
	mov eax, 65536
	pop rbp
	ret
	.size get_process_heap, . - get_process_heap
.endif

// Returns the single process heap in a list.
.ifndef FROM_C_get_process_heaps
	.section .text.get_process_heaps,"ax",@progbits
	.globl get_process_heaps
	.type get_process_heaps,@function
get_process_heaps:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .Lcc5ed
	mov qword ptr [rsi], 65536
.Lcc5ed:
	mov eax, 1
	pop rbp
	ret
	.size get_process_heaps, . - get_process_heaps
.endif

// Creates a private heap as an empty block list.
.ifndef FROM_C_heap_create
	.section .text.heap_create,"ax",@progbits
	.globl heap_create
	.type heap_create,@function
heap_create:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, 16
	call malloc
	mov rbx, rax
	test rax, rax
	je .Lcc615
	mov qword ptr [rbx], rbx
	mov qword ptr [rbx + 8], rbx
	jmp .Lcc624
.Lcc615:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
.Lcc624:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size heap_create, . - heap_create
.endif

// Frees all blocks of a private heap and the heap itself.
.ifndef FROM_C_heap_destroy
	.section .text.heap_destroy,"ax",@progbits
	.globl heap_destroy
	.type heap_destroy,@function
heap_destroy:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, -65537
	jne .Lcc651
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	jmp .Lcc679
.Lcc651:
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	cmp rdi, rbx
	je .Lcc66c
.Lcc65c:
	mov r14, qword ptr [rdi]
	call free
	mov rdi, r14
	cmp r14, rbx
	jne .Lcc65c
.Lcc66c:
	mov rdi, rbx
	call free
	mov eax, 1
.Lcc679:
	pop rbx
	pop r14
	pop rbp
	ret
	.size heap_destroy, . - heap_destroy
.endif

// Sets error 259 and returns false.
.ifndef FROM_C_heap_walk_no_more_items
	.section .text.heap_walk_no_more_items,"ax",@progbits
	.globl heap_walk_no_more_items
	.type heap_walk_no_more_items,@function
heap_walk_no_more_items:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 259
	xor eax, eax
	pop rbp
	ret
	.size heap_walk_no_more_items, . - heap_walk_no_more_items
.endif

// Returns a fixed large free block size.
.ifndef FROM_C_heap_compact
	.section .text.heap_compact,"ax",@progbits
	.globl heap_compact
	.type heap_compact,@function
heap_compact:
	push rbp
	mov rbp, rsp
	mov eax, 16777216
	pop rbp
	ret
	.size heap_compact, . - heap_compact
.endif

// Reports the low fragmentation heap type.
.ifndef FROM_C_heap_query_information
	.section .text.heap_query_information,"ax",@progbits
	.globl heap_query_information
	.type heap_query_information,@function
heap_query_information:
	test r8, r8
	je .Lcc6ac
	mov qword ptr [r8], 4
.Lcc6ac:
	test esi, esi
	.byte 0x75,0x17
	test rdx, rdx
	.byte 0x74,0x12
	cmp rcx, 3
	.byte 0x76,0x0c
	mov dword ptr [rdx], 2
	mov eax, 1
	ret
	.size heap_query_information, . - heap_query_information
.endif

// Sets invalid parameter or small buffer error and returns false.
.ifndef FROM_C_fail_heap_query
	.section .text.fail_heap_query,"ax",@progbits
	.globl fail_heap_query
	.type fail_heap_query,@function
fail_heap_query:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test esi, esi
	mov eax, 122
	mov ebx, 87
	cmove ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size fail_heap_query, . - fail_heap_query
.endif

// Stub that returns true.
.ifndef FROM_C_report_heap_success
	.section .text.report_heap_success,"ax",@progbits
	.globl report_heap_success
	.type report_heap_success,@function
report_heap_success:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size report_heap_success, . - report_heap_success
.endif

// Returns the table of exported file mapping functions.
.ifndef FROM_C_get_file_mapping_export_table
	.section .text.get_file_mapping_export_table,"ax",@progbits
	.globl get_file_mapping_export_table
	.type get_file_mapping_export_table,@function
get_file_mapping_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_memory_pointer_1f3910]
	pop rbp
	ret
	int3
	lea rax, [rip + create_file_mapping]
	jmp inside_434d7
	lea rax, [rip + open_file_mapping]
	jmp inside_434d7
	lea rax, [rip + map_view_of_file]
	jmp inside_434d7
	lea rax, [rip + map_view_of_file_thunk]
	jmp inside_434d7
	lea rax, [rip + flush_view_of_file]
	jmp inside_434d7
	lea rax, [rip + unmap_view_of_file]
	jmp inside_434d7
	lea rax, [rip + find_first_change_notification]
	jmp inside_434d7
	lea rax, [rip + find_next_change_notification]
	jmp inside_434d7
	lea rax, [rip + find_close_change_notification]
	jmp inside_434d7
	.size get_file_mapping_export_table, . - get_file_mapping_export_table
.endif

// Creates a file or memory backed mapping object, optionally named.
.ifndef FROM_C_create_file_mapping
	.section .text.create_file_mapping,"ax",@progbits
	.globl create_file_mapping
	.type create_file_mapping,@function
create_file_mapping:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov ebx, r8d
	mov r12d, ecx
	mov r14d, edx
	mov r15, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 176], xmm0
	movaps xmmword ptr [rbp - 192], xmm0
	movaps xmmword ptr [rbp - 208], xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	test r9, r9
	je .Lce800
	movups xmmword ptr [rsp], xmm0
	lea r8, [rbp - 256]
	mov edi, 65001
	xor esi, esi
	mov rdx, r9
	mov ecx, 4294967295
	mov r9d, 96
	call convert_utf16_if_no_length
	xorps xmm0, xmm0
	test eax, eax
	jle .Lce974
.Lce800:
	shl r12, 32
	mov ebx, ebx
	or rbx, r12
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	movzx eax, r14b
	cmp eax, 4
	sete r12b
	cmp eax, 64
	sete r13b
	cmp r15, -1
	je .Lce8e9
	lea rsi, [rbp - 160]
	mov rdi, r15
	call check_handle_is_plain_file
	test al, al
	je .Lceaa8
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 280]
	call find_file_info
	mov r15d, 5
	test al, al
	je .Lcea9c
	test rbx, rbx
	mov rax, qword ptr [rbp - 280]
	cmove rbx, rax
	test rbx, rbx
	je .Lcea96
	cmp rbx, rax
	jbe .Lce8cd
	cmp r14b, 64
	je .Lce8b0
	movzx eax, r14b
	mov r15d, 8
	cmp eax, 4
	jne .Lcea9c
.Lce8b0:
	lea rdi, [rbp - 160]
	mov rsi, rbx
	call resize_virtual_file
	mov r15d, 5
	test al, al
	je .Lcea9c
.Lce8cd:
	call allocate_mapping_object
	test rax, rax
	je .Lce9ea
	mov r15, rax
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	xor r14d, r14d
	jmp .Lce91f
.Lce8e9:
	lea rdi, [rbp - 256]
	call find_named_mapping
	test rax, rax
	je .Lce988
	mov r14, rax
	mov rbx, qword ptr [rax + 112]
	mov eax, 183
	mov qword ptr [rbp - 56], rax
.Lce90e:
	call allocate_mapping_object
	test rax, rax
	je .Lce9b0
	mov r15, rax
.Lce91f:
	or r12b, r13b
	lea rdi, [r15 + 24]
	lea rsi, [rbp - 160]
	call copy_string_bounded_import
	mov qword ptr [r15 + 120], rbx
	mov byte ptr [r15 + 128], r12b
	mov qword ptr [r15 + 136], r14
	lea rax, [rip + release_mapping_object]
	mov qword ptr [r15 + 8], rax
	test r14, r14
	je .Lce958
	inc dword ptr [r14 + 120]
.Lce958:
	call get_current_thread_block
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rax + 7820], ecx
	mov rdi, r15
	call find_handle_of_object
	jmp .Lceaaa
.Lce974:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lceaa8
.Lce988:
	mov byte ptr [rbp - 41], r13b
	xor r15d, r15d
	lea r13, [rip + windows_memory_data_3d8320]
.Lce996:
	cmp dword ptr [r15 + r13 + 120], 0
	je .Lce9fe
	sub r15, -128
	cmp r15, 2048
	jne .Lce996
	jmp .Lcea79
.Lce9b0:
	cmp dword ptr [r14 + 120], 0
	jne .Lce9ea
	mov rdi, qword ptr [r14 + 96]
	call free
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 112], xmm0
	movups xmmword ptr [r14 + 96], xmm0
	movups xmmword ptr [r14 + 80], xmm0
	movups xmmword ptr [r14 + 64], xmm0
	movups xmmword ptr [r14 + 48], xmm0
	movups xmmword ptr [r14 + 32], xmm0
	movups xmmword ptr [r14 + 16], xmm0
	movups xmmword ptr [r14], xmm0
.Lce9ea:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	jmp .Lceaa8
.Lce9fe:
	lea rax, [rbx - 268435457]
	cmp rax, -268435456
	jb .Lcea79
	lea r14, [rbx + 4096]
	mov rdi, r14
	call malloc
	mov qword ptr [r15 + r13 + 96], rax
	test rax, rax
	je .Lcea79
	mov rdx, r14
	lea r14, [r15 + r13]
	lea rdi, [rax + 4095]
	and rdi, -4096
	mov qword ptr [r15 + r13 + 104], rdi
	add rdx, rax
	sub rdx, rdi
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	xor esi, esi
	call memset
	lea rsi, [rbp - 256]
	mov rdi, r14
	call copy_string_bounded_import
	mov qword ptr [r15 + r13 + 112], rbx
	mov dword ptr [r15 + r13 + 120], 0
	mov r13b, byte ptr [rbp - 41]
	jmp .Lce90e
.Lcea79:
	test rbx, rbx
	mov eax, 87
	mov ebx, 8
	cmove ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	jmp .Lceaa8
.Lcea96:
	mov r15d, 1006
.Lcea9c:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r15d
.Lceaa8:
	xor eax, eax
.Lceaaa:
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_file_mapping, . - create_file_mapping
.endif

// Finds a mapping object by name in a table of 16.
.ifndef FROM_C_find_named_mapping
	.section .text.find_named_mapping,"ax",@progbits
	.globl find_named_mapping
	.type find_named_mapping,@function
find_named_mapping:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	xor r15d, r15d
	lea r12, [rip + windows_memory_data_3d8320]
.Lcead4:
	cmp dword ptr [r15 + r12 + 120], 0
	je .Lceaf4
	cmp byte ptr [rbx], 0
	je .Lceaf4
	lea r14, [r12 + r15]
	mov rdi, r14
	mov rsi, rbx
	call strcmp
	test eax, eax
	je .Lceb04
.Lceaf4:
	sub r15, -128
	cmp r15, 2048
	jne .Lcead4
	xor r14d, r14d
.Lceb04:
	mov rax, r14
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_named_mapping, . - find_named_mapping
.endif

// Allocates a mapping handle object.
.ifndef FROM_C_allocate_mapping_object
	.section .text.allocate_mapping_object,"ax",@progbits
	.globl allocate_mapping_object
	.type allocate_mapping_object,@function
allocate_mapping_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, 144
	call malloc
	test rax, rax
	je .Lceb5c
	mov rbx, rax
	mov rdi, rax
	add rdi, 8
	mov edx, 136
	xor esi, esi
	call memset
	movabs rax, 5743050760
	mov qword ptr [rbx], rax
	mov rdi, rbx
	call store_object_in_free_slot
	test al, al
	jne .Lceb5e
	mov rdi, rbx
	call free
.Lceb5c:
	xor ebx, ebx
.Lceb5e:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size allocate_mapping_object, . - allocate_mapping_object
.endif

// Drops the mapping reference and frees the shared entry at zero.
.ifndef FROM_C_release_mapping_object
	.section .text.release_mapping_object,"ax",@progbits
	.globl release_mapping_object
	.type release_mapping_object,@function
release_mapping_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 136]
	test rbx, rbx
	je .Lcebaa
	dec dword ptr [rbx + 120]
	jne .Lcebaa
	mov rdi, qword ptr [rbx + 96]
	call free
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 112], xmm0
	movups xmmword ptr [rbx + 96], xmm0
	movups xmmword ptr [rbx + 80], xmm0
	movups xmmword ptr [rbx + 64], xmm0
	movups xmmword ptr [rbx + 48], xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx], xmm0
.Lcebaa:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size release_mapping_object, . - release_mapping_object
.endif

// Opens an existing named mapping.
.ifndef FROM_C_open_file_mapping
	.section .text.open_file_mapping,"ax",@progbits
	.globl open_file_mapping
	.type open_file_mapping,@function
open_file_mapping:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 120
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	test rdx, rdx
	je .Lcebf9
	movups xmmword ptr [rsp], xmm0
	lea r8, [rbp - 112]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r9d, 96
	call convert_utf16_if_no_length
.Lcebf9:
	lea rdi, [rbp - 112]
	call find_named_mapping
	test rax, rax
	je .Lcec42
	mov rbx, rax
	call allocate_mapping_object
	test rax, rax
	je .Lcec42
	mov rcx, qword ptr [rbx + 112]
	mov qword ptr [rax + 120], rcx
	mov byte ptr [rax + 128], 1
	mov qword ptr [rax + 136], rbx
	lea rcx, [rip + release_mapping_object]
	mov qword ptr [rax + 8], rcx
	inc dword ptr [rbx + 120]
	mov rdi, rax
	call find_handle_of_object
	jmp .Lcec53
.Lcec42:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 2
	xor eax, eax
.Lcec53:
	add rsp, 120
	pop rbx
	pop rbp
	ret
	.size open_file_mapping, . - open_file_mapping
.endif

// Maps a view of a mapping object, loading the file bytes.
.ifndef FROM_C_map_view_of_file
	.section .text.map_view_of_file,"ax",@progbits
	.globl map_view_of_file
	.type map_view_of_file,@function
map_view_of_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov r15, r8
	mov r12d, ecx
	mov ebx, edx
	mov r14d, esi
	call look_up_handle_object
	test rax, rax
	je .Lcecb4
	cmp dword ptr [rax], 1448083464
	jne .Lcecb4
	shl rbx, 32
	mov r12d, r12d
	or r12, rbx
	mov rbx, qword ptr [rax + 120]
	sub rbx, r12
	jbe .Lceca3
	cmp rbx, r15
	jae .Lcecdb
.Lceca3:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	jmp .Lcecc3
.Lcecb4:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Lcecc3:
	xor r15d, r15d
.Lcecc6:
	mov rax, r15
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcecdb:
	test r15, r15
	cmovne rbx, r15
	xor r13d, r13d
	lea rdx, [rip + windows_memory_data_3d8b20]
.Lcecec:
	cmp qword ptr [r13 + rdx + 8], 0
	je .Lced15
	add r13, 144
	cmp r13, 4608
	jne .Lcecec
.Lced04:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	jmp .Lcecc3
.Lced15:
	mov rcx, qword ptr [rax + 136]
	test rcx, rcx
	je .Lced87
	mov r15, qword ptr [rcx + 104]
	add r15, r12
	mov qword ptr [r13 + rdx], 0
	mov qword ptr [r13 + rdx + 8], r15
	mov qword ptr [r13 + rdx + 16], rbx
	mov qword ptr [r13 + rdx + 24], r12
	xorps xmm0, xmm0
	movaps xmmword ptr [r13 + rdx + 32], xmm0
	movaps xmmword ptr [r13 + rdx + 48], xmm0
	movaps xmmword ptr [r13 + rdx + 64], xmm0
	movaps xmmword ptr [r13 + rdx + 80], xmm0
	movaps xmmword ptr [r13 + rdx + 96], xmm0
	movaps xmmword ptr [r13 + rdx + 112], xmm0
	mov byte ptr [r13 + rdx + 128], 0
	mov qword ptr [r13 + rdx + 136], rcx
	mov rax, qword ptr [rax + 136]
	inc dword ptr [rax + 120]
	jmp .Lcecc6
.Lced87:
	xorps xmm0, xmm0
	lea r15, [rbp - 176]
	movaps xmmword ptr [r15 - 32], xmm0
	mov qword ptr [r15 - 16], rbx
	mov qword ptr [r15 - 8], r12
	movaps xmmword ptr [r15], xmm0
	movaps xmmword ptr [r15 + 16], xmm0
	movaps xmmword ptr [r15 + 32], xmm0
	movaps xmmword ptr [r15 + 48], xmm0
	movaps xmmword ptr [r15 + 64], xmm0
	movaps xmmword ptr [r15 + 80], xmm0
	cmp byte ptr [rax + 128], 0
	setne cl
	shr r14b
	and r14b, cl
	mov byte ptr [r15 + 96], r14b
	mov qword ptr [r15 + 104], 0
	add rax, 24
	mov rdi, r15
	mov rsi, rax
	call copy_string_bounded_import
	lea rax, [rbx - 268435457]
	cmp rax, -268435456
	jb .Lced04
	lea r14, [rbx + 4096]
	mov rdi, r14
	call malloc
	mov qword ptr [rbp - 208], rax
	test rax, rax
	je .Lced04
	lea rcx, [rip + windows_memory_data_3d8b20]
	add rcx, r13
	mov qword ptr [rbp - 48], rcx
	lea rdi, [rax + 4095]
	and rdi, -4096
	mov qword ptr [rbp - 200], rdi
	add r14, rax
	sub r14, rdi
	xor esi, esi
	mov rdx, r14
	call memset
	lea rsi, [rbp - 56]
	mov qword ptr [rsi], 0
	mov rax, qword ptr [rbp - 200]
	lea rcx, [rip + windows_memory_data_3d8b20]
	mov qword ptr [r13 + rcx + 8], rax
	mov rdi, r15
	call load_whole_file
	test rax, rax
	je .Lceecf
	mov r15, rax
	mov r14, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 56]
	sub rax, r12
	jbe .Lceea2
	mov rdi, qword ptr [rbp - 200]
	mov rsi, r15
	add rsi, r12
	cmp rax, rbx
	cmovb rbx, rax
	mov rdx, rbx
	call memcpy_import
.Lceea2:
	mov rdi, r15
	call free
	lea rsi, [rbp - 208]
	mov edx, 144
	mov rdi, r14
	call memcpy_import
	lea rax, [rip + windows_memory_data_3d8b20]
	mov r15, qword ptr [r13 + rax + 8]
	jmp .Lcecc6
.Lceecf:
	mov rdi, qword ptr [rbp - 208]
	call free
	xor r15d, r15d
	mov edx, 144
	mov rdi, qword ptr [rbp - 48]
	xor esi, esi
	call memset
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	jmp .Lcecc6
	.size map_view_of_file, . - map_view_of_file
.endif

// Passes its arguments on to the view mapping routine.
.ifndef FROM_C_map_view_of_file_thunk
	.section .text.map_view_of_file_thunk,"ax",@progbits
	.globl map_view_of_file_thunk
	.type map_view_of_file_thunk,@function
map_view_of_file_thunk:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp map_view_of_file
	.size map_view_of_file_thunk, . - map_view_of_file_thunk
.endif

// Finds the view of an address and writes it back.
.ifndef FROM_C_flush_view_of_file
	.section .text.flush_view_of_file,"ax",@progbits
	.globl flush_view_of_file
	.type flush_view_of_file,@function
flush_view_of_file:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, rdi
	xor ecx, ecx
	lea rdi, [rip + windows_memory_data_3d8b20]
.Lcef1f:
	mov rdx, qword ptr [rcx + rdi + 8]
	test rdx, rdx
	je .Lcef38
	mov rsi, rax
	sub rsi, rdx
	js .Lcef38
	cmp rsi, qword ptr [rcx + rdi + 16]
	jb .Lcef5b
.Lcef38:
	add rcx, 144
	cmp rcx, 4608
	jne .Lcef1f
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	jmp .Lcef7d
.Lcef5b:
	add rdi, rcx
	call write_back_view
	mov ebx, eax
	xor al, 1
	movzx eax, al
	lea r14d, [rax + 4*rax]
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx eax, bl
.Lcef7d:
	pop rbx
	pop r14
	pop rbp
	ret
	.size flush_view_of_file, . - flush_view_of_file
.endif

// Writes a writable view's bytes back to its file.
.ifndef FROM_C_write_back_view
	.section .text.write_back_view,"ax",@progbits
	.globl write_back_view
	.type write_back_view,@function
write_back_view:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp byte ptr [rdi + 128], 0
	je .Lcefbe
	mov rbx, rdi
	lea r14, [rdi + 32]
	mov rdi, r14
	call open_file_for_writing
	test rax, rax
	je .Lcefc2
	mov rsi, qword ptr [rbx + 24]
	mov rdx, qword ptr [rbx + 8]
	mov rcx, qword ptr [rbx + 16]
	mov rdi, r14
	pop rbx
	pop r14
	pop rbp
	jmp write_virtual_file_range
.Lcefbe:
	mov al, 1
	jmp .Lcefc4
.Lcefc2:
	xor eax, eax
.Lcefc4:
	pop rbx
	pop r14
	pop rbp
	ret
	.size write_back_view, . - write_back_view
.endif

// Writes back and releases the view at an address.
.ifndef FROM_C_unmap_view_of_file
	.section .text.unmap_view_of_file,"ax",@progbits
	.globl unmap_view_of_file
	.type unmap_view_of_file,@function
unmap_view_of_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor r15d, r15d
	lea r12, [rip + windows_memory_data_3d8b20]
.Lcefde:
	mov rax, qword ptr [r15 + r12 + 8]
	test rax, rax
	je .Lceff7
	mov rcx, rdi
	sub rcx, rax
	js .Lceff7
	cmp rcx, qword ptr [r15 + r12 + 16]
	jb .Lcf01d
.Lceff7:
	add r15, 144
	cmp r15, 4608
	jne .Lcefde
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	jmp .Lcf0a3
.Lcf01d:
	lea r14, [r12 + r15]
	mov rdi, r14
	call write_back_view
	mov ebx, eax
	mov rdi, qword ptr [r15 + r12]
	call free
	mov r15, qword ptr [r15 + r12 + 136]
	test r15, r15
	je .Lcf07a
	dec dword ptr [r15 + 120]
	jne .Lcf07a
	mov rdi, qword ptr [r15 + 96]
	call free
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + 112], xmm0
	movups xmmword ptr [r15 + 96], xmm0
	movups xmmword ptr [r15 + 80], xmm0
	movups xmmword ptr [r15 + 64], xmm0
	movups xmmword ptr [r15 + 48], xmm0
	movups xmmword ptr [r15 + 32], xmm0
	movups xmmword ptr [r15 + 16], xmm0
	movups xmmword ptr [r15], xmm0
.Lcf07a:
	mov edx, 144
	mov rdi, r14
	xor esi, esi
	call memset
	mov eax, ebx
	xor al, 1
	movzx eax, al
	lea r14d, [rax + 4*rax]
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx eax, bl
.Lcf0a3:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size unmap_view_of_file, . - unmap_view_of_file
.endif

// VirtualAlloc: reserves or commits pages, without executable memory.
.ifndef FROM_C_virtual_alloc
	.section .text.virtual_alloc,"ax",@progbits
	.globl virtual_alloc
	.type virtual_alloc,@function
virtual_alloc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, ecx
	mov r14, rsi
	mov rbx, rdi
	test rdi, rdi
	je .Ld19bb
	mov rdi, rbx
	mov rsi, r14
	call is_range_in_reserved_pages
	test al, al
	jne .Ld1ad3
	test r15b, -16
	jne .Ld19c1
	mov eax, 16
	lea rcx, [rip + windows_memory_data_3e0d10]
.Ld1990:
	mov rdx, qword ptr [rax + rcx - 16]
	test rdx, rdx
	je .Ld19aa
	mov rsi, rbx
	sub rsi, rdx
	cmp rsi, qword ptr [rax + rcx]
	jb .Ld1ad3
.Ld19aa:
	add rax, 24
	cmp rax, 1552
	jne .Ld1990
	jmp .Ld1a44
.Ld19bb:
	test r15b, -16
	je .Ld1a34
.Ld19c1:
	mov rdi, rbx
	mov rsi, r14
	call allocate_near_game_if_small
	test rax, rax
	je .Ld19e9
	mov r15, rax
	mov rdi, rax
	xor esi, esi
	mov rdx, r14
	call memset
	mov rbx, r15
	jmp .Ld1ad3
.Ld19e9:
	cmp byte ptr [rip + windows_memory_byte_3e0d04], 0
	jne .Ld1a0d
	mov byte ptr [rip + windows_memory_byte_3e0d04], 1
	lea rdi, [rip + aNoExecutablePa]
	mov rsi, r14
	mov rdx, rbx
	xor eax, eax
	call write_log_line_cc1cc
.Ld1a0d:
	cmp byte ptr [rip + windows_memory_byte_3e1310], 0
	jne .Ld1ac2
	mov byte ptr [rip + windows_memory_byte_3e1310], 1
	lea rdi, [rip + aTheModWantsExe]
	xor eax, eax
	call write_log_line_cc1cc
	jmp .Ld1ac2
.Ld1a34:
	mov rax, -33554433
	lea rcx, [r14 + rax]
	cmp rcx, rax
	ja .Ld1a55
.Ld1a44:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Ld1ad1
.Ld1a55:
	add r14d, 4095
	and r14d, 134213632
	xor r15d, r15d
	lea r12, [rip + windows_memory_data_3e0d10]
.Ld1a6d:
	cmp qword ptr [r15 + r12], 0
	je .Ld1a83
	add r15, 24
	cmp r15, 1536
	jne .Ld1a6d
	jmp .Ld1ac2
.Ld1a83:
	lea rdi, [r14 + 4096]
	call malloc
	test rax, rax
	je .Ld1ac2
	mov rbx, rax
	add rbx, 4095
	and rbx, -4096
	mov qword ptr [r15 + r12], rbx
	mov qword ptr [r15 + r12 + 8], rax
	mov qword ptr [r15 + r12 + 16], r14
	mov rdi, rbx
	xor esi, esi
	mov rdx, r14
	call memset
	jmp .Ld1ad3
.Ld1ac2:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
.Ld1ad1:
	xor ebx, ebx
.Ld1ad3:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size virtual_alloc, . - virtual_alloc
.endif

// VirtualFree: decommits or releases an allocated region.
.ifndef FROM_C_virtual_free
	.section .text.virtual_free,"ax",@progbits
	.globl virtual_free
	.type virtual_free,@function
virtual_free:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, edx
	mov r14, rdi
	mov esi, 1
	call is_range_in_reserved_pages
	test al, al
	je .Ld1b19
	mov ebx, 1
	cmp r15d, 32768
	jne .Ld1b58
	mov rdi, r14
	call free_reserved_pages
	test al, al
	je .Ld1b47
	jmp .Ld1b58
.Ld1b19:
	mov eax, 16
	lea rcx, [rip + windows_memory_data_3e0d10]
.Ld1b25:
	mov rdx, qword ptr [rax + rcx - 16]
	test rdx, rdx
	je .Ld1b3b
	mov rsi, r14
	sub rsi, rdx
	cmp rsi, qword ptr [rax + rcx]
	jb .Ld1b65
.Ld1b3b:
	add rax, 24
	cmp rax, 1552
	jne .Ld1b25
.Ld1b47:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor ebx, ebx
.Ld1b58:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Ld1b65:
	mov ebx, 1
	cmp r15d, 32768
	jne .Ld1b58
	cmp rdx, r14
	jne .Ld1b47
	lea r14, [rax + rcx]
	add r14, -16
	mov rdi, qword ptr [r14 + 8]
	call free
	mov rdi, qword ptr [r14 + 8]
	mov esi, 4096
	add rsi, qword ptr [r14 + 16]
	call remove_region_from_table
	xorps xmm0, xmm0
	movups xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 16], 0
	jmp .Ld1b58
	.size virtual_free, . - virtual_free
.endif

// VirtualProtect: changes page rights, logging game addresses that are untranslated.
.ifndef FROM_C_virtual_protect
	.section .text.virtual_protect,"ax",@progbits
	.globl virtual_protect
	.type virtual_protect,@function
virtual_protect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r15d, edx
	mov r12, rsi
	mov r14, rdi
	call is_range_in_watched_fields
	test al, al
	jne .Ld1bde
	mov rdi, r14
	mov rsi, r12
	call is_range_in_reserved_pages
	test al, al
	je .Ld1bf4
.Ld1bde:
	mov rdi, r14
	mov rsi, r12
	call is_range_in_reserved_pages
	test al, al
	jne .Ld1c21
	call start_mod_turn_if_needed
	jmp .Ld1c21
.Ld1bf4:
	mov rdi, r14
	mov rsi, r12
	call match_special_game_address
	test al, al
	jne .Ld1c21
	mov rdi, r14
	mov rsi, r12
	call is_range_in_menu_fields_if_set
	test al, al
	jne .Ld1c21
	mov rdi, r14
	mov rsi, r12
	call is_range_in_pose_field
	test al, al
	je .Ld1c40
.Ld1c21:
	mov eax, 1
	test rbx, rbx
	je .Ld1c31
	mov dword ptr [rbx], 32
.Ld1c31:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld1c40:
	call get_game_image_base
	mov r13, r14
	sub r13, rax
	call get_game_image_size
	cmp r13, rax
	jae .Ld1c69
	lea rdi, [rip + aRights]
	mov rsi, r14
	mov rdx, r12
	call log_untranslated_memory_access
	jmp .Ld1ccf
.Ld1c69:
	mov rdi, r14
	mov rsi, r12
	call is_memory_writable
	test al, al
	je .Ld1ccf
	test r15b, -16
	je .Ld1ce5
	cmp byte ptr [rip + windows_memory_byte_3e1310], 0
	jne .Ld1c9c
	mov byte ptr [rip + windows_memory_byte_3e1310], 1
	lea rdi, [rip + aTheModWantsExe]
	xor eax, eax
	call write_log_line_cc1cc
.Ld1c9c:
	mov eax, dword ptr [rip + int_3e0ac0]
	test eax, eax
	jle .Ld1ccf
	shl rax, 3
	lea rax, [rax + 8*rax]
	xor ecx, ecx
	lea rdx, [rip + data_3dfd40]
.Ld1cb7:
	mov rsi, r14
	sub rsi, qword ptr [rcx + rdx + 16]
	cmp rsi, qword ptr [rcx + rdx + 24]
	jb .Ld1ce5
	add rcx, 72
	cmp rax, rcx
	jne .Ld1cb7
.Ld1ccf:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	jmp .Ld1c31
.Ld1ce5:
	mov eax, 1
	test rbx, rbx
	je .Ld1c31
	mov dword ptr [rbx], 4
	jmp .Ld1c31
	.size virtual_protect, . - virtual_protect
.endif

// Logs once per page that a mod touches PC game memory with no translation.
.ifndef FROM_C_log_untranslated_memory_access
	.section .text.log_untranslated_memory_access,"ax",@progbits
	.globl log_untranslated_memory_access
	.type log_untranslated_memory_access,@function
log_untranslated_memory_access:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	mov rax, rsi
	shr rax, 12
	movsxd rcx, dword ptr [rip + windows_memory_int_3e1520]
	lea rdx, [rip + windows_memory_data_3e1320]
	test rcx, rcx
	jle .Ld1d57
	mov esi, ecx
	lea rdi, [8*rsi]
	xor r8d, r8d
.Ld1d38:
	cmp qword ptr [r8 + rdx], rax
	je .Ld1d4c
	add r8, 8
	cmp rdi, r8
	jne .Ld1d38
	cmp esi, 64
	jne .Ld1d57
.Ld1d4c:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Ld1d57:
	lea esi, [rcx + 1]
	mov dword ptr [rip + windows_memory_int_3e1520], esi
	mov qword ptr [rdx + 8*rcx], rax
	call get_game_image_base
	sub r14, rax
	lea rdi, [rip + aSOfUntranslate]
	mov rsi, r15
	mov rdx, r14
	mov rcx, rbx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp write_log_line_cc1cc
	.size log_untranslated_memory_access, . - log_untranslated_memory_access
.endif

// Stub that returns true.
.ifndef FROM_C_flush_instruction_cache
	.section .text.flush_instruction_cache,"ax",@progbits
	.globl flush_instruction_cache
	.type flush_instruction_cache,@function
flush_instruction_cache:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size flush_instruction_cache, . - flush_instruction_cache
.endif

// ReadProcessMemory with checks for untranslated game addresses.
.ifndef FROM_C_read_process_memory
	.section .text.read_process_memory,"ax",@progbits
	.globl read_process_memory
	.type read_process_memory,@function
read_process_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, r8
	mov r14, rcx
	mov r12, rdx
	mov r15, rsi
	mov rdi, rsi
	mov rsi, rcx
	call translate_image_address
	test rax, rax
	je .Ld2448
	mov r13, rax
	mov rdi, rax
	mov rsi, r14
	call is_memory_readable
	test al, al
	je .Ld2448
	mov rdi, r12
	mov rsi, r13
	mov rdx, r14
	call copy_bytes_and_succeed
	test eax, eax
	je .Ld2448
	mov rdi, r13
	mov rsi, r12
	mov rdx, r14
	call replace_person_pointers_in_copy
	mov r15b, 1
	jmp .Ld2472
.Ld2448:
	call get_game_image_base
	mov r12, r15
	sub r12, rax
	call get_game_image_size
	cmp r12, rax
	jae .Ld246f
	lea rdi, [rip + aRead]
	mov rsi, r15
	mov rdx, r14
	call log_untranslated_memory_access
.Ld246f:
	xor r15d, r15d
.Ld2472:
	test rbx, rbx
	je .Ld2483
	xor eax, eax
	test r15b, r15b
	cmovne rax, r14
	mov qword ptr [rbx], rax
.Ld2483:
	xor eax, eax
	test r15b, r15b
	mov ebx, 299
	cmovne ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	movzx eax, r15b
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_process_memory, . - read_process_memory
.endif

// WriteProcessMemory with checks for untranslated game addresses.
.ifndef FROM_C_write_process_memory
	.section .text.write_process_memory,"ax",@progbits
	.globl write_process_memory
	.type write_process_memory,@function
write_process_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, r8
	mov r14, rcx
	mov r12, rdx
	mov r15, rsi
	mov rdi, rsi
	mov rsi, rcx
	call is_range_in_watched_fields
	test al, al
	je .Ld24f3
	call start_mod_turn_if_needed
.Ld24dc:
	mov rdi, r15
	mov rsi, r12
	mov rdx, r14
	call copy_bytes_and_succeed
	mov r12b, 1
	test eax, eax
	jne .Ld2541
	jmp .Ld2517
.Ld24f3:
	call get_game_image_base
	mov r13, r15
	sub r13, rax
	call get_game_image_size
	cmp r13, rax
	jb .Ld2517
	mov rdi, r15
	mov rsi, r14
	call is_memory_writable
	test al, al
	jne .Ld24dc
.Ld2517:
	call get_game_image_base
	mov r12, r15
	sub r12, rax
	call get_game_image_size
	cmp r12, rax
	jae .Ld253e
	lea rdi, [rip + aWrite]
	mov rsi, r15
	mov rdx, r14
	call log_untranslated_memory_access
.Ld253e:
	xor r12d, r12d
.Ld2541:
	test rbx, rbx
	je .Ld2552
	xor eax, eax
	test r12b, r12b
	cmovne rax, r14
	mov qword ptr [rbx], rax
.Ld2552:
	mov eax, r12d
	xor al, 1
	movzx eax, al
	lea ebx, [rax + 4*rax]
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	movzx eax, r12b
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_process_memory, . - write_process_memory
.endif

// Describes the memory region around an address.
.ifndef FROM_C_virtual_query
	.section .text.virtual_query,"ax",@progbits
	.globl virtual_query
	.type virtual_query,@function
virtual_query:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, rdx
	mov rbx, rsi
	mov r15, rdi
	call yield_if_running_too_long
	mov rax, r15
	shr rax, 16
	cmp rax, 2147483646
	ja .Ld264d
	cmp r14, 47
	jbe .Ld264d
	movabs r12, 140737488289791
	mov r14, r15
	and r14, -4096
	call get_game_image_base
	mov r13, r14
	sub r13, rax
	call get_game_image_size
	cmp r13, rax
	jae .Ld2664
	mov rdi, r14
	call is_address_in_patched_range
	test al, al
	je .Ld2716
	call get_game_image_base
	mov rcx, r14
	sub rcx, rax
	cmp rcx, 4095
	jbe .Ld2737
	mov rdi, r14
	call is_listed_image_page
	mov byte ptr [rbp - 44], al
	lea r13, [r14 + 4096]
	mov esi, 1
	mov rdi, r14
	call is_memory_readable
	mov dword ptr [rbp - 48], eax
	cmp byte ptr [rbp - 44], 0
	jne .Ld274e
	mov esi, 1
	mov rdi, r14
	call is_memory_writable
	mov dword ptr [rbp - 44], eax
	jmp .Ld2755
.Ld264d:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor r12d, r12d
	jmp .Ld2833
.Ld2664:
	mov qword ptr [rbp - 64], rbx
	lea r13, [rbp - 88]
	mov rdi, r13
	mov rsi, r14
	call find_memory_region
	cmp byte ptr [r13 + 16], 0
	mov rax, r14
	je .Ld2685
	mov rax, qword ptr [rbp - 88]
.Ld2685:
	mov qword ptr [rbp - 56], rax
	mov rbx, qword ptr [rbp - 80]
	mov al, byte ptr [rbp - 71]
	mov dword ptr [rbp - 48], eax
	mov al, byte ptr [rbp - 70]
	mov dword ptr [rbp - 44], eax
	call get_game_image_base
	cmp rbx, rax
	mov r13, rax
	cmovb r13, rbx
	cmp rax, r14
	cmovbe r13, rbx
	mov eax, dword ptr [rip + int_3e0ac0]
	test eax, eax
	jle .Ld2731
	shl rax, 3
	lea rax, [rax + 8*rax]
	xor ecx, ecx
	lea rdx, [rip + data_3dfd40]
	mov rbx, qword ptr [rbp - 64]
.Ld26ce:
	mov rsi, qword ptr [rcx + rdx + 16]
	mov rdi, qword ptr [rcx + rdx + 24]
	cmp r13, rsi
	mov r8, rsi
	cmovb r8, r13
	cmp r14, rsi
	cmovae r8, r13
	add rsi, rdi
	add rsi, 4095
	and rsi, -4096
	cmp r8, rsi
	mov r13, rsi
	cmovb r13, r8
	cmp rsi, r14
	cmovbe r13, r8
	add rcx, 72
	cmp rax, rcx
	jne .Ld26ce
	jmp .Ld2759
.Ld2716:
	mov rdi, r14
	call find_image_range_end
	mov r13, rax
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 48], 0
	jmp .Ld2755
.Ld2731:
	mov rbx, qword ptr [rbp - 64]
	jmp .Ld2759
.Ld2737:
	lea r13, [r14 + 4096]
	mov esi, 1
	mov rdi, r14
	call is_memory_readable
	mov dword ptr [rbp - 48], eax
.Ld274e:
	mov dword ptr [rbp - 44], 0
.Ld2755:
	mov qword ptr [rbp - 56], r14
.Ld2759:
	movabs rax, 140737488289792
	cmp r13, rax
	cmovb rax, r13
	add r12, 61441
	and r12, rax
	mov rdi, r14
	mov rsi, r12
	call apply_police_sheets_if_outside
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 24], xmm0
	movups xmmword ptr [rbx + 8], xmm0
	mov qword ptr [rbx + 40], 0
	mov qword ptr [rbx], r14
	sub r12, r14
	mov eax, 4096
	cmova rax, r12
	mov qword ptr [rbx + 24], rax
	movabs rax, 4295032832
	mov qword ptr [rbx + 32], rax
	mov r12d, 48
	cmp byte ptr [rbp - 48], 0
	je .Ld2833
	mov eax, dword ptr [rip + int_3e0ac0]
	test eax, eax
	jle .Ld27e6
	lea r13, [rip + data_3dfd40]
.Ld27d0:
	mov rcx, r15
	sub rcx, qword ptr [r13 + 16]
	cmp rcx, qword ptr [r13 + 24]
	jb .Ld27e9
	add r13, 72
	dec rax
	jne .Ld27d0
.Ld27e6:
	xor r13d, r13d
.Ld27e9:
	mov dword ptr [rbx + 32], 4096
	mov rdi, r14
	call is_listed_image_page
	movzx ecx, byte ptr [rbp - 44]
	lea ecx, [2*rcx + 2]
	test al, al
	mov eax, 32
	cmove eax, ecx
	mov dword ptr [rbx + 36], eax
	test r13, r13
	je .Ld2820
	mov rdx, qword ptr [r13 + 16]
	mov ecx, 16777216
	jmp .Ld2829
.Ld2820:
	mov ecx, 131072
	mov rdx, qword ptr [rbp - 56]
.Ld2829:
	mov qword ptr [rbx + 8], rdx
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx + 40], ecx
.Ld2833:
	mov rax, r12
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size virtual_query, . - virtual_query
.endif

// NtQueryVirtualMemory for the basic information class only.
.ifndef FROM_C_query_virtual_memory_native
	.section .text.query_virtual_memory_native,"ax",@progbits
	.globl query_virtual_memory_native
	.type query_virtual_memory_native,@function
query_virtual_memory_native:
	mov eax, 3221225475
	test edx, edx
	.byte 0x74,0x01
	ret
	.size query_virtual_memory_native, . - query_virtual_memory_native
.endif

// Runs the region query and reports the returned length and status.
.ifndef FROM_C_query_memory_with_length
	.section .text.query_memory_with_length,"ax",@progbits
	.globl query_memory_with_length
	.type query_memory_with_length,@function
query_memory_with_length:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, r9
	mov rdi, rsi
	mov rsi, rcx
	mov rdx, r8
	call virtual_query
	test rbx, rbx
	je .Ld286e
	mov qword ptr [rbx], rax
.Ld286e:
	xor ecx, ecx
	test rax, rax
	mov eax, 3221225485
	cmovne eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size query_memory_with_length, . - query_memory_with_length
.endif

// Marks for each listed address whether its page is readable.
.ifndef FROM_C_query_working_set
	.section .text.query_working_set,"ax",@progbits
	.globl query_working_set
	.type query_working_set,@function
query_working_set:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edx
	mov r14, rsi
	call yield_if_running_too_long
	cmp ebx, 16
	jb .Ld28db
	and ebx, -16
	xor r15d, r15d
.Ld28a2:
	mov r12, qword ptr [r14 + r15]
	call get_game_image_base
	sub r12, rax
	call get_game_image_size
	cmp r12, rax
	jae .Ld28bc
	xor eax, eax
	jmp .Ld28ca
.Ld28bc:
	mov rdi, qword ptr [r14 + r15]
	mov esi, 1
	call is_memory_readable
.Ld28ca:
	movzx eax, al
	mov qword ptr [r14 + r15 + 8], rax
	add r15, 16
	cmp rbx, r15
	jne .Ld28a2
.Ld28db:
	mov eax, 1
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size query_working_set, . - query_working_set
.endif

// Fills the memory status structure with fixed values.
.ifndef FROM_C_global_memory_status_ex
	.section .text.global_memory_status_ex,"ax",@progbits
	.globl global_memory_status_ex
	.type global_memory_status_ex,@function
global_memory_status_ex:
	test rdi, rdi
	.byte 0x74,0x60
	cmp dword ptr [rdi], 64
	.byte 0x75,0x5b
	movabs rax, 322122547264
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
	mov qword ptr [rdi + 56], 0
	mov eax, 1
	ret
	.size global_memory_status_ex, . - global_memory_status_ex
.endif

// Sets invalid parameter and returns false.
.ifndef FROM_C_fail_memory_status_parameter
	.section .text.fail_memory_status_parameter,"ax",@progbits
	.globl fail_memory_status_parameter
	.type fail_memory_status_parameter,@function
fail_memory_status_parameter:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size fail_memory_status_parameter, . - fail_memory_status_parameter
.endif

// IsBadReadPtr: false for zero length, else checks readability.
.ifndef FROM_C_is_bad_read_pointer
	.section .text.is_bad_read_pointer,"ax",@progbits
	.globl is_bad_read_pointer
	.type is_bad_read_pointer,@function
is_bad_read_pointer:
	test rsi, rsi
	.byte 0x74,0x10
	.size is_bad_read_pointer, . - is_bad_read_pointer
.endif

// Returns true when a range cannot be read.
.ifndef FROM_C_check_range_unreadable
	.section .text.check_range_unreadable,"ax",@progbits
	.globl check_range_unreadable
	.type check_range_unreadable,@function
check_range_unreadable:
	push rbp
	mov rbp, rsp
	call is_memory_readable
	xor al, 1
	movzx eax, al
	pop rbp
	ret
	.globl inside_d34b7
inside_d34b7:
	xor eax, eax
	ret
	.size check_range_unreadable, . - check_range_unreadable
.endif

// IsBadWritePtr: false for zero length, else checks writability.
.ifndef FROM_C_is_bad_write_pointer
	.section .text.is_bad_write_pointer,"ax",@progbits
	.globl is_bad_write_pointer
	.type is_bad_write_pointer,@function
is_bad_write_pointer:
	test rsi, rsi
	.byte 0x74,0x10
	.size is_bad_write_pointer, . - is_bad_write_pointer
.endif

// Returns true when a range cannot be written.
.ifndef FROM_C_check_range_unwritable
	.section .text.check_range_unwritable,"ax",@progbits
	.globl check_range_unwritable
	.type check_range_unwritable,@function
check_range_unwritable:
	push rbp
	mov rbp, rsp
	call is_memory_writable
	xor al, 1
	movzx eax, al
	pop rbp
	ret
	.globl inside_d34cf
inside_d34cf:
	xor eax, eax
	ret
	.size check_range_unwritable, . - check_range_unwritable
.endif

// Unsure: stub that returns zero.
.ifndef FROM_C_is_bad_code_pointer
	.section .text.is_bad_code_pointer,"ax",@progbits
	.globl is_bad_code_pointer
	.type is_bad_code_pointer,@function
is_bad_code_pointer:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size is_bad_code_pointer, . - is_bad_code_pointer
.endif

// Stub that returns true.
.ifndef FROM_C_return_true_memory_stub
	.section .text.return_true_memory_stub,"ax",@progbits
	.globl return_true_memory_stub
	.type return_true_memory_stub,@function
return_true_memory_stub:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size return_true_memory_stub, . - return_true_memory_stub
.endif

// Frees a block given to the mod.
.ifndef FROM_C_CoTaskMemFree
	.section .text.CoTaskMemFree,"ax",@progbits
	.globl CoTaskMemFree
	.type CoTaskMemFree,@function
CoTaskMemFree:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp free_a8957
	.size CoTaskMemFree, . - CoTaskMemFree
.endif

// Allocates a block for the mod.
.ifndef FROM_C_CoTaskMemAlloc
	.section .text.CoTaskMemAlloc,"ax",@progbits
	.globl CoTaskMemAlloc
	.type CoTaskMemAlloc,@function
CoTaskMemAlloc:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp malloc_a8935
	.size CoTaskMemAlloc, . - CoTaskMemAlloc
.endif

// Allocates a block with a size header, optionally cleared.
.ifndef FROM_C_allocate_global_block
	.section .text.allocate_global_block,"ax",@progbits
	.globl allocate_global_block
	.type allocate_global_block,@function
allocate_global_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp rsi, -18
	ja .Ldf9b8
	mov r14, rsi
	mov r15d, edi
	lea rdi, [rsi + 16]
	call malloc
	test rax, rax
	je .Ldf9b8
	mov rbx, rax
	mov qword ptr [rax], r14
	mov qword ptr [rax + 8], rax
	test r15b, 64
	je .Ldf9b2
	lea rdi, [rbx + 16]
	xor esi, esi
	mov rdx, r14
	call memset
.Ldf9b2:
	add rbx, 16
	jmp .Ldf9c9
.Ldf9b8:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	xor ebx, ebx
.Ldf9c9:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size allocate_global_block, . - allocate_global_block
.endif

// Frees a global block if the pointer is set.
.ifndef FROM_C_GlobalFree
	.section .text.GlobalFree,"ax",@progbits
	.globl GlobalFree
	.type GlobalFree,@function
GlobalFree:
	test rdi, rdi
	.byte 0x74,0x0e
	.size GlobalFree, . - GlobalFree
.endif

// Releases a global block and returns zero.
.ifndef FROM_C_free_global_block
	.section .text.free_global_block,"ax",@progbits
	.globl free_global_block
	.type free_global_block,@function
free_global_block:
	push rbp
	mov rbp, rsp
	add rdi, -16
	call free
	pop rbp
	.globl inside_df9ea
inside_df9ea:
	xor eax, eax
	ret
	.size free_global_block, . - free_global_block
.endif

// Returns the block pointer and sets the error when it is null.
.ifndef FROM_C_GlobalLock
	.section .text.GlobalLock,"ax",@progbits
	.globl GlobalLock
	.type GlobalLock,@function
GlobalLock:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	xor eax, eax
	test rdi, rdi
	mov r14d, 6
	cmovne r14d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size GlobalLock, . - GlobalLock
.endif

// Clears the last error and returns zero.
.ifndef FROM_C_GlobalUnlock
	.section .text.GlobalUnlock,"ax",@progbits
	.globl GlobalUnlock
	.type GlobalUnlock,@function
GlobalUnlock:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	xor eax, eax
	pop rbp
	ret
	.size GlobalUnlock, . - GlobalUnlock
.endif

// Reads the size from the header before a block.
.ifndef FROM_C_GlobalSize
	.section .text.GlobalSize,"ax",@progbits
	.globl GlobalSize
	.type GlobalSize,@function
GlobalSize:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Ldfa40
	mov rax, qword ptr [rdi - 16]
	jmp .Ldfa42
.Ldfa40:
	xor eax, eax
.Ldfa42:
	pop rbp
	ret
	.size GlobalSize, . - GlobalSize
.endif

// Resizes a global block, or returns it when only flags change.
.ifndef FROM_C_GlobalReAlloc
	.section .text.GlobalReAlloc,"ax",@progbits
	.globl GlobalReAlloc
	.type GlobalReAlloc,@function
GlobalReAlloc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test rdi, rdi
	je .Ldfa97
	mov rbx, rdi
	test dl, dl
	js .Ldfaa8
	mov r14, rsi
	mov edi, edx
	call allocate_global_block
	test rax, rax
	je .Ldfaa6
	mov r15, rax
	lea r12, [rbx - 16]
	mov rax, qword ptr [rbx - 16]
	cmp rax, r14
	cmovb r14, rax
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r14
	call memcpy_import
	mov rdi, r12
	call free
	mov rbx, r15
	jmp .Ldfaa8
.Ldfa97:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Ldfaa6:
	xor ebx, ebx
.Ldfaa8:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size GlobalReAlloc, . - GlobalReAlloc
.endif

// Returns zero for a valid block, else reports an invalid handle.
.ifndef FROM_C_GlobalFlags
	.section .text.GlobalFlags,"ax",@progbits
	.globl GlobalFlags
	.type GlobalFlags,@function
GlobalFlags:
	xor eax, eax
	test rdi, rdi
	.byte 0x74,0x01
	ret
	.size GlobalFlags, . - GlobalFlags
.endif

// Sets invalid handle error and returns the invalid flag value.
.ifndef FROM_C_report_invalid_global_handle
	.section .text.report_invalid_global_handle,"ax",@progbits
	.globl report_invalid_global_handle
	.type report_invalid_global_handle,@function
report_invalid_global_handle:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	mov eax, 32768
	pop rbp
	ret
	.size report_invalid_global_handle, . - report_invalid_global_handle
.endif

// Returns the pointer itself as its handle.
.ifndef FROM_C_GlobalHandle
	.section .text.GlobalHandle,"ax",@progbits
	.globl GlobalHandle
	.type GlobalHandle,@function
GlobalHandle:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	test rdi, rdi
	jne .Ldfaf3
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Ldfaf3:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GlobalHandle, . - GlobalHandle
.endif

// Unsure: forwards a pointer and size to the runtime reallocation.
.ifndef FROM_C_reallocate_shared_block
	.section .text.reallocate_shared_block,"ax",@progbits
	.globl reallocate_shared_block
	.type reallocate_shared_block,@function
reallocate_shared_block:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp realloc
	.size reallocate_shared_block, . - reallocate_shared_block
.endif

// Converts the name and creates a file mapping.
.ifndef FROM_C_CreateFileMappingA
	.section .text.CreateFileMappingA,"ax",@progbits
	.globl CreateFileMappingA
	.type CreateFileMappingA,@function
CreateFileMappingA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1112
	mov rbx, r9
	mov dword ptr [rbp - 44], r8d
	mov dword ptr [rbp - 52], ecx
	mov dword ptr [rbp - 48], edx
	mov r12, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_memory_byte_3e1d90], 1
	jne .Le1bda
	mov r14, qword ptr [rip + windows_memory_long_3e1d88]
.Le1b92:
	lea r15, [rbp - 1104]
	mov rdi, r15
	mov rsi, rbx
	call convert_argument_to_wide
	mov rax, qword ptr [r15 + 1040]
	mov qword ptr [rsp + 40], rax
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rsp + 32], eax
	mov rcx, r13
	mov rdx, r12
	mov r8d, dword ptr [rbp - 48]
	mov r9d, dword ptr [rbp - 52]
	call r14
	add rsp, 1112
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le1bda:
	lea rdi, [rip + aCreatefilemapp_0]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + windows_memory_long_3e1d88], rax
	mov byte ptr [rip + windows_memory_byte_3e1d90], 1
	jmp .Le1b92
	.size CreateFileMappingA, . - CreateFileMappingA
.endif

// Converts the name and opens a file mapping.
.ifndef FROM_C_OpenFileMappingA
	.section .text.OpenFileMappingA,"ax",@progbits
	.globl OpenFileMappingA
	.type OpenFileMappingA,@function
OpenFileMappingA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov r15, rdx
	mov ebx, esi
	mov r14d, edi
	cmp byte ptr [rip + windows_memory_byte_3e1da0], 1
	jne .Le1c58
	mov r12, qword ptr [rip + windows_memory_long_3e1d98]
.Le1c25:
	lea r13, [rbp - 1088]
	mov rdi, r13
	mov rsi, r15
	call convert_argument_to_wide
	mov r8, qword ptr [r13 + 1040]
	mov ecx, r14d
	mov edx, ebx
	call r12
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le1c58:
	lea rdi, [rip + aOpenfilemappin_0]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_memory_long_3e1d98], rax
	mov byte ptr [rip + windows_memory_byte_3e1da0], 1
	jmp .Le1c25
	int3
	.size OpenFileMappingA, . - OpenFileMappingA
.endif

// Reports whether one byte at an address cannot be read.
.ifndef FROM_C_IsBadCodePtr
	.section .text.IsBadCodePtr,"ax",@progbits
	.globl IsBadCodePtr
	.type IsBadCodePtr,@function
IsBadCodePtr:
	push rbp
	mov rbp, rsp
	mov esi, 1
	call is_memory_readable
	xor al, 1
	movzx eax, al
	pop rbp
	ret
	.size IsBadCodePtr, . - IsBadCodePtr
.endif

// Checks a narrow string pointer up to a length.
.ifndef FROM_C_IsBadStringPtrA
	.section .text.IsBadStringPtrA,"ax",@progbits
	.globl IsBadStringPtrA
	.type IsBadStringPtrA,@function
IsBadStringPtrA:
	test rsi, rsi
	.byte 0x74,0x3f
	.size IsBadStringPtrA, . - IsBadStringPtrA
.endif

// Walks a narrow string and reports unreadable memory.
.ifndef FROM_C_probe_narrow_string_memory
	.section .text.probe_narrow_string_memory,"ax",@progbits
	.globl probe_narrow_string_memory
	.type probe_narrow_string_memory,@function
probe_narrow_string_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	dec rbx
	xor r15d, r15d
.Le1f7a:
	lea rdi, [r14 + r15]
	mov esi, 1
	call is_memory_readable
	test al, al
	je .Le1fa6
	xor eax, eax
	cmp byte ptr [r14 + r15], 0
	je .Le1fab
	lea rcx, [r15 + 1]
	cmp rbx, r15
	mov r15, rcx
	jne .Le1f7a
	jmp .Le1fab
	.globl inside_e1fa3
inside_e1fa3:
	xor eax, eax
	ret
.Le1fa6:
	mov eax, 1
.Le1fab:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size probe_narrow_string_memory, . - probe_narrow_string_memory
.endif

// Checks a wide string pointer up to a length.
.ifndef FROM_C_IsBadStringPtrW
	.section .text.IsBadStringPtrW,"ax",@progbits
	.globl IsBadStringPtrW
	.type IsBadStringPtrW,@function
IsBadStringPtrW:
	test rsi, rsi
	.byte 0x74,0x48
	.size IsBadStringPtrW, . - IsBadStringPtrW
.endif

// Walks a wide string and reports unreadable memory.
.ifndef FROM_C_probe_wide_string_memory
	.section .text.probe_wide_string_memory,"ax",@progbits
	.globl probe_wide_string_memory
	.type probe_wide_string_memory,@function
probe_wide_string_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14, rdi
	dec rbx
	xor r12d, r12d
	mov r15, rdi
.Le1fd5:
	mov esi, 2
	mov rdi, r15
	call is_memory_readable
	test al, al
	je .Le2006
	xor eax, eax
	cmp word ptr [r14 + 2*r12], 0
	je .Le200b
	lea rcx, [r12 + 1]
	add r15, 2
	cmp rbx, r12
	mov r12, rcx
	jne .Le1fd5
	jmp .Le200b
	.globl inside_e2003
inside_e2003:
	xor eax, eax
	ret
.Le2006:
	mov eax, 1
.Le200b:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size probe_wide_string_memory, . - probe_wide_string_memory
.endif
