// The exact code of modhost/threads.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Forwards the second argument to a runtime helper with zero.
.ifndef FROM_C_lock_from_second_argument
	.section .text.lock_from_second_argument,"ax",@progbits
	.globl lock_from_second_argument
	.type lock_from_second_argument,@function
lock_from_second_argument:
	push rbp
	mov rbp, rsp
	mov rdi, rsi
	xor esi, esi
	pop rbp
	jmp create_script_routine
	nop
	.size lock_from_second_argument, . - lock_from_second_argument
.endif

// Forwards one argument to a runtime helper.
.ifndef FROM_C_forward_wait_helper
	.section .text.forward_wait_helper,"ax",@progbits
	.globl forward_wait_helper
	.type forward_wait_helper,@function
forward_wait_helper:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp wait_in_script_routine
	int3
	int3
	int3
	int3
	int3
	int3
	.size forward_wait_helper, . - forward_wait_helper
.endif

// Atomically exchanges two related fields of a record, ordering by their old values.
.ifndef FROM_C_swap_shared_state_pair
	.section .text.swap_shared_state_pair,"ax",@progbits
	.globl swap_shared_state_pair
	.type swap_shared_state_pair,@function
swap_shared_state_pair:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rdi + 12]
	mov rcx, qword ptr [rdi + 16]
	cmp eax, edx
	jle .Lffa7
	mov eax, dword ptr [rdi + 8]
	lock
	cmpxchg dword ptr [rcx + 12], esi
	jne .Lffbf
	mov rcx, qword ptr [rdi + 16]
	mov eax, dword ptr [rdi + 12]
	lock
	cmpxchg dword ptr [rcx + 16], edx
	jmp .Lffba
.Lffa7:
	lock
	cmpxchg dword ptr [rcx + 16], edx
	jne .Lffbf
	mov rcx, qword ptr [rdi + 16]
	mov eax, dword ptr [rdi + 8]
	lock
	cmpxchg dword ptr [rcx + 12], esi
.Lffba:
	sete al
	pop rbp
	ret
.Lffbf:
	xor eax, eax
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size swap_shared_state_pair, . - swap_shared_state_pair
.endif

// Exported wrapper that forwards two arguments to the lock helper.
.ifndef FROM_C_export_lock_wrapper
	.section .text.export_lock_wrapper,"ax",@progbits
	.globl export_lock_wrapper
	.type export_lock_wrapper,@function
export_lock_wrapper:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp lock_from_second_argument
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_lock_wrapper, . - export_lock_wrapper
.endif

// Exported wrapper around the wait helper.
.ifndef FROM_C_export_wait_wrapper
	.section .text.export_wait_wrapper,"ax",@progbits
	.globl export_wait_wrapper
	.type export_wait_wrapper,@function
export_wait_wrapper:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call close_draw_recording_list
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp forward_wait_helper
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_wait_wrapper, . - export_wait_wrapper
.endif

// Waits the given milliseconds and tells whether the host should keep running.
.ifndef FROM_C_sleep_or_keep_waiting
	.section .text.sleep_or_keep_waiting,"ax",@progbits
	.globl sleep_or_keep_waiting
	.type sleep_or_keep_waiting,@function
sleep_or_keep_waiting:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp wait_in_script_routine
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size sleep_or_keep_waiting, . - sleep_or_keep_waiting
.endif

// Yields once and tells whether the host should keep running.
.ifndef FROM_C_sleep_zero_and_check
	.section .text.sleep_zero_and_check,"ax",@progbits
	.globl sleep_zero_and_check
	.type sleep_zero_and_check,@function
sleep_zero_and_check:
	push rbp
	mov rbp, rsp
	xor edi, edi
	pop rbp
	jmp sleep_or_keep_waiting
	int3
	.size sleep_zero_and_check, . - sleep_zero_and_check
.endif
