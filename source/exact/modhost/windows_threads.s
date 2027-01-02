// The exact code of modhost/windows_threads.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Stores the system function used to set the thread register.
.ifndef FROM_C_set_thread_register_function
	.section .text.set_thread_register_function,"ax",@progbits
	.globl set_thread_register_function
	.type set_thread_register_function,@function
set_thread_register_function:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + long_35d3c0], rdi
	pop rbp
	ret
	.size set_thread_register_function, . - set_thread_register_function
.endif

// Returns the first mod thread block, creating it if needed.
.ifndef FROM_C_get_main_thread_block
	.section .text.get_main_thread_block,"ax",@progbits
	.globl get_main_thread_block
	.type get_main_thread_block,@function
get_main_thread_block:
	mov rax, qword ptr [rip + long_35d3d0]
	test rax, rax
	.byte 0x74,0x01
	ret
	.size get_main_thread_block, . - get_main_thread_block
.endif

// Returns the stored first thread block.
.ifndef FROM_C_return_main_thread_block
	.section .text.return_main_thread_block,"ax",@progbits
	.globl return_main_thread_block
	.type return_main_thread_block,@function
return_main_thread_block:
	push rbp
	mov rbp, rsp
	call create_thread_block
	mov rax, qword ptr [rip + long_35d3d0]
	pop rbp
	ret
	.size return_main_thread_block, . - return_main_thread_block
.endif

// Allocates a Windows thread block with its thread-local data.
.ifndef FROM_C_create_thread_block
	.section .text.create_thread_block,"ax",@progbits
	.globl create_thread_block
	.type create_thread_block,@function
create_thread_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, 4096
	lea r15, [rip + long_35d3d0]
.L69033:
	mov rbx, qword ptr [r15]
	test rbx, rbx
	je .L6905a
	cmp byte ptr [rbx + 7836], 0
	je .L69073
	add r14, 4
	add r15, 8
	cmp r14, 4224
	jne .L69033
	jmp .L691d2
.L6905a:
	mov edi, 7888
	call malloc
	mov rbx, rax
	mov qword ptr [r15], rax
	test rax, rax
	je .L691d2
.L69073:
	mov edx, 7888
	mov rdi, rbx
	xor esi, esi
	call memset
	mov byte ptr [rbx + 7836], 1
	mov dword ptr [rbx + 7816], r14d
	mov qword ptr [rbx + 48], rbx
	mov qword ptr [rbx + 72], r14
	mov qword ptr [rbx + 8], -1
	lea rax, [rbx + 6656]
	mov qword ptr [rbx + 88], rax
	cmp qword ptr [rip + windows_threads_long_35e048], 0
	jne .L69199
	movabs rax, 4672924419136
	mov qword ptr [rip + windows_threads_long_35db90], rax
	mov dword ptr [rip + windows_threads_int_35db98], 1
	movups xmm0, xmmword ptr [rip + windows_threads_block_1ea778]
	movups xmmword ptr [rip + windows_threads_block_35dc00], xmm0
	movups xmmword ptr [rip + windows_threads_block_35dbf0], xmm0
	movabs rax, 4294967384
	mov qword ptr [rip + windows_threads_long_35dfd0], rax
	movdqa xmm0, xmmword ptr [rip + block_16b670]
	mov eax, 2
	movdqa xmm1, xmmword ptr [rip + windows_threads_block_16b4e0]
	lea rbx, [rip + windows_threads_long_35dfd0]
	movq xmm2, rbx
	pshufd xmm2, xmm2, 68
	movdqa xmm3, xmmword ptr [rip + block_16c0b0]
	movdqa xmm4, xmmword ptr [rip + block_16b5c0]
.L69130:
	movdqa xmm5, xmm0
	psllq xmm5, 3
	pand xmm5, xmm1
	paddq xmm5, xmm2
	paddq xmm5, xmm3
	movdqu xmmword ptr [rbx + 8*rax], xmm5
	paddq xmm0, xmm4
	add rax, 2
	cmp rax, 8
	jne .L69130
	call get_game_image_base
	mov qword ptr [rip + windows_threads_long_35e038], rax
	mov qword ptr [rip + windows_threads_long_35e040], rbx
	lea rax, [rip + windows_threads_long_35db90]
	mov qword ptr [rip + windows_threads_long_35e048], rax
	mov dword ptr [rip + windows_threads_int_35e140], 10
	mov word ptr [rip + windows_threads_short_35e148], 22631
	mov dword ptr [rip + windows_threads_int_35e14c], 2
	mov rbx, qword ptr [r15]
.L69199:
	lea rax, [rip + windows_threads_data_35e028]
	mov qword ptr [rbx + 96], rax
	cmp dword ptr [rip + int_35d4d8], 0
	jle .L691d4
	xor ebx, ebx
	xor r14d, r14d
.L691b2:
	mov rdi, qword ptr [r15]
	mov esi, r14d
	call copy_thread_storage_for_block
	test al, al
	je .L691d4
	inc r14d
	cmp r14d, dword ptr [rip + int_35d4d8]
	jl .L691b2
	mov rbx, qword ptr [r15]
	jmp .L691d4
.L691d2:
	xor ebx, ebx
.L691d4:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size create_thread_block, . - create_thread_block
.endif

// Returns the current thread block, else the first one.
.ifndef FROM_C_get_current_thread_block
	.section .text.get_current_thread_block,"ax",@progbits
	.globl get_current_thread_block
	.type get_current_thread_block,@function
get_current_thread_block:
	mov rax, qword ptr [rip + long_35d4d0]
	test rax, rax
	je .L691ef
.L691ee:
	ret
.L691ef:
	mov rax, qword ptr [rip + long_35d3d0]
	test rax, rax
	jne .L691ee
	.size get_current_thread_block, . - get_current_thread_block
.endif

// Returns the first thread block.
.ifndef FROM_C_return_first_thread_block
	.section .text.return_first_thread_block,"ax",@progbits
	.globl return_first_thread_block
	.type return_first_thread_block,@function
return_first_thread_block:
	push rbp
	mov rbp, rsp
	call create_thread_block
	mov rax, qword ptr [rip + long_35d3d0]
	pop rbp
	ret
	.size return_first_thread_block, . - return_first_thread_block
.endif

// Zeroes one thread-local slot in every thread block.
.ifndef FROM_C_clear_thread_local_slot
	.section .text.clear_thread_local_slot,"ax",@progbits
	.globl clear_thread_local_slot
	.type clear_thread_local_slot,@function
clear_thread_local_slot:
	push rbp
	mov rbp, rsp
	mov eax, edi
	xor ecx, ecx
	lea rdx, [rip + long_35d3d0]
.L69381:
	mov rsi, qword ptr [rcx + rdx]
	test rsi, rsi
	je .L693a4
	cmp edi, 127
	ja .L693a4
	cmp byte ptr [rsi + 7836], 0
	je .L693a4
	mov qword ptr [rsi + 8*rax + 6792], 0
.L693a4:
	add rcx, 8
	cmp rcx, 256
	jne .L69381
	pop rbp
	ret
	.size clear_thread_local_slot, . - clear_thread_local_slot
.endif

// Returns on a null block, else makes it current.
.ifndef FROM_C_switch_thread_block_start
	.section .text.switch_thread_block_start,"ax",@progbits
	.globl switch_thread_block_start
	.type switch_thread_block_start,@function
switch_thread_block_start:
	test rdi, rdi
	.byte 0x74,0x78
	.size switch_thread_block_start, . - switch_thread_block_start
.endif

// Sets the processor's thread register to the given block.
.ifndef FROM_C_switch_current_thread_block
	.section .text.switch_current_thread_block,"ax",@progbits
	.globl switch_current_thread_block
	.type switch_current_thread_block,@function
switch_current_thread_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdi
	call get_frame_count
	mov r14d, dword ptr [rip + int_203d58]
	add r14, rax
	mov qword ptr [rbp - 48], rbx
	mov qword ptr [rbp - 32], 0
	cmp qword ptr [rip + long_35e7f8], rbx
	jne .L69406
	mov r15, qword ptr [rip + windows_threads_long_35e800]
	call get_thread_block_pointer
	cmp r15, rax
	jne .L69406
	cmp qword ptr [rip + windows_threads_long_35e808], r14
	je .L69466
.L69406:
	mov qword ptr [rip + long_35e7f8], 0
	mov rax, qword ptr [rip + long_35d3c0]
	test rax, rax
	je .L6942c
	lea rsi, [rbp - 48]
	mov edi, 131
	call rax
	test eax, eax
	je .L69433
.L6942c:
	xor eax, eax
	jmp .L69497
	.globl inside_69430
inside_69430:
	xor eax, eax
	ret
.L69433:
	cmp byte ptr [rip + windows_threads_byte_35e810], 0
	je .L694a2
.L6943c:
	call give_thread_signal_stack
	mov r15, qword ptr [rbp - 48]
	call get_thread_block_pointer
	mov qword ptr [rip + long_35e7f8], r15
	mov qword ptr [rip + windows_threads_long_35e800], rax
	mov qword ptr [rip + windows_threads_long_35e808], r14
	mov byte ptr [rip + windows_threads_byte_35e810], 1
.L69466:
	mov qword ptr [rip + long_35d4d0], rbx
	xorps xmm0, xmm0
	lea rbx, [rbp - 48]
	movaps xmmword ptr [rbx], xmm0
	mov rdi, rbx
	xor esi, esi
	call snprintf_import
	imul rax, qword ptr [rbx], 1000000
	mov ecx, dword ptr [rbx + 8]
	add rcx, rax
	mov qword ptr [rip + long_35d388], rcx
	mov al, 1
.L69497:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L694a2:
	lea rsi, [rbp - 32]
	mov edi, 130
	call qword ptr [rip + long_35d3c0]
	test eax, eax
	jne .L6942c
	mov rax, qword ptr [rbp - 32]
	cmp rax, qword ptr [rbp - 48]
	jne .L6942c
	jmp .L6943c
	.size switch_current_thread_block, . - switch_current_thread_block
.endif

// Converts the name and calls OpenEventW.
.ifndef FROM_C_open_event_ansi
	.section .text.open_event_ansi,"ax",@progbits
	.globl open_event_ansi
	.type open_event_ansi,@function
open_event_ansi:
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
	cmp byte ptr [rip + windows_threads_byte_3bf6f8], 1
	jne .La3b06
	mov r12, qword ptr [rip + windows_threads_long_3bf6f0]
.La3aae:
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
	je .La3af1
	cmp rdi, 65536
	jb .La3af1
	call free
.La3af1:
	mov rax, rbx
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La3b06:
	lea rdi, [rip + aOpeneventw]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_threads_long_3bf6f0], rax
	mov byte ptr [rip + windows_threads_byte_3bf6f8], 1
	jmp .La3aae
	int3
	.size open_event_ansi, . - open_event_ansi
.endif

// Converts the name and calls CreateWaitableTimerExW.
.ifndef FROM_C_create_waitable_timer_ansi
	.section .text.create_waitable_timer_ansi,"ax",@progbits
	.globl create_waitable_timer_ansi
	.type create_waitable_timer_ansi,@function
create_waitable_timer_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov dword ptr [rbp - 44], ecx
	mov ebx, edx
	mov r12, rsi
	mov r15, rdi
	cmp byte ptr [rip + windows_threads_byte_3bf708], 1
	jne .La3bb2
	mov r13, qword ptr [rip + windows_threads_long_3bf700]
.La3b55:
	lea r14, [rbp - 576]
	mov rdi, r14
	mov rsi, r12
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r14 + 520]
	mov rcx, r15
	mov r8d, ebx
	mov r9d, dword ptr [rbp - 44]
	call r13
	mov rbx, rax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La3b9d
	cmp rdi, 65536
	jb .La3b9d
	call free
.La3b9d:
	mov rax, rbx
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La3bb2:
	lea rdi, [rip + aCreatewaitable]
	call find_builtin_windows_function
	mov r13, rax
	mov qword ptr [rip + windows_threads_long_3bf700], rax
	mov byte ptr [rip + windows_threads_byte_3bf708], 1
	jmp .La3b55
	int3
	.size create_waitable_timer_ansi, . - create_waitable_timer_ansi
.endif

// Starts a thread in a process.
.ifndef FROM_C_CreateRemoteThread
	.section .text.CreateRemoteThread,"ax",@progbits
	.globl CreateRemoteThread
	.type CreateRemoteThread,@function
CreateRemoteThread:
	lea rax, [rip + CreateRemoteThreadEx]
	jmp call_function_with_windows_args
	lea rax, [rip + GetThreadTimes]
	jmp inside_434d7
	lea rax, [rip + QueryProcessCycleTime]
	jmp inside_434d7
	lea rax, [rip + QueryInterruptTime]
	jmp inside_434d7
	lea rax, [rip + QueryUnbiasedInterruptTime]
	jmp inside_434d7
	lea rax, [rip + GetSystemTimes]
	jmp inside_434d7
	lea rax, [rip + fill_system_information_record]
	jmp inside_434d7
	lea rax, [rip + GetPhysicallyInstalledSystemMemory]
	jmp inside_434d7
	lea rax, [rip + GetProcessMemoryInfo]
	jmp inside_434d7
	lea rax, [rip + GetProcessWorkingSetSize]
	jmp inside_434d7
	lea rax, [rip + VirtualAllocEx]
	jmp inside_434d7
	lea rax, [rip + VirtualQueryEx]
	jmp inside_434d7
	lea rax, [rip + VirtualProtectEx]
	jmp inside_434d7
	lea rax, [rip + Process32First]
	jmp inside_434d7
	lea rax, [rip + Process32FirstW]
	jmp inside_434d7
	lea rax, [rip + Process32Next]
	jmp inside_434d7
	lea rax, [rip + EnumProcesses]
	jmp inside_434d7
	lea rax, [rip + report_query_success]
	jmp inside_434d7
	lea rax, [rip + ProcessIdToSessionId]
	jmp inside_434d7
	lea rax, [rip + GetSystemPowerStatus]
	jmp inside_434d7
	lea rax, [rip + create_unsignalled_notification_event]
	jmp inside_434d7
	lea rax, [rip + SetThreadExecutionState]
	jmp inside_434d7
	lea rax, [rip + GetCurrentPackageFullName]
	jmp inside_434d7
	lea rax, [rip + GetPackageFullName]
	jmp inside_434d7
	lea rax, [rip + IsProcessInJob]
	jmp inside_434d7
	lea rax, [rip + refuse_call_access_denied]
	jmp inside_434d7
	lea rax, [rip + accept_nonnull_setting]
	jmp inside_434d7
	lea rax, [rip + refuse_call_not_supported]
	jmp inside_434d7
	lea rax, [rip + do_nothing_system_call]
	jmp inside_434d7
	lea rax, [rip + fail_fast_exit_process]
	jmp inside_434d7
	lea rax, [rip + fail_with_privilege_not_held]
	jmp inside_434d7
	.size CreateRemoteThread, . - CreateRemoteThread
.endif

// Checks the thread and mask and returns a previous mask.
.ifndef FROM_C_SetThreadAffinityMask
	.section .text.SetThreadAffinityMask,"ax",@progbits
	.globl SetThreadAffinityMask
	.type SetThreadAffinityMask,@function
SetThreadAffinityMask:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	call get_thread_from_handle
	test rax, rax
	je .Lbc92a
	mov eax, 1
	mov r14d, 87
	test bl, 1
	je .Lbc930
	jmp .Lbc93e
.Lbc92a:
	mov r14d, 6
.Lbc930:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	xor eax, eax
.Lbc93e:
	pop rbx
	pop r14
	pop rbp
	ret
	.size SetThreadAffinityMask, . - SetThreadAffinityMask
.endif

// Unsure: returns the constant 32.
.ifndef FROM_C_return_thirty_two
	.section .text.return_thirty_two,"ax",@progbits
	.globl return_thirty_two
	.type return_thirty_two,@function
return_thirty_two:
	push rbp
	mov rbp, rsp
	mov eax, 32
	pop rbp
	ret
	.size return_thirty_two, . - return_thirty_two
.endif

// Checks the thread and reports boost as not disabled.
.ifndef FROM_C_GetThreadPriorityBoost
	.section .text.GetThreadPriorityBoost,"ax",@progbits
	.globl GetThreadPriorityBoost
	.type GetThreadPriorityBoost,@function
GetThreadPriorityBoost:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call get_thread_from_handle
	test rbx, rbx
	je .Lbc973
	test rax, rax
	je .Lbc973
	mov dword ptr [rbx], 0
	mov eax, 1
	jmp .Lbc984
.Lbc973:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.Lbc984:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetThreadPriorityBoost, . - GetThreadPriorityBoost
.endif

// Unsure: succeeds when the thread handle is valid.
.ifndef FROM_C_SetThreadPriorityBoost
	.section .text.SetThreadPriorityBoost,"ax",@progbits
	.globl SetThreadPriorityBoost
	.type SetThreadPriorityBoost,@function
SetThreadPriorityBoost:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call get_thread_from_handle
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
	.size SetThreadPriorityBoost, . - SetThreadPriorityBoost
.endif

// Returns processor 0 for a valid thread.
.ifndef FROM_C_SetThreadIdealProcessor
	.section .text.SetThreadIdealProcessor,"ax",@progbits
	.globl SetThreadIdealProcessor
	.type SetThreadIdealProcessor,@function
SetThreadIdealProcessor:
	push rbp
	mov rbp, rsp
	call get_thread_from_handle
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	jne .Lbc9e5
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	mov eax, 4294967295
.Lbc9e5:
	pop rbp
	ret
	.size SetThreadIdealProcessor, . - SetThreadIdealProcessor
.endif

// Clears the previous processor and checks the thread.
.ifndef FROM_C_SetThreadIdealProcessorEx
	.section .text.SetThreadIdealProcessorEx,"ax",@progbits
	.globl SetThreadIdealProcessorEx
	.type SetThreadIdealProcessorEx,@function
SetThreadIdealProcessorEx:
	test rdx, rdx
	.byte 0x74,0x06
	mov dword ptr [rdx], 0
	.size SetThreadIdealProcessorEx, . - SetThreadIdealProcessorEx
.endif

// Sets success or invalid handle for a thread handle.
.ifndef FROM_C_check_thread_handle_result
	.section .text.check_thread_handle_result,"ax",@progbits
	.globl check_thread_handle_result
	.type check_thread_handle_result,@function
check_thread_handle_result:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call get_thread_from_handle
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
	.size check_thread_handle_result, . - check_thread_handle_result
.endif

// Clears the output and reports not implemented.
.ifndef FROM_C_GetThreadDescription
	.section .text.GetThreadDescription,"ax",@progbits
	.globl GetThreadDescription
	.type GetThreadDescription,@function
GetThreadDescription:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .Lbca35
	mov qword ptr [rsi], 0
.Lbca35:
	mov eax, 2147500033
	pop rbp
	ret
	.size GetThreadDescription, . - GetThreadDescription
.endif

// Creates a thread only in the own process, else logs and refuses.
.ifndef FROM_C_CreateRemoteThreadEx
	.section .text.CreateRemoteThreadEx,"ax",@progbits
	.globl CreateRemoteThreadEx
	.type CreateRemoteThreadEx,@function
CreateRemoteThreadEx:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	cmp rdi, -1
	je .Lbca99
	mov rsi, qword ptr [rbp + 8]
	lea rdi, [rip + aAThreadInAnoth]
	call log_refused_action_once
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	jmp .Lbcad4
.Lbca99:
	mov r15d, r9d
	mov rbx, r8
	mov r14, rcx
	mov r12, rdx
	mov r13, rsi
	mov rcx, qword ptr [rbp + 16]
	cmp byte ptr [rip + windows_threads_byte_3d7a48], 1
	jne .Lbcae3
	mov rax, qword ptr [rip + windows_threads_long_3d7a40]
.Lbcabc:
	mov qword ptr [rsp + 40], rcx
	mov dword ptr [rsp + 32], r15d
	mov rcx, r13
	mov rdx, r12
	mov r8, r14
	mov r9, rbx
	call rax
.Lbcad4:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbcae3:
	lea rdi, [rip + aCreatethread]
	call find_builtin_windows_function
	mov rcx, qword ptr [rbp + 16]
	mov qword ptr [rip + windows_threads_long_3d7a40], rax
	mov byte ptr [rip + windows_threads_byte_3d7a48], 1
	jmp .Lbcabc
	.size CreateRemoteThreadEx, . - CreateRemoteThreadEx
.endif

// Checks the thread and outputs and calls GetProcessTimes.
.ifndef FROM_C_GetThreadTimes
	.section .text.GetThreadTimes,"ax",@progbits
	.globl GetThreadTimes
	.type GetThreadTimes,@function
GetThreadTimes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, r8
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r13, rdi
	cmp byte ptr [rip + windows_threads_byte_3d7a58], 0
	je .Lbcb8a
.Lbcb2c:
	mov rdi, r13
	call get_thread_from_handle
	test r12, r12
	je .Lbcb6a
	test rbx, rbx
	je .Lbcb6a
	test r14, r14
	je .Lbcb6a
	test r15, r15
	je .Lbcb6a
	test rax, rax
	je .Lbcb6a
	mov qword ptr [rsp + 32], r12
	mov rcx, -1
	mov rdx, r15
	mov r8, r14
	mov r9, rbx
	call qword ptr [rip + windows_threads_long_3d7a50]
	jmp .Lbcb7b
.Lbcb6a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.Lbcb7b:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbcb8a:
	lea rdi, [rip + aGetprocesstime]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_threads_long_3d7a50], rax
	mov byte ptr [rip + windows_threads_byte_3d7a58], 1
	jmp .Lbcb2c
	.size GetThreadTimes, . - GetThreadTimes
.endif

// Runs a fiber's storage callbacks and frees the fiber if it has no stack of its own.
.ifndef FROM_C_retire_fiber_data
	.section .text.retire_fiber_data,"ax",@progbits
	.globl retire_fiber_data
	.type retire_fiber_data,@function
retire_fiber_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	add rdi, 6792
	call run_fiber_storage_callbacks
	mov rdi, qword ptr [rbx + 32]
	mov qword ptr [rbx + 32], 0
	test rdi, rdi
	je .Lbd2da
	cmp qword ptr [rdi + 16], 0
	je .Lbd2e1
.Lbd2da:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lbd2e1:
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x50,0x00,0x00,0x00
	.size retire_fiber_data, . - retire_fiber_data
.endif

// Clears each used fiber-local slot and calls its registered callback on the value.
.ifndef FROM_C_run_fiber_storage_callbacks
	.section .text.run_fiber_storage_callbacks,"ax",@progbits
	.globl run_fiber_storage_callbacks
	.type run_fiber_storage_callbacks,@function
run_fiber_storage_callbacks:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	xor esi, esi
	lea rbx, [rip + windows_threads_data_3d7ab0]
.Lbd2fe:
	cmp byte ptr [rbx + 2*rsi], 0
	je .Lbd328
	cmp byte ptr [rbx + 2*rsi + 1], 0
	je .Lbd328
	mov rcx, qword ptr [rdi + rsi]
	mov qword ptr [rdi + rsi], 0
	test rcx, rcx
	je .Lbd328
	mov rax, qword ptr [rbx + 2*rsi + 8]
	test rax, rax
	je .Lbd328
	call rax
.Lbd328:
	add rsi, 8
	cmp rsi, 1024
	jne .Lbd2fe
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size run_fiber_storage_callbacks, . - run_fiber_storage_callbacks
.endif

// Removes a fiber from the fiber list and frees it.
.ifndef FROM_C_unlink_and_free_fiber
	.section .text.unlink_and_free_fiber,"ax",@progbits
	.globl unlink_and_free_fiber
	.type unlink_and_free_fiber,@function
unlink_and_free_fiber:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rcx, qword ptr [rip + windows_threads_long_3d82b0]
	test rcx, rcx
	je .Lbd383
	cmp rcx, rbx
	je .Lbd372
.Lbd356:
	mov rax, rcx
	mov rcx, qword ptr [rcx + 1080]
	test rcx, rcx
	je .Lbd383
	cmp rcx, rbx
	jne .Lbd356
	add rax, 1080
	jmp .Lbd379
.Lbd372:
	lea rax, [rip + windows_threads_long_3d82b0]
.Lbd379:
	mov rcx, qword ptr [rbx + 1080]
	mov qword ptr [rax], rcx
.Lbd383:
	mov rdi, qword ptr [rbx + 16]
	test rdi, rdi
	je .Lbd391
	call release_mod_stack_start
.Lbd391:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp free
	.size unlink_and_free_fiber, . - unlink_and_free_fiber
.endif

// Returns the table of exported functions for this group, used by the import lookup.
.ifndef FROM_C_get_fiber_export_table
	.section .text.get_fiber_export_table,"ax",@progbits
	.globl get_fiber_export_table
	.type get_fiber_export_table,@function
get_fiber_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_threads_pointer_1f26b8]
	pop rbp
	ret
	lea rax, [rip + create_fiber_with_stack]
	jmp inside_434d7
	lea rax, [rip + inside_bd466]
	jmp inside_434d7
	lea rax, [rip + convert_thread_to_fiber]
	jmp inside_434d7
	lea rax, [rip + inside_bd5e6]
	jmp inside_434d7
	lea rax, [rip + convert_fiber_to_thread]
	jmp inside_434d7
	lea rax, [rip + switch_to_fiber]
	jmp inside_434d7
	lea rax, [rip + delete_fiber]
	jmp inside_434d7
	lea rax, [rip + inside_bd7d3]
	jmp inside_434d7
	lea rax, [rip + free_fiber_local_slot]
	jmp inside_434d7
	lea rax, [rip + set_fiber_local_value]
	jmp inside_434d7
	lea rax, [rip + get_fiber_local_value]
	jmp inside_434d7
	lea rax, [rip + allocate_fiber_local_slot]
	jmp inside_434d7
	lea rax, [rip + free_fiber_local_slot_thunk]
	jmp inside_434d7
	lea rax, [rip + get_current_thread_stack_limits]
	jmp inside_434d7
	.size get_fiber_export_table, . - get_fiber_export_table
.endif

// Creates a fiber with its own stack and start routine.
.ifndef FROM_C_create_fiber_with_stack
	.section .text.create_fiber_with_stack,"ax",@progbits
	.globl create_fiber_with_stack
	.type create_fiber_with_stack,@function
create_fiber_with_stack:
	push rbp
	mov rbp, rsp
	mov rcx, rsi
	xor esi, esi
	mov r8, rdx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_bd466
inside_bd466:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test rcx, rcx
	je .Lbd52b
	mov r14, rcx
	mov r15, rsi
	mov r12, rdi
	mov rdi, r8
	call allocate_fiber_record
	test rax, rax
	je .Lbd553
	mov rbx, rax
	cmp r12, r15
	cmova r15, r12
	mov eax, 1048576
	cmp r15, rax
	cmovb rax, r15
	cmp rax, 65537
	mov ecx, 65536
	cmovae rcx, rax
	add rcx, 16384
	test r15, r15
	mov r15d, 278528
	cmovne r15, rcx
	mov rdi, r15
	call allocate_guarded_mod_stack
	mov qword ptr [rbx + 16], rax
	test rax, rax
	je .Lbd53c
	mov qword ptr [rbx + 24], r15
	mov qword ptr [rbx + 32], r14
	lea rcx, [rax + 16384]
	mov qword ptr [rbx + 48], rcx
	add r15, rax
	and r15, -16
	mov qword ptr [rbx + 40], r15
	mov qword ptr [r15 - 8], 0
	lea rax, [rip + run_fiber_start_routine]
	mov qword ptr [r15 - 16], rax
	lea rax, [r15 - 64]
	xorps xmm0, xmm0
	movaps xmmword ptr [r15 - 64], xmm0
	movaps xmmword ptr [r15 - 48], xmm0
	movaps xmmword ptr [r15 - 32], xmm0
	mov qword ptr [rbx + 8], rax
	jmp .Lbd555
.Lbd52b:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lbd553
.Lbd53c:
	mov rdi, rbx
	call unlink_and_free_fiber
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
.Lbd553:
	xor ebx, ebx
.Lbd555:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size create_fiber_with_stack, . - create_fiber_with_stack
.endif

// Allocates a zeroed fiber record, stores its parameter and links it into the list.
.ifndef FROM_C_allocate_fiber_record
	.section .text.allocate_fiber_record,"ax",@progbits
	.globl allocate_fiber_record
	.type allocate_fiber_record,@function
allocate_fiber_record:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	mov edi, 1
	mov esi, 1088
	call calloc
	mov rbx, rax
	test rax, rax
	je .Lbd59c
	mov qword ptr [rbx], r14
	mov rax, qword ptr [rip + windows_threads_long_3d82b0]
	mov qword ptr [rbx + 1080], rax
	mov qword ptr [rip + windows_threads_long_3d82b0], rbx
	jmp .Lbd5ab
.Lbd59c:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
.Lbd5ab:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size allocate_fiber_record, . - allocate_fiber_record
.endif

// Entry of a new fiber: calls its start routine and ends the thread when it returns.
.ifndef FROM_C_run_fiber_start_routine
	.section .text.run_fiber_start_routine,"ax",@progbits
	.globl run_fiber_start_routine
	.type run_fiber_start_routine,@function
run_fiber_start_routine:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	call get_current_fiber_record
	mov rcx, qword ptr [rax]
	call qword ptr [rax + 32]
	xor edi, edi
	call inside_69860
	.size run_fiber_start_routine, . - run_fiber_start_routine
.endif

// Returns the current fiber record of this thread.
.ifndef FROM_C_get_current_fiber_record
	.section .text.get_current_fiber_record,"ax",@progbits
	.globl get_current_fiber_record
	.type get_current_fiber_record,@function
get_current_fiber_record:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov rax, qword ptr [rax + 32]
	pop rbp
	ret
	.size get_current_fiber_record, . - get_current_fiber_record
.endif

// Turns the calling thread into a fiber, failing if it already is one.
.ifndef FROM_C_convert_thread_to_fiber
	.section .text.convert_thread_to_fiber,"ax",@progbits
	.globl convert_thread_to_fiber
	.type convert_thread_to_fiber,@function
convert_thread_to_fiber:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_bd5e6
inside_bd5e6:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call get_current_thread_block
	cmp qword ptr [rax + 32], 0
	je .Lbd606
	mov r14d, 1280
	xor ebx, ebx
	jmp .Lbd622
.Lbd606:
	mov rdi, rbx
	call allocate_fiber_record
	xor r14d, r14d
	test rax, rax
	je .Lbd636
	mov rbx, rax
	call get_current_thread_block
	mov qword ptr [rax + 32], rbx
.Lbd622:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.Lbd62e:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
.Lbd636:
	xor ebx, ebx
	jmp .Lbd62e
	.size convert_thread_to_fiber, . - convert_thread_to_fiber
.endif

// Turns the current fiber back into a plain thread.
.ifndef FROM_C_convert_fiber_to_thread
	.section .text.convert_fiber_to_thread,"ax",@progbits
	.globl convert_fiber_to_thread
	.type convert_fiber_to_thread,@function
convert_fiber_to_thread:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call get_current_thread_block
	mov r14, qword ptr [rax + 32]
	call get_current_thread_block
	test r14, r14
	je .Lbd672
	mov qword ptr [rax + 32], 0
	mov ebx, 1
	cmp qword ptr [r14 + 16], 0
	jne .Lbd67e
	mov rdi, r14
	call unlink_and_free_fiber
	jmp .Lbd67e
.Lbd672:
	mov dword ptr [rax + 7820], 1282
	xor ebx, ebx
.Lbd67e:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size convert_fiber_to_thread, . - convert_fiber_to_thread
.endif

// Saves the current fiber and switches execution to another one.
.ifndef FROM_C_switch_to_fiber
	.section .text.switch_to_fiber,"ax",@progbits
	.globl switch_to_fiber
	.type switch_to_fiber,@function
switch_to_fiber:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call get_current_thread_block
	mov r14, qword ptr [rax + 32]
	test r14, r14
	je .Lbd765
	cmp r14, rbx
	je .Lbd765
	lea rcx, [rip + windows_threads_long_3d82b0]
.Lbd6b4:
	mov rax, qword ptr [rcx]
	cmp rax, rbx
	je .Lbd6c8
	lea rcx, [rax + 1080]
	test rax, rax
	jne .Lbd6b4
.Lbd6c8:
	test rax, rax
	je .Lbd756
	cmp qword ptr [rbx + 8], 0
	je .Lbd756
	xor r15d, r15d
	call get_current_thread_block
	lea rcx, [rip + windows_threads_data_3d7ab0]
.Lbd6e7:
	cmp byte ptr [rcx + 2*r15 + 1], 0
	je .Lbd712
	mov rdx, qword ptr [rax + r15 + 6792]
	mov qword ptr [r14 + r15 + 56], rdx
	mov rdx, qword ptr [rbx + r15 + 56]
	mov qword ptr [rax + r15 + 6792], rdx
	mov qword ptr [rbx + r15 + 56], 0
.Lbd712:
	add r15, 8
	cmp r15, 1024
	jne .Lbd6e7
	movups xmm0, xmmword ptr [rax + 8]
	movups xmmword ptr [r14 + 40], xmm0
	movups xmm0, xmmword ptr [rbx + 40]
	movups xmmword ptr [rax + 8], xmm0
	mov qword ptr [rax + 32], rbx
	mov rsi, qword ptr [rbx + 8]
	mov qword ptr [rbx + 8], 0
	add r14, 8
	mov rdi, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp store_stack_frame_pointer
.Lbd756:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Lbd765:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size switch_to_fiber, . - switch_to_fiber
.endif

// Deletes a fiber after checking it is in the list and running its storage callbacks.
.ifndef FROM_C_delete_fiber
	.section .text.delete_fiber,"ax",@progbits
	.globl delete_fiber
	.type delete_fiber,@function
delete_fiber:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	lea rax, [rip + windows_threads_long_3d82b0]
.Lbd781:
	mov r14, qword ptr [rax]
	cmp r14, rbx
	je .Lbd795
	lea rax, [r14 + 1080]
	test r14, r14
	jne .Lbd781
.Lbd795:
	call get_current_thread_block
	test r14, r14
	je .Lbd7ba
	cmp qword ptr [rax + 32], rbx
	je .Lbd7c9
	lea rdi, [rbx + 56]
	call run_fiber_storage_callbacks
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp unlink_and_free_fiber
.Lbd7ba:
	mov dword ptr [rax + 7820], 87
	pop rbx
	pop r14
	pop rbp
	ret
.Lbd7c9:
	mov edi, 1
	call inside_69860
	.globl inside_bd7d3
inside_bd7d3:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + windows_threads_data_3d7ab0]
	xor eax, eax
.Lbd7e0:
	cmp byte ptr [rcx], 0
	je .Lbd80a
	inc rax
	add rcx, 16
	cmp rax, 128
	jne .Lbd7e0
	call get_current_thread_block
	mov dword ptr [rax + 7820], 259
	mov eax, 4294967295
	jmp .Lbd813
.Lbd80a:
	mov word ptr [rcx], 257
	mov qword ptr [rcx + 8], rdi
.Lbd813:
	pop rbp
	ret
	.size delete_fiber, . - delete_fiber
.endif

// Frees a fiber-local storage index and calls its callback on stored values.
.ifndef FROM_C_free_fiber_local_slot
	.section .text.free_fiber_local_slot,"ax",@progbits
	.globl free_fiber_local_slot
	.type free_fiber_local_slot,@function
free_fiber_local_slot:
	push rbp
	mov rbp, rsp
	mov esi, 1
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_bd824
inside_bd824:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	cmp edi, 127
	ja .Lbd92f
	mov ebx, edi
	mov r14d, edi
	mov r12, r14
	shl r12, 4
	lea r15, [rip + windows_threads_data_3d7ab0]
	cmp byte ptr [r12 + r15], 0
	je .Lbd92f
	cmp byte ptr [r12 + r15 + 1], sil
	jne .Lbd92f
	test sil, sil
	je .Lbd907
	lea rax, [r12 + r15]
	inc rax
	mov qword ptr [rbp - 48], rax
	call get_current_thread_block
	mov rcx, qword ptr [rax + 8*r14 + 6792]
	mov qword ptr [rax + 8*r14 + 6792], 0
	test rcx, rcx
	je .Lbd8ae
	mov rax, qword ptr [rbp - 48]
	cmp byte ptr [rax], 0
	je .Lbd8ae
	mov rax, qword ptr [r12 + r15 + 8]
	test rax, rax
	je .Lbd8ae
	call rax
.Lbd8ae:
	mov r13, qword ptr [rip + windows_threads_long_3d82b0]
	test r13, r13
	je .Lbd907
	lea rax, [r12 + r15]
	add rax, 8
	mov qword ptr [rbp - 56], rax
.Lbd8c6:
	call get_current_thread_block
	cmp r13, qword ptr [rax + 32]
	je .Lbd8fb
	mov rcx, qword ptr [r13 + 8*r14 + 56]
	mov qword ptr [r13 + 8*r14 + 56], 0
	test rcx, rcx
	je .Lbd8fb
	mov rax, qword ptr [rbp - 48]
	cmp byte ptr [rax], 0
	je .Lbd8fb
	mov rax, qword ptr [rbp - 56]
	mov rax, qword ptr [rax]
	test rax, rax
	je .Lbd8fb
	call rax
.Lbd8fb:
	mov r13, qword ptr [r13 + 1080]
	test r13, r13
	jne .Lbd8c6
.Lbd907:
	add r15, r12
	mov edi, ebx
	call clear_thread_local_slot
	mov rax, qword ptr [rip + windows_threads_long_3d82b0]
.Lbd918:
	test rax, rax
	je .Lbd94f
	mov qword ptr [rax + 8*r14 + 56], 0
	mov rax, qword ptr [rax + 1080]
	jmp .Lbd918
.Lbd92f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lbd940:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbd94f:
	mov word ptr [r15], 0
	mov qword ptr [r15 + 8], 0
	mov eax, 1
	jmp .Lbd940
	.size free_fiber_local_slot, . - free_fiber_local_slot
.endif

// Stores a value in a fiber-local slot below index 128.
.ifndef FROM_C_set_fiber_local_value
	.section .text.set_fiber_local_value,"ax",@progbits
	.globl set_fiber_local_value
	.type set_fiber_local_value,@function
set_fiber_local_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14d, edi
	call get_current_thread_block
	cmp r14d, 128
	jb .Lbd98d
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	jmp .Lbd99d
.Lbd98d:
	mov ecx, r14d
	mov qword ptr [rax + 8*rcx + 6792], rbx
	mov eax, 1
.Lbd99d:
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_fiber_local_value, . - set_fiber_local_value
.endif

// Reads the value of a fiber-local slot below index 128.
.ifndef FROM_C_get_fiber_local_value
	.section .text.get_fiber_local_value,"ax",@progbits
	.globl get_fiber_local_value
	.type get_fiber_local_value,@function
get_fiber_local_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_current_thread_block
	cmp ebx, 128
	jb .Lbd9c5
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	jmp .Lbd9de
.Lbd9c5:
	mov dword ptr [rax + 7820], 0
	call get_current_thread_block
	mov ecx, ebx
	mov rax, qword ptr [rax + 8*rcx + 6792]
.Lbd9de:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_fiber_local_value, . - get_fiber_local_value
.endif

// Takes the first free fiber-local index of 128 and records its callback.
.ifndef FROM_C_allocate_fiber_local_slot
	.section .text.allocate_fiber_local_slot,"ax",@progbits
	.globl allocate_fiber_local_slot
	.type allocate_fiber_local_slot,@function
allocate_fiber_local_slot:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + windows_threads_data_3d7ab0]
	xor eax, eax
.Lbd9f2:
	cmp byte ptr [rcx], 0
	je .Lbda1c
	inc rax
	add rcx, 16
	cmp rax, 128
	jne .Lbd9f2
	call get_current_thread_block
	mov dword ptr [rax + 7820], 259
	mov eax, 4294967295
	jmp .Lbda29
.Lbda1c:
	mov word ptr [rcx], 1
	mov qword ptr [rcx + 8], 0
.Lbda29:
	pop rbp
	ret
	.size allocate_fiber_local_slot, . - allocate_fiber_local_slot
.endif

// Jumps on to the routine that frees a fiber-local slot.
.ifndef FROM_C_free_fiber_local_slot_thunk
	.section .text.free_fiber_local_slot_thunk,"ax",@progbits
	.globl free_fiber_local_slot_thunk
	.type free_fiber_local_slot_thunk,@function
free_fiber_local_slot_thunk:
	push rbp
	mov rbp, rsp
	xor esi, esi
	pop rbp
	jmp inside_bd824
	.size free_fiber_local_slot_thunk, . - free_fiber_local_slot_thunk
.endif

// Returns the low and high limits of the current fiber or thread stack.
.ifndef FROM_C_get_current_thread_stack_limits
	.section .text.get_current_thread_stack_limits,"ax",@progbits
	.globl get_current_thread_stack_limits
	.type get_current_thread_stack_limits,@function
get_current_thread_stack_limits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	call get_current_thread_block
	mov rax, qword ptr [rax + 32]
	test rax, rax
	je .Lbda77
	mov rcx, qword ptr [rax + 16]
	test rcx, rcx
	je .Lbda77
	lea rdx, [rbp - 25]
	sub rdx, rcx
	jb .Lbda77
	cmp rdx, qword ptr [rax + 24]
	jge .Lbda77
	mov r15, qword ptr [rax + 40]
	mov rax, qword ptr [rax + 48]
	jmp .Lbda9f
.Lbda77:
	lea r15, [rbp - 25]
	mov rdi, r15
	call find_mod_stack_top
	and r15, -65536
	add r15, 65536
	test rax, rax
	cmovne r15, rax
	lea rax, [r15 - 524288]
.Lbda9f:
	test r14, r14
	je .Lbdaa7
	mov qword ptr [r14], rax
.Lbdaa7:
	test rbx, rbx
	je .Lbdaaf
	mov qword ptr [rbx], r15
.Lbdaaf:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_current_thread_stack_limits, . - get_current_thread_stack_limits
.endif

// Handles NtQueryInformationThread for two information classes.
.ifndef FROM_C_query_information_thread_native
	.section .text.query_information_thread_native,"ax",@progbits
	.globl query_information_thread_native
	.type query_information_thread_native,@function
query_information_thread_native:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, r8
	mov r12d, ecx
	mov r14, rdx
	mov r15d, esi
	call get_thread_from_handle
	test rax, rax
	je .Ld3305
	cmp byte ptr [rax + 7837], 0
	je .Ld330f
	mov ecx, dword ptr [rax + 7824]
	jmp .Ld3314
.Ld3305:
	mov eax, 3221225480
	jmp .Ld339f
.Ld330f:
	mov ecx, 259
.Ld3314:
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 88], rax
	mov ecx, 1
	mov qword ptr [rbp - 80], rcx
	mov edx, dword ptr [rax + 7816]
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 64], rcx
	movabs rcx, 34359738376
	mov qword ptr [rbp - 56], rcx
	mov rax, qword ptr [rax + 7864]
	mov qword ptr [rbp - 48], rax
	xor eax, eax
	cmp r15d, 9
	sete al
	shl eax, 3
	test r15d, r15d
	mov r13d, 48
	cmovne r13d, eax
	test r13d, r13d
	je .Ld339a
	mov eax, 3221225476
	cmp r13d, r12d
	ja .Ld339f
	test r15d, r15d
	lea rax, [rbp - 96]
	lea rsi, [rbp - 48]
	cmove rsi, rax
	mov edx, r13d
	mov rdi, r14
	call memcpy_import
	xor eax, eax
	test rbx, rbx
	je .Ld339f
	mov dword ptr [rbx], r13d
	jmp .Ld339f
.Ld339a:
	mov eax, 3221225475
.Ld339f:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size query_information_thread_native, . - query_information_thread_native
.endif

// Returns the table of exported timer and thread pool functions.
.ifndef FROM_C_get_thread_pool_export_table
	.section .text.get_thread_pool_export_table,"ax",@progbits
	.globl get_thread_pool_export_table
	.type get_thread_pool_export_table,@function
get_thread_pool_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_threads_pointer_1f5fe0]
	pop rbp
	ret
	lea rax, [rip + create_pool_job]
	jmp inside_434d7
	lea rax, [rip + queue_pool_job]
	jmp inside_434d7
	lea rax, [rip + disarm_timer_if_listed]
	jmp inside_434d7
	lea rax, [rip + wait_for_pool_callbacks]
	jmp inside_434d7
	lea rax, [rip + submit_pool_callback]
	jmp inside_434d7
	lea rax, [rip + set_pool_timer]
	jmp inside_434d7
	lea rax, [rip + inside_da7a6]
	jmp inside_434d7
	lea rax, [rip + is_pool_timer_set]
	jmp inside_434d7
	lea rax, [rip + set_pool_wait]
	jmp inside_434d7
	lea rax, [rip + inside_da8c7]
	jmp inside_434d7
	lea rax, [rip + callback_may_run_long]
	jmp inside_434d7
	lea rax, [rip + disassociate_callback_if_needed]
	jmp inside_434d7
	lea rax, [rip + leave_section_on_callback_return]
	jmp inside_434d7
	lea rax, [rip + release_semaphore_on_callback_return]
	jmp inside_434d7
	lea rax, [rip + release_mutex_on_callback_return]
	jmp inside_434d7
	lea rax, [rip + set_event_on_callback_return]
	jmp inside_434d7
	lea rax, [rip + free_library_on_callback_return]
	jmp inside_434d7
	lea rax, [rip + create_thread_pool_object]
	jmp inside_434d7
	lea rax, [rip + close_cleanup_group_members]
	jmp inside_434d7
	lea rax, [rip + close_thread_pool_object]
	jmp inside_434d7
	lea rax, [rip + get_default_pool_handle]
	jmp inside_434d7
	lea rax, [rip + skip_pool_setting]
	jmp inside_434d7
	lea rax, [rip + return_true_pool_stub]
	jmp inside_434d7
	lea rax, [rip + queue_user_work_item]
	jmp inside_434d7
	lea rax, [rip + create_queue_timer]
	jmp inside_434d7
	lea rax, [rip + delete_queue_timer]
	jmp inside_434d7
	lea rax, [rip + inside_dabf6]
	jmp inside_434d7
	.size get_thread_pool_export_table, . - get_thread_pool_export_table
.endif

// Table entry that forwards CreateTimerQueueTimer to the common trampoline.
.ifndef FROM_C_CreateTimerQueueTimer
	.section .text.CreateTimerQueueTimer,"ax",@progbits
	.globl CreateTimerQueueTimer
	.type CreateTimerQueueTimer,@function
CreateTimerQueueTimer:
	lea rax, [rip + register_wait_for_object]
	jmp call_function_with_windows_args
	lea rax, [rip + change_queue_timer]
	jmp inside_434d7
	lea rax, [rip + unregister_wait_thunk]
	jmp inside_434d7
	lea rax, [rip + delete_timer_queue]
	jmp inside_434d7
	lea rax, [rip + inside_dae2b]
	jmp inside_434d7
	.size CreateTimerQueueTimer, . - CreateTimerQueueTimer
.endif

// Allocates a thread pool job with callback, context and environment.
.ifndef FROM_C_create_pool_job
	.section .text.create_pool_job,"ax",@progbits
	.globl create_pool_job
	.type create_pool_job,@function
create_pool_job:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_d9f46
inside_d9f46:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .Ld9fab
	mov r15d, ecx
	mov r14, rdx
	mov r12, rsi
	mov r13, rdi
	mov edi, 1
	mov esi, 112
	call calloc
	test rax, rax
	je .Ld9fb2
	mov rbx, rax
	mov qword ptr [rax], r13
	mov qword ptr [rax + 8], r12
	mov dword ptr [rax + 16], r15d
	cmp dword ptr [rip + long_203d40], 0
	je .Ld9fc6
	mov r15, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor ecx, ecx
	cmp r15, rax
	jne .Ld9fc8
	mov ecx, dword ptr [rip + long_203d40]
	jmp .Ld9fc8
.Ld9fab:
	mov ebx, 87
	jmp .Ld9fb7
.Ld9fb2:
	mov ebx, 8
.Ld9fb7:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor ebx, ebx
	jmp .Ld9ff7
.Ld9fc6:
	xor ecx, ecx
.Ld9fc8:
	mov dword ptr [rbx + 32], ecx
	test r14, r14
	je .Ld9ff7
	mov rax, qword ptr [r14 + 48]
	mov qword ptr [rbx + 72], rax
	mov rax, qword ptr [r14 + 24]
	mov qword ptr [rbx + 64], rax
	mov rax, qword ptr [r14 + 16]
	test rax, rax
	je .Ld9ff7
	mov qword ptr [rbx + 40], rax
	mov rcx, qword ptr [rax]
	mov qword ptr [rbx + 48], rcx
	mov qword ptr [rax], rbx
.Ld9ff7:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_pool_job, . - create_pool_job
.endif

// Appends a job to the work queue and makes sure a worker runs it.
.ifndef FROM_C_queue_pool_job
	.section .text.queue_pool_job,"ax",@progbits
	.globl queue_pool_job
	.type queue_pool_job,@function
queue_pool_job:
	push rbp
	mov rbp, rsp
	xor esi, esi
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_da015
inside_da015:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r14, rdi
	mov edi, 24
	call malloc
	test rax, rax
	je .Lda062
	mov r15, rax
	mov qword ptr [rax], 0
	mov qword ptr [rax + 8], r14
	mov dword ptr [rax + 16], ebx
	mov rax, qword ptr [rip + windows_threads_pointer_1f6280]
	mov qword ptr [rax], r15
	mov qword ptr [rip + windows_threads_pointer_1f6280], r15
	inc dword ptr [r14 + 24]
	call start_pool_worker
	test al, al
	je .Lda06d
.Lda062:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lda06d:
	mov qword ptr [rip + windows_threads_long_3e1b38], 0
	lea rax, [rip + windows_threads_long_3e1b38]
	mov qword ptr [rip + windows_threads_pointer_1f6280], rax
	mov rdi, r15
	call free
	mov rdi, r14
	mov esi, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x68,0x00,0x00,0x00
	.size queue_pool_job, . - queue_pool_job
.endif

// Starts another worker thread for jobs when needed.
.ifndef FROM_C_start_pool_worker
	.section .text.start_pool_worker,"ax",@progbits
	.globl start_pool_worker
	.type start_pool_worker,@function
start_pool_worker:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rip + windows_threads_long_3e1b38]
	mov bl, 1
	or rax, qword ptr [rip + windows_threads_long_3e1b40]
	je .Lda101
	mov eax, dword ptr [rip + windows_threads_int_3e1b48]
	cmp eax, 8
	je .Lda101
	cmp eax, dword ptr [rip + windows_threads_int_3e1b4c]
	jg .Lda101
	inc eax
	mov dword ptr [rip + windows_threads_int_3e1b48], eax
	lea rdi, [rip + run_pool_worker_thread]
	xor esi, esi
	xor edx, edx
	call create_mod_thread
	test rax, rax
	jne .Lda101
	lea rdi, [rip + aCouldNotCreate_1]
	xor eax, eax
	call write_log_line_cc1cc
	dec dword ptr [rip + windows_threads_int_3e1b48]
	setne bl
.Lda101:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size start_pool_worker, . - start_pool_worker
.endif

// Runs one job's callback and then its requested completion actions.
.ifndef FROM_C_run_pool_job
	.section .text.run_pool_job,"ax",@progbits
	.globl run_pool_job
	.type run_pool_job,@function
run_pool_job:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 56], xmm0
	movups xmmword ptr [rbp - 72], xmm0
	movups xmmword ptr [rbp - 88], xmm0
	mov qword ptr [rbp - 40], 0
	mov qword ptr [rbp - 96], rdi
	movq xmm0, qword ptr [rdi + 24]
	paddd xmm0, xmmword ptr [rip + windows_threads_block_16c300]
	mov r14d, esi
	movq qword ptr [rdi + 24], xmm0
	cmp dword ptr [rip + long_203d40], 0
	je .Lda172
	mov r15, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor r12d, r12d
	cmp r15, rax
	jne .Lda175
	mov r12d, dword ptr [rip + long_203d40]
	jmp .Lda175
.Lda172:
	xor r12d, r12d
.Lda175:
	mov r15d, dword ptr [rbx + 32]
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .Lda1bc
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .Lda1bc
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.Lda1bc:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], r15d
	test r15d, r15d
	je .Lda1dd
	mov dword ptr [rip + data_203d44], r15d
.Lda1dd:
	cmp dword ptr [rbx + 16], 0
	mov rax, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 8]
	mov r9d, r14d
	je .Lda1f7
	mov rcx, rdx
	mov rdx, r9
	call rax
	jmp .Lda200
.Lda1f7:
	lea rcx, [rbp - 96]
	mov r8, rbx
	call rax
.Lda200:
	mov rax, qword ptr [rbx + 72]
	test rax, rax
	je .Lda213
	mov rdx, qword ptr [rbx + 8]
	lea rcx, [rbp - 96]
	call rax
.Lda213:
	mov r14, qword ptr [rbp - 56]
	test r14, r14
	je .Lda22d
	lea rdi, [rip + aLeavecriticals]
	call find_builtin_windows_function
	mov rcx, r14
	call rax
.Lda22d:
	mov r14, qword ptr [rbp - 64]
	test r14, r14
	je .Lda247
	lea rdi, [rip + aReleasemutex]
	call find_builtin_windows_function
	mov rcx, r14
	call rax
.Lda247:
	mov r14, qword ptr [rbp - 72]
	test r14, r14
	je .Lda26b
	mov r15d, dword ptr [rbp - 40]
	lea rdi, [rip + aReleasesemapho]
	call find_builtin_windows_function
	mov rcx, r14
	mov edx, r15d
	xor r8d, r8d
	call rax
.Lda26b:
	mov r14, qword ptr [rbp - 80]
	test r14, r14
	je .Lda285
	lea rdi, [rip + aSetevent]
	call find_builtin_windows_function
	mov rcx, r14
	call rax
.Lda285:
	mov r14, qword ptr [rbp - 48]
	test r14, r14
	je .Lda29f
	lea rdi, [rip + aFreelibrary]
	call find_builtin_windows_function
	mov rcx, r14
	call rax
.Lda29f:
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .Lda2e2
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .Lda2e2
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.Lda2e2:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], r12d
	test r12d, r12d
	je .Lda303
	mov dword ptr [rip + data_203d44], r12d
.Lda303:
	cmp byte ptr [rbp - 88], 0
	jne .Lda30c
	dec dword ptr [rbx + 28]
.Lda30c:
	mov rdi, rbx
	call finish_deleted_timer
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size run_pool_job, . - run_pool_job
.endif

// Worker loop that takes jobs from the queue until idle.
.ifndef FROM_C_run_pool_worker_thread
	.section .text.run_pool_worker_thread,"ax",@progbits
	.globl run_pool_worker_thread
	.type run_pool_worker_thread,@function
run_pool_worker_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	xor r12d, r12d
	cmp r12, qword ptr [rip + windows_threads_long_3e1b40]
	mov edx, 0
	sbb edx, edx
	or edx, 10000
	lea rdi, [rip + service_timers_if_idle]
	xor esi, esi
	call wait_until_condition_true
	test al, al
	jne .Lda3b0
	cmp qword ptr [rip + windows_threads_long_3e1b40], 0
	je .Lda435
.Lda3b0:
	lea r13, [rip + windows_threads_long_3e1b38]
	lea rbx, [rip + service_timers_if_idle]
.Lda3be:
	mov rdi, qword ptr [rip + windows_threads_long_3e1b38]
	test rdi, rdi
	je .Lda435
	mov rax, qword ptr [rdi]
	mov qword ptr [rip + windows_threads_long_3e1b38], rax
	test rax, rax
	jne .Lda3e0
	mov qword ptr [rip + windows_threads_pointer_1f6280], r13
.Lda3e0:
	mov r14, qword ptr [rdi + 8]
	mov r15d, dword ptr [rdi + 16]
	call free
	inc dword ptr [rip + windows_threads_int_3e1b4c]
	call start_pool_worker
	mov rdi, r14
	mov esi, r15d
	call run_pool_job
	dec dword ptr [rip + windows_threads_int_3e1b4c]
	cmp r12, qword ptr [rip + windows_threads_long_3e1b40]
	mov edx, 0
	sbb edx, edx
	or edx, 10000
	mov rdi, rbx
	xor esi, esi
	call wait_until_condition_true
	test al, al
	jne .Lda3be
	cmp qword ptr [rip + windows_threads_long_3e1b40], 0
	jne .Lda3be
.Lda435:
	dec dword ptr [rip + windows_threads_int_3e1b48]
	xor eax, eax
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size run_pool_worker_thread, . - run_pool_worker_thread
.endif

// Checks timers and waits unless that is already in progress.
.ifndef FROM_C_service_timers_if_idle
	.section .text.service_timers_if_idle,"ax",@progbits
	.globl service_timers_if_idle
	.type service_timers_if_idle,@function
service_timers_if_idle:
	cmp byte ptr [rip + windows_threads_byte_3e1b50], 0
	jne inside_da5eb
	.size service_timers_if_idle, . - service_timers_if_idle
.endif

// Queues jobs of timers that are due or whose waited object is signaled.
.ifndef FROM_C_check_due_timers
	.section .text.check_due_timers,"ax",@progbits
	.globl check_due_timers
	.type check_due_timers,@function
check_due_timers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov byte ptr [rip + windows_threads_byte_3e1b50], 1
	mov r12, qword ptr [rip + windows_threads_long_3e1b40]
	test r12, r12
	je .Lda5d6
	xor r13d, r13d
	lea rbx, [rip + aWaitforsingleo]
.Lda4d2:
	mov r14, r12
	mov r12, qword ptr [r12 + 56]
	mov r15, qword ptr [r14 + 96]
	test r15, r15
	je .Lda508
	mov rdi, rbx
	call find_builtin_windows_function
	mov rcx, r15
	xor edx, edx
	call rax
	test eax, eax
	je .Lda51f
	cmp qword ptr [r14 + 96], 0
	je .Lda508
	cmp byte ptr [r14 + 88], 0
	je .Lda5cd
.Lda508:
	mov r15d, dword ptr [r14 + 80]
	call get_mod_tick_count
	cmp eax, r15d
	js .Lda5cd
	xor r15d, r15d
	jmp .Lda522
.Lda51f:
	mov r15b, 1
.Lda522:
	call get_mod_tick_count
	cmp byte ptr [r14 + 22], 0
	je .Lda569
.Lda52e:
	mov rax, qword ptr [rip + windows_threads_long_3e1b40]
	test rax, rax
	je .Lda562
	lea rcx, [rip + windows_threads_long_3e1b40]
	cmp rax, r14
	je .Lda55b
.Lda546:
	mov rcx, rax
	mov rax, qword ptr [rax + 56]
	test rax, rax
	je .Lda562
	cmp rax, r14
	jne .Lda546
	add rcx, 56
.Lda55b:
	mov rax, qword ptr [r14 + 56]
	mov qword ptr [rcx], rax
.Lda562:
	mov byte ptr [r14 + 21], 0
	jmp .Lda598
.Lda569:
	cmp qword ptr [r14 + 96], 0
	je .Lda57b
	call get_mod_tick_count
	add eax, dword ptr [r14 + 84]
	jmp .Lda594
.Lda57b:
	mov ecx, dword ptr [r14 + 84]
	test ecx, ecx
	je .Lda52e
	mov esi, dword ptr [r14 + 80]
	sub eax, esi
	xor edx, edx
	div ecx
	inc eax
	imul eax, ecx
	add eax, esi
.Lda594:
	mov dword ptr [r14 + 80], eax
.Lda598:
	cmp dword ptr [r14 + 16], 2
	jne .Lda5a9
	xor r15b, 1
	movzx esi, r15b
	jmp .Lda5be
.Lda5a9:
	cmp qword ptr [r14 + 96], 0
	mov esi, 258
	cmove esi, r13d
	test r15b, r15b
	cmovne esi, r13d
.Lda5be:
	cmp dword ptr [r14 + 24], 0
	jne .Lda5cd
	mov rdi, r14
	call inside_da015
.Lda5cd:
	test r12, r12
	jne .Lda4d2
.Lda5d6:
	mov byte ptr [rip + windows_threads_byte_3e1b50], 0
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_da5eb
inside_da5eb:
	cmp qword ptr [rip + windows_threads_long_3e1b38], 0
	setne al
	ret
	.size check_due_timers, . - check_due_timers
.endif

// Unlinks a finished deleted job and signals its completion event.
.ifndef FROM_C_finish_deleted_timer
	.section .text.finish_deleted_timer,"ax",@progbits
	.globl finish_deleted_timer
	.type finish_deleted_timer,@function
finish_deleted_timer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	cmp byte ptr [rdi + 20], 0
	je .Lda617
	mov rbx, rdi
	cmp dword ptr [rdi + 24], 0
	jne .Lda617
	cmp dword ptr [rbx + 28], 0
	je .Lda620
.Lda617:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.Lda620:
	mov rax, qword ptr [rbx + 40]
	test rax, rax
	je .Lda65a
	mov rcx, qword ptr [rax]
	test rcx, rcx
	je .Lda652
	cmp rcx, rbx
	je .Lda64b
.Lda636:
	mov rax, rcx
	mov rcx, qword ptr [rcx + 48]
	test rcx, rcx
	je .Lda652
	cmp rcx, rbx
	jne .Lda636
	add rax, 48
.Lda64b:
	mov rcx, qword ptr [rbx + 48]
	mov qword ptr [rax], rcx
.Lda652:
	mov qword ptr [rbx + 40], 0
.Lda65a:
	mov r14, qword ptr [rbx + 104]
	test r14, r14
	je .Lda674
	lea rdi, [rip + aSetevent]
	call find_builtin_windows_function
	mov rcx, r14
	call rax
.Lda674:
	mov rdi, rbx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	jmp free
	.size finish_deleted_timer, . - finish_deleted_timer
.endif

// Tells whether a job has no queued or running callbacks.
.ifndef FROM_C_is_pool_job_idle
	.section .text.is_pool_job_idle,"ax",@progbits
	.globl is_pool_job_idle
	.type is_pool_job_idle,@function
is_pool_job_idle:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rdi + 24], 0
	je .Lda692
	xor eax, eax
	jmp .Lda699
.Lda692:
	cmp dword ptr [rdi + 28], 0
	sete al
.Lda699:
	pop rbp
	ret
	.size is_pool_job_idle, . - is_pool_job_idle
.endif

// Removes a job from the timer list when the list is not empty.
.ifndef FROM_C_disarm_timer_if_listed
	.section .text.disarm_timer_if_listed,"ax",@progbits
	.globl disarm_timer_if_listed
	.type disarm_timer_if_listed,@function
disarm_timer_if_listed:
	mov rcx, qword ptr [rip + windows_threads_long_3e1b40]
	test rcx, rcx
	.byte 0x74,0x2f
	.size disarm_timer_if_listed, . - disarm_timer_if_listed
.endif

// Takes a job out of the timer list.
.ifndef FROM_C_unlink_timer
	.section .text.unlink_timer,"ax",@progbits
	.globl unlink_timer
	.type unlink_timer,@function
unlink_timer:
	push rbp
	mov rbp, rsp
	cmp rcx, rdi
	je .Lda6c7
.Lda6b0:
	mov rax, rcx
	mov rcx, qword ptr [rcx + 56]
	test rcx, rcx
	je .Lda6d5
	cmp rcx, rdi
	jne .Lda6b0
	add rax, 56
	jmp .Lda6ce
.Lda6c7:
	lea rax, [rip + windows_threads_long_3e1b40]
.Lda6ce:
	mov rcx, qword ptr [rdi + 56]
	mov qword ptr [rax], rcx
.Lda6d5:
	pop rbp
	.globl inside_da6d6
inside_da6d6:
	mov word ptr [rdi + 20], 1
	jmp finish_deleted_timer
	.size unlink_timer, . - unlink_timer
.endif

// Waits for a job's callbacks, optionally cancelling pending ones.
.ifndef FROM_C_wait_for_pool_callbacks
	.section .text.wait_for_pool_callbacks,"ax",@progbits
	.globl wait_for_pool_callbacks
	.type wait_for_pool_callbacks,@function
wait_for_pool_callbacks:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	test esi, esi
	je .Lda6f6
	mov rdi, rbx
	call cancel_queued_jobs
.Lda6f6:
	lea rdi, [rip + is_pool_job_idle]
	mov rsi, rbx
	mov edx, 4294967295
	add rsp, 8
	pop rbx
	pop rbp
	jmp wait_until_condition_true
	.size wait_for_pool_callbacks, . - wait_for_pool_callbacks
.endif

// Removes all queued entries of a job.
.ifndef FROM_C_cancel_queued_jobs
	.section .text.cancel_queued_jobs,"ax",@progbits
	.globl cancel_queued_jobs
	.type cancel_queued_jobs,@function
cancel_queued_jobs:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, qword ptr [rip + windows_threads_long_3e1b38]
	test rdi, rdi
	je .Lda74e
	lea r14, [rip + windows_threads_long_3e1b38]
.Lda72d:
	cmp qword ptr [rdi + 8], rbx
	je .Lda738
	mov r14, rdi
	jmp .Lda746
.Lda738:
	mov rax, qword ptr [rdi]
	mov qword ptr [r14], rax
	dec dword ptr [rbx + 24]
	call free
.Lda746:
	mov rdi, qword ptr [r14]
	test rdi, rdi
	jne .Lda72d
.Lda74e:
	lea rax, [rip + windows_threads_long_3e1b38]
.Lda755:
	mov rcx, rax
	mov rax, qword ptr [rax]
	test rax, rax
	jne .Lda755
	mov qword ptr [rip + windows_threads_pointer_1f6280], rcx
	pop rbx
	pop r14
	pop rbp
	ret
	.size cancel_queued_jobs, . - cancel_queued_jobs
.endif

// Creates a one-time job for a callback and queues it.
.ifndef FROM_C_submit_pool_callback
	.section .text.submit_pool_callback,"ax",@progbits
	.globl submit_pool_callback
	.type submit_pool_callback,@function
submit_pool_callback:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	xor ecx, ecx
	call inside_d9f46
	test rax, rax
	je .Lda793
	mov byte ptr [rax + 20], 1
	mov rdi, rax
	xor esi, esi
	call inside_da015
	mov ebx, 1
.Lda793:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size submit_pool_callback, . - submit_pool_callback
.endif

// Arms or disarms a thread pool timer with due time and period.
.ifndef FROM_C_set_pool_timer
	.section .text.set_pool_timer,"ax",@progbits
	.globl set_pool_timer
	.type set_pool_timer,@function
set_pool_timer:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_da7a6
inside_da7a6:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	movzx ebx, byte ptr [rdi + 21]
	test rsi, rsi
	je .Lda7f4
	mov r15d, edx
	mov rdi, rsi
	call convert_due_time_to_tick
	mov dword ptr [r14 + 80], eax
	mov dword ptr [r14 + 84], r15d
	cmp byte ptr [r14 + 21], 0
	jne .Lda7ed
	mov rax, qword ptr [rip + windows_threads_long_3e1b40]
	mov qword ptr [r14 + 56], rax
	mov qword ptr [rip + windows_threads_long_3e1b40], r14
	mov byte ptr [r14 + 21], 1
.Lda7ed:
	call start_pool_worker
	jmp .Lda837
.Lda7f4:
	mov rdi, r14
	call cancel_queued_jobs
	mov rcx, qword ptr [rip + windows_threads_long_3e1b40]
	test rcx, rcx
	je .Lda832
	cmp rcx, r14
	je .Lda824
.Lda80d:
	mov rax, rcx
	mov rcx, qword ptr [rcx + 56]
	test rcx, rcx
	je .Lda832
	cmp rcx, r14
	jne .Lda80d
	add rax, 56
	jmp .Lda82b
.Lda824:
	lea rax, [rip + windows_threads_long_3e1b40]
.Lda82b:
	mov rcx, qword ptr [r14 + 56]
	mov qword ptr [rax], rcx
.Lda832:
	mov byte ptr [r14 + 21], 0
.Lda837:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_pool_timer, . - set_pool_timer
.endif

// Turns a relative or absolute file time into a tick deadline.
.ifndef FROM_C_convert_due_time_to_tick
	.section .text.convert_due_time_to_tick,"ax",@progbits
	.globl convert_due_time_to_tick
	.type convert_due_time_to_tick,@function
convert_due_time_to_tick:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rbx, qword ptr [rdi]
	test rbx, rbx
	jle .Lda877
	mov r14, rdi
	lea rdi, [rip + aGetsystemtimea]
	call find_builtin_windows_function
	lea rsi, [rbp - 24]
	mov rcx, rsi
	call rax
	mov rbx, qword ptr [r14]
	sub rbx, qword ptr [rsi]
	jmp .Lda87a
.Lda877:
	neg rbx
.Lda87a:
	call get_mod_tick_count
	mov ecx, eax
	test rbx, rbx
	jle .Lda8a6
	add rbx, 9999
	movabs rdx, 3777893186295716171
	mov rax, rbx
	mul rdx
	mov rax, rdx
	shr rax, 11
	jmp .Lda8a8
.Lda8a6:
	xor eax, eax
.Lda8a8:
	add eax, ecx
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size convert_due_time_to_tick, . - convert_due_time_to_tick
.endif

// Tells whether a timer is armed.
.ifndef FROM_C_is_pool_timer_set
	.section .text.is_pool_timer_set,"ax",@progbits
	.globl is_pool_timer_set
	.type is_pool_timer_set,@function
is_pool_timer_set:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rdi + 21]
	pop rbp
	ret
	.size is_pool_timer_set, . - is_pool_timer_set
.endif

// Arms or disarms a wait on a handle with a timeout.
.ifndef FROM_C_set_pool_wait
	.section .text.set_pool_wait,"ax",@progbits
	.globl set_pool_wait
	.type set_pool_wait,@function
set_pool_wait:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_da8c7
inside_da8c7:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	mov al, byte ptr [rdi + 21]
	movzx ebx, al
	test rsi, rsi
	je .Lda921
	mov qword ptr [r14 + 96], rsi
	test rdx, rdx
	setne byte ptr [r14 + 88]
	mov byte ptr [r14 + 22], 1
	je .Lda8ff
	mov rdi, rdx
	call convert_due_time_to_tick
	mov dword ptr [r14 + 80], eax
	mov al, byte ptr [r14 + 21]
.Lda8ff:
	test al, al
	jne .Lda91a
	mov rax, qword ptr [rip + windows_threads_long_3e1b40]
	mov qword ptr [r14 + 56], rax
	mov qword ptr [rip + windows_threads_long_3e1b40], r14
	mov byte ptr [r14 + 21], 1
.Lda91a:
	call start_pool_worker
	jmp .Lda964
.Lda921:
	mov rdi, r14
	call cancel_queued_jobs
	mov rcx, qword ptr [rip + windows_threads_long_3e1b40]
	test rcx, rcx
	je .Lda95f
	cmp rcx, r14
	je .Lda951
.Lda93a:
	mov rax, rcx
	mov rcx, qword ptr [rcx + 56]
	test rcx, rcx
	je .Lda95f
	cmp rcx, r14
	jne .Lda93a
	add rax, 56
	jmp .Lda958
.Lda951:
	lea rax, [rip + windows_threads_long_3e1b40]
.Lda958:
	mov rcx, qword ptr [r14 + 56]
	mov qword ptr [rax], rcx
.Lda95f:
	mov byte ptr [r14 + 21], 0
.Lda964:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_pool_wait, . - set_pool_wait
.endif

// Tells whether more worker threads can be started.
.ifndef FROM_C_callback_may_run_long
	.section .text.callback_may_run_long,"ax",@progbits
	.globl callback_may_run_long
	.type callback_may_run_long,@function
callback_may_run_long:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp dword ptr [rip + windows_threads_int_3e1b48], 8
	setl al
	pop rbp
	ret
	.size callback_may_run_long, . - callback_may_run_long
.endif

// Detaches the current callback from its job once.
.ifndef FROM_C_disassociate_callback_if_needed
	.section .text.disassociate_callback_if_needed,"ax",@progbits
	.globl disassociate_callback_if_needed
	.type disassociate_callback_if_needed,@function
disassociate_callback_if_needed:
	cmp byte ptr [rdi + 8], 0
	.byte 0x74,0x01
	ret
	.size disassociate_callback_if_needed, . - disassociate_callback_if_needed
.endif

// Marks the instance detached and lowers the running count.
.ifndef FROM_C_detach_callback_from_job
	.section .text.detach_callback_from_job,"ax",@progbits
	.globl detach_callback_from_job
	.type detach_callback_from_job,@function
detach_callback_from_job:
	push rbp
	mov rbp, rsp
	mov byte ptr [rdi + 8], 1
	mov rax, qword ptr [rdi]
	dec dword ptr [rax + 28]
	pop rbp
	ret
	.size detach_callback_from_job, . - detach_callback_from_job
.endif

// Unsure: records a critical section to leave when the callback returns.
.ifndef FROM_C_leave_section_on_callback_return
	.section .text.leave_section_on_callback_return,"ax",@progbits
	.globl leave_section_on_callback_return
	.type leave_section_on_callback_return,@function
leave_section_on_callback_return:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi + 16], rsi
	pop rbp
	ret
	.size leave_section_on_callback_return, . - leave_section_on_callback_return
.endif

// Records a semaphore and count to release when the callback returns.
.ifndef FROM_C_release_semaphore_on_callback_return
	.section .text.release_semaphore_on_callback_return,"ax",@progbits
	.globl release_semaphore_on_callback_return
	.type release_semaphore_on_callback_return,@function
release_semaphore_on_callback_return:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi + 24], rsi
	mov dword ptr [rdi + 56], edx
	pop rbp
	ret
	.size release_semaphore_on_callback_return, . - release_semaphore_on_callback_return
.endif

// Unsure: records a mutex to release when the callback returns.
.ifndef FROM_C_release_mutex_on_callback_return
	.section .text.release_mutex_on_callback_return,"ax",@progbits
	.globl release_mutex_on_callback_return
	.type release_mutex_on_callback_return,@function
release_mutex_on_callback_return:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi + 32], rsi
	pop rbp
	ret
	.size release_mutex_on_callback_return, . - release_mutex_on_callback_return
.endif

// Unsure: records an event to set when the callback returns.
.ifndef FROM_C_set_event_on_callback_return
	.section .text.set_event_on_callback_return,"ax",@progbits
	.globl set_event_on_callback_return
	.type set_event_on_callback_return,@function
set_event_on_callback_return:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi + 40], rsi
	pop rbp
	ret
	.size set_event_on_callback_return, . - set_event_on_callback_return
.endif

// Unsure: records a library to free when the callback returns.
.ifndef FROM_C_free_library_on_callback_return
	.section .text.free_library_on_callback_return,"ax",@progbits
	.globl free_library_on_callback_return
	.type free_library_on_callback_return,@function
free_library_on_callback_return:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi + 48], rsi
	pop rbp
	ret
	.size free_library_on_callback_return, . - free_library_on_callback_return
.endif

// Allocates an 8-byte pool or cleanup group object.
.ifndef FROM_C_create_thread_pool_object
	.section .text.create_thread_pool_object,"ax",@progbits
	.globl create_thread_pool_object
	.type create_thread_pool_object,@function
create_thread_pool_object:
	push rbp
	mov rbp, rsp
	mov edi, 1
	mov esi, 8
	pop rbp
	jmp calloc
	.size create_thread_pool_object, . - create_thread_pool_object
.endif

// Cancels or waits for all jobs of a cleanup group.
.ifndef FROM_C_close_cleanup_group_members
	.section .text.close_cleanup_group_members,"ax",@progbits
	.globl close_cleanup_group_members
	.type close_cleanup_group_members,@function
close_cleanup_group_members:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, qword ptr [rdi]
	test r12, r12
	je .Ldaac4
	mov rbx, rdx
	mov r14d, esi
	mov r15, rdi
	lea r13, [rip + windows_threads_long_3e1b40]
.Ldaa0a:
	test r14d, r14d
	je .Ldaa2b
	cmp dword ptr [r12 + 24], 0
	je .Ldaa2b
	mov rax, qword ptr [r12 + 64]
	test rax, rax
	je .Ldaa2b
	mov rcx, qword ptr [r12 + 8]
	mov rdx, rbx
	call rax
.Ldaa2b:
	mov byte ptr [r12 + 20], 0
	mov rax, qword ptr [rip + windows_threads_long_3e1b40]
	test rax, rax
	je .Ldaa62
	mov rcx, r13
	cmp rax, r12
	je .Ldaa5a
.Ldaa45:
	mov rcx, rax
	mov rax, qword ptr [rax + 56]
	test rax, rax
	je .Ldaa62
	cmp rax, r12
	jne .Ldaa45
	add rcx, 56
.Ldaa5a:
	mov rax, qword ptr [r12 + 56]
	mov qword ptr [rcx], rax
.Ldaa62:
	mov byte ptr [r12 + 21], 0
	mov rdi, r12
	mov esi, r14d
	call wait_for_pool_callbacks
	mov rax, qword ptr [r12 + 40]
	test rax, rax
	je .Ldaab0
	mov rcx, qword ptr [rax]
	test rcx, rcx
	je .Ldaaa7
	cmp rcx, r12
	je .Ldaa9f
.Ldaa8a:
	mov rax, rcx
	mov rcx, qword ptr [rcx + 48]
	test rcx, rcx
	je .Ldaaa7
	cmp rcx, r12
	jne .Ldaa8a
	add rax, 48
.Ldaa9f:
	mov rcx, qword ptr [r12 + 48]
	mov qword ptr [rax], rcx
.Ldaaa7:
	mov qword ptr [r12 + 40], 0
.Ldaab0:
	mov rdi, r12
	call disarm_timer_if_listed
	mov r12, qword ptr [r15]
	test r12, r12
	jne .Ldaa0a
.Ldaac4:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size close_cleanup_group_members, . - close_cleanup_group_members
.endif

// Frees a pool or cleanup group object.
.ifndef FROM_C_close_thread_pool_object
	.section .text.close_thread_pool_object,"ax",@progbits
	.globl close_thread_pool_object
	.type close_thread_pool_object,@function
close_thread_pool_object:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp free
	.size close_thread_pool_object, . - close_thread_pool_object
.endif

// Unsure: returns a fixed placeholder object.
.ifndef FROM_C_get_default_pool_handle
	.section .text.get_default_pool_handle,"ax",@progbits
	.globl get_default_pool_handle
	.type get_default_pool_handle,@function
get_default_pool_handle:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_threads_data_3e1b51]
	pop rbp
	ret
	.size get_default_pool_handle, . - get_default_pool_handle
.endif

// Accepts a thread pool setting and does nothing.
.ifndef FROM_C_skip_pool_setting
	.section .text.skip_pool_setting,"ax",@progbits
	.globl skip_pool_setting
	.type skip_pool_setting,@function
skip_pool_setting:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size skip_pool_setting, . - skip_pool_setting
.endif

// Stub that returns true.
.ifndef FROM_C_return_true_pool_stub
	.section .text.return_true_pool_stub,"ax",@progbits
	.globl return_true_pool_stub
	.type return_true_pool_stub,@function
return_true_pool_stub:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size return_true_pool_stub, . - return_true_pool_stub
.endif

// Queues a function with its context to a worker thread.
.ifndef FROM_C_queue_user_work_item
	.section .text.queue_user_work_item,"ax",@progbits
	.globl queue_user_work_item
	.type queue_user_work_item,@function
queue_user_work_item:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	xor edx, edx
	mov ecx, 1
	call inside_d9f46
	test rax, rax
	je .Ldab27
	mov byte ptr [rax + 20], 1
	mov rdi, rax
	xor esi, esi
	call inside_da015
	mov ebx, 1
.Ldab27:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size queue_user_work_item, . - queue_user_work_item
.endif

// Creates and arms a timer queue timer.
.ifndef FROM_C_create_queue_timer
	.section .text.create_queue_timer,"ax",@progbits
	.globl create_queue_timer
	.type create_queue_timer,@function
create_queue_timer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .Ldabca
	mov r13, rsi
	test rsi, rsi
	je .Ldabca
	mov ebx, r9d
	mov r15d, r8d
	mov r14, rdi
	mov rdi, rdx
	mov rsi, rcx
	xor edx, edx
	mov ecx, 2
	call inside_d9f46
	test rax, rax
	je .Ldabca
	mov r12, rax
	mov qword ptr [rax + 96], r13
	cmp r15d, -1
	setne byte ptr [rax + 88]
	mov dword ptr [rax + 84], r15d
	call get_mod_tick_count
	add eax, r15d
	mov dword ptr [r12 + 80], eax
	shr bl, 3
	and bl, 1
	mov byte ptr [r12 + 22], bl
	mov qword ptr [r14], r12
	cmp byte ptr [r12 + 21], 0
	jne .Ldabbe
	mov rax, qword ptr [rip + windows_threads_long_3e1b40]
	mov qword ptr [r12 + 56], rax
	mov qword ptr [rip + windows_threads_long_3e1b40], r12
	mov byte ptr [r12 + 21], 1
.Ldabbe:
	call start_pool_worker
	mov eax, 1
	jmp .Ldabdb
.Ldabca:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Ldabdb:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_queue_timer, . - create_queue_timer
.endif

// Disarms and releases a timer or wait job.
.ifndef FROM_C_delete_queue_timer
	.section .text.delete_queue_timer,"ax",@progbits
	.globl delete_queue_timer
	.type delete_queue_timer,@function
delete_queue_timer:
	push rbp
	mov rbp, rsp
	xor esi, esi
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_dabf6
inside_dabf6:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor ebx, ebx
	test rdi, rdi
	je .Ldac35
	mov r15, rsi
	mov r14, rdi
	mov rcx, qword ptr [rip + windows_threads_long_3e1b40]
	test rcx, rcx
	je .Ldac4b
	cmp rcx, r14
	je .Ldac3d
.Ldac1e:
	mov rax, rcx
	mov rcx, qword ptr [rcx + 56]
	test rcx, rcx
	je .Ldac4b
	cmp rcx, r14
	jne .Ldac1e
	add rax, 56
	jmp .Ldac44
.Ldac35:
	mov r14d, 6
	jmp .Ldacad
.Ldac3d:
	lea rax, [rip + windows_threads_long_3e1b40]
.Ldac44:
	mov rcx, qword ptr [r14 + 56]
	mov qword ptr [rax], rcx
.Ldac4b:
	mov byte ptr [r14 + 21], 0
	mov rdi, r14
	call cancel_queued_jobs
	cmp r15, -1
	je .Ldac64
	mov qword ptr [r14 + 104], r15
	jmp .Ldac78
.Ldac64:
	lea rdi, [rip + is_pool_job_idle]
	mov rsi, r14
	mov edx, 4294967295
	call wait_until_condition_true
.Ldac78:
	cmp dword ptr [r14 + 24], 0
	je .Ldac8f
	mov rdi, r14
	call disarm_timer_if_listed
	mov r14d, 997
	jmp .Ldacad
.Ldac8f:
	mov r15d, dword ptr [r14 + 28]
	mov rdi, r14
	call disarm_timer_if_listed
	xor ebx, ebx
	test r15d, r15d
	sete bl
	mov r14d, 997
	cmove r14d, r15d
.Ldacad:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size delete_queue_timer, . - delete_queue_timer
.endif

// Arms a callback that fires when a handle is signaled or times out.
.ifndef FROM_C_register_wait_for_object
	.section .text.register_wait_for_object,"ax",@progbits
	.globl register_wait_for_object
	.type register_wait_for_object,@function
register_wait_for_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov qword ptr [rbp - 96], 3
	mov qword ptr [rbp - 88], 0
	test rsi, rsi
	lea rax, [rip + windows_threads_data_3e1b58]
	cmovne rax, rsi
	mov qword ptr [rbp - 80], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 72], xmm0
	movups xmmword ptr [rbp - 56], xmm0
	test rdi, rdi
	je .Ldad84
	mov r14d, r9d
	mov r15d, r8d
	mov rbx, rdi
	lea rax, [rbp - 96]
	mov rdi, rdx
	mov rsi, rcx
	mov rdx, rax
	mov ecx, 2
	call inside_d9f46
	test rax, rax
	je .Ldad84
	mov r12, rax
	mov r13d, dword ptr [rbp + 16]
	call get_mod_tick_count
	add eax, r15d
	mov dword ptr [r12 + 80], eax
	mov dword ptr [r12 + 84], r14d
	shr r13b, 3
	and r13b, 1
	mov byte ptr [r12 + 22], r13b
	mov qword ptr [rbx], r12
	cmp byte ptr [r12 + 21], 0
	jne .Ldad78
	mov rax, qword ptr [rip + windows_threads_long_3e1b40]
	mov qword ptr [r12 + 56], rax
	mov qword ptr [rip + windows_threads_long_3e1b40], r12
	mov byte ptr [r12 + 21], 1
.Ldad78:
	call start_pool_worker
	mov eax, 1
	jmp .Ldad95
.Ldad84:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Ldad95:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size register_wait_for_object, . - register_wait_for_object
.endif

// Sets a new due time and period for a timer.
.ifndef FROM_C_change_queue_timer
	.section .text.change_queue_timer,"ax",@progbits
	.globl change_queue_timer
	.type change_queue_timer,@function
change_queue_timer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rsi, rsi
	je .Ldadf3
	mov r14d, ecx
	mov r15d, edx
	mov rbx, rsi
	call get_mod_tick_count
	add eax, r15d
	mov dword ptr [rbx + 80], eax
	mov dword ptr [rbx + 84], r14d
	cmp byte ptr [rbx + 21], 0
	jne .Ldade7
	mov rax, qword ptr [rip + windows_threads_long_3e1b40]
	mov qword ptr [rbx + 56], rax
	mov qword ptr [rip + windows_threads_long_3e1b40], rbx
	mov byte ptr [rbx + 21], 1
.Ldade7:
	call start_pool_worker
	mov eax, 1
	jmp .Ldae04
.Ldadf3:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.Ldae04:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size change_queue_timer, . - change_queue_timer
.endif

// Passes its arguments on to the job deletion.
.ifndef FROM_C_unregister_wait_thunk
	.section .text.unregister_wait_thunk,"ax",@progbits
	.globl unregister_wait_thunk
	.type unregister_wait_thunk,@function
unregister_wait_thunk:
	push rbp
	mov rbp, rsp
	mov rdi, rsi
	mov rsi, rdx
	pop rbp
	jmp inside_dabf6
	.size unregister_wait_thunk, . - unregister_wait_thunk
.endif

// Deletes all timers of a queue and signals the event.
.ifndef FROM_C_delete_timer_queue
	.section .text.delete_timer_queue,"ax",@progbits
	.globl delete_timer_queue
	.type delete_timer_queue,@function
delete_timer_queue:
	push rbp
	mov rbp, rsp
	xor esi, esi
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_dae2b
inside_dae2b:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	test rdi, rdi
	je .Ldaed1
	mov r14, rsi
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	je .Ldaea7
	xor r15d, r15d
	cmp r14, -1
	sete r15b
	neg r15
.Ldae5d:
	mov rax, qword ptr [rdi + 40]
	test rax, rax
	je .Ldae97
	mov rcx, qword ptr [rax]
	test rcx, rcx
	je .Ldae8f
	cmp rcx, rdi
	je .Ldae88
.Ldae73:
	mov rax, rcx
	mov rcx, qword ptr [rcx + 48]
	test rcx, rcx
	je .Ldae8f
	cmp rcx, rdi
	jne .Ldae73
	add rax, 48
.Ldae88:
	mov rcx, qword ptr [rdi + 48]
	mov qword ptr [rax], rcx
.Ldae8f:
	mov qword ptr [rdi + 40], 0
.Ldae97:
	mov rsi, r15
	call inside_dabf6
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	jne .Ldae5d
.Ldaea7:
	lea rax, [r14 + 1]
	cmp rax, 2
	jb .Ldaec2
	lea rdi, [rip + aSetevent]
	call find_builtin_windows_function
	mov rcx, r14
	call rax
.Ldaec2:
	mov rdi, rbx
	call free
	mov eax, 1
	jmp .Ldaee2
.Ldaed1:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.Ldaee2:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size delete_timer_queue, . - delete_timer_queue
.endif

// Returns the thread record behind a handle, including the current one.
.ifndef FROM_C_get_thread_from_handle
	.section .text.get_thread_from_handle,"ax",@progbits
	.globl get_thread_from_handle
	.type get_thread_from_handle,@function
get_thread_from_handle:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call look_up_thread_object
	cmp rbx, -2
	je .Lef872
	test rax, rax
	je .Lef87d
	mov rax, qword ptr [rax + 24]
	jmp .Lef87f
.Lef872:
	add rsp, 8
	pop rbx
	pop rbp
	jmp get_current_thread_block
.Lef87d:
	xor eax, eax
.Lef87f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_thread_from_handle, . - get_thread_from_handle
.endif

// Looks up a handle and accepts only thread objects.
.ifndef FROM_C_look_up_thread_object
	.section .text.look_up_thread_object,"ax",@progbits
	.globl look_up_thread_object
	.type look_up_thread_object,@function
look_up_thread_object:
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
	.byte 0x78,0x26
	mov eax, ecx
	lea rcx, [rip + data_3e3860]
	mov rcx, qword ptr [rcx + 8*rax]
	test rcx, rcx
	.byte 0x74,0x12
	.size look_up_thread_object, . - look_up_thread_object
.endif

// Returns the object if it carries the thread tag.
.ifndef FROM_C_check_thread_object_tag
	.section .text.check_thread_object_tag,"ax",@progbits
	.globl check_thread_object_tag
	.type check_thread_object_tag,@function
check_thread_object_tag:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp dword ptr [rcx], 1448083460
	cmove rax, rcx
	pop rbp
	ret
	.globl inside_ef8e8
inside_ef8e8:
	xor eax, eax
	.size check_thread_object_tag, . - check_thread_object_tag
.endif

// Does nothing.
.ifndef FROM_C_empty_thread_lookup_stub
	.section .text.empty_thread_lookup_stub,"ax",@progbits
	.globl empty_thread_lookup_stub
	.type empty_thread_lookup_stub,@function
empty_thread_lookup_stub:
	ret
	.size empty_thread_lookup_stub, . - empty_thread_lookup_stub
.endif

// Returns the table of thread functions.
.ifndef FROM_C_get_synchronization_export_table
	.section .text.get_synchronization_export_table,"ax",@progbits
	.globl get_synchronization_export_table
	.type get_synchronization_export_table,@function
get_synchronization_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_threads_pointer_1f8c20]
	pop rbp
	ret
	int3
	lea rax, [rip + WaitForSingleObject]
	jmp inside_434d7
	lea rax, [rip + inside_efdb6]
	jmp inside_434d7
	lea rax, [rip + WaitForMultipleObjects]
	jmp inside_434d7
	lea rax, [rip + inside_effa5]
	jmp inside_434d7
	lea rax, [rip + SignalObjectAndWait]
	jmp inside_434d7
	lea rax, [rip + CloseHandle]
	jmp inside_434d7
	lea rax, [rip + GetHandleInformation]
	jmp inside_434d7
	lea rax, [rip + InitializeSynchronizationBarrier]
	jmp inside_434d7
	lea rax, [rip + EnterSynchronizationBarrier]
	jmp inside_434d7
	lea rax, [rip + DeleteSynchronizationBarrier]
	jmp inside_434d7
	.size get_synchronization_export_table, . - get_synchronization_export_table
.endif

// Forwards to the timer setting routine.
.ifndef FROM_C_SetWaitableTimerEx
	.section .text.SetWaitableTimerEx,"ax",@progbits
	.globl SetWaitableTimerEx
	.type SetWaitableTimerEx,@function
SetWaitableTimerEx:
	lea rax, [rip + forward_set_timer]
	jmp call_function_with_windows_args
	lea rax, [rip + CancelWaitableTimer]
	jmp inside_434d7
	lea rax, [rip + inside_f0fdb]
	jmp inside_434d7
	lea rax, [rip + CreateWaitableTimerA]
	jmp inside_434d7
	lea rax, [rip + OpenEventW]
	jmp inside_434d7
	lea rax, [rip + CreateEventExW]
	jmp inside_434d7
	lea rax, [rip + CreateEventExA]
	jmp inside_434d7
	lea rax, [rip + PulseEvent]
	jmp inside_434d7
	lea rax, [rip + CreateMutexExW]
	jmp inside_434d7
	lea rax, [rip + CreateMutexExA]
	jmp inside_434d7
	lea rax, [rip + OpenMutexW]
	jmp inside_434d7
	lea rax, [rip + OpenMutexA]
	jmp inside_434d7
	lea rax, [rip + create_semaphore_object]
	jmp inside_434d7
	lea rax, [rip + CreateSemaphoreA]
	jmp inside_434d7
	lea rax, [rip + CreateSemaphoreW]
	jmp inside_434d7
	lea rax, [rip + OpenSemaphoreW]
	jmp inside_434d7
	lea rax, [rip + OpenSemaphoreA]
	jmp inside_434d7
	lea rax, [rip + ReleaseSemaphore]
	jmp inside_434d7
	lea rax, [rip + WaitOnAddress]
	jmp inside_434d7
	lea rax, [rip + WakeByAddressSingle]
	jmp inside_434d7
	lea rax, [rip + WakeByAddressAll]
	jmp inside_434d7
	lea rax, [rip + InitializeSListHead]
	jmp inside_434d7
	lea rax, [rip + InterlockedFlushSList]
	jmp inside_434d7
	lea rax, [rip + InterlockedPushEntrySList]
	jmp inside_434d7
	lea rax, [rip + InterlockedPopEntrySList]
	jmp inside_434d7
	lea rax, [rip + InterlockedPushListSListEx]
	jmp inside_434d7
	.size SetWaitableTimerEx, . - SetWaitableTimerEx
.endif

// Returns the entry count of a lock free list.
.ifndef FROM_C_QueryDepthSList
	.section .text.QueryDepthSList,"ax",@progbits
	.globl QueryDepthSList
	.type QueryDepthSList,@function
QueryDepthSList:
	push rbp
	mov rbp, rsp
	movzx eax, word ptr [rcx]
	pop rbp
	ret
	int3
	lea rax, [rip + AcquireSRWLockExclusive]
	jmp inside_434d7
	lea rax, [rip + InitializeSRWLock]
	jmp inside_434d7
	.size QueryDepthSList, . - QueryDepthSList
.endif

// Takes the lock only if it is free.
.ifndef FROM_C_TryAcquireSRWLockExclusive
	.section .text.TryAcquireSRWLockExclusive,"ax",@progbits
	.globl TryAcquireSRWLockExclusive
	.type TryAcquireSRWLockExclusive,@function
TryAcquireSRWLockExclusive:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rcx], 0
	je .Lefcba
	xor eax, eax
	jmp .Lefcc3
.Lefcba:
	mov qword ptr [rcx], 1
	mov al, 1
.Lefcc3:
	pop rbp
	ret
	int3
	.size TryAcquireSRWLockExclusive, . - TryAcquireSRWLockExclusive
.endif

// Adds a reader unless a writer holds the lock.
.ifndef FROM_C_TryAcquireSRWLockShared
	.section .text.TryAcquireSRWLockShared,"ax",@progbits
	.globl TryAcquireSRWLockShared
	.type TryAcquireSRWLockShared,@function
TryAcquireSRWLockShared:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rcx]
	test al, 1
	jne .Lefcdc
	add rax, 2
	mov qword ptr [rcx], rax
	mov al, 1
	jmp .Lefcde
.Lefcdc:
	xor eax, eax
.Lefcde:
	pop rbp
	ret
	lea rax, [rip + ReleaseSRWLockExclusive]
	jmp inside_434d7
	lea rax, [rip + InitOnceExecuteOnce]
	jmp inside_434d7
	lea rax, [rip + InitOnceBeginInitialize]
	jmp inside_434d7
	lea rax, [rip + InitOnceComplete]
	jmp inside_434d7
	lea rax, [rip + CreateEventA]
	jmp inside_434d7
	lea rax, [rip + AcquireSRWLockShared]
	jmp inside_434d7
	lea rax, [rip + ReleaseSRWLockShared]
	jmp inside_434d7
	lea rax, [rip + InitializeCriticalSection]
	jmp inside_434d7
	lea rax, [rip + InitializeCriticalSectionAndSpinCount]
	jmp inside_434d7
	lea rax, [rip + InitializeCriticalSectionEx]
	jmp inside_434d7
	lea rax, [rip + EnterCriticalSection]
	jmp inside_434d7
	lea rax, [rip + TryEnterCriticalSection]
	jmp inside_434d7
	lea rax, [rip + LeaveCriticalSection]
	jmp inside_434d7
	lea rax, [rip + DeleteCriticalSection]
	jmp inside_434d7
	lea rax, [rip + WakeConditionVariable]
	jmp inside_434d7
	lea rax, [rip + SleepConditionVariableSRW]
	jmp inside_434d7
	lea rax, [rip + SleepConditionVariableCS]
	jmp inside_434d7
	.size TryAcquireSRWLockShared, . - TryAcquireSRWLockShared
.endif

// Waits for one handle with a timeout.
.ifndef FROM_C_WaitForSingleObject
	.section .text.WaitForSingleObject,"ax",@progbits
	.globl WaitForSingleObject
	.type WaitForSingleObject,@function
WaitForSingleObject:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_efdb6
inside_efdb6:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov ecx, edi
	and ecx, 3
	lea rdx, [rdi - 256]
	mov rsi, rdx
	shr rsi, 2
	xor eax, eax
	neg rcx
	sbb eax, eax
	or eax, esi
	cmp rdi, 256
	mov r15d, 4294967295
	cmovb eax, r15d
	cmp rdx, 1024
	cmovae eax, r15d
	test eax, eax
	js .Lefe51
	mov eax, eax
	lea rcx, [rip + data_3e3860]
	mov r14, qword ptr [rcx + 8*rax]
	test r14, r14
	je .Lefe51
	cmp dword ptr [r14], 1448083459
	jne .Lefe27
	cmp byte ptr [r14 + 25], 0
	je .Lefe27
	cmp byte ptr [r14 + 26], 0
	je .Lefe6e
.Lefe27:
	test ebx, ebx
	jne .Lefe30
	call throttle_busy_polling_thread
.Lefe30:
	lea rdi, [rip + try_take_waitable_object]
	mov rsi, r14
	mov edx, ebx
	call wait_until_condition_true
.Lefe41:
	xor ecx, ecx
	test al, al
	mov r15d, 258
	cmovne r15d, ecx
	jmp .Lefe60
.Lefe51:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Lefe60:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lefe6e:
	mov r15d, dword ptr [r14 + 28]
	call get_mod_tick_count
	sub r15d, eax
	test r15d, r15d
	jle .Lefe27
	cmp r15d, ebx
	jae .Lefe27
	lea rdi, [rip + try_take_waitable_object]
	mov rsi, r14
	mov edx, r15d
	call block_thread_until_ready
	xor r15d, r15d
	test al, al
	jne .Lefe60
	call get_mod_tick_count
	mov dword ptr [r14 + 28], eax
	mov rdi, r14
	call try_take_waitable_object
	jmp .Lefe41
	.size WaitForSingleObject, . - WaitForSingleObject
.endif

// Tests and claims an event, mutex or other object by its type.
.ifndef FROM_C_try_take_waitable_object
	.section .text.try_take_waitable_object,"ax",@progbits
	.globl try_take_waitable_object
	.type try_take_waitable_object,@function
try_take_waitable_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14b, 1
	mov eax, 2846883839
	add eax, dword ptr [rdi]
	cmp eax, 9
	ja .Leff8d
	mov rbx, rdi
	lea rcx, [rip + jpt_EFEDE]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp byte ptr [rbx + 25], 0
	setne r14b
	cmp byte ptr [rbx + 24], 0
	jne .Leff8d
	mov byte ptr [rbx + 25], 0
	jmp .Leff8d
	cmp byte ptr [rbx + 25], 0
	je .Leff36
	call get_mod_tick_count
	cmp eax, dword ptr [rbx + 28]
	js .Leff36
	mov byte ptr [rbx + 26], 1
	mov r14d, dword ptr [rbx + 32]
	test r14d, r14d
	setne byte ptr [rbx + 25]
	je .Leff36
	call get_mod_tick_count
	mov ecx, dword ptr [rbx + 28]
	sub eax, ecx
	xor edx, edx
	div dword ptr [rbx + 32]
	inc eax
	imul eax, r14d
	add eax, ecx
	mov dword ptr [rbx + 28], eax
.Leff36:
	cmp byte ptr [rbx + 26], 0
	setne r14b
	cmp byte ptr [rbx + 24], 0
	jne .Leff8d
	mov byte ptr [rbx + 26], 0
	jmp .Leff8d
	mov r15, qword ptr [rbx + 24]
	test r15, r15
	je .Leff5d
	call get_current_thread_block
	cmp r15, rax
	jne .Leff8a
.Leff5d:
	call get_current_thread_block
	mov qword ptr [rbx + 24], rax
	inc dword ptr [rbx + 32]
	jmp .Leff8d
	mov rax, qword ptr [rbx + 24]
	cmp byte ptr [rax + 7837], 0
	setne r14b
	jmp .Leff8d
	mov eax, dword ptr [rbx + 24]
	test eax, eax
	jle .Leff8a
	dec eax
	mov dword ptr [rbx + 24], eax
	jmp .Leff8d
.Leff8a:
	xor r14d, r14d
.Leff8d:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size try_take_waitable_object, . - try_take_waitable_object
.endif

// Waits for any or all of up to 64 handles.
.ifndef FROM_C_WaitForMultipleObjects
	.section .text.WaitForMultipleObjects,"ax",@progbits
	.globl WaitForMultipleObjects
	.type WaitForMultipleObjects,@function
WaitForMultipleObjects:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_effa5
inside_effa5:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea eax, [rdi - 1]
	cmp eax, 63
	ja .Lf0066
	test rsi, rsi
	je .Lf0066
	mov eax, edi
	xor r8d, r8d
	mov r9d, 4294967295
	lea r10, [rip + data_3e3860]
.Leffd9:
	mov rbx, qword ptr [rsi + 8*r8]
	mov r11d, ebx
	and r11d, 3
	lea r14, [rbx - 256]
	mov r15, r14
	shr r15, 2
	neg r11
	mov r11d, 0
	sbb r11d, r11d
	or r11d, r15d
	cmp rbx, 256
	cmovb r11d, r9d
	cmp r14, 1024
	cmovae r11d, r9d
	test r11d, r11d
	js .Lf0077
	mov r11d, r11d
	cmp qword ptr [r10 + 8*r11], 0
	je .Lf0077
	inc r8
	cmp rax, r8
	jne .Leffd9
	lea rax, [rbp - 48]
	mov qword ptr [rax], rsi
	mov dword ptr [rax + 8], edi
	test edx, edx
	setne byte ptr [rax + 12]
	mov dword ptr [rax + 16], 0
	lea rdi, [rip + poll_multiple_wait_objects]
	mov rsi, rax
	mov edx, ecx
	call wait_until_condition_true
	mov ecx, eax
	mov eax, 258
	test cl, cl
	je .Lf008b
	mov eax, dword ptr [rbp - 32]
	jmp .Lf008b
.Lf0066:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lf0086
.Lf0077:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Lf0086:
	mov eax, 4294967295
.Lf008b:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size WaitForMultipleObjects, . - WaitForMultipleObjects
.endif

// Checks whether the awaited objects are ready and claims them.
.ifndef FROM_C_poll_multiple_wait_objects
	.section .text.poll_multiple_wait_objects,"ax",@progbits
	.globl poll_multiple_wait_objects
	.type poll_multiple_wait_objects,@function
poll_multiple_wait_objects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	mov cl, byte ptr [rdi + 12]
	test cl, cl
	je .Lf00b0
	mov eax, dword ptr [rbx + 16]
	jmp .Lf00b2
.Lf00b0:
	xor eax, eax
.Lf00b2:
	cmp eax, dword ptr [rbx + 8]
	jae .Lf0147
	mov r14d, eax
	mov r15d, 4294967295
	lea r12, [rip + data_3e3860]
.Lf00cb:
	mov rax, qword ptr [rbx]
	mov rdx, qword ptr [rax + 8*r14]
	mov eax, edx
	and eax, 3
	lea rsi, [rdx - 256]
	mov rdi, rsi
	shr rdi, 2
	neg rax
	mov eax, 0
	sbb eax, eax
	or eax, edi
	cmp rdx, 256
	cmovb eax, r15d
	cmp rsi, 1024
	cmovae eax, r15d
	test eax, eax
	js .Lf012d
	mov eax, eax
	mov rdi, qword ptr [r12 + 8*rax]
	test rdi, rdi
	je .Lf012d
	call try_take_waitable_object
	mov cl, byte ptr [rbx + 12]
	test cl, cl
	sete dl
	test al, al
	je .Lf0134
	test cl, cl
	jne .Lf0134
	jmp .Lf0158
.Lf012d:
	test cl, cl
	sete dl
	xor eax, eax
.Lf0134:
	test dl, dl
	jne .Lf013c
	test al, al
	je .Lf0154
.Lf013c:
	inc r14
	mov eax, dword ptr [rbx + 8]
	cmp r14, rax
	jb .Lf00cb
.Lf0147:
	mov al, 1
	xor r14d, r14d
	test cl, cl
	jne .Lf015a
	xor eax, eax
	jmp .Lf015e
.Lf0154:
	xor eax, eax
	jmp .Lf015a
.Lf0158:
	mov al, 1
.Lf015a:
	mov dword ptr [rbx + 16], r14d
.Lf015e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size poll_multiple_wait_objects, . - poll_multiple_wait_objects
.endif

// Signals one object by type and then waits on another.
.ifndef FROM_C_SignalObjectAndWait
	.section .text.SignalObjectAndWait,"ax",@progbits
	.globl SignalObjectAndWait
	.type SignalObjectAndWait,@function
SignalObjectAndWait:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edx
	mov r14, rsi
	mov ecx, edi
	and ecx, 3
	lea rdx, [rdi - 256]
	mov rsi, rdx
	shr rsi, 2
	xor eax, eax
	neg rcx
	sbb eax, eax
	or eax, esi
	cmp rdi, 256
	mov ecx, 4294967295
	cmovb eax, ecx
	cmp rdx, 1024
	cmovae eax, ecx
	test eax, eax
	js .Lf01dc
	mov eax, eax
	lea rcx, [rip + data_3e3860]
	mov rax, qword ptr [rcx + 8*rax]
	test rax, rax
	je .Lf01dc
	mov eax, dword ptr [rax]
	cmp eax, 1448083466
	je .Lf01fc
	cmp eax, 1448083458
	je .Lf01f5
	cmp eax, 1448083457
	jne .Lf01eb
	call SetEvent
	jmp .Lf0211
.Lf01dc:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Lf01eb:
	mov eax, 4294967295
	pop rbx
	pop r14
	pop rbp
	ret
.Lf01f5:
	call ReleaseMutex
	jmp .Lf0211
.Lf01fc:
	mov esi, 1
	xor edx, edx
	call ReleaseSemaphore
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	setne al
.Lf0211:
	test eax, eax
	je .Lf01eb
	mov rdi, r14
	mov esi, ebx
	pop rbx
	pop r14
	pop rbp
	jmp inside_efdb6
	.size SignalObjectAndWait, . - SignalObjectAndWait
.endif

// Marks an event as signalled.
.ifndef FROM_C_SetEvent
	.section .text.SetEvent,"ax",@progbits
	.globl SetEvent
	.type SetEvent,@function
SetEvent:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call look_up_event_object
	test rax, rax
	je .Lf023d
	mov byte ptr [rax + 25], 1
	xor r14d, r14d
	jmp .Lf0243
.Lf023d:
	mov r14d, 6
.Lf0243:
	xor ebx, ebx
	test rax, rax
	setne bl
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size SetEvent, . - SetEvent
.endif

// Lowers the ownership count of a mutex held by this thread.
.ifndef FROM_C_ReleaseMutex
	.section .text.ReleaseMutex,"ax",@progbits
	.globl ReleaseMutex
	.type ReleaseMutex,@function
ReleaseMutex:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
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
	mov r14d, 6
	test eax, eax
	js .Lf02dc
	mov eax, eax
	lea rcx, [rip + data_3e3860]
	mov r15, qword ptr [rcx + 8*rax]
	test r15, r15
	je .Lf02dc
	cmp dword ptr [r15], 1448083458
	jne .Lf02dc
	mov r12, qword ptr [r15 + 24]
	call get_current_thread_block
	mov r14d, 288
	cmp r12, rax
	je .Lf02f3
.Lf02dc:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.Lf02e8:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lf02f3:
	dec dword ptr [r15 + 32]
	mov ebx, 1
	jne .Lf02e8
	mov qword ptr [r15 + 24], 0
	jmp .Lf02e8
	.size ReleaseMutex, . - ReleaseMutex
.endif

// Adds to a semaphore count and returns the old one.
.ifndef FROM_C_ReleaseSemaphore
	.section .text.ReleaseSemaphore,"ax",@progbits
	.globl ReleaseSemaphore
	.type ReleaseSemaphore,@function
ReleaseSemaphore:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ecx, edi
	and ecx, 3
	lea r8, [rdi - 256]
	mov r9, r8
	shr r9, 2
	xor eax, eax
	neg rcx
	sbb eax, eax
	or eax, r9d
	cmp rdi, 256
	mov ecx, 4294967295
	cmovb eax, ecx
	cmp r8, 1024
	cmovae eax, ecx
	test eax, eax
	js .Lf03a0
	mov eax, eax
	lea rcx, [rip + data_3e3860]
	mov rcx, qword ptr [rcx + 8*rax]
	test rcx, rcx
	je .Lf03a0
	xor eax, eax
	cmp dword ptr [rcx], 1448083466
	cmove rax, rcx
	test esi, esi
	jle .Lf038c
	test rax, rax
	je .Lf038c
	mov ecx, dword ptr [rax + 24]
	mov edi, dword ptr [rax + 28]
	sub edi, ecx
	cmp edi, esi
	jge .Lf03b9
	test esi, esi
	mov eax, 87
	mov ebx, 298
	cmovle ebx, eax
	jmp .Lf03a5
.Lf038c:
	test esi, esi
	mov ecx, 87
	mov ebx, 298
	cmovle ebx, ecx
	test rax, rax
	jne .Lf03a5
.Lf03a0:
	mov ebx, 6
.Lf03a5:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
.Lf03b2:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lf03b9:
	test rdx, rdx
	je .Lf03c3
	mov dword ptr [rdx], ecx
	mov ecx, dword ptr [rax + 24]
.Lf03c3:
	add ecx, esi
	mov dword ptr [rax + 24], ecx
	mov eax, 1
	jmp .Lf03b2
	.size ReleaseSemaphore, . - ReleaseSemaphore
.endif

// Looks up a handle and accepts only events.
.ifndef FROM_C_look_up_event_object
	.section .text.look_up_event_object,"ax",@progbits
	.globl look_up_event_object
	.type look_up_event_object,@function
look_up_event_object:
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
	.byte 0x78,0x26
	mov eax, ecx
	lea rcx, [rip + data_3e3860]
	mov rcx, qword ptr [rcx + 8*rax]
	test rcx, rcx
	.byte 0x74,0x12
	.size look_up_event_object, . - look_up_event_object
.endif

// Returns the object if it carries the event tag.
.ifndef FROM_C_check_event_object_tag
	.section .text.check_event_object_tag,"ax",@progbits
	.globl check_event_object_tag
	.type check_event_object_tag,@function
check_event_object_tag:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp dword ptr [rcx], 1448083457
	cmove rax, rcx
	pop rbp
	ret
	.globl inside_f0431
inside_f0431:
	xor eax, eax
	.size check_event_object_tag, . - check_event_object_tag
.endif

// Does nothing.
.ifndef FROM_C_empty_event_lookup_stub
	.section .text.empty_event_lookup_stub,"ax",@progbits
	.globl empty_event_lookup_stub
	.type empty_event_lookup_stub,@function
empty_event_lookup_stub:
	ret
	.size empty_event_lookup_stub, . - empty_event_lookup_stub
.endif

// Sets up a barrier for a thread count.
.ifndef FROM_C_InitializeSynchronizationBarrier
	.section .text.InitializeSynchronizationBarrier,"ax",@progbits
	.globl InitializeSynchronizationBarrier
	.type InitializeSynchronizationBarrier,@function
InitializeSynchronizationBarrier:
	test rdi, rdi
	.byte 0x74,0x17
	test esi, esi
	.byte 0x7e,0x13
	mov dword ptr [rdi], esi
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 4], xmm0
	movups xmmword ptr [rdi + 16], xmm0
	mov eax, 1
	ret
	.size InitializeSynchronizationBarrier, . - InitializeSynchronizationBarrier
.endif

// Sets the bad parameter error.
.ifndef FROM_C_report_bad_barrier_setup
	.section .text.report_bad_barrier_setup,"ax",@progbits
	.globl report_bad_barrier_setup
	.type report_bad_barrier_setup,@function
report_bad_barrier_setup:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size report_bad_barrier_setup, . - report_bad_barrier_setup
.endif

// Waits until all threads reach the barrier.
.ifndef FROM_C_EnterSynchronizationBarrier
	.section .text.EnterSynchronizationBarrier,"ax",@progbits
	.globl EnterSynchronizationBarrier
	.type EnterSynchronizationBarrier,@function
EnterSynchronizationBarrier:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	test rdi, rdi
	je .Lf0554
	mov qword ptr [rbp - 16], rdi
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rbp - 8], rax
	mov ecx, dword ptr [rdi + 4]
	inc ecx
	mov dword ptr [rdi + 4], ecx
	cmp ecx, dword ptr [rdi]
	jge .Lf0567
	lea rdi, [rip + has_barrier_phase_changed]
	lea rsi, [rbp - 16]
	mov edx, 4294967295
	call wait_until_condition_true
	jmp .Lf0563
.Lf0554:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Lf0563:
	xor eax, eax
	jmp .Lf057a
.Lf0567:
	mov dword ptr [rdi + 4], 0
	inc rax
	mov qword ptr [rdi + 8], rax
	mov eax, 1
.Lf057a:
	add rsp, 16
	pop rbp
	ret
	.size EnterSynchronizationBarrier, . - EnterSynchronizationBarrier
.endif

// Tests whether the barrier moved to the next phase.
.ifndef FROM_C_has_barrier_phase_changed
	.section .text.has_barrier_phase_changed,"ax",@progbits
	.globl has_barrier_phase_changed
	.type has_barrier_phase_changed,@function
has_barrier_phase_changed:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	mov rax, qword ptr [rax + 8]
	cmp rax, qword ptr [rdi + 8]
	setne al
	pop rbp
	ret
	.size has_barrier_phase_changed, . - has_barrier_phase_changed
.endif

// Accepts any valid barrier.
.ifndef FROM_C_DeleteSynchronizationBarrier
	.section .text.DeleteSynchronizationBarrier,"ax",@progbits
	.globl DeleteSynchronizationBarrier
	.type DeleteSynchronizationBarrier,@function
DeleteSynchronizationBarrier:
	mov eax, 1
	test rdi, rdi
	.byte 0x74,0x01
	ret
	.size DeleteSynchronizationBarrier, . - DeleteSynchronizationBarrier
.endif

// Sets the bad parameter error.
.ifndef FROM_C_report_bad_barrier_delete
	.section .text.report_bad_barrier_delete,"ax",@progbits
	.globl report_bad_barrier_delete
	.type report_bad_barrier_delete,@function
report_bad_barrier_delete:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size report_bad_barrier_delete, . - report_bad_barrier_delete
.endif

// Allocates a thread object and gives it a handle slot.
.ifndef FROM_C_create_thread_object
	.section .text.create_thread_object,"ax",@progbits
	.globl create_thread_object
	.type create_thread_object,@function
create_thread_object:
	push rbp
	mov rbp, rsp
	mov edi, 32
	call malloc
	test rax, rax
	je .Lf06f7
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 8], xmm0
	mov qword ptr [rax + 24], 0
	movabs rcx, 5743050756
	mov qword ptr [rax], rcx
	xor ecx, ecx
	lea rdx, [rip + data_3e3860]
.Lf06db:
	cmp qword ptr [rcx + rdx], 0
	je .Lf06fb
	add rcx, 8
	cmp rcx, 2048
	jne .Lf06db
	mov rdi, rax
	call free
.Lf06f7:
	xor eax, eax
	jmp .Lf06ff
.Lf06fb:
	mov qword ptr [rcx + rdx], rax
.Lf06ff:
	pop rbp
	ret
	.size create_thread_object, . - create_thread_object
.endif

// Creates a thread with its handle object, optionally suspended.
.ifndef FROM_C_CreateThread
	.section .text.CreateThread,"ax",@progbits
	.globl CreateThread
	.type CreateThread,@function
CreateThread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, r9
	mov r15d, r8d
	mov r12, rcx
	mov r13, rdx
	call create_thread_object
	test rax, rax
	je .Lf07c7
	mov rbx, rax
	and r15d, 4
	shr r15d, 2
	mov rdi, r13
	mov rsi, r12
	mov edx, r15d
	call create_mod_thread
	test rax, rax
	je .Lf07d7
	mov qword ptr [rbx + 24], rax
	lea rcx, [rip + mark_thread_object_closed]
	mov qword ptr [rbx + 8], rcx
	test r14, r14
	je .Lf07a1
	mov eax, dword ptr [rax + 7816]
	mov dword ptr [r14], eax
.Lf07a1:
	mov ecx, 256
	lea rdx, [rip + data_3e3860]
	xor eax, eax
.Lf07af:
	cmp qword ptr [rdx], rbx
	je .Lf080b
	add rcx, 4
	add rdx, 8
	cmp rcx, 1280
	jne .Lf07af
	jmp .Lf0843
.Lf07c7:
	lea rdi, [rip + aCouldNotCreate_2]
	xor eax, eax
	call write_log_line_cc1cc
	jmp .Lf0832
.Lf07d7:
	lea rdi, [rip + aCouldNotCreate_2]
	xor r14d, r14d
	xor eax, eax
	call write_log_line_cc1cc
	mov eax, 256
	lea rcx, [rip + data_3e3860]
.Lf07f4:
	cmp qword ptr [rcx], rbx
	je .Lf0810
	add rax, 4
	add rcx, 8
	cmp rax, 1280
	jne .Lf07f4
	jmp .Lf0813
.Lf080b:
	mov rax, rcx
	jmp .Lf0843
.Lf0810:
	mov r14, rax
.Lf0813:
	mov rdi, r14
	call release_handle_object
	xor ecx, ecx
	test al, al
	mov ebx, 6
	cmovne ebx, ecx
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
.Lf0832:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
.Lf0843:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size CreateThread, . - CreateThread
.endif

// Unsure: sets flags in the thread record of an object.
.ifndef FROM_C_mark_thread_object_closed
	.section .text.mark_thread_object_closed,"ax",@progbits
	.globl mark_thread_object_closed
	.type mark_thread_object_closed,@function
mark_thread_object_closed:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 24]
	mov byte ptr [rax + 7838], 1
	cmp byte ptr [rax + 7837], 0
	je .Lf0871
	mov byte ptr [rax + 7836], 0
.Lf0871:
	pop rbp
	ret
	.size mark_thread_object_closed, . - mark_thread_object_closed
.endif

// Returns the exit code of a thread or still active.
.ifndef FROM_C_GetExitCodeThread
	.section .text.GetExitCodeThread,"ax",@progbits
	.globl GetExitCodeThread
	.type GetExitCodeThread,@function
GetExitCodeThread:
	push rbp
	mov rbp, rsp
	call inside_69860
	.globl inside_f087c
inside_f087c:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call look_up_thread_object
	test rax, rax
	je .Lf08a4
	mov rax, qword ptr [rax + 24]
	cmp byte ptr [rax + 7837], 0
	je .Lf08b7
	mov eax, dword ptr [rax + 7824]
	jmp .Lf08bc
.Lf08a4:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	jmp .Lf08c3
.Lf08b7:
	mov eax, 259
.Lf08bc:
	mov dword ptr [rbx], eax
	mov eax, 1
.Lf08c3:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetExitCodeThread, . - GetExitCodeThread
.endif

// Unsure: runs a helper with an argument and returns the thread id.
.ifndef FROM_C_get_current_thread_id_after_call
	.section .text.get_current_thread_id_after_call,"ax",@progbits
	.globl get_current_thread_id_after_call
	.type get_current_thread_id_after_call,@function
get_current_thread_id_after_call:
	push rbp
	mov rbp, rsp
	mov edi, esi
	call inside_69860
	.globl inside_f08d5
inside_f08d5:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	pop rbp
	ret
	.size get_current_thread_id_after_call, . - get_current_thread_id_after_call
.endif

// Returns the pseudo handle of this thread.
.ifndef FROM_C_GetCurrentThread
	.section .text.GetCurrentThread,"ax",@progbits
	.globl GetCurrentThread
	.type GetCurrentThread,@function
GetCurrentThread:
	push rbp
	mov rbp, rsp
	mov rax, -2
	pop rbp
	ret
	.size GetCurrentThread, . - GetCurrentThread
.endif

// Tests a field of the thread record.
.ifndef FROM_C_IsThreadAFiber
	.section .text.IsThreadAFiber,"ax",@progbits
	.globl IsThreadAFiber
	.type IsThreadAFiber,@function
IsThreadAFiber:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	xor ecx, ecx
	cmp qword ptr [rax + 32], 0
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size IsThreadAFiber, . - IsThreadAFiber
.endif

// Stores the priority of a thread.
.ifndef FROM_C_SetThreadPriority
	.section .text.SetThreadPriority,"ax",@progbits
	.globl SetThreadPriority
	.type SetThreadPriority,@function
SetThreadPriority:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call get_thread_from_handle
	test rax, rax
	je .Lf093c
	mov dword ptr [rax + 7828], ebx
	mov eax, 1
	jmp .Lf094d
.Lf093c:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.Lf094d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size SetThreadPriority, . - SetThreadPriority
.endif

// Returns the stored thread priority.
.ifndef FROM_C_GetThreadPriority
	.section .text.GetThreadPriority,"ax",@progbits
	.globl GetThreadPriority
	.type GetThreadPriority,@function
GetThreadPriority:
	push rbp
	mov rbp, rsp
	call get_thread_from_handle
	test rax, rax
	je .Lf096a
	mov eax, dword ptr [rax + 7828]
	jmp .Lf097e
.Lf096a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	mov eax, 2147483647
.Lf097e:
	pop rbp
	ret
	.size GetThreadPriority, . - GetThreadPriority
.endif

// Returns the id of a thread handle.
.ifndef FROM_C_GetThreadId
	.section .text.GetThreadId,"ax",@progbits
	.globl GetThreadId
	.type GetThreadId,@function
GetThreadId:
	push rbp
	mov rbp, rsp
	call get_thread_from_handle
	test rax, rax
	je .Lf0996
	mov eax, dword ptr [rax + 7816]
	jmp .Lf09a7
.Lf0996:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.Lf09a7:
	pop rbp
	ret
	.size GetThreadId, . - GetThreadId
.endif

// Raises the suspend count of a thread.
.ifndef FROM_C_SuspendThread
	.section .text.SuspendThread,"ax",@progbits
	.globl SuspendThread
	.type SuspendThread,@function
SuspendThread:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call get_thread_from_handle
	test rax, rax
	je .Lf09e0
	mov r14, rax
	mov ebx, dword ptr [rax + 7832]
	lea eax, [rbx + 1]
	mov dword ptr [r14 + 7832], eax
	call get_current_thread_block
	cmp r14, rax
	jne .Lf09f4
	xor edi, edi
	call give_mods_frame_turn
	jmp .Lf09f4
.Lf09e0:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	mov ebx, 4294967295
.Lf09f4:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size SuspendThread, . - SuspendThread
.endif

// Lowers the suspend count of a thread.
.ifndef FROM_C_ResumeThread
	.section .text.ResumeThread,"ax",@progbits
	.globl ResumeThread
	.type ResumeThread,@function
ResumeThread:
	push rbp
	mov rbp, rsp
	call get_thread_from_handle
	test rax, rax
	je .Lf0a21
	mov rcx, rax
	mov eax, dword ptr [rax + 7832]
	test eax, eax
	je .Lf0a37
	lea edx, [rax - 1]
	mov dword ptr [rcx + 7832], edx
	jmp .Lf0a39
.Lf0a21:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	mov eax, 4294967295
	jmp .Lf0a39
.Lf0a37:
	xor eax, eax
.Lf0a39:
	pop rbp
	ret
	.size ResumeThread, . - ResumeThread
.endif

// Marks another thread to end with an exit code.
.ifndef FROM_C_TerminateThread
	.section .text.TerminateThread,"ax",@progbits
	.globl TerminateThread
	.type TerminateThread,@function
TerminateThread:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	call get_thread_from_handle
	test rax, rax
	je .Lf0a85
	mov r14, rax
	call get_main_thread_block
	cmp r14, rax
	je .Lf0a8c
	call get_current_thread_block
	cmp r14, rax
	je .Lf0aa3
	mov eax, 1
	cmp byte ptr [r14 + 7837], 0
	jne .Lf0a9e
	mov dword ptr [r14 + 7824], ebx
	mov byte ptr [r14 + 7839], 1
	jmp .Lf0a9e
.Lf0a85:
	mov ebx, 6
	jmp .Lf0a91
.Lf0a8c:
	mov ebx, 5
.Lf0a91:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
.Lf0a9e:
	pop rbx
	pop r14
	pop rbp
	ret
.Lf0aa3:
	mov edi, ebx
	call inside_69860
	.globl inside_f0aaa
inside_f0aaa:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .Lf0ac3
	mov edx, edi
	lea rdi, [rip + return_zero_thread_stub]
	xor esi, esi
	pop rbp
	jmp block_thread_until_ready
.Lf0ac3:
	xor edi, edi
	pop rbp
	jmp give_mods_frame_turn
	.size TerminateThread, . - TerminateThread
.endif

// Unsure: returns zero.
.ifndef FROM_C_return_zero_thread_stub
	.section .text.return_zero_thread_stub,"ax",@progbits
	.globl return_zero_thread_stub
	.type return_zero_thread_stub,@function
return_zero_thread_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_thread_stub, . - return_zero_thread_stub
.endif

// Unsure: calls into the thread ending code and returns zero.
.ifndef FROM_C_run_thread_end_request
	.section .text.run_thread_end_request,"ax",@progbits
	.globl run_thread_end_request
	.type run_thread_end_request,@function
run_thread_end_request:
	push rbp
	mov rbp, rsp
	call inside_f0aaa
	xor eax, eax
	pop rbp
	ret
	.size run_thread_end_request, . - run_thread_end_request
.endif

// Yields to other threads.
.ifndef FROM_C_SwitchToThread
	.section .text.SwitchToThread,"ax",@progbits
	.globl SwitchToThread
	.type SwitchToThread,@function
SwitchToThread:
	push rbp
	mov rbp, rsp
	xor edi, edi
	call give_mods_frame_turn
	movzx eax, al
	pop rbp
	ret
	.size SwitchToThread, . - SwitchToThread
.endif

// Creates or reopens a named event.
.ifndef FROM_C_create_event_object
	.section .text.create_event_object,"ax",@progbits
	.globl create_event_object
	.type create_event_object,@function
create_event_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, rcx
	mov r15d, edx
	mov r14d, esi
	test rcx, rcx
	je .Lf0b4e
	cmp word ptr [r12], 0
	je .Lf0b4e
	mov rdi, r12
	call find_object_by_name
	test rax, rax
	je .Lf0b4e
	cmp dword ptr [rax], 1448083457
	jne .Lf0c5a
	mov rdi, rax
	call add_handle_for_object
	test rax, rax
	je .Lf0bb3
	mov r14, rax
	call get_current_thread_block
	mov dword ptr [rax + 7820], 183
	jmp .Lf0bb6
.Lf0b4e:
	mov edi, 32
	call malloc
	test rax, rax
	je .Lf0ba4
	mov rbx, rax
	mov dword ptr [rbp - 44], r15d
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 8], xmm0
	mov qword ptr [rax + 24], 0
	movabs rax, 5743050753
	mov qword ptr [rbx], rax
	xor eax, eax
	lea r15, [rip + data_3e3860]
.Lf0b89:
	cmp qword ptr [rax + r15], 0
	je .Lf0bc8
	add rax, 8
	cmp rax, 2048
	jne .Lf0b89
	mov rdi, rbx
	call free
.Lf0ba4:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
.Lf0bb3:
	xor r14d, r14d
.Lf0bb6:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf0bc8:
	mov qword ptr [rax + r15], rbx
	test r12, r12
	je .Lf0c1a
	cmp word ptr [r12], 0
	je .Lf0c1a
	mov rdi, r12
	call skip_object_name_prefix
	xor r13d, r13d
.Lf0be4:
	cmp word ptr [rax + r13], 0
	lea r13, [r13 + 2]
	jne .Lf0be4
	mov rdi, r13
	call malloc
	mov qword ptr [rbx + 16], rax
	test rax, rax
	je .Lf0c1a
	mov rdi, r12
	mov r12, rax
	call skip_object_name_prefix
	mov rdi, r12
	mov rsi, rax
	mov rdx, r13
	call memcpy_import
.Lf0c1a:
	test r14d, r14d
	setne byte ptr [rbx + 24]
	cmp dword ptr [rbp - 44], 0
	setne byte ptr [rbx + 25]
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, 256
	xor r14d, r14d
.Lf0c40:
	cmp qword ptr [r15], rbx
	je .Lf0c6e
	add rax, 4
	add r15, 8
	cmp rax, 1280
	jne .Lf0c40
	jmp .Lf0bb6
.Lf0c5a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	jmp .Lf0bb3
.Lf0c6e:
	mov r14, rax
	jmp .Lf0bb6
	.size create_event_object, . - create_event_object
.endif

// Opens a new handle to a named object of the wanted type.
.ifndef FROM_C_open_object_by_name
	.section .text.open_object_by_name,"ax",@progbits
	.globl open_object_by_name
	.type open_object_by_name,@function
open_object_by_name:
	push rbp
	mov rbp, rsp
	mov edi, 1448083457
	mov rsi, rdx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_f0d5b
inside_f0d5b:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rsi, rsi
	je .Lf0d8c
	mov ebx, edi
	mov rdi, rsi
	call find_object_by_name
	test rax, rax
	je .Lf0d94
	mov r14d, 6
	cmp dword ptr [rax], ebx
	jne .Lf0d9a
	mov rdi, rax
	pop rbx
	pop r14
	pop rbp
	jmp add_handle_for_object
.Lf0d8c:
	mov r14d, 87
	jmp .Lf0d9a
.Lf0d94:
	mov r14d, 2
.Lf0d9a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size open_object_by_name, . - open_object_by_name
.endif

// Creates or reopens a named mutex.
.ifndef FROM_C_create_mutex_object
	.section .text.create_mutex_object,"ax",@progbits
	.globl create_mutex_object
	.type create_mutex_object,@function
create_mutex_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdx
	mov r14d, esi
	test rdx, rdx
	je .Lf0e07
	cmp word ptr [r15], 0
	je .Lf0e07
	mov rdi, r15
	call find_object_by_name
	test rax, rax
	je .Lf0e07
	cmp dword ptr [rax], 1448083458
	jne .Lf0f12
	mov rdi, rax
	call add_handle_for_object
	test rax, rax
	je .Lf0e64
	mov r14, rax
	call get_current_thread_block
	mov dword ptr [rax + 7820], 183
	jmp .Lf0e67
.Lf0e07:
	mov edi, 40
	call malloc
	test rax, rax
	je .Lf0e55
	mov rbx, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 24], xmm0
	movups xmmword ptr [rax + 8], xmm0
	movabs rax, 5743050754
	mov qword ptr [rbx], rax
	xor eax, eax
	lea r13, [rip + data_3e3860]
.Lf0e3a:
	cmp qword ptr [rax + r13], 0
	je .Lf0e79
	add rax, 8
	cmp rax, 2048
	jne .Lf0e3a
	mov rdi, rbx
	call free
.Lf0e55:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
.Lf0e64:
	xor r14d, r14d
.Lf0e67:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf0e79:
	mov qword ptr [rax + r13], rbx
	test r15, r15
	je .Lf0ecb
	cmp word ptr [r15], 0
	je .Lf0ecb
	mov rdi, r15
	call skip_object_name_prefix
	xor r12d, r12d
.Lf0e94:
	cmp word ptr [rax + r12], 0
	lea r12, [r12 + 2]
	jne .Lf0e94
	mov rdi, r12
	call malloc
	mov qword ptr [rbx + 16], rax
	test rax, rax
	je .Lf0ecb
	mov rdi, r15
	mov r15, rax
	call skip_object_name_prefix
	mov rdi, r15
	mov rsi, rax
	mov rdx, r12
	call memcpy_import
.Lf0ecb:
	test r14d, r14d
	je .Lf0ee0
	call get_current_thread_block
	mov qword ptr [rbx + 24], rax
	mov dword ptr [rbx + 32], 1
.Lf0ee0:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, 256
	xor r14d, r14d
.Lf0ef7:
	cmp qword ptr [r13], rbx
	je .Lf0f26
	add rax, 4
	add r13, 8
	cmp rax, 1280
	jne .Lf0ef7
	jmp .Lf0e67
.Lf0f12:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	jmp .Lf0e64
.Lf0f26:
	mov r14, rax
	jmp .Lf0e67
	.size create_mutex_object, . - create_mutex_object
.endif

// Clears the signalled state of an event.
.ifndef FROM_C_ResetEvent
	.section .text.ResetEvent,"ax",@progbits
	.globl ResetEvent
	.type ResetEvent,@function
ResetEvent:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call look_up_event_object
	test rax, rax
	je .Lf0f48
	mov byte ptr [rax + 25], 0
	xor r14d, r14d
	jmp .Lf0f4e
.Lf0f48:
	mov r14d, 6
.Lf0f4e:
	xor ebx, ebx
	test rax, rax
	setne bl
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size ResetEvent, . - ResetEvent
.endif

// Converts the name and creates a mutex.
.ifndef FROM_C_CreateMutexA
	.section .text.CreateMutexA,"ax",@progbits
	.globl CreateMutexA
	.type CreateMutexA,@function
CreateMutexA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 536
	mov ebx, esi
	xor r14d, r14d
	test rdx, rdx
	je .Lf0faa
	lea r15, [rbp - 552]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, r15
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	cmovg r14, r15
.Lf0faa:
	mov qword ptr [rbp - 32], r14
	mov esi, ebx
	mov rdx, r14
	call create_mutex_object
	add rsp, 536
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size CreateMutexA, . - CreateMutexA
.endif

// Creates or reopens a named waitable timer.
.ifndef FROM_C_create_timer_object
	.section .text.create_timer_object,"ax",@progbits
	.globl create_timer_object
	.type create_timer_object,@function
create_timer_object:
	push rbp
	mov rbp, rsp
	mov rax, rsi
	and edx, 1
	mov esi, edx
	mov rdx, rax
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_f0fdb
inside_f0fdb:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdx
	mov r14d, esi
	test rdx, rdx
	je .Lf1035
	cmp word ptr [r15], 0
	je .Lf1035
	mov rdi, r15
	call find_object_by_name
	test rax, rax
	je .Lf1035
	cmp dword ptr [rax], 1448083459
	jne .Lf1132
	mov rdi, rax
	call add_handle_for_object
	test rax, rax
	je .Lf1092
	mov r14, rax
	call get_current_thread_block
	mov dword ptr [rax + 7820], 183
	jmp .Lf1095
.Lf1035:
	mov edi, 40
	call malloc
	test rax, rax
	je .Lf1083
	mov rbx, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 24], xmm0
	movups xmmword ptr [rax + 8], xmm0
	movabs rax, 5743050755
	mov qword ptr [rbx], rax
	xor eax, eax
	lea r13, [rip + data_3e3860]
.Lf1068:
	cmp qword ptr [rax + r13], 0
	je .Lf10a7
	add rax, 8
	cmp rax, 2048
	jne .Lf1068
	mov rdi, rbx
	call free
.Lf1083:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
.Lf1092:
	xor r14d, r14d
.Lf1095:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf10a7:
	mov qword ptr [rax + r13], rbx
	test r15, r15
	je .Lf10f9
	cmp word ptr [r15], 0
	je .Lf10f9
	mov rdi, r15
	call skip_object_name_prefix
	xor r12d, r12d
.Lf10c2:
	cmp word ptr [rax + r12], 0
	lea r12, [r12 + 2]
	jne .Lf10c2
	mov rdi, r12
	call malloc
	mov qword ptr [rbx + 16], rax
	test rax, rax
	je .Lf10f9
	mov rdi, r15
	mov r15, rax
	call skip_object_name_prefix
	mov rdi, r15
	mov rsi, rax
	mov rdx, r12
	call memcpy_import
.Lf10f9:
	test r14d, r14d
	setne byte ptr [rbx + 24]
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, 256
	xor r14d, r14d
.Lf1117:
	cmp qword ptr [r13], rbx
	je .Lf1146
	add rax, 4
	add r13, 8
	cmp rax, 1280
	jne .Lf1117
	jmp .Lf1095
.Lf1132:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	jmp .Lf1092
.Lf1146:
	mov r14, rax
	jmp .Lf1095
	.size create_timer_object, . - create_timer_object
.endif

// Sets due time and period of a timer.
.ifndef FROM_C_SetWaitableTimer
	.section .text.SetWaitableTimer,"ax",@progbits
	.globl SetWaitableTimer
	.type SetWaitableTimer,@function
SetWaitableTimer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov ebx, edx
	mov r15, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_threads_byte_3e4068], 0
	je .Lf1218
.Lf1172:
	mov rdi, r14
	call look_up_timer_object
	mov r14, rax
	test r15, r15
	je .Lf11a8
	test ebx, ebx
	js .Lf11a8
	test r14, r14
	je .Lf11a8
	mov r12, qword ptr [r15]
	test r12, r12
	jle .Lf11c7
	lea rsi, [rbp - 40]
	mov rcx, rsi
	call qword ptr [rip + windows_threads_long_3e4060]
	mov r12, qword ptr [r15]
	sub r12, qword ptr [rsi]
	jmp .Lf11ca
.Lf11a8:
	test r14, r14
	mov eax, 6
	mov ebx, 87
	cmove ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
	jmp .Lf120b
.Lf11c7:
	neg r12
.Lf11ca:
	call get_mod_tick_count
	mov ecx, eax
	test r12, r12
	jle .Lf11f3
	add r12, 9999
	movabs rdx, 3777893186295716171
	mov rax, r12
	mul rdx
	shr rdx, 11
	jmp .Lf11f5
.Lf11f3:
	xor edx, edx
.Lf11f5:
	add edx, ecx
	mov dword ptr [r14 + 28], edx
	mov word ptr [r14 + 25], 1
	mov dword ptr [r14 + 32], ebx
	mov eax, 1
.Lf120b:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lf1218:
	lea rdi, [rip + aGetsystemtimea]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_threads_long_3e4060], rax
	mov byte ptr [rip + windows_threads_byte_3e4068], 1
	jmp .Lf1172
	.size SetWaitableTimer, . - SetWaitableTimer
.endif

// Looks up a handle and accepts only timers.
.ifndef FROM_C_look_up_timer_object
	.section .text.look_up_timer_object,"ax",@progbits
	.globl look_up_timer_object
	.type look_up_timer_object,@function
look_up_timer_object:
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
	.byte 0x78,0x26
	mov eax, ecx
	lea rcx, [rip + data_3e3860]
	mov rcx, qword ptr [rcx + 8*rax]
	test rcx, rcx
	.byte 0x74,0x12
	.size look_up_timer_object, . - look_up_timer_object
.endif

// Returns the object if it carries the timer tag.
.ifndef FROM_C_check_timer_object_tag
	.section .text.check_timer_object_tag,"ax",@progbits
	.globl check_timer_object_tag
	.type check_timer_object_tag,@function
check_timer_object_tag:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp dword ptr [rcx], 1448083459
	cmove rax, rcx
	pop rbp
	ret
	.globl inside_f1299
inside_f1299:
	xor eax, eax
	.size check_timer_object_tag, . - check_timer_object_tag
.endif

// Does nothing.
.ifndef FROM_C_empty_timer_lookup_stub
	.section .text.empty_timer_lookup_stub,"ax",@progbits
	.globl empty_timer_lookup_stub
	.type empty_timer_lookup_stub,@function
empty_timer_lookup_stub:
	ret
	.size empty_timer_lookup_stub, . - empty_timer_lookup_stub
.endif

// Passes three arguments to the timer setter.
.ifndef FROM_C_forward_set_timer
	.section .text.forward_set_timer,"ax",@progbits
	.globl forward_set_timer
	.type forward_set_timer,@function
forward_set_timer:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp SetWaitableTimer
	.size forward_set_timer, . - forward_set_timer
.endif

// Stops a waitable timer.
.ifndef FROM_C_CancelWaitableTimer
	.section .text.CancelWaitableTimer,"ax",@progbits
	.globl CancelWaitableTimer
	.type CancelWaitableTimer,@function
CancelWaitableTimer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call look_up_timer_object
	test rax, rax
	je .Lf12c0
	mov byte ptr [rax + 25], 0
	xor r14d, r14d
	jmp .Lf12c6
.Lf12c0:
	mov r14d, 6
.Lf12c6:
	xor ebx, ebx
	test rax, rax
	setne bl
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size CancelWaitableTimer, . - CancelWaitableTimer
.endif

// Converts the name and creates a timer.
.ifndef FROM_C_CreateWaitableTimerA
	.section .text.CreateWaitableTimerA,"ax",@progbits
	.globl CreateWaitableTimerA
	.type CreateWaitableTimerA,@function
CreateWaitableTimerA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 536
	mov ebx, esi
	xor r14d, r14d
	test rdx, rdx
	je .Lf1322
	lea r15, [rbp - 552]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, r15
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	cmovg r14, r15
.Lf1322:
	mov qword ptr [rbp - 32], r14
	mov esi, ebx
	mov rdx, r14
	call inside_f0fdb
	add rsp, 536
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size CreateWaitableTimerA, . - CreateWaitableTimerA
.endif

// Opens a named event.
.ifndef FROM_C_OpenEventW
	.section .text.OpenEventW,"ax",@progbits
	.globl OpenEventW
	.type OpenEventW,@function
OpenEventW:
	push rbp
	mov rbp, rsp
	mov edi, 1448083459
	mov rsi, rdx
	pop rbp
	jmp inside_f0d5b
	.size OpenEventW, . - OpenEventW
.endif

// Creates an event from flag bits, wide name.
.ifndef FROM_C_CreateEventExW
	.section .text.CreateEventExW,"ax",@progbits
	.globl CreateEventExW
	.type CreateEventExW,@function
CreateEventExW:
	push rbp
	mov rbp, rsp
	mov rcx, rsi
	mov esi, edx
	and esi, 1
	and edx, 2
	pop rbp
	jmp create_event_object
	.size CreateEventExW, . - CreateEventExW
.endif

// Creates an event from flag bits, narrow name.
.ifndef FROM_C_CreateEventExA
	.section .text.CreateEventExA,"ax",@progbits
	.globl CreateEventExA
	.type CreateEventExA,@function
CreateEventExA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 536
	mov ebx, edx
	test rsi, rsi
	je .Lf13ab
	mov rdx, rsi
	xor r14d, r14d
	lea r15, [rbp - 552]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, r15
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	cmovg r14, r15
	jmp .Lf13ae
.Lf13ab:
	xor r14d, r14d
.Lf13ae:
	mov qword ptr [rbp - 32], r14
	mov esi, ebx
	and esi, 1
	and ebx, 2
	mov edx, ebx
	mov rcx, r14
	call create_event_object
	add rsp, 536
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size CreateEventExA, . - CreateEventExA
.endif

// Sets an event and resets it again.
.ifndef FROM_C_PulseEvent
	.section .text.PulseEvent,"ax",@progbits
	.globl PulseEvent
	.type PulseEvent,@function
PulseEvent:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call SetEvent
	test eax, eax
	je .Lf13fe
	xor edi, edi
	call give_mods_frame_turn
	mov rdi, rbx
	call ResetEvent
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	setne al
	jmp .Lf1400
.Lf13fe:
	xor eax, eax
.Lf1400:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size PulseEvent, . - PulseEvent
.endif

// Creates a mutex from flag bits, wide name.
.ifndef FROM_C_CreateMutexExW
	.section .text.CreateMutexExW,"ax",@progbits
	.globl CreateMutexExW
	.type CreateMutexExW,@function
CreateMutexExW:
	push rbp
	mov rbp, rsp
	mov rax, rsi
	and edx, 1
	mov esi, edx
	mov rdx, rax
	pop rbp
	jmp create_mutex_object
	.size CreateMutexExW, . - CreateMutexExW
.endif

// Creates a mutex from flag bits, narrow name.
.ifndef FROM_C_CreateMutexExA
	.section .text.CreateMutexExA,"ax",@progbits
	.globl CreateMutexExA
	.type CreateMutexExA,@function
CreateMutexExA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 536
	mov ebx, edx
	test rsi, rsi
	je .Lf1462
	mov rdx, rsi
	xor r14d, r14d
	lea r15, [rbp - 552]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, r15
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	cmovg r14, r15
	jmp .Lf1465
.Lf1462:
	xor r14d, r14d
.Lf1465:
	mov qword ptr [rbp - 32], r14
	and ebx, 1
	mov esi, ebx
	mov rdx, r14
	call create_mutex_object
	add rsp, 536
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size CreateMutexExA, . - CreateMutexExA
.endif

// Opens a named mutex, wide name.
.ifndef FROM_C_OpenMutexW
	.section .text.OpenMutexW,"ax",@progbits
	.globl OpenMutexW
	.type OpenMutexW,@function
OpenMutexW:
	push rbp
	mov rbp, rsp
	mov edi, 1448083458
	mov rsi, rdx
	pop rbp
	jmp inside_f0d5b
	.size OpenMutexW, . - OpenMutexW
.endif

// Opens a named mutex, narrow name.
.ifndef FROM_C_OpenMutexA
	.section .text.OpenMutexA,"ax",@progbits
	.globl OpenMutexA
	.type OpenMutexA,@function
OpenMutexA:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 528
	xor ebx, ebx
	test rdx, rdx
	je .Lf14d2
	lea r14, [rbp - 544]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, r14
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	cmovg rbx, r14
.Lf14d2:
	mov qword ptr [rbp - 24], rbx
	mov edi, 1448083458
	mov rsi, rbx
	call inside_f0d5b
	add rsp, 528
	pop rbx
	pop r14
	pop rbp
	ret
	.size OpenMutexA, . - OpenMutexA
.endif

// Creates or reopens a named semaphore.
.ifndef FROM_C_create_semaphore_object
	.section .text.create_semaphore_object,"ax",@progbits
	.globl create_semaphore_object
	.type create_semaphore_object,@function
create_semaphore_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp esi, edx
	jg .Lf155c
	mov r14d, esi
	test esi, esi
	js .Lf155c
	mov ebx, edx
	test edx, edx
	jle .Lf155c
	mov r13, rcx
	test rcx, rcx
	je .Lf156d
	cmp word ptr [r13], 0
	je .Lf156d
	mov rdi, r13
	call find_object_by_name
	test rax, rax
	je .Lf156d
	cmp dword ptr [rax], 1448083466
	jne .Lf1674
	mov rdi, rax
	call add_handle_for_object
	test rax, rax
	je .Lf15ce
	mov rbx, rax
	call get_current_thread_block
	mov dword ptr [rax + 7820], 183
	jmp .Lf15d0
.Lf155c:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lf15ce
.Lf156d:
	mov edi, 32
	call malloc
	test rax, rax
	je .Lf15bf
	mov r15, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 8], xmm0
	mov qword ptr [rax + 24], 0
	movabs rax, 5743050762
	mov qword ptr [r15], rax
	xor eax, eax
	lea r12, [rip + data_3e3860]
.Lf15a4:
	cmp qword ptr [rax + r12], 0
	je .Lf15e2
	add rax, 8
	cmp rax, 2048
	jne .Lf15a4
	mov rdi, r15
	call free
.Lf15bf:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
.Lf15ce:
	xor ebx, ebx
.Lf15d0:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf15e2:
	mov qword ptr [rax + r12], r15
	test r13, r13
	je .Lf163b
	cmp word ptr [r13], 0
	je .Lf163b
	mov qword ptr [rbp - 48], r13
	mov rdi, r13
	call skip_object_name_prefix
	xor r13d, r13d
.Lf1602:
	cmp word ptr [rax + r13], 0
	lea r13, [r13 + 2]
	jne .Lf1602
	mov rdi, r13
	call malloc
	mov qword ptr [r15 + 16], rax
	test rax, rax
	mov rdi, qword ptr [rbp - 48]
	je .Lf163b
	mov qword ptr [rbp - 48], rax
	call skip_object_name_prefix
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rax
	mov rdx, r13
	call memcpy_import
.Lf163b:
	mov dword ptr [r15 + 24], r14d
	mov dword ptr [r15 + 28], ebx
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, 256
	xor ebx, ebx
.Lf1659:
	cmp qword ptr [r12], r15
	je .Lf1688
	add rax, 4
	add r12, 8
	cmp rax, 1280
	jne .Lf1659
	jmp .Lf15d0
.Lf1674:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	jmp .Lf15ce
.Lf1688:
	mov rbx, rax
	jmp .Lf15d0
	.size create_semaphore_object, . - create_semaphore_object
.endif

// Converts the name and creates a semaphore.
.ifndef FROM_C_CreateSemaphoreA
	.section .text.CreateSemaphoreA,"ax",@progbits
	.globl CreateSemaphoreA
	.type CreateSemaphoreA,@function
CreateSemaphoreA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 528
	mov ebx, edx
	mov r14d, esi
	xor r15d, r15d
	test rcx, rcx
	je .Lf16d9
	lea r12, [rbp - 560]
	mov edi, 65001
	xor esi, esi
	mov rdx, rcx
	mov ecx, 4294967295
	mov r8, r12
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	cmovg r15, r12
.Lf16d9:
	mov qword ptr [rbp - 40], r15
	mov esi, r14d
	mov edx, ebx
	mov rcx, r15
	call create_semaphore_object
	add rsp, 528
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size CreateSemaphoreA, . - CreateSemaphoreA
.endif

// Forwards a wide name semaphore creation.
.ifndef FROM_C_CreateSemaphoreW
	.section .text.CreateSemaphoreW,"ax",@progbits
	.globl CreateSemaphoreW
	.type CreateSemaphoreW,@function
CreateSemaphoreW:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp create_semaphore_object
	.size CreateSemaphoreW, . - CreateSemaphoreW
.endif

// Opens a named semaphore, wide name.
.ifndef FROM_C_OpenSemaphoreW
	.section .text.OpenSemaphoreW,"ax",@progbits
	.globl OpenSemaphoreW
	.type OpenSemaphoreW,@function
OpenSemaphoreW:
	push rbp
	mov rbp, rsp
	mov edi, 1448083466
	mov rsi, rdx
	pop rbp
	jmp inside_f0d5b
	.size OpenSemaphoreW, . - OpenSemaphoreW
.endif

// Opens a named semaphore, narrow name.
.ifndef FROM_C_OpenSemaphoreA
	.section .text.OpenSemaphoreA,"ax",@progbits
	.globl OpenSemaphoreA
	.type OpenSemaphoreA,@function
OpenSemaphoreA:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 528
	xor ebx, ebx
	test rdx, rdx
	je .Lf1752
	lea r14, [rbp - 544]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, r14
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	cmovg rbx, r14
.Lf1752:
	mov qword ptr [rbp - 24], rbx
	mov edi, 1448083466
	mov rsi, rbx
	call inside_f0d5b
	add rsp, 528
	pop rbx
	pop r14
	pop rbp
	ret
	.size OpenSemaphoreA, . - OpenSemaphoreA
.endif

// Waits until a value at an address changes or time runs out.
.ifndef FROM_C_WaitOnAddress
	.section .text.WaitOnAddress,"ax",@progbits
	.globl WaitOnAddress
	.type WaitOnAddress,@function
WaitOnAddress:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	lea rax, [rbp - 40]
	mov qword ptr [rax], rdi
	mov qword ptr [rax + 8], rsi
	mov qword ptr [rax + 16], rdx
	lea rdi, [rip + has_address_value_changed]
	mov rsi, rax
	mov edx, ecx
	call wait_until_condition_true
	mov ebx, eax
	xor eax, eax
	test bl, bl
	mov r14d, 1460
	cmovne r14d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	movzx eax, bl
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size WaitOnAddress, . - WaitOnAddress
.endif

// Compares the watched value with the old one.
.ifndef FROM_C_has_address_value_changed
	.section .text.has_address_value_changed,"ax",@progbits
	.globl has_address_value_changed
	.type has_address_value_changed,@function
has_address_value_changed:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	mov rsi, qword ptr [rdi + 8]
	mov rdx, qword ptr [rdi + 16]
	mov rdi, rax
	call strncasecmp
	test eax, eax
	setne al
	pop rbp
	ret
	.size has_address_value_changed, . - has_address_value_changed
.endif

// Does nothing because waiters poll.
.ifndef FROM_C_WakeByAddressSingle
	.section .text.WakeByAddressSingle,"ax",@progbits
	.globl WakeByAddressSingle
	.type WakeByAddressSingle,@function
WakeByAddressSingle:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size WakeByAddressSingle, . - WakeByAddressSingle
.endif

// Does nothing because waiters poll.
.ifndef FROM_C_WakeByAddressAll
	.section .text.WakeByAddressAll,"ax",@progbits
	.globl WakeByAddressAll
	.type WakeByAddressAll,@function
WakeByAddressAll:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size WakeByAddressAll, . - WakeByAddressAll
.endif

// Clears a list head.
.ifndef FROM_C_InitializeSListHead
	.section .text.InitializeSListHead,"ax",@progbits
	.globl InitializeSListHead
	.type InitializeSListHead,@function
InitializeSListHead:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.size InitializeSListHead, . - InitializeSListHead
.endif

// Empties the list and returns its first entry.
.ifndef FROM_C_InterlockedFlushSList
	.section .text.InterlockedFlushSList,"ax",@progbits
	.globl InterlockedFlushSList
	.type InterlockedFlushSList,@function
InterlockedFlushSList:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 8]
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.size InterlockedFlushSList, . - InterlockedFlushSList
.endif

// Pushes one entry onto the list.
.ifndef FROM_C_InterlockedPushEntrySList
	.section .text.InterlockedPushEntrySList,"ax",@progbits
	.globl InterlockedPushEntrySList
	.type InterlockedPushEntrySList,@function
InterlockedPushEntrySList:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rsi], rax
	mov qword ptr [rdi + 8], rsi
	inc word ptr [rdi]
	pop rbp
	ret
	.size InterlockedPushEntrySList, . - InterlockedPushEntrySList
.endif

// Pushes a chain of entries onto the list.
.ifndef FROM_C_InterlockedPushListSListEx
	.section .text.InterlockedPushListSListEx,"ax",@progbits
	.globl InterlockedPushListSListEx
	.type InterlockedPushListSListEx,@function
InterlockedPushListSListEx:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rdx], rax
	mov qword ptr [rdi + 8], rsi
	add word ptr [rdi], cx
	pop rbp
	ret
	.size InterlockedPushListSListEx, . - InterlockedPushListSListEx
.endif

// Pops the first entry if there is one.
.ifndef FROM_C_InterlockedPopEntrySList
	.section .text.InterlockedPopEntrySList,"ax",@progbits
	.globl InterlockedPopEntrySList
	.type InterlockedPopEntrySList,@function
InterlockedPopEntrySList:
	mov rax, qword ptr [rdi + 8]
	test rax, rax
	.byte 0x74,0x0f
	.size InterlockedPopEntrySList, . - InterlockedPopEntrySList
.endif

// Unlinks the first entry and lowers the count.
.ifndef FROM_C_remove_first_list_entry
	.section .text.remove_first_list_entry,"ax",@progbits
	.globl remove_first_list_entry
	.type remove_first_list_entry,@function
remove_first_list_entry:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rax]
	mov qword ptr [rdi + 8], rcx
	dec word ptr [rdi]
	pop rbp
	.globl inside_f1848
inside_f1848:
	ret
	.size remove_first_list_entry, . - remove_first_list_entry
.endif

// Waits for the lock and takes it for writing.
.ifndef FROM_C_AcquireSRWLockExclusive
	.section .text.AcquireSRWLockExclusive,"ax",@progbits
	.globl AcquireSRWLockExclusive
	.type AcquireSRWLockExclusive,@function
AcquireSRWLockExclusive:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call wait_for_exclusive_lock
	mov qword ptr [rbx], 1
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size AcquireSRWLockExclusive, . - AcquireSRWLockExclusive
.endif

// Waits until a lock is free, logging when waiting is impossible.
.ifndef FROM_C_wait_for_exclusive_lock
	.section .text.wait_for_exclusive_lock,"ax",@progbits
	.globl wait_for_exclusive_lock
	.type wait_for_exclusive_lock,@function
wait_for_exclusive_lock:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + is_lock_free]
	mov rsi, rbx
	mov edx, 4294967295
	call wait_until_condition_true
	test al, al
	jne .Lf18a0
	cmp qword ptr [rbx], 0
	je .Lf18a0
	lea rdi, [rip + aLockTakenWhere]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp write_log_line_cc1cc
.Lf18a0:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size wait_for_exclusive_lock, . - wait_for_exclusive_lock
.endif

// Tests that a lock word is zero.
.ifndef FROM_C_is_lock_free
	.section .text.is_lock_free,"ax",@progbits
	.globl is_lock_free
	.type is_lock_free,@function
is_lock_free:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rdi], 0
	sete al
	pop rbp
	ret
	.size is_lock_free, . - is_lock_free
.endif

// Zeroes a lock word.
.ifndef FROM_C_InitializeSRWLock
	.section .text.InitializeSRWLock,"ax",@progbits
	.globl InitializeSRWLock
	.type InitializeSRWLock,@function
InitializeSRWLock:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi], 0
	pop rbp
	ret
	.size InitializeSRWLock, . - InitializeSRWLock
.endif

// Zeroes a lock word to release it.
.ifndef FROM_C_ReleaseSRWLockExclusive
	.section .text.ReleaseSRWLockExclusive,"ax",@progbits
	.globl ReleaseSRWLockExclusive
	.type ReleaseSRWLockExclusive,@function
ReleaseSRWLockExclusive:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi], 0
	pop rbp
	ret
	.size ReleaseSRWLockExclusive, . - ReleaseSRWLockExclusive
.endif

// Runs an initialisation callback once.
.ifndef FROM_C_InitOnceExecuteOnce
	.section .text.InitOnceExecuteOnce,"ax",@progbits
	.globl InitOnceExecuteOnce
	.type InitOnceExecuteOnce,@function
InitOnceExecuteOnce:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rcx
	mov r12, rdx
	mov r15, rsi
	mov r14, rdi
	mov qword ptr [rbp - 48], 0
	lea r13, [rbp - 52]
	xor esi, esi
	mov rdx, r13
	call InitOnceBeginInitialize
	cmp dword ptr [r13], 0
	je .Lf1934
	lea r8, [rbp - 48]
	mov rcx, r14
	mov rdx, r12
	call r15
	mov r15d, eax
	cmp qword ptr [r14], 1
	jne .Lf193b
	mov rax, qword ptr [rbp - 48]
	or rax, 2
	xor ecx, ecx
	test r15d, r15d
	cmovne rcx, rax
	mov qword ptr [r14], rcx
	jmp .Lf194a
.Lf1934:
	mov eax, 1
	jmp .Lf1966
.Lf193b:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Lf194a:
	test rbx, rbx
	je .Lf195e
	test r15d, r15d
	je .Lf195e
	mov rax, qword ptr [r14]
	and rax, -4
	mov qword ptr [rbx], rax
.Lf195e:
	xor eax, eax
	test r15d, r15d
	setne al
.Lf1966:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size InitOnceExecuteOnce, . - InitOnceExecuteOnce
.endif

// Claims a one time initialisation or returns its result.
.ifndef FROM_C_InitOnceBeginInitialize
	.section .text.InitOnceBeginInitialize,"ax",@progbits
	.globl InitOnceBeginInitialize
	.type InitOnceBeginInitialize,@function
InitOnceBeginInitialize:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rcx
	mov r12, rdx
	mov r15d, esi
	mov r14, rdi
	mov rcx, qword ptr [rdi]
	test r15b, 3
	jne .Lf19b2
	cmp rcx, 1
	jne .Lf19b2
	lea rdi, [rip + is_init_once_settled]
	mov rsi, r14
	mov edx, 4294967295
	call wait_until_condition_true
	mov rcx, qword ptr [r14]
.Lf19b2:
	test r12, r12
	je .Lf19c3
	xor eax, eax
	test cl, 2
	sete al
	mov dword ptr [r12], eax
.Lf19c3:
	test cl, 2
	jne .Lf19dc
	test r15b, 1
	jne .Lf19ef
	mov qword ptr [r14], 1
	mov eax, 1
	jmp .Lf1a00
.Lf19dc:
	mov eax, 1
	test rbx, rbx
	je .Lf1a00
	and rcx, -4
	mov qword ptr [rbx], rcx
	jmp .Lf1a00
.Lf19ef:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 31
	xor eax, eax
.Lf1a00:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size InitOnceBeginInitialize, . - InitOnceBeginInitialize
.endif

// Stores the result and state of a one time initialisation.
.ifndef FROM_C_InitOnceComplete
	.section .text.InitOnceComplete,"ax",@progbits
	.globl InitOnceComplete
	.type InitOnceComplete,@function
InitOnceComplete:
	cmp qword ptr [rdi], 1
	.byte 0x75,0x17
	or rdx, 2
	xor eax, eax
	test sil, 4
	cmove rax, rdx
	mov qword ptr [rdi], rax
	mov eax, 1
	ret
	.size InitOnceComplete, . - InitOnceComplete
.endif

// Sets the bad parameter error.
.ifndef FROM_C_report_bad_init_once_completion
	.section .text.report_bad_init_once_completion,"ax",@progbits
	.globl report_bad_init_once_completion
	.type report_bad_init_once_completion,@function
report_bad_init_once_completion:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size report_bad_init_once_completion, . - report_bad_init_once_completion
.endif

// Tests that initialisation is no longer pending.
.ifndef FROM_C_is_init_once_settled
	.section .text.is_init_once_settled,"ax",@progbits
	.globl is_init_once_settled
	.type is_init_once_settled,@function
is_init_once_settled:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	cmp rax, 1
	setne al
	pop rbp
	ret
	.size is_init_once_settled, . - is_init_once_settled
.endif

// Converts the name and creates an event.
.ifndef FROM_C_CreateEventA
	.section .text.CreateEventA,"ax",@progbits
	.globl CreateEventA
	.type CreateEventA,@function
CreateEventA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 528
	mov ebx, edx
	mov r14d, esi
	xor r15d, r15d
	test rcx, rcx
	je .Lf1a96
	lea r12, [rbp - 560]
	mov edi, 65001
	xor esi, esi
	mov rdx, rcx
	mov ecx, 4294967295
	mov r8, r12
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	cmovg r15, r12
.Lf1a96:
	mov qword ptr [rbp - 40], r15
	mov esi, r14d
	mov edx, ebx
	mov rcx, r15
	call create_event_object
	add rsp, 528
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size CreateEventA, . - CreateEventA
.endif

// Waits for writers and adds a reader.
.ifndef FROM_C_AcquireSRWLockShared
	.section .text.AcquireSRWLockShared,"ax",@progbits
	.globl AcquireSRWLockShared
	.type AcquireSRWLockShared,@function
AcquireSRWLockShared:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + is_lock_without_writer]
	mov rsi, rbx
	mov edx, 4294967295
	call wait_until_condition_true
	mov rcx, qword ptr [rbx]
	test al, al
	jne .Lf1af3
	mov eax, ecx
	and eax, 1
	je .Lf1af3
	lea rdi, [rip + aLockTakenWhere]
	xor eax, eax
	call write_log_line_cc1cc
	mov rcx, qword ptr [rbx]
.Lf1af3:
	add rcx, 2
	mov qword ptr [rbx], rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size AcquireSRWLockShared, . - AcquireSRWLockShared
.endif

// Tests the writer bit of a lock.
.ifndef FROM_C_is_lock_without_writer
	.section .text.is_lock_without_writer,"ax",@progbits
	.globl is_lock_without_writer
	.type is_lock_without_writer,@function
is_lock_without_writer:
	push rbp
	mov rbp, rsp
	test qword ptr [rdi], 1
	sete al
	pop rbp
	ret
	.size is_lock_without_writer, . - is_lock_without_writer
.endif

// Removes one reader from a lock.
.ifndef FROM_C_ReleaseSRWLockShared
	.section .text.ReleaseSRWLockShared,"ax",@progbits
	.globl ReleaseSRWLockShared
	.type ReleaseSRWLockShared,@function
ReleaseSRWLockShared:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	cmp rax, 2
	jb .Lf1b25
	add rax, -2
	mov qword ptr [rdi], rax
.Lf1b25:
	pop rbp
	ret
	.size ReleaseSRWLockShared, . - ReleaseSRWLockShared
.endif

// Clears a critical section.
.ifndef FROM_C_InitializeCriticalSection
	.section .text.InitializeCriticalSection,"ax",@progbits
	.globl InitializeCriticalSection
	.type InitializeCriticalSection,@function
InitializeCriticalSection:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi], 0
	mov dword ptr [rdi + 8], 4294967295
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 12], xmm0
	movups xmmword ptr [rdi + 24], xmm0
	pop rbp
	ret
	.size InitializeCriticalSection, . - InitializeCriticalSection
.endif

// Clears a critical section and returns success.
.ifndef FROM_C_InitializeCriticalSectionAndSpinCount
	.section .text.InitializeCriticalSectionAndSpinCount,"ax",@progbits
	.globl InitializeCriticalSectionAndSpinCount
	.type InitializeCriticalSectionAndSpinCount,@function
InitializeCriticalSectionAndSpinCount:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi], 0
	mov dword ptr [rdi + 8], 4294967295
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 12], xmm0
	movups xmmword ptr [rdi + 24], xmm0
	mov eax, 1
	pop rbp
	ret
	.size InitializeCriticalSectionAndSpinCount, . - InitializeCriticalSectionAndSpinCount
.endif

// Clears a critical section and returns success.
.ifndef FROM_C_InitializeCriticalSectionEx
	.section .text.InitializeCriticalSectionEx,"ax",@progbits
	.globl InitializeCriticalSectionEx
	.type InitializeCriticalSectionEx,@function
InitializeCriticalSectionEx:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi], 0
	mov dword ptr [rdi + 8], 4294967295
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 12], xmm0
	movups xmmword ptr [rdi + 24], xmm0
	mov eax, 1
	pop rbp
	ret
	.size InitializeCriticalSectionEx, . - InitializeCriticalSectionEx
.endif

// Takes a critical section, counting recursion.
.ifndef FROM_C_EnterCriticalSection
	.section .text.EnterCriticalSection,"ax",@progbits
	.globl EnterCriticalSection
	.type EnterCriticalSection,@function
EnterCriticalSection:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov r14, qword ptr [rdi + 16]
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	cmp r14, rax
	je .Lf1bbc
	lea rdi, [rbx + 16]
	call wait_for_exclusive_lock
	mov dword ptr [rbx + 12], 0
.Lf1bbc:
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	mov qword ptr [rbx + 16], rax
	inc dword ptr [rbx + 12]
	pop rbx
	pop r14
	pop rbp
	ret
	.size EnterCriticalSection, . - EnterCriticalSection
.endif

// Takes a critical section only if free or owned.
.ifndef FROM_C_TryEnterCriticalSection
	.section .text.TryEnterCriticalSection,"ax",@progbits
	.globl TryEnterCriticalSection
	.type TryEnterCriticalSection,@function
TryEnterCriticalSection:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call throttle_busy_polling_thread
	mov r14, qword ptr [rbx + 16]
	test r14, r14
	je .Lf1bfd
	call get_current_thread_block
	mov ecx, dword ptr [rax + 7816]
	xor eax, eax
	cmp r14, rcx
	jne .Lf1c0a
.Lf1bfd:
	mov rdi, rbx
	call EnterCriticalSection
	mov eax, 1
.Lf1c0a:
	pop rbx
	pop r14
	pop rbp
	ret
	.size TryEnterCriticalSection, . - TryEnterCriticalSection
.endif

// Lowers the recursion count and releases at zero.
.ifndef FROM_C_LeaveCriticalSection
	.section .text.LeaveCriticalSection,"ax",@progbits
	.globl LeaveCriticalSection
	.type LeaveCriticalSection,@function
LeaveCriticalSection:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rdi + 12]
	lea ecx, [rax - 1]
	mov dword ptr [rdi + 12], ecx
	cmp eax, 1
	jg .Lf1c30
	mov qword ptr [rdi + 16], 0
	mov dword ptr [rdi + 12], 0
.Lf1c30:
	pop rbp
	ret
	.size LeaveCriticalSection, . - LeaveCriticalSection
.endif

// Clears a critical section.
.ifndef FROM_C_DeleteCriticalSection
	.section .text.DeleteCriticalSection,"ax",@progbits
	.globl DeleteCriticalSection
	.type DeleteCriticalSection,@function
DeleteCriticalSection:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdi], 0
	mov dword ptr [rdi + 8], 4294967295
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 12], xmm0
	movups xmmword ptr [rdi + 24], xmm0
	pop rbp
	ret
	.size DeleteCriticalSection, . - DeleteCriticalSection
.endif

// Raises the condition counter to wake waiters.
.ifndef FROM_C_WakeConditionVariable
	.section .text.WakeConditionVariable,"ax",@progbits
	.globl WakeConditionVariable
	.type WakeConditionVariable,@function
WakeConditionVariable:
	push rbp
	mov rbp, rsp
	inc qword ptr [rdi]
	pop rbp
	ret
	.size WakeConditionVariable, . - WakeConditionVariable
.endif

// Releases a lock and waits for the condition counter.
.ifndef FROM_C_SleepConditionVariableSRW
	.section .text.SleepConditionVariableSRW,"ax",@progbits
	.globl SleepConditionVariableSRW
	.type SleepConditionVariableSRW,@function
SleepConditionVariableSRW:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rsi
	lea rsi, [rbp - 32]
	mov qword ptr [rsi], rdi
	mov rax, qword ptr [rdi]
	mov qword ptr [rsi + 8], rax
	mov qword ptr [rbx], 0
	lea rdi, [rip + has_condition_been_signalled]
	call wait_until_condition_true
	mov r14d, eax
	mov rdi, rbx
	call wait_for_exclusive_lock
	mov qword ptr [rbx], 1
	xor eax, eax
	test r14b, r14b
	mov ebx, 1460
	cmovne ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	movzx eax, r14b
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size SleepConditionVariableSRW, . - SleepConditionVariableSRW
.endif

// Tests whether the condition counter moved.
.ifndef FROM_C_has_condition_been_signalled
	.section .text.has_condition_been_signalled,"ax",@progbits
	.globl has_condition_been_signalled
	.type has_condition_been_signalled,@function
has_condition_been_signalled:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi]
	mov rax, qword ptr [rax]
	cmp rax, qword ptr [rdi + 8]
	setne al
	pop rbp
	ret
	.size has_condition_been_signalled, . - has_condition_been_signalled
.endif

// Leaves a critical section and waits for the condition.
.ifndef FROM_C_SleepConditionVariableCS
	.section .text.SleepConditionVariableCS,"ax",@progbits
	.globl SleepConditionVariableCS
	.type SleepConditionVariableCS,@function
SleepConditionVariableCS:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov qword ptr [rbp - 32], rdi
	mov rax, qword ptr [rdi]
	mov qword ptr [rbp - 24], rax
	mov eax, dword ptr [rsi + 12]
	lea ecx, [rax - 1]
	mov dword ptr [rsi + 12], ecx
	cmp eax, 1
	jg .Lf1d09
	mov qword ptr [rbx + 16], 0
	mov dword ptr [rbx + 12], 0
.Lf1d09:
	lea rdi, [rip + has_condition_been_signalled]
	lea rsi, [rbp - 32]
	call wait_until_condition_true
	mov r14d, eax
	mov rdi, rbx
	call EnterCriticalSection
	xor eax, eax
	test r14b, r14b
	mov ebx, 1460
	cmovne ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	movzx eax, r14b
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size SleepConditionVariableCS, . - SleepConditionVariableCS
.endif
