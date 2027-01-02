// The exact code of modhost/hooks.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Stores the addresses used by the hooked frame call and clears its counters.
.ifndef FROM_C_set_frame_present_hooks
	.section .text.set_frame_present_hooks,"ax",@progbits
	.globl set_frame_present_hooks
	.type set_frame_present_hooks,@function
set_frame_present_hooks:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmmword ptr [rip + hooks_block_20c930], xmm1
	movups xmmword ptr [rip + hooks_block_20c920], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rip + hooks_block_20c940], xmm0
	movups xmmword ptr [rip + hooks_block_20c950], xmm0
	movups xmmword ptr [rip + hooks_block_20c960], xmm0
	mov qword ptr [rip + hooks_long_20c970], 0
	mov dword ptr [rip + int_20c978], 0
	mov dword ptr [rip + int_20c97c], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_frame_present_hooks, . - set_frame_present_hooks
.endif

// Copies the counters of the hooked call into the caller's record.
.ifndef FROM_C_get_present_hook_counters
	.section .text.get_present_hook_counters,"ax",@progbits
	.globl get_present_hook_counters
	.type get_present_hook_counters,@function
get_present_hook_counters:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rcx, qword ptr [rip + hooks_long_20c970]
	mov qword ptr [rdi + 48], rcx
	movups xmm0, xmmword ptr [rip + hooks_block_20c960]
	movups xmmword ptr [rdi + 32], xmm0
	movups xmm0, xmmword ptr [rip + hooks_block_20c950]
	movups xmmword ptr [rdi + 16], xmm0
	movups xmm0, xmmword ptr [rip + hooks_block_20c940]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_present_hook_counters, . - get_present_hook_counters
.endif

// Swaps one entry of an object's method table for the host's own routine.
.ifndef FROM_C_install_present_vtable_hook
	.section .text.install_present_vtable_hook,"ax",@progbits
	.globl install_present_vtable_hook
	.type install_present_vtable_hook,@function
install_present_vtable_hook:
	xor eax, eax
	test rdi, rdi
	je .Lb00d
	mov rcx, qword ptr [rip + hooks_block_20c920]
	test rcx, rcx
	je .Lb00d
	cmp qword ptr [rip + hooks_data_20c928], 0
	je .Lb00d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov esi, 1
	call rcx
	mov rsi, rax
	lea rcx, [rax - 65536]
	shr rcx, 16
	xor eax, eax
	cmp rcx, 2147483646
	ja .Lb003
	mov ecx, esi
	and ecx, 7
	jne .Lb003
	lea rdi, [rbp - 32]
	mov edx, 8
	mov r14, rsi
	call memcpy_import
	mov rbx, qword ptr [rbp - 32]
	lea rax, [rip + wait_and_record_present_call]
	mov qword ptr [rbp - 40], rax
	mov al, 1
	lea r15, [rip + aTComTypography]
	cmp rbx, r15
	jne .Lb00e
.Lb003:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
.Lb00d:
	ret
.Lb00e:
	movabs rcx, 140737488289792
	lea rdx, [rbx - 65536]
	xor eax, eax
	cmp rdx, rcx
	jae .Lb003
	mov ecx, ebx
	and ecx, 7
	jne .Lb003
	lea rsi, [rbx + 104]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 32]
	cmp rax, qword ptr [rip + hooks_data_20c928]
	jne .Lb080
	add rbx, -32
	lea rdi, [rip + aPWwwMicrosof]
	mov edx, 1080
	mov rsi, rbx
	call memcpy_import
	lea rdi, [rip + hooks_data_20ce08]
	lea rsi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	xchg qword ptr [r14], r15
	mov al, 1
	jmp .Lb003
.Lb080:
	xor eax, eax
	jmp .Lb003
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size install_present_vtable_hook, . - install_present_vtable_hook
.endif

// Waits with a time limit around a 16-argument call and records it in the ring.
.ifndef FROM_C_wait_and_record_present_call
	.section .text.wait_and_record_present_call,"ax",@progbits
	.globl wait_and_record_present_call
	.type wait_and_record_present_call,@function
wait_and_record_present_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14d, r8d
	mov qword ptr [rbp - 56], rcx
	mov rbx, rdx
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 72], rdi
	xor r12d, r12d
	cmp rdx, 16
	jne .Lb166
	mov rax, qword ptr [rip + hooks_block_20c930]
	test rax, rax
	je .Lb166
	cmp qword ptr [rip + hooks_data_20c938], 0
	je .Lb166
	mov rsi, qword ptr [rax]
	mov rax, qword ptr [rip + hooks_data_20c938]
	mov rax, qword ptr [rax]
	cmp rax, rsi
	jae .Lb166
	xor r12d, r12d
	jmp .Lb112
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb100:
	inc r12d
	mov rax, qword ptr [rip + hooks_data_20c938]
	mov rax, qword ptr [rax]
	cmp rax, rsi
	jae .Lb166
.Lb112:
	cmp r12d, 500
	je .Lb159
	rdtsc
	mov rcx, rdx
	shl rcx, 32
	or rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, rcx
	cmp rdx, 1499999
	ja .Lb100
	.byte 0x0f,0x1f,0x40,0x00
.Lb140:
	pause
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, rcx
	cmp rdx, 1500000
	jb .Lb140
	jmp .Lb100
.Lb159:
	lock
	inc dword ptr [rip + hooks_data_20c958]
	mov r12d, 500
.Lb166:
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 80]
	mov rdx, rbx
	mov rcx, qword ptr [rbp - 56]
	mov r8d, r14d
	call handle_present_call
	mov r15, rax
	cmp rbx, 16
	jne .Lb257
	cmp r14d, 4096
	jl .Lb257
	mov eax, r14d
	cmp r15, rax
	mov dword ptr [rbp - 60], r14d
	jne .Lb1ea
	mov rax, qword ptr [rbp - 56]
	lea rbx, [rax + 8]
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rcx, -268435456
	mov rax, qword ptr [rbp - 48]
	and rax, rcx
	cmp rax, 1342177280
	jne .Lb269
	mov r14d, 1
	lock
	xadd dword ptr [rip + int_20c97c], r14d
	mov r13d, r15d
	jmp .Lb20d
.Lb1ea:
	mov r13, r15
.Lb1ed:
	mov r14d, 1
	lock
	xadd dword ptr [rip + int_20c97c], r14d
	cmp r13, 17
	jl .Lb224
	mov rax, qword ptr [rbp - 56]
	lea rbx, [rax + 8]
	mov r15, r13
.Lb20d:
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	jmp .Lb229
.Lb224:
	xor eax, eax
	mov r15, r13
.Lb229:
	and r14d, 31
	shl r14d, 5
	lea rcx, [rip + aOrporationWwwM]
	mov edx, dword ptr [rbp - 60]
	mov dword ptr [r14 + rcx], edx
	mov dword ptr [r14 + rcx + 4], r13d
	mov dword ptr [r14 + rcx + 8], r12d
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [r14 + rcx + 16], rdx
	mov qword ptr [r14 + rcx + 24], rax
.Lb257:
	mov rax, r15
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb269:
	lock
	inc dword ptr [rip + hooks_block_20c950]
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb280:
	mov edx, 8
	lea rdi, [rbp - 48]
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov rcx, -268435456
	and rax, rcx
	cmp rax, 1342177280
	je .Lb321
	rdtsc
	mov rcx, rdx
	shl rcx, 32
	or rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, rcx
	cmp rdx, 1499999
	ja .Lb2e7
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb2d0:
	pause
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, rcx
	cmp rdx, 1500000
	jb .Lb2d0
.Lb2e7:
	mov edx, 16
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 60]
	call handle_present_call
	mov r13, rax
	cmp r14d, 4
	ja .Lb316
	inc r14d
	cmp r13, r15
	je .Lb280
.Lb316:
	cmp r13, r15
	jne .Lb1ed
	jmp .Lb324
.Lb321:
	mov r13, r15
.Lb324:
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	mov rax, -268435456
	and rax, qword ptr [rbp - 48]
	cmp rax, 1342177280
	jne .Lb1ed
	lock
	inc dword ptr [rip + hooks_data_20c954]
	jmp .Lb1ed
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size wait_and_record_present_call, . - wait_and_record_present_call
.endif

// Hooked routine that calls the original, counts results and retries on errors.
.ifndef FROM_C_handle_present_call
	.section .text.handle_present_call,"ax",@progbits
	.globl handle_present_call
	.type handle_present_call,@function
handle_present_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r13d, r8d
	mov r12, rdx
	mov rax, qword ptr [rip + hooks_data_20c928]
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 88], rsi
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 72], rax
	call rax
	lock
	inc dword ptr [rip + hooks_block_20c940]
	cmp r12, 16
	jne .Lb3a4
	lock
	inc dword ptr [rip + hooks_data_20c944]
.Lb3a4:
	test r13d, r13d
	jle .Lb608
	movsxd rcx, r13d
	cmp rax, rcx
	je .Lb608
	test rax, rax
	jle .Lb3d1
	cmp rax, rcx
	jg .Lb3d1
	mov dword ptr [rbp - 44], 0
	mov ebx, eax
	jmp .Lb47a
.Lb3d1:
	test rax, rax
	sets dil
	movabs rcx, 9223372036854710272
	and rcx, rax
	mov edx, 2147614720
	cmp rcx, rdx
	sete cl
	mov esi, eax
	and esi, 4294901760
	cmp esi, edx
	jne .Lb608
	or dil, cl
	je .Lb608
	cmp ax, 35
	ja .Lb608
	movzx edx, ax
	movabs rcx, 34359824432
	bt rcx, rdx
	jae .Lb608
	lock
	inc dword ptr [rip + hooks_data_20c948]
	mov ecx, 1
	xchg dword ptr [rip + hooks_int_20d1b8], ecx
	xor ebx, ebx
	mov dl, 1
	mov dword ptr [rbp - 44], edx
	test ecx, ecx
	jne .Lb47a
	mov dword ptr [rip + hooks_data_20c95c], eax
	mov qword ptr [rip + hooks_data_20c968], r12
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rip + hooks_long_20c970], rcx
	mov dword ptr [rip + hooks_block_20c960], r13d
	mov dword ptr [rip + hooks_data_20c964], 0
	mov dword ptr [rip + hooks_int_20d1b8], 0
.Lb47a:
	mov qword ptr [rbp - 64], rax
	cmp ebx, r13d
	jae .Lb5e9
	xor r15d, r15d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lb490:
	mov r14d, r13d
	sub r14d, ebx
	cmp r14d, 16384
	mov eax, 16384
	cmovge r14d, eax
	movsxd rax, ebx
	lea rdx, [rax + r12]
	mov ecx, eax
	add rcx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 88]
	mov r8d, r14d
	call qword ptr [rbp - 72]
	test rax, rax
	jle .Lb4e0
	movsxd rcx, r14d
	cmp rax, rcx
	jg .Lb4e0
	add ebx, eax
	xor r15d, r15d
	jmp .Lb5d7
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb4e0:
	test rax, rax
	setns cl
	mov rdx, rax
	movabs rsi, 9223372036854710272
	and rdx, rsi
	mov esi, 2147614720
	cmp rdx, rsi
	setne dl
	test cl, dl
	jne .Lb5e9
	mov ecx, eax
	and ecx, 4294901760
	cmp ecx, 2147614720
	jne .Lb5e9
	cmp ax, 35
	ja .Lb5e9
	movzx ecx, ax
	movabs rdx, 34359824432
	bt rdx, rcx
	jae .Lb5e9
	test byte ptr [rbp - 44], 1
	jne .Lb590
	lock
	inc dword ptr [rip + hooks_data_20c948]
	mov ecx, 1
	xchg dword ptr [rip + hooks_int_20d1b8], ecx
	mov dl, 1
	mov dword ptr [rbp - 44], edx
	test ecx, ecx
	jne .Lb590
	mov dword ptr [rip + hooks_data_20c95c], eax
	mov qword ptr [rip + hooks_data_20c968], r12
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rip + hooks_long_20c970], rax
	mov dword ptr [rip + hooks_block_20c960], r13d
	mov dword ptr [rip + hooks_data_20c964], ebx
	mov dword ptr [rip + hooks_int_20d1b8], 0
	.byte 0x66,0x90
.Lb590:
	inc r15d
	rdtsc
	mov rcx, rdx
	shl rcx, 32
	or rcx, rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, rcx
	cmp rdx, 1499999
	ja .Lb5d7
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb5c0:
	pause
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, rcx
	cmp rdx, 1500000
	jb .Lb5c0
.Lb5d7:
	cmp ebx, r13d
	jge .Lb5e9
	cmp r15d, 400
	jl .Lb490
.Lb5e9:
	test byte ptr [rbp - 44], 1
	je .Lb5fb
	cmp ebx, r13d
	jne .Lb5fb
	lock
	inc dword ptr [rip + hooks_data_20c94c]
.Lb5fb:
	test ebx, ebx
	movsxd rcx, ebx
	mov rax, qword ptr [rbp - 64]
	cmovne rax, rcx
.Lb608:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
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
	.size handle_present_call, . - handle_present_call
.endif

// Stores the hook description and marks both draw buffers as empty.
.ifndef FROM_C_set_game_draw_hook_data
	.section .text.set_game_draw_hook_data,"ax",@progbits
	.globl set_game_draw_hook_data
	.type set_game_draw_hook_data,@function
set_game_draw_hook_data:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmmword ptr [rip + hooks_block_20ec00], xmm1
	movups xmmword ptr [rip + hooks_block_20ebf0], xmm0
	mov rax, qword ptr [rip + hooks_long_20ebe8]
	movabs rcx, -4294967296
	mov qword ptr [rax + 208000], rcx
	mov qword ptr [rax + 416012], rcx
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size set_game_draw_hook_data, . - set_game_draw_hook_data
.endif

// Asks whether the game's call was replaced by the host's routine.
.ifndef FROM_C_is_game_draw_call_hooked
	.section .text.is_game_draw_call_hooked,"ax",@progbits
	.globl is_game_draw_call_hooked
	.type is_game_draw_call_hooked,@function
is_game_draw_call_hooked:
	mov rdi, qword ptr [rip + hooks_block_20ebf0]
	test rdi, rdi
	je .Lc444
	push rbp
	mov rbp, rsp
	lea rsi, [rip + run_hooked_draw_call]
	call install_hook
	cmp eax, 2
	sete al
	pop rbp
	ret
.Lc444:
	xor eax, eax
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_game_draw_call_hooked, . - is_game_draw_call_hooked
.endif

// Calls the original and then repeats it for the host's own queued entries.
.ifndef FROM_C_run_hooked_draw_call
	.section .text.run_hooked_draw_call,"ax",@progbits
	.globl run_hooked_draw_call
	.type run_hooked_draw_call,@function
run_hooked_draw_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edx
	mov r14d, esi
	mov r15, rdi
	mov rax, qword ptr [rip + hooks_long_20ec10]
	test rax, rax
	jne .Lc485
	mov rdi, qword ptr [rip + hooks_block_20ebf0]
	call get_hook_original
	mov qword ptr [rip + hooks_long_20ec10], rax
.Lc485:
	mov rdi, r15
	mov esi, r14d
	mov edx, ebx
	call rax
	sub r15, qword ptr [rip + hooks_data_20ebf8]
	mov esi, dword ptr [rip + hooks_data_20ec08]
	lea rax, [rsi + rsi]
	cmp r15, rax
	jae .Lc539
	mov rcx, qword ptr [rip + hooks_long_20ebe8]
	mov rax, r15
	shr rax, 32
	je .Lc4c3
	mov rax, r15
	xor edx, edx
	div rsi
	jmp .Lc4ca
.Lc4c3:
	mov eax, r15d
	xor edx, edx
	div esi
.Lc4ca:
	imul rax, rax, 208012
	mov esi, dword ptr [rcx + rax + 208004]
	cmp esi, -1
	je .Lc539
	shl esi, 4
	lea esi, [rsi + 4*rsi]
	cmp rdx, rsi
	jne .Lc539
	cmp dword ptr [rcx + rax + 208000], 0
	jle .Lc539
	lea r15, [rcx + rax]
	lea r12, [rcx + rax]
	add r12, 208000
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc510:
	lea rdi, [4*r13]
	add rdi, r13
	shl rdi, 4
	add rdi, r15
	mov esi, r14d
	mov edx, ebx
	call qword ptr [rip + hooks_long_20ec10]
	inc r13
	movsxd rax, dword ptr [r12]
	cmp r13, rax
	jl .Lc510
.Lc539:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size run_hooked_draw_call, . - run_hooked_draw_call
.endif

// Unsure: marks the current draw buffer empty unless a flag says to keep it.
.ifndef FROM_C_close_draw_queue_if_idle
	.section .text.close_draw_queue_if_idle,"ax",@progbits
	.globl close_draw_queue_if_idle
	.type close_draw_queue_if_idle,@function
close_draw_queue_if_idle:
	cmp qword ptr [rip + hooks_block_20ebf0], 0
	.byte 0x74,0x36
	test dil, dil
	.byte 0x75,0x31
	.size close_draw_queue_if_idle, . - close_draw_queue_if_idle
.endif

// Marks the current half of the double draw buffer as empty.
.ifndef FROM_C_mark_draw_queue_empty
	.section .text.mark_draw_queue_empty,"ax",@progbits
	.globl mark_draw_queue_empty
	.type mark_draw_queue_empty,@function
mark_draw_queue_empty:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + hooks_block_20ec00]
	mov eax, dword ptr [rax]
	and eax, 1
	mov rcx, qword ptr [rip + hooks_long_20ebe8]
	imul rax, rax, 208012
	movabs rdx, -4294967296
	mov qword ptr [rcx + rax + 208000], rdx
	pop rbp
	.globl inside_c590
inside_c590:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size mark_draw_queue_empty, . - mark_draw_queue_empty
.endif

// Resets the count and flag of the current draw buffer half.
.ifndef FROM_C_begin_draw_queue
	.section .text.begin_draw_queue,"ax",@progbits
	.globl begin_draw_queue
	.type begin_draw_queue,@function
begin_draw_queue:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + hooks_long_20ebe8]
	mov rcx, qword ptr [rip + hooks_block_20ec00]
	mov ecx, dword ptr [rcx]
	and ecx, 1
	imul rcx, rcx, 208012
	mov dword ptr [rax + rcx + 208000], 0
	mov byte ptr [rax + rcx + 208008], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size begin_draw_queue, . - begin_draw_queue
.endif

// Notes the game's current item count so that the host's items can be appended.
.ifndef FROM_C_record_draw_queue_start
	.section .text.record_draw_queue_start,"ax",@progbits
	.globl record_draw_queue_start
	.type record_draw_queue_start,@function
record_draw_queue_start:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rip + hooks_block_20ec00]
	mov edx, dword ptr [rax]
	and edx, 1
	mov eax, dword ptr [rip + hooks_data_20ec08]
	imul eax, edx
	add rax, qword ptr [rip + hooks_data_20ebf8]
	mov ebx, dword ptr [rip + hooks_data_20ec0c]
	mov r14d, dword ptr [rbx + rax]
	test r14d, r14d
	je .Lc6b7
	mov rcx, qword ptr [rip + hooks_long_20ebe8]
	imul rdx, rdx, 208012
	dec r14d
	cmp byte ptr [rcx + rdx + 208008], 0
	je .Lc662
	movsxd rsi, dword ptr [rcx + rdx + 208000]
	cmp rsi, 2599
	jg .Lc6b7
	lea r8, [rcx + rdx]
	add rcx, rdx
	add rcx, 208000
	lea edx, [rsi + 1]
	mov dword ptr [rcx], edx
	lea rdi, [rsi + 4*rsi]
	shl rdi, 4
	add rdi, r8
	jmp .Lc68c
.Lc662:
	lea rsi, [rcx + rdx]
	add rsi, 208008
	mov byte ptr [rsi], 1
	mov esi, dword ptr [rcx + rdx + 208004]
	mov edi, 4294967295
	cmp rsi, rdi
	je .Lc6a9
	lea rdi, [rsi + 4*rsi]
	shl rdi, 4
	add rdi, rax
.Lc68c:
	add rbx, rax
	mov ecx, r14d
	lea rsi, [rcx + 4*rcx]
	shl rsi, 4
	add rsi, rax
	mov edx, 80
	call memcpy_import
	jmp .Lc6b4
.Lc6a9:
	lea rbx, [rcx + rdx]
	add rbx, 208004
.Lc6b4:
	mov dword ptr [rbx], r14d
.Lc6b7:
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size record_draw_queue_start, . - record_draw_queue_start
.endif

// Closes the current draw buffer half when it was started and not yet flagged.
.ifndef FROM_C_finish_draw_queue
	.section .text.finish_draw_queue,"ax",@progbits
	.globl finish_draw_queue
	.type finish_draw_queue,@function
finish_draw_queue:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + hooks_block_20ec00]
	mov eax, dword ptr [rax]
	and eax, 1
	mov rcx, qword ptr [rip + hooks_long_20ebe8]
	imul rdx, rax, 208012
	cmp byte ptr [rcx + rdx + 208008], 0
	je .Lc6ea
.Lc6e8:
	pop rbp
	ret
.Lc6ea:
	mov ecx, dword ptr [rcx + rdx + 208004]
	mov edx, 4294967295
	cmp rcx, rdx
	je .Lc6e8
	imul eax, dword ptr [rip + hooks_data_20ec08]
	lea rcx, [rcx + 4*rcx]
	shl rcx, 4
	add rcx, qword ptr [rip + hooks_data_20ebf8]
	lea rdi, [rax + rcx]
	add rdi, 12
	mov edx, 16
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	cmp qword ptr [rip + hooks_block_20ebf0], 0
	.byte 0x74,0x27
	.size finish_draw_queue, . - finish_draw_queue
.endif

// Returns the count of the current draw buffer half.
.ifndef FROM_C_get_draw_queue_count
	.section .text.get_draw_queue_count,"ax",@progbits
	.globl get_draw_queue_count
	.type get_draw_queue_count,@function
get_draw_queue_count:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + hooks_long_20ebe8]
	mov rcx, qword ptr [rip + hooks_block_20ec00]
	mov ecx, dword ptr [rcx]
	and ecx, 1
	imul rcx, rcx, 208012
	mov eax, dword ptr [rax + rcx + 208000]
	pop rbp
	ret
	.globl inside_c761
inside_c761:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_draw_queue_count, . - get_draw_queue_count
.endif

// Clears the hook description globals.
.ifndef FROM_C_clear_game_draw_hook_data
	.section .text.clear_game_draw_hook_data,"ax",@progbits
	.globl clear_game_draw_hook_data
	.type clear_game_draw_hook_data,@function
clear_game_draw_hook_data:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rip + hooks_block_20ec00], xmm0
	movups xmmword ptr [rip + hooks_block_20ebf0], xmm0
	mov rdi, qword ptr [rip + hooks_long_20ebe8]
	mov edx, 416024
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size clear_game_draw_hook_data, . - clear_game_draw_hook_data
.endif

// Allocates the double draw buffer and flags a failure.
.ifndef FROM_C_allocate_draw_queue
	.section .text.allocate_draw_queue,"ax",@progbits
	.globl allocate_draw_queue
	.type allocate_draw_queue,@function
allocate_draw_queue:
	push rbp
	mov rbp, rsp
	mov edi, 416024
	call malloc
	mov qword ptr [rip + hooks_long_20ebe8], rax
	test rax, rax
	je .Lc7ca
	mov edx, 416024
	mov rdi, rax
	xor esi, esi
	pop rbp
	jmp memset
.Lc7ca:
	mov byte ptr [rip + byte_2056c1], 1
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
	.size allocate_draw_queue, . - allocate_draw_queue
.endif

// Stores the function used to map memory pages.
.ifndef FROM_C_set_page_mapping_function
	.section .text.set_page_mapping_function,"ax",@progbits
	.globl set_page_mapping_function
	.type set_page_mapping_function,@function
set_page_mapping_function:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + hooks_long_2a6008], rdi
	mov dword ptr [rip + hooks_int_2a6010], 0
	pop rbp
	ret
	.size set_page_mapping_function, . - set_page_mapping_function
.endif

// Maps zero pages when a mod reads a part of the PC game that is absent.
.ifndef FROM_C_map_zero_page_for_missing_game
	.section .text.map_zero_page_for_missing_game,"ax",@progbits
	.globl map_zero_page_for_missing_game
	.type map_zero_page_for_missing_game,@function
map_zero_page_for_missing_game:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp qword ptr [rip + hooks_long_2a6008], 0
	je .L54df6
	mov rbx, rdi
	call get_game_image_base
	mov r14, rbx
	sub r14, rax
	call get_game_image_size
	cmp r14, rax
	jae .L54df6
	call get_game_image_base
	mov r14, rax
	call get_pc_image_descriptor
	mov ecx, dword ptr [rax + 20]
	test rcx, rcx
	je .L54e07
	mov rdx, rbx
	sub rdx, r14
	mov esi, dword ptr [rax + 24]
	mov edi, dword ptr [rax + 28]
	mov r8, rdx
	sub r8, rsi
	cmp r8, rdi
	jae .L54e0b
.L54df6:
	xor r14d, r14d
.L54df9:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L54e07:
	xor eax, eax
	jmp .L54e3c
.L54e0b:
	lea rsi, [rcx - 1]
	xor r8d, r8d
.L54e12:
	mov rdi, r8
	cmp rsi, r8
	je .L54e33
	mov r8d, dword ptr [rax + 8*rdi + 32]
	mov r9d, dword ptr [rax + 8*rdi + 36]
	mov r10, rdx
	sub r10, r8
	lea r8, [rdi + 1]
	cmp r10, r9
	jae .L54e12
.L54e33:
	inc rdi
	cmp rdi, rcx
	setb al
.L54e3c:
	xor r14d, r14d
	test al, al
	jne .L54df9
	mov eax, dword ptr [rip + hooks_int_2a6010]
	cmp eax, 64
	je .L54df9
	mov r15, rbx
	and r15, -16384
	inc eax
	mov dword ptr [rip + hooks_int_2a6010], eax
	xor r14d, r14d
	mov esi, 16384
	mov rdi, r15
	mov edx, 3
	mov ecx, 20498
	mov r8d, 4294967295
	xor r9d, r9d
	call qword ptr [rip + hooks_long_2a6008]
	cmp rax, r15
	jne .L54df9
	call get_game_image_base
	sub rbx, rax
	lea rdi, [rip + aTheModReadsLlx]
	mov rsi, rbx
	xor eax, eax
	call write_log_line_cc1cc
	mov r14b, 1
	jmp .L54df9
	.size map_zero_page_for_missing_game, . - map_zero_page_for_missing_game
.endif

// Tells whether an address is a game function start that needs a stand-in.
.ifndef FROM_C_is_game_address_needing_standin
	.section .text.is_game_address_needing_standin,"ax",@progbits
	.globl is_game_address_needing_standin
	.type is_game_address_needing_standin,@function
is_game_address_needing_standin:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rdi
	call find_module_by_address
	test rax, rax
	je .L54edf
	mov rdi, qword ptr [rax + 32]
	test rdi, rdi
	je .L54edf
	mov rsi, rbx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	jmp is_function_start_address
.L54edf:
	xor r14d, r14d
	lea rdx, [rbp - 40]
	mov rdi, rbx
	xor esi, esi
	call describe_code_address
	test al, al
	je .L54f18
	mov rdi, qword ptr [rbp - 40]
	lea rsi, [rip + aGoodloader]
	call strcmp
	test eax, eax
	je .L54f0d
	xor r14d, r14d
	jmp .L54f18
.L54f0d:
	mov rdi, rbx
	call is_builtin_library_name
	mov r14d, eax
.L54f18:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_game_address_needing_standin, . - is_game_address_needing_standin
.endif

// Returns a logging stand-in for a game function a mod wants to call, up to 64.
.ifndef FROM_C_get_standin_for_game_call
	.section .text.get_standin_for_game_call,"ax",@progbits
	.globl get_standin_for_game_call
	.type get_standin_for_game_call,@function
get_standin_for_game_call:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14, rdi
	call is_game_address_needing_standin
	test al, al
	je .L54f83
	lea rbx, [rip + inside_54fd0]
	lea rcx, [rip + hooks_data_2a6020]
	xor edx, edx
.L54f4b:
	mov rax, qword ptr [rdx + rcx]
	test rax, rax
	je .L54f5b
	cmp rax, r14
	jne .L54f6e
	jmp .L54f86
.L54f5b:
	xor eax, eax
	lock
	cmpxchg qword ptr [rdx + rcx], r14
	sete sil
	je .L54f92
	cmp rax, r14
	je .L54f92
.L54f6e:
	add rbx, 16
	add rdx, 8
	cmp rdx, 512
	jne .L54f4b
	xor ebx, ebx
	jmp .L54f86
.L54f83:
	mov rbx, r14
.L54f86:
	mov rax, rbx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.L54f92:
	test sil, sil
	je .L54f86
	lea rdx, [rbp - 40]
	mov rdi, r14
	xor esi, esi
	call describe_code_address
	test al, al
	je .L54f86
	mov rsi, qword ptr [rbp - 40]
	mov rdx, qword ptr [rbp - 32]
	lea rdi, [rip + aTheGameGetsSLl]
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L54f86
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
	int3
	int3
	.globl inside_54fd0
inside_54fd0:
	push 0
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 1
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 2
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 3
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 4
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 5
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 6
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 7
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 8
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 9
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 10
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 11
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 12
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 13
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 14
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 15
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 16
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 17
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 18
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 19
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 20
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 21
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 22
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 23
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 24
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 25
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 26
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 27
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 28
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 29
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 30
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 31
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 32
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 33
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 34
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 35
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 36
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 37
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 38
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 39
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 40
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 41
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 42
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 43
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 44
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 45
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 46
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 47
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 48
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 49
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 50
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 51
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 52
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 53
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 54
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 55
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 56
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 57
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 58
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 59
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 60
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 61
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 62
	call call_game_function_for_mod
	pop rcx
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	push 63
	call call_game_function_for_mod
	pop rcx
	ret
	.size get_standin_for_game_call, . - get_standin_for_game_call
.endif

// Stand-in that calls the real game function while marking the current mod.
.ifndef FROM_C_call_game_function_for_mod
	.section .text.call_game_function_for_mod,"ax",@progbits
	.globl call_game_function_for_mod
	.type call_game_function_for_mod,@function
call_game_function_for_mod:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, r9
	mov r14, r8
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 56], rdx
	mov r13, rsi
	mov r15, rdi
	mov rax, qword ptr [rbp + 16]
	lea rcx, [rip + hooks_data_2a6020]
	mov r12, qword ptr [rcx + 8*rax]
	mov rdi, r12
	call find_current_caller_mod
	lea rdi, [rbp - 44]
	mov esi, eax
	mov edx, 7
	call enter_mod_context
	mov qword ptr [rsp + 40], rbx
	mov qword ptr [rsp + 32], r14
	mov rcx, r15
	mov rdx, r13
	mov r8, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 64]
	call r12
	mov rbx, rax
	lea rdi, [rbp - 44]
	call leave_mod_context
	mov rax, rbx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size call_game_function_for_mod, . - call_game_function_for_mod
.endif

// Returns the host's replacement function for one PC game function id.
.ifndef FROM_C_get_standin_function_by_id
	.section .text.get_standin_function_by_id,"ax",@progbits
	.globl get_standin_function_by_id
	.type get_standin_function_by_id,@function
get_standin_function_by_id:
	push rbp
	mov rbp, rsp
	add edi, -63
	cmp edi, 4
	ja .L55497
	lea rax, [rip + jpt_55468]
	movsxd rcx, dword ptr [rax + 4*rdi]
	add rcx, rax
	jmp rcx
	lea rax, [rip + inside_5549c]
	jmp .L55499
	lea rax, [rip + inside_5559a]
	jmp .L55499
	lea rax, [rip + forward_call_if_ready]
	jmp .L55499
	lea rax, [rip + inside_5558e]
	jmp .L55499
	lea rax, [rip + inside_554a8]
	jmp .L55499
.L55497:
	xor eax, eax
.L55499:
	pop rbp
	ret
	int3
	.globl inside_5549c
inside_5549c:
	lea rax, [rip + query_value_if_ready]
	jmp inside_434d7
	.globl inside_554a8
inside_554a8:
	lea rax, [rip + set_game_flag_if_ready]
	jmp inside_434d7
	.size get_standin_function_by_id, . - get_standin_function_by_id
.endif

// Clears the output and calls the game function when the game is ready.
.ifndef FROM_C_forward_call_if_ready
	.section .text.forward_call_if_ready,"ax",@progbits
	.globl forward_call_if_ready
	.type forward_call_if_ready,@function
forward_call_if_ready:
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
	mov rbx, rcx
	test rcx, rcx
	je .L5553b
	mov r15d, r8d
	mov r14, rdx
	mov qword ptr [rbx], 0
	mov dword ptr [rbx + 8], 0
	call is_on_script_thread
	test al, al
	je .L5553b
	movzx edx, r15b
	mov eax, GAME_8FCDA30
	mov rdi, rbx
	mov rsi, r14
	call rax
.L5553b:
	mov rax, rbx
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
	.globl inside_5558e
inside_5558e:
	lea rax, [rip + guard_two_argument_call]
	jmp inside_434d7
	.globl inside_5559a
inside_5559a:
	lea rax, [rip + guard_one_argument_call]
	jmp inside_434d7
	.size forward_call_if_ready, . - forward_call_if_ready
.endif

// Returns a game value when the game is ready, else zero.
.ifndef FROM_C_query_value_if_ready
	.section .text.query_value_if_ready,"ax",@progbits
	.globl query_value_if_ready
	.type query_value_if_ready,@function
query_value_if_ready:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call is_on_script_thread
	test al, al
	je .L555c4
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp find_map_marker_object
.L555c4:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size query_value_if_ready, . - query_value_if_ready
.endif

// Sets a byte in the game when it is ready.
.ifndef FROM_C_set_game_flag_if_ready
	.section .text.set_game_flag_if_ready,"ax",@progbits
	.globl set_game_flag_if_ready
	.type set_game_flag_if_ready,@function
set_game_flag_if_ready:
	push rbp
	mov rbp, rsp
	call is_on_script_thread
	test al, al
	je .L555e2
	mov byte ptr [GAME_B308870], 1
.L555e2:
	pop rbp
	ret
	.size set_game_flag_if_ready, . - set_game_flag_if_ready
.endif

// Unsure: checks two pointers and game readiness before a call.
.ifndef FROM_C_guard_two_argument_call
	.section .text.guard_two_argument_call,"ax",@progbits
	.globl guard_two_argument_call
	.type guard_two_argument_call,@function
guard_two_argument_call:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .L55615
	mov rbx, rsi
	test rsi, rsi
	je .L55615
	mov r14, rdi
	call is_on_script_thread
	test al, al
	je .L55615
	mov eax, GAME_25FEBF0
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp rax
.L55615:
	pop rbx
	pop r14
	pop rbp
	ret
	.size guard_two_argument_call, . - guard_two_argument_call
.endif

// Unsure: checks a pointer and game readiness before a call.
.ifndef FROM_C_guard_one_argument_call
	.section .text.guard_one_argument_call,"ax",@progbits
	.globl guard_one_argument_call
	.type guard_one_argument_call,@function
guard_one_argument_call:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L55641
	mov rbx, rdi
	call is_on_script_thread
	test al, al
	je .L55641
	mov eax, GAME_25F4C60
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp rax
.L55641:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size guard_one_argument_call, . - guard_one_argument_call
.endif

// Returns the address of the bridge used for stand-in calls.
.ifndef FROM_C_get_game_call_bridge
	.section .text.get_game_call_bridge,"ax",@progbits
	.globl get_game_call_bridge
	.type get_game_call_bridge,@function
get_game_call_bridge:
	push rbp
	mov rbp, rsp
	lea rax, [rip + bridge_call_with_registers]
	pop rbp
	ret
	.size get_game_call_bridge, . - get_game_call_bridge
.endif

// Saves registers and stack arguments, runs checks, calls the target and returns.
.ifndef FROM_C_bridge_call_with_registers
	.section .text.bridge_call_with_registers,"ax",@progbits
	.globl bridge_call_with_registers
	.type bridge_call_with_registers,@function
bridge_call_with_registers:
	push rbp
	mov rbp, rsp
	push rdi
	push rsi
	sub rsp, 640
	movaps xmmword ptr [rsp], xmm6
	movaps xmmword ptr [rsp + 16], xmm7
	movaps xmmword ptr [rsp + 32], xmm8
	movaps xmmword ptr [rsp + 48], xmm9
	movaps xmmword ptr [rsp + 64], xmm10
	movaps xmmword ptr [rsp + 80], xmm11
	movaps xmmword ptr [rsp + 96], xmm12
	movaps xmmword ptr [rsp + 112], xmm13
	movaps xmmword ptr [rsp + 128], xmm14
	movaps xmmword ptr [rsp + 144], xmm15
	lea rdi, [rsp + 160]
	mov qword ptr [rdi], rcx
	mov qword ptr [rdi + 8], rdx
	mov qword ptr [rdi + 16], r8
	mov qword ptr [rdi + 24], r9
	movaps xmmword ptr [rdi + 32], xmm0
	movaps xmmword ptr [rdi + 48], xmm1
	movaps xmmword ptr [rdi + 64], xmm2
	movaps xmmword ptr [rdi + 80], xmm3
	mov rsi, rax
	lea rdx, [rbp + 48]
	call enter_bridged_call
	lea r10, [rsp + 160]
	mov rcx, qword ptr [r10 + 152]
.L557cf:
	test rcx, rcx
	je .L557e1
	push qword ptr [r10 + 8*rcx + 280]
	dec rcx
	jmp .L557cf
.L557e1:
	movaps xmm0, xmmword ptr [r10 + 160]
	movaps xmm1, xmmword ptr [r10 + 176]
	movaps xmm2, xmmword ptr [r10 + 192]
	movaps xmm3, xmmword ptr [r10 + 208]
	movaps xmm4, xmmword ptr [r10 + 224]
	movaps xmm5, xmmword ptr [r10 + 240]
	movaps xmm6, xmmword ptr [r10 + 256]
	movaps xmm7, xmmword ptr [r10 + 272]
	mov rdi, qword ptr [r10 + 96]
	mov rsi, qword ptr [r10 + 104]
	mov rdx, qword ptr [r10 + 112]
	mov rcx, qword ptr [r10 + 120]
	mov r8, qword ptr [r10 + 128]
	mov r9, qword ptr [r10 + 136]
	mov eax, 8
	call qword ptr [r10 + 144]
	lea rsp, [rbp - 656]
	mov qword ptr [rsp + 576], rax
	mov qword ptr [rsp + 584], rdx
	movaps xmmword ptr [rsp + 592], xmm0
	lea rdi, [rsp + 160]
	call leave_bridged_call
	movaps xmm0, xmmword ptr [rsp + 592]
	movaps xmm6, xmmword ptr [rsp]
	movaps xmm7, xmmword ptr [rsp + 16]
	movaps xmm8, xmmword ptr [rsp + 32]
	movaps xmm9, xmmword ptr [rsp + 48]
	movaps xmm10, xmmword ptr [rsp + 64]
	movaps xmm11, xmmword ptr [rsp + 80]
	movaps xmm12, xmmword ptr [rsp + 96]
	movaps xmm13, xmmword ptr [rsp + 112]
	movaps xmm14, xmmword ptr [rsp + 128]
	movaps xmm15, xmmword ptr [rsp + 144]
	add rsp, 640
	pop rsi
	pop rdi
	pop rbp
	ret
	.size bridge_call_with_registers, . - bridge_call_with_registers
.endif

// Finds the calling thread's slot of 16 and returns its stored value.
.ifndef FROM_C_get_current_thread_bridge_value
	.section .text.get_current_thread_bridge_value,"ax",@progbits
	.globl get_current_thread_bridge_value
	.type get_current_thread_bridge_value,@function
get_current_thread_bridge_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea r14, [rip + hooks_data_2a6228]
	xor ebx, ebx
	call get_thread_block_pointer
	xor ecx, ecx
.L558e0:
	mov rdx, qword ptr [r14 - 8]
	cmp rdx, rax
	je .L558f8
	inc rcx
	add r14, 16
	cmp rcx, 16
	jne .L558e0
	jmp .L55903
.L558f8:
	test ecx, ecx
	js .L55901
	mov rbx, qword ptr [r14]
	jmp .L55903
.L55901:
	xor ebx, ebx
.L55903:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_current_thread_bridge_value, . - get_current_thread_bridge_value
.endif

// Records the arguments of a bridged call in the thread's slot before it runs.
.ifndef FROM_C_enter_bridged_call
	.section .text.enter_bridged_call,"ax",@progbits
	.globl enter_bridged_call
	.type enter_bridged_call,@function
enter_bridged_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rdi + 128], xmm0
	movaps xmmword ptr [rdi + 112], xmm0
	movaps xmmword ptr [rdi + 96], xmm0
	mov qword ptr [rdi + 448], rsi
	mov rax, qword ptr [rsi]
	mov qword ptr [rdi + 144], rax
	mov qword ptr [rdi + 464], 0
	mov al, byte ptr [rsi + 8]
	test al, al
	mov qword ptr [rbp - 56], rsi
	je .L55b7b
	mov r8, rsi
	add rdx, -32
	xor r13d, r13d
	lea r11, [rip + jpt_559A2]
	xor ebx, ebx
	xor r15d, r15d
	xor r10d, r10d
	xor r12d, r12d
	mov qword ptr [rbp - 64], r14
.L5597c:
	cmp rbx, 4
	mov rcx, rdx
	cmovb rcx, r14
	mov rdi, qword ptr [rcx + r13]
	movzx eax, al
	cmp eax, 97
	jle .L559ad
	lea ecx, [rax - 98]
	cmp ecx, 9
	ja .L559e3
	movsxd rax, dword ptr [r11 + 4*rcx]
	add rax, r11
	jmp rax
	movzx eax, dil
	jmp .L55abb
.L559ad:
	cmp eax, 85
	jg .L559f9
	cmp eax, 48
	je .L55a07
	cmp eax, 72
	jne .L55a13
	mov rcx, qword ptr [rdi]
	mov rax, qword ptr [rdi + 8]
	cmp r15d, 4
	jg .L55b35
	movsxd rsi, r15d
	mov qword ptr [r14 + 8*rsi + 96], rcx
	add r15d, 2
	mov qword ptr [r14 + 8*rsi + 104], rax
	jmp .L55aeb
.L559e3:
	cmp eax, 115
	je .L55ab8
	cmp eax, 119
	jne .L55a13
	movzx eax, di
	jmp .L55abb
.L559f9:
	cmp eax, 86
	je .L55a96
	cmp eax, 88
	jne .L55a13
.L55a07:
	mov qword ptr [r14 + 464], rdi
	jmp .L55aeb
.L55a13:
	xor eax, eax
	xor ecx, ecx
	cmp r15d, 6
	setl al
	movsxd rsi, r15d
	lea r9, [r14 + 8*rsi + 96]
	movsxd rsi, r10d
	lea rsi, [r14 + 8*rsi + 288]
	cmovl rsi, r9
	setge cl
	add r10d, ecx
	add r15d, eax
	mov qword ptr [rsi], rdi
	jmp .L55aeb
	cmp rbx, 3
	ja .L55b01
	mov rdi, qword ptr [r14 + 2*r13 + 32]
	mov rax, qword ptr [r14 + 2*r13 + 40]
	jmp .L55b03
	movsx eax, dil
	jmp .L55abb
	mov dword ptr [rbp - 44], r12d
	mov r12, rdx
	mov dword ptr [rbp - 48], r15d
	mov r15d, r10d
	mov r14, r11
	call get_standin_for_game_call
	mov r11, r14
	mov r14, qword ptr [rbp - 64]
	mov r10d, r15d
	mov r15d, dword ptr [rbp - 48]
	mov rdx, r12
	mov r12d, dword ptr [rbp - 44]
	mov r8, qword ptr [rbp - 56]
	jmp .L55abb
.L55a96:
	cmp r12d, 7
	jg .L55b4e
	movsxd rax, r12d
	inc r12d
	shl rax, 4
	movaps xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [r14 + rax + 160], xmm0
	jmp .L55aeb
.L55ab8:
	movsx eax, di
.L55abb:
	xor ecx, ecx
	xor r9d, r9d
	cmp r15d, 6
	setl cl
	movsxd rsi, r15d
	lea rsi, [r14 + 8*rsi + 96]
	movsxd rdi, r10d
	lea rdi, [r14 + 8*rdi + 288]
	cmovl rdi, rsi
	setge r9b
	add r10d, r9d
	add r15d, ecx
	mov qword ptr [rdi], rax
.L55aeb:
	mov al, byte ptr [r8 + rbx + 9]
	inc rbx
	add r13, 8
	test al, al
	jne .L5597c
	jmp .L55b61
.L55b01:
	xor eax, eax
.L55b03:
	cmp r12d, 7
	jg .L55b25
	movsxd rcx, r12d
	inc r12d
	shl rcx, 4
	mov qword ptr [r14 + rcx + 160], rdi
	mov qword ptr [r14 + rcx + 168], rax
	jmp .L55aeb
.L55b25:
	movsxd rax, r10d
	inc r10d
	mov qword ptr [r14 + 8*rax + 288], rdi
	jmp .L55aeb
.L55b35:
	movsxd rsi, r10d
	mov qword ptr [r14 + 8*rsi + 288], rcx
	add r10d, 2
	mov qword ptr [r14 + 8*rsi + 296], rax
	jmp .L55aeb
.L55b4e:
	mov rax, qword ptr [rdi]
	movsxd rcx, r10d
	inc r10d
	mov qword ptr [r14 + 8*rcx + 288], rax
	jmp .L55aeb
.L55b61:
	test r10b, 1
	je .L55b7e
	movsxd rax, r10d
	inc r10d
	mov qword ptr [r14 + 8*rax + 288], 0
	jmp .L55b7e
.L55b7b:
	xor r10d, r10d
.L55b7e:
	movsxd rax, r10d
	mov qword ptr [r14 + 152], rax
	lea r15, [rip + hooks_data_2a6220]
	xor ebx, ebx
	call get_thread_block_pointer
	mov rcx, rax
	mov rsi, qword ptr [rbp - 56]
.L55b9d:
	mov rax, qword ptr [r15]
	cmp rax, rcx
	je .L55bde
	inc rbx
	add r15, 16
	cmp rbx, 16
	jne .L55b9d
	lea rdx, [rip + hooks_data_2a6220]
	xor ebx, ebx
.L55bbb:
	xor eax, eax
	lock
	cmpxchg qword ptr [rdx], rcx
	je .L55beb
	inc rbx
	add rdx, 16
	cmp rbx, 16
	jne .L55bbb
	mov dword ptr [r14 + 472], 4294967295
	jmp .L55c10
.L55bde:
	mov dword ptr [r14 + 472], ebx
	test ebx, ebx
	jns .L55bf2
	jmp .L55c10
.L55beb:
	mov dword ptr [r14 + 472], ebx
.L55bf2:
	mov eax, ebx
	shl rax, 4
	lea rcx, [rip + hooks_data_2a6220]
	mov rdx, qword ptr [rax + rcx + 8]
	mov qword ptr [r14 + 456], rdx
	mov qword ptr [rax + rcx + 8], rsi
.L55c10:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size enter_bridged_call, . - enter_bridged_call
.endif

// Restores the thread slot after a bridged call and picks the return value.
.ifndef FROM_C_leave_bridged_call
	.section .text.leave_bridged_call,"ax",@progbits
	.globl leave_bridged_call
	.type leave_bridged_call,@function
leave_bridged_call:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov eax, dword ptr [rdi + 472]
	test eax, eax
	js .L55c57
	mov rdx, qword ptr [rbx + 456]
	shl rax, 4
	lea rcx, [rip + hooks_data_2a6220]
	mov qword ptr [rax + rcx + 8], rdx
	test rdx, rdx
	jne .L55c57
	mov qword ptr [rax + rcx], 0
.L55c57:
	mov r14, qword ptr [rbx + 464]
	test r14, r14
	je .L55c98
	mov rdi, qword ptr [rbx + 448]
	add rdi, 8
	mov esi, 88
	call strchr
	xor ecx, ecx
	test rax, rax
	setne cl
	shl ecx, 4
	movups xmm0, xmmword ptr [rbx + rcx + 416]
	movups xmmword ptr [r14], xmm0
	mov rax, qword ptr [rbx + 464]
	jmp .L55c9f
.L55c98:
	mov rax, qword ptr [rbx + 416]
.L55c9f:
	pop rbx
	pop r14
	pop rbp
	ret
	.size leave_bridged_call, . - leave_bridged_call
.endif

// Stores the game base and fills six pointers into the game data.
.ifndef FROM_C_set_game_base_pointers
	.section .text.set_game_base_pointers,"ax",@progbits
	.globl set_game_base_pointers
	.type set_game_base_pointers,@function
set_game_base_pointers:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + long_2a6320], rdi
	xor eax, eax
	lea rcx, [rdi + 17280]
	lea rdx, [rdi + 69353696]
.L55cbf:
	cmp rax, 40
	mov rsi, rcx
	cmove rsi, rdx
	mov qword ptr [rdi + rax + 106659184], rsi
	add rax, 8
	cmp rax, 48
	jne .L55cbf
	mov edi, 106659184
	mov esi, 48
	pop rbp
	jmp add_patched_game_range
	.size set_game_base_pointers, . - set_game_base_pointers
.endif

// Unsure: continues only when the built image exists.
.ifndef FROM_C_store_hooked_pointer_if_ready
	.section .text.store_hooked_pointer_if_ready,"ax",@progbits
	.globl store_hooked_pointer_if_ready
	.type store_hooked_pointer_if_ready,@function
store_hooked_pointer_if_ready:
	mov al, 1
	cmp qword ptr [rip + hooks_long_1e9b58], 0
	je inside_56331
	.size store_hooked_pointer_if_ready, . - store_hooked_pointer_if_ready
.endif

// Finds a PC function by id and writes the mod's replacement into its slot.
.ifndef FROM_C_set_original_function_pointer
	.section .text.set_original_function_pointer,"ax",@progbits
	.globl set_original_function_pointer
	.type set_original_function_pointer,@function
set_original_function_pointer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rcx
	mov r10, rsi
	mov r12, rdi
	lea r13, [rip + hooks_data_2a67a0]
	xor ebx, ebx
	lea r14, [rip + hooks_data_186dc0]
.L561e1:
	mov ecx, dword ptr [r14 + 8*rbx]
	cmp rcx, r12
	je .L561fc
	inc rbx
	add r13, 8
	cmp rbx, 86
	jne .L561e1
	jmp .L56323
.L561fc:
	test ebx, ebx
	js .L56323
	mov cl, byte ptr [r14 + 8*rbx + 4]
	add cl, -54
	cmp cl, 5
	jae .L56323
	movzx ecx, cl
	mov esi, 23
	bt esi, ecx
	jae .L56323
	xor eax, eax
	lea r9, [rip + hooks_data_2a6560]
.L5622f:
	mov ecx, dword ptr [rax + r9]
	test rcx, rcx
	je .L5623d
	cmp rcx, r12
	je .L562aa
.L5623d:
	add rax, 16
	cmp rax, 64
	jne .L5622f
	test r8d, r8d
	je .L56294
	mov esi, r8d
	mov qword ptr [rbp - 48], rsi
	mov rdi, r15
	mov qword ptr [rbp - 64], r10
	mov qword ptr [rbp - 56], rdx
	call apply_mod_function_patches
	add r12, qword ptr [rip + hooks_long_1e9b58]
	mov rdi, r12
	mov rsi, r15
	mov rdx, qword ptr [rbp - 48]
	call strncasecmp
	lea r9, [rip + hooks_data_2a6560]
	mov rdx, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 64]
	mov ecx, eax
	mov al, 2
	test ecx, ecx
	jne .L56323
.L56294:
	xor ecx, ecx
.L56296:
	mov eax, dword ptr [rcx + r9]
	test eax, eax
	je .L562ae
	add rcx, 16
	cmp rcx, 64
	jne .L56296
	jmp .L5631e
.L562aa:
	mov al, 3
	jmp .L56323
.L562ae:
	mov esi, dword ptr [r14 + 8*rbx]
	mov r11, qword ptr [r13]
	mov rdi, qword ptr [rip + hooks_long_1e9b58]
	test r11, r11
	je .L562d7
	mov rbx, r9
	movzx r9d, byte ptr [r11 + 4]
	movzx r8d, byte ptr [r11 + 5]
	add r8, r9
	mov r9, rbx
	jmp .L562da
.L562d7:
	xor r8d, r8d
.L562da:
	add rdi, rsi
	add rdi, 6
	mov rdi, qword ptr [r8 + rdi]
	mov dword ptr [rcx + r9], esi
	mov qword ptr [rcx + r9 + 8], rdi
	test rdx, rdx
	je .L562f6
	mov qword ptr [rdx], rdi
.L562f6:
	lea rcx, [rsi + 6]
	mov rsi, qword ptr [rip + hooks_long_1e9b58]
	test r11, r11
	je .L56315
	movzx edi, byte ptr [r11 + 4]
	movzx edx, byte ptr [r11 + 5]
	add rdx, rdi
	jmp .L56317
.L56315:
	xor edx, edx
.L56317:
	add rcx, rsi
	mov qword ptr [rdx + rcx], r10
.L5631e:
	test eax, eax
	setne al
.L56323:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_56331
inside_56331:
	ret
	.size set_original_function_pointer, . - set_original_function_pointer
.endif

// Compares mods' changes to PC function bytes with the table and notes which to redirect.
.ifndef FROM_C_apply_mod_function_patches
	.section .text.apply_mod_function_patches,"ax",@progbits
	.globl apply_mod_function_patches
	.type apply_mod_function_patches,@function
apply_mod_function_patches:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 48], rdi
	mov rax, qword ptr [rip + hooks_long_1e9b58]
	mov qword ptr [rbp - 72], rsi
	cmp rsi, 12
	jb .L565e0
	test rax, rax
	je .L565e0
	mov eax, 8
	lea r11, [rip + hooks_data_187070]
	lea rdi, [rip + hooks_data_2a65a0]
.L56378:
	xor edx, edx
	cmp byte ptr [rax + r11 - 8], 0
	setne dl
	mov rsi, qword ptr [rax + r11]
	mov rcx, rsi
	shr rcx, 52
	shl rdx, cl
	shr rsi, 58
	or qword ptr [rdi + 8*rsi], rdx
	add rax, 24
	cmp rax, 2120
	jne .L56378
	movabs rdx, -7046029254386353131
	xor eax, eax
	xor esi, esi
.L563b3:
	imul rsi, rdx
	mov rcx, qword ptr [rbp - 48]
	movzx ecx, byte ptr [rcx + rax]
	add rsi, rcx
	inc rsi
	inc rax
	cmp eax, 12
	jne .L563b3
	mov rax, qword ptr [rbp - 72]
	add rax, -12
	mov qword ptr [rbp - 80], rax
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	lea r10, [rip + hooks_data_187ab0]
	lea r15, [rip + hooks_data_186dc0]
	lea r14, [rip + hooks_data_2a6560]
	mov r12, qword ptr [rbp - 48]
.L563f8:
	mov rcx, rsi
	shr rcx, 52
	mov eax, 1
	shl rax, cl
	mov qword ptr [rbp - 104], rax
	mov rax, rsi
	shr rax, 58
	mov qword ptr [rbp - 96], rax
	mov rax, qword ptr [rdi + 8*rax]
	bt rax, rcx
	jae .L5658a
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 56]
	sub rcx, rdx
	mov qword ptr [rbp - 64], rcx
	mov rcx, qword ptr [rbp - 48]
	add rcx, rdx
	mov qword ptr [rbp - 88], rcx
	xor r13d, r13d
.L56441:
	lea rcx, [2*r13]
	add rcx, r13
	movzx edx, byte ptr [r11 + 8*rcx]
	test rdx, rdx
	je .L56573
	mov rdi, qword ptr [r11 + 8*rcx + 8]
	mov rbx, rsi
	cmp rdi, rsi
	jne .L564bd
	lea rsi, [4*r13]
	add rsi, r13
	shl rsi, 4
	mov esi, dword ptr [rsi + r10]
	xor r8d, r8d
	xor r9d, r9d
.L56480:
	cmp dword ptr [r8 + r15], esi
	je .L56495
	inc r9
	add r8, 8
	cmp r9, 86
	jne .L56480
	jmp .L564bd
.L56495:
	test r9d, r9d
	js .L564bd
	lea rdi, [rip + hooks_data_2a67a0]
	mov rdi, qword ptr [r8 + rdi]
	test rdi, rdi
	je .L564af
	cmp byte ptr [rdi + 4], dl
	jae .L564b5
.L564af:
	cmp qword ptr [rbp - 64], rdx
	jae .L564e6
.L564b5:
	mov rsi, rbx
	jmp .L56573
.L564bd:
	mov rsi, rbx
	cmp rdi, rbx
	jne .L56573
	cmp qword ptr [rbp - 64], rdx
	jb .L56573
	lea rsi, [4*r13]
	add rsi, r13
	shl rsi, 4
	mov esi, dword ptr [rsi + r10]
.L564e6:
	lea rdi, [4*r13]
	add rdi, r13
	shl rdi, 4
	add rdi, r10
	xor r8d, r8d
.L564fb:
	mov r9d, dword ptr [r8 + r14]
	test r9d, r9d
	je .L56509
	cmp r9d, esi
	je .L564b5
.L56509:
	add r8, 16
	cmp r8, 64
	jne .L564fb
	xor r8d, r8d
	xor esi, esi
	movabs r10, -7046029254386353131
.L56522:
	imul rsi, r10
	movzx r9d, byte ptr [r12 + r8]
	add rsi, r9
	inc rsi
	inc r8
	cmp edx, r8d
	jne .L56522
	cmp rsi, qword ptr [r11 + 8*rcx + 16]
	mov rsi, rbx
	lea r10, [rip + hooks_data_187ab0]
	jne .L56573
	mov rsi, qword ptr [rbp - 88]
	call install_function_standin
	lea r10, [rip + hooks_data_187ab0]
	mov rsi, rbx
	lea r11, [rip + hooks_data_187070]
	lea rax, [rip + hooks_data_2a65a0]
	mov rcx, qword ptr [rbp - 96]
	mov rax, qword ptr [rax + 8*rcx]
.L56573:
	test qword ptr [rbp - 104], rax
	je .L5658a
	lea rcx, [r13 + 1]
	cmp r13, 87
	mov r13, rcx
	jb .L56441
.L5658a:
	mov rdx, qword ptr [rbp - 56]
	cmp rdx, qword ptr [rbp - 80]
	je .L565e0
	movabs rax, -7046029254386353131
	imul rsi, rax
	mov rcx, qword ptr [rbp - 48]
	movzx eax, byte ptr [rcx + rdx + 12]
	movzx ecx, byte ptr [rcx + rdx]
	not rcx
	movabs rdi, 4689622991568106001
	imul rcx, rdi
	add rax, rsi
	lea rsi, [rcx + rax]
	inc rsi
	inc rdx
	mov qword ptr [rbp - 56], rdx
	inc r12
	lea rdi, [rip + hooks_data_2a65a0]
	jmp .L563f8
.L565e0:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_mod_function_patches, . - apply_mod_function_patches
.endif

// Finds the pending redirect of a function id and restores its slot.
.ifndef FROM_C_remove_function_redirect
	.section .text.remove_function_redirect,"ax",@progbits
	.globl remove_function_redirect
	.type remove_function_redirect,@function
remove_function_redirect:
	xor ecx, ecx
	lea rdx, [rip + hooks_data_2a6560]
.L565f8:
	mov eax, dword ptr [rcx + rdx]
	test rax, rax
	je .L56605
	cmp rax, rdi
	je .L56611
.L56605:
	add rcx, 16
	cmp rcx, 64
	jne .L565f8
	.byte 0xeb,0x6f
.L56611:
	lea r8, [rip + hooks_data_2a67a0]
	xor esi, esi
	lea r9, [rip + hooks_data_186dc0]
.L56621:
	mov eax, dword ptr [r9 + 8*rsi]
	cmp rax, rdi
	je .L56639
	inc rsi
	add r8, 8
	cmp rsi, 86
	jne .L56621
	.byte 0xeb,0x47
.L56639:
	test esi, esi
	.byte 0x78,0x43
	movzx edi, byte ptr [r9 + 8*rsi + 4]
	xor eax, eax
	cmp rdi, 58
	.byte 0x77,0x37
	movabs r10, 414331165718085632
	bt r10, rdi
	.byte 0x73,0x27
	.size remove_function_redirect, . - remove_function_redirect
.endif

// Writes a saved pointer back into the image and clears the redirect record.
.ifndef FROM_C_restore_function_slot
	.section .text.restore_function_slot,"ax",@progbits
	.globl restore_function_slot
	.type restore_function_slot,@function
restore_function_slot:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [r8]
	mov rax, qword ptr [rip + hooks_long_1e9b58]
	mov esi, dword ptr [r9 + 8*rsi]
	test rdi, rdi
	je .L56683
	movzx r8d, byte ptr [rdi + 4]
	movzx edi, byte ptr [rdi + 5]
	add rdi, r8
	jmp .L56685
	.globl inside_56680
inside_56680:
	xor eax, eax
	.globl inside_56682
inside_56682:
	ret
.L56683:
	xor edi, edi
.L56685:
	add rax, rsi
	mov rsi, qword ptr [rcx + rdx + 8]
	mov qword ptr [rdi + rax + 6], rsi
	mov dword ptr [rcx + rdx], 0
	mov qword ptr [rcx + rdx + 8], 0
	mov al, 1
	pop rbp
	ret
	.size restore_function_slot, . - restore_function_slot
.endif

// Tells whether a function id has an active redirect.
.ifndef FROM_C_is_function_redirected
	.section .text.is_function_redirected,"ax",@progbits
	.globl is_function_redirected
	.type is_function_redirected,@function
is_function_redirected:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
	lea rdx, [rip + hooks_data_2a6560]
.L566b3:
	mov eax, dword ptr [rcx + rdx]
	test rax, rax
	setne sil
	cmp rax, rdi
	sete al
	and al, sil
	jne .L566d5
	lea rsi, [rcx + 16]
	cmp rcx, 48
	mov rcx, rsi
	jne .L566b3
.L566d5:
	pop rbp
	ret
	.size is_function_redirected, . - is_function_redirected
.endif

// Follows a function's jump chain to the code that currently handles it.
.ifndef FROM_C_find_redirect_target
	.section .text.find_redirect_target,"ax",@progbits
	.globl find_redirect_target
	.type find_redirect_target,@function
find_redirect_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xor eax, eax
	lea rcx, [rip + hooks_data_2a6560]
.L566ed:
	mov edx, dword ptr [rax + rcx]
	test rdx, rdx
	je .L566fa
	cmp rdx, rbx
	je .L56706
.L566fa:
	add rax, 16
	cmp rax, 64
	jne .L566ed
	jmp .L5676b
.L56706:
	lea rcx, [rip + hooks_data_2a67a0]
	xor eax, eax
	lea rdx, [rip + hooks_data_186dc0]
.L56716:
	mov esi, dword ptr [rdx + 8*rax]
	cmp rsi, rbx
	je .L5672d
	inc rax
	add rcx, 8
	cmp rax, 86
	jne .L56716
	jmp .L5676b
.L5672d:
	test eax, eax
	js .L5676b
	movzx esi, byte ptr [rdx + 8*rax + 4]
	cmp rsi, 58
	ja .L5676b
	movabs rdi, 414331165718085632
	bt rdi, rsi
	jae .L5676b
	mov rsi, qword ptr [rcx]
	mov rcx, qword ptr [rip + hooks_long_1e9b58]
	mov eax, dword ptr [rdx + 8*rax]
	test rsi, rsi
	je .L567d1
	movzx edi, byte ptr [rsi + 4]
	movzx edx, byte ptr [rsi + 5]
	add rdx, rdi
	jmp .L567d3
.L5676b:
	add rbx, qword ptr [rip + hooks_long_1e9b58]
.L56772:
	mov r14d, 4
.L56778:
	call get_game_image_base
	mov r15, rbx
	sub r15, rax
	call get_game_image_size
	cmp r15, rax
	jae .L567c3
	movzx eax, byte ptr [rbx]
	lea ecx, [rax - 232]
	cmp ecx, 2
	jae .L567a8
	movsxd rax, dword ptr [rbx + 1]
	add rbx, rax
	add rbx, 5
	jmp .L567be
.L567a8:
	cmp eax, 255
	jne .L567c3
	cmp byte ptr [rbx + 1], 37
	jne .L567c3
	movsxd rax, dword ptr [rbx + 2]
	mov rbx, qword ptr [rbx + rax + 6]
.L567be:
	dec r14d
	jne .L56778
.L567c3:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L567d1:
	xor edx, edx
.L567d3:
	add rcx, rax
	mov rbx, qword ptr [rdx + rcx + 6]
	jmp .L56772
	.size find_redirect_target, . - find_redirect_target
.endif

// Writes the stand-in for one PC function into the image and records the range.
.ifndef FROM_C_install_function_standin
	.section .text.install_function_standin,"ax",@progbits
	.globl install_function_standin
	.type install_function_standin,@function
install_function_standin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r14d, dword ptr [rdi]
	lea rax, [rip + hooks_data_186dc0]
	xor r15d, r15d
.L567f7:
	cmp dword ptr [rax], r14d
	je .L5680f
	inc r15
	add rax, 8
	cmp r15, 86
	jne .L567f7
	mov r15d, 4294967295
.L5680f:
	add r14, qword ptr [rip + hooks_long_1e9b58]
	movzx edx, byte ptr [rbx + 4]
	mov rdi, r14
	call memcpy_import
	movzx edi, byte ptr [rbx + 4]
	add rdi, r14
	lea rsi, [rbx + 7]
	movzx edx, byte ptr [rbx + 5]
	call memcpy_import
	mov edi, dword ptr [rbx]
	movzx eax, byte ptr [rbx + 4]
	movzx esi, byte ptr [rbx + 5]
	add esi, eax
	call add_patched_game_range
	cmp byte ptr [rbx + 6], 0
	jne .L568a1
	mov ecx, dword ptr [rbx]
	movzx eax, byte ptr [rbx + 4]
	add eax, ecx
	movzx r14d, byte ptr [rbx + 5]
	add r14d, eax
	mov al, 69
	cmp ecx, 81386160
	je .L56875
	movsxd rax, r15d
	lea rcx, [rip + hooks_data_186dc0]
	mov al, byte ptr [rcx + 8*rax + 4]
.L56875:
	movzx edi, al
	call select_standin_by_id
	mov rcx, qword ptr [rip + hooks_long_1e9b58]
	mov edx, r14d
	mov dword ptr [rcx + rdx], 9727
	mov word ptr [rcx + rdx + 4], 0
	mov rcx, qword ptr [rip + hooks_long_1e9b58]
	mov qword ptr [rdx + rcx + 6], rax
.L568a1:
	test r15d, r15d
	js .L568b4
	mov eax, r15d
	lea rcx, [rip + hooks_data_2a67a0]
	mov qword ptr [rcx + 8*rax], rbx
.L568b4:
	xor r14d, r14d
	lea r15, [rip + hooks_data_1878b0]
.L568be:
	mov eax, dword ptr [r14 + r15]
	movzx ecx, byte ptr [rbx + 4]
	add ecx, dword ptr [rbx]
	cmp eax, ecx
	jbe .L568df
	movzx edx, byte ptr [rbx + 5]
	add ecx, edx
	cmp eax, ecx
	jae .L568df
	lea rdi, [r15 + r14]
	call write_jump_standin
.L568df:
	add r14, 16
	cmp r14, 512
	jne .L568be
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size install_function_standin, . - install_function_standin
.endif

// Counts the table slots that have a function.
.ifndef FROM_C_count_provided_functions
	.section .text.count_provided_functions,"ax",@progbits
	.globl count_provided_functions
	.type count_provided_functions,@function
count_provided_functions:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + hooks_data_2a67a0]
	xor edx, edx
.L56906:
	mov rsi, qword ptr [rdx + rcx]
	test rsi, rsi
	je .L56919
	cmp byte ptr [rsi + 4], 0
	setne sil
	jmp .L5691b
.L56919:
	xor esi, esi
.L5691b:
	movzx esi, sil
	add eax, esi
	add rdx, 8
	cmp rdx, 688
	jne .L56906
	pop rbp
	ret
	.size count_provided_functions, . - count_provided_functions
.endif

// Returns the descriptor of the built PC image.
.ifndef FROM_C_get_pc_image_descriptor
	.section .text.get_pc_image_descriptor,"ax",@progbits
	.globl get_pc_image_descriptor
	.type get_pc_image_descriptor,@function
get_pc_image_descriptor:
	push rbp
	mov rbp, rsp
	lea rax, [rip + hooks_data_1e9b50]
	pop rbp
	ret
	.size get_pc_image_descriptor, . - get_pc_image_descriptor
.endif

// Builds the image of PC game function stand-ins that mods can read and call.
.ifndef FROM_C_build_pc_function_image
	.section .text.build_pc_function_image,"ax",@progbits
	.globl build_pc_function_image
	.type build_pc_function_image,@function
build_pc_function_image:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, qword ptr [rip + hooks_long_1e9b58]
	test r13, r13
	je .L57194
	mov qword ptr [rbp - 56], r13
	cmp dword ptr [rip + hooks_int_1e9b64], 0
	je .L56f68
	xor ecx, ecx
	lea r11, [rip + hooks_data_186dc0]
	lea r13, [rip + hooks_data_187ab0]
	pxor xmm7, xmm7
	movdqa xmm8, xmmword ptr [rip + hooks_block_16b280]
	pcmpeqd xmm9, xmm9
	lea r15, [rip + hooks_data_1878b0]
	movdqa xmm10, xmmword ptr [rip + block_16b5b0]
	lea r14, [rip + hooks_data_189630]
.L569a8:
	lea rax, [rip + hooks_data_1e9b50]
	mov edx, dword ptr [rax + 8*rcx + 24]
	mov qword ptr [rbp - 64], rcx
	mov eax, dword ptr [rax + 8*rcx + 28]
	add eax, edx
	mov dword ptr [rbp - 44], eax
	cmp edx, eax
	jae .L56f52
.L569c8:
	mov ebx, edx
	mov eax, edx
	add rax, qword ptr [rbp - 56]
	lea r8d, [rbx + 16384]
	xor ecx, ecx
	xor edx, edx
.L569db:
	mov esi, dword ptr [rcx + r11]
	cmp r8d, esi
	seta dil
	add esi, 14
	cmp esi, ebx
	seta sil
	and sil, dil
	or dl, sil
	add rcx, 8
	cmp rcx, 688
	jne .L569db
	movzx ecx, dl
	movd xmm2, ecx
	movd xmm0, r8d
	pshufd xmm0, xmm0, 0
	movd xmm1, ebx
	pshufd xmm1, xmm1, 0
	mov ecx, 246
.L56a21:
	movd xmm3, dword ptr [rcx + r13 - 246]
	pinsrd xmm3, dword ptr [rcx + r13 - 166], 1
	pinsrd xmm3, dword ptr [rcx + r13 - 86], 2
	pinsrd xmm3, dword ptr [rcx + r13 - 6], 3
	movzx edx, byte ptr [rcx + r13 - 242]
	movd xmm4, edx
	pinsrb xmm4, byte ptr [rcx + r13 - 162], 4
	pinsrb xmm4, byte ptr [rcx + r13 - 82], 8
	pinsrb xmm4, byte ptr [rcx + r13 - 2], 12
	paddd xmm4, xmm3
	movzx edx, byte ptr [rcx + r13 - 241]
	movd xmm5, edx
	pinsrb xmm5, byte ptr [rcx + r13 - 161], 4
	pinsrb xmm5, byte ptr [rcx + r13 - 81], 8
	pinsrb xmm5, byte ptr [rcx + r13 - 1], 12
	movzx edx, byte ptr [rcx + r13 - 240]
	movd xmm6, edx
	pinsrb xmm6, byte ptr [rcx + r13 - 160], 1
	pinsrb xmm6, byte ptr [rcx + r13 - 80], 2
	paddd xmm5, xmm4
	pinsrb xmm6, byte ptr [rcx + r13], 3
	pcmpeqb xmm6, xmm7
	pmovsxbd xmm4, xmm6
	pand xmm4, xmm8
	paddd xmm4, xmm5
	pminud xmm3, xmm0
	pcmpeqd xmm3, xmm0
	movdqa xmm5, xmm4
	pminud xmm5, xmm1
	pcmpeqd xmm5, xmm4
	por xmm5, xmm3
	pxor xmm5, xmm9
	psrld xmm5, 31
	packusdw xmm5, xmm5
	packuswb xmm5, xmm5
	por xmm2, xmm5
	add rcx, 320
	cmp rcx, 7286
	jne .L56a21
	movdqa xmm3, xmm2
	psrld xmm3, 16
	por xmm3, xmm2
	movdqa xmm2, xmm3
	psrlw xmm2, 8
	por xmm2, xmm3
	pmovzxbq xmm2, xmm2
	xor ecx, ecx
.L56b49:
	movd xmm3, dword ptr [rcx + r15]
	pinsrd xmm3, dword ptr [rcx + r15 + 16], 1
	pinsrd xmm3, dword ptr [rcx + r15 + 32], 2
	pinsrd xmm3, dword ptr [rcx + r15 + 48], 3
	movzx edx, byte ptr [rcx + r15 + 8]
	movd xmm4, edx
	pinsrb xmm4, byte ptr [rcx + r15 + 24], 4
	pinsrb xmm4, byte ptr [rcx + r15 + 40], 8
	pinsrb xmm4, byte ptr [rcx + r15 + 56], 12
	movzx edx, byte ptr [rcx + r15 + 9]
	movd xmm5, edx
	pinsrb xmm5, byte ptr [rcx + r15 + 25], 4
	pinsrb xmm5, byte ptr [rcx + r15 + 41], 8
	pinsrb xmm5, byte ptr [rcx + r15 + 57], 12
	paddd xmm4, xmm3
	paddd xmm4, xmm5
	paddd xmm4, xmm10
	pminud xmm3, xmm0
	pcmpeqd xmm3, xmm0
	movdqa xmm5, xmm4
	pminud xmm5, xmm1
	pcmpeqd xmm5, xmm4
	por xmm5, xmm3
	pxor xmm5, xmm9
	psrld xmm5, 31
	packusdw xmm5, xmm5
	packuswb xmm5, xmm5
	por xmm2, xmm5
	add rcx, 64
	cmp rcx, 512
	jne .L56b49
	movdqa xmm0, xmm2
	psrld xmm0, 16
	por xmm0, xmm2
	movdqa xmm1, xmm0
	psrlw xmm1, 8
	por xmm1, xmm0
	movd ecx, xmm1
	mov edx, 4
.L56c26:
	mov esi, dword ptr [rdx + r14 - 4]
	movzx edi, byte ptr [rdx + r14]
	add edi, esi
	cmp r8d, esi
	seta sil
	cmp edi, ebx
	seta dil
	and dil, sil
	or cl, dil
	add rdx, 72
	cmp rdx, 1876
	jne .L56c26
	mov dword ptr [rbp - 48], r8d
	test cl, cl
	je .L56f46
	mov rcx, -2
.L56c65:
	mov word ptr [rax + rcx + 2], 2831
	add rcx, 2
	cmp rcx, 16382
	jb .L56c65
	xor r12d, r12d
.L56c7c:
	lea edi, [r12 + rbx]
	lea eax, [r12 + rbx]
	add eax, 4096
	xor ecx, ecx
	xor edx, edx
.L56c8d:
	mov esi, dword ptr [rcx + r11]
	cmp eax, esi
	seta r8b
	add esi, 14
	cmp esi, edi
	seta sil
	and sil, r8b
	or dl, sil
	add rcx, 8
	cmp rcx, 688
	jne .L56c8d
	movzx ecx, dl
	movd xmm2, ecx
	movd xmm0, eax
	pshufd xmm0, xmm0, 0
	movd xmm1, edi
	pshufd xmm1, xmm1, 0
	mov ecx, 246
.L56cd1:
	movd xmm3, dword ptr [rcx + r13 - 246]
	pinsrd xmm3, dword ptr [rcx + r13 - 166], 1
	pinsrd xmm3, dword ptr [rcx + r13 - 86], 2
	pinsrd xmm3, dword ptr [rcx + r13 - 6], 3
	movzx edx, byte ptr [rcx + r13 - 242]
	movd xmm4, edx
	pinsrb xmm4, byte ptr [rcx + r13 - 162], 4
	pinsrb xmm4, byte ptr [rcx + r13 - 82], 8
	pinsrb xmm4, byte ptr [rcx + r13 - 2], 12
	paddd xmm4, xmm3
	movzx edx, byte ptr [rcx + r13 - 241]
	movd xmm5, edx
	pinsrb xmm5, byte ptr [rcx + r13 - 161], 4
	pinsrb xmm5, byte ptr [rcx + r13 - 81], 8
	pinsrb xmm5, byte ptr [rcx + r13 - 1], 12
	movzx edx, byte ptr [rcx + r13 - 240]
	movd xmm6, edx
	pinsrb xmm6, byte ptr [rcx + r13 - 160], 1
	pinsrb xmm6, byte ptr [rcx + r13 - 80], 2
	paddd xmm5, xmm4
	pinsrb xmm6, byte ptr [rcx + r13], 3
	pcmpeqb xmm6, xmm7
	pmovsxbd xmm4, xmm6
	pand xmm4, xmm8
	paddd xmm4, xmm5
	pminud xmm3, xmm0
	pcmpeqd xmm3, xmm0
	movdqa xmm5, xmm4
	pminud xmm5, xmm1
	pcmpeqd xmm5, xmm4
	por xmm5, xmm3
	pxor xmm5, xmm9
	psrld xmm5, 31
	packusdw xmm5, xmm5
	packuswb xmm5, xmm5
	por xmm2, xmm5
	add rcx, 320
	cmp rcx, 7286
	jne .L56cd1
	movdqa xmm3, xmm2
	psrld xmm3, 16
	por xmm3, xmm2
	movdqa xmm2, xmm3
	psrlw xmm2, 8
	por xmm2, xmm3
	pmovzxbq xmm2, xmm2
	xor ecx, ecx
.L56df9:
	movd xmm3, dword ptr [rcx + r15]
	pinsrd xmm3, dword ptr [rcx + r15 + 16], 1
	pinsrd xmm3, dword ptr [rcx + r15 + 32], 2
	pinsrd xmm3, dword ptr [rcx + r15 + 48], 3
	movzx edx, byte ptr [rcx + r15 + 8]
	movd xmm4, edx
	pinsrb xmm4, byte ptr [rcx + r15 + 24], 4
	pinsrb xmm4, byte ptr [rcx + r15 + 40], 8
	pinsrb xmm4, byte ptr [rcx + r15 + 56], 12
	movzx edx, byte ptr [rcx + r15 + 9]
	movd xmm5, edx
	pinsrb xmm5, byte ptr [rcx + r15 + 25], 4
	pinsrb xmm5, byte ptr [rcx + r15 + 41], 8
	pinsrb xmm5, byte ptr [rcx + r15 + 57], 12
	paddd xmm4, xmm3
	paddd xmm4, xmm5
	paddd xmm4, xmm10
	pminud xmm3, xmm0
	pcmpeqd xmm3, xmm0
	movdqa xmm5, xmm4
	pminud xmm5, xmm1
	pcmpeqd xmm5, xmm4
	por xmm5, xmm3
	pxor xmm5, xmm9
	psrld xmm5, 31
	packusdw xmm5, xmm5
	packuswb xmm5, xmm5
	por xmm2, xmm5
	add rcx, 64
	cmp rcx, 512
	jne .L56df9
	movdqa xmm0, xmm2
	psrld xmm0, 16
	por xmm0, xmm2
	movdqa xmm1, xmm0
	psrlw xmm1, 8
	por xmm1, xmm0
	movd ecx, xmm1
	mov edx, 4
.L56ed6:
	mov esi, dword ptr [rdx + r14 - 4]
	movzx r8d, byte ptr [rdx + r14]
	add r8d, esi
	cmp eax, esi
	seta sil
	cmp r8d, edi
	seta r8b
	and r8b, sil
	or cl, r8b
	add rdx, 72
	cmp rdx, 1876
	jne .L56ed6
	test cl, cl
	je .L56f2e
	call add_game_code_page
	lea r11, [rip + hooks_data_186dc0]
	movdqa xmm10, xmmword ptr [rip + block_16b5b0]
	pcmpeqd xmm9, xmm9
	movdqa xmm8, xmmword ptr [rip + hooks_block_16b280]
	pxor xmm7, xmm7
.L56f2e:
	lea eax, [r12 + 4096]
	cmp r12d, 12288
	mov r12d, eax
	jb .L56c7c
.L56f46:
	mov edx, dword ptr [rbp - 48]
	cmp edx, dword ptr [rbp - 44]
	jb .L569c8
.L56f52:
	mov rcx, qword ptr [rbp - 64]
	inc rcx
	mov eax, dword ptr [rip + hooks_int_1e9b64]
	cmp rcx, rax
	jb .L569a8
.L56f68:
	mov ebx, 4
	lea r14, [rip + hooks_data_186dc0]
.L56f74:
	mov r15d, dword ptr [rbx + r14 - 4]
	movzx edi, byte ptr [rbx + r14]
	call select_standin_by_id
	mov rcx, qword ptr [rip + hooks_long_1e9b58]
	mov dword ptr [rcx + r15], 9727
	mov word ptr [rcx + r15 + 4], 0
	mov rcx, qword ptr [rip + hooks_long_1e9b58]
	mov qword ptr [r15 + rcx + 6], rax
	add rbx, 8
	cmp rbx, 692
	jne .L56f74
	xor ebx, ebx
	lea r14, [rip + hooks_data_187ab0]
	mov r13, qword ptr [rbp - 56]
.L56fc0:
	cmp byte ptr [rbx + r14 + 4], 0
	jne .L56fd3
	lea rdi, [r14 + rbx]
	xor esi, esi
	call install_function_standin
.L56fd3:
	add rbx, 80
	cmp rbx, 7040
	jne .L56fc0
	mov ebx, 5
	lea r12, [rip + hooks_data_189630]
.L56fec:
	lea rsi, [r12 + rbx]
	mov r14d, dword ptr [rbx + r12 - 5]
	mov rdi, r14
	add rdi, r13
	movzx r15d, byte ptr [rbx + r12 - 1]
	mov rdx, r15
	call memcpy_import
	mov edi, r14d
	mov esi, r15d
	call add_patched_game_range
	add rbx, 72
	cmp rbx, 1877
	jne .L56fec
	xor ebx, ebx
	lea r14, [rip + hooks_data_1878b0]
.L5702a:
	lea rdi, [r14 + rbx]
	call write_jump_standin
	add rbx, 16
	cmp rbx, 512
	jne .L5702a
	xor eax, eax
	mov qword ptr [r13 + 179662392], rax
	mov dword ptr [r13 + 179555712], 4294967295
	pxor xmm0, xmm0
	movdqu xmmword ptr [r13 + 180054272], xmm0
	mov qword ptr [r13 + 180057504], rax
	mov qword ptr [r13 + 180054296], rax
	call get_standin_descriptor_table
	mov qword ptr [r13 + 179777032], rax
	pxor xmm0, xmm0
	movdqu xmmword ptr [r13 + 179846840], xmm0
	mov edi, 179662392
	mov esi, 8
	call add_patched_game_range
	mov edi, 179555712
	mov esi, 4
	call add_patched_game_range
	mov edi, 180054272
	mov esi, 16
	call add_patched_game_range
	mov edi, 180054296
	mov esi, 8
	call add_patched_game_range
	mov edi, 179777032
	mov esi, 8
	call add_patched_game_range
	mov edi, 179846840
	mov esi, 16
	call add_patched_game_range
	mov edi, 179593536
	mov esi, 1040
	call add_patched_game_range
	mov edi, 180150648
	mov esi, 8
	call add_patched_game_range
	mov edi, 180150704
	mov esi, 8
	call add_patched_game_range
	mov edi, 180085480
	mov esi, 8
	call add_patched_game_range
	mov edi, 180086984
	mov esi, 8
	call add_patched_game_range
	mov edi, 179127520
	mov esi, 32
	call add_patched_game_range
	mov rdi, r13
	call init_game_lock_field
	mov rdi, r13
	call set_up_game_image_addresses
	mov rdi, r13
	call init_script_hook_fields
	mov rdi, r13
	call set_player_base
	mov rdi, r13
	call set_game_base_pointers
	mov rdi, r13
	call init_pad_action_patches
	mov rdi, r13
	call init_frame_timer_field
	mov rdi, r13
	call watch_script_weather
	mov rdi, r13
	call set_menu_hook_base
	mov rdi, r13
	call set_pose_base
	mov rdi, r13
	call set_game_image_copy
.L57194:
	test r13, r13
	setne al
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_pc_function_image, . - build_pc_function_image
.endif

// Picks the replacement function for an id across several tables.
.ifndef FROM_C_select_standin_by_id
	.section .text.select_standin_by_id,"ax",@progbits
	.globl select_standin_by_id
	.type select_standin_by_id,@function
select_standin_by_id:
	push rbp
	mov rbp, rsp
	cmp dil, 72
	jb .L571d8
	movzx eax, dil
	add eax, -73
	cmp eax, 6
	ja .L57223
	lea rcx, [rip + jpt_571CD]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rax, [rip + cpp_frame_handler_stub_a]
	jmp .L57251
.L571d8:
	cmp dil, 22
	ja .L571e8
	movzx edi, dil
	pop rbp
	jmp get_low_standin_by_id
.L571e8:
	cmp dil, 25
	ja .L571f8
	movzx edi, dil
	pop rbp
	jmp get_frame_handler_standin
.L571f8:
	cmp dil, 29
	ja .L5722c
	movzx edi, dil
	pop rbp
	jmp get_frame_standin_by_id
	lea rax, [rip + inside_57370]
	jmp .L57251
	lea rax, [rip + inside_57358]
	jmp .L57251
	lea rax, [rip + inside_57364]
	jmp .L57251
.L57223:
	lea rax, [rip + inside_57394]
	jmp .L57251
.L5722c:
	cmp dil, 53
	jne .L57253
	pop rbp
	jmp get_name_lookup_standin
	lea rax, [rip + cpp_frame_handler_stub_b]
	jmp .L57251
	lea rax, [rip + inside_5737c]
	jmp .L57251
	lea rax, [rip + inside_57388]
.L57251:
	pop rbp
	ret
.L57253:
	cmp dil, 70
	jb .L57263
.L57259:
	movzx edi, dil
	pop rbp
	jmp get_replacement_native_function
.L57263:
	cmp dil, 68
	jb .L57273
	movzx edi, dil
	pop rbp
	jmp get_release_standin
.L57273:
	cmp dil, 63
	jb .L57283
	movzx edi, dil
	pop rbp
	jmp get_standin_function_by_id
.L57283:
	cmp dil, 62
	jne .L5728f
	pop rbp
	jmp get_world_get_near_standin
.L5728f:
	cmp dil, 57
	jb .L5729f
	movzx edi, dil
	pop rbp
	jmp get_pose_standin_by_id
.L5729f:
	cmp dil, 54
	jb .L57259
	movzx edi, dil
	pop rbp
	jmp get_lock_standin_by_id
	.size select_standin_by_id, . - select_standin_by_id
.endif

// Writes a relative offset for a stand-in and records the changed range.
.ifndef FROM_C_write_jump_standin
	.section .text.write_jump_standin,"ax",@progbits
	.globl write_jump_standin
	.type write_jump_standin,@function
write_jump_standin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov ebx, dword ptr [rdi]
	lea r12, [rdi + 4]
	movzx eax, byte ptr [rdi + 8]
	movzx ecx, byte ptr [rdi + 9]
	add eax, ebx
	lea r13d, [rcx + rax]
	add r13d, 4
	mov rdi, rbx
	add rdi, qword ptr [rip + hooks_long_1e9b58]
	mov r15d, r13d
	sub r15d, ebx
	xor esi, esi
	mov rdx, r15
	call memset
	mov rax, qword ptr [rip + hooks_long_1e9b58]
	mov edi, dword ptr [r14]
	add rdi, rax
	movzx edx, byte ptr [r14 + 8]
	mov rsi, r12
	call memcpy_import
	mov rax, qword ptr [rip + hooks_long_1e9b58]
	mov ecx, dword ptr [r14]
	mov edx, dword ptr [r14 + 12]
	add rcx, rax
	movzx eax, byte ptr [r14 + 8]
	sub edx, r13d
	mov dword ptr [rax + rcx], edx
	mov edi, ebx
	mov esi, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp add_patched_game_range
	.size write_jump_standin, . - write_jump_standin
.endif

// Stand-in that returns zero.
.ifndef FROM_C_standin_return_zero
	.section .text.standin_return_zero,"ax",@progbits
	.globl standin_return_zero
	.type standin_return_zero,@function
standin_return_zero:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size standin_return_zero, . - standin_return_zero
.endif

// Decrements a reference count and calls on when it reaches zero.
.ifndef FROM_C_release_reference_count
	.section .text.release_reference_count,"ax",@progbits
	.globl release_reference_count
	.type release_reference_count,@function
release_reference_count:
	dec dword ptr [rdi + 16]
	.byte 0x74,0x01
	ret
	.size release_reference_count, . - release_reference_count
.endif

// Looks up function 69 and calls it for the object.
.ifndef FROM_C_call_release_function
	.section .text.call_release_function,"ax",@progbits
	.globl call_release_function
	.type call_release_function,@function
call_release_function:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov edi, 69
	call get_release_standin
	mov rcx, rbx
	call rax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size call_release_function, . - call_release_function
.endif

// Copies a 32-bit value if the destination is given.
.ifndef FROM_C_copy_dword_if_destination
	.section .text.copy_dword_if_destination,"ax",@progbits
	.globl copy_dword_if_destination
	.type copy_dword_if_destination,@function
copy_dword_if_destination:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L573dd
	mov eax, dword ptr [rsi]
	mov dword ptr [rdi], eax
.L573dd:
	pop rbp
	ret
	.size copy_dword_if_destination, . - copy_dword_if_destination
.endif

// Copies 16 bytes if the destination is given.
.ifndef FROM_C_copy_16_bytes_if_set
	.section .text.copy_16_bytes_if_set,"ax",@progbits
	.globl copy_16_bytes_if_set
	.type copy_16_bytes_if_set,@function
copy_16_bytes_if_set:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L573ee
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rdi], xmm0
.L573ee:
	pop rbp
	ret
	.size copy_16_bytes_if_set, . - copy_16_bytes_if_set
.endif

// Copies a 20-byte value if the destination is given.
.ifndef FROM_C_copy_20_bytes_if_set
	.section .text.copy_20_bytes_if_set,"ax",@progbits
	.globl copy_20_bytes_if_set
	.type copy_20_bytes_if_set,@function
copy_20_bytes_if_set:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L57405
	mov eax, dword ptr [rsi + 16]
	mov dword ptr [rdi + 16], eax
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rdi], xmm0
.L57405:
	pop rbp
	ret
	.size copy_20_bytes_if_set, . - copy_20_bytes_if_set
.endif

// Looks up function 41 and calls it with reordered arguments.
.ifndef FROM_C_call_original_function_41
	.section .text.call_original_function_41,"ax",@progbits
	.globl call_original_function_41
	.type call_original_function_41,@function
call_original_function_41:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov ebx, esi
	mov r14, rdi
	mov edi, 41
	call get_replacement_native_function
	mov rcx, r14
	mov edx, ebx
	mov r8b, 2
	call rax
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size call_original_function_41, . - call_original_function_41
.endif

// Looks up function 45 and calls it with a dereferenced value.
.ifndef FROM_C_call_original_function_45
	.section .text.call_original_function_45,"ax",@progbits
	.globl call_original_function_45
	.type call_original_function_45,@function
call_original_function_45:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov edi, 45
	call get_replacement_native_function
	mov ecx, dword ptr [rbx]
	call rax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size call_original_function_45, . - call_original_function_45
.endif

// Stand-in that does nothing.
.ifndef FROM_C_standin_do_nothing_a
	.section .text.standin_do_nothing_a,"ax",@progbits
	.globl standin_do_nothing_a
	.type standin_do_nothing_a,@function
standin_do_nothing_a:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size standin_do_nothing_a, . - standin_do_nothing_a
.endif

// Returns the address of a static table used when building the image.
.ifndef FROM_C_get_standin_descriptor_table
	.section .text.get_standin_descriptor_table,"ax",@progbits
	.globl get_standin_descriptor_table
	.type get_standin_descriptor_table,@function
get_standin_descriptor_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + data_189d80]
	pop rbp
	ret
	.size get_standin_descriptor_table, . - get_standin_descriptor_table
.endif

// Returns the address of the worldGetNear replacement.
.ifndef FROM_C_get_world_get_near_standin
	.section .text.get_world_get_near_standin,"ax",@progbits
	.globl get_world_get_near_standin
	.type get_world_get_near_standin,@function
get_world_get_near_standin:
	push rbp
	mov rbp, rsp
	lea rax, [rip + get_nearby_world_entities]
	pop rbp
	ret
	int3
	.size get_world_get_near_standin, . - get_world_get_near_standin
.endif

// Points at a lock-like field in the game image and clears it.
.ifndef FROM_C_init_game_lock_field
	.section .text.init_game_lock_field,"ax",@progbits
	.globl init_game_lock_field
	.type init_game_lock_field,@function
init_game_lock_field:
	push rbp
	mov rbp, rsp
	lea rax, [rdi + 179127520]
	mov qword ptr [rip + hooks_long_2a89a0], rax
	movabs rax, -4294967296
	mov qword ptr [rdi + 179127520], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 179127528], xmm0
	mov qword ptr [rdi + 179127544], 0
	pop rbp
	ret
	.size init_game_lock_field, . - init_game_lock_field
.endif

// Unsure: clears a flag that was set while the watched lock was held.
.ifndef FROM_C_clear_menu_busy_flag
	.section .text.clear_menu_busy_flag,"ax",@progbits
	.globl clear_menu_busy_flag
	.type clear_menu_busy_flag,@function
clear_menu_busy_flag:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + hooks_byte_2a89a8], 1
	jne .L57713
	mov byte ptr [rip + hooks_byte_2a89a8], 0
	mov eax, GAME_401000
	mov edi, GAME_EAB6F10
	pop rbp
	jmp rax
.L57713:
	pop rbp
	ret
	.size clear_menu_busy_flag, . - clear_menu_busy_flag
.endif

// Unsure: continues only when the watched lock is held and not yet flagged.
.ifndef FROM_C_check_lock_free_to_flag
	.section .text.check_lock_free_to_flag,"ax",@progbits
	.globl check_lock_free_to_flag
	.type check_lock_free_to_flag,@function
check_lock_free_to_flag:
	mov rax, qword ptr [rip + hooks_long_2a89a0]
	test rax, rax
	.byte 0x74,0x30
	cmp dword ptr [rax + 16], 0
	.byte 0x7e,0x2a
	test byte ptr [rip + hooks_byte_2a89a8], 1
	.byte 0x75,0x21
	.size check_lock_free_to_flag, . - check_lock_free_to_flag
.endif

// Sets the flag when the game is ready.
.ifndef FROM_C_flag_lock_if_game_ready
	.section .text.flag_lock_if_game_ready,"ax",@progbits
	.globl flag_lock_if_game_ready
	.type flag_lock_if_game_ready,@function
flag_lock_if_game_ready:
	push rbp
	mov rbp, rsp
	call is_on_script_thread
	test al, al
	pop rbp
	je .L57751
	mov byte ptr [rip + hooks_byte_2a89a8], 1
	mov eax, GAME_401050
	mov edi, GAME_EAB6F10
	jmp rax
	.globl inside_57751
inside_57751:
.L57751:
	ret
	.size flag_lock_if_game_ready, . - flag_lock_if_game_ready
.endif

// Returns one of two release routines by function id.
.ifndef FROM_C_get_release_standin
	.section .text.get_release_standin,"ax",@progbits
	.globl get_release_standin
	.type get_release_standin,@function
get_release_standin:
	push rbp
	mov rbp, rsp
	cmp edi, 68
	lea rcx, [rip + inside_5776e]
	lea rax, [rip + inside_5777a]
	cmove rax, rcx
	pop rbp
	ret
	int3
	.globl inside_5776e
inside_5776e:
	lea rax, [rip + enter_game_lock_standin]
	jmp inside_434d7
	.globl inside_5777a
inside_5777a:
	lea rax, [rip + reset_game_lock_standin]
	jmp inside_434d7
	.size get_release_standin, . - get_release_standin
.endif

// Stand-in that takes a recursive lock owned by the current thread.
.ifndef FROM_C_enter_game_lock_standin
	.section .text.enter_game_lock_standin,"ax",@progbits
	.globl enter_game_lock_standin
	.type enter_game_lock_standin,@function
enter_game_lock_standin:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L577f4
	mov rbx, rdi
	mov eax, dword ptr [rdi + 16]
	test eax, eax
	jg .L577bb
	mov dword ptr [rbx + 16], 0
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shl rax, 32
	or rax, 1
	mov qword ptr [rbx], rax
	mov eax, dword ptr [rbx + 16]
.L577bb:
	inc eax
	mov dword ptr [rbx + 16], eax
	cmp qword ptr [rip + hooks_long_2a89a0], rbx
	jne .L577f4
	test byte ptr [rip + hooks_byte_2a89a8], 1
	jne .L577f4
	call is_on_script_thread
	test al, al
	je .L577f4
	mov byte ptr [rip + hooks_byte_2a89a8], 1
	mov eax, GAME_401050
	mov edi, GAME_EAB6F10
	add rsp, 8
	pop rbx
	pop rbp
	jmp rax
.L577f4:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size enter_game_lock_standin, . - enter_game_lock_standin
.endif

// Stand-in that resets a lock to its free value and clears the flag.
.ifndef FROM_C_reset_game_lock_standin
	.section .text.reset_game_lock_standin,"ax",@progbits
	.globl reset_game_lock_standin
	.type reset_game_lock_standin,@function
reset_game_lock_standin:
	push rbp
	mov rbp, rsp
	movabs rax, -4294967296
	mov qword ptr [rdi], rax
	cmp qword ptr [rip + hooks_long_2a89a0], rdi
	jne .L57832
	test byte ptr [rip + hooks_byte_2a89a8], 1
	je .L57832
	mov byte ptr [rip + hooks_byte_2a89a8], 0
	mov eax, GAME_401000
	mov edi, GAME_EAB6F10
	pop rbp
	jmp rax
.L57832:
	pop rbp
	ret
	.size reset_game_lock_standin, . - reset_game_lock_standin
.endif

// Returns the stand-in for function ids 54 to 56.
.ifndef FROM_C_get_lock_standin_by_id
	.section .text.get_lock_standin_by_id,"ax",@progbits
	.globl get_lock_standin_by_id
	.type get_lock_standin_by_id,@function
get_lock_standin_by_id:
	push rbp
	mov rbp, rsp
	cmp edi, 54
	je .L57874
	cmp edi, 56
	je .L5786b
	cmp edi, 55
	jne .L5787d
	lea rax, [rip + inside_5788e]
	jmp .L5787f
.L5786b:
	lea rax, [rip + inside_5789a]
	jmp .L5787f
.L57874:
	lea rax, [rip + inside_57882]
	jmp .L5787f
.L5787d:
	xor eax, eax
.L5787f:
	pop rbp
	ret
	int3
	.globl inside_57882
inside_57882:
	lea rax, [rip + load_screen_layout_with_changes]
	jmp inside_434d7
	.globl inside_5788e
inside_5788e:
	lea rax, [rip + call_original_menu_choice]
	jmp inside_434d7
	.globl inside_5789a
inside_5789a:
	lea rax, [rip + standin_return_zero_b]
	jmp inside_434d7
	.size get_lock_standin_by_id, . - get_lock_standin_by_id
.endif

// Runs the range check only when the game base is set.
.ifndef FROM_C_is_range_in_menu_fields_if_set
	.section .text.is_range_in_menu_fields_if_set,"ax",@progbits
	.globl is_range_in_menu_fields_if_set
	.type is_range_in_menu_fields_if_set,@function
is_range_in_menu_fields_if_set:
	cmp qword ptr [rip + long_2a89b0], 0
	.byte 0x74,0x69
	.size is_range_in_menu_fields_if_set, . - is_range_in_menu_fields_if_set
.endif

// Tells whether a range lies inside one of three watched game fields.
.ifndef FROM_C_is_range_in_menu_fields
	.section .text.is_range_in_menu_fields,"ax",@progbits
	.globl is_range_in_menu_fields
	.type is_range_in_menu_fields,@function
is_range_in_menu_fields:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call are_web_page_hooks_available
	test al, al
	je .L5791c
	lea rcx, [rbx + r14]
	mov rdx, qword ptr [rip + long_2a89b0]
	xor esi, esi
	lea rdi, [rip + hooks_data_189e80]
.L578da:
	cmp rbx, 33
	setae al
	mov r8d, dword ptr [rsi + rdi]
	lea r9, [rdx + r8]
	cmp r9, r14
	seta r9b
	or r9b, al
	lea rax, [rdx + r8]
	add rax, 32
	cmp rcx, rax
	seta al
	or al, r9b
	cmp al, 1
	jne .L57915
	lea r8, [rsi + 4]
	cmp rsi, 8
	mov rsi, r8
	jne .L578da
.L57915:
	xor al, 1
	jmp .L5791e
	.globl inside_57919
inside_57919:
	xor eax, eax
	ret
.L5791c:
	xor eax, eax
.L5791e:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_range_in_menu_fields, . - is_range_in_menu_fields
.endif

// Stand-in that returns zero.
.ifndef FROM_C_standin_return_zero_b
	.section .text.standin_return_zero_b,"ax",@progbits
	.globl standin_return_zero_b
	.type standin_return_zero_b,@function
standin_return_zero_b:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size standin_return_zero_b, . - standin_return_zero_b
.endif

// Returns a function from a table by id.
.ifndef FROM_C_get_low_standin_by_id
	.section .text.get_low_standin_by_id,"ax",@progbits
	.globl get_low_standin_by_id
	.type get_low_standin_by_id,@function
get_low_standin_by_id:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rcx, [rip + hooks_data_1ea070]
	mov rax, qword ptr [rcx + 8*rax]
	pop rbp
	ret
	int3
	lea rax, [rip + standin_do_nothing_b]
	jmp inside_434d7
	lea rax, [rip + count_audio_devices_type_one]
	jmp inside_434d7
	lea rax, [rip + standin_return_zero_d]
	jmp inside_434d7
	lea rax, [rip + count_audio_devices_type_zero]
	jmp inside_434d7
	lea rax, [rip + count_all_audio_devices]
	jmp inside_434d7
	lea rax, [rip + has_audio_device_query]
	jmp inside_434d7
	lea rax, [rip + get_interface_by_id]
	jmp inside_434d7
	lea rax, [rip + standin_do_nothing_c]
	jmp inside_434d7
	.size get_low_standin_by_id, . - get_low_standin_by_id
.endif

// Stand-in that returns zero.
.ifndef FROM_C_standin_return_zero_c
	.section .text.standin_return_zero_c,"ax",@progbits
	.globl standin_return_zero_c
	.type standin_return_zero_c,@function
standin_return_zero_c:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	lea rax, [rip + find_audio_device_by_id]
	jmp inside_434d7
	lea rax, [rip + read_device_record_if_set]
	jmp inside_434d7
	lea rax, [rip + get_device_record_value]
	jmp inside_434d7
	lea rax, [rip + start_sound_by_id]
	jmp inside_434d7
	.size standin_return_zero_c, . - standin_return_zero_c
.endif

// Stand-in that does nothing.
.ifndef FROM_C_standin_do_nothing_b
	.section .text.standin_do_nothing_b,"ax",@progbits
	.globl standin_do_nothing_b
	.type standin_do_nothing_b,@function
standin_do_nothing_b:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size standin_do_nothing_b, . - standin_do_nothing_b
.endif

// Stand-in that returns zero.
.ifndef FROM_C_standin_return_zero_d
	.section .text.standin_return_zero_d,"ax",@progbits
	.globl standin_return_zero_d
	.type standin_return_zero_d,@function
standin_return_zero_d:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size standin_return_zero_d, . - standin_return_zero_d
.endif

// Stand-in that does nothing.
.ifndef FROM_C_standin_do_nothing_c
	.section .text.standin_do_nothing_c,"ax",@progbits
	.globl standin_do_nothing_c
	.type standin_do_nothing_c,@function
standin_do_nothing_c:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size standin_do_nothing_c, . - standin_do_nothing_c
.endif

// Stand-in that does nothing.
.ifndef FROM_C_standin_do_nothing_d
	.section .text.standin_do_nothing_d,"ax",@progbits
	.globl standin_do_nothing_d
	.type standin_do_nothing_d,@function
standin_do_nothing_d:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size standin_do_nothing_d, . - standin_do_nothing_d
.endif

// Stand-in that does nothing.
.ifndef FROM_C_standin_do_nothing_e
	.section .text.standin_do_nothing_e,"ax",@progbits
	.globl standin_do_nothing_e
	.type standin_do_nothing_e,@function
standin_do_nothing_e:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size standin_do_nothing_e, . - standin_do_nothing_e
.endif

// Stand-in that does nothing.
.ifndef FROM_C_standin_do_nothing_f
	.section .text.standin_do_nothing_f,"ax",@progbits
	.globl standin_do_nothing_f
	.type standin_do_nothing_f,@function
standin_do_nothing_f:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size standin_do_nothing_f, . - standin_do_nothing_f
.endif

// Stand-in that returns zero.
.ifndef FROM_C_standin_return_zero_e
	.section .text.standin_return_zero_e,"ax",@progbits
	.globl standin_return_zero_e
	.type standin_return_zero_e,@function
standin_return_zero_e:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size standin_return_zero_e, . - standin_return_zero_e
.endif

// Checks and indexes the table of PC game functions, marking switched-off rows.
.ifndef FROM_C_load_pc_function_table
	.section .text.load_pc_function_table,"ax",@progbits
	.globl load_pc_function_table
	.type load_pc_function_table,@function
load_pc_function_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, r8
	mov r12, rcx
	mov r14, rsi
	mov rbx, rdi
	mov qword ptr [rip + hooks_long_2ad250], 0
	mov qword ptr [rip + hooks_long_2ad258], rdx
	xor r13d, r13d
	mov dword ptr [rip + hooks_int_2ad260], r13d
	lea rdi, [rip + hooks_data_2ad270]
	mov edx, 114688
	xor esi, esi
	call memset
	mov dword ptr [rip + hooks_int_2c9288], r13d
	test r15, r15
	jle .L5983c
	add r15, r12
	lea rax, [rip + hooks_int_2c9290]
	movabs rcx, 8800387990016
.L59756:
	movzx edx, byte ptr [r12]
	cmp rdx, 43
	ja .L5976f
	bt rcx, rdx
	jae .L5976f
	inc r12
	cmp r12, r15
	jb .L59756
.L5976f:
	mov rdx, r15
	sub rdx, r12
	cmp rdx, 2
	jl .L59797
	cmp byte ptr [r12], 48
	jne .L59797
	mov dl, byte ptr [r12 + 1]
	and dl, -33
	xor esi, esi
	cmp dl, 88
	sete sil
	lea r12, [r12 + 2*rsi]
.L59797:
	cmp r12, r15
	jae .L597eb
	mov edi, r15d
	sub edi, r12d
	lea rdx, [r12 + r15]
	sub rdx, r12
	mov r9, r15
	sub r9, r12
	xor r8d, r8d
	xor esi, esi
.L597b4:
	mov r10b, byte ptr [r12 + r8]
	lea r11d, [r10 - 48]
	cmp r11b, 10
	jb .L597d7
	or r10b, 32
	lea r11d, [r10 - 97]
	cmp r11b, 5
	ja .L597f0
	add r10b, -87
	mov r11d, r10d
.L597d7:
	movzx r10d, r11b
	shl esi, 4
	or esi, r10d
	inc r8
	cmp r9, r8
	jne .L597b4
	jmp .L597f9
.L597eb:
	mov rdx, r12
	jmp .L5981d
.L597f0:
	add r12, r8
	mov edi, r8d
	mov rdx, r12
.L597f9:
	dec edi
	cmp edi, 7
	ja .L5981d
	cmp r13d, 511
	jg .L5981d
	movsxd rdi, r13d
	lea r8d, [r13 + 1]
	mov dword ptr [rip + hooks_int_2c9288], r8d
	mov dword ptr [rax + 4*rdi], esi
	mov r13d, r8d
.L5981d:
	cmp rdx, r15
	jae .L59830
	lea r12, [rdx + 1]
	cmp byte ptr [rdx], 10
	mov rdx, r12
	jne .L5981d
	jmp .L59833
.L59830:
	mov r12, rdx
.L59833:
	cmp r12, r15
	jb .L59756
.L5983c:
	xor eax, eax
	test rbx, rbx
	je .L598c0
	cmp r14, 24
	jb .L598c0
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [rip + hooks_block_2c9270], xmm0
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [rip + hooks_long_2c9280], rax
	xor eax, eax
	cmp dword ptr [rip + hooks_block_2c9270], 827474768
	jne .L598c0
	mov ecx, dword ptr [rip + hooks_data_2c9278]
	test ecx, ecx
	je .L598c0
	mov edx, dword ptr [rip + hooks_data_2c9274]
	add edx, 63
	shr edx, 6
	xor eax, eax
	cmp ecx, edx
	jne .L598c0
	mov edx, dword ptr [rip + hooks_data_2c927c]
	shl rdx, 4
	lea rcx, [rdx + 8*rcx]
	add rcx, 24
	mov edx, dword ptr [rip + hooks_long_2c9280]
	cmp rcx, rdx
	jne .L598c0
	mov eax, dword ptr [rip + hooks_data_2c9284]
	add rcx, rax
	cmp rcx, r14
	jne .L598be
	mov qword ptr [rip + hooks_long_2ad250], rbx
	mov al, 1
	jmp .L598c0
.L598be:
	xor eax, eax
.L598c0:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_pc_function_table, . - load_pc_function_table
.endif

// Searches the table for a PC offset and returns its console address and name.
.ifndef FROM_C_find_pc_function_row
	.section .text.find_pc_function_row,"ax",@progbits
	.globl find_pc_function_row
	.type find_pc_function_row,@function
find_pc_function_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov rax, qword ptr [rip + hooks_long_2ad250]
	test rax, rax
	je .L59b1d
	cmp dword ptr [rax + 24], edi
	ja .L59b1d
	mov ecx, dword ptr [rip + hooks_data_2c9278]
	xor edx, edx
	cmp ecx, 2
	mov qword ptr [rbp - 56], rsi
	jb .L59934
	xor r8d, r8d
.L59909:
	lea r9d, [r8 + rcx]
	shr r9d
	cmp dword ptr [rax + 8*r9 + 24], edi
	ja .L5991c
	mov r8d, r9d
	jmp .L5991f
.L5991c:
	mov ecx, r9d
.L5991f:
	mov r9d, ecx
	sub r9d, r8d
	cmp r9d, 1
	ja .L59909
	mov ecx, r8d
	shl rcx, 3
	jmp .L59936
.L59934:
	xor ecx, ecx
.L59936:
	mov r8, qword ptr [rax + rcx + 24]
	mov r11, r8
	shr r11, 32
	mov ecx, dword ptr [rip + hooks_long_2c9280]
	add rcx, rax
	mov eax, dword ptr [rip + hooks_data_2c927c]
	mov dword ptr [rbp - 44], eax
	shl eax, 4
	add r11, rcx
	mov ebx, dword ptr [rip + hooks_data_2c9284]
	add rbx, rcx
	sub rcx, rax
	mov qword ptr [rbp - 64], rcx
	xor esi, esi
.L5996c:
	xor eax, eax
	cmp r11, rbx
	jae .L59b1f
	cmp r8d, edi
	ja .L59b1f
	lea r15, [r11 + 1]
	xor r14d, r14d
	mov eax, 0
	cmp r15, rbx
	jae .L599ca
	lea r12, [r11 + 2]
	xor eax, eax
	xor ecx, ecx
.L59999:
	mov r9d, eax
	mov r15, r12
	movzx r12d, byte ptr [r12 - 1]
	mov eax, r12d
	and eax, 127
	shl eax, cl
	or eax, r9d
	test r12b, r12b
	jns .L599ca
	cmp r15, rbx
	jae .L599ca
	lea r9d, [rcx + 7]
	lea r12, [r15 + 1]
	cmp ecx, 27
	mov ecx, r9d
	jbe .L59999
.L599ca:
	mov r13b, byte ptr [r11]
	mov r12d, r13d
	and r12b, 3
	cmp r12b, 3
	je .L59a7b
	xor r14d, r14d
	cmp r15, rbx
	jae .L59a25
	inc r15
	xor r11d, r11d
	mov r9, r15
	xor ecx, ecx
.L599f1:
	mov r10d, r11d
	mov r15, r9
	movzx r9d, byte ptr [r9 - 1]
	mov r11d, r9d
	and r11d, 127
	shl r11d, cl
	or r11d, r10d
	test r9b, r9b
	jns .L59a28
	cmp r15, rbx
	jae .L59a28
	lea r10d, [rcx + 7]
	lea r9, [r15 + 1]
	cmp ecx, 27
	mov ecx, r10d
	jbe .L599f1
	jmp .L59a28
.L59a25:
	xor r11d, r11d
.L59a28:
	mov ecx, r11d
	shr ecx
	and r11d, 1
	neg r11d
	xor r11d, ecx
	add esi, r11d
	cmp r15, rbx
	jae .L59a7b
	inc r15
	xor r14d, r14d
	xor ecx, ecx
.L59a47:
	mov r9d, r14d
	mov r11, r15
	movzx r10d, byte ptr [r15 - 1]
	mov r14d, r10d
	and r14d, 127
	shl r14d, cl
	or r14d, r9d
	test r10b, r10b
	jns .L59a7e
	cmp r11, rbx
	jae .L59a7e
	lea r9d, [rcx + 7]
	lea r15, [r11 + 1]
	cmp ecx, 27
	mov ecx, r9d
	jbe .L59a47
	jmp .L59a7e
.L59a7b:
	mov r11, r15
.L59a7e:
	add r8d, eax
	cmp r8d, edi
	je .L59a96
	inc edx
	cmp edx, 64
	jne .L5996c
	jmp .L59b1d
.L59a96:
	mov eax, r13d
	shr al, 2
	and al, 7
	shr r13b, 5
	xorps xmm0, xmm0
	mov rcx, qword ptr [rbp - 56]
	movups xmmword ptr [rcx], xmm0
	mov qword ptr [rcx + 16], 0
	mov dword ptr [rcx + 24], edi
	mov byte ptr [rcx + 28], r12b
	mov byte ptr [rcx + 29], al
	mov byte ptr [rcx + 30], r13b
	mov byte ptr [rcx + 31], 0
	mov al, 1
	cmp r12b, 3
	je .L59b1f
	cmp r14d, dword ptr [rbp - 44]
	jae .L59b1d
	mov rdx, qword ptr [rbp - 56]
	lea rdi, [rdx + 8]
	shl r14d, 4
	mov rcx, qword ptr [rbp - 64]
	mov rax, qword ptr [rcx + r14]
	mov rcx, qword ptr [rcx + r14 + 7]
	mov qword ptr [rdx + 15], rcx
	mov qword ptr [rdx + 8], rax
	mov rax, qword ptr [rip + hooks_long_2ad258]
	mov ecx, esi
	shl rcx, 4
	add rax, rcx
	add rax, -4194304
	mov qword ptr [rdx], rax
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp is_likely_hex_or_code_name
.L59b1d:
	xor eax, eax
.L59b1f:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_pc_function_row, . - find_pc_function_row
.endif

// Decides which console function serves a mod's call into PC code, logging once.
.ifndef FROM_C_resolve_pc_game_call
	.section .text.resolve_pc_game_call,"ax",@progbits
	.globl resolve_pc_game_call
	.type resolve_pc_game_call,@function
resolve_pc_game_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 80], rsi
	mov ebx, edi
	mov eax, edi
	shr eax, 4
	imul r15d, eax, 2654435761
	shr r15d, 21
	mov r14d, 2048
	lea r8, [rip + hooks_data_2ad270]
.L59b66:
	mov r15d, r15d
	imul r13, r15, 56
	lea r12, [r8 + r13]
	mov eax, dword ptr [r13 + r8]
	test eax, eax
	jne .L59b9a
	mov edi, ebx
	lea rsi, [rbp - 112]
	call find_pc_function_row
	test al, al
	je .L59bad
	xor eax, eax
	lock
	cmpxchg dword ptr [r12], ebx
	je .L59bd7
	lea r8, [rip + hooks_data_2ad270]
.L59b9a:
	cmp eax, ebx
	je .L59bb5
	inc r15d
	and r15d, 2047
	dec r14d
	jne .L59b66
.L59bad:
	xor r14d, r14d
	jmp .L59fa6
.L59bb5:
	mov eax, dword ptr [r13 + r8 + 4]
	test eax, eax
	jne .L59cac
	lea rax, [r8 + r13]
	add rax, 4
.L59bca:
	pause
	mov ecx, dword ptr [rax]
	test ecx, ecx
	je .L59bca
	jmp .L59cac
.L59bd7:
	movups xmm0, xmmword ptr [rbp - 112]
	movups xmm1, xmmword ptr [rbp - 96]
	lea r8, [rip + hooks_data_2ad270]
	movups xmmword ptr [r13 + r8 + 24], xmm1
	movups xmmword ptr [r13 + r8 + 8], xmm0
	mov eax, dword ptr [rip + hooks_int_2c9288]
	test eax, eax
	jle .L59c27
	mov cl, 1
	cmp dword ptr [rip + hooks_int_2c9290], ebx
	je .L59c34
	lea rcx, [rax - 1]
	xor edx, edx
	lea rsi, [rip + hooks_int_2c9290]
.L59c13:
	cmp rcx, rdx
	je .L59c2b
	lea rdi, [rdx + 1]
	cmp dword ptr [rsi + 4*rdx + 4], ebx
	mov rdx, rdi
	jne .L59c13
	jmp .L59c2e
.L59c27:
	xor ecx, ecx
	jmp .L59c34
.L59c2b:
	mov rdi, rax
.L59c2e:
	cmp rdi, rax
	setb cl
.L59c34:
	lea r14, [r8 + r13]
	add r14, 40
	mov byte ptr [r14], cl
	mov dword ptr [r14 - 36], 1
	lock
	inc dword ptr [rip + hooks_int_2ad260]
	cmp dword ptr [rip + long_203d40], 0
	je .L59c81
	mov r15, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	lea r8, [rip + hooks_data_2ad270]
	cmp r15, rax
	jne .L59c81
	mov eax, dword ptr [rip + long_203d40]
	movzx eax, al
	sub eax, 1
	jae .L59ed6
.L59c81:
	lea rsi, [rip + aAMod]
.L59c88:
	cmp byte ptr [r14], 0
	je .L59e8c
	mov edx, dword ptr [r13 + r8 + 32]
	lea rdi, [rip + aSCallsXOfThePc]
	xor eax, eax
	call write_log_line_cc1cc
.L59ca5:
	lea r8, [rip + hooks_data_2ad270]
.L59cac:
	lock
	inc qword ptr [r13 + r8 + 48]
	mov r14d, 1
	cmp byte ptr [r13 + r8 + 40], 0
	jne .L59fa6
	cmp byte ptr [r13 + r8 + 36], 3
	je .L59fa6
	mov r14b, byte ptr [r13 + r8 + 16]
	test r14b, r14b
	je .L59e6c
	add qword ptr [rbp - 64], -32
	xor ecx, ecx
.L59ce5:
	cmp rcx, 4
	mov rax, qword ptr [rbp - 64]
	cmovb rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 56], rcx
	mov r15, qword ptr [rax + 8*rcx]
	movsx esi, r14b
	mov edx, 5
	lea rdi, [rip + aHv0x]
	call snprintf
	mov qword ptr [rbp - 48], r15
	add r15, -65536
	test rax, rax
	je .L59d32
	mov rax, r15
	shr rax, 16
	cmp rax, 2147483646
	ja .L59ef5
.L59d32:
	mov eax, r14d
	and al, -3
	cmp al, 105
	jne .L59e57
	cmp r14b, 107
	jne .L59d6f
	mov r15, qword ptr [rbp - 48]
	mov rdi, r15
	call is_game_address_needing_standin
	mov rdi, r15
	test al, al
	je .L59e4a
	call get_standin_for_game_call
	test rax, rax
	jne .L59e57
	jmp .L59f51
.L59d6f:
	mov rdi, qword ptr [rbp - 48]
	call is_address_in_game_or_host
	test al, al
	jne .L59f4d
	cmp r14b, 105
	jne .L59e57
	mov r14, r15
	mov r15, qword ptr [rbp - 48]
	mov rdi, r15
	call is_game_address_needing_standin
	test al, al
	jne .L59f46
	test r15b, 7
	jne .L59e57
	shr r14, 16
	cmp r14, 2147483646
	ja .L59e57
	mov esi, 32
	mov rdi, r15
	call is_memory_readable
	test al, al
	je .L59e57
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 16]
	movaps xmmword ptr [rbp - 96], xmm1
	movaps xmmword ptr [rbp - 112], xmm0
	xor r14d, r14d
.L59de5:
	mov rdi, qword ptr [rbp + r14 - 112]
	call is_game_address_needing_standin
	test al, al
	jne .L59f46
	add r14, 8
	cmp r14, 32
	jne .L59de5
	mov r14, qword ptr [rbp - 112]
	mov rdi, r14
	call is_address_in_game_data_part
	test al, al
	jne .L59f46
	test r14b, 7
	jne .L59e57
	mov rdi, r14
	call find_module_by_address
	test rax, rax
	je .L59e57
	mov esi, 8
	mov rdi, r14
	call is_memory_readable
	test al, al
	je .L59e57
	mov rdi, qword ptr [r14]
	call is_game_address_needing_standin
	test al, al
	je .L59e57
	jmp .L59f46
.L59e4a:
	call is_address_in_game_or_host
	test al, al
	jne .L59f4d
.L59e57:
	mov rcx, qword ptr [rbp - 56]
	mov r14b, byte ptr [rcx + r12 + 17]
	inc rcx
	test r14b, r14b
	jne .L59ce5
.L59e6c:
	lea rax, [rip + hooks_data_2ad270]
	add rax, r13
	add rax, 8
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rcx], rax
	mov r14d, 2
	jmp .L59fa6
.L59e8c:
	movzx eax, byte ptr [r13 + r8 + 36]
	cmp eax, 2
	je .L59f00
	cmp eax, 3
	jne .L59cac
	mov edx, dword ptr [r13 + r8 + 32]
	movzx eax, byte ptr [r13 + r8 + 38]
	xor ecx, ecx
	cmp al, 8
	cmovae eax, ecx
	movzx eax, al
	lea rdi, [rip + hooks_data_19e10c]
	movsxd rcx, dword ptr [rdi + 4*rax]
	add rcx, rdi
	lea rdi, [rip + aSCallsXOfThePc_0]
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L59ca5
.L59ed6:
	lea rax, [rax + 2*rax]
	shl rax, 6
	lea rcx, [rip + long_203d40]
	lea rsi, [rax + rcx]
	add rsi, 352
	jmp .L59c88
.L59ef5:
	mov r14d, 1
	jmp .L59fa6
.L59f00:
	lea rax, [r8 + r13]
	add rax, 8
	mov rcx, qword ptr [rax]
	sub rcx, qword ptr [rip + hooks_long_2ad258]
	mov edx, dword ptr [rax + 24]
	add rcx, 4194304
	movzx r8d, byte ptr [rax + 29]
	lea rax, [rip + hooks_data_2ad270]
	lea r9, [rax + r13]
	add r9, 16
	mov dword ptr [rsp], edx
	lea rdi, [rip + aSCallsXOfThePc_1]
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L59ca5
.L59f46:
	mov ecx, 1
	jmp .L59f56
.L59f4d:
	xor ecx, ecx
	jmp .L59f56
.L59f51:
	mov ecx, 2
.L59f56:
	lea rsi, [rip + hooks_data_2ad270]
	movzx eax, byte ptr [r13 + rsi + 41]
	mov r14d, 1
	mov edx, 1
	shl edx, cl
	bt eax, ecx
	jb .L59fa6
	add rsi, r13
	add rsi, 41
	or dl, al
	mov byte ptr [rsi], dl
	mov rdx, qword ptr [rbp - 56]
	inc edx
	mov eax, ecx
	lea rsi, [rip + hooks_data_19e100]
	movsxd rcx, dword ptr [rsi + 4*rax]
	add rcx, rsi
	lea rdi, [rip + aXOfThePcGameCa]
	mov esi, ebx
	xor eax, eax
	call write_log_line_cc1cc
.L59fa6:
	mov eax, r14d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_pc_game_call, . - resolve_pc_game_call
.endif

// Forwards to the lookup of the current thread's bridge value.
.ifndef FROM_C_get_bridge_value_for_thread
	.section .text.get_bridge_value_for_thread,"ax",@progbits
	.globl get_bridge_value_for_thread
	.type get_bridge_value_for_thread,@function
get_bridge_value_for_thread:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp get_current_thread_bridge_value
	.size get_bridge_value_for_thread, . - get_bridge_value_for_thread
.endif

// Sums counters of the function table rows and usage.
.ifndef FROM_C_get_function_table_stats
	.section .text.get_function_table_stats,"ax",@progbits
	.globl get_function_table_stats
	.type get_function_table_stats,@function
get_function_table_stats:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	xor ecx, ecx
	cmp qword ptr [rip + hooks_long_2ad250], 0
	je .L59fdb
	mov ecx, dword ptr [rip + hooks_data_2c9274]
.L59fdb:
	mov dword ptr [rax], ecx
	mov ecx, dword ptr [rip + hooks_int_2ad260]
	mov dword ptr [rax + 4], ecx
	mov ecx, dword ptr [rip + hooks_int_2c9288]
	mov dword ptr [rax + 8], ecx
	pxor xmm0, xmm0
	mov ecx, 104
	lea rdx, [rip + hooks_data_2ad270]
.L59fff:
	movq xmm1, qword ptr [rcx + rdx]
	movq xmm2, qword ptr [rcx + rdx - 56]
	punpcklqdq xmm2, xmm1
	paddq xmm0, xmm2
	add rcx, 112
	cmp rcx, 114792
	jne .L59fff
	pshufd xmm1, xmm0, 238
	paddq xmm1, xmm0
	movq qword ptr [rax + 16], xmm1
	pop rbp
	ret
	.size get_function_table_stats, . - get_function_table_stats
.endif

// Stand-in that returns zero.
.ifndef FROM_C_standin_return_zero_f
	.section .text.standin_return_zero_f,"ax",@progbits
	.globl standin_return_zero_f
	.type standin_return_zero_f,@function
standin_return_zero_f:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size standin_return_zero_f, . - standin_return_zero_f
.endif

// Returns the stand-in for function ids 26 to 29.
.ifndef FROM_C_get_frame_standin_by_id
	.section .text.get_frame_standin_by_id,"ax",@progbits
	.globl get_frame_standin_by_id
	.type get_frame_standin_by_id,@function
get_frame_standin_by_id:
	push rbp
	mov rbp, rsp
	add edi, -26
	cmp edi, 3
	ja .L5b389
	lea rax, [rip + jpt_5B361]
	movsxd rcx, dword ptr [rax + 4*rdi]
	add rcx, rax
	jmp rcx
	lea rax, [rip + inside_5b38e]
	jmp .L5b38b
	lea rax, [rip + inside_5b3a6]
	jmp .L5b38b
	mov edi, 29
	pop rbp
	jmp get_player_ped_standin
	lea rax, [rip + inside_5b39a]
	jmp .L5b38b
.L5b389:
	xor eax, eax
.L5b38b:
	pop rbp
	ret
	int3
	.globl inside_5b38e
inside_5b38e:
	lea rax, [rip + fill_record_default_pointer]
	jmp inside_434d7
	.globl inside_5b39a
inside_5b39a:
	lea rax, [rip + clear_record_pointer]
	jmp inside_434d7
	.globl inside_5b3a6
inside_5b3a6:
	lea rax, [rip + get_default_object_for_one]
	jmp inside_434d7
	.size get_frame_standin_by_id, . - get_frame_standin_by_id
.endif

// Tells whether a range lies in any of the watched game fields.
.ifndef FROM_C_is_range_in_watched_fields
	.section .text.is_range_in_watched_fields,"ax",@progbits
	.globl is_range_in_watched_fields
	.type is_range_in_watched_fields,@function
is_range_in_watched_fields:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov r12, qword ptr [rip + long_2d4a40]
	call is_range_in_player_field
	mov r15b, 1
	test al, al
	jne .L5b64b
	mov rdi, r14
	mov rsi, rbx
	call is_range_in_camera_field
	test al, al
	jne .L5b64b
	cmp qword ptr [rip + long_2d4a40], 0
	je .L5b648
	xor r15d, r15d
	cmp rbx, 5
	ja .L5b64b
	lea rax, [r12 + 43962519]
	cmp rax, r14
	ja .L5b64b
	add rbx, r14
	add r12, 43962524
	cmp rbx, r12
	setbe r15b
	jmp .L5b64b
.L5b648:
	xor r15d, r15d
.L5b64b:
	mov eax, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_range_in_watched_fields, . - is_range_in_watched_fields
.endif

// Stores a given or default object pointer into a record.
.ifndef FROM_C_fill_record_default_pointer
	.section .text.fill_record_default_pointer,"ax",@progbits
	.globl fill_record_default_pointer
	.type fill_record_default_pointer,@function
fill_record_default_pointer:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .L5b833
	test rdi, rdi
	lea rax, [rip + data_2d4a48]
	cmovne rax, rdi
	mov qword ptr [rdx + 24], rax
.L5b833:
	pop rbp
	ret
	.size fill_record_default_pointer, . - fill_record_default_pointer
.endif

// Zeroes the pointer field of a record.
.ifndef FROM_C_clear_record_pointer
	.section .text.clear_record_pointer,"ax",@progbits
	.globl clear_record_pointer
	.type clear_record_pointer,@function
clear_record_pointer:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L5b846
	mov qword ptr [rdi + 24], 0
.L5b846:
	pop rbp
	ret
	.size clear_record_pointer, . - clear_record_pointer
.endif

// Returns the default object only for argument one.
.ifndef FROM_C_get_default_object_for_one
	.section .text.get_default_object_for_one,"ax",@progbits
	.globl get_default_object_for_one
	.type get_default_object_for_one,@function
get_default_object_for_one:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edi, 1
	lea rcx, [rip + data_2d4a48]
	cmove rax, rcx
	pop rbp
	ret
	.size get_default_object_for_one, . - get_default_object_for_one
.endif

// Stores the game base and writes a current value into one game field.
.ifndef FROM_C_init_frame_timer_field
	.section .text.init_frame_timer_field,"ax",@progbits
	.globl init_frame_timer_field
	.type init_frame_timer_field,@function
init_frame_timer_field:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + hooks_long_2d5290], rdi
	mov edi, 177518504
	mov esi, 8
	call add_patched_game_range
	cmp qword ptr [rip + hooks_long_2d5290], 0
	je .L5b895
	call find_weather_state_pointer
	mov rcx, qword ptr [rip + hooks_long_2d5290]
	mov qword ptr [rcx + 177518504], rax
.L5b895:
	pop rbp
	ret
	.size init_frame_timer_field, . - init_frame_timer_field
.endif

// Refreshes the field only when the base is set.
.ifndef FROM_C_update_timer_field_if_ready
	.section .text.update_timer_field_if_ready,"ax",@progbits
	.globl update_timer_field_if_ready
	.type update_timer_field_if_ready,@function
update_timer_field_if_ready:
	cmp qword ptr [rip + hooks_long_2d5290], 0
	.byte 0x74,0x18
	.size update_timer_field_if_ready, . - update_timer_field_if_ready
.endif

// Writes the current value into the game field.
.ifndef FROM_C_update_timer_field
	.section .text.update_timer_field,"ax",@progbits
	.globl update_timer_field
	.type update_timer_field,@function
update_timer_field:
	push rbp
	mov rbp, rsp
	call find_weather_state_pointer
	mov rcx, qword ptr [rip + hooks_long_2d5290]
	mov qword ptr [rcx + 177518504], rax
	pop rbp
	.globl inside_5b8b9
inside_5b8b9:
	ret
	.size update_timer_field, . - update_timer_field
.endif

// Returns the address of the stand-in for function 53.
.ifndef FROM_C_get_name_lookup_standin
	.section .text.get_name_lookup_standin,"ax",@progbits
	.globl get_name_lookup_standin
	.type get_name_lookup_standin,@function
get_name_lookup_standin:
	push rbp
	mov rbp, rsp
	lea rax, [rip + inside_5b8c8]
	pop rbp
	ret
	int3
	.globl inside_5b8c8
inside_5b8c8:
	lea rax, [rip + get_converted_name_record]
	jmp inside_434d7
	.size get_name_lookup_standin, . - get_name_lookup_standin
.endif

// Unsure: looks up a game item by id and caches a 272-byte record for it.
.ifndef FROM_C_get_converted_name_record
	.section .text.get_converted_name_record,"ax",@progbits
	.globl get_converted_name_record
	.type get_converted_name_record,@function
get_converted_name_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	call measure_structure_shift
	test eax, eax
	js .L5b97d
	mov edi, ebx
	call get_validated_float_record
	test rax, rax
	je .L5b97d
	mov r14, rax
	xor r15d, r15d
	lea rax, [rip + hooks_data_2d52a0]
	xor ecx, ecx
.L5b90c:
	lea rdx, [rax + rcx]
	cmp dword ptr [rcx + rax], ebx
	cmove r15, rdx
	add rcx, 272
	cmp rcx, 17408
	jne .L5b90c
	test r15, r15
	jne .L5b958
	mov ecx, dword ptr [rip + hooks_int_2d96a0]
	lea edx, [rcx + 1]
	mov dword ptr [rip + hooks_int_2d96a0], edx
	lea edx, [rcx + 63]
	test ecx, ecx
	cmovns edx, ecx
	and edx, -64
	sub ecx, edx
	movsxd rcx, ecx
	imul rcx, rcx, 272
	add rax, rcx
	mov r15, rax
.L5b958:
	mov dword ptr [r15], ebx
	lea rbx, [r15 + 144]
	call measure_structure_shift
	cdqe
	sub r14, rax
	lea rax, [r15 + 16]
	mov qword ptr [r15 + 56], rbx
	mov qword ptr [r15 + 248], r14
	jmp .L5b97f
.L5b97d:
	xor eax, eax
.L5b97f:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_converted_name_record, . - get_converted_name_record
.endif

// Checks that several field offsets of a game structure moved by the same amount.
.ifndef FROM_C_measure_structure_shift
	.section .text.measure_structure_shift,"ax",@progbits
	.globl measure_structure_shift
	.type measure_structure_shift,@function
measure_structure_shift:
	push rbp
	mov rbp, rsp
	call get_game_setting_addresses
	mov rcx, rax
	movzx edx, byte ptr [rax + 17]
	mov eax, 4294967295
	sub edx, 36
	ja .L5b9d9
	neg edx
	movzx esi, byte ptr [rcx + 18]
	mov edi, 80
	sub edi, esi
	cmp edi, edx
	jne .L5b9d9
	movzx esi, byte ptr [rcx + 19]
	mov edi, 88
	sub edi, esi
	cmp edi, edx
	jne .L5b9d9
	movzx eax, byte ptr [rcx + 20]
	mov ecx, 92
	sub ecx, eax
	cmp ecx, edx
	mov eax, 4294967295
	cmove eax, edx
.L5b9d9:
	pop rbp
	ret
	.size measure_structure_shift, . - measure_structure_shift
.endif

// Unsure: true if the first value is the game image plus a fixed offset and the second is 3.
.ifndef FROM_C_match_special_game_address
	.section .text.match_special_game_address,"ax",@progbits
	.globl match_special_game_address
	.type match_special_game_address,@function
match_special_game_address:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + long_2d96a8]
	test rax, rax
	setne cl
	add rax, 65622337
	xor rax, rdi
	xor rsi, 3
	or rsi, rax
	sete al
	and al, cl
	pop rbp
	ret
	.size match_special_game_address, . - match_special_game_address
.endif

// Hooks a PC game function address for a plugin and logs the result.
.ifndef FROM_C_hook_game_function_for_vise
	.section .text.hook_game_function_for_vise,"ax",@progbits
	.globl hook_game_function_for_vise
	.type hook_game_function_for_vise,@function
hook_game_function_for_vise:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	mov ebx, 1
	test r8, r8
	je .L93630
	mov r14, r8
	mov r15, rcx
	mov qword ptr [r8], 0
	test rcx, rcx
	je .L93630
	mov r12, rdx
	test rdx, rdx
	je .L93630
	cmp dword ptr [r12], 48
	jb .L93630
	cmp dword ptr [r12 + 4], 0
	jne .L93630
	cmp dword ptr [r12 + 44], 0
	je .L93688
.L93630:
	mov eax, ebx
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L93688:
	mov rcx, qword ptr [r12 + 16]
	test rcx, rcx
	je .L93630
	mov eax, dword ptr [r12 + 40]
	cmp eax, 32
	ja .L93630
	test eax, eax
	je .L936a8
	cmp qword ptr [r12 + 32], 0
	je .L93630
.L936a8:
	mov ebx, 7
	cmp byte ptr [r15 + 256], 2
	je .L93630
	mov rax, qword ptr [r12 + 8]
	mov edx, 1
	xor r13d, r13d
	lea r8, [rip + data_393cb0]
	mov ebx, 5
.L936d4:
	cmp byte ptr [r13 + r8], 0
	je .L936f3
	add r13, 184
	inc edx
	cmp r13, 58880
	jne .L936d4
	jmp .L93630
.L936f3:
	lea rdi, [r8 + r13]
	mov r9d, dword ptr [r13 + r8 + 4]
	mov qword ptr [rbp - 256], r9
	inc r9d
	mov dword ptr [rbp - 228], r9d
	xor ebx, ebx
	mov dword ptr [rbp - 232], edx
	mov edx, 184
	xor esi, esi
	mov qword ptr [rbp - 240], rcx
	mov qword ptr [rbp - 248], rax
	call memset
	lea rdx, [rip + data_393cb0]
	mov byte ptr [r13 + rdx], 7
	cmp dword ptr [rbp - 228], 1
	mov rax, qword ptr [rbp - 256]
	adc eax, 1
	mov dword ptr [r13 + rdx + 4], eax
	mov qword ptr [r13 + rdx + 8], r15
	mov rcx, qword ptr [rbp - 240]
	mov qword ptr [r13 + rdx + 16], rcx
	mov rcx, qword ptr [rbp - 248]
	mov qword ptr [r13 + rdx + 24], rcx
	mov ecx, dword ptr [rbp - 232]
	mov dword ptr [r14], ecx
	mov dword ptr [r14 + 4], eax
	lea rdx, [rbp - 264]
	mov qword ptr [rdx], 0
	mov rdi, qword ptr [r12 + 8]
	mov rsi, qword ptr [r12 + 16]
	mov rcx, qword ptr [r12 + 32]
	mov r8d, dword ptr [r12 + 40]
	call store_hooked_pointer_if_ready
	mov rsi, qword ptr [r15 + 248]
	mov rcx, qword ptr [r12 + 8]
	test al, al
	je .L93819
	xor r9d, r9d
	cmp al, 3
	setne r9b
	lea rdx, [rip + aAnotherOneHasI]
	lea r10, [rip + aItIsNotTheOneI]
	cmove r10, rdx
	cmp al, 1
	lea r8, [rip + aNotPossibleHer]
	cmovne r8, r10
	lea rdi, [rip + aViseSSFunction]
	lea rdx, [rip + aWantsToHook]
	lea eax, [r9 + r9 + 4]
	mov ebx, 3
	cmovne ebx, eax
	xor eax, eax
	call write_log_line_cc1cc
	mov rdx, qword ptr [r14]
	mov rdi, r15
	mov esi, 7
	call unregister_vise_slot
	mov qword ptr [r14], 0
	jmp .L93630
.L93819:
	lea rdi, [rip + aViseSSFunction]
	lea rdx, [rip + aHooks]
	lea r8, [rip + data_15b0c2]
	xor eax, eax
	call write_log_line_cc1cc
	mov rax, qword ptr [r12 + 24]
	test rax, rax
	je .L93630
	mov rcx, qword ptr [rbp - 264]
	mov qword ptr [rax], rcx
	jmp .L93630
	test rcx, rcx
	je inside_93950
	lea r8d, [rdx - 321]
	mov eax, 6
	cmp r8d, 4294966976
	jb inside_9394f
	lea r8d, [rdx - 1]
	imul r8, r8, 184
	lea r9, [rip + data_393cb0]
	cmp byte ptr [r8 + r9], 7
	jne inside_9394f
	shr rdx, 32
	cmp dword ptr [r8 + r9 + 4], edx
	jne inside_9394f
	cmp qword ptr [r8 + r9 + 8], rcx
	jne inside_9394f
	.size hook_game_function_for_vise, . - hook_game_function_for_vise
.endif

// Removes a plugin's hook and clears its record.
.ifndef FROM_C_remove_vise_hook
	.section .text.remove_vise_hook,"ax",@progbits
	.globl remove_vise_hook
	.type remove_vise_hook,@function
remove_vise_hook:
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
	lea rbx, [r9 + r8]
	mov rdi, qword ptr [r8 + r9 + 24]
	call remove_function_redirect
	mov byte ptr [rbx], 0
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	.globl inside_9394f
inside_9394f:
	ret
	.globl inside_93950
inside_93950:
	mov eax, 1
	ret
	.size remove_vise_hook, . - remove_vise_hook
.endif

// Unsure: decodes the instruction at a fault and builds a replacement stub to jump to.
.ifndef FROM_C_patch_faulting_instruction
	.section .text.patch_faulting_instruction,"ax",@progbits
	.globl patch_faulting_instruction
	.type patch_faulting_instruction,@function
patch_faulting_instruction:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov qword ptr [rbp - 80], rdi
	mov r14, qword ptr [rdi + 128]
	xor r12d, r12d
	xor r11d, r11d
	xor r15d, r15d
.Lf9ec6:
	mov r9b, byte ptr [r14 + r12]
	movzx eax, r9b
	lea ecx, [rax - 242]
	cmp ecx, 2
	jae .Lf9ede
	mov r15d, r9d
	jmp .Lf9ee6
.Lf9ede:
	cmp eax, 102
	jne .Lf9eeb
	mov r11b, 1
.Lf9ee6:
	inc r12
	jmp .Lf9ec6
.Lf9eeb:
	lea rcx, [r14 + r12]
	inc rcx
	cmp eax, 196
	je .Lfa035
	cmp eax, 197
	jne .Lfa0c4
	lea rcx, [r14 + r12]
	add rcx, 3
	movzx eax, byte ptr [rcx - 2]
	and eax, 3
	lea rdx, [rip + hooks_data_16c628]
	mov r15b, byte ptr [rax + rdx]
	mov r9b, byte ptr [rcx - 1]
.Lf9f26:
	movzx esi, byte ptr [rcx]
	mov edx, esi
	shr edx, 6
	mov eax, esi
	shr eax, 3
	and eax, 7
	mov dword ptr [rbp - 56], esi
	and esi, 7
	mov r8, rcx
	sub r8, r14
	mov r12, r8
.Lf9f45:
	lea edi, [r9 - 16]
	cmp dil, 7
	setb bl
	mov edi, r9d
	and dil, -3
	cmp dil, 17
	setne r13b
	mov r11d, r9d
	and r11b, -4
	mov r10b, 1
	cmp r11b, 44
	je .Lfa0e6
	cmp dil, 40
	je .Lfa0e6
	and bl, r13b
	jne .Lfa0e6
	lea edi, [r9 - 64]
	cmp dil, 55
	mov r13d, esi
	jb .Lfa0e9
	mov edi, r9d
	and dil, -2
	cmp dil, 124
	je .Lfa0e9
	cmp r9b, 126
	jne .Lf9fb8
	cmp r15b, -13
	je .Lfa116
.Lf9fb8:
	lea edi, [r9 + 81]
	cmp dil, 10
	jae .Lf9fd9
	movzx edi, dil
	mov r10d, 897
	bt r10d, edi
	mov r10b, 1
	jb .Lfa0e9
.Lf9fd9:
	cmp r11b, -68
	je .Lfa0e9
	movzx r11d, r9b
	lea edi, [r11 - 194]
	cmp edi, 4
	ja .Lfa001
	mov ebx, 21
	bt ebx, edi
	jb .Lfa0e9
.Lfa001:
	lea edi, [r9 + 48]
	cmp dil, 46
	ja .Lfa01e
	cmp r9b, -25
	je .Lfa01e
	cmp r11d, 214
	jne .Lfa0e9
.Lfa01e:
	cmp r9b, -70
	sete dil
	cmp eax, 4
	sete r10b
	and r10b, dil
	jmp .Lfa0e9
.Lfa035:
	movzx r10d, byte ptr [rcx]
	and r10d, 31
	lea eax, [r10 - 1]
	cmp al, 3
	jae .Lfa46d
	xor r8d, r8d
	and r11b, 1
	sete bl
	cmp r10d, 3
	ja .Lfa46d
	lea rcx, [r14 + r12]
	add rcx, 4
	mov r9b, byte ptr [rcx - 1]
	movzx eax, byte ptr [rcx - 2]
	and eax, 3
	lea rdx, [rip + hooks_data_16c628]
	mov r15b, byte ptr [rax + rdx]
	movzx r13d, byte ptr [rcx]
	mov edx, r13d
	shr edx, 6
	mov eax, r13d
	shr eax, 3
	and eax, 7
	mov dword ptr [rbp - 56], r13d
	and r13d, 7
	add r12, 4
	mov edi, r10d
	lea r10, [rip + jpt_FA0AB]
	movsxd rdi, dword ptr [r10 + 4*rdi]
	add rdi, r10
	jmp rdi
	mov r8b, bl
	lea esi, [2*r8 + 2]
	mov byte ptr [rbp - 44], 1
	mov r8d, r12d
	jmp .Lfa1b8
.Lfa0c4:
	mov eax, r9d
	and al, -16
	cmp al, 64
	jne .Lfa124
	shr r9b, 3
	mov r8d, r9d
	and r8b, 1
	lea rcx, [r14 + r12]
	add rcx, 2
	mov r9b, byte ptr [rcx - 1]
	jmp .Lfa127
.Lfa0e6:
	mov r13d, esi
.Lfa0e9:
	movzx eax, r9b
	mov ebx, 1
	lea edi, [rax - 186]
	cmp edi, 10
	ja .Lfa10d
	mov r11d, 1281
	bt r11d, edi
	jb .Lfa39a
.Lfa10d:
	cmp eax, 112
	je .Lfa39a
.Lfa116:
	xor ebx, ebx
	cmp r9b, -58
	sete bl
	jmp .Lfa39a
.Lfa124:
	xor r8d, r8d
.Lfa127:
	cmp r9b, 15
	jne .Lfa176
	movzx r9d, byte ptr [rcx]
	mov eax, r9d
	or eax, 2
	cmp eax, 58
	jne .Lfa217
	lea rax, [rcx + 2]
	movzx r13d, byte ptr [rcx + 2]
	mov edx, r13d
	shr edx, 6
	mov dword ptr [rbp - 56], r13d
	and r13d, 7
	mov r8, rax
	sub r8, r14
	mov r12, r8
	cmp r9b, 56
	mov r9b, byte ptr [rcx + 1]
	mov rcx, rax
	je .Lfa248
	jmp .Lfa29a
.Lfa176:
	movzx r13d, byte ptr [rcx]
	mov edx, r13d
	shr edx, 6
	mov eax, r13d
	shr eax, 3
	and eax, 7
	mov dword ptr [rbp - 56], r13d
	and r13d, 7
	test r8b, r8b
	sete byte ptr [rbp - 44]
	movzx edi, r8b
	lea edi, [2*rdi + 2]
	test r11b, 1
	mov esi, 4
	cmovne esi, edi
	mov r8, rcx
	sub r8, r14
	mov r12, r8
.Lfa1b8:
	movzx ebx, r9b
	mov r10b, 1
	cmp ebx, 131
	jg .Lfa1e7
	cmp ebx, 106
	jg .Lfa21f
	lea eax, [rbx - 56]
	cmp eax, 2
	jb .Lfa210
	cmp ebx, 99
	je .Lfa210
	cmp ebx, 105
	je .Lfa579
	jmp .Lfa54d
.Lfa1e7:
	mov dword ptr [rbp - 72], esi
	mov esi, r13d
	lea r13d, [rbx - 132]
	cmp r13d, 33
	ja .Lfa34f
	mov edi, 195
	bt rdi, r13
	jae .Lfa2d1
	mov r13d, esi
.Lfa210:
	xor ebx, ebx
	jmp .Lfa39a
.Lfa217:
	inc rcx
	jmp .Lf9f26
.Lfa21f:
	cmp ebx, 128
	jg .Lfa376
	cmp ebx, 107
	je .Lfa395
	cmp ebx, 128
	je .Lfa38e
	jmp .Lfa54d
	mov r8d, r12d
.Lfa248:
	movzx edi, r9b
	xor eax, eax
	lea r10d, [rdi - 46]
	cmp r10d, 2
	jb .Lfa53e
	cmp edi, 142
	je .Lfa53e
	mov edi, r9d
	and dil, -4
	xor ebx, ebx
	mov eax, 0
	cmp dil, -112
	je .Lfa53e
	cmp r9b, -15
	setne al
	cmp r15b, -14
	sete r10b
	or r10b, al
	jmp .Lfa39a
	mov r8d, r12d
.Lfa29a:
	mov eax, r9d
	and al, -4
	cmp al, 20
	setne al
	mov edi, r9d
	and dil, -5
	cmp dil, 25
	setne dil
	and dil, al
	cmp r9b, 57
	setne r10b
	and r10b, dil
	jmp .Lfa395
	mov esi, r13d
	mov r8d, r12d
	jmp .Lf9f45
.Lfa2d1:
	mov r10d, 1
	cmp r13, 32
	je .Lfa303
	cmp r13, 33
	jne .Lfa34f
	not r11b
	movzx eax, r11b
	and eax, 1
	lea rax, [2*rax + 2]
	cmp byte ptr [rbp - 44], 0
	mov r10d, 8
	cmovne r10, rax
.Lfa303:
	mov r8, qword ptr [rbp - 80]
	mov rax, qword ptr [r8 + 48]
	mov rsi, qword ptr [r8 + 136]
	and eax, 16383
	lea edx, [rax + r10]
	mov cx, 1
	cmp edx, 16384
	ja .Lfa58a
	bt esi, 10
	jb .Lfa580
	mov ecx, r10d
	sub ecx, eax
	add ecx, 16383
	mov eax, ecx
	xor edx, edx
	div r10w
	mov ecx, eax
	jmp .Lfa58a
.Lfa34f:
	cmp ebx, 246
	je .Lfa55e
	cmp ebx, 247
	mov r13d, esi
	mov ebx, dword ptr [rbp - 72]
	jne .Lfa54d
	cmp eax, 2
	setb r10b
	jmp .Lfa39a
.Lfa376:
	cmp ebx, 129
	je .Lfa572
	cmp ebx, 131
	jne .Lfa54d
.Lfa38e:
	cmp eax, 7
	sete r10b
.Lfa395:
	mov ebx, 1
.Lfa39a:
	xor eax, eax
	test r10b, r10b
	je .Lfa53e
	cmp edx, 3
	je .Lfa53e
	mov eax, 4
	cmp edx, 2
	je .Lfa3de
	cmp byte ptr [rbp - 56], 63
	ja .Lfa3dc
	cmp r13d, 5
	mov esi, 4
	mov eax, edx
	cmove eax, esi
	cmp r13d, 4
	jne .Lfa3de
	mov al, byte ptr [rcx + 1]
	and al, 7
	cmp al, 5
	cmove edx, esi
.Lfa3dc:
	mov eax, edx
.Lfa3de:
	xor ecx, ecx
	cmp r13d, 4
	sete cl
	mov dword ptr [rbp - 44], ebx
	add r8d, ebx
	add r8d, ecx
	lea ebx, [rax + r8]
	inc ebx
	cmp ebx, 16
	jge .Lfa46d
.Lfa3fb:
	mov eax, 1
	xchg dword ptr [rip + hooks_int_3e9918], eax
	test eax, eax
	je .Lfa40e
	pause
	jmp .Lfa3fb
.Lfa40e:
	mov eax, ebx
	mov qword ptr [rbp - 56], rax
	xor r13d, r13d
	lea r15, [rip + hooks_data_3ea000]
.Lfa41e:
	mov rax, qword ptr [r13 + r15]
	test rax, rax
	je .Lfa474
	cmp rax, r14
	jne .Lfa453
	movzx eax, byte ptr [r13 + r15 + 23]
	cmp ebx, eax
	jne .Lfa453
	lea rdi, [r15 + r13]
	add rdi, 8
	mov rsi, r14
	mov rdx, qword ptr [rbp - 56]
	call strncasecmp
	test eax, eax
	je .Lfa51f
.Lfa453:
	lea rax, [r13 + 64]
	cmp r13, 8128
	mov r13, rax
	jb .Lfa41e
	mov dword ptr [rip + hooks_int_3e9918], 0
.Lfa46d:
	xor eax, eax
	jmp .Lfa53e
.Lfa474:
	movsxd rax, ebx
	mov qword ptr [rbp - 56], rax
	add rax, r14
	mov qword ptr [rbp - 72], rax
	lea rax, [r15 + r13]
	mov qword ptr [rbp - 64], rax
	lea rdi, [r13 + r15 + 24]
	movsxd r12, r12d
	mov rsi, r14
	mov rdx, r12
	call memcpy_import
	mov rcx, qword ptr [rbp - 64]
	lea rax, [r12 + rcx]
	mov qword ptr [rbp - 88], rax
	lea rdi, [r12 + rcx]
	add rdi, 29
	mov al, byte ptr [r14 + r12]
	and al, 56
	or al, 5
	mov byte ptr [rdi - 5], al
	mov eax, dword ptr [rbp - 44]
	mov edx, eax
	add r12d, eax
	mov ecx, 8163
	sub ecx, r13d
	sub ecx, r12d
	mov dword ptr [rdi - 4], ecx
	mov r12, qword ptr [rbp - 72]
	mov rsi, r12
	mov qword ptr [rbp - 64], rdx
	sub rsi, rdx
	call memcpy_import
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rcx + rax + 29], 9727
	mov word ptr [rcx + rax + 33], 0
	mov qword ptr [rcx + rax + 35], r12
	lea r12, [r13 + r15 + 8]
	mov rdi, r12
	mov rsi, r14
	mov rdx, qword ptr [rbp - 56]
	call memcpy_import
	mov byte ptr [r12 + 15], bl
	mov qword ptr [r12 - 8], r14
.Lfa51f:
	mov dword ptr [rip + hooks_int_3e9918], 0
	lea rax, [r15 + r13]
	add rax, 24
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [rcx + 128], rax
.Lfa53c:
	mov al, 1
.Lfa53e:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfa54d:
	and r9b, -58
	cmp r9b, 2
	sete r10b
	jmp .Lfa210
.Lfa55e:
	cmp eax, 2
	setb r10b
	mov ebx, 1
	mov r13d, esi
	jmp .Lfa39a
.Lfa572:
	cmp eax, 7
	sete r10b
.Lfa579:
	mov ebx, esi
	jmp .Lfa39a
.Lfa580:
	xor edx, edx
	div r10w
	mov ecx, eax
	inc ecx
.Lfa58a:
	test r15b, r15b
	je .Lfa59f
	movzx ebx, cx
	mov rax, qword ptr [r8 + 8]
	cmp rax, rbx
	cmovb rbx, rax
	jmp .Lfa5a4
.Lfa59f:
	mov ebx, 1
.Lfa5a4:
	mov rdx, rbx
	imul rdx, r10
	bt esi, 10
	jb .Lfa5bd
	mov rdi, qword ptr [r8 + 56]
	mov r13, r8
	mov r14, rdx
	jmp .Lfa5d5
.Lfa5bd:
	mov r13, r8
	mov r14, rdx
	neg r14
	mov rdi, qword ptr [r8 + 56]
	lea rax, [rbx - 1]
	imul rax, r10
	sub rdi, rax
.Lfa5d5:
	xor esi, esi
	call memset
	movq xmm0, r14
	pshufd xmm0, xmm0, 68
	paddq xmm0, xmmword ptr [r13 + 48]
	movdqa xmmword ptr [r13 + 48], xmm0
	test r15b, r15b
	je .Lfa600
	sub qword ptr [r13 + 8], rbx
	jmp .Lfa53c
.Lfa600:
	movsxd rax, r12d
	add qword ptr [r13 + 128], rax
	jmp .Lfa53c
	int3
	.size patch_faulting_instruction, . - patch_faulting_instruction
.endif

// Passes the saved original to the hooked tick runner.
.ifndef FROM_C_run_tick_with_original
	.section .text.run_tick_with_original,"ax",@progbits
	.globl run_tick_with_original
	.type run_tick_with_original,@function
run_tick_with_original:
	push rbp
	mov rbp, rsp
	and rsp, -16
	mov rsi, qword ptr [rip + hooks_long_1fa258]
	call run_hooked_script_tick
	mov rsp, rbp
	pop rbp
	ret
	.size run_tick_with_original, . - run_tick_with_original
.endif

// Calls the original function between two entry and exit counters.
.ifndef FROM_C_call_hooked_original_counted
	.section .text.call_hooked_original_counted,"ax",@progbits
	.globl call_hooked_original_counted
	.type call_hooked_original_counted,@function
call_hooked_original_counted:
	push rbp
	mov rbp, rsp
	and rsp, -16
	lock
	inc qword ptr [rip + inside_38]
	call qword ptr [rip + hooks_long_1fa258]
	lock
	inc qword ptr [rip + inside_48]
	mov rsp, rbp
	pop rbp
	ret
	.size call_hooked_original_counted, . - call_hooked_original_counted
.endif

// Calls a saved original function and returns its result.
.ifndef FROM_C_call_hooked_original
	.section .text.call_hooked_original,"ax",@progbits
	.globl call_hooked_original
	.type call_hooked_original,@function
call_hooked_original:
	push rbp
	mov rbp, rsp
	and rsp, -16
	call qword ptr [rip + hooks_long_1fa260]
	push rax
	push rdx
	call drive_host_startup_state
	pop rdx
	pop rax
	mov rsp, rbp
	pop rbp
	ret
	.size call_hooked_original, . - call_hooked_original
.endif

// Calls the initializer only when not yet done.
.ifndef FROM_C_init_hook_state_once
	.section .text.init_hook_state_once,"ax",@progbits
	.globl init_hook_state_once
	.type init_hook_state_once,@function
init_hook_state_once:
	cmp byte ptr [rip + byte_480080], 0
	.byte 0x74,0x22
	.size init_hook_state_once, . - init_hook_state_once
.endif

// Unsure: one-time initialization whose body is not shown.
.ifndef FROM_C_init_hook_state
	.section .text.init_hook_state,"ax",@progbits
	.globl init_hook_state
	.type init_hook_state,@function
init_hook_state:
	push rbp
	mov rbp, rsp
	push rdi
	push rsi
	push rdx
	push rcx
	push r8
	push r9
	and rsp, -16
	call run_host_frame_once
	lea rsp, [rbp - 48]
	pop r9
	pop r8
	pop rcx
	pop rdx
	pop rsi
	pop rdi
	pop rbp
	.globl inside_11239f
inside_11239f:
	jmp qword ptr [rip + inside_1a0]
	.size init_hook_state, . - init_hook_state
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_0
	.section .text.enter_hook_slot_0,"ax",@progbits
	.globl enter_hook_slot_0
	.type enter_hook_slot_0,@function
enter_hook_slot_0:
	mov r11d, 0
	.byte 0xeb,0x78
	.size enter_hook_slot_0, . - enter_hook_slot_0
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_1
	.section .text.enter_hook_slot_1,"ax",@progbits
	.globl enter_hook_slot_1
	.type enter_hook_slot_1,@function
enter_hook_slot_1:
	mov r11d, 1
	.byte 0xeb,0x70
	.size enter_hook_slot_1, . - enter_hook_slot_1
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_2
	.section .text.enter_hook_slot_2,"ax",@progbits
	.globl enter_hook_slot_2
	.type enter_hook_slot_2,@function
enter_hook_slot_2:
	mov r11d, 2
	.byte 0xeb,0x68
	.size enter_hook_slot_2, . - enter_hook_slot_2
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_3
	.section .text.enter_hook_slot_3,"ax",@progbits
	.globl enter_hook_slot_3
	.type enter_hook_slot_3,@function
enter_hook_slot_3:
	mov r11d, 3
	.byte 0xeb,0x60
	.size enter_hook_slot_3, . - enter_hook_slot_3
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_4
	.section .text.enter_hook_slot_4,"ax",@progbits
	.globl enter_hook_slot_4
	.type enter_hook_slot_4,@function
enter_hook_slot_4:
	mov r11d, 4
	.byte 0xeb,0x58
	.size enter_hook_slot_4, . - enter_hook_slot_4
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_5
	.section .text.enter_hook_slot_5,"ax",@progbits
	.globl enter_hook_slot_5
	.type enter_hook_slot_5,@function
enter_hook_slot_5:
	mov r11d, 5
	.byte 0xeb,0x50
	.size enter_hook_slot_5, . - enter_hook_slot_5
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_6
	.section .text.enter_hook_slot_6,"ax",@progbits
	.globl enter_hook_slot_6
	.type enter_hook_slot_6,@function
enter_hook_slot_6:
	mov r11d, 6
	.byte 0xeb,0x48
	.size enter_hook_slot_6, . - enter_hook_slot_6
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_7
	.section .text.enter_hook_slot_7,"ax",@progbits
	.globl enter_hook_slot_7
	.type enter_hook_slot_7,@function
enter_hook_slot_7:
	mov r11d, 7
	.byte 0xeb,0x40
	.size enter_hook_slot_7, . - enter_hook_slot_7
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_8
	.section .text.enter_hook_slot_8,"ax",@progbits
	.globl enter_hook_slot_8
	.type enter_hook_slot_8,@function
enter_hook_slot_8:
	mov r11d, 8
	.byte 0xeb,0x38
	.size enter_hook_slot_8, . - enter_hook_slot_8
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_9
	.section .text.enter_hook_slot_9,"ax",@progbits
	.globl enter_hook_slot_9
	.type enter_hook_slot_9,@function
enter_hook_slot_9:
	mov r11d, 9
	.byte 0xeb,0x30
	.size enter_hook_slot_9, . - enter_hook_slot_9
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_10
	.section .text.enter_hook_slot_10,"ax",@progbits
	.globl enter_hook_slot_10
	.type enter_hook_slot_10,@function
enter_hook_slot_10:
	mov r11d, 10
	.byte 0xeb,0x28
	.size enter_hook_slot_10, . - enter_hook_slot_10
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_11
	.section .text.enter_hook_slot_11,"ax",@progbits
	.globl enter_hook_slot_11
	.type enter_hook_slot_11,@function
enter_hook_slot_11:
	mov r11d, 11
	.byte 0xeb,0x20
	.size enter_hook_slot_11, . - enter_hook_slot_11
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_12
	.section .text.enter_hook_slot_12,"ax",@progbits
	.globl enter_hook_slot_12
	.type enter_hook_slot_12,@function
enter_hook_slot_12:
	mov r11d, 12
	.byte 0xeb,0x18
	.size enter_hook_slot_12, . - enter_hook_slot_12
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_13
	.section .text.enter_hook_slot_13,"ax",@progbits
	.globl enter_hook_slot_13
	.type enter_hook_slot_13,@function
enter_hook_slot_13:
	mov r11d, 13
	.byte 0xeb,0x10
	.size enter_hook_slot_13, . - enter_hook_slot_13
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_14
	.section .text.enter_hook_slot_14,"ax",@progbits
	.globl enter_hook_slot_14
	.type enter_hook_slot_14,@function
enter_hook_slot_14:
	mov r11d, 14
	.byte 0xeb,0x08
	.size enter_hook_slot_14, . - enter_hook_slot_14
.endif

// Stub that forwards to the shared hook slot handler.
.ifndef FROM_C_enter_hook_slot_15
	.section .text.enter_hook_slot_15,"ax",@progbits
	.globl enter_hook_slot_15
	.type enter_hook_slot_15,@function
enter_hook_slot_15:
	mov r11d, 15
	.byte 0xeb,0x00
	.size enter_hook_slot_15, . - enter_hook_slot_15
.endif

// Calls the slot's original function and then its listeners.
.ifndef FROM_C_run_hook_slot
	.section .text.run_hook_slot,"ax",@progbits
	.globl run_hook_slot
	.type run_hook_slot,@function
run_hook_slot:
	push rbp
	mov rbp, rsp
	push rbx
	push r12
	and rsp, -16
	mov rbx, rdi
	mov r12d, r11d
	imul r11d, r11d, 32
	add r11, qword ptr [rip + long_1fa268]
	call qword ptr [r11 + 24]
	push rax
	push rax
	mov edi, r12d
	mov rsi, rbx
	call forward_to_thread_helper
	pop rax
	pop rax
	mov rbx, qword ptr [rbp - 8]
	mov r12, qword ptr [rbp - 16]
	mov rsp, rbp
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
	int3
	int3
	.size run_hook_slot, . - run_hook_slot
.endif

// Stores two game function addresses and a data pointer for hooks.
.ifndef FROM_C_set_sprite_hook_addresses
	.section .text.set_sprite_hook_addresses,"ax",@progbits
	.globl set_sprite_hook_addresses
	.type set_sprite_hook_addresses,@function
set_sprite_hook_addresses:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rip + hooks_block_484880], xmm0
	mov qword ptr [rip + hooks_long_484890], rsi
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_sprite_hook_addresses, . - set_sprite_hook_addresses
.endif

// Installs the two detours and reports whether both are in place.
.ifndef FROM_C_install_sprite_hooks
	.section .text.install_sprite_hooks,"ax",@progbits
	.globl install_sprite_hooks
	.type install_sprite_hooks,@function
install_sprite_hooks:
	mov rdi, qword ptr [rip + hooks_block_484880]
	xor eax, eax
	test rdi, rdi
	je .L11d43b
	cmp qword ptr [rip + hooks_data_484888], 0
	je .L11d43b
	push rbp
	mov rbp, rsp
	lea rsi, [rip + detour_sprite_first]
	call install_hook
	cmp eax, 2
	jne .L11d438
	mov rdi, qword ptr [rip + hooks_data_484888]
	lea rsi, [rip + detour_sprite_adjust]
	call install_hook
	cmp eax, 2
	sete al
	jmp .L11d43a
.L11d438:
	xor eax, eax
.L11d43a:
	pop rbp
.L11d43b:
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size install_sprite_hooks, . - install_sprite_hooks
.endif

// Counts the call and runs the original function.
.ifndef FROM_C_detour_sprite_first
	.section .text.detour_sprite_first,"ax",@progbits
	.globl detour_sprite_first
	.type detour_sprite_first,@function
detour_sprite_first:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov r14d, dword ptr [rip + hooks_int_4848a0]
	mov eax, r14d
	and eax, 3
	imul rax, rax, 3744
	lea rdi, [rip + hooks_data_4848c0]
	add rdi, rax
	mov edx, 3744
	mov rsi, rbx
	call memcpy_import
	inc r14d
	mov dword ptr [rip + hooks_int_4848a0], r14d
	mov rdi, qword ptr [rip + hooks_block_484880]
	call get_hook_original
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp rax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size detour_sprite_first, . - detour_sprite_first
.endif

// Runs the original and then, within a limit, adjusts the pending sprite values.
.ifndef FROM_C_detour_sprite_adjust
	.section .text.detour_sprite_adjust,"ax",@progbits
	.globl detour_sprite_adjust
	.type detour_sprite_adjust,@function
detour_sprite_adjust:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	and rsp, -64
	sub rsp, 3904
	mov rbx, rdi
	mov rdi, qword ptr [rip + hooks_data_484888]
	call get_hook_original
	mov rdi, rbx
	call rax
	mov r14d, dword ptr [rip + hooks_int_48489c]
	test r14d, r14d
	je .L11d671
	mov eax, 1
	lock
	xadd dword ptr [rip + hooks_int_484898], eax
	cmp eax, 9
	ja .L11d671
	mov rax, qword ptr [rip + hooks_long_484890]
	test rax, rax
	je .L11d671
	mov edi, r14d
	call rax
	test rax, rax
	je .L11d671
	mov r15, rax
	mov r12d, dword ptr [rip + hooks_int_4848a0]
	call get_thread_block_pointer
	lea rsi, [rax - 40]
	lea rdi, [rsp + 64]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rsp + 64]
	test rbx, rbx
	je .L11d671
	test r12d, r12d
	je .L11d671
	xorps xmm0, xmm0
	movaps xmmword ptr [rsp + 16], xmm0
	mov qword ptr [rsp + 32], 0
	mov qword ptr [rsp + 40], r15
	mov qword ptr [rsp + 48], r15
	mov dword ptr [rsp + 56], r14d
	mov dword ptr [rsp + 60], 0
	dec r12d
	and r12d, 3
	imul rax, r12, 3744
	lea rsi, [rip + hooks_data_4848c0]
	add rsi, rax
	lea rdi, [rsp + 64]
	mov edx, 3744
	call memcpy_import
	lea rax, [rsp + 16]
	mov qword ptr [rsp + 3808], rax
	movabs rax, 8589934592
	mov qword ptr [rsp + 3816], rax
	lea rsi, [rbx + 73992]
	lea rdi, [rsp + 8]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rsp + 8]
	add rbx, 8
	lea rdi, [rsp + 8]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	mov r12d, dword ptr [rsp + 8]
	test r14, r14
	je .L11d60a
	lea rsi, [r14 + 8]
	lea rdi, [rsp + 8]
	mov edx, 4
	call memcpy_import
	mov r15d, dword ptr [rsp + 8]
	jmp .L11d60d
.L11d60a:
	xor r15d, r15d
.L11d60d:
	mov dword ptr [rsp + 8], 18
	lea rsi, [rsp + 8]
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	mov rdi, qword ptr [rip + hooks_block_484880]
	call get_hook_original
	lea rdi, [rsp + 64]
	call rax
	mov dword ptr [rsp + 8], r12d
	lea rsi, [rsp + 8]
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	test r14, r14
	je .L11d671
	add r14, 8
	mov dword ptr [rsp + 8], r15d
	lea rsi, [rsp + 8]
	mov edx, 4
	mov rdi, r14
	call memcpy_import
.L11d671:
	lea rsp, [rbp - 32]
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size detour_sprite_adjust, . - detour_sprite_adjust
.endif

// Sets the target id and clears the adjusted count.
.ifndef FROM_C_set_sprite_adjust_target
	.section .text.set_sprite_adjust_target,"ax",@progbits
	.globl set_sprite_adjust_target
	.type set_sprite_adjust_target,@function
set_sprite_adjust_target:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + hooks_int_484898], 0
	mov dword ptr [rip + hooks_int_48489c], edi
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_sprite_adjust_target, . - set_sprite_adjust_target
.endif

// Clears the sprite hook globals.
.ifndef FROM_C_reset_sprite_hooks
	.section .text.reset_sprite_hooks,"ax",@progbits
	.globl reset_sprite_hooks
	.type reset_sprite_hooks,@function
reset_sprite_hooks:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rip + hooks_block_484880], xmm0
	mov qword ptr [rip + hooks_long_484890], 0
	mov dword ptr [rip + hooks_int_48489c], 0
	mov dword ptr [rip + hooks_int_484898], 0
	mov dword ptr [rip + hooks_int_4848a0], 0
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size reset_sprite_hooks, . - reset_sprite_hooks
.endif

// Stores the functions for hooking and resolving natives.
.ifndef FROM_C_set_hook_installer_functions
	.section .text.set_hook_installer_functions,"ax",@progbits
	.globl set_hook_installer_functions
	.type set_hook_installer_functions,@function
set_hook_installer_functions:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + hooks_long_488c60], rdi
	mov qword ptr [rip + hooks_long_488c68], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_hook_installer_functions, . - set_hook_installer_functions
.endif

// Returns the address of the hook record table.
.ifndef FROM_C_get_hook_table
	.section .text.get_hook_table,"ax",@progbits
	.globl get_hook_table
	.type get_hook_table,@function
get_hook_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + hooks_data_488c70]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_hook_table, . - get_hook_table
.endif

// Registers a callback run after a hooked function.
.ifndef FROM_C_add_after_hook_listener
	.section .text.add_after_hook_listener,"ax",@progbits
	.globl add_after_hook_listener
	.type add_after_hook_listener,@function
add_after_hook_listener:
	test rsi, rsi
	je .L11e058
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_or_add_hook_record
	test eax, eax
	js .L11e054
	mov ecx, eax
	imul rdx, rcx, 56
	lea rsi, [rip + hooks_block_488e70]
	lea rax, [rdx + rsi]
	add rax, 24
	mov rdx, qword ptr [rdx + rsi + 24]
	test rdx, rdx
	je .L11e05b
	cmp rdx, rbx
	je .L11e05b
	lea rdx, [rax + 8]
	mov rsi, qword ptr [rax + 8]
	test rsi, rsi
	je .L11e05e
	cmp rsi, rbx
	je .L11e05e
	lea rdx, [rax + 16]
	mov rsi, qword ptr [rax + 16]
	test rsi, rsi
	je .L11e05e
	cmp rsi, rbx
	je .L11e05e
	mov rsi, qword ptr [rax + 24]
	add rax, 24
	mov rdx, rax
	test rsi, rsi
	je .L11e05e
	cmp rsi, rbx
	je .L11e05e
.L11e054:
	xor eax, eax
	jmp .L11e083
.L11e058:
	xor eax, eax
	ret
.L11e05b:
	mov rdx, rax
.L11e05e:
	mov qword ptr [rdx], rbx
	shl rcx, 5
	lea rdx, [rip + hooks_data_488c70]
	mov esi, 1
	xor eax, eax
	lock
	cmpxchg dword ptr [rcx + rdx], esi
	sete cl
	cmp eax, 3
	setne al
	or al, cl
.L11e083:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size add_after_hook_listener, . - add_after_hook_listener
.endif

// Finds the record of a target address or claims a free one.
.ifndef FROM_C_find_or_add_hook_record
	.section .text.find_or_add_hook_record,"ax",@progbits
	.globl find_or_add_hook_record
	.type find_or_add_hook_record,@function
find_or_add_hook_record:
	mov rcx, qword ptr [rip + hooks_block_4891b8]
	mov eax, 15
	cmp rcx, rdi
	je .L11e33a
	mov rdx, qword ptr [rip + hooks_block_489180]
	mov eax, 14
	cmp rdx, rdi
	je .L11e33a
	mov rsi, qword ptr [rip + hooks_block_489148]
	mov eax, 13
	cmp rsi, rdi
	je .L11e33a
	mov r8, qword ptr [rip + hooks_block_489110]
	mov eax, 12
	cmp r8, rdi
	je .L11e33a
	mov r9, qword ptr [rip + hooks_block_4890d8]
	mov eax, 11
	cmp r9, rdi
	je .L11e33a
	mov r10, qword ptr [rip + hooks_block_4890a0]
	mov eax, 10
	cmp r10, rdi
	je .L11e33a
	mov r11, qword ptr [rip + hooks_block_489068]
	mov eax, 9
	cmp r11, rdi
	je .L11e33a
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, qword ptr [rip + hooks_block_489030]
	mov eax, 8
	cmp rbx, rdi
	je .L11e32c
	mov r14, qword ptr [rip + hooks_block_488ff8]
	mov eax, 7
	cmp r14, rdi
	je .L11e32c
	mov r15, qword ptr [rip + hooks_block_488fc0]
	mov eax, 6
	cmp r15, rdi
	je .L11e32c
	mov r12, qword ptr [rip + hooks_block_488f88]
	mov eax, 5
	cmp r12, rdi
	je .L11e32c
	mov r13, qword ptr [rip + hooks_block_488f50]
	mov eax, 4
	mov qword ptr [rbp - 72], r13
	cmp r13, rdi
	je .L11e32c
	mov r13, qword ptr [rip + hooks_block_488f18]
	mov eax, 3
	mov qword ptr [rbp - 64], r13
	cmp r13, rdi
	je .L11e32c
	mov r13, qword ptr [rip + hooks_block_488ee0]
	mov eax, 2
	mov qword ptr [rbp - 56], r13
	cmp r13, rdi
	je .L11e32c
	mov r13, qword ptr [rip + hooks_block_488ea8]
	mov eax, 1
	mov qword ptr [rbp - 48], r13
	cmp r13, rdi
	je .L11e32c
	mov r13, qword ptr [rip + hooks_block_488e70]
	xor eax, eax
	cmp r13, rdi
	je .L11e32c
	xor eax, eax
	neg rcx
	mov ecx, 0
	sbb ecx, ecx
	or ecx, 15
	test rdx, rdx
	mov edx, 14
	cmovne edx, ecx
	test rsi, rsi
	mov ecx, 13
	cmovne ecx, edx
	test r8, r8
	mov edx, 12
	cmovne edx, ecx
	test r9, r9
	mov ecx, 11
	cmovne ecx, edx
	test r10, r10
	mov edx, 10
	cmovne edx, ecx
	test r11, r11
	mov ecx, 9
	cmovne ecx, edx
	test rbx, rbx
	mov edx, 8
	cmovne edx, ecx
	test r14, r14
	mov ecx, 7
	cmovne ecx, edx
	test r15, r15
	mov edx, 6
	cmovne edx, ecx
	test r12, r12
	mov ecx, 5
	cmovne ecx, edx
	cmp qword ptr [rbp - 72], 0
	mov edx, 4
	cmovne edx, ecx
	cmp qword ptr [rbp - 64], 0
	mov ecx, 3
	cmovne ecx, edx
	cmp qword ptr [rbp - 56], 0
	mov edx, 2
	cmovne edx, ecx
	cmp qword ptr [rbp - 48], 0
	mov r14d, 1
	cmovne r14d, edx
	test r13, r13
	cmove r14d, eax
	test rdi, rdi
	je .L11e327
	mov rax, qword ptr [rip + hooks_long_488c68]
	test rax, rax
	je .L11e327
	mov rbx, rdi
	call rax
	test r14d, r14d
	js .L11e327
	mov rcx, rax
	test rax, rax
	je .L11e327
	mov rdx, qword ptr [rip + hooks_long_488c60]
	test rdx, rdx
	mov eax, 4294967295
	je .L11e32c
	mov eax, r14d
	imul rsi, rax, 56
	lea rdi, [rip + hooks_block_488e70]
	mov qword ptr [rsi + rdi], rbx
	mov rsi, rax
	shl rsi, 5
	lea rdi, [rip + hooks_data_488c70]
	mov qword ptr [rsi + rdi + 8], rcx
	mov dword ptr [rsi + rdi + 4], 1
	mov rax, qword ptr [rdx + 8*rax]
	mov qword ptr [rsi + rdi + 16], rax
	mov eax, r14d
	jmp .L11e32c
.L11e327:
	mov eax, 4294967295
.L11e32c:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L11e33a:
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size find_or_add_hook_record, . - find_or_add_hook_record
.endif

// Registers a callback for a hooked function.
.ifndef FROM_C_add_hook_listener
	.section .text.add_hook_listener,"ax",@progbits
	.globl add_hook_listener
	.type add_hook_listener,@function
add_hook_listener:
	test rsi, rsi
	je .L11e391
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_or_add_hook_record
	test eax, eax
	js .L11e38d
	mov ecx, eax
	imul rdx, rcx, 56
	lea rsi, [rip + hooks_block_488e70]
	lea rax, [rdx + rsi]
	add rax, 8
	mov rdx, qword ptr [rdx + rsi + 8]
	test rdx, rdx
	je .L11e394
	cmp rdx, rbx
	je .L11e394
	mov rdx, qword ptr [rax + 8]
	add rax, 8
	test rdx, rdx
	je .L11e394
	cmp rdx, rbx
	je .L11e394
.L11e38d:
	xor eax, eax
	jmp .L11e3b9
.L11e391:
	xor eax, eax
	ret
.L11e394:
	mov qword ptr [rax], rbx
	shl rcx, 5
	lea rdx, [rip + hooks_data_488c70]
	mov esi, 1
	xor eax, eax
	lock
	cmpxchg dword ptr [rcx + rdx], esi
	sete cl
	cmp eax, 3
	setne al
	or al, cl
.L11e3b9:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size add_hook_listener, . - add_hook_listener
.endif

// Installs a detour on an address and returns the hook state.
.ifndef FROM_C_install_hook
	.section .text.install_hook,"ax",@progbits
	.globl install_hook
	.type install_hook,@function
install_hook:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L11e4d1
	mov ecx, 15
	cmp qword ptr [rip + hooks_long_488e58], rdi
	je .L11e4c2
	mov ecx, 14
	cmp qword ptr [rip + hooks_long_488e38], rdi
	je .L11e4c2
	mov ecx, 13
	cmp qword ptr [rip + hooks_long_488e18], rdi
	je .L11e4c2
	mov ecx, 12
	cmp qword ptr [rip + hooks_long_488df8], rdi
	je .L11e4c2
	mov ecx, 11
	cmp qword ptr [rip + hooks_long_488dd8], rdi
	je .L11e4c2
	mov ecx, 10
	cmp qword ptr [rip + hooks_long_488db8], rdi
	je .L11e4c2
	mov ecx, 9
	cmp qword ptr [rip + hooks_long_488d98], rdi
	je .L11e4c2
	mov ecx, 8
	cmp qword ptr [rip + hooks_long_488d78], rdi
	je .L11e4c2
	mov ecx, 7
	cmp qword ptr [rip + hooks_long_488d58], rdi
	je .L11e4c2
	mov ecx, 6
	cmp qword ptr [rip + hooks_long_488d38], rdi
	je .L11e4c2
	mov ecx, 5
	cmp qword ptr [rip + hooks_long_488d18], rdi
	je .L11e4c2
	mov ecx, 4
	cmp qword ptr [rip + hooks_long_488cf8], rdi
	je .L11e4c2
	mov ecx, 3
	cmp qword ptr [rip + hooks_long_488cd8], rdi
	je .L11e4c2
	mov ecx, 2
	cmp qword ptr [rip + hooks_long_488cb8], rdi
	je .L11e4c2
	mov ecx, 1
	cmp qword ptr [rip + hooks_long_488c98], rdi
	je .L11e4c2
	xor ecx, ecx
	cmp qword ptr [rip + hooks_long_488c78], rdi
	jne .L11e4d7
.L11e4c2:
	shl ecx, 5
	lea rax, [rip + hooks_data_488c70]
	mov ecx, dword ptr [rcx + rax]
	jmp .L11e4d3
.L11e4d1:
	xor ecx, ecx
.L11e4d3:
	mov eax, ecx
	pop rbp
	ret
.L11e4d7:
	cmp rcx, qword ptr [rip + hooks_block_4891b8]
	mov eax, 0
	sbb eax, eax
	or eax, 15
	cmp qword ptr [rip + hooks_block_489180], 0
	mov edx, 14
	cmovne edx, eax
	cmp qword ptr [rip + hooks_block_489148], 0
	mov eax, 13
	cmovne eax, edx
	cmp qword ptr [rip + hooks_block_489110], 0
	mov edx, 12
	cmovne edx, eax
	cmp qword ptr [rip + hooks_block_4890d8], 0
	mov eax, 11
	cmovne eax, edx
	cmp qword ptr [rip + hooks_block_4890a0], 0
	mov edx, 10
	cmovne edx, eax
	cmp qword ptr [rip + hooks_block_489068], 0
	mov eax, 9
	cmovne eax, edx
	cmp qword ptr [rip + hooks_block_489030], 0
	mov edx, 8
	cmovne edx, eax
	cmp qword ptr [rip + hooks_block_488ff8], 0
	mov eax, 7
	cmovne eax, edx
	cmp qword ptr [rip + hooks_block_488fc0], 0
	mov edx, 6
	cmovne edx, eax
	cmp qword ptr [rip + hooks_block_488f88], 0
	mov eax, 5
	cmovne eax, edx
	cmp qword ptr [rip + hooks_block_488f50], 0
	mov edx, 4
	cmovne edx, eax
	cmp qword ptr [rip + hooks_block_488f18], 0
	mov eax, 3
	cmovne eax, edx
	cmp qword ptr [rip + hooks_block_488ee0], 0
	mov edx, 2
	cmovne edx, eax
	cmp qword ptr [rip + hooks_block_488ea8], 0
	mov eax, 1
	cmovne eax, edx
	cmp qword ptr [rip + hooks_block_488e70], 0
	cmove eax, ecx
	test rsi, rsi
	je .L11e4d3
	test eax, eax
	js .L11e4d3
	mov edx, eax
	imul rax, rdx, 56
	lea rcx, [rip + hooks_block_488e70]
	mov qword ptr [rax + rcx], rdi
	shl rdx, 5
	lea r8, [rip + hooks_data_488c70]
	mov qword ptr [rdx + r8 + 8], rdi
	mov qword ptr [rdx + r8 + 16], rsi
	mov dword ptr [rdx + r8 + 4], 0
	mov ecx, 1
	xor eax, eax
	lock
	cmpxchg dword ptr [rdx + r8], ecx
	jmp .L11e4d3
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size install_hook, . - install_hook
.endif

// Resolves a script function by hash and installs a detour on it.
.ifndef FROM_C_install_native_hook
	.section .text.install_native_hook,"ax",@progbits
	.globl install_native_hook
	.type install_native_hook,@function
install_native_hook:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .L11e762
	mov rax, qword ptr [rip + hooks_long_488c68]
	test rax, rax
	je .L11e762
	mov r14, rsi
	call rax
	test rax, rax
	je .L11e762
	mov ebx, 15
	cmp qword ptr [rip + hooks_long_488e58], rax
	je .L11e755
	mov ebx, 14
	cmp qword ptr [rip + hooks_long_488e38], rax
	je .L11e755
	mov ebx, 13
	cmp qword ptr [rip + hooks_long_488e18], rax
	je .L11e755
	mov ebx, 12
	cmp qword ptr [rip + hooks_long_488df8], rax
	je .L11e755
	mov ebx, 11
	cmp qword ptr [rip + hooks_long_488dd8], rax
	je .L11e755
	mov ebx, 10
	cmp qword ptr [rip + hooks_long_488db8], rax
	je .L11e755
	mov ebx, 9
	cmp qword ptr [rip + hooks_long_488d98], rax
	je .L11e755
	mov ebx, 8
	cmp qword ptr [rip + hooks_long_488d78], rax
	je .L11e755
	mov ebx, 7
	cmp qword ptr [rip + hooks_long_488d58], rax
	je .L11e755
	mov ebx, 6
	cmp qword ptr [rip + hooks_long_488d38], rax
	je .L11e755
	mov ebx, 5
	cmp qword ptr [rip + hooks_long_488d18], rax
	je .L11e755
	mov ebx, 4
	cmp qword ptr [rip + hooks_long_488cf8], rax
	je .L11e755
	mov ebx, 3
	cmp qword ptr [rip + hooks_long_488cd8], rax
	je .L11e755
	mov ebx, 2
	cmp qword ptr [rip + hooks_long_488cb8], rax
	je .L11e755
	mov ebx, 1
	cmp qword ptr [rip + hooks_long_488c98], rax
	je .L11e755
	xor ebx, ebx
	cmp qword ptr [rip + hooks_long_488c78], rax
	jne .L11e769
.L11e755:
	shl ebx, 5
	lea rax, [rip + hooks_data_488c70]
	mov ebx, dword ptr [rbx + rax]
.L11e762:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
.L11e769:
	cmp rbx, qword ptr [rip + hooks_block_4891b8]
	mov ecx, 0
	sbb ecx, ecx
	or ecx, 15
	cmp qword ptr [rip + hooks_block_489180], 0
	mov edx, 14
	cmovne edx, ecx
	cmp qword ptr [rip + hooks_block_489148], 0
	mov ecx, 13
	cmovne ecx, edx
	cmp qword ptr [rip + hooks_block_489110], 0
	mov edx, 12
	cmovne edx, ecx
	cmp qword ptr [rip + hooks_block_4890d8], 0
	mov ecx, 11
	cmovne ecx, edx
	cmp qword ptr [rip + hooks_block_4890a0], 0
	mov edx, 10
	cmovne edx, ecx
	cmp qword ptr [rip + hooks_block_489068], 0
	mov ecx, 9
	cmovne ecx, edx
	cmp qword ptr [rip + hooks_block_489030], 0
	mov edx, 8
	cmovne edx, ecx
	cmp qword ptr [rip + hooks_block_488ff8], 0
	mov ecx, 7
	cmovne ecx, edx
	cmp qword ptr [rip + hooks_block_488fc0], 0
	mov edx, 6
	cmovne edx, ecx
	cmp qword ptr [rip + hooks_block_488f88], 0
	mov ecx, 5
	cmovne ecx, edx
	cmp qword ptr [rip + hooks_block_488f50], 0
	mov edx, 4
	cmovne edx, ecx
	cmp qword ptr [rip + hooks_block_488f18], 0
	mov ecx, 3
	cmovne ecx, edx
	cmp qword ptr [rip + hooks_block_488ee0], 0
	mov edx, 2
	cmovne edx, ecx
	cmp qword ptr [rip + hooks_block_488ea8], 0
	mov ecx, 1
	cmovne ecx, edx
	cmp qword ptr [rip + hooks_block_488e70], 0
	cmove ecx, ebx
	test r14, r14
	je .L11e762
	test ecx, ecx
	js .L11e762
	mov ecx, ecx
	imul rdx, rcx, 56
	lea rsi, [rip + hooks_block_488e70]
	mov qword ptr [rdx + rsi], rax
	shl rcx, 5
	lea rdx, [rip + hooks_data_488c70]
	mov qword ptr [rcx + rdx + 8], rax
	mov qword ptr [rcx + rdx + 16], r14
	mov dword ptr [rcx + rdx + 4], 1
	mov ebx, 1
	xor eax, eax
	lock
	cmpxchg dword ptr [rcx + rdx], ebx
	jmp .L11e762
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size install_native_hook, . - install_native_hook
.endif

// Returns the code address of a script function hash.
.ifndef FROM_C_resolve_native_address
	.section .text.resolve_native_address,"ax",@progbits
	.globl resolve_native_address
	.type resolve_native_address,@function
resolve_native_address:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L11e8d8
	mov rax, qword ptr [rip + hooks_long_488c68]
	test rax, rax
	je .L11e8d8
	pop rbp
	jmp rax
.L11e8d8:
	xor eax, eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size resolve_native_address, . - resolve_native_address
.endif

// Returns the saved original of a hooked address.
.ifndef FROM_C_get_hook_original
	.section .text.get_hook_original,"ax",@progbits
	.globl get_hook_original
	.type get_hook_original,@function
get_hook_original:
	cmp qword ptr [rip + hooks_long_488c78], rdi
	jne .L11e8f5
	lea rax, [rip + hooks_data_488c70]
	jmp .L11ea16
.L11e8f5:
	cmp qword ptr [rip + hooks_long_488c98], rdi
	jne .L11e90a
	lea rax, [rip + hooks_data_488c90]
	jmp .L11ea16
.L11e90a:
	cmp qword ptr [rip + hooks_long_488cb8], rdi
	jne .L11e91f
	lea rax, [rip + hooks_data_488cb0]
	jmp .L11ea16
.L11e91f:
	cmp qword ptr [rip + hooks_long_488cd8], rdi
	jne .L11e934
	lea rax, [rip + hooks_data_488cd0]
	jmp .L11ea16
.L11e934:
	cmp qword ptr [rip + hooks_long_488cf8], rdi
	jne .L11e949
	lea rax, [rip + hooks_data_488cf0]
	jmp .L11ea16
.L11e949:
	cmp qword ptr [rip + hooks_long_488d18], rdi
	jne .L11e95e
	lea rax, [rip + hooks_data_488d10]
	jmp .L11ea16
.L11e95e:
	cmp qword ptr [rip + hooks_long_488d38], rdi
	jne .L11e973
	lea rax, [rip + hooks_data_488d30]
	jmp .L11ea16
.L11e973:
	cmp qword ptr [rip + hooks_long_488d58], rdi
	jne .L11e988
	lea rax, [rip + hooks_data_488d50]
	jmp .L11ea16
.L11e988:
	cmp qword ptr [rip + hooks_long_488d78], rdi
	jne .L11e99a
	lea rax, [rip + hooks_data_488d70]
	jmp .L11ea16
.L11e99a:
	cmp qword ptr [rip + hooks_long_488d98], rdi
	jne .L11e9ac
	lea rax, [rip + hooks_data_488d90]
	jmp .L11ea16
.L11e9ac:
	cmp qword ptr [rip + hooks_long_488db8], rdi
	jne .L11e9be
	lea rax, [rip + hooks_data_488db0]
	jmp .L11ea16
.L11e9be:
	cmp qword ptr [rip + hooks_long_488dd8], rdi
	jne .L11e9d0
	lea rax, [rip + hooks_data_488dd0]
	jmp .L11ea16
.L11e9d0:
	cmp qword ptr [rip + hooks_long_488df8], rdi
	jne .L11e9e2
	lea rax, [rip + hooks_data_488df0]
	jmp .L11ea16
.L11e9e2:
	cmp qword ptr [rip + hooks_long_488e18], rdi
	jne .L11e9f4
	lea rax, [rip + hooks_data_488e10]
	jmp .L11ea16
.L11e9f4:
	cmp qword ptr [rip + hooks_long_488e38], rdi
	jne .L11ea06
	lea rax, [rip + hooks_data_488e30]
	jmp .L11ea16
.L11ea06:
	cmp qword ptr [rip + hooks_long_488e58], rdi
	jne .L11ea20
	lea rax, [rip + hooks_data_488e50]
.L11ea16:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rax + 24]
	pop rbp
	ret
.L11ea20:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_hook_original, . - get_hook_original
.endif

// Calls the registered callbacks of a hook slot with the call's data.
.ifndef FROM_C_run_hook_listeners
	.section .text.run_hook_listeners,"ax",@progbits
	.globl run_hook_listeners
	.type run_hook_listeners,@function
run_hook_listeners:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp edi, 15
	ja .L11eb2d
	mov rbx, rsi
	test rsi, rsi
	je .L11eb2d
	mov r14d, edi
	mov rdi, rbx
	call is_current_native_context
	test al, al
	jne .L11eb2d
	mov eax, r14d
	imul r12, rax, 56
	lea r13, [rip + hooks_block_488e70]
	lea r15, [r12 + r13]
	add r15, 8
	shl rax, 5
	lea rcx, [rip + hooks_data_488c70]
	lea r14, [rax + rcx]
	add r14, 24
	mov rax, qword ptr [r12 + r13 + 8]
	test rax, rax
	je .L11eaa1
	mov rsi, qword ptr [r14]
	mov rdi, rbx
	call rax
.L11eaa1:
	mov rax, qword ptr [r15 + 8]
	test rax, rax
	je .L11eab2
	mov rsi, qword ptr [r14]
	mov rdi, rbx
	call rax
.L11eab2:
	lea r14, [r12 + r13]
	lea r15, [r12 + r13]
	add r15, 24
	mov rax, qword ptr [r12 + r13 + 24]
	test rax, rax
	je .L11ead7
	mov rdi, qword ptr [r14]
	mov edx, dword ptr [rbx + 16]
	mov rsi, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	call rax
.L11ead7:
	mov rax, qword ptr [r15 + 8]
	test rax, rax
	je .L11eaef
	mov rdi, qword ptr [r14]
	mov edx, dword ptr [rbx + 16]
	mov rsi, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	call rax
.L11eaef:
	mov rax, qword ptr [r15 + 16]
	test rax, rax
	je .L11eb07
	mov rdi, qword ptr [r14]
	mov edx, dword ptr [rbx + 16]
	mov rsi, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	call rax
.L11eb07:
	mov rax, qword ptr [r15 + 24]
	test rax, rax
	je .L11eb2d
	mov rdi, qword ptr [r14]
	mov edx, dword ptr [rbx + 16]
	mov rsi, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
.L11eb2d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size run_hook_listeners, . - run_hook_listeners
.endif

// Clears all hook records and listeners.
.ifndef FROM_C_reset_hook_table
	.section .text.reset_hook_table,"ax",@progbits
	.globl reset_hook_table
	.type reset_hook_table,@function
reset_hook_table:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movaps xmmword ptr [rip + hooks_block_488c80], xmm0
	movaps xmmword ptr [rip + hooks_data_488c70], xmm0
	movaps xmmword ptr [rip + hooks_block_488e70], xmm0
	movaps xmmword ptr [rip + hooks_block_488e80], xmm0
	movaps xmmword ptr [rip + hooks_block_488e90], xmm0
	mov qword ptr [rip + hooks_long_488ea0], 0
	movaps xmmword ptr [rip + hooks_data_488c90], xmm0
	movaps xmmword ptr [rip + hooks_block_488ca0], xmm0
	movups xmmword ptr [rip + hooks_block_488ea8], xmm0
	movups xmmword ptr [rip + hooks_block_488eb8], xmm0
	movups xmmword ptr [rip + hooks_block_488ec8], xmm0
	mov qword ptr [rip + hooks_long_488ed8], 0
	movaps xmmword ptr [rip + hooks_data_488cb0], xmm0
	movaps xmmword ptr [rip + hooks_block_488cc0], xmm0
	movaps xmmword ptr [rip + hooks_block_488f00], xmm0
	movaps xmmword ptr [rip + hooks_block_488ef0], xmm0
	movaps xmmword ptr [rip + hooks_block_488ee0], xmm0
	mov qword ptr [rip + hooks_long_488f10], 0
	movaps xmmword ptr [rip + hooks_block_488ce0], xmm0
	movaps xmmword ptr [rip + hooks_data_488cd0], xmm0
	movups xmmword ptr [rip + hooks_block_488f38], xmm0
	movups xmmword ptr [rip + hooks_block_488f28], xmm0
	movups xmmword ptr [rip + hooks_block_488f18], xmm0
	mov qword ptr [rip + hooks_long_488f48], 0
	movaps xmmword ptr [rip + hooks_block_488d00], xmm0
	movaps xmmword ptr [rip + hooks_data_488cf0], xmm0
	movaps xmmword ptr [rip + hooks_block_488f70], xmm0
	movaps xmmword ptr [rip + hooks_block_488f60], xmm0
	movaps xmmword ptr [rip + hooks_block_488f50], xmm0
	mov qword ptr [rip + hooks_long_488f80], 0
	movaps xmmword ptr [rip + hooks_block_488d20], xmm0
	movaps xmmword ptr [rip + hooks_data_488d10], xmm0
	movups xmmword ptr [rip + hooks_block_488fa8], xmm0
	movups xmmword ptr [rip + hooks_block_488f98], xmm0
	movups xmmword ptr [rip + hooks_block_488f88], xmm0
	mov qword ptr [rip + hooks_long_488fb8], 0
	movaps xmmword ptr [rip + hooks_block_488d40], xmm0
	movaps xmmword ptr [rip + hooks_data_488d30], xmm0
	movaps xmmword ptr [rip + hooks_block_488fe0], xmm0
	movaps xmmword ptr [rip + hooks_block_488fd0], xmm0
	movaps xmmword ptr [rip + hooks_block_488fc0], xmm0
	mov qword ptr [rip + hooks_long_488ff0], 0
	movaps xmmword ptr [rip + hooks_block_488d60], xmm0
	movaps xmmword ptr [rip + hooks_data_488d50], xmm0
	movups xmmword ptr [rip + hooks_block_489018], xmm0
	movups xmmword ptr [rip + hooks_block_489008], xmm0
	movups xmmword ptr [rip + hooks_block_488ff8], xmm0
	mov qword ptr [rip + hooks_long_489028], 0
	movaps xmmword ptr [rip + hooks_block_488d80], xmm0
	movaps xmmword ptr [rip + hooks_data_488d70], xmm0
	movaps xmmword ptr [rip + hooks_block_489050], xmm0
	movaps xmmword ptr [rip + hooks_block_489040], xmm0
	movaps xmmword ptr [rip + hooks_block_489030], xmm0
	mov qword ptr [rip + hooks_long_489060], 0
	movaps xmmword ptr [rip + hooks_block_488da0], xmm0
	movaps xmmword ptr [rip + hooks_data_488d90], xmm0
	movups xmmword ptr [rip + hooks_block_489088], xmm0
	movups xmmword ptr [rip + hooks_block_489078], xmm0
	movups xmmword ptr [rip + hooks_block_489068], xmm0
	mov qword ptr [rip + hooks_long_489098], 0
	movaps xmmword ptr [rip + hooks_block_488dc0], xmm0
	movaps xmmword ptr [rip + hooks_data_488db0], xmm0
	movaps xmmword ptr [rip + hooks_block_4890c0], xmm0
	movaps xmmword ptr [rip + hooks_block_4890b0], xmm0
	movaps xmmword ptr [rip + hooks_block_4890a0], xmm0
	mov qword ptr [rip + hooks_long_4890d0], 0
	movaps xmmword ptr [rip + hooks_block_488de0], xmm0
	movaps xmmword ptr [rip + hooks_data_488dd0], xmm0
	movups xmmword ptr [rip + hooks_block_4890f8], xmm0
	movups xmmword ptr [rip + hooks_block_4890e8], xmm0
	movups xmmword ptr [rip + hooks_block_4890d8], xmm0
	mov qword ptr [rip + hooks_long_489108], 0
	movaps xmmword ptr [rip + hooks_block_488e00], xmm0
	movaps xmmword ptr [rip + hooks_data_488df0], xmm0
	movaps xmmword ptr [rip + hooks_block_489130], xmm0
	movaps xmmword ptr [rip + hooks_block_489120], xmm0
	movaps xmmword ptr [rip + hooks_block_489110], xmm0
	mov qword ptr [rip + hooks_long_489140], 0
	movaps xmmword ptr [rip + hooks_block_488e20], xmm0
	movaps xmmword ptr [rip + hooks_data_488e10], xmm0
	movups xmmword ptr [rip + hooks_block_489168], xmm0
	movups xmmword ptr [rip + hooks_block_489158], xmm0
	movups xmmword ptr [rip + hooks_block_489148], xmm0
	mov qword ptr [rip + hooks_long_489178], 0
	movaps xmmword ptr [rip + hooks_block_488e40], xmm0
	movaps xmmword ptr [rip + hooks_data_488e30], xmm0
	movaps xmmword ptr [rip + hooks_block_4891a0], xmm0
	movaps xmmword ptr [rip + hooks_block_489190], xmm0
	movaps xmmword ptr [rip + hooks_block_489180], xmm0
	mov qword ptr [rip + hooks_long_4891b0], 0
	movaps xmmword ptr [rip + hooks_block_488e60], xmm0
	movaps xmmword ptr [rip + hooks_data_488e50], xmm0
	movups xmmword ptr [rip + hooks_block_4891d8], xmm0
	movups xmmword ptr [rip + hooks_block_4891c8], xmm0
	movups xmmword ptr [rip + hooks_block_4891b8], xmm0
	mov qword ptr [rip + hooks_long_4891e8], 0
	mov qword ptr [rip + hooks_long_488c60], 0
	mov qword ptr [rip + hooks_long_488c68], 0
	pop rbp
	ret
	int3
	.size reset_hook_table, . - reset_hook_table
.endif
