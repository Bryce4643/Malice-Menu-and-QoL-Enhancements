// The exact code of modhost/script_threads.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Clears the flag that marks the frame hook as running.
.ifndef FROM_C_clear_frame_hook_busy_flag
	.section .text.clear_frame_hook_busy_flag,"ax",@progbits
	.globl clear_frame_hook_busy_flag
	.type clear_frame_hook_busy_flag,@function
clear_frame_hook_busy_flag:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14d, edi
	call drive_host_startup_state
	mov edi, r14d
	mov rsi, rbx
	mov byte ptr [rip + byte_1bd840], 0
	pop rbx
	pop r14
	pop rbp
	.globl inside_4324
inside_4324:
	mov rax, qword ptr [rip + inside_30]
	cmp rax, 5
	jne .L4336
	jmp hook_pad_read
.L4336:
	mov rax, qword ptr [rip + inside_c0]
	jmp rax
	nop
	.size clear_frame_hook_busy_flag, . - clear_frame_hook_busy_flag
.endif

// Counts a hooked tick, saves thread data, calls the original and restores it.
.ifndef FROM_C_run_hooked_script_tick
	.section .text.run_hooked_script_tick,"ax",@progbits
	.globl run_hooked_script_tick
	.type run_hooked_script_tick,@function
run_hooked_script_tick:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rbx, rdi
	mov r15, qword ptr [rip + inside_18]
	lock
	inc qword ptr [rip + inside_38]
	cmp r15, 1
	je .L54ad
	cmp r15, 7
	jne .L5471
	xor eax, eax
	jmp .L54c8
.L5471:
	mov r12, rsi
	call get_current_frame_value
	mov r14d, eax
	mov rdi, rbx
	call run_guarded_script_tick
	mov edi, r14d
	call restore_frame_usage_mark
	lea rdi, [rbp - 80]
	call get_tick_statistics
	mov rsi, r12
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rip + inside_40], rax
	cmp r15, 2
	jne .L54ad
	xor eax, eax
	jmp .L54c0
.L54ad:
	mov rdi, rsi
	mov rsi, rbx
	call call_routine_with_context
	lock
	inc qword ptr [rip + inside_48]
.L54c0:
	lock
	inc qword ptr [rip + inside_50]
.L54c8:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size run_hooked_script_tick, . - run_hooked_script_tick
.endif

// Passes two arguments straight on to another helper.
.ifndef FROM_C_forward_to_thread_helper
	.section .text.forward_to_thread_helper,"ax",@progbits
	.globl forward_to_thread_helper
	.type forward_to_thread_helper,@function
forward_to_thread_helper:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp run_hook_listeners
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_thread_helper, . - forward_to_thread_helper
.endif

// Runs the host step once when a frame was flagged, guarded against re-entry.
.ifndef FROM_C_run_host_frame_once
	.section .text.run_host_frame_once,"ax",@progbits
	.globl run_host_frame_once
	.type run_host_frame_once,@function
run_host_frame_once:
	xor eax, eax
	xchg byte ptr [rip + byte_480080], al
	test al, al
	je .L5d88
	mov al, 1
	xchg byte ptr [rip + byte_1bd840], al
	test al, al
	je .L5d89
.L5d88:
	ret
.L5d89:
	push rbp
	mov rbp, rsp
	call drive_host_startup_state
	mov byte ptr [rip + byte_1bd840], 0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size run_host_frame_once, . - run_host_frame_once
.endif

// Saves thread data and a value, runs a callback and restores the value.
.ifndef FROM_C_run_call_preserving_value
	.section .text.run_call_preserving_value,"ax",@progbits
	.globl run_call_preserving_value
	.type run_call_preserving_value,@function
run_call_preserving_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov rax, qword ptr [rdi + 8]
	mov r15, qword ptr [rax]
	call get_current_frame_value
	mov r14d, eax
	lea rsi, [rip + on_frame_hook]
	mov rdi, rbx
	call run_function_holding_tick
	test al, al
	je .L5f47
	mov edi, r14d
	call restore_frame_usage_mark
.L5f47:
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rax], r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size run_call_preserving_value, . - run_call_preserving_value
.endif

// Runs a tick routine and schedules itself again.
.ifndef FROM_C_rearm_tick_callback_with_args
	.section .text.rearm_tick_callback_with_args,"ax",@progbits
	.globl rearm_tick_callback_with_args
	.type rearm_tick_callback_with_args,@function
rearm_tick_callback_with_args:
	push rbp
	mov rbp, rsp
	call update_controller_key_mapping
	call check_still_vehicles
	lea rdi, [rip + rearm_tick_callback_with_args]
	xor esi, esi
	pop rbp
	jmp schedule_tick_callback
	nop dword ptr [rax]
	.size rearm_tick_callback_with_args, . - rearm_tick_callback_with_args
.endif

// Repeating task that only reschedules itself.
.ifndef FROM_C_run_repeating_idle_tick
	.section .text.run_repeating_idle_tick,"ax",@progbits
	.globl run_repeating_idle_tick
	.type run_repeating_idle_tick,@function
run_repeating_idle_tick:
	push rbp
	mov rbp, rsp
	call advance_pending_ped_builds
	lea rdi, [rip + run_repeating_idle_tick]
	xor esi, esi
	pop rbp
	jmp schedule_tick_callback
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size run_repeating_idle_tick, . - run_repeating_idle_tick
.endif

// Stores a pointer or value given at setup.
.ifndef FROM_C_set_frame_count_source
	.section .text.set_frame_count_source,"ax",@progbits
	.globl set_frame_count_source
	.type set_frame_count_source,@function
set_frame_count_source:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + long_2084c0], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_frame_count_source, . - set_frame_count_source
.endif

// Keeps the current and previous value of a tick counter.
.ifndef FROM_C_record_latest_tick_number
	.section .text.record_latest_tick_number,"ax",@progbits
	.globl record_latest_tick_number
	.type record_latest_tick_number,@function
record_latest_tick_number:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + int_2084c8]
	mov dword ptr [rip + int_2084cc], eax
	mov dword ptr [rip + int_2084c8], edi
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.globl inside_9420
inside_9420:
	cmp rdx, 2
	jb inside_9621
	cmp qword ptr [rip + long_2084c0], 0
	je inside_9621
	.size record_latest_tick_number, . - record_latest_tick_number
.endif

// Adds a named or wildcard callback to a fixed list of 16 slots.
.ifndef FROM_C_register_named_callback
	.section .text.register_named_callback,"ax",@progbits
	.globl register_named_callback
	.type register_named_callback,@function
register_named_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor eax, eax
	test rdi, rdi
	je .Lc018
	test rsi, rsi
	je .Lc018
	movzx ecx, byte ptr [rdi]
	test ecx, ecx
	je .Lbec1
	cmp ecx, 42
	jne .Lbd74
	cmp byte ptr [rdi + 1], 0
	je .Lbddc
.Lbd74:
	mov r8, -1
	movabs r9, 1125899906842627
	jmp .Lbd9d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lbd90:
	movzx ecx, byte ptr [rdi + r8 + 2]
	inc r8
	test cl, cl
	je .Lbdd2
.Lbd9d:
	lea r10d, [rcx - 48]
	cmp r10b, 11
	jb .Lbd90
	mov r10d, ecx
	and r10b, -33
	add r10b, -65
	cmp r10b, 26
	jb .Lbd90
	movzx ecx, cl
	add ecx, -45
	cmp ecx, 50
	ja .Lc018
	bt r9, rcx
	jb .Lbd90
	jmp .Lc018
.Lbdd2:
	cmp r8, 62
	ja .Lc018
.Lbddc:
	cmp dword ptr [rip + script_threads_int_20d250], 0
	je .Lbec8
	cmp dword ptr [rip + script_threads_int_20d2a8], 0
	je .Lbedd
	cmp dword ptr [rip + script_threads_int_20d300], 0
	je .Lbef2
	cmp dword ptr [rip + script_threads_int_20d358], 0
	je .Lbf07
	cmp dword ptr [rip + script_threads_int_20d3b0], 0
	je .Lbf1c
	cmp dword ptr [rip + script_threads_int_20d408], 0
	je .Lbf31
	cmp dword ptr [rip + script_threads_int_20d460], 0
	je .Lbf46
	cmp dword ptr [rip + script_threads_int_20d4b8], 0
	je .Lbf5b
	cmp dword ptr [rip + script_threads_int_20d510], 0
	je .Lbf6d
	cmp dword ptr [rip + script_threads_int_20d568], 0
	je .Lbf7f
	cmp dword ptr [rip + script_threads_int_20d5c0], 0
	je .Lbf91
	cmp dword ptr [rip + script_threads_int_20d618], 0
	je .Lbfa3
	cmp dword ptr [rip + script_threads_int_20d670], 0
	je .Lbfb5
	cmp dword ptr [rip + script_threads_int_20d6c8], 0
	je .Lbfc7
	cmp dword ptr [rip + script_threads_int_20d720], 0
	je .Lbfd9
	cmp dword ptr [rip + script_threads_int_20d778], 0
	jne .Lc018
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d778]
	jmp .Lbfe9
.Lbec1:
	mov eax, ecx
	jmp .Lc018
.Lbec8:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d250]
	jmp .Lbfe9
.Lbedd:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d2a8]
	jmp .Lbfe9
.Lbef2:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d300]
	jmp .Lbfe9
.Lbf07:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d358]
	jmp .Lbfe9
.Lbf1c:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d3b0]
	jmp .Lbfe9
.Lbf31:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d408]
	jmp .Lbfe9
.Lbf46:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d460]
	jmp .Lbfe9
.Lbf5b:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d4b8]
	jmp .Lbfe9
.Lbf6d:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d510]
	jmp .Lbfe9
.Lbf7f:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d568]
	jmp .Lbfe9
.Lbf91:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d5c0]
	jmp .Lbfe9
.Lbfa3:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d618]
	jmp .Lbfe9
.Lbfb5:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d670]
	jmp .Lbfe9
.Lbfc7:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d6c8]
	jmp .Lbfe9
.Lbfd9:
	mov rax, rdi
	mov rbx, rsi
	mov r14, rdx
	lea r15, [rip + script_threads_int_20d720]
.Lbfe9:
	lea rdi, [r15 + 4]
	mov edx, 63
	mov rsi, rax
	call strncpy
	mov byte ptr [r15 + 67], 0
	mov qword ptr [r15 + 72], rbx
	mov qword ptr [r15 + 80], r14
	mov eax, dword ptr [rip + script_threads_int_20d7d0]
	inc eax
	mov dword ptr [rip + script_threads_int_20d7d0], eax
	mov dword ptr [r15], eax
.Lc018:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size register_named_callback, . - register_named_callback
.endif

// Removes the callback slot with the given id.
.ifndef FROM_C_unregister_callback_by_id
	.section .text.unregister_callback_by_id,"ax",@progbits
	.globl unregister_callback_by_id
	.type unregister_callback_by_id,@function
unregister_callback_by_id:
	test edi, edi
	jle .Lc16c
	cmp dword ptr [rip + script_threads_int_20d250], edi
	jne .Lc04c
	lea rax, [rip + script_threads_int_20d250]
	jmp .Lc15e
.Lc04c:
	cmp dword ptr [rip + script_threads_int_20d2a8], edi
	jne .Lc060
	lea rax, [rip + script_threads_int_20d2a8]
	jmp .Lc15e
.Lc060:
	cmp dword ptr [rip + script_threads_int_20d300], edi
	jne .Lc074
	lea rax, [rip + script_threads_int_20d300]
	jmp .Lc15e
.Lc074:
	cmp dword ptr [rip + script_threads_int_20d358], edi
	jne .Lc088
	lea rax, [rip + script_threads_int_20d358]
	jmp .Lc15e
.Lc088:
	cmp dword ptr [rip + script_threads_int_20d3b0], edi
	jne .Lc09c
	lea rax, [rip + script_threads_int_20d3b0]
	jmp .Lc15e
.Lc09c:
	cmp dword ptr [rip + script_threads_int_20d408], edi
	jne .Lc0b0
	lea rax, [rip + script_threads_int_20d408]
	jmp .Lc15e
.Lc0b0:
	cmp dword ptr [rip + script_threads_int_20d460], edi
	jne .Lc0c4
	lea rax, [rip + script_threads_int_20d460]
	jmp .Lc15e
.Lc0c4:
	cmp dword ptr [rip + script_threads_int_20d4b8], edi
	jne .Lc0d8
	lea rax, [rip + script_threads_int_20d4b8]
	jmp .Lc15e
.Lc0d8:
	cmp dword ptr [rip + script_threads_int_20d510], edi
	jne .Lc0e9
	lea rax, [rip + script_threads_int_20d510]
	jmp .Lc15e
.Lc0e9:
	cmp dword ptr [rip + script_threads_int_20d568], edi
	jne .Lc0fa
	lea rax, [rip + script_threads_int_20d568]
	jmp .Lc15e
.Lc0fa:
	cmp dword ptr [rip + script_threads_int_20d5c0], edi
	jne .Lc10b
	lea rax, [rip + script_threads_int_20d5c0]
	jmp .Lc15e
.Lc10b:
	cmp dword ptr [rip + script_threads_int_20d618], edi
	jne .Lc11c
	lea rax, [rip + script_threads_int_20d618]
	jmp .Lc15e
.Lc11c:
	cmp dword ptr [rip + script_threads_int_20d670], edi
	jne .Lc12d
	lea rax, [rip + script_threads_int_20d670]
	jmp .Lc15e
.Lc12d:
	cmp dword ptr [rip + script_threads_int_20d6c8], edi
	jne .Lc13e
	lea rax, [rip + script_threads_int_20d6c8]
	jmp .Lc15e
.Lc13e:
	cmp dword ptr [rip + script_threads_int_20d720], edi
	jne .Lc14f
	lea rax, [rip + script_threads_int_20d720]
	jmp .Lc15e
.Lc14f:
	cmp dword ptr [rip + script_threads_int_20d778], edi
	jne .Lc16c
	lea rax, [rip + script_threads_int_20d778]
.Lc15e:
	push rbp
	mov rbp, rsp
	mov dword ptr [rax], 0
	mov al, 1
	pop rbp
	ret
.Lc16c:
	xor eax, eax
	ret
	nop
	.size unregister_callback_by_id, . - unregister_callback_by_id
.endif

// Checks an event name's characters and queues it, at most 16.
.ifndef FROM_C_queue_named_event
	.section .text.queue_named_event,"ax",@progbits
	.globl queue_named_event
	.type queue_named_event,@function
queue_named_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test rsi, rsi
	lea rbx, [rip + aNull]
	cmovne rbx, rsi
	test rdi, rdi
	je .Lc273
	movzx edx, byte ptr [rdi]
	test dl, dl
	je .Lc273
	mov rax, -1
	movabs rcx, 1125899906842627
	jmp .Lc1bc
.Lc1b0:
	movzx edx, byte ptr [rdi + rax + 2]
	inc rax
	test dl, dl
	je .Lc1ef
.Lc1bc:
	lea esi, [rdx - 48]
	cmp sil, 11
	jb .Lc1b0
	mov esi, edx
	and sil, -33
	add sil, -65
	cmp sil, 26
	jb .Lc1b0
	movzx edx, dl
	add edx, -45
	cmp edx, 50
	ja .Lc273
	bt rcx, rdx
	jb .Lc1b0
	jmp .Lc273
.Lc1ef:
	cmp rax, 62
	ja .Lc273
	mov r14, rdi
	mov rdi, rbx
	call strlen
	mov rcx, rax
	xor eax, eax
	cmp rcx, 255
	ja .Lc275
	mov ecx, dword ptr [rip + script_threads_int_20d7d4]
	cmp ecx, 16
	je .Lc275
	mov eax, dword ptr [rip + script_threads_int_20ebe0]
	lea edx, [rax + rcx]
	add edx, 15
	add eax, ecx
	lea ecx, [rcx + 1]
	cmovns edx, eax
	mov dword ptr [rip + script_threads_int_20d7d4], ecx
	and edx, -16
	sub eax, edx
	cdqe
	lea r15, [rax + 4*rax]
	shl r15, 6
	lea r12, [rip + script_threads_data_20d7e0]
	lea rdi, [r12 + r15]
	mov edx, 64
	mov rsi, r14
	call strncpy
	lea rdi, [r15 + r12]
	add rdi, 64
	mov edx, 256
	mov rsi, rbx
	call strncpy
	mov al, 1
	jmp .Lc275
.Lc273:
	xor eax, eax
.Lc275:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size queue_named_event, . - queue_named_event
.endif

// Calls every registered callback that matches each queued event name.
.ifndef FROM_C_dispatch_queued_events
	.section .text.dispatch_queued_events,"ax",@progbits
	.globl dispatch_queued_events
	.type dispatch_queued_events,@function
dispatch_queued_events:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	mov r15d, dword ptr [rip + script_threads_int_20d7d4]
	test r15d, r15d
	jle .Lc388
	lea r14, [rbp - 360]
	lea r13, [rip + script_threads_int_20d250]
	jmp .Lc2d1
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2c0:
	lea eax, [r15 - 1]
	cmp r15d, 1
	mov r15d, eax
	jle .Lc388
.Lc2d1:
	movsxd rbx, dword ptr [rip + script_threads_int_20ebe0]
	lea rsi, [rbx + 4*rbx]
	shl rsi, 6
	lea rax, [rip + script_threads_data_20d7e0]
	add rsi, rax
	mov edx, 320
	mov rdi, r14
	call memcpy_import
	lea eax, [rbx + 1]
	lea ecx, [rbx + 16]
	test eax, eax
	cmovns ecx, eax
	and ecx, -16
	neg ecx
	dec dword ptr [rip + script_threads_int_20d7d4]
	lea eax, [rbx + rcx]
	inc eax
	mov dword ptr [rip + script_threads_int_20ebe0], eax
	mov r12d, dword ptr [rip + script_threads_int_20d7d0]
	xor ebx, ebx
	jmp .Lc355
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc330:
	lea rdi, [rbx + r13]
	add rdi, 4
	mov rsi, r14
	call strcmp
	test eax, eax
	je .Lc372
.Lc344:
	add rbx, 88
	cmp rbx, 1408
	je .Lc2c0
.Lc355:
	mov eax, dword ptr [rbx + r13]
	test eax, eax
	je .Lc344
	cmp eax, r12d
	jg .Lc344
	cmp byte ptr [rbx + r13 + 4], 42
	jne .Lc330
	cmp byte ptr [rbx + r13 + 5], 0
	jne .Lc330
.Lc372:
	mov rdx, qword ptr [rbx + r13 + 80]
	mov rdi, r14
	lea rsi, [rbp - 296]
	call qword ptr [rbx + r13 + 72]
	jmp .Lc344
.Lc388:
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size dispatch_queued_events, . - dispatch_queued_events
.endif

// Clears the queue and counters of events.
.ifndef FROM_C_reset_event_queue
	.section .text.reset_event_queue,"ax",@progbits
	.globl reset_event_queue
	.type reset_event_queue,@function
reset_event_queue:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + script_threads_int_20d250]
	mov edx, 1408
	xor esi, esi
	call memset
	mov dword ptr [rip + script_threads_int_20d7d0], 0
	mov dword ptr [rip + script_threads_int_20d7d4], 0
	mov dword ptr [rip + script_threads_int_20ebe0], 0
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
	.size reset_event_queue, . - reset_event_queue
.endif

// Stores game functions, resets the counters and installs two hooks.
.ifndef FROM_C_initialize_tick_watcher
	.section .text.initialize_tick_watcher,"ax",@progbits
	.globl initialize_tick_watcher
	.type initialize_tick_watcher,@function
initialize_tick_watcher:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp qword ptr [rdi], 0
	sete al
	cmp qword ptr [rdi + 8], 0
	sete cl
	or cl, al
	cmp qword ptr [rdi + 16], 0
	sete bl
	or bl, cl
	jne .Ldefe
	xorps xmm0, xmm0
	movaps xmmword ptr [rip + script_threads_block_20f890], xmm0
	mov qword ptr [rip + script_threads_long_20f880], 0
	mov qword ptr [rip + script_threads_long_20f878], 0
	mov byte ptr [rip + script_threads_byte_20f8a0], 0
	mov dword ptr [rip + script_threads_int_1bde54], 4294967295
	mov dword ptr [rip + script_threads_int_1bde50], 4294967295
	mov dword ptr [rip + script_threads_int_1bde60], 4294967295
	mov dword ptr [rip + script_threads_int_1bde58], 4294967295
	mov dword ptr [rip + script_threads_int_1bde64], 4294967295
	mov dword ptr [rip + script_threads_int_1bde5c], 4294967295
	mov dword ptr [rip + script_threads_int_20f8a4], 0
	mov qword ptr [rip + script_threads_long_20f8a8], 0
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmmword ptr [rip + script_threads_block_20f850], xmm0
	movups xmmword ptr [rip + script_threads_block_20f860], xmm1
	mov rax, qword ptr [rdi + 32]
	mov qword ptr [rip + script_threads_long_20f870], rax
	lea rdi, [rip + read_game_frame_count]
	call set_clock_function
	lea rdi, [rip + on_game_tick_hook]
	lea rsi, [rip + inside_e310]
	call set_tick_hook_callback
.Ldefe:
	xor bl, 1
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size initialize_tick_watcher, . - initialize_tick_watcher
.endif

// Clears all stored functions and counters of the tick watcher.
.ifndef FROM_C_reset_tick_watcher
	.section .text.reset_tick_watcher,"ax",@progbits
	.globl reset_tick_watcher
	.type reset_tick_watcher,@function
reset_tick_watcher:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rip + script_threads_block_20f860], xmm0
	movups xmmword ptr [rip + script_threads_block_20f850], xmm0
	mov qword ptr [rip + script_threads_long_20f870], 0
	movaps xmmword ptr [rip + script_threads_block_20f890], xmm0
	mov qword ptr [rip + script_threads_long_20f880], 0
	mov qword ptr [rip + script_threads_long_20f878], 0
	mov byte ptr [rip + script_threads_byte_20f8a0], 0
	mov dword ptr [rip + script_threads_int_1bde54], 4294967295
	mov dword ptr [rip + script_threads_int_1bde50], 4294967295
	mov dword ptr [rip + script_threads_int_1bde60], 4294967295
	mov dword ptr [rip + script_threads_int_1bde58], 4294967295
	mov dword ptr [rip + script_threads_int_1bde64], 4294967295
	mov dword ptr [rip + script_threads_int_1bde5c], 4294967295
	mov dword ptr [rip + script_threads_int_20f8a4], 0
	mov qword ptr [rip + script_threads_long_20f8a8], 0
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_tick_watcher, . - reset_tick_watcher
.endif

// Hooked tick that reads frame and thread numbers and runs the host when due.
.ifndef FROM_C_on_game_tick_hook
	.section .text.on_game_tick_hook,"ax",@progbits
	.globl on_game_tick_hook
	.type on_game_tick_hook,@function
on_game_tick_hook:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	mov rdi, qword ptr [rip + script_threads_block_20f850]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	lea r14, [rbp - 112]
	mov qword ptr [rbp - 88], r14
	lea r15, [rbp - 64]
	mov qword ptr [rbp - 80], r15
	movabs r12, 8589934592
	mov qword ptr [rbp - 72], r12
	lea rsi, [rbp - 88]
	call call_routine_with_context
	mov ebx, dword ptr [rbp - 64]
	cmp dword ptr [rip + script_threads_int_1bde50], ebx
	jne .Le065
	cmp qword ptr [rip + script_threads_data_20f868], 0
	je .Le2f3
.Le065:
	mov rdi, qword ptr [rip + script_threads_block_20f860]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 88], r14
	mov qword ptr [rbp - 80], r15
	mov qword ptr [rbp - 72], r12
	lea rsi, [rbp - 88]
	call call_routine_with_context
	mov r14d, dword ptr [rbp - 64]
	test r14d, r14d
	jle .Le2f3
	mov edi, ebx
	mov esi, r14d
	call claim_script_tick_slot
	mov ecx, dword ptr [rip + script_threads_int_1bde5c]
	cmp ecx, r14d
	jne .Le130
.Le0b2:
	mov dword ptr [rip + script_threads_int_20f8a4], ebx
	mov dword ptr [rip + script_threads_int_1bde64], 4294967295
	cmp qword ptr [rip + script_threads_long_20f870], 0
	je .Le18e
	call get_thread_block_pointer
	lea rsi, [rax - 384]
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 64]
	test r14, r14
	je .Le18e
	lea rdi, [rbp - 64]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 64]
	cmp rax, qword ptr [rip + script_threads_long_20f870]
	jne .Le18e
	add r14, 8
	lea rdi, [rbp - 64]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 64]
	jmp .Le190
.Le130:
	cmp ecx, -1
	je .Le146
	mov ecx, ebx
	sub ecx, dword ptr [rip + script_threads_int_20f8a4]
	cmp ecx, 90
	jl .Le28f
.Le146:
	mov edx, dword ptr [rip + script_threads_int_1bde64]
	cmp edx, -1
	je .Le1de
	mov rcx, qword ptr [rip + script_threads_long_20f8a8]
	test rcx, rcx
	je .Le1ea
	lea rsi, [rip + script_threads_data_20f8b8]
	mov rdi, rcx
	nop
.Le170:
	cmp dword ptr [rsi - 8], r14d
	je .Le21e
	add rsi, 20
	dec rdi
	jne .Le170
	cmp rcx, 31
	jbe .Le1ec
	jmp .Le227
.Le18e:
	xor eax, eax
.Le190:
	mov qword ptr [rip + script_threads_long_20f878], rax
	mov ecx, dword ptr [rip + script_threads_int_1bde50]
	mov eax, ebx
	sub eax, ecx
	je .Le2f3
	cmp ecx, -1
	je .Le1c4
	lea ecx, [rax - 2]
	cmp ecx, 87
	ja .Le1c4
	mov ecx, dword ptr [rip + script_threads_data_20f894]
	add eax, ecx
	dec eax
	mov dword ptr [rip + script_threads_data_20f894], eax
.Le1c4:
	inc dword ptr [rip + script_threads_block_20f890]
	call is_script_program_supported
	movzx eax, al
	lea rcx, [rip + script_threads_data_20f89c]
	jmp .Le2e7
.Le1de:
	mov dword ptr [rip + script_threads_int_1bde64], ebx
	xor ecx, ecx
	mov edx, ebx
	jmp .Le1ec
.Le1ea:
	xor ecx, ecx
.Le1ec:
	lea rsi, [rcx + 4*rcx]
	inc rcx
	mov qword ptr [rip + script_threads_long_20f8a8], rcx
	lea rdi, [rip + script_threads_data_20f8b0]
	mov dword ptr [rdi + 4*rsi], r14d
	mov dword ptr [rdi + 4*rsi + 4], 1
	mov dword ptr [rdi + 4*rsi + 8], ebx
	mov r8d, 4294967295
	mov qword ptr [rdi + 4*rsi + 12], r8
	jmp .Le227
.Le21e:
	cmp dword ptr [rsi], ebx
	je .Le225
	inc dword ptr [rsi - 4]
.Le225:
	mov dword ptr [rsi], ebx
.Le227:
	mov esi, ebx
	sub esi, edx
	cmp esi, 60
	jl .Le28f
	lea rsi, [rip + script_threads_data_20f8b0]
	xor edx, edx
	jmp .Le24c
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Le240:
	mov rdx, rsi
.Le243:
	add rsi, 20
	dec rcx
	je .Le26d
.Le24c:
	mov edi, ebx
	sub edi, dword ptr [rsi + 8]
	cmp edi, 30
	jg .Le243
	test rdx, rdx
	je .Le240
	mov edi, dword ptr [rdx + 4]
	cmp dword ptr [rsi + 4], edi
	jg .Le240
	jne .Le243
	mov edi, dword ptr [rsi]
	cmp edi, dword ptr [rdx]
	jl .Le240
	jmp .Le243
.Le26d:
	test rdx, rdx
	je .Le285
	mov ecx, dword ptr [rdx]
	cmp ecx, r14d
	jne .Le28f
.Le279:
	mov dword ptr [rip + script_threads_int_1bde5c], r14d
	jmp .Le0b2
.Le285:
	mov ecx, 4294967295
	cmp ecx, r14d
	je .Le279
.Le28f:
	xor ecx, ecx
	test al, al
	je .Le2f5
	cmp dword ptr [rip + script_threads_int_1bde54], ebx
	je .Le2f5
	cmp dword ptr [rip + script_threads_int_1bde50], ebx
	je .Le2f5
	call run_script_tick
	test al, al
	je .Le2f3
	mov ecx, dword ptr [rip + script_threads_int_1bde50]
	cmp ecx, -1
	je .Le2d5
	mov eax, ebx
	sub eax, ecx
	lea ecx, [rax - 2]
	cmp ecx, 87
	ja .Le2d5
	mov ecx, dword ptr [rip + script_threads_data_20f894]
	add eax, ecx
	dec eax
	mov dword ptr [rip + script_threads_data_20f894], eax
.Le2d5:
	inc dword ptr [rip + script_threads_block_20f890]
	mov eax, 1
	lea rcx, [rip + script_threads_data_20f898]
.Le2e7:
	add dword ptr [rcx], eax
	mov dword ptr [rip + script_threads_int_1bde50], ebx
	mov cl, 1
	jmp .Le2f5
.Le2f3:
	xor ecx, ecx
.Le2f5:
	mov eax, ecx
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.globl inside_e310
inside_e310:
	mov rdi, qword ptr [rip + script_threads_long_20f880]
	test rdi, rdi
	.byte 0x74,0x7d
	.size on_game_tick_hook, . - on_game_tick_hook
.endif

// Resets the running marker after a stack check.
.ifndef FROM_C_clear_running_tick_flag
	.section .text.clear_running_tick_flag,"ax",@progbits
	.globl clear_running_tick_flag
	.type clear_running_tick_flag,@function
clear_running_tick_flag:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	add rdi, 8
	mov rax, qword ptr [rip + script_threads_long_20fb30]
	mov qword ptr [rbp - 8], rax
	lea rsi, [rbp - 8]
	mov edx, 8
	call memcpy_import
	mov rdi, qword ptr [rip + script_threads_long_20f880]
	add rdi, 24
	mov rax, qword ptr [rip + script_threads_long_20fb40]
	mov qword ptr [rbp - 8], rax
	lea rsi, [rbp - 8]
	mov edx, 8
	call memcpy_import
	mov rdi, qword ptr [rip + script_threads_long_20f880]
	add rdi, 32
	mov rax, qword ptr [rip + script_threads_long_20fb50]
	mov qword ptr [rbp - 8], rax
	lea rsi, [rbp - 8]
	mov edx, 8
	call memcpy_import
	mov qword ptr [rip + script_threads_long_20f880], 0
	add rsp, 16
	pop rbp
	.globl inside_e399
inside_e399:
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size clear_running_tick_flag, . - clear_running_tick_flag
.endif

// Decides whether this thread and frame may run the scripts, switching stalled owners.
.ifndef FROM_C_claim_script_tick_slot
	.section .text.claim_script_tick_slot,"ax",@progbits
	.globl claim_script_tick_slot
	.type claim_script_tick_slot,@function
claim_script_tick_slot:
	push rbp
	mov rbp, rsp
	push rbx
	xor eax, eax
	cmp qword ptr [rip + script_threads_data_20f868], 0
	je .Le523
	cmp qword ptr [rip + script_threads_long_20f870], 0
	je .Le523
	mov ecx, dword ptr [rip + script_threads_int_1bde5c]
	cmp ecx, -1
	je .Le523
	mov rax, qword ptr [rip + script_threads_long_20f8a8]
	cmp ecx, esi
	jne .Le420
	test rax, rax
	je .Le413
	cmp dword ptr [rip + script_threads_int_1bde60], edi
	je .Le413
	cmp rax, 1
	jne .Le526
	xor ecx, ecx
.Le3f6:
	test al, 1
	je .Le413
	lea rax, [rcx + 4*rcx]
	lea rcx, [rip + script_threads_data_20f8b0]
	cmp dword ptr [rcx + 4*rax + 12], edi
	jne .Le413
	mov dword ptr [rcx + 4*rax + 16], 0
.Le413:
	mov dword ptr [rip + script_threads_int_1bde60], edi
.Le419:
	xor eax, eax
	jmp .Le523
.Le420:
	test rax, rax
	je .Le437
	mov edx, eax
	and edx, 3
	cmp rax, 4
	jae .Le446
	xor ecx, ecx
	xor r8d, r8d
	jmp .Le498
.Le437:
	mov edx, dword ptr [rip + script_threads_int_1bde60]
	cmp edx, edi
	jne .Le419
	jmp .Le4dd
.Le446:
	mov r9, rax
	and r9, -4
	lea r10, [rip + script_threads_data_20f8d8]
	xor ecx, ecx
	xor r8d, r8d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Le460:
	lea r11, [r10 - 40]
	cmp dword ptr [r10 - 40], esi
	cmovne r11, rcx
	lea rbx, [r10 - 20]
	cmp dword ptr [r10 - 20], esi
	cmovne rbx, r11
	cmp dword ptr [r10], esi
	cmove rbx, r10
	lea rcx, [r10 + 20]
	cmp dword ptr [r10 + 20], esi
	cmovne rcx, rbx
	add r8, 4
	add r10, 80
	cmp r9, r8
	jne .Le460
.Le498:
	test rdx, rdx
	je .Le4c0
	lea r8, [r8 + 4*r8]
	lea r9, [rip + script_threads_data_20f8b0]
	lea r8, [r9 + 4*r8]
	.byte 0x0f,0x1f,0x40,0x00
.Le4b0:
	cmp dword ptr [r8], esi
	cmove rcx, r8
	add r8, 20
	dec rdx
	jne .Le4b0
.Le4c0:
	mov edx, dword ptr [rip + script_threads_int_1bde60]
	test rcx, rcx
	jne .Le504
	cmp edx, edi
	jne .Le419
	cmp rax, 32
	jae .Le56a
.Le4dd:
	lea rcx, [rax + 1]
	mov qword ptr [rip + script_threads_long_20f8a8], rcx
	lea rax, [rax + 4*rax]
	lea rcx, [rip + script_threads_data_20f8b0]
	lea rcx, [rcx + 4*rax]
.Le4f7:
	mov dword ptr [rcx], esi
	movaps xmm0, xmmword ptr [rip + script_threads_block_16bb50]
	movups xmmword ptr [rcx + 4], xmm0
.Le504:
	cmp dword ptr [rcx + 12], edi
	je .Le516
	mov dword ptr [rcx + 12], edi
	xor eax, eax
	cmp edx, edi
	sete al
	add dword ptr [rcx + 16], eax
.Le516:
	mov al, 1
	cmp edx, edi
	je .Le523
	cmp dword ptr [rcx + 16], 8
	setge al
.Le523:
	pop rbx
	pop rbp
	ret
.Le526:
	mov rdx, rax
	and rdx, -2
	lea rsi, [rip + script_threads_data_20f8d4]
	xor ecx, ecx
	jmp .Le551
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le540:
	add rcx, 2
	add rsi, 40
	cmp rdx, rcx
	je .Le3f6
.Le551:
	cmp dword ptr [rsi - 24], edi
	jne .Le55d
	mov dword ptr [rsi - 20], 0
.Le55d:
	cmp dword ptr [rsi - 4], edi
	jne .Le540
	mov dword ptr [rsi], 0
	jmp .Le540
.Le56a:
	lea rcx, [rip + script_threads_data_20f8b0]
	lea rax, [rip + script_threads_data_20f8d8]
	mov r8d, 640
	jmp .Le58d
.Le580:
	mov rcx, r9
.Le583:
	add rax, 80
	add r8, -80
	je .Le5c8
.Le58d:
	mov r9d, dword ptr [rax - 28]
	cmp r9d, dword ptr [rcx + 12]
	jge .Le59b
	lea rcx, [rax - 40]
.Le59b:
	mov r9d, dword ptr [rax - 8]
	cmp r9d, dword ptr [rcx + 12]
	jge .Le5a9
	lea rcx, [rax - 20]
.Le5a9:
	mov r10d, dword ptr [rax + 12]
	mov r9, rax
	cmp r10d, dword ptr [rcx + 12]
	jl .Le5b9
	mov r9, rcx
.Le5b9:
	mov ecx, dword ptr [rax + 32]
	cmp ecx, dword ptr [r9 + 12]
	jge .Le580
	lea rcx, [rax + 20]
	jmp .Le583
.Le5c8:
	mov r8d, edi
	sub r8d, dword ptr [rcx + 12]
	mov al, 1
	cmp r8d, 89
	jg .Le4f7
	jmp .Le523
	.size claim_script_tick_slot, . - claim_script_tick_slot
.endif

// Runs the mods' scripts on the claimed thread while saving its context.
.ifndef FROM_C_run_script_tick
	.section .text.run_script_tick,"ax",@progbits
	.globl run_script_tick
	.type run_script_tick,@function
run_script_tick:
	xor eax, eax
	cmp byte ptr [rip + script_threads_byte_20f8a0], 0
	jne .Le800
	cmp qword ptr [rip + script_threads_long_20f878], 0
	je .Le800
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	call get_thread_block_pointer
	lea rsi, [rax - 384]
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 64]
	test rbx, rbx
	je .Le7f2
	lea r14, [rbp - 64]
	mov edx, 8
	mov rdi, r14
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 64]
	cmp rax, qword ptr [rip + script_threads_long_20f870]
	jne .Le7f2
	mov rdi, qword ptr [rip + script_threads_data_20f868]
	mov eax, dword ptr [rip + script_threads_int_1bde5c]
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], 0
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	lea r12, [rbp - 112]
	mov qword ptr [rbp - 88], r12
	mov qword ptr [rbp - 80], r14
	movabs rax, 8589934594
	mov qword ptr [rbp - 72], rax
	lea rsi, [rbp - 88]
	call call_routine_with_context
	cmp byte ptr [rbp - 64], 0
	je .Le7f2
	lea r14, [rbx + 8]
	lea rdi, [rbp - 64]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rip + script_threads_long_20fb30], rax
	lea rsi, [rbx + 24]
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rip + script_threads_long_20fb40], rax
	lea rsi, [rbx + 32]
	lea rdi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rip + script_threads_long_20fb50], rax
	mov rax, qword ptr [rip + script_threads_long_20f878]
	mov qword ptr [rbp - 64], rax
	lea r15, [rbp - 64]
	mov edx, 8
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov qword ptr [rip + script_threads_long_20f880], rbx
	mov rdi, qword ptr [rip + script_threads_block_20f860]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 88], r12
	mov qword ptr [rbp - 80], r15
	movabs rax, 8589934592
	mov qword ptr [rbp - 72], rax
	lea rsi, [rbp - 88]
	call call_routine_with_context
	mov ecx, dword ptr [rip + script_threads_int_1bde5c]
	mov al, 1
	cmp ecx, dword ptr [rbp - 64]
	je .Le7f4
	mov rdi, qword ptr [rip + script_threads_long_20f880]
	test rdi, rdi
	je .Le7eb
	add rdi, 8
	mov rax, qword ptr [rip + script_threads_long_20fb30]
	mov qword ptr [rbp - 64], rax
	lea rsi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov rdi, qword ptr [rip + script_threads_long_20f880]
	add rdi, 24
	mov rax, qword ptr [rip + script_threads_long_20fb40]
	mov qword ptr [rbp - 64], rax
	lea rsi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov rdi, qword ptr [rip + script_threads_long_20f880]
	add rdi, 32
	mov rax, qword ptr [rip + script_threads_long_20fb50]
	mov qword ptr [rbp - 64], rax
	lea rsi, [rbp - 64]
	mov edx, 8
	call memcpy_import
	mov qword ptr [rip + script_threads_long_20f880], 0
.Le7eb:
	mov byte ptr [rip + script_threads_byte_20f8a0], 1
.Le7f2:
	xor eax, eax
.Le7f4:
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.Le800:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size run_script_tick, . - run_script_tick
.endif

// Hooked frame call that updates tick statistics and the last seen frame.
.ifndef FROM_C_on_frame_hook
	.section .text.on_frame_hook,"ax",@progbits
	.globl on_frame_hook
	.type on_frame_hook,@function
on_frame_hook:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	mov rdi, qword ptr [rip + script_threads_block_20f850]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	lea r14, [rbp - 112]
	mov qword ptr [rbp - 56], r14
	lea r15, [rbp - 96]
	mov qword ptr [rbp - 48], r15
	movabs r12, 8589934592
	mov qword ptr [rbp - 40], r12
	lea rsi, [rbp - 56]
	call call_routine_with_context
	mov ebx, dword ptr [rbp - 96]
	mov rdi, qword ptr [rip + script_threads_block_20f860]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 48], r15
	mov qword ptr [rbp - 40], r12
	lea rsi, [rbp - 56]
	call call_routine_with_context
	mov esi, dword ptr [rbp - 96]
	test esi, esi
	jle .Le8f6
	mov edi, ebx
	call claim_script_tick_slot
	mov ecx, eax
	xor eax, eax
	test cl, cl
	je .Le8f8
	cmp dword ptr [rip + script_threads_int_1bde54], ebx
	je .Le8f8
	cmp dword ptr [rip + script_threads_int_1bde50], ebx
	je .Le8f8
	call run_script_tick
	test al, al
	je .Le8f6
	mov ecx, dword ptr [rip + script_threads_int_1bde50]
	cmp ecx, -1
	je .Le8e0
	mov eax, ebx
	sub eax, ecx
	lea ecx, [rax - 2]
	cmp ecx, 87
	ja .Le8e0
	mov ecx, dword ptr [rip + script_threads_data_20f894]
	add eax, ecx
	dec eax
	mov dword ptr [rip + script_threads_data_20f894], eax
.Le8e0:
	inc dword ptr [rip + script_threads_block_20f890]
	inc dword ptr [rip + script_threads_data_20f898]
	mov dword ptr [rip + script_threads_int_1bde50], ebx
	mov al, 1
	jmp .Le8f8
.Le8f6:
	xor eax, eax
.Le8f8:
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size on_frame_hook, . - on_frame_hook
.endif

// Returns true while a script tick is running.
.ifndef FROM_C_is_script_tick_running
	.section .text.is_script_tick_running,"ax",@progbits
	.globl is_script_tick_running
	.type is_script_tick_running,@function
is_script_tick_running:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + script_threads_long_20f880], 0
	setne al
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_script_tick_running, . - is_script_tick_running
.endif

// Stores the next expected frame number and returns it.
.ifndef FROM_C_advance_expected_frame
	.section .text.advance_expected_frame,"ax",@progbits
	.globl advance_expected_frame
	.type advance_expected_frame,@function
advance_expected_frame:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + script_threads_int_1bde50]
	inc eax
	mov dword ptr [rip + script_threads_int_1bde54], eax
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size advance_expected_frame, . - advance_expected_frame
.endif

// Returns the number of ticks counted.
.ifndef FROM_C_get_script_tick_count
	.section .text.get_script_tick_count,"ax",@progbits
	.globl get_script_tick_count
	.type get_script_tick_count,@function
get_script_tick_count:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + script_threads_block_20f890]
	mov rdx, qword ptr [rip + script_threads_data_20f898]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_script_tick_count, . - get_script_tick_count
.endif

// Calls a native and tells whether its value differs from last time.
.ifndef FROM_C_has_game_timer_changed
	.section .text.has_game_timer_changed,"ax",@progbits
	.globl has_game_timer_changed
	.type has_game_timer_changed,@function
has_game_timer_changed:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	mov rdi, qword ptr [rip + script_threads_block_20f850]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	lea rax, [rbp - 80]
	mov qword ptr [rbp - 24], rax
	lea rax, [rbp - 64]
	mov qword ptr [rbp - 16], rax
	movabs rax, 8589934592
	mov qword ptr [rbp - 8], rax
	lea rsi, [rbp - 24]
	call call_routine_with_context
	mov eax, dword ptr [rbp - 64]
	mov ecx, dword ptr [rip + script_threads_int_1bde58]
	cmp ecx, eax
	je .Le9c8
	mov dword ptr [rip + script_threads_int_1bde58], eax
.Le9c8:
	cmp ecx, eax
	setne al
	add rsp, 80
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size has_game_timer_changed, . - has_game_timer_changed
.endif

// Returns the id of the thread chosen to run the scripts.
.ifndef FROM_C_get_script_owner_thread_id
	.section .text.get_script_owner_thread_id,"ax",@progbits
	.globl get_script_owner_thread_id
	.type get_script_owner_thread_id,@function
get_script_owner_thread_id:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + script_threads_int_1bde5c]
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size get_script_owner_thread_id, . - get_script_owner_thread_id
.endif

// Exported wrapper that registers a named callback.
.ifndef FROM_C_export_register_event_callback
	.section .text.export_register_event_callback,"ax",@progbits
	.globl export_register_event_callback
	.type export_register_event_callback,@function
export_register_event_callback:
	push rbp
	mov rbp, rsp
	mov rdi, rsi
	mov rsi, rdx
	mov rdx, rcx
	pop rbp
	jmp register_named_callback
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size export_register_event_callback, . - export_register_event_callback
.endif

// Exported wrapper that removes a callback.
.ifndef FROM_C_export_unregister_event_callback
	.section .text.export_unregister_event_callback,"ax",@progbits
	.globl export_unregister_event_callback
	.type export_unregister_event_callback,@function
export_unregister_event_callback:
	push rbp
	mov rbp, rsp
	call unregister_callback_by_id
	movzx eax, al
	pop rbp
	ret
	.byte 0x66,0x90
	.size export_unregister_event_callback, . - export_unregister_event_callback
.endif

// Exported wrapper that queues a named event.
.ifndef FROM_C_export_queue_event
	.section .text.export_queue_event,"ax",@progbits
	.globl export_queue_event
	.type export_queue_event,@function
export_queue_event:
	push rbp
	mov rbp, rsp
	call queue_named_event
	movzx eax, al
	pop rbp
	ret
	int3
	int3
	.size export_queue_event, . - export_queue_event
.endif

// Unsure: forwards two arguments to a routine of the game-facing part.
.ifndef FROM_C_forward_two_argument_call
	.section .text.forward_two_argument_call,"ax",@progbits
	.globl forward_two_argument_call
	.type forward_two_argument_call,@function
forward_two_argument_call:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp create_script_routine
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_two_argument_call, . - forward_two_argument_call
.endif

// Unsure: forwards to a routine of the game-facing part.
.ifndef FROM_C_forward_to_game_query_118d50
	.section .text.forward_to_game_query_118d50,"ax",@progbits
	.globl forward_to_game_query_118d50
	.type forward_to_game_query_118d50,@function
forward_to_game_query_118d50:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp request_routine_stop
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_game_query_118d50, . - forward_to_game_query_118d50
.endif

// Unsure: forwards to a second routine of the game-facing part.
.ifndef FROM_C_forward_to_game_query_118d70
	.section .text.forward_to_game_query_118d70,"ax",@progbits
	.globl forward_to_game_query_118d70
	.type forward_to_game_query_118d70,@function
forward_to_game_query_118d70:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp get_routine_status_flag
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_game_query_118d70, . - forward_to_game_query_118d70
.endif

// Unsure: forwards four arguments to a routine of the game-facing part.
.ifndef FROM_C_forward_four_argument_game_call
	.section .text.forward_four_argument_game_call,"ax",@progbits
	.globl forward_four_argument_game_call
	.type forward_four_argument_game_call,@function
forward_four_argument_game_call:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp wait_for_tick_claim
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_four_argument_game_call, . - forward_four_argument_game_call
.endif

// Unsure: forwards to a routine of the game-facing part.
.ifndef FROM_C_forward_to_game_query_1192d0
	.section .text.forward_to_game_query_1192d0,"ax",@progbits
	.globl forward_to_game_query_1192d0
	.type forward_to_game_query_1192d0,@function
forward_to_game_query_1192d0:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp end_script_routine_wait
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_game_query_1192d0, . - forward_to_game_query_1192d0
.endif

// Checks every one of 32 mod tasks for completion.
.ifndef FROM_C_poll_mod_tasks
	.section .text.poll_mod_tasks,"ax",@progbits
	.globl poll_mod_tasks
	.type poll_mod_tasks,@function
poll_mod_tasks:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea r14, [rip + script_threads_data_2c9ba0]
	xor ebx, ebx
.L5a43e:
	cmp byte ptr [r14], 0
	je .L5a452
	cmp qword ptr [r14 - 16], 0
	je .L5a452
	mov edi, ebx
	call finish_mod_task
.L5a452:
	inc rbx
	add r14, 96
	cmp rbx, 32
	jne .L5a43e
	pop rbx
	pop r14
	pop rbp
	ret
	.size poll_mod_tasks, . - poll_mod_tasks
.endif

// Reads a task's state, logs bad endings and frees its slot.
.ifndef FROM_C_finish_mod_task
	.section .text.finish_mod_task,"ax",@progbits
	.globl finish_mod_task
	.type finish_mod_task,@function
finish_mod_task:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movsxd r14, edi
	lea r15, [r14 + 2*r14]
	shl r15, 5
	lea r12, [rip + script_threads_data_2c9b90]
	lea rdi, [r12 + r15]
	lea rbx, [r15 + r12]
	add rbx, 32
	mov rsi, rbx
	call release_reference_get_state
	cmp qword ptr [rbx - 32], 0
	jne .L5a556
	cmp eax, 5
	jne .L5a4c2
	cmp qword ptr [r15 + r12 + 64], 0
	sete cl
	lea rsi, [rip + script_threads_int_2ca794]
	lea rdx, [rip + script_threads_data_2ca798]
	cmove rdx, rsi
	jmp .L5a4cb
.L5a4c2:
	lea rdx, [rip + script_threads_data_2ca798]
	xor ecx, ecx
.L5a4cb:
	inc dword ptr [rdx]
	cmp eax, 5
	je .L5a4f5
	cmp byte ptr [r15 + r12 + 17], 0
	je .L5a4f5
	mov byte ptr [r15 + r12 + 50], 5
	lea rdx, [rip + script_threads_data_19e130]
	mov qword ptr [r15 + r12 + 64], rdx
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + r12 + 72], xmm0
.L5a4f5:
	test cl, cl
	je .L5a529
	mov esi, dword ptr [rip + script_threads_int_2ca794]
	cmp rsi, 1
	je .L5a520
	mov eax, 3435973837
	mov rcx, rsi
	imul rcx, rax
	shr rcx, 35
	add ecx, ecx
	lea eax, [rcx + 4*rcx]
	mov ecx, esi
	sub ecx, eax
	jne .L5a539
.L5a520:
	lea rdi, [rip + aTasksOfTheModF]
	jmp .L5a532
.L5a529:
	lea rdi, [rip + aATaskTheModAsk]
	mov esi, eax
.L5a532:
	xor eax, eax
	call write_log_line_cc1cc
.L5a539:
	cmp byte ptr [r15 + r12 + 18], 0
	je .L5a556
	mov byte ptr [r15 + r12 + 16], 0
	lea rax, [rip + script_threads_data_2ca8a0]
	mov qword ptr [rax + 8*r14], 0
.L5a556:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size finish_mod_task, . - finish_mod_task
.endif

// Fills tables of pointers used by the script task system.
.ifndef FROM_C_init_task_tables
	.section .text.init_task_tables,"ax",@progbits
	.globl init_task_tables
	.type init_task_tables,@function
init_task_tables:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	lea rax, [rdi + 17280]
	movq xmm0, rax
	pshufd xmm0, xmm0, 68
	xor eax, eax
.L5a57b:
	movdqa xmmword ptr [rbp + 8*rax - 80], xmm0
	add rax, 2
	cmp rax, 8
	jne .L5a57b
	lea rax, [rdi + 17408]
	mov qword ptr [rbp - 48], rax
	lea rbx, [rdi + 17664]
	movaps xmm0, xmmword ptr [rbp - 80]
	movaps xmm1, xmmword ptr [rbp - 64]
	movaps xmm2, xmmword ptr [rbp - 32]
	movups xmmword ptr [rdi + 17712], xmm2
	movups xmmword ptr [rdi + 17680], xmm1
	movups xmmword ptr [rdi + 17664], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rdi + 17696], rax
	mov rax, qword ptr [rbp - 40]
	mov qword ptr [rdi + 17704], rax
	mov edi, 17664
	mov esi, 64
	call add_patched_game_range
	mov qword ptr [rip + script_threads_long_2ca7a0], rbx
	lea rcx, [rip + script_threads_long_2ca7a0]
	lea rax, [rip + script_threads_data_2ca8a0]
	mov qword ptr [rip + script_threads_long_2cbfb0], rax
	lea rax, [rip + script_threads_data_2ca9a0]
	mov dword ptr [rip + script_threads_int_2cbfbc], 8
	mov qword ptr [rip + script_threads_long_2cd530], rax
	lea rax, [rip + script_threads_data_2cc0c0]
	mov qword ptr [rip + script_threads_long_2cd538], rcx
	add rsp, 72
	pop rbx
	pop rbp
	ret
	.size init_task_tables, . - init_task_tables
.endif

// Waits for a script program and collects its type tables for making things.
.ifndef FROM_C_build_script_program_types
	.section .text.build_script_program_types,"ax",@progbits
	.globl build_script_program_types
	.type build_script_program_types,@function
build_script_program_types:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	xor ebx, ebx
.L5a695:
	call is_script_tick_running
	test al, al
	je .L5a6b3
	call advance_expected_frame
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	jne .L5a695
	jmp .L5a73e
.L5a6b3:
	call get_current_script_program
	test rax, rax
	je .L5a73c
	mov rbx, rax
	call find_free_task_slot
	test eax, eax
	js .L5a73c
	call count_free_object_slots
	test eax, eax
	je .L5a73c
	call get_current_routine_index
	test eax, eax
	js .L5a6e8
	mov eax, eax
	lea rcx, [rip + data_2c9a90]
	mov qword ptr [rcx + 8*rax], rbx
.L5a6e8:
	lea rsi, [rbp - 88]
	mov rdi, rbx
	call read_script_type_count
	test eax, eax
	je .L5a73c
	lea rcx, [rip + script_threads_data_2cd640]
	lea rdi, [rip + script_threads_data_2cd890]
	xor r13d, r13d
	mov edx, 2536
	mov r14, rcx
.L5a711:
	mov rsi, qword ptr [r13 + rcx]
	test rsi, rsi
	je .L5a750
	cmp rsi, rbx
	je .L5a750
	lea r14, [rcx + r13]
	add r14, 2536
	add r13, rdx
	add rdi, rdx
	cmp r13, 20288
	jne .L5a711
	jmp .L5a73e
.L5a73c:
	xor ebx, ebx
.L5a73e:
	mov rax, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5a750:
	mov rcx, qword ptr [rbp - 88]
	test rsi, rsi
	je .L5a769
	cmp qword ptr [r14 + 8], rcx
	jne .L5a769
	cmp dword ptr [r14 + 16], eax
	je .L5a8ea
.L5a769:
	mov qword ptr [rbp - 80], rdi
	lea rdx, [rip + script_threads_data_2cd640]
	mov qword ptr [r13 + rdx], rbx
	mov qword ptr [r14 + 8], rcx
	mov qword ptr [rbp - 64], r14
	mov dword ptr [r14 + 16], eax
	xor r14d, r14d
	lea rdi, [rip + script_threads_data_2cd818]
	lea r15, [rip + script_threads_data_2cd7e8]
	lea rbx, [rip + script_threads_data_2cde90]
	mov r12, rbx
	xor eax, eax
	mov qword ptr [rbp - 48], rax
.L5a7a6:
	mov qword ptr [rbp - 72], rdi
	lea rax, [rip + script_threads_data_2cd640]
	mov rdi, qword ptr [r13 + rax]
	lea rax, [rip + script_threads_data_19e170]
	mov rsi, qword ptr [r14 + rax]
	lea rdx, [rbp - 52]
	call find_script_type_table
	test rax, rax
	je .L5a82d
	lea rdi, [rbx + r13]
	mov edx, 136
	mov rsi, rax
	call memcpy_import
	lea rax, [r12 + r13]
	mov rdi, qword ptr [rbp - 72]
	mov qword ptr [rdi + r13], rax
	lea rax, [r15 + r13]
	mov ecx, dword ptr [rbp - 52]
	mov rsi, qword ptr [rbp - 48]
	mov edx, esi
	inc esi
	mov qword ptr [rbp - 48], rsi
	lea rdx, [rdx + 2*rdx]
	mov rsi, qword ptr [rbp - 64]
	mov qword ptr [rsi + 8*rdx + 592], rax
	mov qword ptr [rsi + 8*rdx + 600], 0
	mov dword ptr [rsi + 8*rdx + 608], ecx
	inc ecx
	mov dword ptr [rsi + 8*rdx + 612], ecx
	jmp .L5a831
.L5a82d:
	mov rdi, qword ptr [rbp - 72]
.L5a831:
	add r14, 8
	add rdi, 56
	add r15, 56
	mov eax, 136
	add r12, rax
	add rbx, rax
	cmp r14, 24
	jne .L5a7a6
	lea rax, [rip + script_threads_data_2cd640]
	mov rsi, qword ptr [r13 + rax]
	mov r14, qword ptr [rbp - 64]
	mov edx, dword ptr [r14 + 16]
	lea rdi, [rip + aScriptProgramL]
	mov rbx, qword ptr [rbp - 48]
	mov ecx, ebx
	mov r8d, 3
	xor eax, eax
	call write_log_line_cc1cc
	mov eax, dword ptr [r14 + 16]
	test rax, rax
	je .L5a8d5
	cmp ebx, 63
	ja .L5a8d5
	mov rcx, qword ptr [r14 + 8]
	mov ebx, ebx
	lea rdx, [rbx + 2*rbx]
	mov rsi, qword ptr [rbp - 80]
	lea rdx, [rsi + 8*rdx]
	mov esi, 1
	xor edi, edi
.L5a8a7:
	mov r8, rbx
	inc rbx
	mov r9, qword ptr [rcx + rdi + 16]
	mov qword ptr [rdx + rdi + 16], r9
	movups xmm0, xmmword ptr [rcx + rdi]
	movups xmmword ptr [rdx + rdi], xmm0
	cmp r8, 62
	ja .L5a8d5
	add rdi, 24
	lea r8, [rsi + 1]
	cmp rsi, rax
	mov rsi, r8
	jb .L5a8a7
.L5a8d5:
	mov dword ptr [r14 + 348], ebx
	lea rax, [r14 + 592]
	mov qword ptr [r14 + 352], rax
.L5a8ea:
	add r14, 24
	mov rbx, r14
	jmp .L5a73e
	.size build_script_program_types, . - build_script_program_types
.endif

// Picks a free or oldest finished slot among 32 tasks.
.ifndef FROM_C_find_free_task_slot
	.section .text.find_free_task_slot,"ax",@progbits
	.globl find_free_task_slot
	.type find_free_task_slot,@function
find_free_task_slot:
	push rbp
	mov rbp, rsp
	mov eax, 4294967295
	lea rdx, [rip + script_threads_data_2c9ba4]
	xor ecx, ecx
	lea rsi, [rip + script_threads_data_2c9b90]
.L5a90f:
	cmp byte ptr [rdx - 4], 0
	je .L5a945
	cmp qword ptr [rdx - 20], 0
	jne .L5a936
	test eax, eax
	js .L5a934
	mov edi, dword ptr [rdx]
	mov r8d, eax
	lea r8, [r8 + 2*r8]
	shl r8, 5
	cmp edi, dword ptr [r8 + rsi + 20]
	jns .L5a936
.L5a934:
	mov eax, ecx
.L5a936:
	inc rcx
	add rdx, 96
	cmp rcx, 32
	jne .L5a90f
	jmp .L5a947
.L5a945:
	mov eax, ecx
.L5a947:
	pop rbp
	ret
	.size find_free_task_slot, . - find_free_task_slot
.endif

// Starts a task only when an output pointer is given.
.ifndef FROM_C_start_mod_task_if_output
	.section .text.start_mod_task_if_output,"ax",@progbits
	.globl start_mod_task_if_output
	.type start_mod_task_if_output,@function
start_mod_task_if_output:
	test rdi, rdi
	je inside_5aa65
	.size start_mod_task_if_output, . - start_mod_task_if_output
.endif

// Fills a free task slot, returns its handle and checks it at once.
.ifndef FROM_C_start_mod_task
	.section .text.start_mod_task,"ax",@progbits
	.globl start_mod_task
	.type start_mod_task,@function
start_mod_task:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r15, rsi
	mov rbx, rdi
	mov qword ptr [rdi], 0
	call find_free_task_slot
	test eax, eax
	js .L5aa5b
	mov r14d, eax
	lea rsi, [rbp - 40]
	mov rdi, r15
	call hold_script_object_reference
	test al, al
	je .L5aa5b
	lea r15, [rbp - 72]
	mov rdi, r15
	call get_native_call_statistics
	mov r8, qword ptr [r15 + 24]
	mov eax, r14d
	lea rcx, [rax + 2*rax]
	shl rcx, 5
	lea rdx, [rip + script_threads_data_2c9b90]
	lea rsi, [rdx + rcx]
	mov dil, 1
	movabs r9, -8864551782248973482
	cmp r8, r9
	je .L5a9e8
	movabs r9, -5343185297329398041
	cmp r8, r9
	je .L5a9e8
	movabs rdi, -1629013160384071757
	cmp r8, rdi
	sete dil
.L5a9e8:
	mov r8d, dword ptr [rip + script_threads_int_2d2580]
	lea r9d, [r8 + 1]
	mov dword ptr [rip + script_threads_int_2d2580], r9d
	movups xmm0, xmmword ptr [rbp - 40]
	movups xmmword ptr [rsi], xmm0
	mov byte ptr [rsi + 16], 1
	mov byte ptr [rsi + 17], dil
	mov word ptr [rsi + 18], 0
	mov dword ptr [rsi + 20], r8d
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 24], xmm0
	movups xmmword ptr [rsi + 40], xmm0
	movups xmmword ptr [rsi + 56], xmm0
	movups xmmword ptr [rsi + 72], xmm0
	mov qword ptr [rsi + 88], 0
	add rcx, rdx
	add rcx, 32
	bts rcx, 56
	lea rdx, [rip + script_threads_data_2ca8a0]
	mov qword ptr [rdx + 8*rax], rcx
	mov eax, r14d
	shl eax, 4
	or eax, 2147483650
	mov qword ptr [rbx], rax
	mov edi, r14d
	call finish_mod_task
.L5aa5b:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_5aa65
inside_5aa65:
	ret
	.size start_mod_task, . - start_mod_task
.endif

// Releases a task by handle, or marks it to be freed when done.
.ifndef FROM_C_release_mod_task
	.section .text.release_mod_task,"ax",@progbits
	.globl release_mod_task
	.type release_mod_task,@function
release_mod_task:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L5aaee
	mov ecx, dword ptr [rdi]
	mov eax, ecx
	shr eax, 4
	and eax, 16777215
	cmp eax, 31
	ja .L5aaee
	mov edx, eax
	shl edx, 4
	or edx, 2147483650
	cmp edx, ecx
	jne .L5aaee
	mov eax, eax
	lea rsi, [rax + 2*rax]
	mov ecx, esi
	shl ecx, 5
	lea rdx, [rip + script_threads_data_2c9b90]
	cmp byte ptr [rcx + rdx + 16], 0
	je .L5aaee
	mov r8d, esi
	shl r8d, 5
	cmp byte ptr [r8 + rdx + 18], 0
	jne .L5aaee
	mov qword ptr [rdi], 0
	shl esi, 5
	cmp qword ptr [rsi + rdx], 0
	je .L5aad5
	lea rcx, [r8 + rdx]
	add rcx, 18
	mov byte ptr [rcx], 1
	jmp .L5aadf
.L5aad5:
	add rcx, rdx
	add rcx, 16
	mov byte ptr [rcx], 0
.L5aadf:
	lea rcx, [rip + script_threads_data_2ca8a0]
	mov qword ptr [rcx + 8*rax], 0
.L5aaee:
	pop rbp
	ret
	.size release_mod_task, . - release_mod_task
.endif

// Sets up pointers and values in the game image for script updates.
.ifndef FROM_C_init_script_hook_fields
	.section .text.init_script_hook_fields,"ax",@progbits
	.globl init_script_hook_fields
	.type init_script_hook_fields,@function
init_script_hook_fields:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + long_2d4a40], rdi
	mov dword ptr [rip + script_threads_int_2d4a88], 1
	lea rax, [rip + data_2d4a48]
	lea rcx, [rdi + 64942088]
	mov qword ptr [rdi + 64942080], rcx
	mov rcx, qword ptr [rip + long_2d4a40]
	mov qword ptr [rcx + 64942088], rax
	add rdi, 64942096
	mov rax, qword ptr [rip + long_2d4a40]
	mov qword ptr [rax + 64942096], rdi
	mov rax, qword ptr [rip + long_2d4a40]
	mov word ptr [rax + 64942104], 1
	mov rax, qword ptr [rip + long_2d4a40]
	mov byte ptr [rax + 64942106], 0
	mov edi, 64942080
	mov esi, 64
	call add_patched_game_range
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64930081], 4230054491
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64930086], 4230054486
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64930092], 12009
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64930099], 12002
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64930109], 11967
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64930117], 11983
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64930177], 64
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64930186], 72
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64930340], 7640
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64930379], 7729
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64938018], 4230046554
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64938026], 210
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64938125], 3967
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 64938262], 3814
	mov rax, qword ptr [rip + long_2d4a40]
	mov dword ptr [rax + 43962520], 20967540
	pop rbp
	ret
	.size init_script_hook_fields, . - init_script_hook_fields
.endif

// Adds the turn for hooked mods unless it already exists.
.ifndef FROM_C_start_mod_turn_if_needed
	.section .text.start_mod_turn_if_needed,"ax",@progbits
	.globl start_mod_turn_if_needed
	.type start_mod_turn_if_needed,@function
start_mod_turn_if_needed:
	cmp byte ptr [rip + byte_2d5249], 0
	.byte 0x75,0x26
	.size start_mod_turn_if_needed, . - start_mod_turn_if_needed
.endif

// Adds a frame turn for mods hooked into the game and logs if no room.
.ifndef FROM_C_start_mod_turn
	.section .text.start_mod_turn,"ax",@progbits
	.globl start_mod_turn
	.type start_mod_turn,@function
start_mod_turn:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + run_hooked_mod_turn]
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + byte_2d5249], al
	test al, al
	pop rbp
	jne .L5b3e1
	cmp byte ptr [rip + script_threads_byte_2d5248], 0
	je .L5b3e2
	.globl inside_5b3e1
inside_5b3e1:
.L5b3e1:
	ret
.L5b3e2:
	mov byte ptr [rip + script_threads_byte_2d5248], 1
	lea rdi, [rip + aNoRoomForTheTu_0]
	xor eax, eax
	jmp write_log_line_cc1cc
	.size start_mod_turn, . - start_mod_turn
.endif

// Every frame calls the script update, camera and player hooks of mods.
.ifndef FROM_C_run_hooked_mod_turn
	.section .text.run_hooked_mod_turn,"ax",@progbits
	.globl run_hooked_mod_turn
	.type run_hooked_mod_turn,@function
run_hooked_mod_turn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	test al, al
	je .L5b581
	call forward_to_game_query_118d50
.L5b422:
	call is_game_world_ready
	test al, al
	jne .L5b43b
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	jne .L5b422
	jmp .L5b581
.L5b43b:
	mov rax, qword ptr [rip + long_2d4a40]
	test rax, rax
	je .L5b453
	cmp dword ptr [rax + 43962520], 20967540
	jne .L5b46e
.L5b453:
	call is_player_field_ready
	lea rcx, [rip + aPlayerPedId]
	lea rsi, [rip + aTheCamera]
	test al, al
	cmovne rsi, rcx
	jmp .L5b475
.L5b46e:
	lea rsi, [rip + aTheScriptUpdat]
.L5b475:
	lea rdi, [rip + aAModHookedS]
	xor eax, eax
	call write_log_line_cc1cc
	lea rbx, [rbp - 48]
	lea r14, [rbp - 44]
	lea r15, [rbp - 52]
	lea r12, [rip + data_2d4a48]
.L5b496:
	mov rax, qword ptr [rip + long_2d4a40]
	test rax, rax
	je .L5b4eb
	cmp dword ptr [rax + 43962520], 20967540
	je .L5b4eb
	mov edi, 43962519
	call find_redirect_target
	mov rdi, rax
	call find_current_caller_mod
	mov rdi, r15
	mov esi, eax
	mov edx, 7
	call enter_mod_context
	mov rax, qword ptr [rip + long_2d4a40]
	mov ecx, 43962506
	add rax, rcx
	mov rcx, r12
	call rax
	mov rdi, r15
	call leave_mod_context
.L5b4eb:
	call is_player_field_ready
	test al, al
	je .L5b52b
	call forward_to_game_query_118d70
	test al, al
	jne .L5b52b
	mov edi, 72369319
	call find_redirect_target
	mov rdi, rax
	call find_current_caller_mod
	mov rdi, rbx
	mov esi, eax
	mov edx, 7
	call enter_mod_context
	call call_game_player_function
	mov rdi, rbx
	call leave_mod_context
.L5b52b:
	xor r13d, r13d
	call is_camera_director_ready
	test al, al
	je .L5b54c
	mov edi, 69354583
	call find_redirect_target
	mov rdi, rax
	call find_current_caller_mod
	mov r13d, eax
.L5b54c:
	mov rdi, r14
	mov esi, r13d
	mov edx, 7
	call enter_mod_context
	call forward_to_game_query_118d70
	test al, al
	jne .L5b56a
	call run_camera_apply_if_ready
.L5b56a:
	mov rdi, r14
	call leave_mod_context
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	jne .L5b496
.L5b581:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size run_hooked_mod_turn, . - run_hooked_mod_turn
.endif

// Tells whether the game's fields show that the world is set up.
.ifndef FROM_C_is_game_world_ready
	.section .text.is_game_world_ready,"ax",@progbits
	.globl is_game_world_ready
	.type is_game_world_ready,@function
is_game_world_ready:
	mov rax, qword ptr [rip + long_2d4a40]
	test rax, rax
	.byte 0x74,0x0c
	cmp dword ptr [rax + 43962520], 20967540
	.byte 0x75,0x12
	.size is_game_world_ready, . - is_game_world_ready
.endif

// True if either the player field or the camera is set up.
.ifndef FROM_C_is_player_or_camera_ready
	.section .text.is_player_or_camera_ready,"ax",@progbits
	.globl is_player_or_camera_ready
	.type is_player_or_camera_ready,@function
is_player_or_camera_ready:
	push rbp
	mov rbp, rsp
	call is_player_field_ready
	test al, al
	pop rbp
	je is_camera_director_ready
	.globl inside_5b5df
inside_5b5df:
	mov al, 1
	ret
	.size is_player_or_camera_ready, . - is_player_or_camera_ready
.endif

// Unsure: the card shows it only returns zero.
.ifndef FROM_C_get_crash_time_stamp
	.section .text.get_crash_time_stamp,"ax",@progbits
	.globl get_crash_time_stamp
	.type get_crash_time_stamp,@function
get_crash_time_stamp:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	xorps xmm0, xmm0
	lea rbx, [rbp - 32]
	movaps xmmword ptr [rbx], xmm0
	mov rdi, rbx
	xor esi, esi
	call snprintf_import
	imul rcx, qword ptr [rbx], 1000000
	mov eax, dword ptr [rbx + 8]
	add rax, rcx
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_crash_time_stamp, . - get_crash_time_stamp
.endif

// Returns the stored time adjustment value.
.ifndef FROM_C_get_time_adjustment
	.section .text.get_time_adjustment,"ax",@progbits
	.globl get_time_adjustment
	.type get_time_adjustment,@function
get_time_adjustment:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + long_35d388]
	pop rbp
	ret
	.size get_time_adjustment, . - get_time_adjustment
.endif

// Returns the tick count plus the offset gained by skipped waits.
.ifndef FROM_C_get_mod_tick_count
	.section .text.get_mod_tick_count,"ax",@progbits
	.globl get_mod_tick_count
	.type get_mod_tick_count,@function
get_mod_tick_count:
	push rbp
	mov rbp, rsp
	call get_game_tick_time
	add eax, dword ptr [rip + script_threads_int_35d390]
	pop rbp
	ret
	.size get_mod_tick_count, . - get_mod_tick_count
.endif

// Returns the milliseconds of waiting that were skipped.
.ifndef FROM_C_get_skipped_wait_time
	.section .text.get_skipped_wait_time,"ax",@progbits
	.globl get_skipped_wait_time
	.type get_skipped_wait_time,@function
get_skipped_wait_time:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + script_threads_int_35d390]
	pop rbp
	ret
	.size get_skipped_wait_time, . - get_skipped_wait_time
.endif

// Returns a microsecond counter that includes the adjustments.
.ifndef FROM_C_get_mod_microsecond_counter
	.section .text.get_mod_microsecond_counter,"ax",@progbits
	.globl get_mod_microsecond_counter
	.type get_mod_microsecond_counter,@function
get_mod_microsecond_counter:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	call get_game_tick_time
	mov eax, eax
	imul rbx, rax, 1000
	mov r14, qword ptr [rip + long_35d388]
	xorps xmm0, xmm0
	lea r15, [rbp - 48]
	movaps xmmword ptr [r15], xmm0
	mov rdi, r15
	xor esi, esi
	call snprintf_import
	imul rax, qword ptr [r15], 1000000
	mov ecx, dword ptr [r15 + 8]
	add rcx, rax
	lea rdi, [rip + script_threads_data_35d398]
	mov rsi, rbx
	mov rdx, r14
	call keep_counter_steady
	mov ecx, dword ptr [rip + script_threads_int_35d390]
	imul rcx, rcx, 1000
	add rax, rcx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size get_mod_microsecond_counter, . - get_mod_microsecond_counter
.endif

// Adjusts a counter so it never goes backwards.
.ifndef FROM_C_keep_counter_steady
	.section .text.keep_counter_steady,"ax",@progbits
	.globl keep_counter_steady
	.type keep_counter_steady,@function
keep_counter_steady:
	push rbp
	mov rbp, rsp
	mov rax, rcx
	lea r9, [rdx - 1]
	mov r8, qword ptr [rdi]
	mov cl, byte ptr [rdi + 32]
	cmp r9, rax
	jb .L68f5c
	mov rdx, rax
	cmp r8, rsi
	jne .L68f56
	mov rdx, qword ptr [rdi + 8]
.L68f56:
	test cl, cl
	cmove rdx, rax
.L68f5c:
	cmp r8, rsi
	jne .L68f7f
	test cl, cl
	je .L68f7f
	mov ecx, 250000
	add rcx, qword ptr [rdi + 8]
	cmp rdx, rcx
	jbe .L68fd2
	mov r8, rdx
	sub r8, rsi
	mov qword ptr [rdi + 24], r8
	jmp .L68fd6
.L68f7f:
	mov r9, qword ptr [rdi + 24]
	lea r8, [r9 + rsi]
	mov r10, rdx
	sub r10, r8
	neg r8
	add r8, rdx
	add r8, 31
	test r10, r10
	cmovns r8, r10
	sar r8, 5
	cmp r10, -80000
	cmovl r8, r10
	cmp r10, 80001
	cmovge r8, r10
	test cl, cl
	cmove r8, r10
	add r8, r9
	mov qword ptr [rdi + 24], r8
	mov qword ptr [rdi], rsi
	mov qword ptr [rdi + 8], rdx
	mov byte ptr [rdi + 32], 1
	jmp .L68fd6
.L68fd2:
	mov r8, qword ptr [rdi + 24]
.L68fd6:
	add rax, rsi
	sub rax, rdx
	add rax, r8
	mov rcx, qword ptr [rdi + 16]
	cmp rax, rcx
	cmovbe rax, rcx
	mov qword ptr [rdi + 16], rax
	pop rbp
	ret
	.size keep_counter_steady, . - keep_counter_steady
.endif

// Creates a mod thread with a start function and queues it.
.ifndef FROM_C_create_mod_thread
	.section .text.create_mod_thread,"ax",@progbits
	.globl create_mod_thread
	.type create_mod_thread,@function
create_mod_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp dword ptr [rip + script_threads_int_35d560], 32
	je .L695df
	mov r15d, edx
	mov r12, rsi
	mov r14, rdi
	cmp qword ptr [rip + long_35d3d0], 0
	jne .L694fc
	call create_thread_block
.L694fc:
	call create_thread_block
	test rax, rax
	je .L695df
	mov rbx, rax
	mov qword ptr [rax + 7864], r14
	mov qword ptr [rax + 7872], r12
	movzx eax, r15b
	mov dword ptr [rbx + 7832], eax
	mov rdi, r14
	call find_current_caller_mod
	mov dword ptr [rbx + 7880], eax
	test eax, eax
	jne .L69565
	cmp dword ptr [rip + long_203d40], 0
	je .L6955d
	mov r14, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor ecx, ecx
	cmp r14, rax
	movzx eax, byte ptr [rip + long_203d40]
	cmovne eax, ecx
	jmp .L6955f
.L6955d:
	xor eax, eax
.L6955f:
	mov dword ptr [rbx + 7880], eax
.L69565:
	mov eax, dword ptr [rip + script_threads_int_35d670]
	mov ecx, dword ptr [rip + script_threads_int_35d560]
	lea edx, [rcx + 1]
	mov dword ptr [rip + script_threads_int_35d560], edx
	lea edx, [rcx + rax]
	add edx, 31
	add ecx, eax
	cmovns edx, ecx
	and edx, -32
	sub ecx, edx
	movsxd rax, ecx
	lea rcx, [rip + script_threads_data_35d570]
	mov qword ptr [rcx + 8*rax], rbx
	lea rdi, [rip + run_next_queued_thread]
	mov esi, 1
	call forward_two_argument_call
	test al, al
	jne .L695e1
	dec dword ptr [rip + script_threads_int_35d560]
	xor r14d, r14d
.L695b6:
	mov rdi, qword ptr [rbx + 8*r14 + 6656]
	call free
	mov qword ptr [rbx + 8*r14 + 6656], 0
	inc r14
	cmp r14, 16
	jne .L695b6
	mov byte ptr [rbx + 7836], 0
.L695df:
	xor ebx, ebx
.L695e1:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size create_mod_thread, . - create_mod_thread
.endif

// Takes the next waiting mod thread from the queue and runs it.
.ifndef FROM_C_run_next_queued_thread
	.section .text.run_next_queued_thread,"ax",@progbits
	.globl run_next_queued_thread
	.type run_next_queued_thread,@function
run_next_queued_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, dword ptr [rip + script_threads_int_35d560]
	test eax, eax
	je .L69845
	movsxd rcx, dword ptr [rip + script_threads_int_35d670]
	lea rdx, [rip + script_threads_data_35d570]
	mov rbx, qword ptr [rdx + 8*rcx]
	lea edx, [rcx + 1]
	lea esi, [rcx + 32]
	test edx, edx
	cmovns esi, edx
	and esi, -32
	neg esi
	add ecx, esi
	inc ecx
	mov dword ptr [rip + script_threads_int_35d670], ecx
	dec eax
	mov dword ptr [rip + script_threads_int_35d560], eax
	mov rdi, rbx
	call switch_thread_block_start
	test al, al
	je .L69845
	stmxcsr dword ptr [rbp - 52]
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [rip + script_threads_int_1ea788], eax
	mov dword ptr [rbp - 48], 8064
	ldmxcsr dword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rbx
	mov eax, dword ptr [rbx + 7816]
	lea ecx, [rax - 4096]
	add eax, 4294963203
	test ecx, ecx
	cmovns eax, ecx
	sar eax, 2
	cdqe
	lea rax, [rax + 4*rax]
	lea rcx, [rip + script_threads_data_35d680]
	mov qword ptr [rcx + 8*rax], rbp
	mov qword ptr [rcx + 8*rax + 16], rsp
	lea rdx, [rip + inside_696ab]
	mov qword ptr [rcx + 8*rax + 8], rdx
	xor eax, eax
	jmp .L696b0
	.globl inside_696ab
inside_696ab:
	mov eax, 1
.L696b0:
	test eax, eax
	mov r14, qword ptr [rbp - 64]
	jne .L69763
	cmp dword ptr [r14 + 7832], 0
	je .L696cd
	xor edi, edi
	call give_mods_frame_turn
.L696cd:
	cmp byte ptr [r14 + 7839], 0
	jne .L69854
	mov edi, 2
	call call_tls_callbacks_start
	mov ebx, 512
	or ebx, dword ptr [r14 + 7880]
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .L69734
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L69734
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.L69734:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], ebx
	mov dword ptr [rip + data_203d44], ebx
	mov rcx, qword ptr [r14 + 7872]
	call qword ptr [r14 + 7864]
	mov dword ptr [r14 + 7824], eax
.L69763:
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .L697a6
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L697a6
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.L697a6:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], 0
	mov rbx, qword ptr [rip + long_35d4d0]
	test rbx, rbx
	jne .L697e2
	mov rbx, qword ptr [rip + long_35d3d0]
	test rbx, rbx
	jne .L697e2
	call create_thread_block
	mov rbx, qword ptr [rip + long_35d3d0]
.L697e2:
	mov rdi, rbx
	call retire_fiber_data
	mov edi, 3
	call call_tls_callbacks_start
	mov rdi, rbx
	call forward_to_memory_routine
	xor r14d, r14d
.L697ff:
	mov rdi, qword ptr [rbx + 8*r14 + 6656]
	call free
	mov qword ptr [rbx + 8*r14 + 6656], 0
	inc r14
	cmp r14, 16
	jne .L697ff
	mov byte ptr [rbx + 7837], 1
	cmp byte ptr [rbx + 7838], 0
	je .L69838
	mov byte ptr [rbx + 7836], 0
.L69838:
	mov eax, dword ptr [rip + script_threads_int_1ea788]
	mov dword ptr [rbp - 44], eax
	ldmxcsr dword ptr [rbp - 44]
.L69845:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L69854:
	mov edi, dword ptr [r14 + 7824]
	call .L69860
	.globl inside_69860
inside_69860:
.L69860:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	mov r14, qword ptr [rip + long_35d4d0]
	mov rax, qword ptr [rip + long_35d3d0]
	test r14, r14
	je .L698d0
.L6987c:
	test rax, rax
	jne .L6988d
	call create_thread_block
	mov rax, qword ptr [rip + long_35d3d0]
.L6988d:
	cmp r14, rax
	je .L698d5
	mov dword ptr [r14 + 7824], ebx
	mov eax, dword ptr [r14 + 7816]
	lea ecx, [rax - 4096]
	add eax, 4294963203
	test ecx, ecx
	cmovns eax, ecx
	sar eax, 2
	cdqe
	lea rax, [rax + 4*rax]
	lea rcx, [rip + script_threads_data_35d680]
	mov rbp, qword ptr [rcx + 8*rax]
	mov rdx, qword ptr [rcx + 8*rax + 8]
	mov rsp, qword ptr [rcx + 8*rax + 16]
	jmp rdx
.L698d0:
	test rax, rax
	je .L698de
.L698d5:
	xor edi, edi
	call give_mods_frame_turn
	jmp .L698d5
.L698de:
	call create_thread_block
	mov rax, qword ptr [rip + long_35d3d0]
	mov r14, rax
	jmp .L6987c
	.size run_next_queued_thread, . - run_next_queued_thread
.endif

// Lets the mod threads run for a frame and logs long stalls.
.ifndef FROM_C_give_mods_frame_turn
	.section .text.give_mods_frame_turn,"ax",@progbits
	.globl give_mods_frame_turn
	.type give_mods_frame_turn,@function
give_mods_frame_turn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov r14d, edi
	mov rax, qword ptr [rip + script_threads_long_35e818]
	test rax, rax
	je .L6991f
	cmp qword ptr [rip + long_35d4d0], rax
	je .L69ccb
.L6991f:
	call is_running_on_signal_stack
	test al, al
	je .L6992f
	xor eax, eax
	jmp .L69cb9
.L6992f:
	mov rbx, qword ptr [rip + long_35d4d0]
	test rbx, rbx
	jne .L69953
	mov rbx, qword ptr [rip + long_35d3d0]
	test rbx, rbx
	jne .L69953
	call create_thread_block
	mov rbx, qword ptr [rip + long_35d3d0]
.L69953:
	lea rdi, [rbp - 176]
	call get_frame_timing_report
	xorps xmm0, xmm0
	lea r15, [rbp - 64]
	movaps xmmword ptr [r15], xmm0
	mov rdi, r15
	xor esi, esi
	call snprintf_import
	imul rax, qword ptr [r15], 1000000
	mov r15d, dword ptr [r15 + 8]
	add r15, rax
	sub r15, qword ptr [rip + long_35d388]
	call get_script_tick_count
	mov ecx, dword ptr [rip + script_threads_int_35e860]
	cmp ecx, 6
	je .L69a06
	mov r13, rax
	mov r12, rdx
	mov eax, dword ptr [rip + script_threads_long_35e850]
	mov edx, r13d
	sub edx, eax
	cmp edx, 600
	jb .L69a06
	mov r8, r13
	shr r8, 32
	inc ecx
	mov dword ptr [rip + script_threads_int_35e860], ecx
	mov edi, dword ptr [rip + script_threads_data_35e854]
	lea esi, [r8 + r13]
	add eax, edi
	sub esi, eax
	mov rdx, r12
	shr rdx, 32
	sub edx, dword ptr [rip + script_threads_data_35e85c]
	mov eax, dword ptr [rip + script_threads_long_35e858]
	mov ecx, r12d
	sub ecx, eax
	sub r8d, edi
	lea rdi, [rip + aTurnsOfTheMods]
	xor eax, eax
	call write_log_line_cc1cc
	mov qword ptr [rip + script_threads_long_35e850], r13
	mov qword ptr [rip + script_threads_long_35e858], r12
.L69a06:
	cmp r15, 500000
	jb .L69bfd
	mov rcx, qword ptr [rbp - 168]
	test rcx, rcx
	je .L69bfd
	mov eax, dword ptr [rip + script_threads_int_35e848]
	cmp eax, 20
	je .L69bfd
	inc eax
	mov dword ptr [rip + script_threads_int_35e848], eax
	movq xmm0, r15
	shr r15, 3
	movabs rdx, 2361183241434822607
	movdqa xmm1, xmmword ptr [rip + block_16b380]
	punpckldq xmm0, xmm1
	movdqa xmm3, xmm1
	movapd xmm1, xmmword ptr [rip + block_16b100]
	subpd xmm0, xmm1
	haddpd xmm0, xmm0
	movapd xmm2, xmm0
	mov rax, r15
	mul rdx
	movq xmm0, qword ptr [rbp - 176]
	punpckldq xmm0, xmm3
	subpd xmm0, xmm1
	movapd xmm4, xmm1
	haddpd xmm0, xmm0
	shr rdx, 4
	movq xmm1, rcx
	punpckldq xmm1, xmm3
	movdqa xmm5, xmm3
	subpd xmm1, xmm4
	haddpd xmm1, xmm1
	mulsd xmm0, xmm2
	movapd xmm3, xmm2
	movapd xmmword ptr [rbp - 192], xmm2
	divsd xmm0, xmm1
	movsd xmm2, qword ptr [rip + long_16d310]
	divsd xmm0, xmm2
	cvttsd2si rcx, xmm0
	mov r8, qword ptr [rbp - 152]
	mov eax, dword ptr [rbp - 160]
	mov r9d, dword ptr [rbp - 156]
	movq xmm0, qword ptr [rbp - 144]
	punpckldq xmm0, xmm5
	subpd xmm0, xmm4
	haddpd xmm0, xmm0
	mulsd xmm0, xmm3
	divsd xmm0, xmm1
	divsd xmm0, xmm2
	cvttsd2si rsi, xmm0
	mov dword ptr [rsp], esi
	lea rdi, [rip + aTheModStoppedT]
	mov esi, edx
	mov edx, eax
	xor eax, eax
	call write_log_line_cc1cc
	movsd xmm1, qword ptr [rbp - 112]
	movapd xmm3, xmmword ptr [rip + block_16b380]
	unpcklps xmm1, xmm3
	movapd xmm4, xmmword ptr [rip + block_16b100]
	subpd xmm1, xmm4
	haddpd xmm1, xmm1
	movsd xmm0, qword ptr [rbp - 168]
	unpcklps xmm0, xmm3
	subpd xmm0, xmm4
	haddpd xmm0, xmm0
	movapd xmm2, xmmword ptr [rbp - 192]
	mulsd xmm1, xmm2
	divsd xmm1, xmm0
	movsd xmm5, qword ptr [rip + long_16d310]
	divsd xmm1, xmm5
	cvttsd2si rsi, xmm1
	movsd xmm1, qword ptr [rbp - 96]
	unpcklps xmm1, xmm3
	subpd xmm1, xmm4
	haddpd xmm1, xmm1
	mulsd xmm1, xmm2
	divsd xmm1, xmm0
	divsd xmm1, xmm5
	cvttsd2si rcx, xmm1
	movsd xmm1, qword ptr [rbp - 80]
	unpcklps xmm1, xmm3
	subpd xmm1, xmm4
	haddpd xmm1, xmm1
	mov edx, dword ptr [rbp - 104]
	mulsd xmm1, xmm2
	divsd xmm1, xmm0
	divsd xmm1, xmm5
	cvttsd2si r9, xmm1
	movsd xmm1, qword ptr [rbp - 136]
	unpcklps xmm1, xmm3
	subpd xmm1, xmm4
	haddpd xmm1, xmm1
	mov r8d, dword ptr [rbp - 88]
	mov eax, dword ptr [rbp - 72]
	mulsd xmm1, xmm2
	divsd xmm1, xmm0
	divsd xmm1, xmm5
	cvttsd2si rdi, xmm1
	movups xmm0, xmmword ptr [rbp - 128]
	movups xmmword ptr [rsp + 16], xmm0
	mov dword ptr [rsp], eax
	mov dword ptr [rsp + 8], edi
	lea rdi, [rip + aOutsideOfNativ]
	xor eax, eax
	call write_log_line_cc1cc
.L69bfd:
	stmxcsr dword ptr [rbp - 176]
	mov r15d, dword ptr [rbp - 176]
	mov eax, dword ptr [rip + script_threads_int_1ea788]
	mov dword ptr [rbp - 64], eax
	ldmxcsr dword ptr [rbp - 64]
	call clear_menu_busy_flag
	mov edi, r14d
	call sleep_or_keep_waiting
	stmxcsr dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 48]
	mov dword ptr [rip + script_threads_int_1ea788], ecx
	mov dword ptr [rbp - 44], r15d
	ldmxcsr dword ptr [rbp - 44]
	test al, al
	je .L69c98
.L69c3e:
	mov r14b, 1
	cmp dword ptr [rbx + 7832], 0
	je .L69c9b
	cmp byte ptr [rbx + 7839], 0
	jne .L69c9b
	stmxcsr dword ptr [rbp - 176]
	mov r15d, dword ptr [rbp - 176]
	mov eax, dword ptr [rip + script_threads_int_1ea788]
	mov dword ptr [rbp - 64], eax
	ldmxcsr dword ptr [rbp - 64]
	call clear_menu_busy_flag
	xor r14d, r14d
	xor edi, edi
	call sleep_or_keep_waiting
	stmxcsr dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 48]
	mov dword ptr [rip + script_threads_int_1ea788], ecx
	mov dword ptr [rbp - 44], r15d
	ldmxcsr dword ptr [rbp - 44]
	test al, al
	jne .L69c3e
	jmp .L69c9b
.L69c98:
	xor r14d, r14d
.L69c9b:
	movzx esi, r14b
	mov rdi, rbx
	call restore_thread_block_after_turn
	cmp byte ptr [rbx + 7839], 0
	je .L69cb9
	cmp byte ptr [rbx + 7837], 0
	je .L69cd2
.L69cb9:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L69ccb:
	xor edi, edi
	call leave_mod_turn
.L69cd2:
	mov edi, dword ptr [rbx + 7824]
	call inside_69860
	.globl inside_69cdd
inside_69cdd:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call is_large_window_active
	mov ebx, eax
	call is_input_event_recent
	test al, al
	mov eax, 40000
	mov ecx, 11000
	cmovne ecx, eax
	xor eax, eax
	test bl, bl
	cmovne eax, ecx
	mov ecx, dword ptr [rip + script_threads_int_1ea770]
	cmp ecx, eax
	cmova eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size give_mods_frame_turn, . - give_mods_frame_turn
.endif

// Checks now and then how long a mod has run and yields.
.ifndef FROM_C_yield_if_running_too_long
	.section .text.yield_if_running_too_long,"ax",@progbits
	.globl yield_if_running_too_long
	.type yield_if_running_too_long,@function
yield_if_running_too_long:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov rax, rdx
	sub rax, qword ptr [rip + script_threads_long_35db80]
	cmp rax, 65536
	jb .L69e2f
	mov qword ptr [rip + script_threads_long_35db80], rdx
	mov rax, qword ptr [rip + script_threads_long_35e818]
	mov rbx, qword ptr [rip + long_35d4d0]
	test rax, rax
	je .L69d66
	cmp rbx, rax
	je .L69e2f
.L69d66:
	mov rax, qword ptr [rip + long_35d3d0]
	test rbx, rbx
	je .L69e2a
.L69d76:
	test rax, rax
	jne .L69d87
	call create_thread_block
	mov rax, qword ptr [rip + long_35d3d0]
.L69d87:
	cmp rbx, rax
	je .L69e2f
	xorps xmm0, xmm0
	lea rbx, [rbp - 48]
	movaps xmmword ptr [rbx], xmm0
	xor r14d, r14d
	mov rdi, rbx
	xor esi, esi
	call snprintf_import
	imul rax, qword ptr [rbx], 1000000
	mov r15d, dword ptr [rbx + 8]
	add r15, rax
	sub r15, qword ptr [rip + long_35d388]
	call is_large_window_active
	mov ebx, eax
	call is_input_event_recent
	test al, al
	mov eax, 40000
	mov ecx, 11000
	cmovne ecx, eax
	test bl, bl
	cmove ecx, r14d
	mov eax, dword ptr [rip + script_threads_int_1ea770]
	cmp eax, ecx
	cmova ecx, eax
	cmp r15, rcx
	jbe .L69e2f
	mov r14, qword ptr [rip + long_35d388]
	call is_large_window_active
	mov ebx, eax
	xor edi, edi
	call give_mods_frame_turn
	test bl, bl
	jne .L69e2f
	test al, al
	je .L69e2f
	mov rsi, qword ptr [rip + long_35d388]
	sub rsi, r14
	lea rdi, [rip + script_threads_int_1ea770]
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x24,0x00,0x00,0x00
.L69e2a:
	test rax, rax
	je .L69e3a
.L69e2f:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L69e3a:
	call create_thread_block
	mov rax, qword ptr [rip + long_35d3d0]
	mov rbx, rax
	jmp .L69d76
	push rbp
	mov rbp, rsp
	cmp rsi, 4000
	jb .L69ed3
	mov eax, 100000
	cmp rsi, rax
	cmovb rax, rsi
	mov ecx, dword ptr [rdi + 4]
	lea esi, [rcx - 1]
	mov edx, eax
	cmp esi, eax
	jae .L69e82
	mov edx, ecx
	imul rdx, rdx, 1374389535
	shr rdx, 37
	add edx, ecx
.L69e82:
	mov dword ptr [rdi + 4], edx
	mov ecx, edx
	mov esi, 2863311531
	mov r8d, 3435973837
	imul r8, rcx
	imul rcx, rsi
	shr rcx, 33
	shr r8, 35
	add r8d, edx
	mov edx, dword ptr [rdi]
	cmp r8d, eax
	jae .L69eb8
	add edx, edx
	imul rdx, rsi
	shr rdx, 33
	jmp .L69ebe
.L69eb8:
	add edx, 1000
.L69ebe:
	cmp edx, ecx
	cmovb ecx, edx
	cmp ecx, 2001
	mov eax, 2000
	cmovae eax, ecx
	mov dword ptr [rdi], eax
.L69ed3:
	pop rbp
	ret
	.size yield_if_running_too_long, . - yield_if_running_too_long
.endif

// Slows a mod thread that polls without sleeping.
.ifndef FROM_C_throttle_busy_polling_thread
	.section .text.throttle_busy_polling_thread,"ax",@progbits
	.globl throttle_busy_polling_thread
	.type throttle_busy_polling_thread,@function
throttle_busy_polling_thread:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, qword ptr [rip + long_35d4d0]
	test r14, r14
	jne .L69f04
	mov r14, qword ptr [rip + long_35d3d0]
	test r14, r14
	jne .L69f04
	call create_thread_block
	mov r14, qword ptr [rip + long_35d3d0]
.L69f04:
	cmp qword ptr [r14 + 7864], 0
	je .L69fd4
	mov rax, qword ptr [rip + script_threads_long_35e818]
	test rax, rax
	je .L69f2b
	cmp qword ptr [rip + long_35d4d0], rax
	je .L69fd4
.L69f2b:
	inc dword ptr [r14 + 7840]
	xorps xmm0, xmm0
	lea rbx, [rbp - 32]
	movaps xmmword ptr [rbx], xmm0
	mov rdi, rbx
	xor esi, esi
	call snprintf_import
	imul rax, qword ptr [rbx], 1000000
	mov ecx, dword ptr [rbx + 8]
	add rcx, rax
	sub rcx, qword ptr [rip + long_35d388]
	cmp rcx, 1001
	jb .L69fd4
	cmp dword ptr [r14 + 7840], 101
	jb .L69fbe
	mov rax, qword ptr [rip + script_threads_long_35db88]
	mov ecx, dword ptr [r14 + 7880]
	mov edx, 1
	shl rdx, cl
	bt rax, rcx
	jb .L69fbe
	or rdx, rax
	mov qword ptr [rip + script_threads_long_35db88], rdx
	mov rdi, qword ptr [r14 + 7864]
	call find_module_by_address
	test rax, rax
	je .L69fa9
	mov rsi, qword ptr [rax]
	jmp .L69fb0
.L69fa9:
	lea rsi, [rip + aAMod]
.L69fb0:
	lea rdi, [rip + aAThreadOfSPoll]
	xor eax, eax
	call write_log_line_cc1cc
.L69fbe:
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	je .L69fd4
	mov dword ptr [r14 + 7840], 0
.L69fd4:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size throttle_busy_polling_thread, . - throttle_busy_polling_thread
.endif

// Stores why the turn ended and jumps back to the game.
.ifndef FROM_C_leave_mod_turn
	.section .text.leave_mod_turn,"ax",@progbits
	.globl leave_mod_turn
	.type leave_mod_turn,@function
leave_mod_turn:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + script_threads_byte_35e830], dil
	mov rsi, qword ptr [rip + script_threads_block_35e838]
	lea rdi, [rip + script_threads_data_35e840]
	call store_stack_frame_pointer
	ud2
	.size leave_mod_turn, . - leave_mod_turn
.endif

// Restores thread records and the thread block after a switch.
.ifndef FROM_C_restore_thread_block_after_turn
	.section .text.restore_thread_block_after_turn,"ax",@progbits
	.globl restore_thread_block_after_turn
	.type restore_thread_block_after_turn,@function
restore_thread_block_after_turn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, esi
	mov r14, rdi
	cmp dword ptr [rip + long_203d40], 0
	je .L6a033
	mov r12, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor r15d, r15d
	cmp r12, rax
	jne .L6a036
	mov r15d, dword ptr [rip + long_203d40]
	jmp .L6a036
.L6a033:
	xor r15d, r15d
.L6a036:
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .L6a079
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L6a079
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.L6a079:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], 0
	call poll_mod_tasks
	call build_vehicle_part_catalogue
	call update_pad_actions_if_ready
	call update_timer_field_if_ready
	call inside_5ba4d
	call hook_pause_menu
	call start_pose_turn_if_hooked
	call update_camera_without_mod_turn
	call update_builtin_modules
	call check_lock_free_to_flag
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .L6a106
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L6a106
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.L6a106:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], r15d
	test r15d, r15d
	je .L6a127
	mov dword ptr [rip + data_203d44], r15d
.L6a127:
	mov rdi, r14
	call switch_thread_block_start
	and al, bl
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_thread_block_after_turn, . - restore_thread_block_after_turn
.endif

// Queues a call for the game's script thread and returns its success.
.ifndef FROM_C_run_call_on_script_thread
	.section .text.run_call_on_script_thread,"ax",@progbits
	.globl run_call_on_script_thread
	.type run_call_on_script_thread,@function
run_call_on_script_thread:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov eax, edi
	lea rbx, [rbp - 32]
	mov qword ptr [rbx], rsi
	mov qword ptr [rbx + 8], rdx
	mov byte ptr [rbx + 16], 0
	lea rdi, [rip + return_zero_task_result]
	lea rdx, [rip + run_mod_script_turn]
	mov esi, eax
	mov rcx, rbx
	call forward_four_argument_game_call
	cmp byte ptr [rbx + 16], 0
	setne cl
	and al, cl
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size run_call_on_script_thread, . - run_call_on_script_thread
.endif

// Returns zero.
.ifndef FROM_C_return_zero_task_result
	.section .text.return_zero_task_result,"ax",@progbits
	.globl return_zero_task_result
	.type return_zero_task_result,@function
return_zero_task_result:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	xorps xmm0, xmm0
	lea rbx, [rbp - 32]
	movaps xmmword ptr [rbx], xmm0
	mov rdi, rbx
	xor esi, esi
	call snprintf_import
	imul rcx, qword ptr [rbx], 1000000
	mov rax, qword ptr [rbx + 8]
	and eax, -8
	add rax, rcx
	shr rax, 3
	movabs rcx, 2361183241434822607
	mul rcx
	mov rax, rdx
	shr rax, 4
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size return_zero_task_result, . - return_zero_task_result
.endif

// Waits, yielding as needed, until a test succeeds or time runs out.
.ifndef FROM_C_wait_until_condition_true
	.section .text.wait_until_condition_true,"ax",@progbits
	.globl wait_until_condition_true
	.type wait_until_condition_true,@function
wait_until_condition_true:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov ebx, edx
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], rdi
	mov r12, qword ptr [rip + long_35d4d0]
	test r12, r12
	jne .L6a208
	mov r12, qword ptr [rip + long_35d3d0]
	test r12, r12
	jne .L6a208
	call create_thread_block
	mov r12, qword ptr [rip + long_35d3d0]
.L6a208:
	call get_game_tick_time
	mov r13d, eax
	mov r14d, dword ptr [rip + script_threads_int_35d390]
	mov rdi, qword ptr [rbp - 72]
	call qword ptr [rbp - 64]
	mov cl, 1
	test al, al
	jne .L6a3a1
	add r14d, r13d
	cmp ebx, -1
	setne byte ptr [rbp - 41]
	mov qword ptr [rbp - 80], r14
	lea eax, [r14 + rbx]
	mov dword ptr [rbp - 48], eax
	xor r15d, r15d
.L6a240:
	cmp ebx, -1
	je .L6a35f
	call get_game_tick_time
	mov ecx, dword ptr [rip + script_threads_int_35d390]
	sub eax, dword ptr [rbp - 80]
	add eax, ecx
	cmp eax, ebx
	jae .L6a39f
	mov byte ptr [r12 + 7844], 1
	mov al, byte ptr [rbp - 41]
	mov byte ptr [r12 + 7845], al
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [r12 + 7848], eax
	cmp ecx, 599999
	ja .L6a375
	cmp dword ptr [rip + script_threads_int_35d560], 0
	jg .L6a375
	mov rdi, r12
	call check_thread_can_switch
	test al, al
	je .L6a375
	call get_game_tick_time
	mov ecx, dword ptr [r12 + 7848]
	add eax, dword ptr [rip + script_threads_int_35d390]
	sub ecx, eax
	mov dword ptr [rbp - 52], ecx
	test ecx, ecx
	jle .L6a375
	xor r14d, r14d
.L6a2cc:
	lea rax, [rip + long_35d3d0]
	mov r13, qword ptr [r14 + rax]
	cmp r13, r12
	je .L6a318
	mov rdi, r13
	call check_thread_can_switch
	test r15b, r15b
	je .L6a314
	test al, al
	je .L6a314
	cmp byte ptr [r13 + 7844], 0
	je .L6a375
	cmp byte ptr [r13 + 7845], 0
	je .L6a318
	mov eax, dword ptr [r13 + 7848]
	cmp eax, dword ptr [r12 + 7848]
	jns .L6a318
	jmp .L6a375
.L6a314:
	test al, al
	jne .L6a375
.L6a318:
	add r14, 8
	cmp r14, 256
	jne .L6a2cc
	mov eax, dword ptr [rip + script_threads_int_35e870]
	test r15b, r15b
	jne .L6a335
	cmp eax, 7
	jg .L6a375
.L6a335:
	inc eax
	test r15b, r15b
	mov ecx, 1
	cmovne eax, ecx
	mov ecx, dword ptr [rbp - 52]
	add dword ptr [rip + script_threads_int_35d390], ecx
	mov dword ptr [rip + script_threads_int_35e870], eax
	mov byte ptr [r12 + 7844], 0
	xor r15d, r15d
	jmp .L6a38c
.L6a35f:
	mov word ptr [r12 + 7844], 1
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [r12 + 7848], eax
.L6a375:
	xor edi, edi
	call give_mods_frame_turn
	mov byte ptr [r12 + 7844], 0
	mov r15b, 1
	test al, al
	je .L6a39f
.L6a38c:
	mov rdi, qword ptr [rbp - 72]
	call qword ptr [rbp - 64]
	test al, al
	je .L6a240
	mov cl, 1
	jmp .L6a3a1
.L6a39f:
	xor ecx, ecx
.L6a3a1:
	mov eax, ecx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size wait_until_condition_true, . - wait_until_condition_true
.endif

// Repeats a test, giving up the turn until it succeeds or times out.
.ifndef FROM_C_block_thread_until_ready
	.section .text.block_thread_until_ready,"ax",@progbits
	.globl block_thread_until_ready
	.type block_thread_until_ready,@function
block_thread_until_ready:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12d, edx
	mov r14, rsi
	mov r15, rdi
	mov rbx, qword ptr [rip + long_35d4d0]
	test rbx, rbx
	jne .L6a3f0
	mov rbx, qword ptr [rip + long_35d3d0]
	test rbx, rbx
	jne .L6a3f0
	call create_thread_block
	mov rbx, qword ptr [rip + long_35d3d0]
.L6a3f0:
	mov rdi, r14
	call r15
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .L6a422
	mov rax, qword ptr [rip + script_threads_long_35e818]
	test rax, rax
	je .L6a417
	cmp qword ptr [rip + long_35d4d0], rax
	je .L6a57e
.L6a417:
	call is_running_on_signal_stack
	test al, al
	je .L6a427
	xor eax, eax
.L6a422:
	jmp .L6a510
.L6a427:
	xorps xmm0, xmm0
	lea r13, [rbp - 80]
	movaps xmmword ptr [r13], xmm0
	mov rdi, r13
	xor esi, esi
	call snprintf_import
	imul rax, qword ptr [r13], 1000000
	mov r13d, dword ptr [r13 + 8]
	add r13, rax
	sub r13, qword ptr [rip + long_35d388]
	mov rax, qword ptr [rip + long_35d3d0]
	test rax, rax
	jne .L6a46b
	call create_thread_block
	mov rax, qword ptr [rip + long_35d3d0]
.L6a46b:
	cmp rbx, rax
	je .L6a4bc
	call is_large_window_active
	mov byte ptr [rbp - 41], al
	call is_input_event_recent
	test al, al
	mov eax, 40000
	mov ecx, 11000
	cmovne ecx, eax
	xor eax, eax
	cmp byte ptr [rbp - 41], 0
	cmovne eax, ecx
	mov ecx, dword ptr [rip + script_threads_int_1ea770]
	cmp ecx, eax
	cmova eax, ecx
	shr eax
	cmp r13, rax
	jae .L6a4bc
	mov eax, dword ptr [rbx + 7856]
	test eax, eax
	jle .L6a4bc
	mov ecx, dword ptr [rbx + 7852]
	sub ecx, r12d
	jae .L6a51f
.L6a4bc:
	call get_game_tick_time
	mov r13d, eax
	add r13d, dword ptr [rip + script_threads_int_35d390]
	mov rdi, r15
	mov rsi, r14
	mov edx, r12d
	call wait_until_condition_true
	mov r14d, eax
	call get_game_tick_time
	sub eax, r13d
	add eax, dword ptr [rip + script_threads_int_35d390]
	xor ecx, ecx
	sub eax, r12d
	cmovb eax, ecx
	cmp eax, 33
	mov ecx, 33
	cmovb ecx, eax
	mov dword ptr [rbx + 7852], ecx
	mov dword ptr [rbx + 7856], 2
	mov eax, r14d
.L6a510:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6a51f:
	mov dword ptr [rbx + 7852], ecx
	dec eax
	mov dword ptr [rbx + 7856], eax
	stmxcsr dword ptr [rbp - 80]
	mov r12d, dword ptr [rbp - 80]
	mov eax, dword ptr [rip + script_threads_int_1ea788]
	mov dword ptr [rbp - 56], eax
	ldmxcsr dword ptr [rbp - 56]
	call clear_menu_busy_flag
	call forward_to_game_query_1192d0
	stmxcsr dword ptr [rbp - 52]
	mov ecx, dword ptr [rbp - 52]
	mov dword ptr [rip + script_threads_int_1ea788], ecx
	mov dword ptr [rbp - 48], r12d
	ldmxcsr dword ptr [rbp - 48]
	movzx esi, al
	mov rdi, rbx
	call restore_thread_block_after_turn
	sub qword ptr [rip + long_35d388], r13
	mov rdi, r14
	call r15
	jmp .L6a422
.L6a57e:
	xor edi, edi
	call leave_mod_turn
	.size block_thread_until_ready, . - block_thread_until_ready
.endif

// Entry on the game's script thread that sets up the mod thread and runs it.
.ifndef FROM_C_run_mod_script_turn
	.section .text.run_mod_script_turn,"ax",@progbits
	.globl run_mod_script_turn
	.type run_mod_script_turn,@function
run_mod_script_turn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rip + script_threads_block_35e820], xmm0
	mov byte ptr [rip + script_threads_byte_35e830], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + script_threads_block_35e838], xmm0
	mov rax, qword ptr [rip + script_threads_long_35e818]
	test rax, rax
	jne .L6a67b
	call create_thread_block
	mov qword ptr [rip + script_threads_long_35e818], rax
	test rax, rax
	je .L6a679
	mov byte ptr [rax + 7837], 1
	jmp .L6a67b
.L6a679:
	xor eax, eax
.L6a67b:
	mov cl, 1
	cmp qword ptr [rip + script_threads_long_35e868], 0
	jne .L6a6a8
	mov edi, 524288
	call allocate_guarded_mod_stack
	mov rcx, rax
	mov qword ptr [rip + script_threads_long_35e868], rax
	mov rax, qword ptr [rip + script_threads_long_35e818]
	test rcx, rcx
	setne cl
.L6a6a8:
	mov qword ptr [rbp - 48], 0
	test cl, cl
	je .L6a81b
	test rax, rax
	je .L6a81b
	mov rax, qword ptr [rip + long_35d3c0]
	test rax, rax
	je .L6a81b
	lea rsi, [rbp - 48]
	mov edi, 130
	call rax
	test eax, eax
	jne .L6a81b
	mov r15, qword ptr [rip + long_35d4d0]
	mov r12, qword ptr [rip + long_35d388]
	mov rdi, qword ptr [rip + script_threads_long_35e818]
	call switch_thread_block_start
	test al, al
	je .L6a80d
	mov rax, qword ptr [rip + script_threads_long_35e868]
	and rax, -16
	mov qword ptr [rax + 524280], 0
	lea rcx, [rip + jump_back_to_game]
	mov qword ptr [rax + 524272], rcx
	lea r14, [rax + 524224]
	xorps xmm0, xmm0
	movaps xmmword ptr [rax + 524224], xmm0
	movaps xmmword ptr [rax + 524240], xmm0
	movaps xmmword ptr [rax + 524256], xmm0
	cmp dword ptr [rip + long_203d40], 0
	je .L6a77d
	mov qword ptr [rbp - 56], r12
	mov r12, r15
	mov r15, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor r13d, r13d
	cmp r15, rax
	jne .L6a774
	mov r13d, dword ptr [rip + long_203d40]
.L6a774:
	mov r15, r12
	mov r12, qword ptr [rbp - 56]
	jmp .L6a780
.L6a77d:
	xor r13d, r13d
.L6a780:
	lea rdi, [rip + script_threads_block_35e838]
	mov rsi, r14
	call store_stack_frame_pointer
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .L6a7d2
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L6a7d2
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.L6a7d2:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], r13d
	test r13d, r13d
	je .L6a7f3
	mov dword ptr [rip + data_203d44], r13d
.L6a7f3:
	lea rsi, [rbp - 48]
	mov edi, 131
	call qword ptr [rip + long_35d3c0]
	mov qword ptr [rip + long_35e7f8], 0
.L6a80d:
	mov qword ptr [rip + long_35d4d0], r15
	mov qword ptr [rip + long_35d388], r12
.L6a81b:
	mov al, byte ptr [rip + script_threads_byte_35e830]
	mov byte ptr [rbx + 16], al
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size run_mod_script_turn, . - run_mod_script_turn
.endif

// Calls the saved return function.
.ifndef FROM_C_jump_back_to_game
	.section .text.jump_back_to_game,"ax",@progbits
	.globl jump_back_to_game
	.type jump_back_to_game,@function
jump_back_to_game:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + script_threads_data_35e828]
	call qword ptr [rip + script_threads_block_35e820]
	mov edi, 1
	call leave_mod_turn
	.size jump_back_to_game, . - jump_back_to_game
.endif

// Tells whether another thread block may be switched to.
.ifndef FROM_C_check_thread_can_switch
	.section .text.check_thread_can_switch,"ax",@progbits
	.globl check_thread_can_switch
	.type check_thread_can_switch,@function
check_thread_can_switch:
	xor eax, eax
	test rdi, rdi
	je .L6a872
	cmp qword ptr [rip + long_35d3d0], rdi
	je .L6a872
	cmp byte ptr [rdi + 7836], 0
	je .L6a870
	cmp byte ptr [rdi + 7837], 0
	.byte 0x74,0x03
.L6a870:
	xor eax, eax
.L6a872:
	ret
	.size check_thread_can_switch, . - check_thread_can_switch
.endif

// Returns the opposite of a thread state test.
.ifndef FROM_C_is_thread_not_finished
	.section .text.is_thread_not_finished,"ax",@progbits
	.globl is_thread_not_finished
	.type is_thread_not_finished,@function
is_thread_not_finished:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rdi + 7864]
	call is_module_at_address_flagged
	xor al, 1
	pop rbp
	ret
	.size is_thread_not_finished, . - is_thread_not_finished
.endif

// Unsure: returns a fixed table of pointers.
.ifndef FROM_C_get_thread_export_table
	.section .text.get_thread_export_table,"ax",@progbits
	.globl get_thread_export_table
	.type get_thread_export_table,@function
get_thread_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + script_threads_pointer_1ea790]
	pop rbp
	ret
	.size get_thread_export_table, . - get_thread_export_table
.endif

// Tells whether the caller is on the game's script thread.
.ifndef FROM_C_is_on_script_thread
	.section .text.is_on_script_thread,"ax",@progbits
	.globl is_on_script_thread
	.type is_on_script_thread,@function
is_on_script_thread:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp is_tick_claimed
	.size is_on_script_thread, . - is_on_script_thread
.endif

// Script thread loop that keeps updating until told to stop.
.ifndef FROM_C_run_pause_menu_script
	.section .text.run_pause_menu_script,"ax",@progbits
	.globl run_pause_menu_script
	.type run_pause_menu_script,@function
run_pause_menu_script:
	push rbp
	mov rbp, rsp
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
.L85749:
	test al, al
	je .L85756
	xor edi, edi
	call give_mods_frame_turn
	jmp .L85749
.L85756:
	pop rbp
	ret
	lea rax, [rip + add_pause_row_with_callback]
	jmp inside_434d7
	lea rax, [rip + remove_pause_row_export]
	jmp inside_434d7
	lea rax, [rip + get_pause_row_info]
	jmp inside_434d7
	lea rax, [rip + set_pause_row_flag]
	jmp inside_434d7
	lea rax, [rip + create_titled_menu]
	jmp inside_434d7
	lea rax, [rip + remove_menu_if_valid]
	jmp inside_434d7
	lea rax, [rip + add_menu_row_with_callback]
	jmp inside_434d7
	lea rax, [rip + remove_existing_menu_entry]
	jmp inside_434d7
	lea rax, [rip + set_text_label]
	jmp inside_434d7
	lea rax, [rip + release_game_texture]
	jmp inside_434d7
	.size run_pause_menu_script, . - run_pause_menu_script
.endif

// Starts the worker script once and queues a request with a ticket.
.ifndef FROM_C_queue_spawn_request
	.section .text.queue_spawn_request,"ax",@progbits
	.globl queue_spawn_request
	.type queue_spawn_request,@function
queue_spawn_request:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp byte ptr [rip + script_threads_byte_3b5f12], 0
	je .L9d039
	mov al, byte ptr [rip + script_threads_byte_3b5f11]
.L9cfaa:
	test al, al
	je .L9cfed
	xor eax, eax
	lea rcx, [rip + data_3b5f20]
	xor edx, edx
.L9cfb9:
	mov esi, dword ptr [rdx + rcx]
	test esi, esi
	je .L9cff1
	cmp byte ptr [rdx + rcx + 12], 0
	jne .L9cfdb
	cmp dword ptr [rdx + rcx + 8], 1
	je .L9cfdb
	test rax, rax
	je .L9cfd7
	cmp esi, dword ptr [rax]
	jae .L9cfdb
.L9cfd7:
	lea rax, [rcx + rdx]
.L9cfdb:
	add rdx, 64
	cmp rdx, 4096
	jne .L9cfb9
	test rax, rax
	jne .L9cff7
.L9cfed:
	xor eax, eax
	jmp .L9d032
.L9cff1:
	add rcx, rdx
	mov rax, rcx
.L9cff7:
	movups xmm0, xmmword ptr [rbx]
	movups xmm1, xmmword ptr [rbx + 16]
	movups xmm2, xmmword ptr [rbx + 32]
	movups xmm3, xmmword ptr [rbx + 48]
	movups xmmword ptr [rax + 48], xmm3
	movups xmmword ptr [rax + 32], xmm2
	movups xmmword ptr [rax + 16], xmm1
	movups xmmword ptr [rax], xmm0
	mov ecx, dword ptr [rip + script_threads_int_3b5f14]
	inc ecx
	mov dword ptr [rip + script_threads_int_3b5f14], ecx
	mov dword ptr [rax], ecx
	mov dword ptr [rax + 8], 1
	mov eax, dword ptr [rip + script_threads_int_3b5f14]
.L9d032:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L9d039:
	lea rdi, [rip + run_spawn_request_thread]
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + script_threads_byte_3b5f11], al
	mov byte ptr [rip + script_threads_byte_3b5f12], 1
	jmp .L9cfaa
	.size queue_spawn_request, . - queue_spawn_request
.endif

// Script thread that carries out queued spawn and weapon requests.
.ifndef FROM_C_run_spawn_request_thread
	.section .text.run_spawn_request_thread,"ax",@progbits
	.globl run_spawn_request_thread
	.type run_spawn_request_thread,@function
run_spawn_request_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	lea r12, [rip + data_3b5f20]
	lea rbx, [rbp - 64]
	xor r15d, r15d
	lea r13, [rip + jpt_9D0FC]
	lea r14, [rbp - 128]
	mov rcx, r12
.L9d086:
	xor eax, eax
.L9d088:
	mov edx, dword ptr [rax + r12]
	test edx, edx
	je .L9d0a3
	cmp dword ptr [rcx + 8], 1
	jne .L9d0a3
	test r15, r15
	je .L9d0a0
	cmp edx, dword ptr [r15]
	jae .L9d0a3
.L9d0a0:
	mov r15, rcx
.L9d0a3:
	lea rcx, [rax + r12]
	add rcx, 64
	add rax, 64
	cmp rax, 4096
	jne .L9d088
	test r15, r15
	je .L9d11b
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 16]
	movups xmm2, xmmword ptr [r15 + 32]
	movups xmm3, xmmword ptr [r15 + 48]
	movaps xmmword ptr [rbp - 64], xmm3
	movaps xmmword ptr [rbp - 80], xmm2
	movaps xmmword ptr [rbp - 96], xmm1
	movaps xmmword ptr [rbp - 112], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movzx eax, byte ptr [rbp - 108]
	cmp rax, 3
	ja .L9d19c
	movsxd rax, dword ptr [r13 + 4*rax]
	add rax, r13
	jmp rax
	mov rdi, qword ptr [rbp - 96]
	movsd xmm0, qword ptr [rbp - 88]
	movsd xmm1, qword ptr [rbp - 80]
	movss xmm2, dword ptr [rbp - 72]
	mov rsi, r14
	call spawn_third_model_kind
	jmp .L9d171
.L9d11b:
	xor edi, edi
	call give_mods_frame_turn
	jmp .L9d191
	mov rdi, qword ptr [rbp - 96]
	movsd xmm0, qword ptr [rbp - 88]
	movsd xmm1, qword ptr [rbp - 80]
	mov rsi, r14
	call spawn_model_without_heading
	jmp .L9d171
	cmp byte ptr [rip + script_threads_byte_3b6f28], 1
	jne .L9d1a0
	mov rax, qword ptr [rip + script_threads_long_3b6f20]
.L9d14c:
	mov edx, dword ptr [rbp - 96]
	mov rcx, rbx
	call rax
	jmp .L9d171
	mov rdi, qword ptr [rbp - 96]
	movsd xmm0, qword ptr [rbp - 88]
	movsd xmm1, qword ptr [rbp - 80]
	movss xmm2, dword ptr [rbp - 72]
	mov rsi, r14
	call spawn_model_with_heading
.L9d171:
	test eax, eax
	setne al
.L9d176:
	mov ecx, dword ptr [r15]
	cmp ecx, dword ptr [rbp - 112]
	jne .L9d191
	movaps xmm0, xmmword ptr [rbp - 128]
	movups xmmword ptr [r15 + 48], xmm0
	movzx eax, al
	xor eax, 3
	mov dword ptr [r15 + 8], eax
.L9d191:
	mov rcx, r12
	xor r15d, r15d
	jmp .L9d086
.L9d19c:
	xor eax, eax
	jmp .L9d176
.L9d1a0:
	lea rdi, [rip + aGiveweapon]
	call find_script_api_function
	mov qword ptr [rip + script_threads_long_3b6f20], rax
	mov byte ptr [rip + script_threads_byte_3b6f28], 1
	jmp .L9d14c
	.size run_spawn_request_thread, . - run_spawn_request_thread
.endif

// Stores addresses and offsets for reading the game's script engine.
.ifndef FROM_C_set_script_engine_layout
	.section .text.set_script_engine_layout,"ax",@progbits
	.globl set_script_engine_layout
	.type set_script_engine_layout,@function
set_script_engine_layout:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 48]
	mov qword ptr [rip + script_threads_long_3f4280], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmmword ptr [rip + script_threads_block_3f4270], xmm2
	movups xmmword ptr [rip + script_threads_block_3f4260], xmm1
	movups xmmword ptr [rip + script_threads_block_3f4250], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_script_engine_layout, . - set_script_engine_layout
.endif

// Writes the ids or names of running script threads to a buffer.
.ifndef FROM_C_list_running_scripts
	.section .text.list_running_scripts,"ax",@progbits
	.globl list_running_scripts
	.type list_running_scripts,@function
list_running_scripts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 60], edx
	mov qword ptr [rbp - 72], rsi
	mov rsi, qword ptr [rip + script_threads_block_3f4250]
	mov dword ptr [rbp - 44], 0
	test rsi, rsi
	je .L107044
	mov rbx, rdi
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 56]
	lea rax, [r13 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L107044
	mov eax, r13d
	and eax, 7
	jne .L107044
	mov qword ptr [rbp - 80], rbx
	mov rsi, qword ptr [rip + script_threads_data_3f4258]
	lea rdi, [rbp - 56]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 56]
	test ax, ax
	je .L107044
	movzx ecx, ax
	cmp ecx, 256
	mov ecx, 256
	cmovb ecx, eax
	movabs r15, 140737488289792
	movzx ebx, cx
	mov dword ptr [rbp - 44], 0
	lea r12, [rbp - 56]
	jmp .L106f8d
.L106f78:
	mov r12, rdi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L106f80:
	add r13, 8
	dec rbx
	je .L107044
.L106f8d:
	mov edx, 8
	mov rdi, r12
	mov rsi, r13
	call memcpy_import
	mov r14, qword ptr [rbp - 56]
	lea rax, [r14 - 65536]
	cmp rax, r15
	jae .L106f80
	mov eax, r14d
	and eax, 7
	jne .L106f80
	lea rsi, [r14 + 848]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	mov rdi, r12
	mov r12d, dword ptr [rbp - 56]
	test r12d, r12d
	je .L106f78
	lea rsi, [r14 + 844]
	mov edx, 1
	call memcpy_import
	movzx eax, byte ptr [rbp - 56]
	and al, -4
	cmp al, 4
	je .L10703b
	mov eax, dword ptr [rbp - 44]
	cmp eax, dword ptr [rbp - 60]
	jge .L107036
	movsxd rcx, eax
	mov rax, qword ptr [rbp - 80]
	mov dword ptr [rax + 4*rcx], r12d
	mov eax, dword ptr [rbp - 44]
	cmp qword ptr [rbp - 72], 0
	je .L107036
	mov r12, rcx
	add r14, 696
	mov edx, 4
	lea rdi, [rbp - 56]
	mov rsi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 72]
	mov dword ptr [rcx + 4*r12], eax
	mov eax, dword ptr [rbp - 44]
.L107036:
	inc eax
	mov dword ptr [rbp - 44], eax
.L10703b:
	lea r12, [rbp - 56]
	jmp .L106f80
.L107044:
	mov eax, dword ptr [rbp - 44]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size list_running_scripts, . - list_running_scripts
.endif

// Returns the address of a numbered variable of a running script.
.ifndef FROM_C_get_script_variable_address
	.section .text.get_script_variable_address,"ax",@progbits
	.globl get_script_variable_address
	.type get_script_variable_address,@function
get_script_variable_address:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test edi, edi
	je .L107150
	mov ebx, esi
	call find_script_thread_by_id
	test rax, rax
	je .L107150
	mov r15, rax
	lea rsi, [rax + 624]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 56]
	lea rax, [r14 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L107150
	mov eax, r14d
	and eax, 7
	jne .L107150
	lea rsi, [r14 + 16]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov r12d, dword ptr [rbp - 56]
	lea rsi, [r15 + 696]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	cmp r12d, dword ptr [rbp - 56]
	jne .L107150
	movabs r12, 140737488289792
	add r15, 704
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, r15
	call memcpy_import
	mov r15, qword ptr [rbp - 56]
	lea rcx, [r15 - 65536]
	xor eax, eax
	cmp rcx, r12
	jae .L107152
	mov ecx, r15d
	and ecx, 7
	jne .L107152
	lea rdx, [rbp - 56]
	mov rdi, r14
	mov esi, ebx
	call read_script_array_entry
	test al, al
	je .L107150
	mov eax, dword ptr [rbp - 44]
	add r15, rax
	mov rax, r15
	jmp .L107152
.L107150:
	xor eax, eax
.L107152:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size get_script_variable_address, . - get_script_variable_address
.endif

// Searches the game's thread list for a script with the given id.
.ifndef FROM_C_find_script_thread_by_id
	.section .text.find_script_thread_by_id,"ax",@progbits
	.globl find_script_thread_by_id
	.type find_script_thread_by_id,@function
find_script_thread_by_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 52], edi
	mov rsi, qword ptr [rip + script_threads_block_3f4250]
	test rsi, rsi
	je .L107281
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rax, [r14 - 65536]
	shr rax, 16
	xor r12d, r12d
	cmp rax, 2147483646
	ja .L107284
	mov eax, r14d
	and eax, 7
	jne .L107284
	mov rsi, qword ptr [rip + script_threads_data_3f4258]
	lea rdi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 48]
	test ax, ax
	je .L107281
	movzx ecx, ax
	cmp ecx, 256
	mov ecx, 256
	cmovb ecx, eax
	movzx ebx, cx
	lea r15, [rbp - 48]
	jmp .L107209
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L107200:
	add r14, 8
	dec rbx
	je .L107281
.L107209:
	mov edx, 8
	mov rdi, r15
	mov rsi, r14
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rax, [r12 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L107200
	mov eax, r12d
	and eax, 7
	jne .L107200
	lea rsi, [r12 + 848]
	mov edx, 4
	mov rdi, r15
	call memcpy_import
	mov r13d, dword ptr [rbp - 48]
	test r13d, r13d
	je .L107200
	lea rsi, [r12 + 844]
	mov edx, 1
	mov rdi, r15
	call memcpy_import
	cmp r13d, dword ptr [rbp - 52]
	jne .L107200
	movzx eax, byte ptr [rbp - 48]
	and al, -4
	cmp al, 4
	je .L107200
	jmp .L107284
.L107281:
	xor r12d, r12d
.L107284:
	mov rax, r12
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_script_thread_by_id, . - find_script_thread_by_id
.endif

// Validates and returns an entry address inside a script's memory.
.ifndef FROM_C_read_script_array_entry
	.section .text.read_script_array_entry,"ax",@progbits
	.globl read_script_array_entry
	.type read_script_array_entry,@function
read_script_array_entry:
	lea rcx, [rdi - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L1073b5
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, rdi
	mov ecx, r12d
	and ecx, 7
	jne .L1073a7
	mov rbx, rdx
	mov r14d, esi
	movabs r13, 140737488289792
	lea rsi, [r12 + 328]
	lea rdi, [rbp - 72]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 72]
	lea rcx, [r15 - 65536]
	xor eax, eax
	cmp rcx, r13
	jae .L1073a7
	mov ecx, r15d
	and ecx, 7
	jne .L1073a7
	mov dword ptr [rbp - 44], r14d
	lea rsi, [r12 + 324]
	lea rdi, [rbp - 72]
	mov edx, 4
	call memcpy_import
	mov r14d, dword ptr [rbp - 72]
	test r14d, r14d
	je .L1073a5
	cmp r14d, 512
	mov r13d, 512
	cmovb r13d, r14d
	lea rdi, [rbp - 72]
	mov edx, 24
	mov rsi, r15
	call memcpy_import
	movups xmm0, xmmword ptr [rbp - 72]
	movups xmmword ptr [rbx], xmm0
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbx + 16], rax
	mov eax, dword ptr [rbp - 44]
	test eax, eax
	je .L107398
	lea rsi, [r12 + 16]
	lea rdi, [rbp - 72]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [rbp - 72], eax
	jne .L10739f
.L107398:
	mov qword ptr [rbx], r12
	mov al, 1
	jmp .L1073a7
.L10739f:
	cmp r14d, 1
	jne .L1073b6
.L1073a5:
	xor eax, eax
.L1073a7:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1073b5:
	ret
.L1073b6:
	add r15, 24
	dec r13
	lea r12, [rbp - 72]
	mov r14d, dword ptr [rbp - 44]
	jmp .L1073db
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1073d0:
	add r15, 24
	xor eax, eax
	dec r13
	je .L1073a7
.L1073db:
	mov edx, 24
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	movups xmm0, xmmword ptr [rbp - 72]
	movups xmmword ptr [rbx], xmm0
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbx + 16], rax
	test r14d, r14d
	je .L1073d0
	cmp dword ptr [rbx + 8], r14d
	jne .L1073d0
	mov rax, qword ptr [rbx]
	lea rcx, [rax - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	setb cl
	test al, 7
	sete al
	and al, cl
	jmp .L1073a7
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size read_script_array_entry, . - read_script_array_entry
.endif

// Searches the loaded script programs for a name hash.
.ifndef FROM_C_find_script_program_by_hash
	.section .text.find_script_program_by_hash,"ax",@progbits
	.globl find_script_program_by_hash
	.type find_script_program_by_hash,@function
find_script_program_by_hash:
	mov rsi, qword ptr [rip + script_threads_block_3f4250]
	test rsi, rsi
	je .L107606
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14d, edi
	lea rdi, [rbp - 72]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 72]
	lea rcx, [r13 - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L10760b
	mov ecx, r13d
	and ecx, 7
	jne .L10760b
	mov rsi, qword ptr [rip + script_threads_data_3f4258]
	lea rdi, [rbp - 72]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 72]
	cmp eax, 256
	mov r15d, 256
	cmovb r15d, eax
	test eax, eax
	je .L107609
	xor ebx, ebx
	mov dword ptr [rbp - 80], r14d
	jmp .L1074db
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1074d0:
	inc ebx
	cmp ebx, r15d
	jae .L107609
.L1074db:
	mov eax, ebx
	lea rsi, [8*rax]
	add rsi, r13
	mov edx, 8
	lea rdi, [rbp - 72]
	call memcpy_import
	mov r12, qword ptr [rbp - 72]
	lea rax, [r12 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L1074d0
	mov eax, r12d
	and eax, 7
	jne .L1074d0
	lea rsi, [r12 + 848]
	mov edx, 4
	lea rdi, [rbp - 72]
	call memcpy_import
	cmp dword ptr [rbp - 72], 0
	je .L1074d0
	lea rsi, [r12 + 844]
	mov edx, 1
	lea rdi, [rbp - 72]
	call memcpy_import
	movzx eax, byte ptr [rbp - 72]
	and al, -4
	cmp al, 4
	je .L1074d0
	lea rsi, [r12 + 624]
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rax, [r14 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L1075da
	mov eax, r14d
	mov edi, 0
	and eax, 7
	jne .L1075dc
	lea rsi, [r14 + 16]
	mov edx, 4
	lea rdi, [rbp - 48]
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 76], eax
	add r12, 696
	mov edx, 4
	lea rdi, [rbp - 48]
	mov rsi, r12
	call memcpy_import
	mov eax, dword ptr [rbp - 76]
	cmp eax, dword ptr [rbp - 48]
	mov eax, 0
	cmovne r14, rax
	mov rdi, r14
	jmp .L1075dc
.L1075da:
	xor edi, edi
.L1075dc:
	mov esi, dword ptr [rbp - 80]
	lea rdx, [rbp - 72]
	call read_script_array_entry
	test al, al
	je .L1074d0
	mov rax, qword ptr [rbp - 72]
	test rax, rax
	jne .L10760b
	inc ebx
	cmp ebx, r15d
	jb .L1074db
	jmp .L10760b
.L107606:
	xor eax, eax
	ret
.L107609:
	xor eax, eax
.L10760b:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size find_script_program_by_hash, . - find_script_program_by_hash
.endif

// Calls a function at an offset inside a game script program with arguments.
.ifndef FROM_C_call_script_function
	.section .text.call_script_function,"ax",@progbits
	.globl call_script_function
	.type call_script_function,@function
call_script_function:
	cmp byte ptr [rip + script_threads_byte_3f4288], 0
	je .L107631
	lea rax, [rip + aRefusedAnEarli]
	ret
.L107631:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r15d, edi
	mov r13d, esi
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 96], rdx
	mov qword ptr [rbp - 104], r8
	mov dword ptr [rbp - 48], r9d
	call get_thread_block_pointer
	lea rsi, [rax - 384]
	lea rdi, [rbp - 80]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 80]
	lea rcx, [r14 - 65536]
	shr rcx, 16
	lea rax, [rip + aTheScriptWeRun]
	cmp rcx, 2147483646
	ja .L10783b
	mov ecx, r14d
	and ecx, 7
	jne .L10783b
	lea rsi, [r14 + 32]
	lea rdi, [rbp - 80]
	mov edx, 8
	mov rbx, rax
	call memcpy_import
	mov rdi, qword ptr [rbp - 80]
	lea rdx, [rbp - 144]
	mov esi, r15d
	call read_script_array_entry
	mov ecx, eax
	mov rax, rbx
	test cl, cl
	je .L10783b
	movabs rbx, 140737488289792
	mov r12, qword ptr [rbp - 144]
	lea rsi, [r12 + 232]
	lea rdi, [rbp - 80]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 80]
	lea rcx, [r15 - 65536]
	lea rax, [rip + aNoFunctionWith]
	cmp rcx, rbx
	jae .L10783b
	mov ebx, r13d
	mov rax, r12
	lea r12, [rbx + 8]
	mov qword ptr [rbp - 88], rax
	lea rsi, [rax + 248]
	lea rdi, [rbp - 80]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 80]
	cmp r12, rax
	jbe .L10774e
	lea rax, [rip + aNoFunctionWith]
	jmp .L10783b
.L10774e:
	lea rsi, [r15 + rbx]
	lea rdi, [rbp - 80]
	mov edx, 2
	call memcpy_import
	movzx eax, word ptr [rbp - 80]
	imul r12d, eax, 13077
	lea rsi, [r15 + rbx]
	add rsi, 2
	lea r15, [rbp - 80]
	mov edx, 1
	mov rdi, r15
	call memcpy_import
	movzx eax, byte ptr [rbp - 80]
	xor al, -123
	movzx eax, al
	imul eax, eax, 109
	lea ecx, [r12 - 131]
	cmp cx, 1
	ja .L1077a6
	shr al, 4
	movzx ecx, al
	jmp .L1077b8
.L1077a6:
	movzx ecx, r12w
	xor edx, edx
	cmp ecx, 398
	movzx ecx, al
	cmovne ecx, edx
.L1077b8:
	mov edx, dword ptr [rbp - 44]
	lea rax, [rip + aNoFunctionWith]
	mov rsi, qword ptr [rbp - 88]
	cmp ecx, edx
	jne .L10783b
	mov dword ptr [rbp - 120], r13d
	mov dword ptr [rbp - 116], 0
	mov qword ptr [rbp - 112], rsi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movzx ebx, byte ptr [r14 + 16]
	mov byte ptr [r14 + 16], 1
	mov rcx, qword ptr [rbp - 96]
	test rcx, rcx
	cmove rcx, r15
	xor eax, eax
	mov r8, qword ptr [rbp - 104]
	test r8, r8
	cmove r8, r15
	mov r9d, dword ptr [rbp - 48]
	cmove r9d, eax
	lea rsi, [rbp - 120]
	mov rdi, r14
	mov edx, dword ptr [rbp - 44]
	call qword ptr [rip + script_threads_block_3f4260]
	cmp byte ptr [r14 + 16], 2
	mov byte ptr [r14 + 16], bl
	jne .L10782d
	xor eax, eax
	jmp .L10783b
.L10782d:
	mov byte ptr [rip + script_threads_byte_3f4288], 1
	lea rax, [rip + aItDidNotReturn]
.L10783b:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size call_script_function, . - call_script_function
.endif

// Chooses the script thread in whose context functions are called.
.ifndef FROM_C_select_call_script_thread
	.section .text.select_call_script_thread,"ax",@progbits
	.globl select_call_script_thread
	.type select_call_script_thread,@function
select_call_script_thread:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov ebx, edi
	mov rdi, qword ptr [rip + script_threads_long_3f4290]
	test rdi, rdi
	je .L107887
	add rdi, 8
	lea rsi, [rip + script_threads_long_3f4298]
	mov edx, 8
	call memcpy_import
	mov qword ptr [rip + script_threads_long_3f4290], 0
.L107887:
	test ebx, ebx
	je .L107897
	mov edi, ebx
	call find_script_thread_by_id
	mov rbx, rax
	jmp .L107899
.L107897:
	xor ebx, ebx
.L107899:
	mov qword ptr [rbp - 24], rbx
	call get_thread_block_pointer
	lea rsi, [rax - 384]
	lea rdi, [rbp - 16]
	mov edx, 8
	call memcpy_import
	test rbx, rbx
	je .L107919
	mov rbx, qword ptr [rbp - 16]
	lea rcx, [rbx - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L10791b
	mov ecx, ebx
	and ecx, 7
	jne .L10791b
	mov qword ptr [rip + script_threads_long_3f4290], rbx
	add rbx, 8
	lea rdi, [rbp - 16]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 16]
	mov qword ptr [rip + script_threads_long_3f4298], rax
	lea rsi, [rbp - 24]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov al, 1
	jmp .L10791b
.L107919:
	xor eax, eax
.L10791b:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size select_call_script_thread, . - select_call_script_thread
.endif

// Returns the 136-byte record of a loaded script program.
.ifndef FROM_C_find_script_program_record
	.section .text.find_script_program_record,"ax",@progbits
	.globl find_script_program_record
	.type find_script_program_record,@function
find_script_program_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov edi, dword ptr [rdi]
	call find_script_program_by_hash
	test rax, rax
	je .L107a59
	mov r15, rax
	lea rsi, [rax + 48]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rcx, [r14 - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L107a5b
	mov ecx, r14d
	and ecx, 7
	jne .L107a5b
	add r15, 44
	lea rdi, [rbp - 48]
	mov edx, 4
	mov rsi, r15
	call memcpy_import
	mov r12d, dword ptr [rbp - 48]
	xor eax, eax
	test r12d, r12d
	je .L107a5b
	mov qword ptr [rbp - 56], r14
	lea r15, [r14 + 16]
	xor r14d, r14d
	xor r13d, r13d
	jmp .L1079db
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1079d0:
	inc r13d
	dec r14d
	cmp r12d, r13d
	je .L107a59
.L1079db:
	mov eax, dword ptr [rbx + 4]
	lea ecx, [rax + r13]
	cmp r12d, ecx
	jbe .L107a12
	mov eax, ecx
	mov rcx, rax
	shl rcx, 7
	lea rsi, [rcx + 8*rax]
	add rsi, r15
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov rcx, qword ptr [rbp - 48]
	mov eax, dword ptr [rbx + 4]
	cmp rcx, qword ptr [rbx + 8]
	je .L107a6a
.L107a12:
	add eax, r14d
	cmp r12d, eax
	jbe .L1079d0
	mov eax, eax
	mov rcx, rax
	shl rcx, 7
	lea rsi, [rcx + 8*rax]
	add rsi, r15
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rbx + 8]
	jne .L1079d0
	mov eax, dword ptr [rbx + 4]
	sub eax, r13d
	mov rcx, rax
	shl rcx, 7
	lea rax, [rcx + 8*rax]
	add rax, qword ptr [rbp - 56]
	jmp .L107a5b
.L107a59:
	xor eax, eax
.L107a5b:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L107a6a:
	add r13d, eax
	mov rax, r13
	shl rax, 7
	lea rax, [rax + 8*r13]
	add rax, qword ptr [rbp - 56]
	jmp .L107a5b
	.byte 0x66,0x90
	.size find_script_program_record, . - find_script_program_record
.endif

// Returns the start, end and tidy-up count of the scripts' memory.
.ifndef FROM_C_get_script_heap_range
	.section .text.get_script_heap_range,"ax",@progbits
	.globl get_script_heap_range
	.type get_script_heap_range,@function
get_script_heap_range:
	mov rsi, qword ptr [rip + script_threads_data_3f4268]
	test rsi, rsi
	je .L107b2e
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 32]
	lea rcx, [r14 - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .L107b23
	mov ecx, r14d
	and ecx, 7
	jne .L107b23
	mov r15, qword ptr [rip + script_threads_block_3f4270]
	add r15, r14
	call read_script_heap_generation
	mov rcx, rax
	mov qword ptr [rbx], r14
	mov qword ptr [rbx + 8], r15
	mov qword ptr [rbx + 16], rax
	mov al, 1
	test rcx, rcx
	jne .L107b23
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L107b00:
	pause
	call read_script_heap_generation
	mov qword ptr [rbx + 16], rax
	test rax, rax
	setne al
	jne .L107b23
	lea ecx, [r14 + 1]
	cmp r14d, 19999
	mov r14d, ecx
	jb .L107b00
.L107b23:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L107b2e:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_script_heap_range, . - get_script_heap_range
.endif

// Reads a counter showing whether the scripts' memory is being tidied.
.ifndef FROM_C_read_script_heap_generation
	.section .text.read_script_heap_generation,"ax",@progbits
	.globl read_script_heap_generation
	.type read_script_heap_generation,@function
read_script_heap_generation:
	mov rsi, qword ptr [rip + script_threads_data_3f4278]
	test rsi, rsi
	je .L107b9a
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 32]
	lea rdx, [rcx - 65536]
	shr rdx, 16
	xor eax, eax
	cmp rdx, 2147483646
	ja .L107b8f
	mov edx, ecx
	and edx, 7
	jne .L107b8f
	movzx eax, byte ptr [rcx + 56]
	test al, al
	je .L107b9d
.L107b8d:
	xor eax, eax
.L107b8f:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L107b9a:
	xor eax, eax
	ret
.L107b9d:
	mov rbx, qword ptr [rcx + 14752]
	mov rsi, qword ptr [rip + script_threads_data_3f4278]
	test rsi, rsi
	je .L107b8d
	movabs r14, 140737488289792
	add rsi, 8
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 32]
	lea rdx, [rcx - 65536]
	xor eax, eax
	cmp rdx, r14
	jae .L107b8f
	mov edx, ecx
	and edx, 7
	jne .L107b8f
	movzx eax, byte ptr [rcx + 56]
	test al, al
	jne .L107b8d
	mov r15, qword ptr [rcx + 14752]
	mov rsi, qword ptr [rip + script_threads_data_3f4278]
	test rsi, rsi
	je .L107b8d
	add rsi, 16
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rcx, qword ptr [rbp - 32]
	lea rdx, [rcx - 65536]
	xor eax, eax
	cmp rdx, r14
	jae .L107b8f
	mov edx, ecx
	and edx, 7
	jne .L107b8f
	movzx eax, byte ptr [rcx + 56]
	test al, al
	jne .L107b8d
	inc rbx
	add r15, rbx
	mov rax, qword ptr [rcx + 14752]
	add rax, r15
	jmp .L107b8f
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_script_heap_generation, . - read_script_heap_generation
.endif

// Tells whether the tidy-up counter still matches an earlier reading.
.ifndef FROM_C_is_script_heap_unchanged
	.section .text.is_script_heap_unchanged,"ax",@progbits
	.globl is_script_heap_unchanged
	.type is_script_heap_unchanged,@function
is_script_heap_unchanged:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call read_script_heap_generation
	cmp rax, qword ptr [rbx + 16]
	sete al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size is_script_heap_unchanged, . - is_script_heap_unchanged
.endif

// Checks alignment, bounds, type pointer and size of an object in script memory.
.ifndef FROM_C_is_script_object_valid
	.section .text.is_script_object_valid,"ax",@progbits
	.globl is_script_object_valid
	.type is_script_object_valid,@function
is_script_object_valid:
	xor eax, eax
	test sil, 7
	jne .L107cd9
	cmp qword ptr [rdi], rsi
	ja .L107cd9
	mov rdi, qword ptr [rdi + 8]
	xor eax, eax
	sub rdi, rsi
	jbe .L107cd9
	test rdx, rdx
	je .L107cd9
	mov ecx, ecx
	add rcx, 8
	cmp rdi, rcx
	jb .L107cd9
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdi, [rbp - 16]
	mov rbx, rdx
	mov edx, 8
	call memcpy_import
	movabs rax, 72057594037927935
	and rax, qword ptr [rbp - 16]
	cmp rax, rbx
	sete al
	add rsp, 8
	pop rbx
	pop rbp
.L107cd9:
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size is_script_object_valid, . - is_script_object_valid
.endif

// Validates an array in script memory and returns its data and length.
.ifndef FROM_C_read_script_array_header
	.section .text.read_script_array_header,"ax",@progbits
	.globl read_script_array_header
	.type read_script_array_header,@function
read_script_array_header:
	xor eax, eax
	test sil, 7
	jne .L107ddc
	cmp qword ptr [rdi], rsi
	ja .L107ddc
	mov r9, qword ptr [rdi + 8]
	sub r9, rsi
	jbe .L107dda
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, qword ptr [rip + script_threads_long_3f4280]
	xor eax, eax
	test rbx, rbx
	je .L107ddf
	cmp r9, 40
	jb .L107ddf
	mov r13, rdx
	mov r15, r8
	mov r14d, ecx
	mov qword ptr [rbp - 56], rdi
	lea rdi, [rbp - 48]
	mov edx, 8
	mov r12, rsi
	call memcpy_import
	movabs rax, 72057594037927935
	and rax, qword ptr [rbp - 48]
	cmp rax, rbx
	jne .L107ddd
	lea rsi, [r12 + 16]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, r14d
	cmp dword ptr [rbp - 48], r14d
	jne .L107ddd
	test r13, r13
	je .L107d9a
	lea rsi, [r12 + 32]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	cmp qword ptr [rbp - 48], r13
	jne .L107ddd
.L107d9a:
	lea rbx, [r12 + 40]
	lea rsi, [r12 + 8]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [r15], rbx
	mov dword ptr [r15 + 8], eax
	mov ecx, r14d
	imul rcx, rax
	mov rax, qword ptr [rbp - 56]
	mov rax, qword ptr [rax + 8]
	sub rax, r12
	add rax, -40
	cmp rcx, rax
	setbe al
	jmp .L107ddf
.L107dda:
	xor eax, eax
.L107ddc:
	ret
.L107ddd:
	xor eax, eax
.L107ddf:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size read_script_array_header, . - read_script_array_header
.endif

// Returns a stored script engine address.
.ifndef FROM_C_get_script_type_base
	.section .text.get_script_type_base,"ax",@progbits
	.globl get_script_type_base
	.type get_script_type_base,@function
get_script_type_base:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + script_threads_long_3f4280]
	pop rbp
	ret
	int3
	int3
	int3
	.size get_script_type_base, . - get_script_type_base
.endif

// Returns the thread block pointer through a settable function or the FS register.
.ifndef FROM_C_get_thread_block_pointer
	.section .text.get_thread_block_pointer,"ax",@progbits
	.globl get_thread_block_pointer
	.type get_thread_block_pointer,@function
get_thread_block_pointer:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + script_threads_long_47a1a0]
	test rax, rax
	je .L10deb3
	pop rbp
	jmp rax
.L10deb3:
	mov rax, qword ptr fs:[0]
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_thread_block_pointer, . - get_thread_block_pointer
.endif

// Reads and validates a script program's type table size and address.
.ifndef FROM_C_read_script_type_count
	.section .text.read_script_type_count,"ax",@progbits
	.globl read_script_type_count
	.type read_script_type_count,@function
read_script_type_count:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14, rdi
	lea rsi, [rdi + 328]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 40]
	add r14, 324
	lea rdi, [rbp - 28]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 28]
	mov dword ptr [rip + script_threads_data_47a1b0], eax
	lea rcx, [r15 - 65536]
	shr rcx, 16
	xor edx, edx
	cmp eax, 257
	cmovae eax, edx
	mov qword ptr [rbx], r15
	test r15b, 3
	cmovne eax, edx
	cmp rcx, 2147483647
	cmovae eax, edx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_script_type_count, . - read_script_type_count
.endif

// Looks up a type table of a script program and caches the answer.
.ifndef FROM_C_find_script_type_table
	.section .text.find_script_type_table,"ax",@progbits
	.globl find_script_type_table
	.type find_script_type_table,@function
find_script_type_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rdi
	cmp qword ptr [rip + script_threads_long_47a218], rdi
	jne .L10df8a
	cmp qword ptr [rip + script_threads_long_47a220], rsi
	jne .L10df8a
	mov eax, dword ptr [rip + script_threads_int_47a230]
	mov dword ptr [rdx], eax
	mov r12, qword ptr [rip + script_threads_long_47a228]
	jmp .L10e131
.L10df8a:
	mov qword ptr [rbp - 88], rsi
	mov qword ptr [rbp - 80], rdx
	mov dword ptr [rdx], 0
	lea rsi, [rbx + 328]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	lea rsi, [rbx + 324]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	mov dword ptr [rip + script_threads_data_47a1b0], eax
	lea rax, [r13 - 65536]
	shr rax, 16
	xor r12d, r12d
	cmp rax, 2147483646
	ja .L10e131
	mov eax, r13d
	and eax, 3
	jne .L10e131
	mov rax, qword ptr [rbp - 64]
	dec eax
	cmp eax, 255
	ja .L10e131
	mov qword ptr [rbp - 72], rbx
	xor r14d, r14d
	jmp .L10e030
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10e020:
	inc r14
	cmp r14, qword ptr [rbp - 64]
	mov r13, r15
	jae .L10e12e
.L10e030:
	lea rax, [r14 + 2*r14]
	mov r15, r13
	mov rsi, qword ptr [r13 + 8*rax]
	lea rcx, [rsi - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	jae .L10e020
	mov ecx, esi
	and ecx, 3
	jne .L10e020
	mov rcx, r15
	mov edx, dword ptr [r15 + 8*rax + 16]
	mov r13d, dword ptr [r15 + 8*rax + 20]
	mov qword ptr [rbp - 56], rdx
	cmp r13d, edx
	jbe .L10e020
	mov ebx, r13d
	sub ebx, dword ptr [rbp - 56]
	cmp ebx, 1048576
	ja .L10e020
	add rsi, 48
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	lea rax, [r12 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L10e020
	mov eax, r12d
	and eax, 3
	jne .L10e020
	cmp r13d, dword ptr [rbp - 56]
	je .L10e020
	mov r13d, ebx
	neg r13
	xor ebx, ebx
	.byte 0x0f,0x1f,0x40,0x00
.L10e0d0:
	lea rsi, [r12 + 16]
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov rax, qword ptr [rbp - 88]
	cmp qword ptr [rbp - 48], rax
	je .L10e101
	dec rbx
	add r12, 136
	cmp r13, rbx
	jne .L10e0d0
	jmp .L10e020
.L10e101:
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rip + script_threads_long_47a218], rcx
	mov qword ptr [rip + script_threads_long_47a220], rax
	mov rcx, qword ptr [rbp - 56]
	sub ecx, ebx
	mov dword ptr [rip + script_threads_int_47a230], ecx
	mov qword ptr [rip + script_threads_long_47a228], r12
	mov rax, qword ptr [rbp - 80]
	mov dword ptr [rax], ecx
	jmp .L10e131
.L10e12e:
	xor r12d, r12d
.L10e131:
	mov rax, r12
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_script_type_table, . - find_script_type_table
.endif

// Stores the type table and thread pointer function.
.ifndef FROM_C_set_script_object_functions
	.section .text.set_script_object_functions,"ax",@progbits
	.globl set_script_object_functions
	.type set_script_object_functions,@function
set_script_object_functions:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + script_threads_long_47a238], rdi
	mov qword ptr [rip + script_threads_long_47a1a0], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_script_object_functions, . - set_script_object_functions
.endif

// Copies the record describing the last object creation attempt.
.ifndef FROM_C_get_spawn_diagnostics
	.section .text.get_spawn_diagnostics,"ax",@progbits
	.globl get_spawn_diagnostics
	.type get_spawn_diagnostics,@function
get_spawn_diagnostics:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movups xmm0, xmmword ptr [rip + script_threads_block_47a208]
	movups xmmword ptr [rdi + 96], xmm0
	movups xmm0, xmmword ptr [rip + block_47a1f8]
	movups xmmword ptr [rdi + 80], xmm0
	movups xmm0, xmmword ptr [rip + script_threads_block_47a1e8]
	movups xmmword ptr [rdi + 64], xmm0
	movups xmm0, xmmword ptr [rip + script_threads_block_47a1d8]
	movups xmmword ptr [rdi + 48], xmm0
	movups xmm0, xmmword ptr [rip + script_threads_block_47a1c8]
	movups xmmword ptr [rdi + 32], xmm0
	movups xmm0, xmmword ptr [rip + block_47a1b8]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + script_threads_block_47a1a8]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_spawn_diagnostics, . - get_spawn_diagnostics
.endif

// Puts an object into a free slot of the script reference pool.
.ifndef FROM_C_hold_script_object_reference
	.section .text.hold_script_object_reference,"ax",@progbits
	.globl hold_script_object_reference
	.type hold_script_object_reference,@function
hold_script_object_reference:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	lea rcx, [rdi - 65536]
	shr rcx, 16
	xor edi, edi
	mov edx, 0
	mov eax, 0
	cmp rcx, 2147483646
	ja .L10e291
	mov ecx, r14d
	and ecx, 3
	jne .L10e291
	mov rax, qword ptr [rip + script_threads_long_47a1a0]
	test rax, rax
	je .L10e223
	call rax
	mov rsi, rax
	jmp .L10e22c
.L10e223:
	mov rsi, qword ptr fs:[0]
.L10e22c:
	add rsi, -4780
	lea rdi, [rbp - 28]
	mov edx, 4
	call memcpy_import
	mov ecx, dword ptr [rbp - 28]
	xor eax, eax
	mov dword ptr [rip + script_threads_data_47a1c0], ecx
	cmp rcx, 511
	ja .L10e28d
	mov rsi, qword ptr [rip + script_threads_long_47a238]
	mov edi, 0
	mov edx, 0
	test rsi, rsi
	je .L10e291
	lea r8, [rcx + 2*rcx]
	shl r8, 4
	mov r9d, dword ptr [rsi + r8 + 16]
	test r9d, r9d
	je .L10e28b
	mov ecx, dword ptr [rsi + r8 + 20]
	mov eax, dword ptr [rsi + r8 + 24]
	cmp ecx, eax
	jne .L10e2a2
.L10e28b:
	xor eax, eax
.L10e28d:
	xor edi, edi
	xor edx, edx
.L10e291:
	mov qword ptr [rbx], rdx
	mov dword ptr [rbx + 8], edi
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L10e2a2:
	lea rdx, [rsi + r8]
	lea r10, [rsi + r8]
	add r10, 20
	lea edi, [r9 - 1]
	jmp .L10e2cb
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10e2c0:
	mov ecx, dword ptr [r10]
	mov eax, dword ptr [r10 + 4]
	cmp ecx, eax
	je .L10e28b
.L10e2cb:
	mov r11d, ecx
	and r11d, edi
	mov rax, qword ptr [r10 + 12]
	mov r15d, dword ptr [rax + 4*r11]
	lea eax, [rcx + 1]
	cmp r15d, eax
	jne .L10e2c0
	mov eax, ecx
	lock
	cmpxchg dword ptr [r10], r15d
	jne .L10e2c0
	mov rax, qword ptr [rsi + r8 + 40]
	movsxd rdi, dword ptr [rax + 4*r11]
	mov rax, qword ptr [r10 + 12]
	add ecx, r9d
	xchg dword ptr [rax + 4*r11], ecx
	mov rax, qword ptr [rsi + r8 + 8]
	mov qword ptr [rax + 8*rdi], r14
	mov al, 1
	jmp .L10e291
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size hold_script_object_reference, . - hold_script_object_reference
.endif

// Returns the number of free entries for one object type.
.ifndef FROM_C_count_free_object_slots
	.section .text.count_free_object_slots,"ax",@progbits
	.globl count_free_object_slots
	.type count_free_object_slots,@function
count_free_object_slots:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, qword ptr [rip + script_threads_long_47a1a0]
	test rax, rax
	je .L10e32b
	call rax
	mov rsi, rax
	jmp .L10e334
.L10e32b:
	mov rsi, qword ptr fs:[0]
.L10e334:
	add rsi, -4780
	lea rdi, [rbp - 4]
	mov edx, 4
	call memcpy_import
	mov ecx, dword ptr [rbp - 4]
	xor eax, eax
	cmp rcx, 511
	ja .L10e375
	mov rdx, qword ptr [rip + script_threads_long_47a238]
	test rdx, rdx
	je .L10e375
	lea rcx, [rcx + 2*rcx]
	shl rcx, 4
	mov eax, dword ptr [rdx + rcx + 24]
	mov ecx, dword ptr [rdx + rcx + 20]
	sub eax, ecx
.L10e375:
	add rsp, 16
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size count_free_object_slots, . - count_free_object_slots
.endif

// Returns the object held by a reference.
.ifndef FROM_C_get_referenced_script_object
	.section .text.get_referenced_script_object,"ax",@progbits
	.globl get_referenced_script_object
	.type get_referenced_script_object,@function
get_referenced_script_object:
	mov rax, qword ptr [rdi]
	test rax, rax
	je .L10e39a
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rax + 8]
	movsxd rcx, dword ptr [rdi + 8]
	mov rax, qword ptr [rax + 8*rcx]
	pop rbp
	ret
.L10e39a:
	xor eax, eax
	ret
	nop dword ptr [rax]
	.size get_referenced_script_object, . - get_referenced_script_object
.endif

// Clears a reference slot and returns its index to the free ring.
.ifndef FROM_C_release_script_object_reference
	.section .text.release_script_object_reference,"ax",@progbits
	.globl release_script_object_reference
	.type release_script_object_reference,@function
release_script_object_reference:
	mov rcx, qword ptr [rdi]
	test rcx, rcx
	je .L10e401
	push rbp
	mov rbp, rsp
	movsxd rdx, dword ptr [rdi + 8]
	mov rax, qword ptr [rcx + 8]
	xor esi, esi
	xchg qword ptr [rax + 8*rdx], rsi
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L10e3c0:
	mov eax, dword ptr [rcx + 24]
	mov esi, dword ptr [rcx + 20]
	mov r8d, eax
	sub r8d, esi
	mov esi, dword ptr [rcx + 16]
	cmp r8d, esi
	jae .L10e400
	dec esi
	and esi, eax
	mov r8, qword ptr [rcx + 32]
	mov r8d, dword ptr [r8 + 4*rsi]
	cmp r8d, eax
	jne .L10e3c0
	lea r8d, [rax + 1]
	lock
	cmpxchg dword ptr [rcx + 24], r8d
	jne .L10e3c0
	mov rax, qword ptr [rcx + 40]
	mov dword ptr [rax + 4*rsi], edx
	mov rax, qword ptr [rcx + 32]
	xchg dword ptr [rax + 4*rsi], r8d
.L10e400:
	pop rbp
.L10e401:
	mov qword ptr [rdi], 0
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size release_script_object_reference, . - release_script_object_reference
.endif

// Returns the validated program pointer of the running script.
.ifndef FROM_C_get_current_script_program
	.section .text.get_current_script_program,"ax",@progbits
	.globl get_current_script_program
	.type get_current_script_program,@function
get_current_script_program:
	push rbp
	mov rbp, rsp
	call is_inside_script_routine
	test al, al
	je .L10e426
	call is_native_call_running
	test al, al
	je .L10e42a
.L10e426:
	xor eax, eax
	jmp .L10e42f
.L10e42a:
	call find_thread_program_pointer
.L10e42f:
	lea rcx, [rax - 65536]
	shr rcx, 16
	xor edx, edx
	test al, 3
	cmovne rax, rdx
	cmp rcx, 2147483647
	cmovae rax, rdx
	pop rbp
	ret
	nop
	.size get_current_script_program, . - get_current_script_program
.endif

// Searches the thread block entries for the script program pointer.
.ifndef FROM_C_find_thread_program_pointer
	.section .text.find_thread_program_pointer,"ax",@progbits
	.globl find_thread_program_pointer
	.type find_thread_program_pointer,@function
find_thread_program_pointer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rax, qword ptr [rip + script_threads_long_47a1a0]
	test rax, rax
	je .L10e474
	call rax
	mov rsi, rax
	jmp .L10e47d
.L10e474:
	mov rsi, qword ptr fs:[0]
.L10e47d:
	add rsi, -384
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rsi - 65536]
	shr rax, 16
	xor ecx, ecx
	mov qword ptr [rbp - 56], rcx
	cmp rax, 2147483646
	ja .L10e55c
	mov eax, esi
	and eax, 3
	jne .L10e55c
	movabs r13, 140737488289792
	add rsi, 72
	lea r15, [rbp - 48]
	mov edx, 8
	mov rdi, r15
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea r12, [r14 + 24]
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 64], r14
	and r14d, 3
	xor ebx, ebx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10e500:
	lea rax, [r12 - 65560]
	cmp rax, r13
	jae .L10e55c
	test r14, r14
	jne .L10e55c
	mov edx, 8
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
	cmp qword ptr [rbp - 48], 0
	jne .L10e53b
	add rbx, 56
	add r12, -56
	cmp ebx, 14336
	jne .L10e500
	jmp .L10e55c
.L10e53b:
	mov rsi, qword ptr [rbp - 64]
	sub rsi, rbx
	add rsi, 8
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], rax
.L10e55c:
	mov rax, qword ptr [rbp - 56]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size find_thread_program_pointer, . - find_thread_program_pointer
.endif

// Checks and caches per program whether objects can be made in it.
.ifndef FROM_C_is_script_program_supported
	.section .text.is_script_program_supported,"ax",@progbits
	.globl is_script_program_supported
	.type is_script_program_supported,@function
is_script_program_supported:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call find_thread_program_pointer
	lea rdx, [rax - 65536]
	shr rdx, 16
	xor ecx, ecx
	cmp rdx, 2147483646
	ja .L10e5e5
	mov edx, eax
	and edx, 3
	jne .L10e5e5
	cmp qword ptr [rip + script_threads_long_47a240], rax
	jne .L10e5aa
	lea rax, [rip + script_threads_long_47a240]
	jmp .L10e5de
.L10e5aa:
	cmp qword ptr [rip + script_threads_long_47a250], rax
	jne .L10e5bc
	lea rax, [rip + script_threads_long_47a250]
	jmp .L10e5de
.L10e5bc:
	cmp qword ptr [rip + script_threads_long_47a260], rax
	jne .L10e5ce
	lea rax, [rip + script_threads_long_47a260]
	jmp .L10e5de
.L10e5ce:
	cmp qword ptr [rip + script_threads_long_47a270], rax
	jne .L10e5ee
	lea rax, [rip + script_threads_long_47a270]
.L10e5de:
	cmp byte ptr [rax + 8], 0
	setne cl
.L10e5e5:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L10e5ee:
	movabs rsi, -5665466559949570158
	lea rdx, [rbp - 12]
	mov rdi, rax
	mov rbx, rax
	call find_script_type_table
	mov ecx, dword ptr [rip + script_threads_int_47a280]
	lea edx, [rcx + 1]
	lea esi, [rcx + 3]
	test ecx, ecx
	cmovns esi, ecx
	and esi, -4
	sub ecx, esi
	movsxd rsi, ecx
	shl rsi, 4
	test rax, rax
	setne cl
	mov dword ptr [rip + script_threads_int_47a280], edx
	lea rax, [rip + script_threads_long_47a240]
	mov qword ptr [rsi + rax], rbx
	setne byte ptr [rsi + rax + 8]
	jmp .L10e5e5
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_script_program_supported, . - is_script_program_supported
.endif

// Returns the validated context pointer of the running script.
.ifndef FROM_C_get_current_script_context
	.section .text.get_current_script_context,"ax",@progbits
	.globl get_current_script_context
	.type get_current_script_context,@function
get_current_script_context:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	call is_inside_script_routine
	test al, al
	je .L10e66a
	call is_native_call_running
	test al, al
	je .L10e66e
.L10e66a:
	xor eax, eax
	jmp .L10e6a3
.L10e66e:
	mov rax, qword ptr [rip + script_threads_long_47a1a0]
	test rax, rax
	je .L10e681
	call rax
	mov rsi, rax
	jmp .L10e68a
.L10e681:
	mov rsi, qword ptr fs:[0]
.L10e68a:
	add rsi, -384
	lea rdi, [rbp - 8]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 8]
.L10e6a3:
	lea rcx, [rax - 65536]
	shr rcx, 16
	xor edx, edx
	test al, 3
	cmovne rax, rdx
	cmp rcx, 2147483647
	cmovae rax, rdx
	add rsp, 16
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_current_script_context, . - get_current_script_context
.endif

// Reads an object's state byte and releases the reference when finished.
.ifndef FROM_C_release_reference_get_state
	.section .text.release_reference_get_state,"ax",@progbits
	.globl release_reference_get_state
	.type release_reference_get_state,@function
release_reference_get_state:
	mov rax, qword ptr [rdi]
	xor ecx, ecx
	test rax, rax
	je .L10e7b0
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rax + 8]
	movsxd rdx, dword ptr [rdi + 8]
	mov rax, qword ptr [rax + 8*rdx]
	lea rdx, [rax - 65536]
	shr rdx, 16
	cmp rdx, 2147483646
	ja .L10e7ac
	mov edx, eax
	and edx, 3
	jne .L10e7ac
	mov rbx, rdi
	mov edx, 64
	mov rdi, rsi
	mov r14, rsi
	mov rsi, rax
	call memcpy_import
	movzx ecx, byte ptr [r14 + 18]
	lea eax, [rcx - 5]
	cmp eax, 2
	ja .L10e7ac
	mov rdx, rbx
	mov rsi, qword ptr [rbx]
	test rsi, rsi
	je .L10e7a5
	movsxd rdi, dword ptr [rdx + 8]
	mov rax, qword ptr [rsi + 8]
	xor r8d, r8d
	xchg qword ptr [rax + 8*rdi], r8
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10e760:
	mov eax, dword ptr [rsi + 24]
	mov r8d, dword ptr [rsi + 20]
	mov r9d, eax
	sub r9d, r8d
	mov r8d, dword ptr [rsi + 16]
	cmp r9d, r8d
	jae .L10e7a5
	dec r8d
	and r8d, eax
	mov r9, qword ptr [rsi + 32]
	mov r9d, dword ptr [r9 + 4*r8]
	cmp r9d, eax
	jne .L10e760
	lea r9d, [rax + 1]
	lock
	cmpxchg dword ptr [rsi + 24], r9d
	jne .L10e760
	mov rax, qword ptr [rsi + 40]
	mov dword ptr [rax + 4*r8], edi
	mov rax, qword ptr [rsi + 32]
	xchg dword ptr [rax + 4*r8], r9d
.L10e7a5:
	mov qword ptr [rdx], 0
.L10e7ac:
	pop rbx
	pop r14
	pop rbp
.L10e7b0:
	mov eax, ecx
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size release_reference_get_state, . - release_reference_get_state
.endif

// Resets diagnostics, finds the maker function and checks the script context.
.ifndef FROM_C_begin_object_creation
	.section .text.begin_object_creation,"ax",@progbits
	.globl begin_object_creation
	.type begin_object_creation,@function
begin_object_creation:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rip + block_47a1b8], xmm0
	movups xmmword ptr [rip + script_threads_block_47a1a8], xmm0
	movups xmmword ptr [rip + script_threads_block_47a1c8], xmm0
	movups xmmword ptr [rip + script_threads_block_47a1d8], xmm0
	movups xmmword ptr [rip + script_threads_block_47a1e8], xmm0
	movups xmmword ptr [rip + block_47a1f8], xmm0
	mov qword ptr [rip + script_threads_block_47a208], 0
	mov qword ptr [rip + script_threads_data_47a1c0], -1
	movups xmmword ptr [rsi], xmm0
	mov r14d, 1
	call is_inside_script_routine
	test al, al
	je .L10eaa8
	call is_native_call_running
	test al, al
	jne .L10eaa8
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10ea40:
	call is_script_tick_running
	test al, al
	je .L10ea59
	call advance_expected_frame
	call yield_script_routine_frame
	test al, al
	jne .L10ea40
	jmp .L10eaa8
.L10ea59:
	call find_thread_program_pointer
	mov qword ptr [rip + script_threads_block_47a1a8], rax
	lea rcx, [rax - 65536]
	shr rcx, 16
	mov r14d, 2
	cmp rcx, 2147483646
	ja .L10eaa8
	mov ecx, eax
	and ecx, 3
	jne .L10eaa8
	lea rdx, [rip + script_threads_data_47a1b4]
	mov rdi, rax
	mov rsi, rbx
	call find_script_type_table
	mov eax, dword ptr [rip + script_threads_data_47a1b4]
	test eax, eax
	jne .L10eab1
	mov r14d, 3
.L10eaa8:
	mov dword ptr [rip + data_47a1cc], r14d
	xor eax, eax
.L10eab1:
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size begin_object_creation, . - begin_object_creation
.endif

// Calls the maker, takes a reference to the result and records each step.
.ifndef FROM_C_finish_object_creation
	.section .text.finish_object_creation,"ax",@progbits
	.globl finish_object_creation
	.type finish_object_creation,@function
finish_object_creation:
	mov qword ptr [rip + block_47a1b8], rdi
	lea rax, [rdi - 65536]
	shr rax, 16
	cmp rax, 2147483646
	.byte 0x0f,0x87,0x7f,0x00,0x00,0x00
	mov eax, edi
	and eax, 3
	jne .L10eb5d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r15, rsi
	lea rsi, [rbp - 48]
	call hold_script_object_reference
	test al, al
	je .L10eb6a
	mov eax, dword ptr [rbp - 40]
	mov dword ptr [rip + data_47a1c4], eax
	xor r12d, r12d
	lea rbx, [rip + data_47a1d0]
	lea r14, [rbp - 48]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L10eb20:
	mov dword ptr [rip + script_threads_block_47a1c8], r12d
	mov rdi, r14
	mov rsi, rbx
	call release_reference_get_state
	lea ecx, [rax - 8]
	cmp ecx, -3
	jae .L10eb78
	call yield_script_routine_frame
	test al, al
	je .L10ebb6
	inc r12d
	cmp r12d, 300
	jne .L10eb20
	mov dword ptr [rip + data_47a1cc], 7
	xor eax, eax
	jmp .L10ebcd
.L10eb5d:
	mov dword ptr [rip + data_47a1cc], 4
	xor eax, eax
	ret
.L10eb6a:
	mov dword ptr [rip + data_47a1cc], 5
	xor eax, eax
	jmp .L10ebcd
.L10eb78:
	mov rcx, qword ptr [rip + block_47a1f8]
	mov rdx, qword ptr [rip + data_47a200]
	mov qword ptr [r15], rcx
	mov qword ptr [r15 + 8], rdx
	cmp eax, 5
	jne .L10eba1
	cmp qword ptr [rip + data_47a1f0], 0
	jne .L10eba1
	or rcx, rdx
	jne .L10ebc4
.L10eba1:
	xorps xmm0, xmm0
	movups xmmword ptr [r15], xmm0
	mov dword ptr [rip + data_47a1cc], 6
	xor eax, eax
	jmp .L10ebcd
.L10ebb6:
	mov dword ptr [rip + data_47a1cc], 1
	xor eax, eax
	jmp .L10ebcd
.L10ebc4:
	inc qword ptr [rip + data_47a210]
	mov al, 1
.L10ebcd:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size finish_object_creation, . - finish_object_creation
.endif

// Returns the last story-script error text.
.ifndef FROM_C_get_story_error_text_110610
	.section .text.get_story_error_text_110610,"ax",@progbits
	.globl get_story_error_text_110610
	.type get_story_error_text_110610,@function
get_story_error_text_110610:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + script_threads_pointer_1fa250]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_story_error_text_110610, . - get_story_error_text_110610
.endif

// Reads whether the story flow is busy, running or jumping from script memory.
.ifndef FROM_C_read_story_flow_state
	.section .text.read_story_flow_state,"ax",@progbits
	.globl read_story_flow_state
	.type read_story_flow_state,@function
read_story_flow_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov qword ptr [rbp - 56], 0
	mov word ptr [rdi], 0
	mov byte ptr [rdi + 2], 0
	mov dword ptr [rdi + 4], 0
	mov r13d, 3
	lea r14, [rbp - 80]
	lea r12, [rip + aTheStorySScrip]
	nop dword ptr [rax]
.L110660:
	mov rdi, r14
	call get_script_heap_range
	test al, al
	je .L1107d5
	call read_game_frame_count
	sub eax, dword ptr [rip + script_threads_int_47a778]
	cmp eax, 2000
	ja .L1106c0
	cmp byte ptr [rip + script_threads_byte_47a77c], 1
	jne .L1106c0
	mov rsi, qword ptr [rip + script_threads_block_47a768]
	mov rdi, r14
	call check_story_flow_objects
	test al, al
	je .L1106c0
	mov rsi, qword ptr [rip + script_threads_data_47a770]
	mov rdx, qword ptr [rip + script_threads_block_47a768]
	mov rdi, r14
	call check_story_node_objects
	test al, al
	jne .L1106c8
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1106c0:
	mov rdi, r14
	call locate_story_flow_structures
.L1106c8:
	cmp byte ptr [rip + script_threads_byte_47a77c], 1
	mov r15, r12
	jne .L1107b0
	mov rsi, qword ptr [rip + script_threads_block_47a768]
	mov rdi, r14
	call check_story_flow_objects
	lea r15, [rip + aTheStorySFlowI]
	test al, al
	je .L1107b0
	mov rsi, qword ptr [rip + script_threads_data_47a770]
	mov rdx, qword ptr [rip + script_threads_block_47a768]
	mov rdi, r14
	call check_story_node_objects
	lea r15, [rip + aTheStorySFlowI]
	test al, al
	je .L1107b0
	mov rsi, qword ptr [rip + script_threads_block_47a768]
	add rsi, 32
	mov edx, 1
	lea r15, [rbp - 41]
	mov rdi, r15
	call memcpy_import
	movzx eax, byte ptr [rbp - 41]
	mov byte ptr [rbp - 42], al
	mov rsi, qword ptr [rip + script_threads_data_47a770]
	add rsi, 56
	mov edx, 1
	mov rdi, r15
	call memcpy_import
	mov r15, r12
	movzx r12d, byte ptr [rbp - 41]
	mov rsi, qword ptr [rip + script_threads_block_47a768]
	mov rdi, r14
	mov edx, 24
	xor ecx, ecx
	xor r8d, r8d
	call find_story_node_index
	cmp byte ptr [rbp - 42], 0
	setne byte ptr [rbx + 1]
	test r12b, r12b
	mov r12, r15
	mov byte ptr [rbx], 0
	setne byte ptr [rbx + 2]
	mov dword ptr [rbx + 4], eax
	test eax, eax
	lea r15, [rip + data_15b0c2]
	lea rax, [rip + aTheStorySActiv]
	cmovs r15, rax
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1107b0:
	mov rdi, r14
	call is_script_heap_unchanged
	test al, al
	jne .L1107e5
	dec r13d
	jne .L110660
	lea rax, [rip + aTheGameKeepsTi]
	mov qword ptr [rip + script_threads_pointer_1fa250], rax
	jmp .L11080f
.L1107d5:
	lea rax, [rip + aTheScriptsMemo]
	mov qword ptr [rip + script_threads_pointer_1fa250], rax
	jmp .L11080f
.L1107e5:
	mov qword ptr [rip + script_threads_pointer_1fa250], r15
	cmp byte ptr [r15], 0
	jne .L11080f
	lea rsi, [rbp - 56]
	mov edi, 6
	call call_story_flow_function
	test al, al
	je .L11080f
	cmp byte ptr [rbp - 56], 0
	setne byte ptr [rbx]
	mov al, 1
	jmp .L110821
.L11080f:
	mov word ptr [rbx], 0
	mov byte ptr [rbx + 2], 0
	mov dword ptr [rbx + 4], 0
	xor eax, eax
.L110821:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_story_flow_state, . - read_story_flow_state
.endif

// Calls a function of the story flow controller on one node.
.ifndef FROM_C_call_story_flow_function
	.section .text.call_story_flow_function,"ax",@progbits
	.globl call_story_flow_function
	.type call_story_flow_function,@function
call_story_flow_function:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov r15d, edi
	mov r14, qword ptr [rip + script_threads_data_47a750]
	lea rsi, [r14 + 88]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 40]
	add r14, 126
	lea rdi, [rbp - 40]
	mov edx, 2
	mov rsi, r14
	call memcpy_import
	movzx eax, word ptr [rbp - 40]
	lea r14, [rip + aTheFlowSContro]
	cmp eax, r15d
	jbe .L1108d4
	mov eax, r15d
	lea rsi, [r12 + 8*rax]
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov rsi, qword ptr [rbp - 40]
	mov rax, rsi
	shr rax, 32
	jne .L1108d4
	xor r9d, r9d
	test rbx, rbx
	setne r9b
	lea rdx, [rip + script_threads_data_47a770]
	mov edi, 147944264
	mov ecx, 1
	mov r8, rbx
	call call_script_function
	mov r14, rax
	test rax, rax
	je .L1108ea
.L1108d4:
	mov qword ptr [rip + script_threads_pointer_1fa250], r14
	xor eax, eax
.L1108dd:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L1108ea:
	mov al, 1
	jmp .L1108dd
	.byte 0x66,0x90
	.size call_story_flow_function, . - call_story_flow_function
.endif

// Reads the state of one story flow node, retrying while memory moves.
.ifndef FROM_C_get_story_node_state
	.section .text.get_story_node_state,"ax",@progbits
	.globl get_story_node_state
	.type get_story_node_state,@function
get_story_node_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	xor r14d, r14d
	mov qword ptr [rbp - 56], rsi
	test rsi, rsi
	cmovne r14d, edx
	lea eax, [8*rdi + 24]
	mov dword ptr [rbp - 44], eax
	mov r12d, 4294967295
	mov r15d, 3
	lea r13, [rbp - 80]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L110930:
	mov rdi, r13
	call get_script_heap_range
	test al, al
	je .L110a45
	call read_game_frame_count
	sub eax, dword ptr [rip + script_threads_int_47a778]
	cmp eax, 2000
	ja .L110990
	cmp byte ptr [rip + script_threads_byte_47a77c], 1
	jne .L110990
	mov rsi, qword ptr [rip + script_threads_block_47a768]
	mov rdi, r13
	call check_story_flow_objects
	test al, al
	je .L110990
	mov rsi, qword ptr [rip + script_threads_data_47a770]
	mov rdx, qword ptr [rip + script_threads_block_47a768]
	mov rdi, r13
	call check_story_node_objects
	test al, al
	jne .L110998
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110990:
	mov rdi, r13
	call locate_story_flow_structures
.L110998:
	cmp byte ptr [rip + script_threads_byte_47a77c], 1
	jne .L110a10
	mov rsi, qword ptr [rip + script_threads_block_47a768]
	mov rdi, r13
	call check_story_flow_objects
	test al, al
	je .L110a20
	mov rsi, qword ptr [rip + script_threads_data_47a770]
	mov rdx, qword ptr [rip + script_threads_block_47a768]
	mov rdi, r13
	call check_story_node_objects
	lea rbx, [rip + aTheStorySFlowI]
	test al, al
	je .L110a27
	mov rsi, qword ptr [rip + script_threads_block_47a768]
	mov rdi, r13
	mov edx, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 56]
	mov r8d, r14d
	call find_story_node_index
	mov r12d, eax
	test eax, eax
	lea rbx, [rip + data_15b0c2]
	lea rax, [rip + aTheStorySNodes]
	cmovs rbx, rax
	jmp .L110a27
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110a10:
	lea rbx, [rip + aTheStorySScrip]
	jmp .L110a27
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L110a20:
	lea rbx, [rip + aTheStorySFlowI]
.L110a27:
	mov rdi, r13
	call is_script_heap_unchanged
	test al, al
	jne .L110a5a
	dec r15d
	jne .L110930
	lea rax, [rip + aTheGameKeepsTi]
	jmp .L110a4c
.L110a45:
	lea rax, [rip + aTheScriptsMemo]
.L110a4c:
	mov qword ptr [rip + script_threads_pointer_1fa250], rax
	mov eax, 4294967295
	jmp .L110a6d
.L110a5a:
	mov qword ptr [rip + script_threads_pointer_1fa250], rbx
	movzx ecx, byte ptr [rbx]
	xor eax, eax
	neg cl
	sbb eax, eax
	or eax, r12d
.L110a6d:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size get_story_node_state, . - get_story_node_state
.endif

// Requests a change of the story state and reports why it was refused.
.ifndef FROM_C_jump_story_flow
	.section .text.jump_story_flow,"ax",@progbits
	.globl jump_story_flow
	.type jump_story_flow,@function
jump_story_flow:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, edi
	lea rdi, [rbp - 24]
	call read_story_flow_state
	test al, al
	je .L110ac4
	movzx eax, byte ptr [rbp - 24]
	test al, al
	je .L110aa9
	mov byte ptr [rip + script_threads_byte_47a730], 0
.L110aa9:
	mov r14b, 1
	cmp al, bl
	je .L110ac7
	cmp byte ptr [rbp - 22], 0
	je .L110ad3
	lea rax, [rip + aRefusedTheStor]
.L110abd:
	mov qword ptr [rip + script_threads_pointer_1fa250], rax
.L110ac4:
	xor r14d, r14d
.L110ac7:
	mov eax, r14d
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L110ad3:
	mov edi, 5
	test bl, bl
	je .L110af6
	movzx eax, byte ptr [rbp - 23]
	mov edi, 4
	or al, byte ptr [rip + script_threads_byte_47a730]
	jne .L110af6
	lea rax, [rip + aRefusedTheGame]
	jmp .L110abd
.L110af6:
	xor r14d, r14d
	xor esi, esi
	call call_story_flow_function
	test al, al
	je .L110ac7
	lea rdi, [rbp - 32]
	call read_story_flow_state
	xor r14d, r14d
	test al, al
	je .L110ac7
	movzx eax, byte ptr [rbp - 23]
	test bl, bl
	cmovne eax, r14d
	movzx ecx, byte ptr [rbp - 32]
	test cl, cl
	cmovne eax, r14d
	mov byte ptr [rip + script_threads_byte_47a730], al
	mov r14b, 1
	cmp cl, bl
	je .L110ac7
	lea rax, [rip + aTheGameTookNoN]
	jmp .L110abd
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size jump_story_flow, . - jump_story_flow
.endif

// Finds the flow controller and node type addresses in the scripts.
.ifndef FROM_C_locate_story_flow_structures
	.section .text.locate_story_flow_structures,"ax",@progbits
	.globl locate_story_flow_structures
	.type locate_story_flow_structures,@function
locate_story_flow_structures:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rip + script_threads_block_47a738], xmm0
	movups xmmword ptr [rip + script_threads_block_47a748], xmm0
	movups xmmword ptr [rip + script_threads_block_47a758], xmm0
	movups xmmword ptr [rip + script_threads_block_47a768], xmm0
	mov byte ptr [rip + script_threads_byte_47a77c], 0
	call read_game_frame_count
	mov dword ptr [rip + script_threads_int_47a778], eax
	lea rdi, [rip + script_threads_data_1bcae0]
	call find_script_program_record
	mov qword ptr [rip + script_threads_block_47a738], rax
	test rax, rax
	je .L110d68
	lea rdi, [rip + script_threads_data_1bcaf8]
	call find_script_program_record
	mov qword ptr [rip + script_threads_data_47a740], rax
	test rax, rax
	je .L110d68
	lea rdi, [rip + script_threads_data_1bcb10]
	call find_script_program_record
	mov qword ptr [rip + script_threads_block_47a748], rax
	test rax, rax
	je .L110d68
	lea rdi, [rip + script_threads_data_1bcb28]
	call find_script_program_record
	mov qword ptr [rip + script_threads_data_47a750], rax
	test rax, rax
	je .L110d68
	lea rdi, [rip + script_threads_data_1bcb40]
	call find_script_program_record
	mov qword ptr [rip + script_threads_block_47a758], rax
	test rax, rax
	je .L110d68
	lea rdi, [rip + script_threads_data_1bcb58]
	call find_script_program_record
	mov qword ptr [rip + script_threads_data_47a760], rax
	test rax, rax
	je .L110d68
	mov r14, qword ptr [rbx]
	cmp r14, qword ptr [rbx + 8]
	jae .L110d61
	mov dword ptr [rbp - 44], 4294967295
	xor r12d, r12d
	lea r15, [rbp - 56]
	movabs r13, 72057594037927935
	jmp .L110c7a
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110c70:
	add r14, 8
	cmp r14, qword ptr [rbx + 8]
	jae .L110cec
.L110c7a:
	mov edx, 8
	mov rdi, r15
	mov rsi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	and rax, r13
	cmp rax, qword ptr [rip + script_threads_data_47a750]
	jne .L110cae
	cmp r12d, 15
	jg .L110cae
	movsxd rcx, r12d
	inc r12d
	mov qword ptr [rbp + 8*rcx - 192], r14
.L110cae:
	cmp rax, qword ptr [rip + script_threads_block_47a738]
	jne .L110c70
	mov rdi, rbx
	mov rsi, r14
	call check_story_flow_objects
	test al, al
	je .L110c70
	mov rdi, rbx
	mov rsi, r14
	mov edx, 24
	xor ecx, ecx
	xor r8d, r8d
	call find_story_node_index
	cmp eax, dword ptr [rbp - 44]
	jle .L110c70
	mov qword ptr [rip + script_threads_block_47a768], r14
	mov dword ptr [rbp - 44], eax
	jmp .L110c70
.L110cec:
	test r12d, r12d
	jle .L110d61
	cmp qword ptr [rip + script_threads_data_47a770], 0
	jne .L110d61
	mov r15d, r12d
	mov r12d, 1
	mov rdx, qword ptr [rip + script_threads_block_47a768]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L110d10:
	test rdx, rdx
	je .L110d41
	mov r14, qword ptr [rbp + 8*r12 - 200]
	mov rdi, rbx
	mov rsi, r14
	call check_story_node_objects
	mov rdx, qword ptr [rip + script_threads_block_47a768]
	test al, al
	je .L110d4d
	mov qword ptr [rip + script_threads_data_47a770], r14
	cmp r12, r15
	jb .L110d59
	jmp .L110d61
.L110d41:
	xor r14d, r14d
	xor edx, edx
	cmp r12, r15
	jb .L110d59
	jmp .L110d61
.L110d4d:
	mov r14, qword ptr [rip + script_threads_data_47a770]
	cmp r12, r15
	jae .L110d61
.L110d59:
	inc r12
	test r14, r14
	je .L110d10
.L110d61:
	mov byte ptr [rip + script_threads_byte_47a77c], 1
.L110d68:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size locate_story_flow_structures, . - locate_story_flow_structures
.endif

// Verifies the types of the flow's controller objects.
.ifndef FROM_C_check_story_flow_objects
	.section .text.check_story_flow_objects,"ax",@progbits
	.globl check_story_flow_objects
	.type check_story_flow_objects,@function
check_story_flow_objects:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, rsi
	mov rbx, rdi
	mov rdx, qword ptr [rip + script_threads_block_47a738]
	mov ecx, 232
	call is_script_object_valid
	test al, al
	je .L110e0e
	add r14, 8
	lea rdi, [rbp - 24]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov r14, qword ptr [rbp - 24]
	test r14, r14
	je .L110e0e
	mov rdx, qword ptr [rip + script_threads_data_47a740]
	mov rdi, rbx
	mov rsi, r14
	mov ecx, 40
	call is_script_object_valid
	test al, al
	je .L110e0e
	add r14, 16
	lea rdi, [rbp - 24]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rsi, qword ptr [rbp - 24]
	mov rdx, qword ptr [rip + script_threads_block_47a748]
	mov rdi, rbx
	mov ecx, 32
	call is_script_object_valid
	jmp .L110e10
.L110e0e:
	xor eax, eax
.L110e10:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size check_story_flow_objects, . - check_story_flow_objects
.endif

// Verifies the types of a story node's objects.
.ifndef FROM_C_check_story_node_objects
	.section .text.check_story_node_objects,"ax",@progbits
	.globl check_story_node_objects
	.type check_story_node_objects,@function
check_story_node_objects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rdx
	mov r14, rsi
	mov rbx, rdi
	mov rdx, qword ptr [rip + script_threads_data_47a750]
	mov ecx, 56
	call is_script_object_valid
	test al, al
	je .L110ebd
	lea rsi, [r14 + 16]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	cmp qword ptr [rbp - 32], r15
	jne .L110ebd
	lea rsi, [r14 + 8]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rsi, qword ptr [rbp - 32]
	mov rdx, qword ptr [rip + script_threads_block_47a758]
	mov rdi, rbx
	mov ecx, 80
	call is_script_object_valid
	test al, al
	je .L110ebd
	add r14, 32
	lea rdi, [rbp - 32]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rsi, qword ptr [rbp - 32]
	mov rdx, qword ptr [rip + script_threads_data_47a760]
	mov rdi, rbx
	mov ecx, 88
	call is_script_object_valid
	jmp .L110ebf
.L110ebd:
	xor eax, eax
.L110ebf:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size check_story_node_objects, . - check_story_node_objects
.endif

// Searches the flow's node list for a name and returns its position.
.ifndef FROM_C_find_story_node_index
	.section .text.find_story_node_index,"ax",@progbits
	.globl find_story_node_index
	.type find_story_node_index,@function
find_story_node_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov ebx, r8d
	mov r14, rcx
	mov r12d, edx
	mov r15, rdi
	add rsi, 8
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov esi, r12d
	add rsi, qword ptr [rbp - 56]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov r12, qword ptr [rbp - 56]
	mov eax, 4294967295
	test r12b, 7
	jne .L11104c
	cmp qword ptr [r15], r12
	ja .L11104c
	mov rcx, qword ptr [r15 + 8]
	sub rcx, r12
	jbe .L11104c
	cmp rcx, 48
	jb .L11104c
	mov qword ptr [rbp - 80], r14
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	movabs r13, 72057594037927935
	and r13, qword ptr [rbp - 56]
	lea rsi, [r12 + 16]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 56]
	add r12, 24
	lea rdi, [rbp - 56]
	mov edx, 4
	mov rsi, r12
	call memcpy_import
	lea rax, [r13 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L111047
	mov r12d, dword ptr [rbp - 56]
	add r13, 52
	lea rdi, [rbp - 56]
	mov edx, 4
	mov rsi, r13
	call memcpy_import
	cmp dword ptr [rbp - 56], 2147483722
	jne .L111047
	test r12, r12
	mov eax, 4294967295
	je .L111099
	cmp r14, qword ptr [r15]
	jb .L11104c
	mov rcx, qword ptr [r15 + 8]
	add rcx, -40
	cmp r14, rcx
	jae .L11104c
	lea rsi, [r14 + 16]
	lea rdi, [rbp - 60]
	mov edx, 4
	call memcpy_import
	mov eax, 4294967295
	mov ecx, dword ptr [rbp - 60]
	mov qword ptr [rbp - 72], rcx
	add ecx, -65
	cmp ecx, -49
	jb .L11104c
	lea r8, [rbp - 56]
	mov rdi, r15
	mov rsi, r14
	xor edx, edx
	mov rcx, qword ptr [rbp - 72]
	call read_script_array_header
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .L11104c
	cmp r12d, dword ptr [rbp - 48]
	ja .L11104c
	mov r15, qword ptr [rbp - 56]
	xor eax, eax
	mov r14, qword ptr [rbp - 80]
	jmp .L111066
.L111047:
	mov eax, 4294967295
.L11104c:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11105b:
	inc eax
.L11105d:
	add r15, qword ptr [rbp - 72]
	dec r12
	je .L11104c
.L111066:
	mov r13d, eax
	mov edx, 12
	lea rdi, [rbp - 56]
	mov rsi, r15
	call memcpy_import
	cmp dword ptr [rbp - 56], 0
	js .L111094
	mov eax, r13d
	cmp r13d, ebx
	jge .L11105b
	mov ecx, dword ptr [rbp - 48]
	movsxd rdx, eax
	mov dword ptr [r14 + 4*rdx], ecx
	jmp .L11105b
.L111094:
	mov eax, r13d
	jmp .L11105d
.L111099:
	xor eax, eax
	jmp .L11104c
	int3
	int3
	int3
	.size find_story_node_index, . - find_story_node_index
.endif

// Adds a function and argument to the queue run on a later game tick.
.ifndef FROM_C_schedule_tick_callback
	.section .text.schedule_tick_callback,"ax",@progbits
	.globl schedule_tick_callback
	.type schedule_tick_callback,@function
schedule_tick_callback:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	setne dl
	mov rcx, qword ptr [rip + script_threads_long_484048]
	cmp rcx, 64
	setb al
	and al, dl
	je .L118513
	lea rdx, [rip + script_threads_data_483a40]
	mov r8d, dword ptr [rip + script_threads_long_484040]
	add r8d, ecx
	and r8d, 63
	mov r9, qword ptr [rip + script_threads_long_484080]
	lea r8, [r8 + 2*r8]
	mov qword ptr [rdx + 8*r8], rdi
	mov qword ptr [rdx + 8*r8 + 8], rsi
	mov qword ptr [rdx + 8*r8 + 16], r9
	lea rdx, [rip + script_threads_long_484048]
	jmp .L118521
.L118513:
	lea rdx, [rip + script_threads_block_484070]
	mov rcx, qword ptr [rip + script_threads_block_484070]
.L118521:
	inc rcx
	mov qword ptr [rdx], rcx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size schedule_tick_callback, . - schedule_tick_callback
.endif

// Returns the number of queued tick callbacks.
.ifndef FROM_C_get_tick_queue_length
	.section .text.get_tick_queue_length,"ax",@progbits
	.globl get_tick_queue_length
	.type get_tick_queue_length,@function
get_tick_queue_length:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + script_threads_long_484048]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_tick_queue_length, . - get_tick_queue_length
.endif

// Claims the tick, runs the tick work once per frame and records time spent.
.ifndef FROM_C_run_guarded_script_tick
	.section .text.run_guarded_script_tick,"ax",@progbits
	.globl run_guarded_script_tick
	.type run_guarded_script_tick,@function
run_guarded_script_tick:
	mov al, 1
	xchg byte ptr [rip + script_threads_byte_484088], al
	test al, 1
	jne .L11859d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	rdtsc
	mov rbx, rax
	mov r14, rdx
	mov r12, qword ptr [rip + long_2056c8]
	mov rax, qword ptr [rip + script_threads_long_484090]
	test rax, rax
	je .L118581
	mov r15, rdi
	call rax
	mov rdi, r15
	test al, al
	je .L1185a6
.L118581:
	call process_tick_queue
	mov rax, qword ptr [rip + script_threads_long_484098]
	test rax, rax
	je .L118864
	call rax
	jmp .L118864
.L11859d:
	lock
	inc qword ptr [rip + script_threads_data_484068]
	ret
.L1185a6:
	mov ecx, dword ptr [rip + script_threads_int_4840b0]
	mov rax, qword ptr [rip + script_threads_long_4840b8]
	test rax, rax
	je .L1186bf
	cmp ecx, 6
	jb .L1186bf
	cmp ecx, dword ptr [rip + script_threads_int_484608]
	je .L1186bf
	mov dword ptr [rip + script_threads_int_484608], ecx
	mov qword ptr [rip + script_threads_long_4840d8], rdi
	mov byte ptr [rip + script_threads_byte_4840c8], 1
	mov byte ptr [rip + script_threads_byte_4840d0], 0
	call rax
	test al, al
	je .L11885d
	mov eax, dword ptr [rip + script_threads_int_4840b0]
	mov dword ptr [rip + script_threads_int_4840cc], eax
	xor r15d, r15d
	lea r13, [rip + script_threads_data_484100]
	jmp .L118659
	.byte 0x66,0x90
.L118610:
	lea rax, [r15 + r13]
	mov byte ptr [r15 + r13 + 14], 0
	mov byte ptr [r15 + r13 + 12], 0
	mov dword ptr [r15 + r13 + 8], 2
	mov qword ptr [rip + script_threads_long_4840c0], rax
	mov rsi, qword ptr [r15 + r13 + 24]
	lea rdi, [rip + script_threads_long_484600]
	call store_stack_frame_pointer
	mov qword ptr [rip + script_threads_long_4840c0], 0
.L11864c:
	add r15, 40
	cmp r15, 1280
	je .L1186cb
.L118659:
	cmp byte ptr [r15 + r13 + 15], 0
	je .L11864c
	mov eax, dword ptr [r15 + r13 + 8]
	dec eax
	cmp eax, 1
	ja .L11864c
	cmp byte ptr [r15 + r13 + 12], 0
	je .L118610
	mov rax, qword ptr [rip + script_threads_long_4840e0]
	test rax, rax
	je .L11868c
	call rax
	cmp eax, dword ptr [r15 + r13 + 16]
	jns .L118610
	jmp .L1186b6
.L11868c:
	imul rax, qword ptr [rip + script_threads_long_484080], 1000
	movabs rcx, -8608480567731124087
	mul rcx
	mov rax, rdx
	shr rax, 5
	cmp eax, dword ptr [r15 + r13 + 16]
	jns .L118610
.L1186b6:
	inc qword ptr [rip + script_threads_block_484060]
	jmp .L11864c
.L1186bf:
	inc qword ptr [rip + script_threads_data_484078]
	jmp .L118864
.L1186cb:
	xor r15d, r15d
	jmp .L11871d
.L1186d0:
	lea rax, [r15 + r13]
	mov byte ptr [r15 + r13 + 14], 0
	mov byte ptr [r15 + r13 + 12], 0
	mov dword ptr [r15 + r13 + 8], 2
	mov qword ptr [rip + script_threads_long_4840c0], rax
	mov rsi, qword ptr [r15 + r13 + 24]
	lea rdi, [rip + script_threads_long_484600]
	call store_stack_frame_pointer
	mov qword ptr [rip + script_threads_long_4840c0], 0
	.byte 0x0f,0x1f,0x40,0x00
.L118710:
	add r15, 40
	cmp r15, 1280
	je .L11878f
.L11871d:
	cmp byte ptr [r15 + r13 + 15], 0
	je .L118710
	cmp byte ptr [r15 + r13 + 14], 0
	je .L118710
	mov eax, dword ptr [r15 + r13 + 8]
	dec eax
	cmp eax, 1
	ja .L118710
	cmp byte ptr [r15 + r13 + 12], 0
	je .L1186d0
	mov rax, qword ptr [rip + script_threads_long_4840e0]
	test rax, rax
	je .L11875c
	call rax
	cmp eax, dword ptr [r15 + r13 + 16]
	jns .L1186d0
	jmp .L118786
.L11875c:
	imul rax, qword ptr [rip + script_threads_long_484080], 1000
	movabs rcx, -8608480567731124087
	mul rcx
	mov rax, rdx
	shr rax, 5
	cmp eax, dword ptr [r15 + r13 + 16]
	jns .L1186d0
.L118786:
	inc qword ptr [rip + script_threads_block_484060]
	jmp .L118710
.L11878f:
	xor r15d, r15d
	jmp .L1187dd
.L118794:
	lea rax, [r15 + r13]
	mov byte ptr [r15 + r13 + 14], 0
	mov byte ptr [r15 + r13 + 12], 0
	mov dword ptr [r15 + r13 + 8], 2
	mov qword ptr [rip + script_threads_long_4840c0], rax
	mov rsi, qword ptr [r15 + r13 + 24]
	lea rdi, [rip + script_threads_long_484600]
	call store_stack_frame_pointer
	mov qword ptr [rip + script_threads_long_4840c0], 0
.L1187d0:
	add r15, 40
	cmp r15, 1280
	je .L11884f
.L1187dd:
	cmp byte ptr [r15 + r13 + 15], 0
	je .L1187d0
	cmp byte ptr [r15 + r13 + 14], 0
	je .L1187d0
	mov eax, dword ptr [r15 + r13 + 8]
	dec eax
	cmp eax, 1
	ja .L1187d0
	cmp byte ptr [r15 + r13 + 12], 0
	je .L118794
	mov rax, qword ptr [rip + script_threads_long_4840e0]
	test rax, rax
	je .L11881c
	call rax
	cmp eax, dword ptr [r15 + r13 + 16]
	jns .L118794
	jmp .L118846
.L11881c:
	imul rax, qword ptr [rip + script_threads_long_484080], 1000
	movabs rcx, -8608480567731124087
	mul rcx
	mov rax, rdx
	shr rax, 5
	cmp eax, dword ptr [r15 + r13 + 16]
	jns .L118794
.L118846:
	inc qword ptr [rip + script_threads_block_484060]
	jmp .L1187d0
.L11884f:
	mov rax, qword ptr [rip + script_threads_long_4840f0]
	test rax, rax
	je .L11885d
	call rax
.L11885d:
	mov byte ptr [rip + script_threads_byte_4840c8], 0
.L118864:
	shl r14, 32
	cmp qword ptr [rip + script_threads_long_4840a0], 0
	je .L118882
	call qword ptr [rip + script_threads_long_4840a8]
	test al, al
	je .L118882
	call qword ptr [rip + script_threads_long_4840a0]
.L118882:
	or rbx, r14
	movzx eax, byte ptr [rip + script_threads_byte_484088]
	test al, 1
	je .L1188a2
	mov qword ptr [rip + script_threads_long_4840d8], 0
	mov byte ptr [rip + script_threads_byte_484088], 0
.L1188a2:
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, rbx
	sub r12, qword ptr [rip + long_2056c8]
	add r12, rdx
	test r12, r12
	jle .L1188c5
	lock
	add qword ptr [rip + long_2056d0], r12
.L1188c5:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size run_guarded_script_tick, . - run_guarded_script_tick
.endif

// Advances the frame count, runs due callbacks and resumes waiting routines.
.ifndef FROM_C_process_tick_queue
	.section .text.process_tick_queue,"ax",@progbits
	.globl process_tick_queue
	.type process_tick_queue,@function
process_tick_queue:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov qword ptr [rip + script_threads_long_4840d8], rdi
	mov rax, qword ptr [rip + script_threads_long_4840e8]
	test rax, rax
	je .L11891e
	call rax
	test al, al
	je .L11891e
.L118904:
	mov rax, qword ptr [rip + script_threads_long_4840f0]
	test rax, rax
	je .L118bd5
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp rax
.L11891e:
	xor eax, eax
	xchg dword ptr [rip + script_threads_int_4840b0], eax
	cmp eax, 6
	setae byte ptr [rip + script_threads_byte_4840d0]
	inc qword ptr [rip + script_threads_long_484080]
	inc qword ptr [rip + script_threads_block_484050]
	mov rax, qword ptr [rip + script_threads_long_484048]
	test rax, rax
	je .L1189af
	lea rbx, [rip + script_threads_data_483a40]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118960:
	mov rcx, qword ptr [rip + script_threads_long_484040]
	lea rdx, [rcx + 2*rcx]
	mov rsi, qword ptr [rbx + 8*rdx + 16]
	cmp rsi, qword ptr [rip + script_threads_long_484080]
	jae .L1189af
	lea rdx, [rbx + 8*rdx]
	mov rsi, qword ptr [rdx]
	mov rdi, qword ptr [rdx + 8]
	inc ecx
	and ecx, 63
	mov qword ptr [rip + script_threads_long_484040], rcx
	dec rax
	mov qword ptr [rip + script_threads_long_484048], rax
	inc qword ptr [rip + script_threads_data_484058]
	call rsi
	mov rax, qword ptr [rip + script_threads_long_484048]
	test rax, rax
	jne .L118960
.L1189af:
	xor r12d, r12d
	lea r14, [rip + script_threads_data_484100]
	lea rbx, [rip + script_threads_long_484600]
	movabs r15, -8608480567731124087
	jmp .L118a15
	.byte 0x0f,0x1f,0x40,0x00
.L1189d0:
	lea rax, [r14 + r12]
	mov byte ptr [r12 + r14 + 14], 0
	mov byte ptr [r12 + r14 + 12], 0
	mov dword ptr [r12 + r14 + 8], 2
	mov qword ptr [rip + script_threads_long_4840c0], rax
	mov rsi, qword ptr [r12 + r14 + 24]
	mov rdi, rbx
	call store_stack_frame_pointer
	mov qword ptr [rip + script_threads_long_4840c0], 0
.L118a08:
	add r12, 40
	cmp r12, 1280
	je .L118a69
.L118a15:
	mov eax, dword ptr [r12 + r14 + 8]
	dec eax
	cmp eax, 1
	ja .L118a08
	cmp byte ptr [r12 + r14 + 12], 0
	je .L1189d0
	mov rax, qword ptr [rip + script_threads_long_4840e0]
	test rax, rax
	je .L118a40
	call rax
	cmp eax, dword ptr [r12 + r14 + 16]
	jns .L1189d0
	jmp .L118a60
.L118a40:
	imul rax, qword ptr [rip + script_threads_long_484080], 1000
	mul r15
	mov rax, rdx
	shr rax, 5
	cmp eax, dword ptr [r12 + r14 + 16]
	jns .L1189d0
.L118a60:
	inc qword ptr [rip + script_threads_block_484060]
	jmp .L118a08
.L118a69:
	xor r12d, r12d
	lea rbx, [rip + script_threads_long_484600]
	jmp .L118ac5
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118a80:
	lea rax, [r14 + r12]
	mov byte ptr [r12 + r14 + 14], 0
	mov byte ptr [r12 + r14 + 12], 0
	mov dword ptr [r12 + r14 + 8], 2
	mov qword ptr [rip + script_threads_long_4840c0], rax
	mov rsi, qword ptr [r12 + r14 + 24]
	mov rdi, rbx
	call store_stack_frame_pointer
	mov qword ptr [rip + script_threads_long_4840c0], 0
.L118ab8:
	add r12, 40
	cmp r12, 1280
	je .L118b21
.L118ac5:
	cmp byte ptr [r12 + r14 + 14], 0
	je .L118ab8
	mov eax, dword ptr [r12 + r14 + 8]
	dec eax
	cmp eax, 1
	ja .L118ab8
	cmp byte ptr [r12 + r14 + 12], 0
	je .L118a80
	mov rax, qword ptr [rip + script_threads_long_4840e0]
	test rax, rax
	je .L118af8
	call rax
	cmp eax, dword ptr [r12 + r14 + 16]
	jns .L118a80
	jmp .L118b18
.L118af8:
	imul rax, qword ptr [rip + script_threads_long_484080], 1000
	mul r15
	mov rax, rdx
	shr rax, 5
	cmp eax, dword ptr [r12 + r14 + 16]
	jns .L118a80
.L118b18:
	inc qword ptr [rip + script_threads_block_484060]
	jmp .L118ab8
.L118b21:
	xor r12d, r12d
	lea rbx, [rip + script_threads_long_484600]
	jmp .L118b79
	nop dword ptr [rax]
.L118b30:
	lea rax, [r14 + r12]
	mov byte ptr [r12 + r14 + 14], 0
	mov byte ptr [r12 + r14 + 12], 0
	mov dword ptr [r12 + r14 + 8], 2
	mov qword ptr [rip + script_threads_long_4840c0], rax
	mov rsi, qword ptr [r12 + r14 + 24]
	mov rdi, rbx
	call store_stack_frame_pointer
	mov qword ptr [rip + script_threads_long_4840c0], 0
.L118b68:
	add r12, 40
	cmp r12, 1280
	je .L118904
.L118b79:
	cmp byte ptr [r12 + r14 + 14], 0
	je .L118b68
	mov eax, dword ptr [r12 + r14 + 8]
	dec eax
	cmp eax, 1
	ja .L118b68
	cmp byte ptr [r12 + r14 + 12], 0
	je .L118b30
	mov rax, qword ptr [rip + script_threads_long_4840e0]
	test rax, rax
	je .L118bac
	call rax
	cmp eax, dword ptr [r12 + r14 + 16]
	jns .L118b30
	jmp .L118bcc
.L118bac:
	imul rax, qword ptr [rip + script_threads_long_484080], 1000
	mul r15
	mov rax, rdx
	shr rax, 5
	cmp eax, dword ptr [r12 + r14 + 16]
	jns .L118b30
.L118bcc:
	inc qword ptr [rip + script_threads_block_484060]
	jmp .L118b68
.L118bd5:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size process_tick_queue, . - process_tick_queue
.endif

// Clears the tick claim if it is held.
.ifndef FROM_C_release_tick_claim
	.section .text.release_tick_claim,"ax",@progbits
	.globl release_tick_claim
	.type release_tick_claim,@function
release_tick_claim:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + script_threads_byte_484088]
	test al, 1
	je .L118c01
	mov qword ptr [rip + script_threads_long_4840d8], 0
	mov byte ptr [rip + script_threads_byte_484088], 0
.L118c01:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size release_tick_claim, . - release_tick_claim
.endif

// Runs a function while holding the tick claim and records time spent.
.ifndef FROM_C_run_function_holding_tick
	.section .text.run_function_holding_tick,"ax",@progbits
	.globl run_function_holding_tick
	.type run_function_holding_tick,@function
run_function_holding_tick:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov al, 1
	xchg byte ptr [rip + script_threads_byte_484088], al
	test al, 1
	jne .L118cc1
	mov r12, rdi
	rdtsc
	mov r14, rax
	mov r15, rdx
	shl r15, 32
	mov r13, qword ptr [rip + long_2056c8]
	call rsi
	mov ebx, eax
	test al, al
	je .L118c7c
	mov rdi, r12
	call process_tick_queue
	mov rax, qword ptr [rip + script_threads_long_484098]
	test rax, rax
	je .L118c62
	call rax
.L118c62:
	cmp qword ptr [rip + script_threads_long_4840a0], 0
	je .L118c7c
	call qword ptr [rip + script_threads_long_4840a8]
	test al, al
	je .L118c7c
	call qword ptr [rip + script_threads_long_4840a0]
.L118c7c:
	or r14, r15
	movzx eax, byte ptr [rip + script_threads_byte_484088]
	test al, 1
	je .L118c9c
	mov qword ptr [rip + script_threads_long_4840d8], 0
	mov byte ptr [rip + script_threads_byte_484088], 0
.L118c9c:
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, r14
	sub r13, qword ptr [rip + long_2056c8]
	add r13, rdx
	test r13, r13
	jle .L118cc3
	lock
	add qword ptr [rip + long_2056d0], r13
	jmp .L118cc3
.L118cc1:
	xor ebx, ebx
.L118cc3:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size run_function_holding_tick, . - run_function_holding_tick
.endif

// Runs a callback only if the tick claim is free.
.ifndef FROM_C_try_run_claimed_callback
	.section .text.try_run_claimed_callback,"ax",@progbits
	.globl try_run_claimed_callback
	.type try_run_claimed_callback,@function
try_run_claimed_callback:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov bl, 1
	xchg byte ptr [rip + script_threads_byte_484088], bl
	test bl, 1
	jne .L118d12
	call rdi
	movzx eax, byte ptr [rip + script_threads_byte_484088]
	test al, 1
	je .L118d12
	mov qword ptr [rip + script_threads_long_4840d8], 0
	mov byte ptr [rip + script_threads_byte_484088], 0
.L118d12:
	test bl, 1
	sete al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	nop
	.size try_run_claimed_callback, . - try_run_claimed_callback
.endif

// Increments a counter and reports whether it passed a threshold.
.ifndef FROM_C_count_tick_entry
	.section .text.count_tick_entry,"ax",@progbits
	.globl count_tick_entry
	.type count_tick_entry,@function
count_tick_entry:
	push rbp
	mov rbp, rsp
	mov eax, 1
	lock
	xadd dword ptr [rip + script_threads_int_4840b0], eax
	add eax, -5
	cmp eax, -6
	setb al
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size count_tick_entry, . - count_tick_entry
.endif

// Stores one value used by the routine scheduler.
.ifndef FROM_C_set_main_routine_marker
	.section .text.set_main_routine_marker,"ax",@progbits
	.globl set_main_routine_marker
	.type set_main_routine_marker,@function
set_main_routine_marker:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + script_threads_long_4840b8], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_main_routine_marker, . - set_main_routine_marker
.endif

// Sets a stop flag only when a routine is running.
.ifndef FROM_C_request_routine_stop
	.section .text.request_routine_stop,"ax",@progbits
	.globl request_routine_stop
	.type request_routine_stop,@function
request_routine_stop:
	mov rax, qword ptr [rip + script_threads_long_4840c0]
	test rax, rax
	.byte 0x74,0x09
	.size request_routine_stop, . - request_routine_stop
.endif

// Sets the flag byte on the running routine.
.ifndef FROM_C_set_routine_stop_flag
	.section .text.set_routine_stop_flag,"ax",@progbits
	.globl set_routine_stop_flag
	.type set_routine_stop_flag,@function
set_routine_stop_flag:
	push rbp
	mov rbp, rsp
	mov byte ptr [rax + 15], 1
	pop rbp
	.globl inside_118d65
inside_118d65:
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_routine_stop_flag, . - set_routine_stop_flag
.endif

// Returns one scheduler flag byte.
.ifndef FROM_C_get_routine_status_flag
	.section .text.get_routine_status_flag,"ax",@progbits
	.globl get_routine_status_flag
	.type get_routine_status_flag,@function
get_routine_status_flag:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + script_threads_byte_4840c8]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_routine_status_flag, . - get_routine_status_flag
.endif

// Tells whether the entry counter is within a few calls after a mark.
.ifndef FROM_C_is_in_tick_window
	.section .text.is_in_tick_window,"ax",@progbits
	.globl is_in_tick_window
	.type is_in_tick_window,@function
is_in_tick_window:
	push rbp
	mov rbp, rsp
	mov ecx, dword ptr [rip + script_threads_int_4840b0]
	mov edx, dword ptr [rip + script_threads_int_4840cc]
	xor eax, eax
	cmp qword ptr [rip + script_threads_long_4840b8], 0
	je .L118dab
	cmp edx, 6
	jb .L118dab
	sub ecx, edx
	jb .L118dab
	cmp ecx, 6
	setb al
.L118dab:
	pop rbp
	ret
	nop dword ptr [rax]
	.size is_in_tick_window, . - is_in_tick_window
.endif

// Tries to claim the tick until a time limit passes.
.ifndef FROM_C_wait_for_tick_claim
	.section .text.wait_for_tick_claim,"ax",@progbits
	.globl wait_for_tick_claim
	.type wait_for_tick_claim,@function
wait_for_tick_claim:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rcx
	mov qword ptr [rbp - 48], rdx
	mov r12d, esi
	mov r13, rdi
	call rdi
	mov r14d, eax
	mov bl, 1
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118de0:
	mov al, 1
	xchg byte ptr [rip + script_threads_byte_484088], al
	test al, 1
	je .L118dfb
	call r13
	sub eax, r14d
	cmp eax, r12d
	jae .L118e20
	pause
	jmp .L118de0
.L118dfb:
	mov rdi, r15
	call qword ptr [rbp - 48]
	movzx eax, byte ptr [rip + script_threads_byte_484088]
	test al, 1
	je .L118e22
	mov qword ptr [rip + script_threads_long_4840d8], 0
	mov byte ptr [rip + script_threads_byte_484088], 0
	jmp .L118e22
.L118e20:
	xor ebx, ebx
.L118e22:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size wait_for_tick_claim, . - wait_for_tick_claim
.endif

// Returns the flag set by the tick queue for this frame.
.ifndef FROM_C_get_new_frame_flag
	.section .text.get_new_frame_flag,"ax",@progbits
	.globl get_new_frame_flag
	.type get_new_frame_flag,@function
get_new_frame_flag:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + script_threads_byte_4840d0]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_new_frame_flag, . - get_new_frame_flag
.endif

// Tells whether the tick is currently claimed.
.ifndef FROM_C_is_tick_claimed
	.section .text.is_tick_claimed,"ax",@progbits
	.globl is_tick_claimed
	.type is_tick_claimed,@function
is_tick_claimed:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + script_threads_byte_484088]
	and al, 1
	pop rbp
	ret
	nop
	.size is_tick_claimed, . - is_tick_claimed
.endif

// Forwards to another routine with its two arguments swapped.
.ifndef FROM_C_forward_tick_swapped_args
	.section .text.forward_tick_swapped_args,"ax",@progbits
	.globl forward_tick_swapped_args
	.type forward_tick_swapped_args,@function
forward_tick_swapped_args:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call run_guarded_script_tick
	mov rdi, rbx
	mov rsi, r14
	pop rbx
	pop r14
	pop rbp
	jmp call_routine_with_context
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size forward_tick_swapped_args, . - forward_tick_swapped_args
.endif

// Stores the millisecond clock function.
.ifndef FROM_C_set_clock_function
	.section .text.set_clock_function,"ax",@progbits
	.globl set_clock_function
	.type set_clock_function,@function
set_clock_function:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + script_threads_long_4840e0], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_clock_function, . - set_clock_function
.endif

// Stores a callback and its argument.
.ifndef FROM_C_set_tick_hook_callback
	.section .text.set_tick_hook_callback,"ax",@progbits
	.globl set_tick_hook_callback
	.type set_tick_hook_callback,@function
set_tick_hook_callback:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + script_threads_long_484090], rdi
	test rdi, rdi
	cmove rsi, rdi
	mov qword ptr [rip + script_threads_long_484098], rsi
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size set_tick_hook_callback, . - set_tick_hook_callback
.endif

// Stores the function that tells whether a new frame began.
.ifndef FROM_C_set_frame_check_function
	.section .text.set_frame_check_function,"ax",@progbits
	.globl set_frame_check_function
	.type set_frame_check_function,@function
set_frame_check_function:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + script_threads_long_4840e8], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_frame_check_function, . - set_frame_check_function
.endif

// Stores a second callback and argument pair.
.ifndef FROM_C_set_routine_context_callback
	.section .text.set_routine_context_callback,"ax",@progbits
	.globl set_routine_context_callback
	.type set_routine_context_callback,@function
set_routine_context_callback:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	cmove rdi, rsi
	mov qword ptr [rip + script_threads_long_4840a0], rdi
	mov qword ptr [rip + script_threads_long_4840a8], rsi
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size set_routine_context_callback, . - set_routine_context_callback
.endif

// Stores the function called after each processed tick.
.ifndef FROM_C_set_after_tick_function
	.section .text.set_after_tick_function,"ax",@progbits
	.globl set_after_tick_function
	.type set_after_tick_function,@function
set_after_tick_function:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + script_threads_long_4840f0], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_after_tick_function, . - set_after_tick_function
.endif

// Returns the context of the tick in progress.
.ifndef FROM_C_get_current_tick_context
	.section .text.get_current_tick_context,"ax",@progbits
	.globl get_current_tick_context
	.type get_current_tick_context,@function
get_current_tick_context:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + script_threads_long_4840d8]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_current_tick_context, . - get_current_tick_context
.endif

// Returns milliseconds from the clock function or estimated from frames.
.ifndef FROM_C_get_elapsed_milliseconds
	.section .text.get_elapsed_milliseconds,"ax",@progbits
	.globl get_elapsed_milliseconds
	.type get_elapsed_milliseconds,@function
get_elapsed_milliseconds:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + script_threads_long_4840e0]
	test rax, rax
	je .L118f23
	pop rbp
	jmp rax
.L118f23:
	imul rax, qword ptr [rip + script_threads_long_484080], 1000
	movabs rcx, -8608480567731124087
	mul rcx
	mov rax, rdx
	shr rax, 5
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_elapsed_milliseconds, . - get_elapsed_milliseconds
.endif

// Returns the counted frames.
.ifndef FROM_C_get_frame_count
	.section .text.get_frame_count,"ax",@progbits
	.globl get_frame_count
	.type get_frame_count,@function
get_frame_count:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + script_threads_long_484080]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_frame_count, . - get_frame_count
.endif

// Copies the tick counters to the caller.
.ifndef FROM_C_get_tick_statistics
	.section .text.get_tick_statistics,"ax",@progbits
	.globl get_tick_statistics
	.type get_tick_statistics,@function
get_tick_statistics:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movups xmm0, xmmword ptr [rip + script_threads_block_484070]
	movups xmmword ptr [rdi + 32], xmm0
	movups xmm0, xmmword ptr [rip + script_threads_block_484060]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + script_threads_block_484050]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size get_tick_statistics, . - get_tick_statistics
.endif

// Stores one function pointer used by routines.
.ifndef FROM_C_set_routine_start_function
	.section .text.set_routine_start_function,"ax",@progbits
	.globl set_routine_start_function
	.type set_routine_start_function,@function
set_routine_start_function:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + script_threads_long_4840f8], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_routine_start_function, . - set_routine_start_function
.endif

// Takes a free routine slot with its own stack for a function.
.ifndef FROM_C_create_script_routine
	.section .text.create_script_routine,"ax",@progbits
	.globl create_script_routine
	.type create_script_routine,@function
create_script_routine:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test rdi, rdi
	je .L11901b
	mov eax, dword ptr [rip + script_threads_int_484108]
	dec eax
	mov bl, 1
	cmp eax, 1
	ja .L119022
	mov eax, 1
	lea r14, [rip + script_threads_data_484130]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118fe0:
	mov ecx, dword ptr [r14]
	dec ecx
	cmp ecx, 1
	ja .L11902b
	cmp rax, 31
	je .L1190e1
	mov ecx, dword ptr [r14 + 40]
	dec ecx
	add rax, 2
	add r14, 80
	cmp ecx, 2
	jb .L118fe0
	lea rcx, [rax - 2]
	cmp rcx, 31
	setb bl
	dec rax
	add r14, -40
	jmp .L11902b
.L11901b:
	xor ebx, ebx
	jmp .L1190e6
.L119022:
	lea r14, [rip + script_threads_int_484108]
	xor eax, eax
.L11902b:
	mov rcx, qword ptr [rip + script_threads_long_4840f8]
	test rcx, rcx
	je .L1190dd
	lea r15, [rax + 4*rax]
	lea r12, [rip + script_threads_data_484100]
	mov rax, qword ptr [r12 + 8*r15 + 32]
	test rax, rax
	jne .L119082
	mov qword ptr [rbp - 56], rdi
	mov dword ptr [rbp - 44], esi
	lea r13, [r12 + 8*r15]
	add r13, 32
	mov edi, 524288
	call rcx
	mov qword ptr [r13], rax
	xor ecx, ecx
	cmp qword ptr [rip + script_threads_long_4840f8], 0
	je .L1190e4
	test rax, rax
	mov esi, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 56]
	je .L1190e4
.L119082:
	lea rcx, [r12 + 8*r15]
	add rax, 524288
	and rax, -16
	mov qword ptr [rax - 8], 0
	lea rdx, [rip + run_routine_entry]
	mov qword ptr [rax - 16], rdx
	xorps xmm0, xmm0
	movaps xmmword ptr [rax - 32], xmm0
	movaps xmmword ptr [rax - 48], xmm0
	movaps xmmword ptr [rax - 64], xmm0
	add rax, -64
	mov qword ptr [rcx], rdi
	mov dword ptr [r14], 1
	mov word ptr [rcx + 12], 0
	mov byte ptr [rcx + 14], 0
	mov byte ptr [rcx + 15], sil
	mov dword ptr [rcx + 16], 0
	mov qword ptr [rcx + 24], rax
	mov cl, 1
	jmp .L1190e4
.L1190dd:
	xor ecx, ecx
	jmp .L1190e4
.L1190e1:
	setb bl
.L1190e4:
	and bl, cl
.L1190e6:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size create_script_routine, . - create_script_routine
.endif

// Tells whether any routine slot is in use.
.ifndef FROM_C_has_active_routines
	.section .text.has_active_routines,"ax",@progbits
	.globl has_active_routines
	.type has_active_routines,@function
has_active_routines:
	push rbp
	mov rbp, rsp
	mov ecx, 8
	lea rax, [rip + script_threads_data_484100]
.L119110:
	mov edx, dword ptr [rcx + rax]
	dec edx
	cmp edx, 2
	jb .L11912a
	lea rsi, [rcx + 40]
	cmp rcx, 1248
	mov rcx, rsi
	jne .L119110
.L11912a:
	cmp edx, 2
	setb al
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size has_active_routines, . - has_active_routines
.endif

// Tells whether a routine is currently running.
.ifndef FROM_C_is_inside_script_routine
	.section .text.is_inside_script_routine,"ax",@progbits
	.globl is_inside_script_routine
	.type is_inside_script_routine,@function
is_inside_script_routine:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + script_threads_long_4840c0], 0
	setne al
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_inside_script_routine, . - is_inside_script_routine
.endif

// Suspends the running routine for a time and resumes it later.
.ifndef FROM_C_wait_in_script_routine
	.section .text.wait_in_script_routine,"ax",@progbits
	.globl wait_in_script_routine
	.type wait_in_script_routine,@function
wait_in_script_routine:
	cmp qword ptr [rip + script_threads_long_4840c0], 0
	je .L119183
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	call is_native_call_running
	test al, al
	je .L119186
	xor eax, eax
	jmp .L1192c0
.L119183:
	xor eax, eax
	ret
.L119186:
	mov rax, qword ptr [rip + script_threads_long_4840e0]
	test rax, rax
	je .L119196
	call rax
	jmp .L1191b5
.L119196:
	imul rax, qword ptr [rip + script_threads_long_484080], 1000
	movabs rcx, -8608480567731124087
	mul rcx
	mov rax, rdx
	shr rax, 5
.L1191b5:
	add eax, ebx
	mov rcx, qword ptr [rip + script_threads_long_4840c0]
	mov dword ptr [rcx + 16], eax
	mov byte ptr [rcx + 12], 1
	cmp dword ptr [rip + long_203d40], 0
	je .L1191e9
	mov r14, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor ebx, ebx
	cmp r14, rax
	jne .L1191eb
	mov ebx, dword ptr [rip + long_203d40]
	jmp .L1191eb
.L1191e9:
	xor ebx, ebx
.L1191eb:
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .L11922e
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L11922e
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.L11922e:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], 0
	mov rdi, qword ptr [rip + script_threads_long_4840c0]
	add rdi, 24
	mov rsi, qword ptr [rip + script_threads_long_484600]
	call store_stack_frame_pointer
	call get_thread_block_pointer
	mov rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp qword ptr [rip + long_203d68], rcx
	jne .L1192a0
	movzx eax, byte ptr [rip + long_203d40]
	test eax, eax
	je .L1192a0
	mov rsi, rdx
	sub rsi, qword ptr [rip + long_2a3250]
	dec eax
	lea rdi, [rip + data_2a3260]
	add qword ptr [rdi + 8*rax], rsi
	add qword ptr [rip + long_2056c8], rsi
.L1192a0:
	mov qword ptr [rip + long_2a3250], rdx
	mov qword ptr [rip + long_203d68], rcx
	mov dword ptr [rip + long_203d40], ebx
	mov al, 1
	test ebx, ebx
	je .L1192c0
	mov dword ptr [rip + data_203d44], ebx
.L1192c0:
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size wait_in_script_routine, . - wait_in_script_routine
.endif

// Marks the routine and yields so it can finish.
.ifndef FROM_C_end_script_routine_wait
	.section .text.end_script_routine_wait,"ax",@progbits
	.globl end_script_routine_wait
	.type end_script_routine_wait,@function
end_script_routine_wait:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + script_threads_long_4840c0], 0
	je .L1192e7
	call is_native_call_running
	test al, al
	je .L1192eb
.L1192e7:
	xor eax, eax
	pop rbp
	ret
.L1192eb:
	mov rax, qword ptr [rip + script_threads_long_4840c0]
	mov byte ptr [rax + 14], 1
	xor edi, edi
	pop rbp
	jmp wait_in_script_routine
	.byte 0x66,0x90
	.size end_script_routine_wait, . - end_script_routine_wait
.endif

// Yields the running routine for one frame.
.ifndef FROM_C_yield_script_routine_frame
	.section .text.yield_script_routine_frame,"ax",@progbits
	.globl yield_script_routine_frame
	.type yield_script_routine_frame,@function
yield_script_routine_frame:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + script_threads_long_4840c0]
	test rbx, rbx
	je .L119323
	mov byte ptr [rbx + 13], 1
	xor edi, edi
	call wait_in_script_routine
	mov byte ptr [rbx + 13], 0
	jmp .L119325
.L119323:
	xor eax, eax
.L119325:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size yield_script_routine_frame, . - yield_script_routine_frame
.endif

// Returns the slot number of the running routine or minus one.
.ifndef FROM_C_get_current_routine_index
	.section .text.get_current_routine_index,"ax",@progbits
	.globl get_current_routine_index
	.type get_current_routine_index,@function
get_current_routine_index:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + script_threads_long_4840c0]
	test rax, rax
	je .L119356
	lea rcx, [rip + script_threads_data_484100]
	sub rax, rcx
	shr rax, 3
	imul eax, eax, 3435973837
	pop rbp
	ret
.L119356:
	mov eax, 4294967295
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_current_routine_index, . - get_current_routine_index
.endif

// Tells whether a routine slot is active with its yield mark set.
.ifndef FROM_C_is_routine_in_marked_yield
	.section .text.is_routine_in_marked_yield,"ax",@progbits
	.globl is_routine_in_marked_yield
	.type is_routine_in_marked_yield,@function
is_routine_in_marked_yield:
	push rbp
	mov rbp, rsp
	cmp edi, 31
	ja .L11938b
	mov eax, edi
	lea rax, [rax + 4*rax]
	lea rcx, [rip + script_threads_data_484100]
	mov edx, dword ptr [rcx + 8*rax + 8]
	dec edx
	cmp edx, 1
	ja .L11938b
	cmp byte ptr [rcx + 8*rax + 13], 0
	setne al
	pop rbp
	ret
.L11938b:
	xor eax, eax
	pop rbp
	ret
	nop
	.size is_routine_in_marked_yield, . - is_routine_in_marked_yield
.endif

// Clears the tick queue and all routine slots.
.ifndef FROM_C_reset_script_routines
	.section .text.reset_script_routines,"ax",@progbits
	.globl reset_script_routines
	.type reset_script_routines,@function
reset_script_routines:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + script_threads_data_483a40]
	mov edx, 1552
	xor esi, esi
	call memset
	xorps xmm0, xmm0
	movups xmmword ptr [rip + script_threads_block_484050], xmm0
	movups xmmword ptr [rip + script_threads_block_484060], xmm0
	movups xmmword ptr [rip + script_threads_block_484070], xmm0
	mov qword ptr [rip + script_threads_long_484080], 0
	mov byte ptr [rip + script_threads_byte_484088], 0
	mov qword ptr [rip + script_threads_long_4840e0], 0
	mov qword ptr [rip + script_threads_long_4840e8], 0
	mov qword ptr [rip + script_threads_long_484090], 0
	mov qword ptr [rip + script_threads_long_484098], 0
	mov qword ptr [rip + script_threads_long_4840a0], 0
	mov qword ptr [rip + script_threads_long_4840f0], 0
	mov qword ptr [rip + script_threads_long_4840a8], 0
	mov dword ptr [rip + script_threads_int_4840b0], 0
	mov byte ptr [rip + script_threads_byte_4840c8], 0
	mov byte ptr [rip + script_threads_byte_4840d0], 0
	mov qword ptr [rip + script_threads_long_4840b8], 0
	mov dword ptr [rip + script_threads_int_4840cc], 0
	mov dword ptr [rip + script_threads_int_484608], 0
	mov qword ptr [rip + script_threads_long_4840d8], 0
	movaps xmmword ptr [rip + script_threads_data_484100], xmm0
	movaps xmmword ptr [rip + script_threads_block_484110], xmm0
	mov qword ptr [rip + script_threads_long_484120], 0
	movups xmmword ptr [rip + script_threads_block_484128], xmm0
	movups xmmword ptr [rip + script_threads_block_484138], xmm0
	mov qword ptr [rip + script_threads_long_484148], 0
	movaps xmmword ptr [rip + script_threads_block_484150], xmm0
	movaps xmmword ptr [rip + script_threads_block_484160], xmm0
	mov qword ptr [rip + script_threads_long_484170], 0
	movups xmmword ptr [rip + script_threads_block_484178], xmm0
	movups xmmword ptr [rip + script_threads_block_484188], xmm0
	mov qword ptr [rip + script_threads_long_484198], 0
	movaps xmmword ptr [rip + script_threads_block_4841a0], xmm0
	movaps xmmword ptr [rip + script_threads_block_4841b0], xmm0
	mov qword ptr [rip + script_threads_long_4841c0], 0
	movups xmmword ptr [rip + script_threads_block_4841d8], xmm0
	movups xmmword ptr [rip + script_threads_block_4841c8], xmm0
	mov qword ptr [rip + script_threads_long_4841e8], 0
	movaps xmmword ptr [rip + script_threads_block_484200], xmm0
	movaps xmmword ptr [rip + script_threads_block_4841f0], xmm0
	mov qword ptr [rip + script_threads_long_484210], 0
	movups xmmword ptr [rip + script_threads_block_484228], xmm0
	movups xmmword ptr [rip + script_threads_block_484218], xmm0
	mov qword ptr [rip + script_threads_long_484238], 0
	movaps xmmword ptr [rip + script_threads_block_484250], xmm0
	movaps xmmword ptr [rip + script_threads_block_484240], xmm0
	mov qword ptr [rip + script_threads_long_484260], 0
	movups xmmword ptr [rip + script_threads_block_484278], xmm0
	movups xmmword ptr [rip + script_threads_block_484268], xmm0
	mov qword ptr [rip + script_threads_long_484288], 0
	movaps xmmword ptr [rip + script_threads_block_4842a0], xmm0
	movaps xmmword ptr [rip + script_threads_block_484290], xmm0
	mov qword ptr [rip + script_threads_long_4842b0], 0
	movups xmmword ptr [rip + script_threads_block_4842b8], xmm0
	movups xmmword ptr [rip + script_threads_block_4842c8], xmm0
	mov qword ptr [rip + script_threads_long_4842d8], 0
	movaps xmmword ptr [rip + script_threads_block_4842f0], xmm0
	movaps xmmword ptr [rip + script_threads_block_4842e0], xmm0
	mov qword ptr [rip + script_threads_long_484300], 0
	movups xmmword ptr [rip + script_threads_block_484318], xmm0
	movups xmmword ptr [rip + script_threads_block_484308], xmm0
	mov qword ptr [rip + script_threads_long_484328], 0
	movaps xmmword ptr [rip + script_threads_block_484340], xmm0
	movaps xmmword ptr [rip + script_threads_block_484330], xmm0
	mov qword ptr [rip + script_threads_long_484350], 0
	movups xmmword ptr [rip + script_threads_block_484368], xmm0
	movups xmmword ptr [rip + script_threads_block_484358], xmm0
	mov qword ptr [rip + script_threads_long_484378], 0
	movaps xmmword ptr [rip + script_threads_block_484390], xmm0
	movaps xmmword ptr [rip + script_threads_block_484380], xmm0
	mov qword ptr [rip + script_threads_long_4843a0], 0
	movups xmmword ptr [rip + script_threads_block_4843b8], xmm0
	movups xmmword ptr [rip + script_threads_block_4843a8], xmm0
	mov qword ptr [rip + script_threads_long_4843c8], 0
	movaps xmmword ptr [rip + script_threads_block_4843e0], xmm0
	movaps xmmword ptr [rip + script_threads_block_4843d0], xmm0
	mov qword ptr [rip + script_threads_long_4843f0], 0
	movups xmmword ptr [rip + script_threads_block_484408], xmm0
	movups xmmword ptr [rip + script_threads_block_4843f8], xmm0
	mov qword ptr [rip + script_threads_long_484418], 0
	movaps xmmword ptr [rip + script_threads_block_484430], xmm0
	movaps xmmword ptr [rip + script_threads_block_484420], xmm0
	mov qword ptr [rip + script_threads_long_484440], 0
	movups xmmword ptr [rip + script_threads_block_484458], xmm0
	movups xmmword ptr [rip + script_threads_block_484448], xmm0
	mov qword ptr [rip + script_threads_long_484468], 0
	movaps xmmword ptr [rip + script_threads_block_484480], xmm0
	movaps xmmword ptr [rip + script_threads_block_484470], xmm0
	mov qword ptr [rip + script_threads_long_484490], 0
	movups xmmword ptr [rip + script_threads_block_4844a8], xmm0
	movups xmmword ptr [rip + script_threads_block_484498], xmm0
	mov qword ptr [rip + script_threads_long_4844b8], 0
	movaps xmmword ptr [rip + script_threads_block_4844d0], xmm0
	movaps xmmword ptr [rip + script_threads_block_4844c0], xmm0
	mov qword ptr [rip + script_threads_long_4844e0], 0
	movups xmmword ptr [rip + script_threads_block_4844f8], xmm0
	movups xmmword ptr [rip + script_threads_block_4844e8], xmm0
	mov qword ptr [rip + script_threads_long_484508], 0
	movaps xmmword ptr [rip + script_threads_block_484520], xmm0
	movaps xmmword ptr [rip + script_threads_block_484510], xmm0
	mov qword ptr [rip + script_threads_long_484530], 0
	movups xmmword ptr [rip + script_threads_block_484548], xmm0
	movups xmmword ptr [rip + script_threads_block_484538], xmm0
	mov qword ptr [rip + script_threads_long_484558], 0
	movaps xmmword ptr [rip + script_threads_block_484570], xmm0
	movaps xmmword ptr [rip + script_threads_block_484560], xmm0
	mov qword ptr [rip + script_threads_long_484580], 0
	movups xmmword ptr [rip + script_threads_block_484598], xmm0
	movups xmmword ptr [rip + script_threads_block_484588], xmm0
	mov qword ptr [rip + script_threads_long_4845a8], 0
	movaps xmmword ptr [rip + script_threads_block_4845c0], xmm0
	movaps xmmword ptr [rip + script_threads_block_4845b0], xmm0
	mov qword ptr [rip + script_threads_long_4845d0], 0
	movups xmmword ptr [rip + script_threads_block_4845e8], xmm0
	movups xmmword ptr [rip + script_threads_block_4845d8], xmm0
	mov qword ptr [rip + script_threads_long_4845f8], 0
	mov qword ptr [rip + script_threads_long_4840f8], 0
	mov qword ptr [rip + script_threads_long_4840c0], 0
	mov qword ptr [rip + script_threads_long_484600], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_script_routines, . - reset_script_routines
.endif

// Entry of a routine: runs its function, marks it finished and switches back.
.ifndef FROM_C_run_routine_entry
	.section .text.run_routine_entry,"ax",@progbits
	.globl run_routine_entry
	.type run_routine_entry,@function
run_routine_entry:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + script_threads_long_4840c0]
	call qword ptr [rax]
	mov rdi, qword ptr [rip + script_threads_long_4840c0]
	mov dword ptr [rdi + 8], 3
	add rdi, 24
	mov rsi, qword ptr [rip + script_threads_long_484600]
	call store_stack_frame_pointer
	ud2
	int3
	int3
	int3
	.size run_routine_entry, . - run_routine_entry
.endif
