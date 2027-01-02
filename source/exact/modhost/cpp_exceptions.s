// The exact code of modhost/cpp_exceptions.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Raises the out of range error for basic_string.
.ifndef FROM_C_throw_string_out_of_range
	.section .text.throw_string_out_of_range,"ax",@progbits
	.globl throw_string_out_of_range
	.type throw_string_out_of_range,@function
throw_string_out_of_range:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aBasicString]
	call throw_out_of_range
	.globl inside_36e46
inside_36e46:
	push rbp
	mov rbp, rsp
	test byte ptr [rdi], 1
	jne .L36e51
	pop rbp
	ret
.L36e51:
	mov rdi, qword ptr [rdi + 16]
	pop rbp
	jmp operator_delete
	int3
	.size throw_string_out_of_range, . - throw_string_out_of_range
.endif

// Reports that bad_array_new_length was thrown with exceptions off.
.ifndef FROM_C_throw_bad_array_new_length
	.section .text.throw_bad_array_new_length,"ax",@progbits
	.globl throw_bad_array_new_length
	.type throw_bad_array_new_length,@function
throw_bad_array_new_length:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aBadArrayNewLen]
	xor eax, eax
	call inside_37813
	.size throw_bad_array_new_length, . - throw_bad_array_new_length
.endif

// Reports an out_of_range error with a message, with exceptions off.
.ifndef FROM_C_throw_out_of_range
	.section .text.throw_out_of_range,"ax",@progbits
	.globl throw_out_of_range
	.type throw_out_of_range,@function
throw_out_of_range:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + aOutOfRangeWasT]
	xor eax, eax
	call inside_37813
	.size throw_out_of_range, . - throw_out_of_range
.endif

// Reports a length_error with a message, with exceptions off.
.ifndef FROM_C_throw_length_error
	.section .text.throw_length_error,"ax",@progbits
	.globl throw_length_error
	.type throw_length_error,@function
throw_length_error:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + aLengthErrorWas]
	xor eax, eax
	call inside_37813
	.size throw_length_error, . - throw_length_error
.endif

// Handles a fault of a mod, emulating calls into missing game code and resuming.
.ifndef FROM_C_handle_mod_crash
	.section .text.handle_mod_crash,"ax",@progbits
	.globl handle_mod_crash
	.type handle_mod_crash,@function
handle_mod_crash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1480
	mov rbx, rcx
	mov dword ptr [rbp - 44], edx
	mov r12, rsi
	mov r13d, edi
	mov r14, qword ptr [rcx + 128]
	call get_game_image_base
	sub r14, rax
	call get_game_image_size
	cmp r14, rax
	mov dword ptr [rbp - 68], r13d
	jae .L414d0
	mov r15, qword ptr [rbx + 128]
	cmp r13d, 3221225501
	jne .L414d5
	xor r13d, r13d
	mov r14b, 1
	jmp .L4150d
.L414d0:
	xor r14d, r14d
	jmp .L414e4
.L414d5:
	mov rdi, r15
	call is_listed_image_page
	mov r14d, eax
	xor r14b, 1
.L414e4:
	xor eax, eax
	mov r15, qword ptr [rbx + 128]
	cmp r13d, 3221225477
	sete r13b
	jne .L41527
	test r12, r12
	je .L41527
	cmp r15, r12
	sete al
	or al, r14b
	mov r13b, 1
	je .L41511
.L4150d:
	xor eax, eax
	jmp .L41527
.L41511:
	movzx esi, byte ptr [rbp - 44]
	mov rdi, r12
	call is_address_in_heap_region
	mov r15, qword ptr [rbx + 128]
	xor r14d, r14d
.L41527:
	lea rcx, [rip + copy_bytes_and_succeed]
	cmp r15, rcx
	jb .L41555
	lea rcx, [rip + inside_44afe]
	cmp r15, rcx
	jae .L41555
	lea rax, [rip + return_zero_stub_44b04]
.L41546:
	mov qword ptr [rbx + 128], rax
	mov r14b, 1
	jmp .L41894
.L41555:
	mov dword ptr [rbp - 52], eax
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 88], 0
	movups xmm0, xmmword ptr [rbx + 8]
	movaps xmmword ptr [rbp - 128], xmm0
	movdqa xmm0, xmmword ptr [rbx + 64]
	movdqa xmmword ptr [rbp - 112], xmm0
	mov r12, qword ptr [rbx + 32]
	call get_game_image_base
	sub r15, rax
	call get_game_image_size
	cmp r15, rax
	jae .L415cd
	mov r15d, dword ptr [rbx + 128]
	call get_game_image_base
	sub r15d, eax
	lea rsi, [rbp - 1520]
	mov edi, r15d
	call find_native_by_offset
	test al, al
	je .L415cd
	mov rax, qword ptr [rbp - 1520]
	mov qword ptr [rbx + 16], rax
	call get_native_caller_standin
	mov qword ptr [rbx + 128], rax
	mov r15d, 2
	jmp .L415fe
.L415cd:
	xor r15d, r15d
	test r14b, r14b
	je .L415fe
	add r12, 40
	mov r14d, dword ptr [rbx + 128]
	call get_game_image_base
	sub r14d, eax
	lea rsi, [rbp - 128]
	lea rcx, [rbp - 88]
	mov edi, r14d
	mov rdx, r12
	call resolve_pc_game_call
	mov r15d, eax
.L415fe:
	mov rax, qword ptr [rbp - 88]
	test rax, rax
	je .L41616
	mov qword ptr [rbx], rax
	call get_game_call_bridge
	mov qword ptr [rbx + 128], rax
.L41616:
	mov r14b, 1
	cmp r15d, 2
	je .L41894
	movzx eax, r13b
	lea r12d, [rax + rax]
	test al, al
	je .L41665
	cmp byte ptr [rbp - 44], 0
	jne .L41665
	mov r13, qword ptr [rbx + 128]
	call get_game_image_base
	sub r13, rax
	call get_game_image_size
	mov r12d, 2
	cmp r13, rax
	jb .L41665
	mov rdi, qword ptr [rbp - 64]
	call map_zero_page_for_missing_game
	test al, al
	jne .L41894
.L41665:
	mov dword ptr [rbp - 48], r15d
	lea rdi, [rbp - 1520]
	mov edx, 1232
	xor esi, esi
	call memset
	lea rdi, [rbp - 1400]
	mov ecx, 16
	mov rsi, rbx
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	lea r14, [rbp - 1104]
	lea rsi, [rbx + 144]
	mov edx, 256
	mov rdi, r14
	mov qword ptr [rbp - 80], rsi
	call memcpy_import
	mov r13, qword ptr [rbx + 128]
	mov qword ptr [r14 - 168], r13
	lea r15, [rip + memcpy]
	lea r14, [rbp - 280]
	mov edx, 152
	mov rdi, r14
	xor esi, esi
	call memset
	mov eax, dword ptr [rbp - 68]
	mov dword ptr [r14], eax
	mov qword ptr [r14 + 16], r13
	mov dword ptr [r14 + 24], r12d
	movzx eax, byte ptr [rbp - 44]
	mov qword ptr [r14 + 32], rax
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [r14 + 40], rax
	cmp r13, r15
	jb .L4175b
	lea rax, [rip + copy_bytes_and_succeed]
	cmp r13, rax
	jae .L4175b
	lea rdi, [rbp - 280]
	lea rsi, [rbp - 1520]
	call run_exception_handlers_once
	test al, al
	mov r15d, dword ptr [rbp - 48]
	jne .L418b1
	pshufd xmm0, xmmword ptr [rbp - 1328], 78
	movdqu xmmword ptr [rbp - 1352], xmm0
	mov rax, qword ptr [rbp - 1368]
	mov r14, qword ptr [rax]
	add rax, 8
	mov qword ptr [rbp - 1368], rax
	dec r14
	mov qword ptr [rbp - 1272], r14
	mov r12b, 1
	jmp .L417c6
.L4175b:
	call get_game_image_base
	sub r13, rax
	call get_game_image_size
	cmp r13, rax
	mov r15d, dword ptr [rbp - 48]
	jb .L41789
	mov rdi, qword ptr [rbp - 1272]
	call find_module_by_address
	test rax, rax
	je .L417a4
	cmp qword ptr [rax + 32], 0
	je .L417a4
.L41789:
	lea rdi, [rbp - 280]
	lea rsi, [rbp - 1520]
	call run_exception_handlers_once
	test al, al
	jne .L418b1
.L417a4:
	mov r14, qword ptr [rbp - 1272]
	call get_game_image_base
	sub r14, rax
	call get_game_image_size
	cmp r14, rax
	setb r12b
	mov r14, qword ptr [rbp - 1272]
.L417c6:
	call get_game_image_base
	sub r14, rax
	call get_game_image_size
	cmp r14, rax
	jae .L4181e
	test r15d, r15d
	jne .L417fd
	mov r14, qword ptr [rbp - 1272]
	call get_game_image_base
	sub r14, rax
	lea rdi, [rip + aTheModCallsAFu]
	mov rsi, r14
	xor eax, eax
	call write_log_line_cc1cc
.L417fd:
	mov rax, qword ptr [rbp - 1368]
	mov rdi, qword ptr [rax]
	dec rdi
	mov qword ptr [rbp - 1272], rdi
	add rax, 8
	mov qword ptr [rbp - 1368], rax
	jmp .L41825
.L4181e:
	mov rdi, qword ptr [rbp - 1272]
.L41825:
	call find_module_by_address
	test rax, rax
	je .L4186a
	cmp qword ptr [rax + 32], 0
	je .L4186a
	lea rsi, [rbp - 1520]
	mov rax, qword ptr [rsi + 248]
	lea rdi, [rbp - 280]
	mov qword ptr [rdi + 16], rax
	mov edx, 1
	call run_vectored_exception_search
	cmp eax, 2
	je .L418b1
	test eax, eax
	jne .L418a9
	cmp byte ptr [rbp - 52], 0
	jne .L41880
	jmp .L41891
.L4186a:
	cmp byte ptr [rbp - 52], 0
	je .L41891
	mov rdi, qword ptr [rbx + 128]
	call is_below_host_limit
	test al, al
	je .L41891
.L41880:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rbx
	call note_freed_game_memory
	mov r14d, eax
	jmp .L41894
.L41891:
	xor r14d, r14d
.L41894:
	mov eax, r14d
	add rsp, 1480
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L418a9:
	mov r14b, 1
	test r12b, r12b
	jne .L41894
.L418b1:
	mov ecx, 16
	mov rdi, rbx
	lea rsi, [rbp - 1400]
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov edx, 256
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rbp - 1104]
	call memcpy_import
	mov rax, qword ptr [rbp - 1272]
	jmp .L41546
	.size handle_mod_crash, . - handle_mod_crash
.endif

// Logs once per thread that reading memory the game gave back returns zeros.
.ifndef FROM_C_note_freed_game_memory
	.section .text.note_freed_game_memory,"ax",@progbits
	.globl note_freed_game_memory
	.type note_freed_game_memory,@function
note_freed_game_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	mov rdi, rsi
	call patch_faulting_instruction
	mov ebx, eax
	test al, al
	je .L4194f
	cmp dword ptr [rip + long_203d40], 0
	je .L41923
	mov r15, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor ecx, ecx
	cmp r15, rax
	jne .L41925
	mov ecx, dword ptr [rip + long_203d40]
	jmp .L41925
.L41923:
	xor ecx, ecx
.L41925:
	mov eax, ecx
	and eax, 31
	shr ecx, 3
	and ecx, 28
	lea rdx, [rip + cpp_exceptions_data_2a3148]
	lock
	bts dword ptr [rcx + rdx], eax
	jb .L4194f
	lea rdi, [rip + aTheGameHasJust]
	mov rsi, r14
	xor eax, eax
	call write_log_line_cc1cc
.L4194f:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size note_freed_game_memory, . - note_freed_game_memory
.endif

// Walks frames calling language handlers until one takes the exception.
.ifndef FROM_C_run_vectored_exception_search
	.section .text.run_vectored_exception_search,"ax",@progbits
	.globl run_vectored_exception_search
	.type run_vectored_exception_search,@function
run_vectored_exception_search:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2664
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 56], rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 88], xmm0
	movups xmmword ptr [rbp - 104], xmm0
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 112], rbp
	mov qword ptr [rbp - 96], rsp
	lea rax, [rip + inside_419a1]
	mov qword ptr [rbp - 104], rax
	xor ecx, ecx
	jmp .L419a6
	.globl inside_419a1
inside_419a1:
	mov ecx, 1
.L419a6:
	mov eax, 2
	test ecx, ecx
	je .L419c1
.L419af:
	add rsp, 2664
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L419c1:
	lea rax, [rbp - 160]
	mov byte ptr [rax], 0
	mov r15d, dword ptr [rbp - 48]
	mov byte ptr [rax + 1], r15b
	mov rsi, qword ptr [rbp - 64]
	mov qword ptr [rax + 8], rsi
	lea r14, [rbp - 112]
	mov qword ptr [rax + 16], r14
	xor r13d, r13d
	mov qword ptr [rax + 24], r13
	mov dword ptr [rax + 32], 0
	mov qword ptr [rax + 40], r13
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax + 4]
	and eax, 1
	mov dword ptr [rbp - 44], eax
	lea rbx, [rbp - 1424]
	mov edx, 1232
	mov rdi, rbx
	call memcpy_import
	mov byte ptr [rbx + 1232], r15b
	mov qword ptr [rbx + 1240], r14
	mov qword ptr [rbx + 1248], r13
	lea r15, [rbp - 2656]
	lea r12, [rbp - 2704]
	xor r14d, r14d
.L41a3c:
	mov rdi, rbx
	mov esi, 1
	mov rdx, r12
	call advance_stack_frame
	test al, al
	je .L41b4d
	cmp qword ptr [rbp - 2672], 0
	je .L41a93
	mov rdx, qword ptr [rbp - 56]
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rdx + 4], eax
	mov rdi, r12
	mov rsi, rbx
	mov rcx, qword ptr [rbp - 64]
	mov r8, r15
	xor r9d, r9d
	lea rax, [rbp - 160]
	push rax
	push 0
	call call_language_handler
	add rsp, 16
	test eax, eax
	je .L41b54
.L41a93:
	mov edx, 1232
	mov rdi, rbx
	mov rsi, r15
	call memcpy_import
	mov byte ptr [rbp - 192], 0
	mov qword ptr [rbp - 176], 0
	xor eax, eax
	mov edx, 0
	lea rcx, [rip + inside_44a9f]
	cmp qword ptr [rbp - 1176], rcx
	jne .L41b28
	mov rdi, rbx
	mov r12, r15
	mov rax, qword ptr [rbp - 1272]
	mov r15, qword ptr [rax + 32]
	mov qword ptr [rbp - 176], r15
	mov rsi, qword ptr [r15 + 8]
	mov edx, 1232
	call memcpy_import
	mov al, byte ptr [r15 + 1]
	mov byte ptr [rbp - 192], al
	mov rax, qword ptr [r15 + 16]
	test rax, rax
	je .L41b0c
	mov qword ptr [rbp - 184], rax
.L41b0c:
	test r15, r15
	je .L41b1a
	cmp byte ptr [r15], 0
	sete dl
	jmp .L41b1c
.L41b1a:
	xor edx, edx
.L41b1c:
	mov r15, r12
	lea r12, [rbp - 2704]
	xor eax, eax
.L41b28:
	cmp r14d, 9998
	ja .L419af
	movzx ecx, dl
	add r13d, ecx
	inc r14d
	cmp r13d, 16
	jb .L41a3c
	jmp .L419af
.L41b4d:
	xor eax, eax
	jmp .L419af
.L41b54:
	mov r12d, dword ptr [rbp - 44]
	xor r12d, 1
	mov eax, r12d
	jmp .L419af
	.size run_vectored_exception_search, . - run_vectored_exception_search
.endif

// Builds the C++ exception record from the thrown object and dispatches it.
.ifndef FROM_C_throw_cpp_exception
	.section .text.throw_cpp_exception,"ax",@progbits
	.globl throw_cpp_exception
	.type throw_cpp_exception,@function
throw_cpp_exception:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 160
	mov rbx, r8
	mov r14, rsi
	mov r15, rdi
	mov rdi, rsi
	call find_module_by_address
	movabs rcx, 8060236643
	mov qword ptr [rbp - 184], rcx
	mov qword ptr [rbp - 176], 0
	mov r12, qword ptr [rbx + 248]
	mov qword ptr [rbp - 168], r12
	mov qword ptr [rbp - 160], 4
	mov qword ptr [rbp - 152], 429065504
	mov qword ptr [rbp - 144], r15
	mov qword ptr [rbp - 136], r14
	test rax, rax
	jne .L41bde
	xor eax, eax
	jmp .L41be2
.L41bde:
	mov rax, qword ptr [rax + 16]
.L41be2:
	mov qword ptr [rbp - 128], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 120], xmm0
	movups xmmword ptr [rbp - 104], xmm0
	movups xmmword ptr [rbp - 88], xmm0
	movups xmmword ptr [rbp - 72], xmm0
	movups xmmword ptr [rbp - 56], xmm0
	mov qword ptr [rbp - 40], 0
	test r14, r14
	jne .L41c59
	mov rdi, rbx
	call find_unhandled_filter_frame
	test rax, rax
	je .L41c4d
	lea r14, [rbp - 184]
	mov edx, 152
	mov rdi, r14
	mov rsi, rax
	call memcpy_import
	mov qword ptr [r14 + 16], r12
	mov dword ptr [r14 + 4], 1
	cmp dword ptr [r14], 3765269347
	jne .L41c59
	cmp qword ptr [rbp - 136], 0
	jne .L41c59
.L41c4d:
	lea rdi, [rbp - 184]
	call report_unhandled_exception
.L41c59:
	lea rdi, [rbp - 184]
	mov rsi, rbx
	call dispatch_exception
	.size throw_cpp_exception, . - throw_cpp_exception
.endif

// Logs an exception nobody handles with its module and offset, then stops.
.ifndef FROM_C_report_unhandled_exception
	.section .text.report_unhandled_exception,"ax",@progbits
	.globl report_unhandled_exception
	.type report_unhandled_exception,@function
report_unhandled_exception:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 16]
	call find_module_by_address
	mov esi, dword ptr [rbx]
	test rax, rax
	jne .L41c8e
	mov rcx, qword ptr [rbx + 16]
	lea rdx, [rip + text_158a67]
	jmp .L41c99
.L41c8e:
	mov rdx, qword ptr [rax]
	mov rcx, qword ptr [rbx + 16]
	sub rcx, qword ptr [rax + 16]
.L41c99:
	lea rdi, [rip + aExceptionXThat]
	xor eax, eax
	call write_log_line_cc1cc
	ud2
	.size report_unhandled_exception, . - report_unhandled_exception
.endif

// Gives an exception to the handlers and reports it if none takes it.
.ifndef FROM_C_dispatch_exception
	.section .text.dispatch_exception,"ax",@progbits
	.globl dispatch_exception
	.type dispatch_exception,@function
dispatch_exception:
.L41ca9:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call run_exception_handlers_once
	test al, al
	jne .L41cd8
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	call run_vectored_exception_search
	test eax, eax
	jne .L41cd8
	mov rdi, r14
	call report_unhandled_exception
.L41cd8:
	mov rdi, rbx
	call load_context_registers
	.globl inside_41ce0
inside_41ce0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov r12, r8
	mov r14, rcx
	mov r15, rdx
	mov qword ptr [rbp - 48], rsi
	mov r13, rdi
	lea rbx, [rbp - 192]
	mov edx, 144
	mov rdi, rbx
	xor esi, esi
	call memset
	mov dword ptr [rbx - 8], r13d
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rbx - 4], eax
	mov rax, qword ptr [r12 + 248]
	mov qword ptr [rbx + 8], rax
	mov dword ptr [rbx + 16], r15d
	cmp r15, 15
	mov eax, 15
	cmovb rax, r15
	test r14, r14
	je .L41d62
	test r15, r15
	je .L41d62
	xor ecx, ecx
.L41d4e:
	mov rdx, qword ptr [r14 + 8*rcx]
	mov qword ptr [rbp + 8*rcx - 168], rdx
	inc rcx
	cmp rax, rcx
	jne .L41d4e
.L41d62:
	lea rdi, [rbp - 200]
	mov rsi, r12
	call .L41ca9
	.globl inside_41d71
inside_41d71:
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
	mov rdi, rcx
	call find_unhandled_filter_frame
	mov qword ptr [rip + cpp_exceptions_long_2a3138], rax
	lea rax, [rip + cpp_exceptions_long_2a3138]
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
	.size dispatch_exception, . - dispatch_exception
.endif

// Walks frames to find the handler's catch data for the current context.
.ifndef FROM_C_find_unhandled_filter_frame
	.section .text.find_unhandled_filter_frame,"ax",@progbits
	.globl find_unhandled_filter_frame
	.type find_unhandled_filter_frame,@function
find_unhandled_filter_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2552
	mov rsi, rdi
	lea rbx, [rbp - 1312]
	mov edx, 1232
	mov rdi, rbx
	call memcpy_import
	mov byte ptr [rbx + 1232], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 1240], xmm0
	mov r12d, 10000
	lea r15, [rbp - 2592]
	lea r13, [rip + inside_44a9f]
.L41e61:
	mov rdi, rbx
	xor esi, esi
	mov rdx, r15
	call advance_stack_frame
	test al, al
	je .L41ee6
	mov edx, 1232
	mov rdi, rbx
	lea rsi, [rbp - 2544]
	call memcpy_import
	mov byte ptr [rbp - 80], 0
	mov qword ptr [rbp - 64], 0
	cmp qword ptr [rbp - 1064], r13
	jne .L41edd
	mov rax, qword ptr [rbp - 1160]
	mov r14, qword ptr [rax + 32]
	mov qword ptr [rbp - 64], r14
	mov rsi, qword ptr [r14 + 8]
	mov edx, 1232
	mov rdi, rbx
	call memcpy_import
	mov al, byte ptr [r14 + 1]
	mov byte ptr [rbp - 80], al
	mov rax, qword ptr [r14 + 16]
	test rax, rax
	je .L41ecf
	mov qword ptr [rbp - 72], rax
.L41ecf:
	test r14, r14
	je .L41edd
	mov rax, qword ptr [r14 + 40]
	test rax, rax
	jne .L41ee8
.L41edd:
	dec r12d
	jne .L41e61
.L41ee6:
	xor eax, eax
.L41ee8:
	add rsp, 2552
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_unhandled_filter_frame, . - find_unhandled_filter_frame
.endif

// Sets up an unwind record and starts unwinding to a target frame.
.ifndef FROM_C_unwind_to_target_frame
	.section .text.unwind_to_target_frame,"ax",@progbits
	.globl unwind_to_target_frame
	.type unwind_to_target_frame,@function
unwind_to_target_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2568
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	lea r13, [rbp - 1344]
	mov edx, 1232
	mov rdi, r13
	mov rsi, r8
	call memcpy_import
	mov byte ptr [r13 + 1232], 0
	xorps xmm0, xmm0
	movups xmmword ptr [r13 + 1240], xmm0
	lea rax, [rbp - 80]
	mov qword ptr [rax], r12
	mov qword ptr [rax + 8], r15
	mov qword ptr [rax + 16], rbx
	mov qword ptr [rax + 24], r14
	mov qword ptr [rax + 32], 0
	mov ecx, 158
	mov rdi, rsp
	mov rsi, r13
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov rdi, rax
	call .L41f75
	.globl inside_41f75
inside_41f75:
.L41f75:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1544
	mov r15, rdi
	lea rbx, [rbp + 16]
	lea r14, [rbp - 264]
	mov edx, 152
	mov rdi, r14
	xor esi, esi
	call memset
	mov dword ptr [r14], 3221225511
	mov rax, qword ptr [rbx + 248]
	mov qword ptr [r14 + 16], rax
	mov rax, qword ptr [r15 + 24]
	test rax, rax
	mov qword ptr [rbp - 64], rax
	cmove rax, r14
	mov qword ptr [rbp - 48], rax
	mov eax, dword ptr [rax + 4]
	and eax, 1
	xor ecx, ecx
	cmp qword ptr [r15], 0
	sete cl
	lea eax, [rax + 4*rcx]
	mov dword ptr [rbp - 52], eax
	mov r12d, 10000
	lea r13, [rbp - 1552]
	.globl inside_41fed
inside_41fed:
	mov rdi, rbx
	mov esi, 2
	mov rdx, r13
	call advance_stack_frame
	test al, al
	je inside_42132
	mov rax, qword ptr [r15]
	test rax, rax
	setne r14b
	mov rdx, qword ptr [rbp - 1528]
	cmp rdx, rax
	sete cl
	test rax, rax
	je .L42034
	cmp qword ptr [rbp - 1536], 0
	je .L42034
	cmp rdx, rax
	ja inside_42132
.L42034:
	and r14b, cl
	cmp qword ptr [rbp - 1520], 0
	je inside_420d3
	mov byte ptr [rbp - 112], 1
	mov al, byte ptr [rbx + 1232]
	mov byte ptr [rbp - 111], al
	mov qword ptr [rbp - 104], rbx
	mov rax, qword ptr [rbx + 1240]
	mov qword ptr [rbp - 96], rax
	xor eax, eax
	mov qword ptr [rbp - 88], rax
	mov dword ptr [rbp - 80], 0
	mov qword ptr [rbp - 72], rax
	mov rcx, qword ptr [rbx + 1248]
	test rcx, rcx
	je .L42089
	xor eax, eax
	cmp byte ptr [rcx], 1
	sete al
	shl eax, 6
.L42089:
	movzx ecx, r14b
	mov edx, ecx
	shl edx, 5
	or edx, dword ptr [rbp - 52]
	add eax, edx
	add eax, 2
	mov rdx, qword ptr [rbp - 48]
	mov dword ptr [rdx + 4], eax
	test cl, cl
	je .L420ab
	mov rax, qword ptr [r15 + 32]
	jmp .L420ad
.L420ab:
	xor eax, eax
.L420ad:
	mov r9, qword ptr [r15 + 8]
	lea rcx, [rbp - 112]
	.size unwind_to_target_frame, . - unwind_to_target_frame
.endif

// Unwinds frame by frame calling handlers until the target frame is reached.
.ifndef FROM_C_run_unwind_frames
	.section .text.run_unwind_frames,"ax",@progbits
	.globl run_unwind_frames
	.type run_unwind_frames,@function
run_unwind_frames:
	mov qword ptr [rsp + 8], rcx
	mov qword ptr [rsp], rax
	mov rdi, r13
	mov rsi, rbx
	mov rdx, qword ptr [rbp - 48]
	mov rcx, rbx
	mov r8, rbx
	call call_language_handler
	.globl inside_420d3
inside_420d3:
	test r14b, r14b
	jne .L42175
	mov rdi, rbx
	mov rsi, r13
	call read_handler_from_nested_frame
	mov rax, qword ptr [rbx + 1248]
	test rax, rax
	je .L42129
	mov rax, qword ptr [rax + 40]
	test rax, rax
	je .L42129
	mov rcx, qword ptr [rax + 40]
	mov rdx, qword ptr [rbp - 48]
	cmp rcx, qword ptr [rdx + 40]
	je .L42129
	cmp dword ptr [rax], 3765269347
	jne .L42129
	mov rdx, qword ptr [rax + 48]
	test rdx, rdx
	je .L42129
	mov edx, dword ptr [rdx + 4]
	test rdx, rdx
	je .L42129
	add rdx, qword ptr [rax + 56]
	call rdx
.L42129:
	dec r12d
	jne inside_41fed
	.globl inside_42132
inside_42132:
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbx + 120], rax
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax], 2147483686
	jne .L4215e
	mov rcx, qword ptr [rbp - 64]
	test rcx, rcx
	lea rax, [rbp - 264]
	cmovne rax, rcx
	cmp dword ptr [rax + 24], 0
	jne .L421b7
.L4215e:
	lea rdi, [rip + aAnUnwindDidNot]
	xor eax, eax
	call write_log_line_cc1cc
	mov rdi, qword ptr [rbp - 48]
	call report_unhandled_exception
.L42175:
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbx + 120], rax
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax], 2147483689
	mov r8, qword ptr [r15 + 32]
	je .L4219d
	test r8, r8
	jne .L4219d
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rbx + 248], rax
.L4219d:
	movzx esi, byte ptr [rbx + 1232]
	mov rcx, qword ptr [rbx + 1240]
	mov rdi, rbx
	mov rdx, qword ptr [rbp - 48]
	call restore_context_and_resume
.L421b7:
	mov rcx, qword ptr [rbx + 1240]
	mov rdi, rbx
	xor esi, esi
	mov rdx, qword ptr [rbp - 48]
	xor r8d, r8d
	call restore_context_and_resume
	.size run_unwind_frames, . - run_unwind_frames
.endif

// Unwinds for a long jump using a saved jump buffer.
.ifndef FROM_C_unwind_for_long_jump
	.section .text.unwind_for_long_jump,"ax",@progbits
	.globl unwind_for_long_jump
	.type unwind_for_long_jump,@function
unwind_for_long_jump:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2728
	mov r14, r8
	mov r12, rsi
	mov r15, rdi
	lea rbx, [rbp - 232]
	mov edx, 152
	mov rdi, rbx
	xor esi, esi
	call memset
	mov dword ptr [rbx], 2147483686
	mov rax, qword ptr [r14 + 248]
	mov qword ptr [rbx + 16], rax
	mov dword ptr [rbx + 24], 1
	mov qword ptr [rbx + 32], r15
	cmp r12d, 2
	mov r13d, 1
	cmovae r13d, r12d
	mov r12, qword ptr [r15]
	test r12, r12
	jne .L4224e
	mov qword ptr [r14 + 120], r13
	lea rdx, [rbp - 232]
	mov rdi, r14
	xor esi, esi
	xor ecx, ecx
	xor r8d, r8d
	call restore_context_and_resume
.L4224e:
	lea rdi, [rbp - 1504]
	mov edx, 1232
	mov rsi, r14
	call memcpy_import
	lea rsi, [rbp - 1504]
	mov byte ptr [rsi + 1232], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 1240], xmm0
	lea rax, [rbp - 80]
	mov qword ptr [rax], r12
	mov rcx, qword ptr [r15 + 80]
	mov qword ptr [rax + 8], rcx
	mov qword ptr [rax + 16], r13
	mov qword ptr [rax + 24], rbx
	mov qword ptr [rax + 32], 0
	mov ecx, 158
	mov rdi, rsp
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov rdi, rax
	call inside_41f75
	.size unwind_for_long_jump, . - unwind_for_long_jump
.endif

// Restores registers from the context or jump buffer and continues there.
.ifndef FROM_C_restore_context_and_resume
	.section .text.restore_context_and_resume,"ax",@progbits
	.globl restore_context_and_resume
	.type restore_context_and_resume,@function
restore_context_and_resume:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov r15, r8
	mov rbx, rcx
	mov r12, rdx
	mov r14, rdi
	test rdx, rdx
	je .L4238b
	mov eax, dword ptr [r12]
	cmp eax, 2147483686
	je .L422f6
	cmp eax, 2147483689
	jne .L4238b
	cmp dword ptr [r12 + 24], 0
	setne al
	jmp .L4238d
.L422f6:
	cmp dword ptr [r12 + 24], 0
	je .L4238b
	mov r13, qword ptr [r12 + 32]
	mov rax, qword ptr [r13 + 8]
	movaps xmm0, xmmword ptr [r13 + 48]
	movaps xmm1, xmmword ptr [r13 + 64]
	mov qword ptr [r14 + 144], rax
	mov rax, qword ptr [r13 + 16]
	mov qword ptr [r14 + 152], rax
	mov rax, qword ptr [r13 + 24]
	mov qword ptr [r14 + 160], rax
	mov rax, qword ptr [r13 + 32]
	mov qword ptr [r14 + 168], rax
	mov rax, qword ptr [r13 + 40]
	mov qword ptr [r14 + 176], rax
	mov rax, qword ptr [r13 + 80]
	mov qword ptr [r14 + 248], rax
	movups xmmword ptr [r14 + 216], xmm0
	movups xmmword ptr [r14 + 232], xmm1
	lea rdi, [r14 + 512]
	mov dword ptr [rbp - 44], esi
	lea rsi, [r13 + 96]
	mov edx, 160
	call memcpy_import
	mov esi, dword ptr [rbp - 44]
	mov eax, dword ptr [r13 + 88]
	mov dword ptr [r14 + 52], eax
	or byte ptr [r14 + 48], 8
.L4238b:
	xor eax, eax
.L4238d:
	test r15, r15
	jne .L4239a
	test al, al
	je .L42454
.L4239a:
	mov byte ptr [rbp - 96], 2
	mov byte ptr [rbp - 95], sil
	mov qword ptr [rbp - 88], r14
	mov qword ptr [rbp - 80], rbx
	mov qword ptr [rbp - 72], 0
	test r15, r15
	je .L42422
	mov eax, dword ptr [r15 + 20]
	lea r9, [rbp - 96]
	mov dword ptr [r9 + 32], eax
	mov rax, qword ptr [r15 + 24]
	mov qword ptr [r9 + 40], rax
	mov rdi, qword ptr [r15]
	mov rdx, qword ptr [r15 + 8]
	mov rsi, rdx
	xor ecx, ecx
	xor r8d, r8d
	call call_funclet
	mov rsi, rax
	mov rax, qword ptr [r15 + 24]
	cmp dword ptr [rax], 3765269347
	jne .L42409
	mov rcx, qword ptr [rax + 48]
	test rcx, rcx
	je .L42409
	mov edx, dword ptr [rcx + 4]
	test rdx, rdx
	je .L42409
	add rdx, qword ptr [rax + 56]
	mov rcx, qword ptr [rax + 40]
	call rdx
.L42409:
	mov eax, dword ptr [r15 + 32]
	test rax, rax
	je .L4244d
	xor ecx, ecx
	cmp rsi, rax
	cmovb rcx, rsi
	mov rsi, qword ptr [r15 + 8*rcx + 40]
	jmp .L4244d
.L42422:
	lea r9, [rbp - 96]
	mov dword ptr [r9 + 32], 0
	mov qword ptr [r9 + 40], 0
	mov rdi, qword ptr [r12 + 32]
	mov rsi, r12
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call call_funclet
	mov rsi, rax
.L4244d:
	mov qword ptr [r14 + 248], rsi
.L42454:
	test rbx, rbx
	jne .L42461
	mov rdi, r14
	call load_context_registers
.L42461:
	mov rdi, qword ptr [rbx + 40]
	mov edx, 1232
	mov rsi, r14
	call memcpy_import
	mov rbp, qword ptr [rbx]
	mov rax, qword ptr [rbx + 8]
	mov rsp, qword ptr [rbx + 16]
	jmp rax
	int3
	lea rax, [rip + inside_4349e]
	jmp inside_434d7
	.size restore_context_and_resume, . - restore_context_and_resume
.endif

// Passes the unwind of one frame to the implementation.
.ifndef FROM_C_RtlVirtualUnwind
	.section .text.RtlVirtualUnwind,"ax",@progbits
	.globl RtlVirtualUnwind
	.type RtlVirtualUnwind,@function
RtlVirtualUnwind:
	lea rax, [rip + unwind_one_frame]
	jmp call_function_with_windows_args
	lea rax, [rip + resume_at_context]
	jmp inside_434d7
	lea rax, [rip + inside_439f2]
	jmp inside_434d7
	.size RtlVirtualUnwind, . - RtlVirtualUnwind
.endif

// Handles structured exception scopes with filters and finally blocks.
.ifndef FROM_C___C_specific_handler
	.section .text.__C_specific_handler,"ax",@progbits
	.globl __C_specific_handler
	.type __C_specific_handler,@function
__C_specific_handler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 280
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
	mov eax, 1
	cmp qword ptr [r9 + 80], r9
	jne .L426cf
	mov r10, qword ptr [r9 + 56]
	mov ebx, dword ptr [r10]
	mov r15d, dword ptr [r9 + 72]
	cmp r15d, ebx
	jae .L426cf
	mov qword ptr [rbp - 264], r8
	mov esi, dword ptr [r9]
	mov eax, dword ptr [r9 + 8]
	sub esi, eax
	mov r14d, dword ptr [r9 + 32]
	sub r14d, eax
	lea r12, [r10 + 4]
	mov qword ptr [rbp - 256], rcx
	mov edi, dword ptr [rcx + 4]
	add r10, 16
	mov qword ptr [rbp - 272], r10
	mov qword ptr [rbp - 248], rdx
	mov qword ptr [rbp - 240], r9
	mov dword ptr [rbp - 232], esi
	mov dword ptr [rbp - 228], edi
.L42575:
	mov r13, r15
	shl r13, 4
	cmp dword ptr [r12 + r13], esi
	ja .L426be
	cmp dword ptr [r12 + r13 + 4], esi
	jbe .L426be
	mov ecx, dword ptr [r12 + r13 + 12]
	test dil, 6
	je .L4264b
	test dil, 32
	je .L42603
	test ecx, ecx
	je .L425b3
	cmp ecx, r14d
	je .L426ca
.L425b3:
	lea rax, [r12 + r13]
	add rax, 8
	mov r10d, 1
	mov r8, qword ptr [rbp - 272]
.L425c8:
	cmp dword ptr [r8 - 12], r14d
	ja .L425e6
	cmp dword ptr [r8 - 8], r14d
	jbe .L425e6
	mov r11d, dword ptr [r8 - 4]
	cmp r11d, dword ptr [rax]
	jne .L425e6
	cmp dword ptr [r8], ecx
	sete r11b
	jmp .L425e9
.L425e6:
	xor r11d, r11d
.L425e9:
	cmp r10, rbx
	jae .L425fa
	add r8, 16
	inc r10
	test r11b, r11b
	je .L425c8
.L425fa:
	test r11b, r11b
	jne .L426ca
.L42603:
	test ecx, ecx
	jne .L426be
	lea eax, [r15 + 1]
	mov dword ptr [r9 + 72], eax
	mov edi, dword ptr [r12 + r13 + 8]
	add rdi, qword ptr [r9 + 8]
	mov r9, qword ptr [r9 + 88]
	mov esi, 1
	xor ecx, ecx
	xor r8d, r8d
	call call_funclet
	mov edi, dword ptr [rbp - 228]
	mov esi, dword ptr [rbp - 232]
	mov r9, qword ptr [rbp - 240]
	mov rdx, qword ptr [rbp - 248]
	jmp .L426be
.L4264b:
	test ecx, ecx
	je .L426be
	mov rax, qword ptr [rbp - 256]
	mov qword ptr [rbp - 288], rax
	mov rax, qword ptr [rbp - 264]
	mov qword ptr [rbp - 280], rax
	mov eax, dword ptr [r12 + r13 + 8]
	mov rdi, qword ptr [r9 + 8]
	cmp rax, 1
	je .L4273e
	add rdi, rax
	mov r9, qword ptr [r9 + 88]
	lea rsi, [rbp - 288]
	xor ecx, ecx
	xor r8d, r8d
	call call_funclet
	test eax, eax
	js .L42725
	jne .L42729
	mov rdx, qword ptr [rbp - 248]
	mov r9, qword ptr [rbp - 240]
	mov esi, dword ptr [rbp - 232]
	mov edi, dword ptr [rbp - 228]
.L426be:
	inc r15
	cmp r15, rbx
	jne .L42575
.L426ca:
	mov eax, 1
.L426cf:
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
	add rsp, 280
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L42725:
	xor eax, eax
	jmp .L426cf
.L42729:
	lea rax, [r12 + r13]
	add rax, 12
	mov rcx, qword ptr [rbp - 240]
	mov rdi, qword ptr [rcx + 8]
	mov ecx, dword ptr [rax]
.L4273e:
	mov rax, qword ptr [rbp - 240]
	mov rax, qword ptr [rax + 88]
	lea rsi, [rbp - 328]
	mov rdx, qword ptr [rbp - 248]
	mov qword ptr [rsi], rdx
	mov ecx, ecx
	add rcx, rdi
	mov qword ptr [rsi + 8], rcx
	mov rdx, qword ptr [rbp - 256]
	mov ecx, dword ptr [rdx]
	mov qword ptr [rsi + 16], rcx
	mov qword ptr [rsi + 24], rdx
	mov qword ptr [rsi + 32], 0
	mov rdi, rax
	call call_catch_block
	lea rax, [rip + get_exception_state_slot]
	jmp inside_434d7
	.size __C_specific_handler, . - __C_specific_handler
.endif

// Finds the catch block or destructors for a C++ exception in a frame.
.ifndef FROM_C___CxxFrameHandler
	.section .text.__CxxFrameHandler,"ax",@progbits
	.globl __CxxFrameHandler
	.type __CxxFrameHandler,@function
__CxxFrameHandler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	cmp qword ptr [r9 + 80], r9
	jne .L42c18
	mov r10, r9
	mov rbx, rdx
	mov qword ptr [rbp - 360], r9
	mov rax, qword ptr [r9 + 8]
	mov rdx, qword ptr [r9 + 56]
	mov r15d, dword ptr [rdx]
	add r15, rax
	mov qword ptr [rbp - 352], r15
	mov r9d, dword ptr [rcx]
	cmp r9d, 3765269347
	sete r14b
	cmp r9d, 2147483686
	je .L4284f
	cmp r9d, 3765269347
	je .L4284f
	mov edx, 536870910
	and edx, dword ptr [r15]
	cmp edx, 429065506
	jb .L4284f
	test byte ptr [r15 + 36], 1
	jne .L42c18
.L4284f:
	mov dword ptr [rbp - 260], r9d
	mov qword ptr [rbp - 344], r8
	mov edi, dword ptr [r15 + 12]
	mov r12d, dword ptr [r15 + 16]
	add r12, rax
	mov esi, 4294967295
	test rdi, rdi
	mov qword ptr [rbp - 240], r10
	je .L428f5
	xor edx, edx
.L4287b:
	lea r8, [rdx + 4*rdx]
	mov r11d, dword ptr [r12 + 4*r8 + 12]
	test r11, r11
	je .L428ba
	mov r9d, dword ptr [r12 + 4*r8 + 16]
	add r9, rax
	mov r10, qword ptr [rbp - 240]
	mov r10, qword ptr [r10 + 16]
	mov r10d, dword ptr [r10]
	shl r11, 2
	lea rsi, [r11 + 4*r11]
	xor r11d, r11d
.L428aa:
	cmp dword ptr [r9 + r11 + 12], r10d
	je .L428d7
	add r11, 20
	cmp rsi, r11
	jne .L428aa
.L428ba:
	inc rdx
	cmp rdx, rdi
	jne .L4287b
	mov qword ptr [rbp - 256], rbx
	mov r10, qword ptr [rbp - 240]
	mov esi, 4294967295
	jmp .L428fc
.L428d7:
	mov esi, dword ptr [r12 + 4*r8 + 4]
	mov edx, dword ptr [r9 + r11 + 16]
	mov rdx, qword ptr [rdx + rbx]
	mov qword ptr [rbp - 256], rdx
	mov r10, qword ptr [rbp - 240]
	jmp .L428fc
.L428f5:
	mov qword ptr [rbp - 256], rbx
.L428fc:
	mov rdx, qword ptr [r10 + 96]
	test rdx, rdx
	mov dword ptr [rbp - 244], esi
	mov qword ptr [rbp - 312], rbx
	je .L4291f
	cmp qword ptr [rdx + 40], 0
	je .L4291f
	mov r11d, dword ptr [rdx + 32]
	jmp .L42982
.L4291f:
	mov edx, dword ptr [r15 + 20]
	mov r11d, 4294967295
	test rdx, rdx
	je .L42982
	mov r9d, dword ptr [r10]
	sub r9d, eax
	mov r8d, dword ptr [r15 + 24]
	add r8, rax
	cmp dword ptr [r8], r9d
	ja .L42982
	mov r10d, 1
	sub r10, rdx
	dec rdx
	mov r11, -1
.L42953:
	lea rsi, [r10 + r11]
	cmp rsi, -1
	je .L4296d
	lea rsi, [r11 + 1]
	cmp dword ptr [r8 + 8*r11 + 16], r9d
	mov r11, rsi
	jbe .L42953
	jmp .L42970
.L4296d:
	mov rsi, rdx
.L42970:
	mov r11d, dword ptr [r8 + 8*rsi + 4]
	mov r10, qword ptr [rbp - 240]
	mov esi, dword ptr [rbp - 244]
.L42982:
	mov edx, dword ptr [rcx + 4]
	test dl, 2
	mov dword ptr [rbp - 248], r11d
	jne .L42b78
	test edi, edi
	je .L42b45
	mov r8d, r14d
	cmp dword ptr [rbp - 260], 3765269347
	setne byte ptr [rbp - 304]
	xor r9d, r9d
	mov qword ptr [rbp - 272], rcx
	mov qword ptr [rbp - 328], r15
	mov qword ptr [rbp - 320], r12
.L429c9:
	lea rdx, [r9 + 4*r9]
	mov eax, dword ptr [r12 + 4*rdx + 12]
	test eax, eax
	je .L42b37
	mov qword ptr [rbp - 336], r9
	lea rdx, [r12 + 4*rdx]
	mov r12d, dword ptr [rdx + 16]
	add r12, qword ptr [r10 + 8]
	add r12, 16
	xor r13d, r13d
	mov qword ptr [rbp - 280], rdx
.L429fb:
	mov r14, qword ptr [rdx]
	movq xmm0, r14
	mov ebx, dword ptr [r12 - 12]
	movdqa xmm1, xmm0
	pinsrd xmm1, dword ptr [r12 - 16], 2
	pinsrd xmm1, ebx, 3
	movdqa xmmword ptr [rbp - 400], xmm1
	mov r15, qword ptr [r12 - 8]
	mov qword ptr [rbp - 384], r15
	mov ecx, dword ptr [r12]
	mov dword ptr [rbp - 376], ecx
	mov dword ptr [rbp - 372], 0
	mov qword ptr [rbp - 368], 0
	cmp r14d, esi
	jle .L42b0c
	cmp r11d, r14d
	jl .L42b0c
	pextrd ecx, xmm0, 1
	cmp r11d, ecx
	jg .L42b0c
	test r8b, r8b
	jne .L42aa8
	mov rdi, qword ptr [rbp - 272]
	mov rsi, qword ptr [rbp - 344]
	mov rdx, r10
	call destroy_exception_object
	mov rdx, qword ptr [rbp - 280]
	mov r11d, dword ptr [rbp - 248]
	mov esi, dword ptr [rbp - 244]
	mov r10, qword ptr [rbp - 240]
	mov r8b, 1
.L42aa8:
	test ebx, ebx
	sete al
	or al, byte ptr [rbp - 304]
	je .L42ab9
	xor eax, eax
	jmp .L42af8
.L42ab9:
	mov rdi, qword ptr [rbp - 272]
	mov rsi, r10
	lea rdx, [rbp - 400]
	mov byte ptr [rbp - 225], r8b
	call find_matching_catch_type
	mov rdx, qword ptr [rbp - 280]
	mov r11d, dword ptr [rbp - 248]
	mov r8b, byte ptr [rbp - 225]
	mov esi, dword ptr [rbp - 244]
	mov r10, qword ptr [rbp - 240]
.L42af8:
	test ebx, ebx
	je .L42cd5
	test rax, rax
	jne .L42cd5
	mov eax, dword ptr [rdx + 12]
.L42b0c:
	inc r13
	mov ecx, eax
	add r12, 20
	cmp r13, rcx
	jb .L429fb
	mov r15, qword ptr [rbp - 328]
	mov edi, dword ptr [r15 + 12]
	mov r12, qword ptr [rbp - 320]
	mov r9, qword ptr [rbp - 336]
.L42b37:
	inc r9
	mov eax, edi
	cmp r9, rax
	jb .L429c9
.L42b45:
	cmp dword ptr [rbp - 260], 3765269347
	jne .L42c18
	mov eax, 536870910
	and eax, dword ptr [r15]
	cmp eax, 429065506
	jb .L42c18
	test byte ptr [r15 + 36], 4
	je .L42c18
	call terminate_f50f2
.L42b78:
	test dl, 32
	je .L42b8f
	mov rcx, qword ptr [r10 + 104]
	test rcx, rcx
	je .L42c73
	mov esi, dword ptr [rcx + 16]
	dec esi
.L42b8f:
	mov r14d, esi
	call get_thread_exception_slot
	mov r8, qword ptr [rbp - 240]
	inc dword ptr [rax + 16]
	test r14d, r14d
	mov ebx, 4294967295
	cmovns ebx, r14d
	mov ecx, dword ptr [rbp - 248]
	cmp ecx, ebx
	jle .L42c10
.L42bb7:
	mov r14d, 4294967295
	cmp dword ptr [r15 + 4], ecx
	jle .L42c08
	mov eax, dword ptr [r15 + 8]
	mov rdi, qword ptr [r8 + 8]
	add rax, rdi
	mov ecx, ecx
	mov edx, dword ptr [rax + 8*rcx]
	mov eax, dword ptr [rax + 8*rcx + 4]
	mov r14, rax
	shl r14, 32
	or r14, rdx
	test rax, rax
	je .L42c08
	add rdi, rax
	mov r9, qword ptr [r8 + 88]
	mov rdx, qword ptr [rbp - 256]
	mov rsi, rdx
	xor ecx, ecx
	xor r8d, r8d
	call call_funclet
	mov r8, qword ptr [rbp - 240]
.L42c08:
	mov ecx, r14d
	cmp ebx, r14d
	jl .L42bb7
.L42c10:
	call get_thread_exception_slot
	dec dword ptr [rax + 16]
.L42c18:
	mov eax, 1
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L42c73:
	mov ecx, dword ptr [r15 + 20]
	mov esi, 4294967295
	test rcx, rcx
	je .L42b8f
	mov r8d, dword ptr [r10 + 32]
	sub r8d, eax
	mov edx, dword ptr [r15 + 24]
	add rdx, rax
	cmp dword ptr [rdx], r8d
	ja .L42b8f
	mov eax, 1
	sub rax, rcx
	dec rcx
	mov r9, -1
.L42cae:
	lea r10, [rax + r9]
	cmp r10, -1
	je .L42cc8
	lea r10, [r9 + 1]
	cmp dword ptr [rdx + 8*r9 + 16], r8d
	mov r9, r10
	jbe .L42cae
	jmp .L42ccb
.L42cc8:
	mov r10, rcx
.L42ccb:
	mov esi, dword ptr [rdx + 8*r10 + 4]
	jmp .L42b8f
.L42cd5:
	movq xmm0, r15
	movdqa xmmword ptr [rbp - 304], xmm0
	test rax, rax
	je .L42d0b
	lea rdx, [rbp - 400]
	mov rdi, qword ptr [rbp - 272]
	mov rsi, qword ptr [rbp - 240]
	mov rcx, rax
	mov r8, qword ptr [rbp - 256]
	call copy_exception_to_catch
.L42d0b:
	mov r12, qword ptr [rbp - 240]
	mov rbx, qword ptr [r12 + 8]
	movaps xmm0, xmmword ptr [rbp - 304]
	extractps eax, xmm0, 1
	add rax, rbx
	lea r15, [rbp - 496]
	mov qword ptr [r15], rax
	mov rax, qword ptr [rbp - 256]
	mov qword ptr [r15 + 8], rax
	mov dword ptr [r15 + 16], r14d
	lea rdi, [rbp - 360]
	mov esi, r14d
	call get_unwind_map_state
	mov dword ptr [r15 + 20], eax
	mov rcx, qword ptr [rbp - 272]
	mov qword ptr [r15 + 24], rcx
	mov dword ptr [r15 + 32], 0
	mov qword ptr [r15 + 40], rbx
	mov qword ptr [r15 + 48], rbx
	mov rdi, qword ptr [r12 + 88]
	lea rsi, [rbp - 440]
	mov rax, qword ptr [rbp - 312]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], 0
	mov eax, dword ptr [rcx]
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], rcx
	mov qword ptr [rsi + 32], r15
	call call_catch_block
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	cmp qword ptr [r9 + 80], r9
	je .L42e58
.L42dfd:
	mov eax, 1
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L42e58:
	mov r12, r9
	mov qword ptr [rbp - 384], r8
	mov qword ptr [rbp - 272], rdx
	mov qword ptr [rbp - 248], rcx
	mov qword ptr [rbp - 328], r9
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 316], xmm0
	mov rax, qword ptr [r9 + 8]
	mov rcx, qword ptr [r9 + 56]
	mov ecx, dword ptr [rcx]
	lea rax, [rax + rcx + 1]
	mov qword ptr [rbp - 448], rax
	mov dl, byte ptr [rax - 1]
	mov byte ptr [rbp - 320], dl
	test dl, 4
	mov byte ptr [rbp - 225], dl
	je .L42ec3
	lea r14, [rbp - 448]
	mov rdi, r14
	call decode_compressed_uint
	mov dl, byte ptr [rbp - 225]
	mov rax, qword ptr [r14]
.L42ec3:
	test dl, 8
	je .L42edb
	mov ecx, dword ptr [rax]
	add rax, 4
	mov qword ptr [rbp - 448], rax
	mov dword ptr [rbp - 316], ecx
.L42edb:
	xor r14d, r14d
	test dl, 16
	je .L42ef8
	mov r14d, dword ptr [rax]
	add rax, 4
	mov qword ptr [rbp - 448], rax
	mov dword ptr [rbp - 312], r14d
.L42ef8:
	mov ecx, dword ptr [rax]
	add rax, 4
	mov qword ptr [rbp - 448], rax
	mov dword ptr [rbp - 308], ecx
	test dl, 2
	je .L42f68
	add rcx, qword ptr [r12 + 8]
	lea rdi, [rbp - 488]
	mov qword ptr [rdi], rcx
	mov dword ptr [rbp - 308], 0
	call decode_compressed_uint
	test eax, eax
	je .L42f62
	mov rcx, qword ptr [rbp - 488]
	mov rdx, qword ptr [r12 + 16]
	mov edx, dword ptr [rdx]
	mov eax, eax
	xor r8d, r8d
	xor r9d, r9d
.L42f48:
	cmp dword ptr [rcx + 8*r8], edx
	jne .L42f53
	mov r9d, dword ptr [rcx + 8*r8 + 4]
.L42f53:
	inc r8
	cmp eax, r8d
	jne .L42f48
	mov dword ptr [rbp - 308], r9d
.L42f62:
	mov dl, byte ptr [rbp - 225]
.L42f68:
	test dl, 1
	jne .L42f71
	xor eax, eax
	jmp .L42f8b
.L42f71:
	lea rdi, [rbp - 448]
	call decode_compressed_uint
	mov dl, byte ptr [rbp - 225]
	mov dword ptr [rbp - 304], eax
	mov eax, eax
.L42f8b:
	mov rcx, qword ptr [rbp - 248]
	mov ecx, dword ptr [rcx]
	cmp ecx, 3765269347
	sete byte ptr [rbp - 226]
	test dl, 32
	je .L42fba
	cmp ecx, 3765269347
	je .L42fba
	cmp ecx, 2147483686
	jne .L42dfd
.L42fba:
	mov dword ptr [rbp - 260], ecx
	mov rcx, qword ptr [rbp - 272]
	mov qword ptr [rbp - 256], rcx
	test dl, 1
	je .L42fe5
	mov rcx, qword ptr [rbp - 272]
	mov rax, qword ptr [rax + rcx]
	mov qword ptr [rbp - 256], rax
.L42fe5:
	mov rax, qword ptr [r12 + 96]
	test rax, rax
	je .L42ffb
	cmp qword ptr [rax + 40], 0
	je .L42ffb
	mov ecx, dword ptr [rax + 32]
	jmp .L43013
.L42ffb:
	mov rsi, qword ptr [r12]
	lea rdi, [rbp - 328]
	call get_state_from_address
	mov dl, byte ptr [rbp - 225]
	mov ecx, eax
.L43013:
	mov rax, qword ptr [rbp - 248]
	mov eax, dword ptr [rax + 4]
	test al, 2
	jne .L432c1
	test r14d, r14d
	je .L432a2
	mov qword ptr [rbp - 376], rcx
	mov eax, r14d
	add rax, qword ptr [r12 + 8]
	lea rdi, [rbp - 280]
	mov qword ptr [rdi], rax
	call decode_compressed_uint
	test eax, eax
	je .L4329c
	cmp dword ptr [rbp - 260], 3765269347
	setne byte ptr [rbp - 227]
.L43065:
	mov dword ptr [rbp - 288], eax
	lea rax, [rbp - 356]
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 12], xmm0
	movups xmmword ptr [rax], xmm0
	lea rbx, [rbp - 280]
	mov rdi, rbx
	call decode_compressed_uint
	mov r15d, eax
	mov dword ptr [rbp - 368], eax
	mov rdi, rbx
	call decode_compressed_uint
	mov r14d, eax
	mov dword ptr [rbp - 364], eax
	mov rdi, rbx
	call decode_compressed_uint
	mov rax, qword ptr [rbp - 280]
	mov ecx, dword ptr [rax]
	add rax, 4
	mov qword ptr [rbp - 280], rax
	add rcx, qword ptr [r12 + 8]
	mov qword ptr [rbp - 240], rcx
	lea rdi, [rbp - 240]
	call decode_compressed_uint
	test eax, eax
	je .L4328e
	mov ebx, eax
	test r15d, r15d
	sets al
	mov rcx, qword ptr [rbp - 376]
	cmp ecx, r15d
	setl dl
	cmp ecx, r14d
	setg cl
	or dl, al
	or dl, cl
	mov byte ptr [rbp - 228], dl
	mov dword ptr [rbp - 284], r15d
.L4310d:
	mov rax, qword ptr [rbp - 240]
	lea rcx, [rax + 1]
	mov qword ptr [rbp - 240], rcx
	movzx r13d, byte ptr [rax]
	xor r14d, r14d
	mov eax, 0
	test r13b, 1
	je .L4313d
	lea rdi, [rbp - 240]
	call decode_compressed_uint
.L4313d:
	mov dword ptr [rbp - 360], eax
	test r13b, 2
	je .L4315e
	mov rax, qword ptr [rbp - 240]
	mov r14d, dword ptr [rax]
	add rax, 4
	mov qword ptr [rbp - 240], rax
.L4315e:
	mov dword ptr [rbp - 296], ebx
	mov dword ptr [rbp - 292], r14d
	mov dword ptr [rbp - 356], r14d
	xor eax, eax
	test r13b, 4
	je .L43186
	lea rdi, [rbp - 240]
	call decode_compressed_uint
.L43186:
	mov dword ptr [rbp - 352], eax
	mov rax, qword ptr [rbp - 240]
	mov ecx, dword ptr [rax]
	add rax, 4
	mov qword ptr [rbp - 240], rax
	mov qword ptr [rbp - 392], rcx
	mov dword ptr [rbp - 348], ecx
	mov ebx, r13d
	shr ebx, 4
	and ebx, 3
	mov dword ptr [rbp - 340], ebx
	je .L43210
	xor r14d, r14d
.L431c1:
	test r13b, 8
	jne .L431e6
	mov rax, qword ptr [r12 + 16]
	mov r15, r12
	mov r12d, dword ptr [rax]
	lea rdi, [rbp - 240]
	call decode_compressed_uint
	add eax, r12d
	mov r12, r15
	jmp .L431fa
.L431e6:
	mov rcx, qword ptr [rbp - 240]
	mov eax, dword ptr [rcx]
	add rcx, 4
	mov qword ptr [rbp - 240], rcx
.L431fa:
	cmp r14, 1
	ja .L43208
	mov dword ptr [rbp + 4*r14 - 336], eax
.L43208:
	inc r14
	cmp rbx, r14
	jne .L431c1
.L43210:
	cmp byte ptr [rbp - 228], 0
	jne .L43280
	cmp byte ptr [rbp - 226], 0
	jne .L4323f
	mov rdi, qword ptr [rbp - 248]
	mov rsi, qword ptr [rbp - 384]
	mov rdx, r12
	call destroy_exception_object
	mov byte ptr [rbp - 226], 1
.L4323f:
	mov r14d, dword ptr [rbp - 292]
	test r14d, r14d
	sete al
	or al, byte ptr [rbp - 227]
	je .L43258
	xor eax, eax
	jmp .L4326e
.L43258:
	mov rdi, qword ptr [rbp - 248]
	mov rsi, r12
	lea rdx, [rbp - 368]
	call find_matching_catch_type
.L4326e:
	test r14d, r14d
	je .L43397
	test rax, rax
	jne .L43397
.L43280:
	mov ebx, dword ptr [rbp - 296]
	dec ebx
	jne .L4310d
.L4328e:
	mov eax, dword ptr [rbp - 288]
	dec eax
	jne .L43065
.L4329c:
	mov dl, byte ptr [rbp - 225]
.L432a2:
	test dl, 64
	mov eax, dword ptr [rbp - 260]
	je .L42dfd
	cmp eax, 3765269347
	jne .L42dfd
	call terminate_f50f2
.L432c1:
	mov rbx, rcx
	mov r15d, 4294967295
	mov r14d, 4294967295
	test al, 32
	je .L432fb
	mov rax, qword ptr [r12 + 104]
	test rax, rax
	je .L432e7
	mov r14d, dword ptr [rax + 16]
	dec r14d
	jmp .L432fb
.L432e7:
	mov rsi, qword ptr [r12 + 32]
	lea rdi, [rbp - 328]
	call get_state_from_address
	mov r14d, eax
.L432fb:
	call get_thread_exception_slot
	inc dword ptr [rax + 16]
	test r14d, r14d
	cmovns r15d, r14d
	mov rax, rbx
	cmp eax, r15d
	jle .L4338a
	lea r14, [rbp - 328]
.L43319:
	mov rdi, r14
	mov esi, eax
	call find_try_blocks_for_state
	mov rdi, rax
	shr rdi, 32
	mov rcx, rdx
	shr rcx, 32
	test rdi, rdi
	je .L43353
	test ecx, ecx
	jne .L43353
	add rdi, qword ptr [r12 + 8]
	mov r9, qword ptr [r12 + 88]
	mov rdx, qword ptr [rbp - 256]
	mov rsi, rdx
	mov rbx, rax
	jmp .L43378
.L43353:
	test rdi, rdi
	je .L43385
	mov esi, edx
	add rsi, qword ptr [rbp - 256]
	mov rbx, rax
	cmp ecx, 1
	je .L4336c
	mov rsi, qword ptr [rsi]
.L4336c:
	add rdi, qword ptr [r12 + 8]
	mov r9, qword ptr [r12 + 88]
	xor edx, edx
.L43378:
	xor ecx, ecx
	xor r8d, r8d
	call call_funclet
	mov rax, rbx
.L43385:
	cmp r15d, eax
	jl .L43319
.L4338a:
	call get_thread_exception_slot
	dec dword ptr [rax + 16]
	jmp .L42dfd
.L43397:
	test rax, rax
	je .L433bc
	lea rdx, [rbp - 368]
	mov rdi, qword ptr [rbp - 248]
	mov rsi, r12
	mov rcx, rax
	mov r8, qword ptr [rbp - 256]
	call copy_exception_to_catch
.L433bc:
	mov rax, qword ptr [rbp - 392]
	add rax, qword ptr [r12 + 8]
	lea r14, [rbp - 448]
	mov qword ptr [r14], rax
	mov rax, qword ptr [rbp - 256]
	mov qword ptr [r14 + 8], rax
	mov esi, dword ptr [rbp - 284]
	mov dword ptr [r14 + 16], esi
	lea rdi, [rbp - 328]
	call find_try_blocks_for_state
	mov dword ptr [r14 + 20], eax
	mov rcx, qword ptr [rbp - 248]
	mov qword ptr [r14 + 24], rcx
	mov dword ptr [r14 + 32], ebx
	pmovzxdq xmm0, qword ptr [rbp - 336]
	movq xmm1, qword ptr [r12 + 8]
	pshufd xmm1, xmm1, 68
	paddq xmm1, xmm0
	movdqu xmmword ptr [r14 + 40], xmm1
	mov rdi, qword ptr [r12 + 88]
	lea rsi, [rbp - 488]
	mov rax, qword ptr [rbp - 272]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], 0
	mov eax, dword ptr [rcx]
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], rcx
	mov qword ptr [rsi + 32], r14
	call call_catch_block
	lea rax, [rip + adjust_virtual_base_if_set]
	.byte 0xe9,0x75,0x00,0x00,0x00
	push rbp
	mov rbp, rsp
	test rcx, rcx
	je .L4348f
	cmp dword ptr [rcx], 3765269347
	jne .L4348f
	mov rax, qword ptr [rcx + 48]
	test rax, rax
	je .L4348f
	mov eax, dword ptr [rax + 4]
	test rax, rax
	je .L4348f
	add rax, qword ptr [rcx + 56]
	mov rcx, qword ptr [rcx + 40]
	pop rbp
	jmp rax
.L4348f:
	pop rbp
	ret
	int3
	lea rax, [rip + destroy_thrown_if_present]
	.byte 0xe9,0x39,0x00,0x00,0x00
	.globl inside_4349e
inside_4349e:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov rbx, rdi
	call find_module_by_address
	test rax, rax
	je .L434d0
	mov rdi, qword ptr [rax + 32]
	test rdi, rdi
	je .L434d0
	mov rax, qword ptr [rdi]
	mov qword ptr [r14], rax
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp find_function_table_entry
.L434d0:
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_434d7
inside_434d7:
	push rbp
	mov rbp, rsp
	push rdi
	push rsi
	sub rsp, 160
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
	mov rdi, rcx
	mov rsi, rdx
	mov rdx, r8
	mov rcx, r9
	mov r8, qword ptr [rbp + 48]
	mov r9, qword ptr [rbp + 56]
	call rax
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
	add rsp, 160
	pop rsi
	pop rdi
	pop rbp
	ret
	.size __CxxFrameHandler, . - __CxxFrameHandler
.endif

// Looks up the module of an address and unwinds one frame with its tables.
.ifndef FROM_C_unwind_one_frame
	.section .text.unwind_one_frame,"ax",@progbits
	.globl unwind_one_frame
	.type unwind_one_frame,@function
unwind_one_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, r9
	mov r14, r8
	mov r15, rcx
	mov r12, rdx
	mov r13d, edi
	mov rdi, rdx
	call find_module_by_address
	test rax, rax
	je .L435ef
	test r15, r15
	je .L435ef
	mov rsi, qword ptr [rax + 32]
	test rsi, rsi
	je .L435ef
	movzx r8d, r13b
	lea r13, [rbp - 64]
	mov rdi, r13
	mov rdx, r12
	mov rcx, r15
	mov r9, r14
	call apply_unwind_codes
	mov rax, qword ptr [r13 + 16]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r13]
	mov rcx, qword ptr [rbp + 16]
	mov qword ptr [rcx], rax
	mov rax, qword ptr [r13 + 8]
	jmp .L435fc
.L435ef:
	mov qword ptr [r14 + 248], 0
	xor eax, eax
.L435fc:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size unwind_one_frame, . - unwind_one_frame
.endif

// Calls a function pointer passing many arguments across the calling convention.
.ifndef FROM_C_call_function_with_windows_args
	.section .text.call_function_with_windows_args,"ax",@progbits
	.globl call_function_with_windows_args
	.type call_function_with_windows_args,@function
call_function_with_windows_args:
	push rbp
	mov rbp, rsp
	push rdi
	push rsi
	sub rsp, 160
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
	mov rdi, rcx
	mov rsi, rdx
	mov rdx, r8
	mov rcx, r9
	mov r8, qword ptr [rbp + 48]
	mov r9, qword ptr [rbp + 56]
	push qword ptr [rbp + 120]
	push qword ptr [rbp + 112]
	push qword ptr [rbp + 104]
	push qword ptr [rbp + 96]
	push qword ptr [rbp + 88]
	push qword ptr [rbp + 80]
	push qword ptr [rbp + 72]
	push qword ptr [rbp + 64]
	call rax
	add rsp, 64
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
	add rsp, 160
	pop rsi
	pop rdi
	pop rbp
	ret
	.size call_function_with_windows_args, . - call_function_with_windows_args
.endif

// Interprets x64 unwind codes to restore registers of the caller.
.ifndef FROM_C_apply_unwind_codes
	.section .text.apply_unwind_codes,"ax",@progbits
	.globl apply_unwind_codes
	.type apply_unwind_codes,@function
apply_unwind_codes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov dword ptr [rbp - 48], r8d
	xorps xmm0, xmm0
	mov qword ptr [rbp - 72], rdi
	movups xmmword ptr [rdi + 8], xmm0
	mov qword ptr [rbp - 64], rsi
	mov rax, qword ptr [rsi]
	mov qword ptr [rbp - 80], rax
	sub edx, eax
	sub edx, dword ptr [rcx]
	mov byte ptr [rbp - 41], 1
	xor r15d, r15d
	lea rbx, [rip + jpt_43823]
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	xor edi, edi
.L43714:
	mov esi, dword ptr [rcx + 8]
	mov r12, qword ptr [rbp - 80]
	lea rcx, [r12 + rsi]
	add rcx, 4
	movzx r14d, byte ptr [rcx - 2]
	movzx eax, byte ptr [rcx - 1]
	mov r8d, eax
	and r8d, 15
	and eax, -16
	test dil, 1
	jne .L437b0
	lea rdi, [r12 + rsi]
	movzx r10d, byte ptr [rdi + 1]
	cmp edx, r10d
	setae dil
	mov byte ptr [rbp - 41], dil
	test r14, r14
	je .L43795
	mov dil, byte ptr [rbp - 41]
	cmp edx, r10d
	jae .L43795
	mov r10d, 1
.L43764:
	movzx edi, word ptr [rcx + 2*r10 - 2]
	movzx r11d, dil
	and edi, 3840
	cmp edi, 768
	sete r15b
	cmp edx, r11d
	setae dil
	and dil, r15b
	cmp r10, r14
	jae .L43795
	inc r10
	test dil, dil
	je .L43764
.L43795:
	test r8b, r8b
	je .L437a9
	test dil, dil
	je .L437a9
	mov r15, qword ptr [r9 + 8*r8 + 120]
	sub r15, rax
	jmp .L437b0
.L437a9:
	mov r15, qword ptr [r9 + 152]
.L437b0:
	mov r12b, byte ptr [r12 + rsi]
	test r14, r14
	je .L43966
	movzx esi, r8b
	mov qword ptr [rbp - 96], rsi
	movzx eax, al
	mov qword ptr [rbp - 88], rax
	xor esi, esi
.L437ce:
	movsxd r10, esi
	movzx edi, word ptr [rcx + 2*r10]
	mov r11d, edi
	shr r11d, 8
	and r11d, 15
	mov eax, edi
	shr eax, 12
	cmp r11d, 5
	je .L43800
	cmp r11d, 9
	je .L43800
	xor r13d, r13d
	cmp r11w, 1
	jne .L43805
	test al, al
	je .L43805
.L43800:
	mov r13d, dword ptr [rcx + 2*r10 + 2]
.L43805:
	lea r8d, [rsi + 1]
	cmp r11w, 10
	ja .L4395a
	movzx edi, dil
	movzx r11d, r11w
	movsxd r11, dword ptr [rbx + 4*r11]
	add r11, rbx
	jmp r11
	cmp edx, edi
	jb .L4395a
	mov rsi, qword ptr [r9 + 152]
	mov rsi, qword ptr [rsi]
	mov qword ptr [r9 + 8*rax + 120], rsi
	add qword ptr [r9 + 152], 8
	jmp .L4395a
	cmp edx, edi
	jb .L438b9
	movzx eax, ax
	shl eax, 4
	mov edi, r13d
	movups xmm0, xmmword ptr [r15 + rdi]
	movups xmmword ptr [r9 + rax + 416], xmm0
	jmp .L438b9
	cmp edx, edi
	jb .L4395a
	movzx eax, ax
	mov eax, eax
	mov rsi, qword ptr [r9 + 152]
	lea rax, [rsi + 8*rax]
	add rax, 8
	jmp .L4389a
	cmp edx, edi
	jb .L4395a
	mov rax, qword ptr [rbp - 96]
	mov rax, qword ptr [r9 + 8*rax + 120]
	sub rax, qword ptr [rbp - 88]
.L4389a:
	mov qword ptr [r9 + 152], rax
	jmp .L4395a
	cmp edx, edi
	jb .L438b9
	mov edi, r13d
	mov rdi, qword ptr [r15 + rdi]
	movzx eax, ax
	mov qword ptr [r9 + 8*rax + 120], rdi
.L438b9:
	add esi, 3
	jmp .L43957
	cmp edx, edi
	jb .L438dd
	test al, al
	jne .L438d3
	movzx r13d, word ptr [rcx + 2*r10 + 2]
	shl r13d, 3
.L438d3:
	mov esi, r13d
	add qword ptr [r9 + 152], rsi
.L438dd:
	cmp al, 1
	sbb r8d, 0
	add r8d, 2
	jmp .L4395a
	cmp edx, edi
	jb .L43954
	movzx edi, word ptr [rcx + 2*r10 + 2]
	mov rdi, qword ptr [r15 + 8*rdi]
	movzx eax, ax
	mov qword ptr [r9 + 8*rax + 120], rdi
	jmp .L43954
	cmp edx, edi
	jb .L4395a
	mov rsi, qword ptr [r9 + 152]
	xor edi, edi
	test al, al
	setne dil
	mov rax, qword ptr [rsi + 8*rdi]
	mov qword ptr [r9 + 248], rax
	mov rax, qword ptr [rsi + 8*rdi + 24]
	mov qword ptr [r9 + 152], rax
	mov al, 1
	mov qword ptr [rbp - 56], rax
	jmp .L4395a
	cmp edx, edi
	jb .L43954
	movzx eax, ax
	shl eax, 4
	movzx edi, word ptr [rcx + 2*r10 + 2]
	shl edi, 4
	movups xmm0, xmmword ptr [rdi + r15]
	movups xmmword ptr [r9 + rax + 416], xmm0
.L43954:
	add esi, 2
.L43957:
	mov r8d, esi
.L4395a:
	mov esi, r8d
	cmp r8d, r14d
	jl .L437ce
.L43966:
	lea eax, [2*r14 + 2]
	and eax, -4
	add rcx, rax
	mov edx, 4294967295
	mov dil, 1
	test r12b, 32
	jne .L43714
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rax], r15
	shr r12b, 3
	test byte ptr [rbp - 48], r12b
	je .L439b2
	and byte ptr [rbp - 41], 1
	je .L439b2
	mov edx, dword ptr [rcx]
	mov rsi, qword ptr [rbp - 64]
	add rdx, qword ptr [rsi]
	mov qword ptr [rax + 8], rdx
	add rcx, 4
	mov qword ptr [rax + 16], rcx
.L439b2:
	test byte ptr [rbp - 56], 1
	jne .L439d4
	mov rdx, qword ptr [r9 + 152]
	mov rcx, qword ptr [rdx]
	mov qword ptr [r9 + 248], rcx
	add rdx, 8
	mov qword ptr [r9 + 152], rdx
.L439d4:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_unwind_codes, . - apply_unwind_codes
.endif

// Restores a context and continues execution there without return.
.ifndef FROM_C_resume_at_context
	.section .text.resume_at_context,"ax",@progbits
	.globl resume_at_context
	.type resume_at_context,@function
resume_at_context:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	xor esi, esi
	xor ecx, ecx
	xor r8d, r8d
	call restore_context_and_resume
	.globl inside_439f2
inside_439f2:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rdi]
	call report_unhandled_exception
	.size resume_at_context, . - resume_at_context
.endif

// Calls a catch funclet with a prepared record.
.ifndef FROM_C_call_catch_block
	.section .text.call_catch_block,"ax",@progbits
	.globl call_catch_block
	.type call_catch_block,@function
call_catch_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 2536
	mov rbx, rsi
	mov r14, rdi
	mov rsi, qword ptr [rdi + 8]
	lea r15, [rbp - 1296]
	mov edx, 1232
	mov rdi, r15
	call memcpy_import
	mov al, byte ptr [r14 + 1]
	mov byte ptr [r15 + 1232], al
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [r15 + 1240], rax
	mov qword ptr [r15 + 1248], 0
	mov ecx, 158
	mov rdi, rsp
	mov rsi, r15
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov rdi, rbx
	call inside_41f75
	.size call_catch_block, . - call_catch_block
.endif

// Returns the address of the current exception state.
.ifndef FROM_C_get_exception_state_slot
	.section .text.get_exception_state_slot,"ax",@progbits
	.globl get_exception_state_slot
	.type get_exception_state_slot,@function
get_exception_state_slot:
	push rbp
	mov rbp, rsp
	lea rax, [rip + cpp_exceptions_data_2a3140]
	pop rbp
	ret
	.size get_exception_state_slot, . - get_exception_state_slot
.endif

// Returns a state number from a function's compressed table.
.ifndef FROM_C_get_unwind_map_state
	.section .text.get_unwind_map_state,"ax",@progbits
	.globl get_unwind_map_state
	.type get_unwind_map_state,@function
get_unwind_map_state:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rdi + 8]
	mov eax, 4294967295
	cmp dword ptr [rcx + 4], esi
	jle .L43a93
	mov rax, qword ptr [rdi]
	mov ecx, dword ptr [rcx + 8]
	add rcx, qword ptr [rax + 8]
	movsxd rax, esi
	mov rax, qword ptr [rcx + 8*rax]
.L43a93:
	pop rbp
	ret
	.size get_unwind_map_state, . - get_unwind_map_state
.endif

// Calls the thrown object's destructor if it has one.
.ifndef FROM_C_destroy_exception_object
	.section .text.destroy_exception_object,"ax",@progbits
	.globl destroy_exception_object
	.type destroy_exception_object,@function
destroy_exception_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	call get_thread_exception_slot
	mov rdi, qword ptr [rax]
	test rdi, rdi
	je .L43adb
	test byte ptr [r14 + 4], 1
	jne .L43adb
	lea rdx, [rbp - 40]
	mov qword ptr [rdx], r14
	mov qword ptr [rdx + 8], r15
	mov esi, dword ptr [r14]
	mov r9, qword ptr [rbx + 88]
	xor ecx, ecx
	xor r8d, r8d
	call call_funclet
.L43adb:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size destroy_exception_object, . - destroy_exception_object
.endif

// Compares catch handlers with the thrown type and returns the fitting one.
.ifndef FROM_C_find_matching_catch_type
	.section .text.find_matching_catch_type,"ax",@progbits
	.globl find_matching_catch_type
	.type find_matching_catch_type,@function
find_matching_catch_type:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, qword ptr [rdi + 48]
	mov r12, qword ptr [rdi + 56]
	mov qword ptr [rbp - 56], rax
	mov eax, dword ptr [rax + 12]
	mov ecx, dword ptr [r12 + rax]
	mov qword ptr [rbp - 72], rcx
	test rcx, rcx
	je .L43b7e
	mov ebx, dword ptr [rdx + 12]
	add ebx, 16
	add rbx, qword ptr [rsi + 8]
	add rax, r12
	lea rcx, [r12 + 16]
	mov qword ptr [rbp - 64], rcx
	mov ecx, dword ptr [rdx + 8]
	mov dword ptr [rbp - 44], ecx
	not ecx
	mov dword ptr [rbp - 48], ecx
	xor r13d, r13d
.L43b37:
	mov r15, rax
	mov r14d, dword ptr [rax + 4*r13 + 4]
	mov esi, dword ptr [r12 + r14 + 4]
	add rsi, qword ptr [rbp - 64]
	mov rdi, rbx
	call strcmp
	test eax, eax
	jne .L43b72
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax]
	and eax, dword ptr [rbp - 48]
	test al, 7
	jne .L43b72
	add r14, r12
	test byte ptr [rbp - 44], 8
	jne .L43b81
	mov eax, dword ptr [r14]
	and eax, 2
	je .L43b81
.L43b72:
	inc r13
	cmp qword ptr [rbp - 72], r13
	mov rax, r15
	jne .L43b37
.L43b7e:
	xor r14d, r14d
.L43b81:
	mov rax, r14
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_matching_catch_type, . - find_matching_catch_type
.endif

// Copies or constructs the thrown object into the catch variable.
.ifndef FROM_C_copy_exception_to_catch
	.section .text.copy_exception_to_catch,"ax",@progbits
	.globl copy_exception_to_catch
	.type copy_exception_to_catch,@function
copy_exception_to_catch:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movsxd rbx, dword ptr [rdx + 16]
	test rbx, rbx
	je .L43c31
	mov r14, rcx
	mov rax, rsi
	mov rcx, rdi
	add rbx, r8
	mov rsi, qword ptr [rdi + 40]
	test byte ptr [rdx + 8], 8
	jne .L43c0d
	test byte ptr [r14], 1
	jne .L43c5a
	mov edi, dword ptr [r14 + 24]
	test rdi, rdi
	je .L43c36
	add rdi, qword ptr [rcx + 56]
	movsxd rdx, dword ptr [r14 + 8]
	add rdx, rsi
	mov ecx, dword ptr [r14 + 12]
	test ecx, ecx
	js .L43bf5
	mov rsi, qword ptr [rsi + rcx]
	movsxd r8, dword ptr [r14 + 16]
	movsxd rsi, dword ptr [rsi + r8]
	add rdx, rcx
	add rdx, rsi
.L43bf5:
	mov r9, qword ptr [rax + 88]
	mov ecx, 1
	mov rsi, rbx
	xor r8d, r8d
	pop rbx
	pop r14
	pop rbp
	jmp call_funclet
.L43c0d:
	movsxd rax, dword ptr [r14 + 8]
	add rax, rsi
	mov ecx, dword ptr [r14 + 12]
	test ecx, ecx
	js .L43c2e
	mov rdx, qword ptr [rsi + rcx]
	movsxd rsi, dword ptr [r14 + 16]
	movsxd rdx, dword ptr [rdx + rsi]
	add rax, rcx
	add rax, rdx
.L43c2e:
	mov qword ptr [rbx], rax
.L43c31:
	pop rbx
	pop r14
	pop rbp
	ret
.L43c36:
	movsxd rax, dword ptr [r14 + 8]
	add rax, rsi
	mov ecx, dword ptr [r14 + 12]
	test ecx, ecx
	js .L43c57
	mov rdx, qword ptr [rsi + rcx]
	movsxd rsi, dword ptr [r14 + 16]
	movsxd rdx, dword ptr [rdx + rsi]
	add rax, rcx
	add rax, rdx
.L43c57:
	mov rsi, rax
.L43c5a:
	mov edx, dword ptr [r14 + 20]
	mov rdi, rbx
	call memcpy_import
	test byte ptr [r14], 1
	je .L43c31
	cmp dword ptr [r14 + 20], 8
	jne .L43c31
	mov rcx, qword ptr [rbx]
	test rcx, rcx
	je .L43c31
	movsxd rax, dword ptr [r14 + 8]
	add rax, rcx
	mov edx, dword ptr [r14 + 12]
	test edx, edx
	js .L43c2e
	mov rcx, qword ptr [rcx + rdx]
	movsxd rsi, dword ptr [r14 + 16]
	movsxd rcx, dword ptr [rcx + rsi]
	add rax, rdx
	add rax, rcx
	jmp .L43c2e
	.size copy_exception_to_catch, . - copy_exception_to_catch
.endif

// Maps a code offset to its exception state using compressed tables.
.ifndef FROM_C_get_state_from_address
	.section .text.get_state_from_address,"ax",@progbits
	.globl get_state_from_address
	.type get_state_from_address,@function
get_state_from_address:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [rdi + 20]
	test rax, rax
	je .L43d1b
	mov rbx, rsi
	mov rcx, qword ptr [rdi]
	mov rdx, qword ptr [rcx + 8]
	mov rcx, qword ptr [rcx + 16]
	sub ebx, edx
	sub ebx, dword ptr [rcx]
	add rax, rdx
	lea rdi, [rbp - 48]
	mov qword ptr [rdi], rax
	call decode_compressed_uint
	mov r15d, 4294967295
	test eax, eax
	je .L43d21
	mov r14d, eax
	lea rdi, [rbp - 48]
	call decode_compressed_uint
	cmp eax, ebx
	ja .L43d21
	mov r12d, eax
	lea r13, [rbp - 48]
.L43cf6:
	mov rdi, r13
	call decode_compressed_uint
	mov r15d, eax
	dec r14d
	je .L43d16
	mov rdi, r13
	call decode_compressed_uint
	add r12d, eax
	cmp r12d, ebx
	jbe .L43cf6
.L43d16:
	dec r15d
	jmp .L43d21
.L43d1b:
	mov r15d, 4294967295
.L43d21:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size get_state_from_address, . - get_state_from_address
.endif

// Finds the range of try blocks that cover a state.
.ifndef FROM_C_find_try_blocks_for_state
	.section .text.find_try_blocks_for_state,"ax",@progbits
	.globl find_try_blocks_for_state
	.type find_try_blocks_for_state,@function
find_try_blocks_for_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14d, 4294967295
	movups xmm0, xmmword ptr [rip + block_16bbe0]
	movaps xmmword ptr [rbp - 64], xmm0
	mov eax, dword ptr [rdi + 12]
	test rax, rax
	je .L43dcd
	mov ebx, esi
	mov rcx, qword ptr [rdi]
	add rax, qword ptr [rcx + 8]
	lea rdi, [rbp - 48]
	mov qword ptr [rdi], rax
	call decode_compressed_uint
	cmp eax, ebx
	jle .L43dcd
	mov r13, qword ptr [rbp - 48]
	xor eax, eax
	test ebx, ebx
	js .L43dd1
	inc ebx
	lea r15, [rbp - 48]
	lea r12, [rbp - 64]
.L43d8b:
	mov rdi, r15
	mov rsi, r12
	call decode_unwind_map_entry
	dec ebx
	jne .L43d8b
	mov r14, rax
	mov r12d, dword ptr [rbp - 64]
	mov qword ptr [rbp - 48], r13
	cmp r13, rax
	jae .L43dc9
	xor r12d, r12d
	lea rbx, [rbp - 48]
	lea r15, [rbp - 80]
.L43db5:
	mov rdi, rbx
	mov rsi, r15
	call decode_unwind_map_entry
	inc r12d
	cmp qword ptr [rbp - 48], r14
	jb .L43db5
.L43dc9:
	xor eax, eax
	jmp .L43dda
.L43dcd:
	xor edx, edx
	jmp .L43ded
.L43dd1:
	mov r12d, 4294967295
	xor r14d, r14d
.L43dda:
	cmp r14, r13
	cmove r12d, eax
	mov dword ptr [rbp - 64], r12d
	mov r14, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
.L43ded:
	mov rax, r14
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size find_try_blocks_for_state, . - find_try_blocks_for_state
.endif

// Reads a variable-length integer of the exception tables.
.ifndef FROM_C_decode_compressed_uint
	.section .text.decode_compressed_uint,"ax",@progbits
	.globl decode_compressed_uint
	.type decode_compressed_uint,@function
decode_compressed_uint:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov r12, qword ptr [rdi]
	movzx ecx, byte ptr [r12]
	mov eax, 1
	test cl, 1
	je .L43e45
	and ecx, 15
	mov eax, 2
	test cl, 2
	je .L43e45
	mov eax, 3
	test cl, 4
	je .L43e45
	cmp cl, 8
	mov eax, 5
	sbb eax, 0
.L43e45:
	xor r14d, r14d
	lea r15, [rbp - 44]
	mov dword ptr [r15], r14d
	xor esi, esi
	cmp eax, 5
	sete sil
	cmovne r14d, eax
	add rsi, r12
	cmp eax, 4
	mov edx, 4
	cmovb edx, eax
	mov r13d, eax
	mov rdi, r15
	call memcpy_import
	add r13, r12
	mov qword ptr [rbx], r13
	mov eax, dword ptr [r15]
	mov ecx, r14d
	shr eax, cl
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size decode_compressed_uint, . - decode_compressed_uint
.endif

// Decodes one unwind map entry and returns the previous one.
.ifndef FROM_C_decode_unwind_map_entry
	.section .text.decode_unwind_map_entry,"ax",@progbits
	.globl decode_unwind_map_entry
	.type decode_unwind_map_entry,@function
decode_unwind_map_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rsi
	mov r12, rdi
	mov rbx, qword ptr [rdi]
	call decode_compressed_uint
	mov r15d, eax
	xor eax, eax
	mov ecx, r15d
	mov edx, 0
	and ecx, 3
	je .L43ecb
	mov rsi, qword ptr [r12]
	mov edx, dword ptr [rsi]
	add rsi, 4
	mov qword ptr [r12], rsi
.L43ecb:
	xor esi, esi
	cmp ecx, 2
	sete sil
	add esi, esi
	cmp ecx, 1
	cmove esi, ecx
	mov dword ptr [r14 + 4], edx
	mov dword ptr [r14 + 12], esi
	dec ecx
	cmp ecx, 1
	ja .L43ef3
	mov rdi, r12
	call decode_compressed_uint
.L43ef3:
	mov dword ptr [r14 + 8], eax
	shr r15d, 2
	sub rbx, r15
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size decode_unwind_map_entry, . - decode_unwind_map_entry
.endif

// Adjusts an object pointer for a virtual base when the offset is set.
.ifndef FROM_C_adjust_virtual_base_if_set
	.section .text.adjust_virtual_base_if_set,"ax",@progbits
	.globl adjust_virtual_base_if_set
	.type adjust_virtual_base_if_set,@function
adjust_virtual_base_if_set:
	movsxd rax, dword ptr [rsi]
	mov ecx, dword ptr [rsi + 4]
	add rax, rdi
	test ecx, ecx
	.byte 0x78,0x17
	.size adjust_virtual_base_if_set, . - adjust_virtual_base_if_set
.endif

// Computes the object pointer through the virtual base table.
.ifndef FROM_C_compute_virtual_base_pointer
	.section .text.compute_virtual_base_pointer,"ax",@progbits
	.globl compute_virtual_base_pointer
	.type compute_virtual_base_pointer,@function
compute_virtual_base_pointer:
	push rbp
	mov rbp, rsp
	movsxd rdx, dword ptr [rsi + 8]
	mov rsi, qword ptr [rcx + rdi]
	movsxd rdx, dword ptr [rsi + rdx]
	add rax, rcx
	add rax, rdx
	pop rbp
	.globl inside_43f2e
inside_43f2e:
	ret
	.size compute_virtual_base_pointer, . - compute_virtual_base_pointer
.endif

// Calls the thrown object cleanup when a record is given.
.ifndef FROM_C_destroy_thrown_if_present
	.section .text.destroy_thrown_if_present,"ax",@progbits
	.globl destroy_thrown_if_present
	.type destroy_thrown_if_present,@function
destroy_thrown_if_present:
	xor eax, eax
	test rsi, rsi
	je inside_43fce
	.size destroy_thrown_if_present, . - destroy_thrown_if_present
.endif

// Checks a C++ exception record and runs the destructor for its type.
.ifndef FROM_C_cleanup_caught_exception
	.section .text.cleanup_caught_exception,"ax",@progbits
	.globl cleanup_caught_exception
	.type cleanup_caught_exception,@function
cleanup_caught_exception:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	test rdi, rdi
	je .L43fc0
	mov rcx, qword ptr [rsi]
	test rcx, rcx
	je .L43fc0
	cmp dword ptr [rcx], 3765269347
	jne .L43fc0
	mov rdx, qword ptr [rcx + 48]
	test rdx, rdx
	je .L43fc0
	mov r14, qword ptr [rcx + 56]
	mov eax, dword ptr [rdx + 12]
	lea rcx, [r14 + rax]
	mov qword ptr [rbp - 56], rcx
	add rbx, 16
	mov r12d, dword ptr [r14 + rax]
	lea rax, [r14 + 16]
	mov qword ptr [rbp - 48], rax
	xor r13d, r13d
.L43f8e:
	mov r15, r13
	cmp r12, r13
	je .L43fb8
	lea r13, [r15 + 1]
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax + 4*r15 + 4]
	mov esi, dword ptr [r14 + rax + 4]
	add rsi, qword ptr [rbp - 48]
	mov rdi, rbx
	call strcmp
	test eax, eax
	jne .L43f8e
.L43fb8:
	xor eax, eax
	cmp r15, r12
	setb al
.L43fc0:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_43fce
inside_43fce:
	ret
	.size cleanup_caught_exception, . - cleanup_caught_exception
.endif

// Looks up the function of the current frame and steps to its caller.
.ifndef FROM_C_advance_stack_frame
	.section .text.advance_stack_frame,"ax",@progbits
	.globl advance_stack_frame
	.type advance_stack_frame,@function
advance_stack_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdx
	mov r15d, esi
	mov rbx, rdi
	movsx rax, byte ptr [rdi + 1232]
	mov rcx, qword ptr [rdi + 248]
	lea rdi, [rax + rcx]
	dec rdi
	mov qword ptr [rdx], rdi
	call find_module_by_address
	test rax, rax
	je .L44090
	mov r13, qword ptr [rax + 32]
	mov qword ptr [r14 + 8], r13
	test r13, r13
	je .L44098
	lea r12, [r14 + 48]
	mov edx, 1232
	mov rdi, r12
	mov rsi, rbx
	call memcpy_import
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 24], xmm0
	mov qword ptr [r14 + 40], 0
	mov rsi, qword ptr [r14]
	mov rdi, r13
	call find_function_table_entry
	mov qword ptr [r14 + 16], rax
	test rax, rax
	je .L4409c
	lea r13, [r14 + 24]
	mov rdx, qword ptr [r14]
	mov rsi, qword ptr [r14 + 8]
	movzx r8d, r15b
	lea r15, [rbp - 64]
	mov rdi, r15
	mov rcx, rax
	mov r9, r12
	call apply_unwind_codes
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [r13 + 16], rax
	movups xmm0, xmmword ptr [r15]
	movups xmmword ptr [r13], xmm0
	mov rax, qword ptr [r14 + 200]
	jmp .L440bf
.L44090:
	mov qword ptr [r14 + 8], 0
.L44098:
	xor eax, eax
	jmp .L440c9
.L4409c:
	mov rax, qword ptr [rbx + 152]
	mov rax, qword ptr [rax]
	mov qword ptr [r14 + 296], rax
	mov rax, qword ptr [r14 + 200]
	add rax, 8
	mov qword ptr [r14 + 200], rax
.L440bf:
	cmp rax, qword ptr [rbx + 152]
	seta al
.L440c9:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size advance_stack_frame, . - advance_stack_frame
.endif

// Builds the dispatcher context and calls a frame's language handler.
.ifndef FROM_C_call_language_handler
	.section .text.call_language_handler,"ax",@progbits
	.globl call_language_handler
	.type call_language_handler,@function
call_language_handler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 120
	mov r10, r9
	mov r9, qword ptr [rbp + 24]
	mov r11, qword ptr [rbp + 16]
	mov rbx, qword ptr [rdi]
	mov rax, qword ptr [rdi + 8]
	mov r14, qword ptr [rax]
	mov r15, qword ptr [rdi + 16]
	mov rax, qword ptr [rdi + 24]
	mov qword ptr [rbp - 136], rbx
	mov qword ptr [rbp - 128], r14
	mov qword ptr [rbp - 120], r15
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], r10
	mov qword ptr [rbp - 96], r8
	movdqa xmm0, xmmword ptr [rdi + 32]
	movdqu xmmword ptr [rbp - 88], xmm0
	xorps xmm1, xmm1
	movups xmmword ptr [rbp - 72], xmm1
	mov rsi, qword ptr [rsi + 1248]
	test rsi, rsi
	je .L44149
	cmp byte ptr [rsi], 1
	jne .L44149
	mov rdi, qword ptr [rsi + 24]
	mov edi, dword ptr [rdi + 72]
	mov dword ptr [rbp - 64], edi
.L44149:
	lea rdi, [rbp - 136]
	mov qword ptr [rdi + 80], rdi
	mov qword ptr [rdi + 88], r9
	mov qword ptr [rdi + 96], rsi
	mov qword ptr [rdi + 104], r11
	cmp byte ptr [r9], 1
	jne .L4416a
	mov qword ptr [r9 + 24], rdi
.L4416a:
	movq rdi, xmm0
	lea r8, [rbp - 136]
	mov rsi, rdx
	mov rdx, rax
	call call_funclet
	add rsp, 120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size call_language_handler, . - call_language_handler
.endif

// Takes handler data from a nested exception frame.
.ifndef FROM_C_read_handler_from_nested_frame
	.section .text.read_handler_from_nested_frame,"ax",@progbits
	.globl read_handler_from_nested_frame
	.type read_handler_from_nested_frame,@function
read_handler_from_nested_frame:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	add rsi, 48
	mov edx, 1232
	call memcpy_import
	mov byte ptr [rbx + 1232], 0
	mov qword ptr [rbx + 1248], 0
	lea rax, [rip + inside_44a9f]
	cmp qword ptr [rbx + 248], rax
	jne .L44203
	mov rax, qword ptr [rbx + 152]
	mov r14, qword ptr [rax + 32]
	mov qword ptr [rbx + 1248], r14
	mov rsi, qword ptr [r14 + 8]
	mov edx, 1232
	mov rdi, rbx
	call memcpy_import
	mov al, byte ptr [r14 + 1]
	mov byte ptr [rbx + 1232], al
	mov rax, qword ptr [r14 + 16]
	test rax, rax
	je .L44203
	mov qword ptr [rbx + 1240], rax
.L44203:
	pop rbx
	pop r14
	pop rbp
	ret
	mov r11, rcx
	mov qword ptr [r11 + 120], rax
	mov qword ptr [r11 + 128], rcx
	mov qword ptr [r11 + 136], rdx
	mov qword ptr [r11 + 144], rbx
	lea rax, [rsp + 8]
	mov qword ptr [r11 + 152], rax
	mov qword ptr [r11 + 160], rbp
	mov qword ptr [r11 + 168], rsi
	mov qword ptr [r11 + 176], rdi
	mov qword ptr [r11 + 184], r8
	mov qword ptr [r11 + 192], r9
	mov qword ptr [r11 + 200], r10
	mov qword ptr [r11 + 216], r12
	mov qword ptr [r11 + 224], r13
	mov qword ptr [r11 + 232], r14
	mov qword ptr [r11 + 240], r15
	mov rax, qword ptr [rsp]
	mov qword ptr [r11 + 248], rax
	mov dword ptr [r11 + 48], 1048587
	stmxcsr dword ptr [r11 + 52]
	movups xmmword ptr [r11 + 416], xmm0
	movups xmmword ptr [r11 + 432], xmm1
	movups xmmword ptr [r11 + 448], xmm2
	movups xmmword ptr [r11 + 464], xmm3
	movups xmmword ptr [r11 + 480], xmm4
	movups xmmword ptr [r11 + 496], xmm5
	movups xmmword ptr [r11 + 512], xmm6
	movups xmmword ptr [r11 + 528], xmm7
	movups xmmword ptr [r11 + 544], xmm8
	movups xmmword ptr [r11 + 560], xmm9
	movups xmmword ptr [r11 + 576], xmm10
	movups xmmword ptr [r11 + 592], xmm11
	movups xmmword ptr [r11 + 608], xmm12
	movups xmmword ptr [r11 + 624], xmm13
	movups xmmword ptr [r11 + 640], xmm14
	movups xmmword ptr [r11 + 656], xmm15
	ret
	.size read_handler_from_nested_frame, . - read_handler_from_nested_frame
.endif

// Captures registers and throws a C++ exception.
.ifndef FROM_C__CxxThrowException
	.section .text._CxxThrowException,"ax",@progbits
	.globl _CxxThrowException
	.type _CxxThrowException,@function
_CxxThrowException:
	sub rsp, 1240
	mov r11, rsp
	mov qword ptr [r11 + 120], rax
	mov qword ptr [r11 + 128], rcx
	mov qword ptr [r11 + 136], rdx
	mov qword ptr [r11 + 144], rbx
	lea rax, [rsp + 1248]
	mov qword ptr [r11 + 152], rax
	mov qword ptr [r11 + 160], rbp
	mov qword ptr [r11 + 168], rsi
	mov qword ptr [r11 + 176], rdi
	mov qword ptr [r11 + 184], r8
	mov qword ptr [r11 + 192], r9
	mov qword ptr [r11 + 200], r10
	mov qword ptr [r11 + 216], r12
	mov qword ptr [r11 + 224], r13
	mov qword ptr [r11 + 232], r14
	mov qword ptr [r11 + 240], r15
	mov rax, qword ptr [rsp + 1240]
	mov qword ptr [r11 + 248], rax
	mov dword ptr [r11 + 48], 1048587
	stmxcsr dword ptr [r11 + 52]
	movups xmmword ptr [r11 + 416], xmm0
	movups xmmword ptr [r11 + 432], xmm1
	movups xmmword ptr [r11 + 448], xmm2
	movups xmmword ptr [r11 + 464], xmm3
	movups xmmword ptr [r11 + 480], xmm4
	movups xmmword ptr [r11 + 496], xmm5
	movups xmmword ptr [r11 + 512], xmm6
	movups xmmword ptr [r11 + 528], xmm7
	movups xmmword ptr [r11 + 544], xmm8
	movups xmmword ptr [r11 + 560], xmm9
	movups xmmword ptr [r11 + 576], xmm10
	movups xmmword ptr [r11 + 592], xmm11
	movups xmmword ptr [r11 + 608], xmm12
	movups xmmword ptr [r11 + 624], xmm13
	movups xmmword ptr [r11 + 640], xmm14
	movups xmmword ptr [r11 + 656], xmm15
	mov rdi, rcx
	mov rsi, rdx
	mov rdx, r8
	mov rcx, r9
	mov r8, rsp
	call throw_cpp_exception
	ud2
	.size _CxxThrowException, . - _CxxThrowException
.endif

// Captures registers and raises a Windows exception.
.ifndef FROM_C_RaiseException
	.section .text.RaiseException,"ax",@progbits
	.globl RaiseException
	.type RaiseException,@function
RaiseException:
	sub rsp, 1240
	mov r11, rsp
	mov qword ptr [r11 + 120], rax
	mov qword ptr [r11 + 128], rcx
	mov qword ptr [r11 + 136], rdx
	mov qword ptr [r11 + 144], rbx
	lea rax, [rsp + 1248]
	mov qword ptr [r11 + 152], rax
	mov qword ptr [r11 + 160], rbp
	mov qword ptr [r11 + 168], rsi
	mov qword ptr [r11 + 176], rdi
	mov qword ptr [r11 + 184], r8
	mov qword ptr [r11 + 192], r9
	mov qword ptr [r11 + 200], r10
	mov qword ptr [r11 + 216], r12
	mov qword ptr [r11 + 224], r13
	mov qword ptr [r11 + 232], r14
	mov qword ptr [r11 + 240], r15
	mov rax, qword ptr [rsp + 1240]
	mov qword ptr [r11 + 248], rax
	mov dword ptr [r11 + 48], 1048587
	stmxcsr dword ptr [r11 + 52]
	movups xmmword ptr [r11 + 416], xmm0
	movups xmmword ptr [r11 + 432], xmm1
	movups xmmword ptr [r11 + 448], xmm2
	movups xmmword ptr [r11 + 464], xmm3
	movups xmmword ptr [r11 + 480], xmm4
	movups xmmword ptr [r11 + 496], xmm5
	movups xmmword ptr [r11 + 512], xmm6
	movups xmmword ptr [r11 + 528], xmm7
	movups xmmword ptr [r11 + 544], xmm8
	movups xmmword ptr [r11 + 560], xmm9
	movups xmmword ptr [r11 + 576], xmm10
	movups xmmword ptr [r11 + 592], xmm11
	movups xmmword ptr [r11 + 608], xmm12
	movups xmmword ptr [r11 + 624], xmm13
	movups xmmword ptr [r11 + 640], xmm14
	movups xmmword ptr [r11 + 656], xmm15
	mov rdi, rcx
	mov rsi, rdx
	mov rdx, r8
	mov rcx, r9
	mov r8, rsp
	call inside_41ce0
	ud2
	.size RaiseException, . - RaiseException
.endif

// Captures registers and unwinds to a target frame.
.ifndef FROM_C_RtlUnwind
	.section .text.RtlUnwind,"ax",@progbits
	.globl RtlUnwind
	.type RtlUnwind,@function
RtlUnwind:
	sub rsp, 1240
	mov r11, rsp
	mov qword ptr [r11 + 120], rax
	mov qword ptr [r11 + 128], rcx
	mov qword ptr [r11 + 136], rdx
	mov qword ptr [r11 + 144], rbx
	lea rax, [rsp + 1248]
	mov qword ptr [r11 + 152], rax
	mov qword ptr [r11 + 160], rbp
	mov qword ptr [r11 + 168], rsi
	mov qword ptr [r11 + 176], rdi
	mov qword ptr [r11 + 184], r8
	mov qword ptr [r11 + 192], r9
	mov qword ptr [r11 + 200], r10
	mov qword ptr [r11 + 216], r12
	mov qword ptr [r11 + 224], r13
	mov qword ptr [r11 + 232], r14
	mov qword ptr [r11 + 240], r15
	mov rax, qword ptr [rsp + 1240]
	mov qword ptr [r11 + 248], rax
	mov dword ptr [r11 + 48], 1048587
	stmxcsr dword ptr [r11 + 52]
	movups xmmword ptr [r11 + 416], xmm0
	movups xmmword ptr [r11 + 432], xmm1
	movups xmmword ptr [r11 + 448], xmm2
	movups xmmword ptr [r11 + 464], xmm3
	movups xmmword ptr [r11 + 480], xmm4
	movups xmmword ptr [r11 + 496], xmm5
	movups xmmword ptr [r11 + 512], xmm6
	movups xmmword ptr [r11 + 528], xmm7
	movups xmmword ptr [r11 + 544], xmm8
	movups xmmword ptr [r11 + 560], xmm9
	movups xmmword ptr [r11 + 576], xmm10
	movups xmmword ptr [r11 + 592], xmm11
	movups xmmword ptr [r11 + 608], xmm12
	movups xmmword ptr [r11 + 624], xmm13
	movups xmmword ptr [r11 + 640], xmm14
	movups xmmword ptr [r11 + 656], xmm15
	mov rdi, rcx
	mov rsi, rdx
	mov rdx, r8
	mov rcx, r9
	mov r8, rsp
	call unwind_to_target_frame
	ud2
	.size RtlUnwind, . - RtlUnwind
.endif

// Captures registers and unwinds to a saved jump point.
.ifndef FROM_C_longjmp
	.section .text.longjmp,"ax",@progbits
	.globl longjmp
	.type longjmp,@function
longjmp:
	sub rsp, 1240
	mov r11, rsp
	mov qword ptr [r11 + 120], rax
	mov qword ptr [r11 + 128], rcx
	mov qword ptr [r11 + 136], rdx
	mov qword ptr [r11 + 144], rbx
	lea rax, [rsp + 1248]
	mov qword ptr [r11 + 152], rax
	mov qword ptr [r11 + 160], rbp
	mov qword ptr [r11 + 168], rsi
	mov qword ptr [r11 + 176], rdi
	mov qword ptr [r11 + 184], r8
	mov qword ptr [r11 + 192], r9
	mov qword ptr [r11 + 200], r10
	mov qword ptr [r11 + 216], r12
	mov qword ptr [r11 + 224], r13
	mov qword ptr [r11 + 232], r14
	mov qword ptr [r11 + 240], r15
	mov rax, qword ptr [rsp + 1240]
	mov qword ptr [r11 + 248], rax
	mov dword ptr [r11 + 48], 1048587
	stmxcsr dword ptr [r11 + 52]
	movups xmmword ptr [r11 + 416], xmm0
	movups xmmword ptr [r11 + 432], xmm1
	movups xmmword ptr [r11 + 448], xmm2
	movups xmmword ptr [r11 + 464], xmm3
	movups xmmword ptr [r11 + 480], xmm4
	movups xmmword ptr [r11 + 496], xmm5
	movups xmmword ptr [r11 + 512], xmm6
	movups xmmword ptr [r11 + 528], xmm7
	movups xmmword ptr [r11 + 544], xmm8
	movups xmmword ptr [r11 + 560], xmm9
	movups xmmword ptr [r11 + 576], xmm10
	movups xmmword ptr [r11 + 592], xmm11
	movups xmmword ptr [r11 + 608], xmm12
	movups xmmword ptr [r11 + 624], xmm13
	movups xmmword ptr [r11 + 640], xmm14
	movups xmmword ptr [r11 + 656], xmm15
	mov rdi, rcx
	mov rsi, rdx
	mov rdx, r8
	mov rcx, r9
	mov r8, rsp
	call unwind_for_long_jump
	ud2
	.size longjmp, . - longjmp
.endif

// Captures registers and returns the current exception slot.
.ifndef FROM_C___current_exception
	.section .text.__current_exception,"ax",@progbits
	.globl __current_exception
	.type __current_exception,@function
__current_exception:
	sub rsp, 1240
	mov r11, rsp
	mov qword ptr [r11 + 120], rax
	mov qword ptr [r11 + 128], rcx
	mov qword ptr [r11 + 136], rdx
	mov qword ptr [r11 + 144], rbx
	lea rax, [rsp + 1248]
	mov qword ptr [r11 + 152], rax
	mov qword ptr [r11 + 160], rbp
	mov qword ptr [r11 + 168], rsi
	mov qword ptr [r11 + 176], rdi
	mov qword ptr [r11 + 184], r8
	mov qword ptr [r11 + 192], r9
	mov qword ptr [r11 + 200], r10
	mov qword ptr [r11 + 216], r12
	mov qword ptr [r11 + 224], r13
	mov qword ptr [r11 + 232], r14
	mov qword ptr [r11 + 240], r15
	mov rax, qword ptr [rsp + 1240]
	mov qword ptr [r11 + 248], rax
	mov dword ptr [r11 + 48], 1048587
	stmxcsr dword ptr [r11 + 52]
	movups xmmword ptr [r11 + 416], xmm0
	movups xmmword ptr [r11 + 432], xmm1
	movups xmmword ptr [r11 + 448], xmm2
	movups xmmword ptr [r11 + 464], xmm3
	movups xmmword ptr [r11 + 480], xmm4
	movups xmmword ptr [r11 + 496], xmm5
	movups xmmword ptr [r11 + 512], xmm6
	movups xmmword ptr [r11 + 528], xmm7
	movups xmmword ptr [r11 + 544], xmm8
	movups xmmword ptr [r11 + 560], xmm9
	movups xmmword ptr [r11 + 576], xmm10
	movups xmmword ptr [r11 + 592], xmm11
	movups xmmword ptr [r11 + 608], xmm12
	movups xmmword ptr [r11 + 624], xmm13
	movups xmmword ptr [r11 + 640], xmm14
	movups xmmword ptr [r11 + 656], xmm15
	mov rcx, rsp
	sub rsp, 32
	call inside_41d71
	add rsp, 1272
	ret
	xor r8d, r8d
	xor r9d, r9d
	jmp RtlUnwind
	xor edx, edx
	mov qword ptr [rcx], rdx
	mov qword ptr [rcx + 8], rbx
	lea rax, [rsp + 8]
	mov qword ptr [rcx + 16], rax
	mov qword ptr [rcx + 24], rbp
	mov qword ptr [rcx + 32], rsi
	mov qword ptr [rcx + 40], rdi
	mov qword ptr [rcx + 48], r12
	mov qword ptr [rcx + 56], r13
	mov qword ptr [rcx + 64], r14
	mov qword ptr [rcx + 72], r15
	mov rax, qword ptr [rsp]
	mov qword ptr [rcx + 80], rax
	stmxcsr dword ptr [rcx + 88]
	fnstcw word ptr [rcx + 92]
	movups xmmword ptr [rcx + 96], xmm6
	movups xmmword ptr [rcx + 112], xmm7
	movups xmmword ptr [rcx + 128], xmm8
	movups xmmword ptr [rcx + 144], xmm9
	movups xmmword ptr [rcx + 160], xmm10
	movups xmmword ptr [rcx + 176], xmm11
	movups xmmword ptr [rcx + 192], xmm12
	movups xmmword ptr [rcx + 208], xmm13
	movups xmmword ptr [rcx + 224], xmm14
	movups xmmword ptr [rcx + 240], xmm15
	xor eax, eax
	ret
	.size __current_exception, . - __current_exception
.endif

// Loads floating point state and pushes saved registers from a context.
.ifndef FROM_C_load_context_registers
	.section .text.load_context_registers,"ax",@progbits
	.globl load_context_registers
	.type load_context_registers,@function
load_context_registers:
	test dword ptr [rdi + 48], 8
	je .L4498c
	cmp dword ptr [rdi + 52], 0
	je .L4498c
	and dword ptr [rdi + 52], 65535
	ldmxcsr dword ptr [rdi + 52]
.L4498c:
	movups xmm0, xmmword ptr [rdi + 416]
	movups xmm1, xmmword ptr [rdi + 432]
	movups xmm2, xmmword ptr [rdi + 448]
	movups xmm3, xmmword ptr [rdi + 464]
	movups xmm4, xmmword ptr [rdi + 480]
	movups xmm5, xmmword ptr [rdi + 496]
	movups xmm6, xmmword ptr [rdi + 512]
	movups xmm7, xmmword ptr [rdi + 528]
	movups xmm8, xmmword ptr [rdi + 544]
	movups xmm9, xmmword ptr [rdi + 560]
	movups xmm10, xmmword ptr [rdi + 576]
	movups xmm11, xmmword ptr [rdi + 592]
	movups xmm12, xmmword ptr [rdi + 608]
	movups xmm13, xmmword ptr [rdi + 624]
	movups xmm14, xmmword ptr [rdi + 640]
	movups xmm15, xmmword ptr [rdi + 656]
	mov rcx, qword ptr [rdi + 152]
	mov rax, qword ptr [rdi + 248]
	mov qword ptr [rcx - 8], rax
	mov rax, qword ptr [rdi + 128]
	mov qword ptr [rcx - 16], rax
	mov rax, qword ptr [rdi + 176]
	mov qword ptr [rcx - 24], rax
	lea rsp, [rcx - 24]
	mov rax, qword ptr [rdi + 120]
	mov rdx, qword ptr [rdi + 136]
	mov rbx, qword ptr [rdi + 144]
	mov rbp, qword ptr [rdi + 160]
	mov rsi, qword ptr [rdi + 168]
	mov r8, qword ptr [rdi + 184]
	mov r9, qword ptr [rdi + 192]
	mov r10, qword ptr [rdi + 200]
	mov r11, qword ptr [rdi + 208]
	mov r12, qword ptr [rdi + 216]
	mov r13, qword ptr [rdi + 224]
	mov r14, qword ptr [rdi + 232]
	mov r15, qword ptr [rdi + 240]
	pop rdi
	pop rcx
	ret
	.size load_context_registers, . - load_context_registers
.endif

// Calls an exception funclet with the function pointer as first argument.
.ifndef FROM_C_call_funclet
	.section .text.call_funclet,"ax",@progbits
	.globl call_funclet
	.type call_funclet,@function
call_funclet:
	push r9
	sub rsp, 32
	mov rax, rdi
	mov r9, r8
	mov r8, rcx
	mov rcx, rsi
	call rax
	.globl inside_44a9f
inside_44a9f:
	add rsp, 40
	ret
	.size call_funclet, . - call_funclet
.endif

// Saves the registers and vector state of the caller into a context record.
.ifndef FROM_C_save_full_cpu_context
	.section .text.save_full_cpu_context,"ax",@progbits
	.globl save_full_cpu_context
	.type save_full_cpu_context,@function
save_full_cpu_context:
	push rbp
	push rbx
	push r12
	push r13
	push r14
	push r15
	push rsi
	mov qword ptr [rdx], rsp
	movups xmm0, xmmword ptr [rdi + 144]
	movups xmm1, xmmword ptr [rdi + 160]
	movups xmm2, xmmword ptr [rdi + 176]
	movups xmm3, xmmword ptr [rdi + 192]
	movups xmm4, xmmword ptr [rdi + 208]
	movups xmm5, xmmword ptr [rdi + 224]
	movups xmm6, xmmword ptr [rdi + 240]
	movups xmm7, xmmword ptr [rdi + 256]
	movups xmm8, xmmword ptr [rdi + 272]
	movups xmm9, xmmword ptr [rdi + 288]
	movups xmm10, xmmword ptr [rdi + 304]
	movups xmm11, xmmword ptr [rdi + 320]
	movups xmm12, xmmword ptr [rdi + 336]
	movups xmm13, xmmword ptr [rdi + 352]
	movups xmm14, xmmword ptr [rdi + 368]
	movups xmm15, xmmword ptr [rdi + 384]
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	mov rdx, qword ptr [rdi + 16]
	mov rbx, qword ptr [rdi + 24]
	mov rbp, qword ptr [rdi + 40]
	mov rsi, qword ptr [rdi + 48]
	mov r8, qword ptr [rdi + 64]
	mov r9, qword ptr [rdi + 72]
	mov r10, qword ptr [rdi + 80]
	mov r11, qword ptr [rdi + 88]
	mov r12, qword ptr [rdi + 96]
	mov r13, qword ptr [rdi + 104]
	mov r14, qword ptr [rdi + 112]
	mov r15, qword ptr [rdi + 120]
	mov rdi, qword ptr [rdi + 56]
	.globl inside_44bc8
inside_44bc8:
	cmp byte ptr ds:[16], 0
	.globl inside_44bd1
inside_44bd1:
	push rax
	mov rax, qword ptr [rsp + 8]
	mov qword ptr [rax + 8], rcx
	mov qword ptr [rax + 16], rdx
	mov qword ptr [rax + 24], rbx
	mov qword ptr [rax + 40], rbp
	mov qword ptr [rax + 48], rsi
	mov qword ptr [rax + 56], rdi
	mov qword ptr [rax + 64], r8
	mov qword ptr [rax + 72], r9
	mov qword ptr [rax + 80], r10
	mov qword ptr [rax + 88], r11
	mov qword ptr [rax + 96], r12
	mov qword ptr [rax + 104], r13
	mov qword ptr [rax + 112], r14
	mov qword ptr [rax + 120], r15
	pop rcx
	mov qword ptr [rax], rcx
	movups xmmword ptr [rax + 144], xmm0
	movups xmmword ptr [rax + 160], xmm1
	movups xmmword ptr [rax + 176], xmm2
	movups xmmword ptr [rax + 192], xmm3
	movups xmmword ptr [rax + 208], xmm4
	movups xmmword ptr [rax + 224], xmm5
	movups xmmword ptr [rax + 240], xmm6
	movups xmmword ptr [rax + 256], xmm7
	movups xmmword ptr [rax + 272], xmm8
	movups xmmword ptr [rax + 288], xmm9
	movups xmmword ptr [rax + 304], xmm10
	movups xmmword ptr [rax + 320], xmm11
	movups xmmword ptr [rax + 336], xmm12
	movups xmmword ptr [rax + 352], xmm13
	movups xmmword ptr [rax + 368], xmm14
	movups xmmword ptr [rax + 384], xmm15
	pop rsi
	pop r15
	pop r14
	pop r13
	pop r12
	pop rbx
	pop rbp
	ret
	.size save_full_cpu_context, . - save_full_cpu_context
.endif

// Small stub that forwards to the C++ frame handler.
.ifndef FROM_C_cpp_frame_handler_stub_a
	.section .text.cpp_frame_handler_stub_a,"ax",@progbits
	.globl cpp_frame_handler_stub_a
	.type cpp_frame_handler_stub_a,@function
cpp_frame_handler_stub_a:
	lea rax, [rip + standin_return_zero]
	jmp inside_434d7
	.size cpp_frame_handler_stub_a, . - cpp_frame_handler_stub_a
.endif

// Second small stub that forwards to the C++ frame handler.
.ifndef FROM_C_cpp_frame_handler_stub_b
	.section .text.cpp_frame_handler_stub_b,"ax",@progbits
	.globl cpp_frame_handler_stub_b
	.type cpp_frame_handler_stub_b,@function
cpp_frame_handler_stub_b:
	lea rax, [rip + release_reference_count]
	jmp inside_434d7
	.globl inside_57358
inside_57358:
	lea rax, [rip + copy_dword_if_destination]
	jmp inside_434d7
	.globl inside_57364
inside_57364:
	lea rax, [rip + copy_16_bytes_if_set]
	jmp inside_434d7
	.globl inside_57370
inside_57370:
	lea rax, [rip + copy_20_bytes_if_set]
	jmp inside_434d7
	.globl inside_5737c
inside_5737c:
	lea rax, [rip + call_original_function_41]
	jmp inside_434d7
	.globl inside_57388
inside_57388:
	lea rax, [rip + call_original_function_45]
	jmp inside_434d7
	.globl inside_57394
inside_57394:
	lea rax, [rip + standin_do_nothing_a]
	jmp inside_434d7
	.size cpp_frame_handler_stub_b, . - cpp_frame_handler_stub_b
.endif

// Returns one of three frame handler stubs by id.
.ifndef FROM_C_get_frame_handler_standin
	.section .text.get_frame_handler_standin,"ax",@progbits
	.globl get_frame_handler_standin
	.type get_frame_handler_standin,@function
get_frame_handler_standin:
	push rbp
	mov rbp, rsp
	cmp edi, 23
	je .L5a651
	cmp edi, 25
	je .L5a648
	cmp edi, 24
	jne .L5a65a
	lea rax, [rip + cpp_frame_handler_stub_d]
	jmp .L5a65c
.L5a648:
	lea rax, [rip + cpp_frame_handler_stub_e]
	jmp .L5a65c
.L5a651:
	lea rax, [rip + cpp_frame_handler_stub_c]
	jmp .L5a65c
.L5a65a:
	xor eax, eax
.L5a65c:
	pop rbp
	ret
	.size get_frame_handler_standin, . - get_frame_handler_standin
.endif

// Stub forwarding to the C++ frame handler.
.ifndef FROM_C_cpp_frame_handler_stub_c
	.section .text.cpp_frame_handler_stub_c,"ax",@progbits
	.globl cpp_frame_handler_stub_c
	.type cpp_frame_handler_stub_c,@function
cpp_frame_handler_stub_c:
	lea rax, [rip + build_script_program_types]
	jmp inside_434d7
	.size cpp_frame_handler_stub_c, . - cpp_frame_handler_stub_c
.endif

// Stub forwarding to the C++ frame handler.
.ifndef FROM_C_cpp_frame_handler_stub_d
	.section .text.cpp_frame_handler_stub_d,"ax",@progbits
	.globl cpp_frame_handler_stub_d
	.type cpp_frame_handler_stub_d,@function
cpp_frame_handler_stub_d:
	lea rax, [rip + start_mod_task_if_output]
	jmp inside_434d7
	.size cpp_frame_handler_stub_d, . - cpp_frame_handler_stub_d
.endif

// Stub forwarding to the C++ frame handler.
.ifndef FROM_C_cpp_frame_handler_stub_e
	.section .text.cpp_frame_handler_stub_e,"ax",@progbits
	.globl cpp_frame_handler_stub_e
	.type cpp_frame_handler_stub_e,@function
cpp_frame_handler_stub_e:
	lea rax, [rip + release_mod_task]
	jmp inside_434d7
	.size cpp_frame_handler_stub_e, . - cpp_frame_handler_stub_e
.endif

// Calls the vectored handlers unless already inside one.
.ifndef FROM_C_run_exception_handlers_once
	.section .text.run_exception_handlers_once,"ax",@progbits
	.globl run_exception_handlers_once
	.type run_exception_handlers_once,@function
run_exception_handlers_once:
	cmp byte ptr [rip + cpp_exceptions_byte_35e874], 0
	.byte 0x74,0x03
	xor eax, eax
	ret
	.size run_exception_handlers_once, . - run_exception_handlers_once
.endif

// Calls the registered handlers until one handles the fault.
.ifndef FROM_C_call_vectored_exception_handlers
	.section .text.call_vectored_exception_handlers,"ax",@progbits
	.globl call_vectored_exception_handlers
	.type call_vectored_exception_handlers,@function
call_vectored_exception_handlers:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 184
	mov byte ptr [rip + cpp_exceptions_byte_35e874], 1
	mov qword ptr [rbp - 24], rdi
	mov qword ptr [rbp - 16], rsi
	mov ebx, dword ptr [rip + cpp_exceptions_int_35e878]
	test ebx, ebx
	jle .L6a918
	lea rdx, [8*rbx]
	lea rsi, [rip + cpp_exceptions_data_35e880]
	lea rdi, [rbp - 160]
	call memcpy_import
	mov edi, 1
	xor ecx, ecx
	lea rsi, [rbp - 24]
.L6a8eb:
	mov rax, qword ptr [rbp + 8*rdi - 168]
	mov rax, qword ptr [rax]
	test rax, rax
	je .L6a906
	mov rcx, rsi
	call rax
	cmp eax, -1
	sete cl
.L6a906:
	mov eax, ecx
	and al, 1
	cmp rdi, rbx
	jae .L6a91a
	inc rdi
	test al, al
	je .L6a8eb
	jmp .L6a91a
.L6a918:
	xor eax, eax
.L6a91a:
	mov byte ptr [rip + cpp_exceptions_byte_35e874], 0
	add rsp, 184
	pop rbx
	pop rbp
	ret
	int3
	lea rax, [rip + inside_6a95c]
	jmp inside_434d7
	lea rax, [rip + remove_vectored_exception_handler]
	jmp inside_434d7
	lea rax, [rip + return_second_argument]
	jmp inside_434d7
	lea rax, [rip + is_argument_not_null]
	jmp inside_434d7
	.globl inside_6a95c
inside_6a95c:
	xor ecx, ecx
	lea rax, [rip + cpp_exceptions_data_35e900]
	xor edx, edx
.L6a967:
	mov r8, qword ptr [rdx + rax]
	or r8, rcx
	jne .L6a974
	lea rcx, [rax + rdx]
.L6a974:
	add rdx, 8
	cmp rdx, 128
	jne .L6a967
	xor eax, eax
	test rsi, rsi
	.byte 0x74,0x50
	test rcx, rcx
	.byte 0x74,0x4b
	.size call_vectored_exception_handlers, . - call_vectored_exception_handlers
.endif

// Inserts a handler first or last in the list.
.ifndef FROM_C_add_vectored_exception_handler
	.section .text.add_vectored_exception_handler,"ax",@progbits
	.globl add_vectored_exception_handler
	.type add_vectored_exception_handler,@function
add_vectored_exception_handler:
	push rbp
	mov rbp, rsp
	mov qword ptr [rcx], rsi
	xor esi, esi
	test edi, edi
	movsxd rax, dword ptr [rip + cpp_exceptions_int_35e878]
	cmove esi, eax
	lea rdx, [rip + cpp_exceptions_data_35e880]
	cmp eax, esi
	pop rbp
	movsxd rsi, esi
	jle .L6a9c9
	mov rdi, rax
.L6a9b4:
	mov r8, qword ptr [rdx + 8*rdi - 8]
	mov qword ptr [rdx + 8*rdi], r8
	lea r8, [rdi - 1]
	mov rdi, r8
	cmp r8, rsi
	jg .L6a9b4
.L6a9c9:
	mov qword ptr [rdx + 8*rsi], rcx
	inc eax
	mov dword ptr [rip + cpp_exceptions_int_35e878], eax
	mov rax, rcx
	.globl inside_6a9d8
inside_6a9d8:
	ret
	.size add_vectored_exception_handler, . - add_vectored_exception_handler
.endif

// Removes a handler from the list.
.ifndef FROM_C_remove_vectored_exception_handler
	.section .text.remove_vectored_exception_handler,"ax",@progbits
	.globl remove_vectored_exception_handler
	.type remove_vectored_exception_handler,@function
remove_vectored_exception_handler:
	push rbp
	mov rbp, rsp
	mov ecx, dword ptr [rip + cpp_exceptions_int_35e878]
	xor eax, eax
	mov edx, 0
	test ecx, ecx
	jle .L6aa0c
	lea rsi, [rip + cpp_exceptions_data_35e880]
	xor edx, edx
.L6a9f7:
	cmp qword ptr [rsi], rdi
	je .L6aa0c
	inc rdx
	add rsi, 8
	cmp rcx, rdx
	jne .L6a9f7
	xor eax, eax
	jmp .L6aa49
.L6aa0c:
	cmp edx, ecx
	je .L6aa49
	mov edi, edx
	lea rsi, [rip + cpp_exceptions_data_35e880]
	mov rax, qword ptr [rsi + 8*rdi]
	mov qword ptr [rax], 0
	dec ecx
	mov dword ptr [rip + cpp_exceptions_int_35e878], ecx
	mov eax, 1
	cmp edx, ecx
	jge .L6aa49
.L6aa35:
	mov rdx, qword ptr [rsi + 8*rdi + 8]
	mov qword ptr [rsi + 8*rdi], rdx
	lea rdx, [rdi + 1]
	mov rdi, rdx
	cmp ecx, edx
	jg .L6aa35
.L6aa49:
	pop rbp
	ret
	.size remove_vectored_exception_handler, . - remove_vectored_exception_handler
.endif

// Calls the terminate handler and stops for an unhandled C++ exception.
.ifndef FROM_C_terminate
	.section .text.terminate,"ax",@progbits
	.globl terminate
	.type terminate,@function
terminate:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rax, qword ptr [rip + cpp_exceptions_long_3c4b48]
	mov qword ptr [rip + cpp_exceptions_long_3c4b48], 0
	test rax, rax
	je .Laa683
	call rax
.Laa683:
	lea rdi, [rip + aACExceptionTha]
	call stop_game_for_mod_failure
	.size terminate, . - terminate
.endif

// Installs the terminate handler and returns the old one.
.ifndef FROM_C_set_terminate
	.section .text.set_terminate,"ax",@progbits
	.globl set_terminate
	.type set_terminate,@function
set_terminate:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + cpp_exceptions_long_3c4b48]
	mov qword ptr [rip + cpp_exceptions_long_3c4b48], rdi
	pop rbp
	ret
	.size set_terminate, . - set_terminate
.endif

// Returns the terminate handler.
.ifndef FROM_C__get_terminate
	.section .text._get_terminate,"ax",@progbits
	.globl _get_terminate
	.type _get_terminate,@function
_get_terminate:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + cpp_exceptions_long_3c4b48]
	pop rbp
	ret
	.size _get_terminate, . - _get_terminate
.endif

// Handles a call of a pure virtual function.
.ifndef FROM_C__purecall
	.section .text._purecall,"ax",@progbits
	.globl _purecall
	.type _purecall,@function
_purecall:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rax, qword ptr [rip + cpp_exceptions_long_3c4b50]
	test rax, rax
	je .Laa6c6
	call rax
.Laa6c6:
	lea rdi, [rip + aAPureVirtualFu]
	call stop_game_for_mod_failure
	.size _purecall, . - _purecall
.endif

// Installs the pure call handler.
.ifndef FROM_C__set_purecall_handler
	.section .text._set_purecall_handler,"ax",@progbits
	.globl _set_purecall_handler
	.type _set_purecall_handler,@function
_set_purecall_handler:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + cpp_exceptions_long_3c4b50]
	mov qword ptr [rip + cpp_exceptions_long_3c4b50], rdi
	pop rbp
	ret
	.size _set_purecall_handler, . - _set_purecall_handler
.endif

// Returns the pure call handler.
.ifndef FROM_C__get_purecall_handler
	.section .text._get_purecall_handler,"ax",@progbits
	.globl _get_purecall_handler
	.type _get_purecall_handler,@function
_get_purecall_handler:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + cpp_exceptions_long_3c4b50]
	pop rbp
	ret
	.size _get_purecall_handler, . - _get_purecall_handler
.endif

// Turns a decorated C++ name into readable text in a work buffer.
.ifndef FROM_C_undecorate_symbol_name
	.section .text.undecorate_symbol_name,"ax",@progbits
	.globl undecorate_symbol_name
	.type undecorate_symbol_name,@function
undecorate_symbol_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	xor r12d, r12d
	test rdi, rdi
	je .Lf22f2
	mov rbx, rsi
	test rsi, rsi
	je .Lf22f2
	mov r15, rdx
	test rdx, rdx
	je .Lf22f2
	mov r13d, ecx
	mov r14, rdi
	mov edi, 49152
	call malloc
	test rax, rax
	je .Lf2288
	mov cl, byte ptr [r14]
	xor esi, esi
	cmp cl, 46
	sete sil
	add rsi, r14
	mov qword ptr [rbp - 328], rsi
	mov qword ptr [rbp - 320], rax
	mov rdx, rax
	add rdx, 49152
	mov qword ptr [rbp - 312], rdx
	mov dword ptr [rbp - 304], r13d
	mov byte ptr [rbp - 300], 0
	xor edx, edx
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 49], rdx
	bt r13d, 16
	jb .Lf228d
	cmp cl, 46
	je .Lf228d
	mov r13, rax
	cmp byte ptr [rsi], 63
	jne .Lf22bb
	inc rsi
	lea r12, [rbp - 328]
	mov qword ptr [r12], rsi
	mov rdi, r12
	call demangle_symbol_name
	mov rcx, rax
	xor eax, eax
	cmp byte ptr [r12 + 28], 0
	cmove rax, rcx
	jmp .Lf22bd
.Lf2288:
	xor r12d, r12d
	jmp .Lf22f2
.Lf228d:
	mov r13, rax
	lea r12, [rbp - 328]
	mov rdi, r12
	mov esi, 1
	call demangle_type
	cmp byte ptr [r12 + 28], 0
	jne .Lf22bb
	mov rcx, rdx
	mov rdx, qword ptr [rbp - 328]
	cmp byte ptr [rdx], 0
	je .Lf2307
.Lf22bb:
	xor eax, eax
.Lf22bd:
	test rax, rax
	cmovne r14, rax
	mov rdi, r14
	call strlen
	lea r12, [r15 - 1]
	cmp rax, r15
	cmovb r12, rax
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r12
	call memcpy_import
	mov byte ptr [rbx + r12], 0
	mov rdi, r13
	call free
.Lf22f2:
	mov rax, r12
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf2307:
	mov dl, byte ptr [rcx]
	test dl, dl
	je .Lf22bd
	cmp dl, 91
	lea rsi, [rip + text_1583d9]
	lea rdx, [rip + data_15b0c2]
	cmove rdx, rsi
	lea rdi, [rbp - 328]
	mov rsi, rax
	call join_three_name_texts
	jmp .Lf22bd
	int3
	.size undecorate_symbol_name, . - undecorate_symbol_name
.endif

// Decodes one type of a decorated name, with a depth limit.
.ifndef FROM_C_demangle_type
	.section .text.demangle_type,"ax",@progbits
	.globl demangle_type
	.type demangle_type,@function
demangle_type:
.Lf2334:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov eax, dword ptr [rdi + 280]
	lea ecx, [rax + 1]
	mov dword ptr [rdi + 280], ecx
	cmp eax, 200
	jl .Lf236a
	mov byte ptr [rbx + 28], 1
	lea r15, [rip + data_15b0c2]
	mov r14, r15
	jmp .Lf275e
.Lf236a:
	mov rax, qword ptr [rbx]
	mov cl, byte ptr [rax]
	test sil, sil
	je .Lf23df
	cmp cl, 63
	jne .Lf23df
	inc rax
	mov qword ptr [rbx], rax
.Lf237f:
	mov rdi, rbx
	call read_qualifier_code
	mov r15d, eax
	mov rdi, rbx
	xor esi, esi
	call .Lf2334
	test r15d, 65280
	lea rcx, [rip + aConst]
	lea rsi, [rip + aConstVolatile]
	cmove rsi, rcx
	lea rdi, [rip + data_15b0c2]
	lea rcx, [rip + aVolatile]
	cmove rcx, rdi
	mov r14, rdx
	test r15b, r15b
	cmovne rcx, rsi
	mov rdi, rbx
	mov rsi, rax
	mov rdx, rcx
.Lf23d2:
	call join_two_name_texts
	mov r15, rax
	jmp .Lf2758
.Lf23df:
	movzx edx, cl
	test edx, edx
	je .Lf274a
	lea rcx, [rax + 1]
	mov qword ptr [rbx], rcx
	add edx, -36
	cmp edx, 59
	ja .Lf274a
	lea r14, [rip + data_15b0c2]
	lea rsi, [rip + jpt_F2412]
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rdx, rsi
	jmp rdx
	lea rsi, [rip + aQ]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf2612
	lea rsi, [rip + cpp_exceptions_text_15d0d8]
	jmp .Lf25c3
	lea rsi, [rip + cpp_exceptions_text_165066]
	jmp .Lf254f
	mov rdi, rbx
	call demangle_name_fragment
	mov rdi, rbx
	mov rsi, rax
	call demangle_qualified_name
	lea rsi, [rip + aStruct]
	jmp .Lf25f7
	lea r15, [rip + aFloat]
	jmp .Lf2758
	mov sil, byte ptr [rcx]
	mov ecx, 8
	lea rdx, [rip + cpp_exceptions_data_1f9280]
.Lf247d:
	cmp sil, byte ptr [rcx + rdx - 8]
	je .Lf2602
	add rcx, 16
	cmp rcx, 280
	jne .Lf247d
	jmp .Lf274a
	mov cl, byte ptr [rcx]
	and cl, -8
	cmp cl, 48
	jne .Lf274a
	add rax, 2
	mov qword ptr [rbx], rax
	mov rdi, rbx
	call demangle_name_fragment
	mov rdi, rbx
	mov rsi, rax
	call demangle_qualified_name
	lea rsi, [rip + aEnum]
	jmp .Lf25f7
	lea r15, [rip + aUnsignedInt]
	jmp .Lf2758
	lea rsi, [rip + cpp_exceptions_text_15d0d6]
	jmp .Lf25c3
	lea r15, [rip + aSignedChar]
	jmp .Lf2758
	mov rdi, rbx
	call demangle_name_fragment
	mov rdi, rbx
	mov rsi, rax
	call demangle_qualified_name
	lea rsi, [rip + aClass]
	jmp .Lf25f7
	lea r15, [rip + aUnsignedLong]
	jmp .Lf2758
	lea rsi, [rip + cpp_exceptions_text_165066]
	lea rdx, [rip + aConstVolatile]
	jmp .Lf25ca
	lea r15, [rip + aChar]
	jmp .Lf2758
	lea r15, [rip + aLong]
	jmp .Lf2758
	lea rsi, [rip + cpp_exceptions_text_15d0d6]
.Lf254f:
	lea rdx, [rip + aVolatile]
	jmp .Lf25ca
	lea r15, [rip + aVoid]
	jmp .Lf2758
	lea r15, [rip + aUnsignedChar]
	jmp .Lf2758
	lea r15, [rip + aShort]
	jmp .Lf2758
	lea r15, [rip + aDouble]
	jmp .Lf2758
	lea r15, [rip + aLongDouble]
	jmp .Lf2758
	lea r15, [rip + aInt]
	jmp .Lf2758
	lea r15, [rip + aUnsignedShort]
	jmp .Lf2758
	lea rsi, [rip + cpp_exceptions_text_165066]
	lea rdx, [rip + aConst]
	jmp .Lf25ca
	lea rsi, [rip + cpp_exceptions_text_165066]
.Lf25c3:
	lea rdx, [rip + data_15b0c2]
.Lf25ca:
	mov rdi, rbx
	call demangle_pointer_type
.Lf25d2:
	mov r15, rax
	mov r14, rdx
	jmp .Lf2758
	mov rdi, rbx
	call demangle_name_fragment
	mov rdi, rbx
	mov rsi, rax
	call demangle_qualified_name
	lea rsi, [rip + aUnion]
.Lf25f7:
	mov rdi, rbx
	mov rdx, rax
	jmp .Lf23d2
.Lf2602:
	add rax, 2
	mov qword ptr [rbx], rax
	mov r15, qword ptr [rcx + rdx]
	jmp .Lf2758
.Lf2612:
	lea rsi, [rip + aR_1]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf2631
	lea rsi, [rip + cpp_exceptions_text_15d0d8]
	jmp .Lf254f
.Lf2631:
	lea rsi, [rip + aT_0]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf2650
	lea r15, [rip + aStdNullptrT]
	jmp .Lf2758
.Lf2650:
	lea rsi, [rip + aBy]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf2670
	mov rdi, rbx
	call demangle_array_type
	jmp .Lf25d2
.Lf2670:
	lea rsi, [rip + aB_1]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf2692
	mov rdi, rbx
	xor esi, esi
	call .Lf2334
	jmp .Lf25d2
.Lf2692:
	lea rsi, [rip + aC_4]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	jne .Lf237f
	lea rsi, [rip + aA6]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf26c9
	mov rdi, rbx
	call demangle_function_type
	jmp .Lf25d2
.Lf26c9:
	lea rsi, [rip + aA8]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf274a
	mov rdi, rbx
	call read_pointer_modifiers
	mov r14, rax
	mov rdi, rbx
	call read_qualifier_code
	test eax, 65280
	lea rcx, [rip + aConst]
	lea rdx, [rip + aConstVolatile]
	cmove rdx, rcx
	lea rcx, [rip + data_15b0c2]
	lea rsi, [rip + aVolatile]
	cmove rsi, rcx
	test al, al
	cmovne rsi, rdx
	mov rdi, rbx
	mov rdx, r14
	call join_two_name_texts
	mov r14, rax
	mov rdi, rbx
	call demangle_function_type
	mov r15, rax
	mov rdi, rbx
	mov rsi, rdx
	mov rdx, r14
	call join_two_name_texts
	mov r14, rax
	jmp .Lf2758
.Lf274a:
	mov byte ptr [rbx + 28], 1
	lea r15, [rip + data_15b0c2]
	mov r14, r15
.Lf2758:
	dec dword ptr [rbx + 280]
.Lf275e:
	mov rax, r15
	mov rdx, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size demangle_type, . - demangle_type
.endif

// Reads the const and volatile code letters.
.ifndef FROM_C_read_qualifier_code
	.section .text.read_qualifier_code,"ax",@progbits
	.globl read_qualifier_code
	.type read_qualifier_code,@function
read_qualifier_code:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rdi]
	mov al, byte ptr [rcx]
	lea edx, [rax - 65]
	cmp dl, 3
	ja .Lf279f
	inc rcx
	mov qword ptr [rdi], rcx
	lea ecx, [rax - 66]
	test cl, -3
	sete cl
	add al, -67
	xor edx, edx
	mov esi, 0
	cmp al, 2
	jb .Lf27c3
	jmp .Lf27d4
.Lf279f:
	lea edx, [rax - 81]
	cmp dl, 4
	jae .Lf27ca
	inc rcx
	mov qword ptr [rdi], rcx
	lea ecx, [rax - 82]
	test cl, -3
	sete cl
	add al, -83
	xor esi, esi
	mov edx, 65536
	cmp al, 1
	ja .Lf27d4
.Lf27c3:
	mov esi, 256
	jmp .Lf27d4
.Lf27ca:
	mov byte ptr [rdi + 28], 1
	xor edx, edx
	xor ecx, ecx
	xor esi, esi
.Lf27d4:
	or edx, esi
	movzx eax, cl
	or eax, edx
	pop rbp
	ret
	int3
	.size read_qualifier_code, . - read_qualifier_code
.endif

// Joins two pieces into the demangler buffer.
.ifndef FROM_C_join_two_name_texts
	.section .text.join_two_name_texts,"ax",@progbits
	.globl join_two_name_texts
	.type join_two_name_texts,@function
join_two_name_texts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rdx
	mov r13, rsi
	mov r14, rdi
	mov rbx, qword ptr [rdi + 8]
	mov rdi, rsi
	call strlen
	mov r12, rax
	mov r15, qword ptr [r14 + 16]
	sub r15, rbx
	inc rax
	cmp r15, rax
	mov qword ptr [rbp - 48], rbx
	jbe .Lf283a
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	call memcpy_import
	add r12, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r12
	mov r15, qword ptr [r14 + 16]
	sub r15, r12
	jmp .Lf2842
.Lf283a:
	mov byte ptr [r14 + 28], 1
	mov r12, rbx
.Lf2842:
	mov rbx, qword ptr [rbp - 56]
	mov rdi, rbx
	call strlen
	mov r13, rax
	inc rax
	cmp r15, rax
	jbe .Lf2889
	mov rdi, r12
	mov rsi, rbx
	mov rdx, r13
	call memcpy_import
	add r13, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r13
	cmp byte ptr [r14 + 28], 0
	jne .Lf288e
	lea rax, [r13 + 1]
	mov qword ptr [r14 + 8], rax
	mov byte ptr [r13], 0
	mov rax, qword ptr [rbp - 48]
	jmp .Lf2895
.Lf2889:
	mov byte ptr [r14 + 28], 1
.Lf288e:
	lea rax, [rip + data_15b0c2]
.Lf2895:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size join_two_name_texts, . - join_two_name_texts
.endif

// Decodes a pointer or reference type, including function pointers.
.ifndef FROM_C_demangle_pointer_type
	.section .text.demangle_pointer_type,"ax",@progbits
	.globl demangle_pointer_type
	.type demangle_pointer_type,@function
demangle_pointer_type:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, rdx
	mov r14, rsi
	mov rbx, rdi
	mov rax, qword ptr [rdi]
	movzx ecx, byte ptr [rax]
	cmp ecx, 56
	je .Lf28d2
	cmp ecx, 54
	jne .Lf29a7
.Lf28d2:
	lea rcx, [rax + 1]
	mov qword ptr [rbx], rcx
	cmp byte ptr [rax], 56
	jne .Lf2959
	mov rdi, rbx
	call demangle_name_fragment
	mov rdi, rbx
	mov rsi, rax
	call demangle_qualified_name
	lea rdx, [rip + cpp_exceptions_text_1589c0]
	mov rdi, rbx
	mov rsi, rax
	call join_two_name_texts
	mov r12, rax
	mov rdi, rbx
	call read_pointer_modifiers
	mov r13, rax
	mov rdi, rbx
	call read_qualifier_code
	test eax, 65280
	lea rcx, [rip + aConst]
	lea rdx, [rip + aConstVolatile]
	cmove rdx, rcx
	lea rcx, [rip + data_15b0c2]
	lea rsi, [rip + aVolatile]
	cmove rsi, rcx
	test al, al
	cmovne rsi, rdx
	mov rdi, rbx
	mov rdx, r13
	call join_two_name_texts
	mov qword ptr [rbp - 72], rax
	jmp .Lf2964
.Lf2959:
	lea r12, [rip + data_15b0c2]
	mov qword ptr [rbp - 72], r12
.Lf2964:
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r14
	mov rcx, r15
	call join_three_name_texts
	mov qword ptr [rbp - 64], rax
	mov rdi, rbx
	call read_calling_convention
	mov r15, rax
	mov rax, qword ptr [rbx]
	movzx ecx, byte ptr [rax]
	cmp ecx, 63
	je .Lf29e9
	cmp ecx, 64
	jne .Lf2a07
	inc rax
	mov qword ptr [rbx], rax
	lea r14, [rip + data_15b0c2]
	mov qword ptr [rbp - 56], r14
	jmp .Lf2a1b
.Lf29a7:
	mov rdi, rbx
	call read_pointer_modifiers
	mov qword ptr [rbp - 72], rax
	mov rdi, rbx
	call read_qualifier_code
	mov ecx, eax
	and ecx, 16777215
	mov word ptr [rbp - 44], ax
	shr eax, 16
	mov byte ptr [rbp - 42], al
	cmp ecx, 65536
	mov qword ptr [rbp - 64], r14
	jae .Lf2ae6
	lea rax, [rip + data_15b0c2]
	jmp .Lf2b0b
.Lf29e9:
	inc rax
	mov qword ptr [rbx], rax
	mov rdi, rbx
	call read_qualifier_code
	mov word ptr [rbx + 284], ax
	shr eax, 16
	mov byte ptr [rbx + 286], al
.Lf2a07:
	mov rdi, rbx
	mov esi, 1
	call demangle_type
	mov r14, rax
	mov qword ptr [rbp - 56], rdx
.Lf2a1b:
	mov rdi, rbx
	call read_parameter_list
	mov r12, rax
	lea rsi, [rip + aE_1]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf2a42
	lea r13, [rip + aNoexcept]
	jmp .Lf2a5d
.Lf2a42:
	mov rax, qword ptr [rbx]
	cmp byte ptr [rax], 90
	jne .Lf2a52
	inc rax
	mov qword ptr [rbx], rax
	jmp .Lf2a56
.Lf2a52:
	mov byte ptr [rbx + 28], 1
.Lf2a56:
	lea r13, [rip + data_15b0c2]
.Lf2a5d:
	mov rdi, rbx
	mov rsi, r14
	call add_space_after_type
	lea r8, [rip + data_15b0c2]
	cmp byte ptr [r15], 0
	je .Lf2a9d
	mov r9, qword ptr [rbp - 64]
	movzx ecx, byte ptr [r9]
	test ecx, ecx
	je .Lf2aa1
	cmp ecx, 42
	je .Lf2aa1
	cmp cl, 38
	lea rcx, [rip + data_15b0c2]
	lea r8, [rip + text_1583d9]
	cmove r8, rcx
	jmp .Lf2aa1
.Lf2a9d:
	mov r9, qword ptr [rbp - 64]
.Lf2aa1:
	lea rdx, [rip + cpp_exceptions_text_160d1f]
	mov rdi, rbx
	mov rsi, rax
	mov rcx, r15
	call join_five_name_texts
	mov r14, rax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rsp], rax
	lea rsi, [rip + cpp_exceptions_text_161e2f]
	lea rcx, [rip + text_15dc7c]
	mov rdi, rbx
	mov rdx, r12
	mov r8, qword ptr [rbp - 72]
	mov r9, r13
	call join_five_spaced_texts
	jmp .Lf2b8f
.Lf2ae6:
	mov rdi, rbx
	call demangle_name_fragment
	mov rdi, rbx
	mov rsi, rax
	call demangle_qualified_name
	lea rdx, [rip + cpp_exceptions_text_1589c0]
	mov rdi, rbx
	mov rsi, rax
	call join_two_name_texts
.Lf2b0b:
	mov qword ptr [rbp - 56], rax
	mov rax, qword ptr [rbx]
	mov r14b, byte ptr [rax]
	mov rdi, rbx
	xor esi, esi
	call demangle_type
	mov r12, rax
	mov r13, rdx
	lea rdx, [rbp - 44]
	mov rdi, rbx
	mov rsi, rax
	call add_const_volatile_words
	cmp r14b, 89
	je .Lf2b4d
	mov cl, byte ptr [r13]
	cmp cl, 91
	je .Lf2b4d
	test r12, r12
	je .Lf2ba7
	cmp cl, 40
	jne .Lf2ba7
.Lf2b4d:
	mov rdi, rbx
	mov rsi, rax
	call add_space_after_type
	mov qword ptr [rsp], r15
	lea rdx, [rip + cpp_exceptions_text_160d1f]
	mov rdi, rbx
	mov rsi, rax
	mov rcx, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 72]
	call join_five_spaced_texts
	mov r14, rax
	lea rsi, [rip + text_15dc7c]
	mov rdi, rbx
	mov rdx, r13
	call join_two_name_texts
.Lf2b8f:
	mov r13, rax
.Lf2b92:
	mov rax, r14
	mov rdx, r13
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf2ba7:
	mov rdi, rbx
	mov rsi, rax
	call add_space_after_type
	mov rdi, rbx
	mov rsi, rax
	mov rdx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 72]
	mov r9, r15
	call join_five_name_texts
	mov r14, rax
	jmp .Lf2b92
	int3
	.size demangle_pointer_type, . - demangle_pointer_type
.endif

// Decodes array dimensions and the element type.
.ifndef FROM_C_demangle_array_type
	.section .text.demangle_array_type,"ax",@progbits
	.globl demangle_array_type
	.type demangle_array_type,@function
demangle_array_type:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	xor esi, esi
	call read_encoded_number
	lea r14, [rip + data_15b0c2]
	mov qword ptr [rbp - 48], r14
	test rax, rax
	je .Lf2c4f
	cmp byte ptr [rbx + 28], 0
	lea r14, [rip + data_15b0c2]
	jne .Lf2c4f
	mov r12, rax
	lea r14, [rip + data_15b0c2]
	mov r13d, 1
	lea r15, [rip + text_162ac5]
.Lf2c1e:
	mov rdi, rbx
	call read_number_as_text
	mov rdi, rbx
	mov rsi, r14
	lea rdx, [rip + text_15d2fa]
	mov rcx, rax
	mov r8, r15
	call join_four_name_texts
	mov r14, rax
	cmp r13, r12
	jae .Lf2c4f
	inc r13
	cmp byte ptr [rbx + 28], 0
	je .Lf2c1e
.Lf2c4f:
	lea rsi, [rip + aC_6]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf2c9d
	mov rdi, rbx
	call read_qualifier_code
	test eax, 65280
	lea rcx, [rip + aConst]
	lea rdx, [rip + aConstVolatile]
	cmove rdx, rcx
	lea rcx, [rip + data_15b0c2]
	lea rsi, [rip + aVolatile]
	cmove rsi, rcx
	test al, al
	cmovne rsi, rdx
	mov qword ptr [rbp - 48], rsi
.Lf2c9d:
	mov rdi, rbx
	xor esi, esi
	call demangle_type
	mov r15, rdx
	mov rdi, rbx
	mov rsi, rax
	mov rdx, qword ptr [rbp - 48]
	call join_two_name_texts
	mov r12, rax
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	call join_two_name_texts
	mov rdx, rax
	mov rax, r12
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size demangle_array_type, . - demangle_array_type
.endif

// Skips a given prefix of the decorated name if present.
.ifndef FROM_C_consume_expected_prefix
	.section .text.consume_expected_prefix,"ax",@progbits
	.globl consume_expected_prefix
	.type consume_expected_prefix,@function
consume_expected_prefix:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12, rsi
	mov rbx, rdi
	mov rdi, rsi
	call strlen
	mov r14, rax
	mov r15, qword ptr [rbx]
	mov rdi, r15
	mov rsi, r12
	mov rdx, rax
	call strncmp
	test eax, eax
	jne .Lf2d17
	add r15, r14
	mov qword ptr [rbx], r15
.Lf2d17:
	test eax, eax
	sete al
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size consume_expected_prefix, . - consume_expected_prefix
.endif

// Decodes a function type with calling convention and parameters.
.ifndef FROM_C_demangle_function_type
	.section .text.demangle_function_type,"ax",@progbits
	.globl demangle_function_type
	.type demangle_function_type,@function
demangle_function_type:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	call read_calling_convention
	mov r14, rax
	mov rax, qword ptr [rbx]
	movzx ecx, byte ptr [rax]
	cmp ecx, 63
	mov qword ptr [rbp - 48], r14
	je .Lf2d65
	cmp ecx, 64
	jne .Lf2d73
	inc rax
	mov qword ptr [rbx], rax
	lea r12, [rip + data_15b0c2]
	mov r15, r12
	jmp .Lf2d86
.Lf2d65:
	inc rax
	mov qword ptr [rbx], rax
	mov rdi, rbx
	call read_qualifier_code
.Lf2d73:
	mov rdi, rbx
	mov esi, 1
	call demangle_type
	mov r12, rax
	mov r15, rdx
.Lf2d86:
	mov rdi, rbx
	call read_parameter_list
	mov r13, rax
	lea rsi, [rip + aE_1]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf2dad
	lea r14, [rip + aNoexcept]
	jmp .Lf2dc8
.Lf2dad:
	mov rax, qword ptr [rbx]
	cmp byte ptr [rax], 90
	jne .Lf2dbd
	inc rax
	mov qword ptr [rbx], rax
	jmp .Lf2dc1
.Lf2dbd:
	mov byte ptr [rbx + 28], 1
.Lf2dc1:
	lea r14, [rip + data_15b0c2]
.Lf2dc8:
	mov rdi, rbx
	mov rsi, r12
	call add_space_after_type
	mov rdi, rbx
	mov rsi, rax
	mov rdx, qword ptr [rbp - 48]
	call join_two_name_texts
	mov r12, rax
	lea rsi, [rip + cpp_exceptions_text_160d1f]
	lea rcx, [rip + text_15dc7c]
	mov rdi, rbx
	mov rdx, r13
	mov r8, r14
	mov r9, r15
	call join_five_name_texts
	mov rdx, rax
	mov rax, r12
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size demangle_function_type, . - demangle_function_type
.endif

// Reads __ptr64, __restrict and __unaligned markers.
.ifndef FROM_C_read_pointer_modifiers
	.section .text.read_pointer_modifiers,"ax",@progbits
	.globl read_pointer_modifiers
	.type read_pointer_modifiers,@function
read_pointer_modifiers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	lea rax, [rip + data_15b0c2]
	lea r14, [rip + aPtr64]
	lea r15, [rip + aRestrict]
	lea r12, [rip + aUnaligned]
.Lf2e44:
	mov edx, dword ptr [rbx + 24]
	mov rcx, qword ptr [rbx]
.Lf2e4a:
	movzx esi, byte ptr [rcx]
	cmp esi, 69
	je .Lf2e64
	cmp esi, 73
	jne .Lf2e7f
	inc rcx
	mov qword ptr [rbx], rcx
	test dl, 2
	jne .Lf2e4a
	jmp .Lf2e9a
.Lf2e64:
	inc rcx
	mov qword ptr [rbx], rcx
	test dl, 2
	jne .Lf2e4a
	mov rdi, rbx
	mov rsi, rax
	mov rdx, r14
	call join_two_name_texts
	jmp .Lf2e44
.Lf2e7f:
	cmp esi, 70
	jne .Lf2eaa
	inc rcx
	mov qword ptr [rbx], rcx
	mov rdi, rbx
	mov rsi, r12
	mov rdx, rax
	call join_two_name_texts
	jmp .Lf2e44
.Lf2e9a:
	mov rdi, rbx
	mov rsi, rax
	mov rdx, r15
	call join_two_name_texts
	jmp .Lf2e44
.Lf2eaa:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size read_pointer_modifiers, . - read_pointer_modifiers
.endif

// Reads scope parts up to the end mark and joins them.
.ifndef FROM_C_demangle_qualified_name
	.section .text.demangle_qualified_name,"ax",@progbits
	.globl demangle_qualified_name
	.type demangle_qualified_name,@function
demangle_qualified_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	mov eax, dword ptr [rdi + 280]
	lea ecx, [rax + 1]
	mov dword ptr [rdi + 280], ecx
	cmp eax, 199
	jle .Lf2ee5
	mov byte ptr [r14 + 28], 1
	lea rbx, [rip + data_15b0c2]
	jmp .Lf2ef6
.Lf2ee5:
	mov rbx, rsi
	cmp byte ptr [r14 + 28], 0
	je .Lf2f04
.Lf2eef:
	dec dword ptr [r14 + 280]
.Lf2ef6:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lf2f04:
	lea r15, [rip + cpp_exceptions_text_1589c0]
.Lf2f0b:
	mov rax, qword ptr [r14]
	movzx ecx, byte ptr [rax]
	test ecx, ecx
	je .Lf2f47
	cmp ecx, 64
	je .Lf2f3f
	mov rdi, r14
	call demangle_name_fragment
	mov rdi, r14
	mov rsi, rax
	mov rdx, r15
	mov rcx, rbx
	call join_three_name_texts
	mov rbx, rax
	cmp byte ptr [r14 + 28], 0
	je .Lf2f0b
	jmp .Lf2eef
.Lf2f3f:
	inc rax
	mov qword ptr [r14], rax
	jmp .Lf2eef
.Lf2f47:
	mov byte ptr [r14 + 28], 1
	lea rbx, [rip + data_15b0c2]
	jmp .Lf2eef
	int3
	.size demangle_qualified_name, . - demangle_qualified_name
.endif

// Reads one name part, back reference, namespace or template.
.ifndef FROM_C_demangle_name_fragment
	.section .text.demangle_name_fragment,"ax",@progbits
	.globl demangle_name_fragment
	.type demangle_name_fragment,@function
demangle_name_fragment:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rax, qword ptr [rdi]
	mov cl, byte ptr [rax]
	add cl, -48
	cmp cl, 9
	ja .Lf2f8e
	lea rcx, [rax + 1]
	mov qword ptr [rbx], rcx
	movsx eax, byte ptr [rax]
	lea ecx, [rax - 48]
	cmp ecx, dword ptr [rbx + 272]
	jge .Lf2fdd
	cdqe
	mov r14, qword ptr [rbx + 8*rax - 352]
	jmp .Lf2fe8
.Lf2f8e:
	lea rsi, [rip + cpp_exceptions_text_1699f3]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf2fb2
	mov rdi, rbx
	mov esi, 1
	pop rbx
	pop r14
	pop rbp
	jmp demangle_template_name
.Lf2fb2:
	lea rsi, [rip + aA]
	mov rdi, rbx
	call consume_expected_prefix
	mov rcx, qword ptr [rbx]
	test al, al
	je .Lf2ff0
.Lf2fc8:
	inc rcx
	movzx eax, byte ptr [rcx - 1]
	test eax, eax
	je .Lf2fdd
	cmp eax, 64
	je .Lf300c
	mov qword ptr [rbx], rcx
	jmp .Lf2fc8
.Lf2fdd:
	mov byte ptr [rbx + 28], 1
	lea r14, [rip + data_15b0c2]
.Lf2fe8:
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	ret
.Lf2ff0:
	cmp byte ptr [rcx], 63
	jne .Lf3023
	cmp byte ptr [rcx + 1], 63
	jne .Lf3034
	add rcx, 2
	mov qword ptr [rbx], rcx
	mov rdi, rbx
	call demangle_symbol_name
	jmp .Lf3042
.Lf300c:
	mov qword ptr [rbx], rcx
	lea r14, [rip + aAnonymousNames]
	mov rdi, rbx
	mov rsi, r14
	call remember_name_for_reference
	jmp .Lf2fe8
.Lf3023:
	mov rdi, rbx
	mov esi, 1
	pop rbx
	pop r14
	pop rbp
	jmp read_literal_name
.Lf3034:
	inc rcx
	mov qword ptr [rbx], rcx
	mov rdi, rbx
	call read_number_as_text
.Lf3042:
	lea rsi, [rip + cpp_exceptions_text_15cf31]
	lea rcx, [rip + cpp_exceptions_text_15b9c2]
	mov rdi, rbx
	mov rdx, rax
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x01,0x00,0x00,0x00
	int3
	.size demangle_name_fragment, . - demangle_name_fragment
.endif

// Joins three pieces into the demangler buffer.
.ifndef FROM_C_join_three_name_texts
	.section .text.join_three_name_texts,"ax",@progbits
	.globl join_three_name_texts
	.type join_three_name_texts,@function
join_three_name_texts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rcx
	mov r13, rdx
	mov r12, rsi
	mov r14, rdi
	mov rbx, qword ptr [rdi + 8]
	mov rdi, rsi
	call strlen
	mov rdi, rbx
	mov rbx, rax
	mov r15, qword ptr [r14 + 16]
	sub r15, rdi
	inc rax
	cmp r15, rax
	mov qword ptr [rbp - 48], rdi
	jbe .Lf30bf
	mov rsi, r12
	mov rdx, rbx
	call memcpy_import
	add rbx, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], rbx
	mov r15, qword ptr [r14 + 16]
	sub r15, rbx
	jmp .Lf30c7
.Lf30bf:
	mov byte ptr [r14 + 28], 1
	mov rbx, rdi
.Lf30c7:
	mov rdi, r13
	call strlen
	mov r12, rax
	inc rax
	cmp r15, rax
	jbe .Lf30fc
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	call memcpy_import
	add r12, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r12
	mov r15, qword ptr [r14 + 16]
	sub r15, r12
	mov rbx, r12
	jmp .Lf3101
.Lf30fc:
	mov byte ptr [r14 + 28], 1
.Lf3101:
	mov r12, qword ptr [rbp - 56]
	mov rdi, r12
	call strlen
	mov r13, rax
	inc rax
	cmp r15, rax
	jbe .Lf3148
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r13
	call memcpy_import
	add r13, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r13
	cmp byte ptr [r14 + 28], 0
	jne .Lf314d
	lea rax, [r13 + 1]
	mov qword ptr [r14 + 8], rax
	mov byte ptr [r13], 0
	mov rax, qword ptr [rbp - 48]
	jmp .Lf3154
.Lf3148:
	mov byte ptr [r14 + 28], 1
.Lf314d:
	lea rax, [rip + data_15b0c2]
.Lf3154:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size join_three_name_texts, . - join_three_name_texts
.endif

// Decodes a template name with its arguments.
.ifndef FROM_C_demangle_template_name
	.section .text.demangle_template_name,"ax",@progbits
	.globl demangle_template_name
	.type demangle_template_name,@function
demangle_template_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov r13d, esi
	mov rbx, rdi
	movsd xmm0, qword ptr [rdi + 272]
	movaps xmmword ptr [rbp - 96], xmm0
	lea r12, [rdi + 32]
	lea rdi, [rbp - 176]
	mov ecx, 10
	mov rsi, r12
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	lea r15, [rbx + 112]
	lea rdi, [rbp - 336]
	mov edx, 160
	mov rsi, r15
	call memcpy_import
	mov qword ptr [rbx + 272], 0
	mov rax, qword ptr [rbx]
	cmp byte ptr [rax], 63
	jne .Lf31dd
	inc rax
	mov qword ptr [rbx], rax
	mov rdi, rbx
	xor esi, esi
	call read_operator_name
	jmp .Lf31ea
.Lf31dd:
	mov rdi, rbx
	mov esi, 1
	call read_literal_name
.Lf31ea:
	mov qword ptr [rbp - 72], rax
	cmp byte ptr [rbx + 28], 0
	je .Lf3212
	lea r14, [rip + data_15b0c2]
.Lf31fb:
	mov rax, qword ptr [rbx]
	cmp byte ptr [rax], 64
	jne .Lf353f
	inc rax
	mov qword ptr [rbx], rax
	jmp .Lf354a
.Lf3212:
	lea r14, [rip + data_15b0c2]
.Lf3219:
	mov rax, qword ptr [rbx]
	movzx eax, byte ptr [rax]
	cmp eax, 64
	je .Lf31fb
	test eax, eax
	je .Lf353f
	mov rdi, rbx
	lea rsi, [rip + aS_6]
	call consume_expected_prefix
	test al, al
	jne .Lf331d
	mov rdi, rbx
	lea rsi, [rip + aV_1]
	call consume_expected_prefix
	test al, al
	jne .Lf331d
	mov rdi, rbx
	lea rsi, [rip + aV]
	call consume_expected_prefix
	test al, al
	jne .Lf331d
	mov rdi, rbx
	lea rsi, [rip + aZ]
	call consume_expected_prefix
	test al, al
	jne .Lf331d
	mov rdi, rbx
	lea rsi, [rip + a0_0]
	call consume_expected_prefix
	mov rdi, rbx
	test al, al
	je .Lf32a5
	call read_number_as_text
	jmp .Lf32ff
.Lf32a5:
	lea rsi, [rip + a1]
	call consume_expected_prefix
	test al, al
	jne .Lf32c8
	mov rdi, rbx
	lea rsi, [rip + aE_3]
	call consume_expected_prefix
	test al, al
	je .Lf332c
.Lf32c8:
	mov rax, qword ptr [rbx]
	cmp byte ptr [rax - 2], 49
	mov dword ptr [rbp - 44], r13d
	lea r13, [rip + data_15b0c2]
	lea rax, [rip + cpp_exceptions_text_15d0d6]
	cmove r13, rax
	mov rdi, rbx
	call demangle_symbol_name
	mov rdi, rbx
	mov rsi, r13
	mov r13d, dword ptr [rbp - 44]
	mov rdx, rax
	call join_two_name_texts
.Lf32ff:
	cmp byte ptr [r14], 0
	je .Lf331a
	mov rdi, rbx
	mov rsi, r14
	lea rdx, [rip + text_15d5d4]
	mov rcx, rax
	call join_three_name_texts
.Lf331a:
	mov r14, rax
.Lf331d:
	cmp byte ptr [rbx + 28], 0
	je .Lf3219
	jmp .Lf31fb
.Lf332c:
	mov rdi, rbx
	lea rsi, [rip + a1_1]
	call consume_expected_prefix
	mov ecx, eax
	lea rax, [rip + aNullptr]
	test cl, cl
	jne .Lf32ff
	mov rdi, rbx
	lea rsi, [rip + aD]
	call consume_expected_prefix
	mov rdi, rbx
	test al, al
	je .Lf336f
	call read_number_as_text
	mov rdi, rbx
	lea rsi, [rip + aTemplateParame]
	jmp .Lf3391
.Lf336f:
	lea rsi, [rip + aQ]
	call consume_expected_prefix
	mov rdi, rbx
	test al, al
	je .Lf33a5
	call read_number_as_text
	mov rdi, rbx
	lea rsi, [rip + aNonTypeTemplat]
.Lf3391:
	mov rdx, rax
	lea rcx, [rip + cpp_exceptions_text_15b9c2]
	call join_three_name_texts
	jmp .Lf32ff
.Lf33a5:
	lea rsi, [rip + aM]
	call consume_expected_prefix
	mov rdi, rbx
	test al, al
	je .Lf33c4
	xor esi, esi
	call demangle_type
	jmp .Lf331d
.Lf33c4:
	lea rsi, [rip + aY]
	call consume_expected_prefix
	test al, al
	je .Lf33ec
	mov rdi, rbx
	call demangle_name_fragment
	mov rdi, rbx
	mov rsi, rax
	call demangle_qualified_name
	jmp .Lf32ff
.Lf33ec:
	mov dword ptr [rbp - 44], r13d
	mov rax, qword ptr [rbx]
	cmp byte ptr [rax], 36
	jne .Lf3505
	movsx r13d, byte ptr [rax + 1]
	mov qword ptr [rbp - 64], rax
	mov edx, 6
	lea rdi, [rip + aFghij]
	mov esi, r13d
	call snprintf
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rbp - 56], r13d
	test r13d, r13d
	je .Lf3505
	test rax, rax
	je .Lf3505
	lea rax, [rdx + 2]
	mov qword ptr [rbx], rax
	lea rcx, [rip + data_15b0c2]
	cmp byte ptr [rbp - 56], 72
	jl .Lf3465
	cmp byte ptr [rax], 63
	lea rcx, [rip + data_15b0c2]
	jne .Lf3465
	add rdx, 3
	mov qword ptr [rbx], rdx
	mov rdi, rbx
	call demangle_symbol_name
	mov rcx, rax
.Lf3465:
	mov rdi, rbx
	lea rsi, [rip + cpp_exceptions_text_16a4bb]
	mov qword ptr [rbp - 80], rcx
	mov rdx, rcx
	call join_two_name_texts
	mov rsi, rax
	mov ecx, dword ptr [rbp - 56]
	mov r13d, ecx
	add r13d, -71
	cmp cl, 71
	mov eax, 3
	cmove r13d, eax
	cmp cl, 70
	mov eax, 2
	cmove r13d, eax
	test r13d, r13d
	jle .Lf34f4
	inc r13d
.Lf34a8:
	mov rax, qword ptr [rbp - 80]
	cmp byte ptr [rax], 0
	jne .Lf34be
	cmp byte ptr [rsi + 1], 0
	lea rax, [rip + data_15b0c2]
	je .Lf34c5
.Lf34be:
	lea rax, [rip + text_15d5d4]
.Lf34c5:
	mov qword ptr [rbp - 56], rax
	mov rdi, rbx
	mov qword ptr [rbp - 64], rsi
	call read_number_as_text
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rax
	call join_three_name_texts
	mov rsi, rax
	dec r13d
	cmp r13d, 1
	jg .Lf34a8
.Lf34f4:
	mov rdi, rbx
	lea rdx, [rip + text_157929]
	call join_two_name_texts
	jmp .Lf3536
.Lf3505:
	mov rdi, rbx
	call read_template_type_argument
	mov rcx, rdx
	mov dl, byte ptr [rdx]
	test dl, dl
	je .Lf3536
	cmp dl, 91
	lea rdx, [rip + data_15b0c2]
	lea rsi, [rip + text_1583d9]
	cmove rdx, rsi
	mov rdi, rbx
	mov rsi, rax
	call join_three_name_texts
.Lf3536:
	mov r13d, dword ptr [rbp - 44]
	jmp .Lf32ff
.Lf353f:
	mov byte ptr [rbx + 28], 1
	lea r14, [rip + data_15b0c2]
.Lf354a:
	lea rsi, [rbp - 176]
	mov ecx, 10
	mov rdi, r12
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	lea rsi, [rbp - 336]
	mov edx, 160
	mov rdi, r15
	call memcpy_import
	movaps xmm0, xmmword ptr [rbp - 96]
	movlps qword ptr [rbx + 272], xmm0
	mov rdi, r14
	call strlen
	test rax, rax
	je .Lf35a2
	cmp byte ptr [r14 + rax - 1], 62
	lea rax, [rip + cpp_exceptions_text_16a496]
	lea r8, [rip + cpp_exceptions_text_15bbce]
	cmove r8, rax
	jmp .Lf35a9
.Lf35a2:
	lea r8, [rip + cpp_exceptions_text_15bbce]
.Lf35a9:
	lea rdx, [rip + cpp_exceptions_text_15ebb2]
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 72]
	mov rcx, r14
	call join_four_name_texts
	mov r14, rax
	test r13b, r13b
	je .Lf35d2
	mov rdi, rbx
	mov rsi, r14
	call remember_name_for_reference
.Lf35d2:
	mov rax, r14
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size demangle_template_name, . - demangle_template_name
.endif

// Stores a name in the back reference list once.
.ifndef FROM_C_remember_name_for_reference
	.section .text.remember_name_for_reference,"ax",@progbits
	.globl remember_name_for_reference
	.type remember_name_for_reference,@function
remember_name_for_reference:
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
	movsxd r15, dword ptr [rdi + 272]
	test r15, r15
	jle .Lf362d
	mov r12d, r15d
	xor r13d, r13d
.Lf360e:
	mov rdi, qword ptr [r14 + 8*r13 + 32]
	mov rsi, rbx
	call strcmp
	test eax, eax
	je .Lf363d
	inc r13
	cmp r12, r13
	jne .Lf360e
	cmp r12d, 9
	jg .Lf363d
.Lf362d:
	lea eax, [r15 + 1]
	mov dword ptr [r14 + 272], eax
	mov qword ptr [r14 + 8*r15 + 32], rbx
.Lf363d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size remember_name_for_reference, . - remember_name_for_reference
.endif

// Decodes a whole symbol, including special compiler names.
.ifndef FROM_C_demangle_symbol_name
	.section .text.demangle_symbol_name,"ax",@progbits
	.globl demangle_symbol_name
	.type demangle_symbol_name,@function
demangle_symbol_name:
.Lf364c:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov rbx, rdi
	mov eax, dword ptr [rdi + 280]
	lea ecx, [rax + 1]
	mov dword ptr [rdi + 280], ecx
	cmp eax, 200
	jl .Lf3684
	mov byte ptr [rbx + 28], 1
	lea rax, [rip + data_15b0c2]
	jmp .Lf3976
.Lf3684:
	mov dword ptr [rbp - 36], 0
	lea rsi, [rip + aC_2]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf36c5
	mov rcx, qword ptr [rbx]
	lea rax, [rip + aString]
	cmp byte ptr [rcx], 0
	je .Lf3970
	inc rcx
.Lf36b4:
	mov qword ptr [rbx], rcx
	cmp byte ptr [rcx], 0
	lea rcx, [rcx + 1]
	jne .Lf36b4
	jmp .Lf3970
.Lf36c5:
	lea rsi, [rip + aR_0]
	mov rdi, rbx
	call consume_expected_prefix
	mov r14d, eax
	test al, al
	je .Lf3750
	mov rax, qword ptr [rbx]
	movzx ecx, byte ptr [rax]
	add ecx, -48
	cmp ecx, 4
	ja .Lf38a7
	lea rdx, [rip + jpt_F36FB]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	inc rax
	mov qword ptr [rbx], rax
	mov rdi, rbx
	mov esi, 1
	call demangle_type
	mov rcx, rdx
	mov dl, byte ptr [rdx]
	test dl, dl
	je .Lf3739
	cmp dl, 91
	lea rsi, [rip + text_1583d9]
	lea rdx, [rip + data_15b0c2]
	cmove rdx, rsi
	mov rdi, rbx
	mov rsi, rax
	call join_three_name_texts
.Lf3739:
	lea rdx, [rip + aRttiTypeDescri]
	mov rdi, rbx
	mov rsi, rax
	call join_two_name_texts
	jmp .Lf38ee
.Lf3750:
	lea rsi, [rip + aE_0]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	jne .Lf377a
	lea rsi, [rip + cpp_exceptions_text_1645cd]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf37ff
.Lf377a:
	mov rax, qword ptr [rbx]
	mov r14b, byte ptr [rax - 1]
	cmp byte ptr [rax], 63
	jne .Lf3796
	inc rax
	mov qword ptr [rbx], rax
	mov rdi, rbx
	call .Lf364c
	jmp .Lf37a9
.Lf3796:
	mov rdi, rbx
	call demangle_name_fragment
	mov rdi, rbx
	mov rsi, rax
	call demangle_qualified_name
.Lf37a9:
	mov rcx, qword ptr [rbx]
	cmp byte ptr [rcx], 64
	jne .Lf37c3
	xor edx, edx
	cmp byte ptr [rcx + 1], 64
	sete dl
	add rcx, rdx
	inc rcx
	mov qword ptr [rbx], rcx
.Lf37c3:
	cmp r14b, 69
	lea rcx, [rip + aDynamicInitial]
	lea rsi, [rip + aDynamicAtexitD]
	cmove rsi, rcx
	lea rcx, [rip + cpp_exceptions_text_1663f5]
	mov rdi, rbx
	mov rdx, rax
	call join_three_name_texts
	lea rdx, [rip + data_15b0c2]
	mov rdi, rbx
	mov rsi, rax
	xor ecx, ecx
	jmp .Lf396b
.Lf37ff:
	lea rsi, [rip + cpp_exceptions_text_1699f3]
	mov rdi, rbx
	call consume_expected_prefix
	test al, al
	je .Lf38b4
	mov rdi, rbx
	xor esi, esi
	call demangle_template_name
	jmp .Lf38ee
	inc rax
	mov qword ptr [rbx], rax
	lea r15, [rip + aRttiCompleteOb]
	jmp .Lf38f1
	inc rax
	mov qword ptr [rbx], rax
	lea r15, [rip + aRttiBaseClassA]
	jmp .Lf38f1
	inc rax
	mov qword ptr [rbx], rax
	lea r15, [rip + aRttiClassHiera]
	jmp .Lf38f1
	inc rax
	mov qword ptr [rbx], rax
	xor r15d, r15d
.Lf3864:
	mov rdi, rbx
	call read_number_as_text
	mov qword ptr [rbp + r15 - 80], rax
	add r15, 8
	cmp r15, 32
	jne .Lf3864
	mov rdx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 56]
	lea rax, [rip + cpp_exceptions_text_1659b0]
	mov qword ptr [rsp], rax
	lea rsi, [rip + aRttiBaseClassD]
	mov rdi, rbx
	call join_long_name_texts
	jmp .Lf38ee
.Lf38a7:
	mov byte ptr [rbx + 28], 1
	lea r15, [rip + data_15b0c2]
	jmp .Lf38f1
.Lf38b4:
	mov rax, qword ptr [rbx]
	mov cl, byte ptr [rax]
	cmp cl, 63
	jne .Lf38d2
	inc rax
	mov qword ptr [rbx], rax
	lea rsi, [rbp - 36]
	mov rdi, rbx
	call read_operator_name
	jmp .Lf38ee
.Lf38d2:
	add cl, -48
	mov rdi, rbx
	cmp cl, 9
	ja .Lf38e4
	call demangle_name_fragment
	jmp .Lf38ee
.Lf38e4:
	mov esi, 1
	call read_literal_name
.Lf38ee:
	mov r15, rax
.Lf38f1:
	mov rax, qword ptr [rbx]
	cmp byte ptr [rax], 64
	jne .Lf3908
	inc rax
	mov qword ptr [rbx], rax
	lea r12, [rip + data_15b0c2]
	jmp .Lf391e
.Lf3908:
	mov rdi, rbx
	call demangle_name_fragment
	mov rdi, rbx
	mov rsi, rax
	call demangle_qualified_name
	mov r12, rax
.Lf391e:
	mov eax, dword ptr [rbp - 36]
	cmp eax, 2
	je .Lf3935
	cmp eax, 1
	jne .Lf3952
	mov rdi, r12
	call find_last_name_part
	jmp .Lf394f
.Lf3935:
	mov rdi, r12
	call find_last_name_part
	lea rsi, [rip + cpp_exceptions_text_168f39]
	mov rdi, rbx
	mov rdx, rax
	call join_two_name_texts
.Lf394f:
	mov r15, rax
.Lf3952:
	test r14b, r14b
	je .Lf395f
	mov rax, qword ptr [rbx]
	cmp byte ptr [rax], 0
	je .Lf3983
.Lf395f:
	mov ecx, dword ptr [rbp - 36]
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
.Lf396b:
	call demangle_declaration
.Lf3970:
	dec dword ptr [rbx + 280]
.Lf3976:
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lf3983:
	cmp byte ptr [r12], 0
	lea rax, [rip + data_15b0c2]
	lea rdx, [rip + cpp_exceptions_text_1589c0]
	cmove rdx, rax
	mov rdi, rbx
	mov rsi, r12
	mov rcx, r15
	call join_three_name_texts
	jmp .Lf3970
	.size demangle_symbol_name, . - demangle_symbol_name
.endif

// Reads an encoded number and writes it in decimal.
.ifndef FROM_C_read_number_as_text
	.section .text.read_number_as_text,"ax",@progbits
	.globl read_number_as_text
	.type read_number_as_text,@function
read_number_as_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, rdi
	lea rsi, [rbp - 33]
	call read_encoded_number
	mov rcx, rax
	lea r14, [rbp - 42]
	mov byte ptr [r14 + 1], 0
	movabs rsi, -3689348814741910323
.Lf39db:
	mov rax, rcx
	mul rsi
	shr rdx, 3
	lea eax, [rdx + rdx]
	lea eax, [rax + 4*rax]
	mov edi, ecx
	sub edi, eax
	or dil, 48
	mov byte ptr [r14], dil
	dec r14
	cmp rcx, 9
	mov rcx, rdx
	ja .Lf39db
	cmp byte ptr [rbp - 33], 0
	je .Lf3a0e
	mov byte ptr [r14], 45
	jmp .Lf3a11
.Lf3a0e:
	inc r14
.Lf3a11:
	mov r15, qword ptr [rbx + 8]
	mov rdi, r14
	call strlen
	mov r12, rax
	mov rax, qword ptr [rbx + 16]
	sub rax, r15
	lea rcx, [r12 + 1]
	cmp rax, rcx
	jbe .Lf3a5d
	mov rdi, r15
	mov rsi, r14
	mov rdx, r12
	call memcpy_import
	add r12, qword ptr [rbx + 8]
	mov qword ptr [rbx + 8], r12
	cmp byte ptr [rbx + 28], 0
	jne .Lf3a61
	lea rax, [r12 + 1]
	mov qword ptr [rbx + 8], rax
	mov byte ptr [r12], 0
	jmp .Lf3a68
.Lf3a5d:
	mov byte ptr [rbx + 28], 1
.Lf3a61:
	lea r15, [rip + data_15b0c2]
.Lf3a68:
	mov rax, r15
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_number_as_text, . - read_number_as_text
.endif

// Reads a name ending with an at sign.
.ifndef FROM_C_read_literal_name
	.section .text.read_literal_name,"ax",@progbits
	.globl read_literal_name
	.type read_literal_name,@function
read_literal_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, esi
	mov rbx, rdi
	mov rsi, qword ptr [rdi]
	mov r12d, 1
.Lf3a92:
	movzx eax, byte ptr [rsi + r12 - 1]
	test al, -65
	je .Lf3aa8
	lea rax, [rsi + r12]
	mov qword ptr [rbx], rax
	inc r12
	jmp .Lf3a92
.Lf3aa8:
	cmp al, 64
	jne .Lf3ae2
	cmp r12, 1
	je .Lf3ae2
	lea rax, [rsi + r12]
	mov qword ptr [rbx], rax
	mov r15, qword ptr [rbx + 8]
	mov rax, qword ptr [rbx + 16]
	sub rax, r15
	cmp rax, r12
	jbe .Lf3aef
	lea rdx, [r12 - 1]
	mov rdi, r15
	call memcpy_import
	mov byte ptr [r15 + r12 - 1], 0
	add qword ptr [rbx + 8], r12
	jmp .Lf3afa
.Lf3ae2:
	mov byte ptr [rbx + 28], 1
	lea r15, [rip + data_15b0c2]
	jmp .Lf3b0a
.Lf3aef:
	mov byte ptr [rbx + 28], 1
	lea r15, [rip + data_15b0c2]
.Lf3afa:
	test r14b, r14b
	je .Lf3b0a
	mov rdi, rbx
	mov rsi, r15
	call remember_name_for_reference
.Lf3b0a:
	mov rax, r15
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_literal_name, . - read_literal_name
.endif

// Decodes an operator or constructor code into its name.
.ifndef FROM_C_read_operator_name
	.section .text.read_operator_name,"ax",@progbits
	.globl read_operator_name
	.type read_operator_name,@function
read_operator_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rcx, qword ptr [rdi]
	movzx eax, byte ptr [rcx]
	test rsi, rsi
	je .Lf3b5c
	lea edx, [rax - 48]
	cmp edx, 18
	ja .Lf3b5c
	mov edi, 262147
	bt edi, edx
	jae .Lf3b5c
	xor ecx, ecx
	cmp eax, 49
	sete cl
	xor ecx, 3
	cmp eax, 48
	mov eax, 1
	cmovne eax, ecx
	mov dword ptr [rsi], eax
	inc qword ptr [rbx]
	jmp .Lf3bf5
.Lf3b5c:
	mov edx, 8
	lea rsi, [rip + cpp_exceptions_data_1f9390]
.Lf3b68:
	cmp al, byte ptr [rdx + rsi - 8]
	je .Lf3bb6
	add rdx, 16
	cmp rdx, 536
	jne .Lf3b68
	lea rsi, [rip + cpp_exceptions_text_16aff8]
	mov rdi, rbx
	call consume_expected_prefix
	mov rcx, qword ptr [rbx]
	movzx edx, byte ptr [rcx]
	test al, al
	je .Lf3bc2
	cmp edx, 75
	je .Lf3c1f
	cmp edx, 77
	je .Lf3c10
	cmp edx, 76
	jne .Lf3bf1
	inc rcx
	mov qword ptr [rbx], rcx
	lea rax, [rip + aOperatorCoAwai]
	jmp .Lf3bfc
.Lf3bb6:
	inc rcx
	mov qword ptr [rbx], rcx
	mov rax, qword ptr [rdx + rsi]
	jmp .Lf3bfc
.Lf3bc2:
	cmp edx, 95
	jne .Lf3bf1
	lea rax, [rcx + 1]
	mov qword ptr [rbx], rax
	mov sil, byte ptr [rcx + 1]
	mov eax, 8
	lea rdx, [rip + cpp_exceptions_data_1f95a0]
.Lf3bde:
	cmp sil, byte ptr [rax + rdx - 8]
	je .Lf3c03
	add rax, 16
	cmp rax, 504
	jne .Lf3bde
.Lf3bf1:
	mov byte ptr [rbx + 28], 1
.Lf3bf5:
	lea rax, [rip + data_15b0c2]
.Lf3bfc:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lf3c03:
	add rcx, 2
	mov qword ptr [rbx], rcx
	mov rax, qword ptr [rax + rdx]
	jmp .Lf3bfc
.Lf3c10:
	inc rcx
	mov qword ptr [rbx], rcx
	lea rax, [rip + aOperator]
	jmp .Lf3bfc
.Lf3c1f:
	inc rcx
	mov qword ptr [rbx], rcx
	mov rdi, rbx
	xor esi, esi
	call read_literal_name
	lea rsi, [rip + aOperator_0]
	mov rdi, rbx
	mov rdx, rax
	add rsp, 8
	pop rbx
	pop rbp
	jmp join_two_name_texts
	int3
	.size read_operator_name, . - read_operator_name
.endif

// Joins four pieces into the demangler buffer.
.ifndef FROM_C_join_four_name_texts
	.section .text.join_four_name_texts,"ax",@progbits
	.globl join_four_name_texts
	.type join_four_name_texts,@function
join_four_name_texts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 48], rcx
	mov r15, rdx
	mov r13, rsi
	mov r14, rdi
	mov rbx, qword ptr [rdi + 8]
	mov rdi, rsi
	call strlen
	mov rdi, rbx
	mov rbx, rax
	mov r12, qword ptr [r14 + 16]
	sub r12, rdi
	inc rax
	cmp r12, rax
	mov qword ptr [rbp - 56], rdi
	jbe .Lf3cab
	mov rsi, r13
	mov rdx, rbx
	call memcpy_import
	add rbx, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], rbx
	mov r12, qword ptr [r14 + 16]
	sub r12, rbx
	jmp .Lf3cb3
.Lf3cab:
	mov byte ptr [r14 + 28], 1
	mov rbx, rdi
.Lf3cb3:
	mov rdi, r15
	call strlen
	mov r13, rax
	inc rax
	cmp r12, rax
	jbe .Lf3ce8
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r13
	call memcpy_import
	add r13, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r13
	mov r12, qword ptr [r14 + 16]
	sub r12, r13
	mov rbx, r13
	jmp .Lf3ced
.Lf3ce8:
	mov byte ptr [r14 + 28], 1
.Lf3ced:
	mov r13, qword ptr [rbp - 48]
	mov rdi, r13
	call strlen
	mov r15, rax
	inc rax
	cmp r12, rax
	jbe .Lf3d26
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r15
	call memcpy_import
	add r15, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r15
	mov r12, qword ptr [r14 + 16]
	sub r12, r15
	mov rbx, r15
	jmp .Lf3d2b
.Lf3d26:
	mov byte ptr [r14 + 28], 1
.Lf3d2b:
	mov r13, qword ptr [rbp - 64]
	mov rdi, r13
	call strlen
	mov r15, rax
	inc rax
	cmp r12, rax
	jbe .Lf3d71
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r15
	call memcpy_import
	add r15, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r15
	cmp byte ptr [r14 + 28], 0
	jne .Lf3d76
	lea rax, [r15 + 1]
	mov qword ptr [r14 + 8], rax
	mov byte ptr [r15], 0
	mov rax, qword ptr [rbp - 56]
	jmp .Lf3d7d
.Lf3d71:
	mov byte ptr [r14 + 28], 1
.Lf3d76:
	lea rax, [rip + data_15b0c2]
.Lf3d7d:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size join_four_name_texts, . - join_four_name_texts
.endif

// Reads a type argument or a back reference to one.
.ifndef FROM_C_read_template_type_argument
	.section .text.read_template_type_argument,"ax",@progbits
	.globl read_template_type_argument
	.type read_template_type_argument,@function
read_template_type_argument:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov r14, qword ptr [rdi]
	mov al, byte ptr [r14]
	add al, -48
	cmp al, 9
	ja .Lf3dc9
	lea rax, [r14 + 1]
	mov qword ptr [rbx], rax
	movsx rcx, byte ptr [r14]
	add rcx, -48
	cmp ecx, dword ptr [rbx + 276]
	jge .Lf3e05
	shl rcx, 4
	mov rax, qword ptr [rbx + rcx + 112]
	mov rdx, qword ptr [rbx + rcx + 120]
	jmp .Lf3e13
.Lf3dc9:
	mov rdi, rbx
	xor esi, esi
	call demangle_type
	mov rcx, qword ptr [rbx]
	sub rcx, r14
	cmp rcx, 2
	jl .Lf3e13
	movsxd rcx, dword ptr [rbx + 276]
	cmp rcx, 9
	jg .Lf3e13
	lea esi, [rcx + 1]
	mov dword ptr [rbx + 276], esi
	shl rcx, 4
	mov qword ptr [rbx + rcx + 112], rax
	mov qword ptr [rbx + rcx + 120], rdx
	jmp .Lf3e13
.Lf3e05:
	mov byte ptr [rbx + 28], 1
	lea rax, [rip + data_15b0c2]
	mov rdx, rax
.Lf3e13:
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_template_type_argument, . - read_template_type_argument
.endif

// Decodes access, storage and signature of a symbol.
.ifndef FROM_C_demangle_declaration
	.section .text.demangle_declaration,"ax",@progbits
	.globl demangle_declaration
	.type demangle_declaration,@function
demangle_declaration:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r15d, ecx
	mov r13, rsi
	mov r14, rdi
	cmp byte ptr [rdx], 0
	je .Lf3e52
	lea rax, [rip + cpp_exceptions_text_1589c0]
	mov rdi, r14
	mov rsi, rdx
	mov rdx, rax
	mov rcx, r13
	call join_three_name_texts
	mov r13, rax
.Lf3e52:
	mov rax, qword ptr [r14]
	movzx ecx, byte ptr [rax]
	test ecx, ecx
	je .Lf3e6a
	mov edi, dword ptr [r14 + 24]
	bt edi, 12
	jb .Lf3e73
	mov edx, ecx
	jmp .Lf3eae
.Lf3e6a:
	mov esi, dword ptr [r14 + 280]
	jmp .Lf3e91
.Lf3e73:
	mov esi, dword ptr [r14 + 280]
	cmp esi, 1
	jne .Lf3e95
	inc rax
.Lf3e82:
	mov qword ptr [r14], rax
	cmp byte ptr [rax], 0
	lea rax, [rax + 1]
	jne .Lf3e82
	dec rax
.Lf3e91:
	xor edx, edx
	jmp .Lf3e97
.Lf3e95:
	mov edx, ecx
.Lf3e97:
	mov edi, dword ptr [r14 + 24]
	bt edi, 12
	jae .Lf4498
	cmp esi, 2
	jl .Lf4498
.Lf3eae:
	lea ebx, [rcx - 48]
	cmp bl, 5
	ja .Lf3f2d
	inc rax
	mov qword ptr [r14], rax
	mov rdi, r14
	mov esi, 1
	call demangle_type
	mov r12, rax
	mov r15, rdx
	mov rdi, r14
	call read_pointer_modifiers
	mov rdi, r14
	call read_qualifier_code
	mov ecx, eax
	and ecx, 16777215
	mov word ptr [rbp - 112], ax
	shr eax, 16
	mov byte ptr [rbp - 110], al
	cmp ecx, 65536
	jb .Lf3f0c
	mov rdi, r14
	call demangle_name_fragment
	mov rdi, r14
	mov rsi, rax
	call demangle_qualified_name
.Lf3f0c:
	test byte ptr [r14 + 24], -128
	jne .Lf4002
	movzx eax, bl
	lea rcx, [rip + cpp_exceptions_data_1bc774]
	movsxd rbx, dword ptr [rcx + 4*rax]
	add rbx, rcx
	jmp .Lf4009
.Lf3f2d:
	mov esi, ecx
	and sil, -2
	cmp sil, 54
	jne .Lf4045
	mov qword ptr [rbp - 56], r13
	inc rax
	mov qword ptr [r14], rax
	mov rdi, r14
	call read_qualifier_code
	test eax, 65280
	lea rcx, [rip + aConst]
	lea rdx, [rip + aConstVolatile]
	cmove rdx, rcx
	lea r15, [rip + data_15b0c2]
	lea r12, [rip + aVolatile]
	cmove r12, r15
	test al, al
	cmovne r12, rdx
	cmp byte ptr [r14 + 28], 0
	je .Lf405e
.Lf3f89:
	mov rax, qword ptr [r14]
	cmp byte ptr [rax], 64
	jne .Lf3f97
	inc rax
	mov qword ptr [r14], rax
.Lf3f97:
	lea rbx, [rip + data_15b0c2]
	cmp byte ptr [r12], 0
	mov r13, rbx
	je .Lf3fc0
	inc r12
	lea rdx, [rip + text_1583d9]
	mov rdi, r14
	mov rsi, r12
	call join_two_name_texts
	mov r13, rax
.Lf3fc0:
	cmp byte ptr [r15], 0
	je .Lf3fe2
	lea rsi, [rip + aFor]
	lea rcx, [rip + text_157929]
	mov rdi, r14
	mov rdx, r15
	call join_three_name_texts
	mov rbx, rax
.Lf3fe2:
	mov rdi, r14
	mov rsi, r13
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rbx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp join_three_name_texts
.Lf4002:
	lea rbx, [rip + data_15b0c2]
.Lf4009:
	lea rdx, [rbp - 112]
	mov rdi, r14
	mov rsi, r12
	call add_const_volatile_words
	mov rdi, r14
	mov rsi, rax
	call add_space_after_type
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rax
	mov rcx, r13
	mov r8, r15
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp join_four_name_texts
.Lf4045:
	cmp ecx, 57
	je .Lf40c7
	cmp ecx, 56
	jne .Lf40ed
	inc rax
	mov qword ptr [r14], rax
	jmp .Lf4498
.Lf405e:
	lea rbx, [rip + data_15b0c2]
	mov r15, rbx
.Lf4068:
	mov rax, qword ptr [r14]
	movzx eax, byte ptr [rax]
	test al, -65
	je .Lf3f89
	cmp byte ptr [r15], 0
	mov r13, rbx
	je .Lf4086
	lea r13, [rip + aS_2]
.Lf4086:
	mov rdi, r14
	call demangle_name_fragment
	mov rdi, r14
	mov rsi, rax
	call demangle_qualified_name
	mov rdi, r14
	mov rsi, r15
	mov rdx, r13
	lea rcx, [rip + cpp_exceptions_text_15cf31]
	mov r8, rax
	lea r9, [rip + cpp_exceptions_text_15b9c2]
	call join_five_name_texts
	mov r15, rax
	cmp byte ptr [r14 + 28], 0
	je .Lf4068
	jmp .Lf3f89
.Lf40c7:
	inc rax
	mov qword ptr [r14], rax
	lea rsi, [rip + aExternC]
	mov rdi, r14
	mov rdx, r13
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp join_two_name_texts
.Lf40ed:
	test dl, dl
	je .Lf448c
	lea rcx, [rax + 1]
	mov qword ptr [r14], rcx
	lea esi, [rdx - 65]
	cmp sil, 23
	ja .Lf4151
	movzx eax, dl
	add eax, -65
	lea rdx, [rip + data_15b0c2]
	mov rsi, rdx
	test dil, dil
	js .Lf412a
	mov ecx, eax
	and ecx, -8
	lea rsi, [rip + cpp_exceptions_pointer_1f9790]
	mov rsi, qword ptr [rcx + rsi]
.Lf412a:
	mov ebx, eax
	and ebx, 7
	bt edi, 9
	jb .Lf4219
	and eax, 6
	cmp eax, 2
	jne .Lf4204
	lea rdx, [rip + aStatic]
	jmp .Lf4219
.Lf4151:
	cmp dl, 36
	jne .Lf41e0
	mov sil, byte ptr [rcx]
	mov edx, esi
	cmp sil, 82
	jne .Lf416f
	lea rcx, [rax + 2]
	mov qword ptr [r14], rcx
	mov dl, byte ptr [rax + 2]
.Lf416f:
	test dl, dl
	je .Lf448c
	lea rax, [rcx + 1]
	mov qword ptr [r14], rax
	movsx r12d, byte ptr [rcx]
	cmp r12d, 66
	jne .Lf4482
	mov rdi, r14
	call read_number_as_text
	mov r15, rax
	mov rbx, qword ptr [r14]
	mov al, byte ptr [rbx]
	cmp al, 65
	jne .Lf41ad
	lea rcx, [rbx + 1]
	mov qword ptr [r14], rcx
	mov al, byte ptr [rbx + 1]
	mov rbx, rcx
.Lf41ad:
	movsx edi, al
	call get_calling_convention_name
	test rax, rax
	je .Lf453e
	lea rax, [rbx + 1]
	mov qword ptr [r14], rax
	movsx edi, byte ptr [rbx]
	call get_calling_convention_name
	mov rdi, r14
	mov rsi, rax
	call add_space_after_type
	mov rdx, rax
	jmp .Lf4545
.Lf41e0:
	add dl, -91
	cmp dl, -3
	jbe .Lf448c
	mov qword ptr [rbp - 56], r13
	lea rax, [rip + data_15b0c2]
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 64], rax
	jmp .Lf430f
.Lf4204:
	cmp ebx, 4
	lea rax, [rip + aVirtual]
	lea rdx, [rip + data_15b0c2]
	cmovae rdx, rax
.Lf4219:
	mov qword ptr [rbp - 56], r13
	mov rdi, r14
	call join_two_name_texts
	cmp ebx, 6
	jb .Lf4267
	lea rsi, [rip + aThunk]
	mov rdi, r14
	mov rdx, rax
	call join_two_name_texts
	mov qword ptr [rbp - 64], rax
	mov rdi, r14
	call read_number_as_text
	lea rsi, [rip + aAdjustor]
	lea rcx, [rip + cpp_exceptions_text_169a00]
	mov rdi, r14
	mov rdx, rax
	call join_three_name_texts
.Lf4261:
	mov qword ptr [rbp - 48], rax
	jmp .Lf4282
.Lf4267:
	mov qword ptr [rbp - 64], rax
	add ebx, -4
	lea rax, [rip + data_15b0c2]
	mov qword ptr [rbp - 48], rax
	cmp ebx, -3
	ja .Lf430f
.Lf4282:
	mov rdi, r14
	call read_pointer_modifiers
	mov r12, rax
	mov rax, qword ptr [r14]
	movzx ecx, byte ptr [rax]
	lea rbx, [rip + data_15b0c2]
	cmp ecx, 71
	je .Lf42b0
	mov r13, rbx
	cmp ecx, 72
	jne .Lf42bd
	lea r13, [rip + cpp_exceptions_text_160d1b]
	jmp .Lf42b7
.Lf42b0:
	lea r13, [rip + cpp_exceptions_text_163180]
.Lf42b7:
	inc rax
	mov qword ptr [r14], rax
.Lf42bd:
	mov rdi, r14
	call read_qualifier_code
	test eax, 65280
	lea rcx, [rip + aConst]
	lea rdx, [rip + aConstVolatile]
	cmove rdx, rcx
	lea rcx, [rip + aVolatile]
	cmove rcx, rbx
	test al, al
	cmovne rcx, rdx
	lea rsi, [rcx + 1]
	cmp byte ptr [rcx], 0
	cmove rsi, rbx
	test byte ptr [r14 + 24], 96
	cmovne r12, rbx
	mov rdi, r14
	mov rdx, r12
	mov rcx, r13
	call join_three_name_texts
.Lf430f:
	mov qword ptr [rbp - 128], rax
	mov rdi, r14
	call read_calling_convention
	mov qword ptr [rbp - 136], rax
	mov rax, qword ptr [r14]
	cmp byte ptr [rax], 64
	jne .Lf433c
	inc rax
	mov qword ptr [r14], rax
	lea r12, [rip + data_15b0c2]
	mov rbx, r12
	jmp .Lf434f
.Lf433c:
	mov rdi, r14
	mov esi, 1
	call demangle_type
	mov r12, rax
	mov rbx, rdx
.Lf434f:
	mov rdi, r14
	call read_parameter_list
	mov qword ptr [rbp - 120], rax
	lea rsi, [rip + aE_1]
	mov rdi, r14
	call consume_expected_prefix
	test al, al
	je .Lf4377
	lea rax, [rip + aNoexcept]
	jmp .Lf4393
.Lf4377:
	mov rax, qword ptr [r14]
	cmp byte ptr [rax], 90
	jne .Lf4387
	inc rax
	mov qword ptr [r14], rax
	jmp .Lf438c
.Lf4387:
	mov byte ptr [r14 + 28], 1
.Lf438c:
	lea rax, [rip + data_15b0c2]
.Lf4393:
	mov qword ptr [rbp - 72], rax
	cmp r15d, 3
	jne .Lf43ee
	mov al, byte ptr [rbx]
	test al, al
	je .Lf43c8
	cmp al, 91
	lea rax, [rip + text_1583d9]
	lea rdx, [rip + data_15b0c2]
	cmove rdx, rax
	mov rdi, r14
	mov rsi, r12
	mov rcx, rbx
	call join_three_name_texts
	mov r12, rax
.Lf43c8:
	lea rdx, [rip + aOperator_1]
	mov rdi, r14
	mov rsi, qword ptr [rbp - 56]
	mov rcx, r12
	call join_three_name_texts
	mov r13, rax
	lea r12, [rip + data_15b0c2]
	mov qword ptr [rbp - 80], r12
	jmp .Lf43f6
.Lf43ee:
	mov qword ptr [rbp - 80], rbx
	mov r13, qword ptr [rbp - 56]
.Lf43f6:
	mov r15d, dword ptr [r14 + 24]
	test r15b, 4
	lea rbx, [rip + data_15b0c2]
	cmovne r12, rbx
	mov rdi, r14
	mov rsi, r12
	call add_space_after_type
	mov r9, qword ptr [rbp - 136]
	cmp byte ptr [r9], 0
	lea r8, [rip + text_1583d9]
	cmove r8, rbx
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rsp], rcx
	mov rdi, r14
	mov rsi, qword ptr [rbp - 64]
	mov rdx, rax
	mov rcx, r9
	mov r9, r13
	call join_five_spaced_texts
	mov r13, rax
	test byte ptr [r14 + 25], 32
	jne .Lf4498
	test r15b, 4
	cmove rbx, qword ptr [rbp - 80]
	mov rdi, r14
	mov rsi, r13
	mov rdx, qword ptr [rbp - 120]
	mov rcx, qword ptr [rbp - 128]
	mov r8, qword ptr [rbp - 72]
	mov r9, rbx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp join_declaration_parts
.Lf4482:
	lea eax, [r12 - 54]
	cmp eax, -7
	ja .Lf44aa
.Lf448c:
	mov byte ptr [r14 + 28], 1
	lea r13, [rip + data_15b0c2]
.Lf4498:
	mov rax, r13
.Lf449b:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf44aa:
	mov qword ptr [rbp - 56], r13
	xor eax, eax
	mov byte ptr [rbp - 48], sil
	cmp sil, 82
	sete al
	lea r13, [2*rax + 2]
	xor ebx, ebx
.Lf44c5:
	mov rdi, r14
	call read_number_as_text
	mov qword ptr [rbp + 8*rbx - 112], rax
	inc rbx
	cmp r13, rbx
	jne .Lf44c5
	add r12d, -48
	shr r12d
	lea rax, [rip + cpp_exceptions_pointer_1f9790]
	mov rdx, qword ptr [rax + 8*r12]
	lea rsi, [rip + aThunk]
	lea rcx, [rip + aVirtual]
	mov rdi, r14
	call join_three_name_texts
	mov qword ptr [rbp - 64], rax
	mov rdx, qword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 104]
	cmp byte ptr [rbp - 48], 82
	jne .Lf4571
	mov r8, qword ptr [rbp - 96]
	mov r9, qword ptr [rbp - 88]
	lea rcx, [rip + cpp_exceptions_text_169a00]
	mov qword ptr [rsp], rcx
	lea rsi, [rip + aVtordispex]
	mov rdi, r14
	mov rcx, rax
	call join_long_name_texts
	jmp .Lf4261
.Lf453e:
	lea rdx, [rip + data_15b0c2]
.Lf4545:
	lea rax, [rip + cpp_exceptions_text_169a00]
	mov qword ptr [rsp], rax
	lea rsi, [rip + aThunk]
	lea r8, [rip + cpp_exceptions_text_16a4bb]
	mov rdi, r14
	mov rcx, r13
	mov r9, r15
	call join_five_spaced_texts
	jmp .Lf449b
.Lf4571:
	lea rsi, [rip + aVtordisp]
	lea rcx, [rip + text_15d5d4]
	lea r9, [rip + cpp_exceptions_text_169a00]
	mov rdi, r14
	mov r8, rax
	call join_five_name_texts
	jmp .Lf4261
	.size demangle_declaration, . - demangle_declaration
.endif

// Finds the start of the last scope part outside angle brackets.
.ifndef FROM_C_find_last_name_part
	.section .text.find_last_name_part,"ax",@progbits
	.globl find_last_name_part
	.type find_last_name_part,@function
find_last_name_part:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	xor edx, edx
	mov rcx, rdi
.Lf45a2:
	movzx esi, byte ptr [rcx]
	cmp esi, 59
	jle .Lf45b8
	cmp esi, 60
	je .Lf45d9
	cmp esi, 62
	jne .Lf45e1
	dec edx
	jmp .Lf45e1
.Lf45b8:
	cmp esi, 58
	jne .Lf45dd
	cmp byte ptr [rcx + 1], 58
	jne .Lf45e1
	test edx, edx
	jne .Lf45e1
	lea rsi, [rcx + 1]
	add rcx, 2
	xor edx, edx
	mov rax, rcx
	mov rcx, rsi
	jmp .Lf45e1
.Lf45d9:
	inc edx
	jmp .Lf45e1
.Lf45dd:
	test esi, esi
	je .Lf45e6
.Lf45e1:
	inc rcx
	jmp .Lf45a2
.Lf45e6:
	pop rbp
	ret
	.size find_last_name_part, . - find_last_name_part
.endif

// Joins several pieces into the demangler buffer.
.ifndef FROM_C_join_long_name_texts
	.section .text.join_long_name_texts,"ax",@progbits
	.globl join_long_name_texts
	.type join_long_name_texts,@function
join_long_name_texts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 64], r9
	mov qword ptr [rbp - 56], r8
	mov qword ptr [rbp - 80], rcx
	mov r13, rdx
	mov r12, rsi
	mov r15, rdi
	mov rbx, qword ptr [rdi + 8]
	mov rdi, rsi
	call strlen
	mov rdi, rbx
	mov rbx, rax
	mov r14, qword ptr [r15 + 16]
	sub r14, rdi
	inc rax
	cmp r14, rax
	mov qword ptr [rbp - 48], r15
	mov qword ptr [rbp - 72], rdi
	jbe .Lf4653
	mov rsi, r12
	mov rdx, rbx
	call memcpy_import
	add rbx, qword ptr [r15 + 8]
	mov qword ptr [r15 + 8], rbx
	mov r14, qword ptr [r15 + 16]
	sub r14, rbx
	jmp .Lf465b
.Lf4653:
	mov byte ptr [r15 + 28], 1
	mov rbx, rdi
.Lf465b:
	mov rdi, r13
	call strlen
	mov r12, rax
	inc rax
	cmp r14, rax
	mov r15, qword ptr [rbp - 80]
	jbe .Lf4698
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	add r12, qword ptr [r13 + 8]
	mov qword ptr [r13 + 8], r12
	mov r14, qword ptr [r13 + 16]
	sub r14, r12
	mov rbx, r12
	jmp .Lf46a1
.Lf4698:
	mov r13, qword ptr [rbp - 48]
	mov byte ptr [r13 + 28], 1
.Lf46a1:
	cmp r14, 2
	jbe .Lf46be
	mov byte ptr [rbx], 44
	mov rbx, qword ptr [r13 + 8]
	mov r14, qword ptr [r13 + 16]
	inc rbx
	mov qword ptr [r13 + 8], rbx
	sub r14, rbx
	jmp .Lf46c3
.Lf46be:
	mov byte ptr [r13 + 28], 1
.Lf46c3:
	mov rdi, r15
	call strlen
	mov r12, rax
	inc rax
	cmp r14, rax
	jbe .Lf46f8
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	call memcpy_import
	add r12, qword ptr [r13 + 8]
	mov qword ptr [r13 + 8], r12
	mov r14, qword ptr [r13 + 16]
	sub r14, r12
	mov rbx, r12
	jmp .Lf46fd
.Lf46f8:
	mov byte ptr [r13 + 28], 1
.Lf46fd:
	mov r12, qword ptr [rbp - 56]
	cmp r14, 2
	jbe .Lf471e
	mov byte ptr [rbx], 44
	mov rbx, qword ptr [r13 + 8]
	mov r14, qword ptr [r13 + 16]
	inc rbx
	mov qword ptr [r13 + 8], rbx
	sub r14, rbx
	jmp .Lf4723
.Lf471e:
	mov byte ptr [r13 + 28], 1
.Lf4723:
	mov rdi, r12
	call strlen
	mov r15, rax
	inc rax
	cmp r14, rax
	jbe .Lf4758
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r15
	call memcpy_import
	add r15, qword ptr [r13 + 8]
	mov qword ptr [r13 + 8], r15
	mov r14, qword ptr [r13 + 16]
	sub r14, r15
	mov rbx, r15
	jmp .Lf475d
.Lf4758:
	mov byte ptr [r13 + 28], 1
.Lf475d:
	mov r15, qword ptr [rbp - 64]
	cmp r14, 2
	jbe .Lf477e
	mov byte ptr [rbx], 44
	mov rbx, qword ptr [r13 + 8]
	mov r14, qword ptr [r13 + 16]
	inc rbx
	mov qword ptr [r13 + 8], rbx
	sub r14, rbx
	jmp .Lf4783
.Lf477e:
	mov byte ptr [r13 + 28], 1
.Lf4783:
	mov rdi, r15
	call strlen
	mov r12, rax
	inc rax
	cmp r14, rax
	jbe .Lf47b8
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	call memcpy_import
	add r12, qword ptr [r13 + 8]
	mov qword ptr [r13 + 8], r12
	mov r14, qword ptr [r13 + 16]
	sub r14, r12
	mov rbx, r12
	jmp .Lf47bd
.Lf47b8:
	mov byte ptr [r13 + 28], 1
.Lf47bd:
	mov r15, qword ptr [rbp + 16]
	mov rdi, r15
	call strlen
	mov r13, rax
	inc rax
	cmp r14, rax
	jbe .Lf4807
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r13
	call memcpy_import
	mov rcx, qword ptr [rbp - 48]
	add r13, qword ptr [rcx + 8]
	mov qword ptr [rcx + 8], r13
	cmp byte ptr [rcx + 28], 0
	jne .Lf480f
	lea rax, [r13 + 1]
	mov qword ptr [rcx + 8], rax
	mov byte ptr [r13], 0
	mov rax, qword ptr [rbp - 72]
	jmp .Lf4816
.Lf4807:
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax + 28], 1
.Lf480f:
	lea rax, [rip + data_15b0c2]
.Lf4816:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size join_long_name_texts, . - join_long_name_texts
.endif

// Appends a space after a type unless it ends in a symbol.
.ifndef FROM_C_add_space_after_type
	.section .text.add_space_after_type,"ax",@progbits
	.globl add_space_after_type
	.type add_space_after_type,@function
add_space_after_type:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, rsi
	call strlen
	test rax, rax
	je .Lf485b
	movzx eax, byte ptr [rbx + rax - 1]
	cmp rax, 60
	ja .Lf4863
	movabs rcx, 1152922608413442048
	bt rcx, rax
	jae .Lf4863
.Lf485b:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
.Lf4863:
	lea rdx, [rip + text_1583d9]
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp join_two_name_texts
	int3
	.size add_space_after_type, . - add_space_after_type
.endif

// Appends const or volatile words to a type.
.ifndef FROM_C_add_const_volatile_words
	.section .text.add_const_volatile_words,"ax",@progbits
	.globl add_const_volatile_words
	.type add_const_volatile_words,@function
add_const_volatile_words:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, rdx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, rsi
	call strlen
	mov r12b, byte ptr [r15]
	mov cl, byte ptr [r15 + 1]
	test r12b, r12b
	je .Lf48c6
	test cl, cl
	jne .Lf48c6
	cmp rax, 7
	jb .Lf48c6
	lea rdi, [rbx + rax]
	add rdi, -6
	lea rsi, [rip + aConst]
	call strcmp
	test eax, eax
	je .Lf4906
	xor ecx, ecx
.Lf48c6:
	test cl, cl
	lea rax, [rip + aConst]
	lea rcx, [rip + aConstVolatile]
	cmove rcx, rax
	lea rax, [rip + data_15b0c2]
	lea rdx, [rip + aVolatile]
	cmove rdx, rax
	test r12b, r12b
	cmovne rdx, rcx
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp join_two_name_texts
.Lf4906:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size add_const_volatile_words, . - add_const_volatile_words
.endif

// Joins five pieces into the demangler buffer.
.ifndef FROM_C_join_five_name_texts
	.section .text.join_five_name_texts,"ax",@progbits
	.globl join_five_name_texts
	.type join_five_name_texts,@function
join_five_name_texts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 64], r9
	mov qword ptr [rbp - 56], r8
	mov r15, rcx
	mov r12, rdx
	mov r13, rsi
	mov r14, rdi
	mov rbx, qword ptr [rdi + 8]
	mov rdi, rsi
	call strlen
	mov rdi, rbx
	mov rbx, qword ptr [r14 + 16]
	sub rbx, rdi
	lea rcx, [rax + 1]
	cmp rbx, rcx
	mov qword ptr [rbp - 72], rdi
	jbe .Lf497d
	mov rsi, r13
	mov r13, rax
	mov rdx, rax
	call memcpy_import
	add r13, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r13
	mov rbx, qword ptr [r14 + 16]
	mov qword ptr [rbp - 48], r13
	sub rbx, r13
	jmp .Lf4986
.Lf497d:
	mov byte ptr [r14 + 28], 1
	mov qword ptr [rbp - 48], rdi
.Lf4986:
	mov rdi, r12
	call strlen
	mov r13, rax
	inc rax
	cmp rbx, rax
	jbe .Lf49bd
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r12
	mov rdx, r13
	call memcpy_import
	add r13, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r13
	mov rbx, qword ptr [r14 + 16]
	sub rbx, r13
	mov qword ptr [rbp - 48], r13
	jmp .Lf49c2
.Lf49bd:
	mov byte ptr [r14 + 28], 1
.Lf49c2:
	mov r13, qword ptr [rbp - 56]
	mov rdi, r15
	call strlen
	mov r12, rax
	inc rax
	cmp rbx, rax
	jbe .Lf49fd
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	mov rdx, r12
	call memcpy_import
	add r12, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r12
	mov rbx, qword ptr [r14 + 16]
	sub rbx, r12
	mov qword ptr [rbp - 48], r12
	jmp .Lf4a02
.Lf49fd:
	mov byte ptr [r14 + 28], 1
.Lf4a02:
	mov r12, qword ptr [rbp - 64]
	mov rdi, r13
	call strlen
	mov r15, rax
	inc rax
	cmp rbx, rax
	jbe .Lf4a3d
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r13
	mov rdx, r15
	call memcpy_import
	add r15, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r15
	mov rbx, qword ptr [r14 + 16]
	sub rbx, r15
	mov qword ptr [rbp - 48], r15
	jmp .Lf4a42
.Lf4a3d:
	mov byte ptr [r14 + 28], 1
.Lf4a42:
	mov rdi, r12
	call strlen
	mov r15, rax
	inc rax
	cmp rbx, rax
	jbe .Lf4a85
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r12
	mov rdx, r15
	call memcpy_import
	add r15, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r15
	cmp byte ptr [r14 + 28], 0
	jne .Lf4a8a
	lea rax, [r15 + 1]
	mov qword ptr [r14 + 8], rax
	mov byte ptr [r15], 0
	mov rax, qword ptr [rbp - 72]
	jmp .Lf4a91
.Lf4a85:
	mov byte ptr [r14 + 28], 1
.Lf4a8a:
	lea rax, [rip + data_15b0c2]
.Lf4a91:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size join_five_name_texts, . - join_five_name_texts
.endif

// Unsure: second joiner for five pieces.
.ifndef FROM_C_join_five_spaced_texts
	.section .text.join_five_spaced_texts,"ax",@progbits
	.globl join_five_spaced_texts
	.type join_five_spaced_texts,@function
join_five_spaced_texts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 56], r9
	mov qword ptr [rbp - 72], r8
	mov r15, rcx
	mov r13, rdx
	mov r12, rsi
	mov r14, rdi
	mov rbx, qword ptr [rdi + 8]
	mov rdi, rsi
	call strlen
	mov rdi, rbx
	mov rbx, qword ptr [r14 + 16]
	sub rbx, rdi
	lea rcx, [rax + 1]
	cmp rbx, rcx
	mov qword ptr [rbp - 64], rdi
	jbe .Lf4b0b
	mov rsi, r12
	mov r12, rax
	mov rdx, rax
	call memcpy_import
	add r12, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r12
	mov rbx, qword ptr [r14 + 16]
	mov qword ptr [rbp - 48], r12
	sub rbx, r12
	jmp .Lf4b14
.Lf4b0b:
	mov byte ptr [r14 + 28], 1
	mov qword ptr [rbp - 48], rdi
.Lf4b14:
	mov rdi, r13
	call strlen
	mov r12, rax
	inc rax
	cmp rbx, rax
	jbe .Lf4b4b
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r13
	mov rdx, r12
	call memcpy_import
	add r12, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r12
	mov rbx, qword ptr [r14 + 16]
	sub rbx, r12
	mov qword ptr [rbp - 48], r12
	jmp .Lf4b50
.Lf4b4b:
	mov byte ptr [r14 + 28], 1
.Lf4b50:
	mov r13, qword ptr [rbp - 56]
	mov rdi, r15
	call strlen
	mov r12, rax
	inc rax
	cmp rbx, rax
	jbe .Lf4b8b
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	mov rdx, r12
	call memcpy_import
	add r12, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r12
	mov rbx, qword ptr [r14 + 16]
	sub rbx, r12
	mov qword ptr [rbp - 48], r12
	jmp .Lf4b90
.Lf4b8b:
	mov byte ptr [r14 + 28], 1
.Lf4b90:
	mov r12, qword ptr [rbp - 72]
	mov rdi, r12
	call strlen
	mov r15, rax
	inc rax
	cmp rbx, rax
	jbe .Lf4bcb
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r12
	mov rdx, r15
	call memcpy_import
	add r15, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r15
	mov rbx, qword ptr [r14 + 16]
	sub rbx, r15
	mov qword ptr [rbp - 48], r15
	jmp .Lf4bd0
.Lf4bcb:
	mov byte ptr [r14 + 28], 1
.Lf4bd0:
	mov r15, qword ptr [rbp + 16]
	mov rdi, r13
	call strlen
	mov r12, rax
	inc rax
	cmp rbx, rax
	jbe .Lf4c0b
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r13
	mov rdx, r12
	call memcpy_import
	add r12, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r12
	mov rbx, qword ptr [r14 + 16]
	sub rbx, r12
	mov qword ptr [rbp - 48], r12
	jmp .Lf4c10
.Lf4c0b:
	mov byte ptr [r14 + 28], 1
.Lf4c10:
	mov rdi, r15
	call strlen
	mov r13, rax
	inc rax
	cmp rbx, rax
	jbe .Lf4c54
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	mov rdx, r13
	call memcpy_import
	add r13, qword ptr [r14 + 8]
	mov qword ptr [r14 + 8], r13
	cmp byte ptr [r14 + 28], 0
	jne .Lf4c59
	lea rax, [r13 + 1]
	mov qword ptr [r14 + 8], rax
	mov byte ptr [r13], 0
	mov rax, qword ptr [rbp - 64]
	jmp .Lf4c60
.Lf4c54:
	mov byte ptr [r14 + 28], 1
.Lf4c59:
	lea rax, [rip + data_15b0c2]
.Lf4c60:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size join_five_spaced_texts, . - join_five_spaced_texts
.endif

// Maps a code letter to a calling convention word.
.ifndef FROM_C_get_calling_convention_name
	.section .text.get_calling_convention_name,"ax",@progbits
	.globl get_calling_convention_name
	.type get_calling_convention_name,@function
get_calling_convention_name:
	push rbp
	mov rbp, rsp
	add dil, -65
	cmp dil, 22
	ja .Lf4c8f
	movzx eax, dil
	lea rcx, [rip + cpp_exceptions_pointer_1f97a8]
	mov rax, qword ptr [rcx + 8*rax]
	jmp .Lf4c91
.Lf4c8f:
	xor eax, eax
.Lf4c91:
	pop rbp
	ret
	int3
	.size get_calling_convention_name, . - get_calling_convention_name
.endif

// Reads the calling convention letter.
.ifndef FROM_C_read_calling_convention
	.section .text.read_calling_convention,"ax",@progbits
	.globl read_calling_convention
	.type read_calling_convention,@function
read_calling_convention:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov r14, qword ptr [rdi]
	movsx edi, byte ptr [r14]
	call get_calling_convention_name
	test rax, rax
	je .Lf4cc6
	inc r14
	mov qword ptr [rbx], r14
	test byte ptr [rbx + 24], 2
	lea rcx, [rip + data_15b0c2]
	cmove rcx, rax
	jmp .Lf4cd1
.Lf4cc6:
	mov byte ptr [rbx + 28], 1
	lea rcx, [rip + data_15b0c2]
.Lf4cd1:
	mov rax, rcx
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size read_calling_convention, . - read_calling_convention
.endif

// Decodes the parameter list, including void and varargs.
.ifndef FROM_C_read_parameter_list
	.section .text.read_parameter_list,"ax",@progbits
	.globl read_parameter_list
	.type read_parameter_list,@function
read_parameter_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov r15, qword ptr [rdi]
	mov al, byte ptr [r15]
	cmp al, 88
	jne .Lf4d07
	inc r15
	mov qword ptr [rbx], r15
	lea r14, [rip + aVoid]
	jmp .Lf4e63
.Lf4d07:
	cmp byte ptr [rbx + 28], 0
	je .Lf4d58
	lea r14, [rip + data_15b0c2]
.Lf4d14:
	cmp al, 64
	je .Lf4e47
	movzx eax, al
	cmp eax, 90
	jne .Lf4e4f
	inc r15
	mov qword ptr [rbx], r15
	cmp byte ptr [r14], 0
	je .Lf4e5c
	lea rdx, [rip + cpp_exceptions_text_1589c3]
	mov rdi, rbx
	mov rsi, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp join_two_name_texts
.Lf4d58:
	lea r12, [rip + data_15b0c2]
	lea r13, [rip + text_1583d9]
	mov r14, r12
.Lf4d69:
	mov r15, qword ptr [rbx]
	movzx eax, byte ptr [r15]
	test eax, eax
	je .Lf4d14
	cmp eax, 64
	je .Lf4d14
	cmp eax, 90
	je .Lf4d14
	add eax, -48
	cmp al, 9
	ja .Lf4dac
	lea rax, [r15 + 1]
	mov qword ptr [rbx], rax
	movsx rcx, byte ptr [r15]
	add rcx, -48
	cmp ecx, dword ptr [rbx + 276]
	jge .Lf4deb
	shl rcx, 4
	mov rax, qword ptr [rbx + rcx + 112]
	mov rcx, qword ptr [rbx + rcx + 120]
	jmp .Lf4df5
.Lf4dac:
	mov rdi, rbx
	xor esi, esi
	call demangle_type
	mov rcx, rdx
	mov rdx, qword ptr [rbx]
	sub rdx, r15
	cmp rdx, 2
	jl .Lf4df5
	movsxd rdx, dword ptr [rbx + 276]
	cmp rdx, 9
	jg .Lf4df5
	lea esi, [rdx + 1]
	mov dword ptr [rbx + 276], esi
	shl rdx, 4
	mov qword ptr [rbx + rdx + 112], rax
	mov qword ptr [rbx + rdx + 120], rcx
	jmp .Lf4df5
.Lf4deb:
	mov byte ptr [rbx + 28], 1
	mov rax, r12
	mov rcx, r12
.Lf4df5:
	mov sil, byte ptr [rcx]
	test sil, sil
	je .Lf4e14
	mov rdx, r13
	cmp sil, 91
	je .Lf4e09
	mov rdx, r12
.Lf4e09:
	mov rdi, rbx
	mov rsi, rax
	call join_three_name_texts
.Lf4e14:
	cmp byte ptr [r14], 0
	je .Lf4e2f
	mov rdi, rbx
	mov rsi, r14
	lea rdx, [rip + text_15d5d4]
	mov rcx, rax
	call join_three_name_texts
.Lf4e2f:
	mov r14, rax
	cmp byte ptr [rbx + 28], 0
	je .Lf4d69
	mov r15, qword ptr [rbx]
	mov al, byte ptr [r15]
	jmp .Lf4d14
.Lf4e47:
	inc r15
	mov qword ptr [rbx], r15
	jmp .Lf4e63
.Lf4e4f:
	mov byte ptr [rbx + 28], 1
	lea r14, [rip + data_15b0c2]
	jmp .Lf4e63
.Lf4e5c:
	lea r14, [rip + text_15d2b1]
.Lf4e63:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size read_parameter_list, . - read_parameter_list
.endif

// Joins the parts of a full declaration.
.ifndef FROM_C_join_declaration_parts
	.section .text.join_declaration_parts,"ax",@progbits
	.globl join_declaration_parts
	.type join_declaration_parts,@function
join_declaration_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 72], r9
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbp - 64], rcx
	mov r12, rdx
	mov r13, rsi
	mov r15, rdi
	mov rbx, qword ptr [rdi + 8]
	mov rdi, rsi
	call strlen
	mov rdi, rbx
	mov rbx, rax
	mov r14, qword ptr [r15 + 16]
	sub r14, rdi
	inc rax
	cmp r14, rax
	mov qword ptr [rbp - 56], rdi
	jbe .Lf4edd
	mov rsi, r13
	mov rdx, rbx
	call memcpy_import
	add rbx, qword ptr [r15 + 8]
	mov qword ptr [r15 + 8], rbx
	mov r14, qword ptr [r15 + 16]
	sub r14, rbx
	jmp .Lf4ee5
.Lf4edd:
	mov byte ptr [r15 + 28], 1
	mov rbx, rdi
.Lf4ee5:
	mov rax, r15
	cmp r14, 2
	jbe .Lf4f08
	mov byte ptr [rbx], 40
	mov rbx, qword ptr [rax + 8]
	mov r14, qword ptr [rax + 16]
	inc rbx
	mov r15, rax
	mov qword ptr [rax + 8], rbx
	sub r14, rbx
	jmp .Lf4f0f
.Lf4f08:
	mov r15, rax
	mov byte ptr [rax + 28], 1
.Lf4f0f:
	mov rdi, r12
	call strlen
	mov r13, rax
	inc rax
	cmp r14, rax
	jbe .Lf4f47
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r13
	call memcpy_import
	add r13, qword ptr [r15 + 8]
	mov qword ptr [r15 + 8], r13
	mov r14, qword ptr [r15 + 16]
	sub r14, r13
	mov rbx, r13
	mov r13, r15
	jmp .Lf4f4f
.Lf4f47:
	mov r13, r15
	mov byte ptr [r15 + 28], 1
.Lf4f4f:
	cmp r14, 2
	mov r15, qword ptr [rbp - 64]
	jbe .Lf4f70
	mov byte ptr [rbx], 41
	mov rbx, qword ptr [r13 + 8]
	mov r14, qword ptr [r13 + 16]
	inc rbx
	mov qword ptr [r13 + 8], rbx
	sub r14, rbx
	jmp .Lf4f75
.Lf4f70:
	mov byte ptr [r13 + 28], 1
.Lf4f75:
	mov rdi, r15
	call strlen
	mov r12, rax
	inc rax
	cmp r14, rax
	jbe .Lf4faa
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	call memcpy_import
	add r12, qword ptr [r13 + 8]
	mov qword ptr [r13 + 8], r12
	mov r14, qword ptr [r13 + 16]
	sub r14, r12
	mov rbx, r12
	jmp .Lf4faf
.Lf4faa:
	mov byte ptr [r13 + 28], 1
.Lf4faf:
	mov r12, qword ptr [rbp - 48]
	mov rdi, r12
	call strlen
	mov r15, rax
	inc rax
	cmp r14, rax
	jbe .Lf4fe8
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r15
	call memcpy_import
	add r15, qword ptr [r13 + 8]
	mov qword ptr [r13 + 8], r15
	mov r14, qword ptr [r13 + 16]
	sub r14, r15
	mov rbx, r15
	jmp .Lf4fed
.Lf4fe8:
	mov byte ptr [r13 + 28], 1
.Lf4fed:
	mov r12, qword ptr [rbp - 72]
	mov rdi, r12
	call strlen
	mov r15, rax
	inc rax
	cmp r14, rax
	jbe .Lf5033
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r15
	call memcpy_import
	add r15, qword ptr [r13 + 8]
	mov qword ptr [r13 + 8], r15
	cmp byte ptr [r13 + 28], 0
	jne .Lf5038
	lea rax, [r15 + 1]
	mov qword ptr [r13 + 8], rax
	mov byte ptr [r15], 0
	mov rax, qword ptr [rbp - 56]
	jmp .Lf503f
.Lf5033:
	mov byte ptr [r13 + 28], 1
.Lf5038:
	lea rax, [rip + data_15b0c2]
.Lf503f:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size join_declaration_parts, . - join_declaration_parts
.endif

// Reads a signed number in the decorated name encoding.
.ifndef FROM_C_read_encoded_number
	.section .text.read_encoded_number,"ax",@progbits
	.globl read_encoded_number
	.type read_encoded_number,@function
read_encoded_number:
	mov rcx, qword ptr [rdi]
	mov al, byte ptr [rcx]
	cmp al, 63
	jne .Lf505d
	inc rcx
	mov qword ptr [rdi], rcx
.Lf505d:
	test rsi, rsi
	je .Lf5067
	cmp al, 63
	sete byte ptr [rsi]
.Lf5067:
	mov dl, byte ptr [rcx]
	lea eax, [rdx - 48]
	cmp al, 10
	jae .Lf5080
	lea rax, [rcx + 1]
	mov qword ptr [rdi], rax
	movsx rax, byte ptr [rcx]
	add rax, -47
	ret
.Lf5080:
	lea eax, [rdx - 65]
	cmp al, 15
	.byte 0x77,0x30
	.size read_encoded_number, . - read_encoded_number
.endif

// Reads a base sixteen number written in letters.
.ifndef FROM_C_read_letter_hex_number
	.section .text.read_letter_hex_number,"ax",@progbits
	.globl read_letter_hex_number
	.type read_letter_hex_number,@function
read_letter_hex_number:
	push rbp
	mov rbp, rsp
	inc rcx
	xor eax, eax
.Lf5090:
	mov rsi, rax
	shl rsi, 4
	add dl, -65
	movzx eax, dl
	or rax, rsi
	mov qword ptr [rdi], rcx
	mov dl, byte ptr [rcx]
	lea esi, [rdx - 65]
	inc rcx
	cmp sil, 16
	jb .Lf5090
	dec rcx
	pop rbp
	jmp .Lf50b9
	.globl inside_f50b7
inside_f50b7:
	xor eax, eax
.Lf50b9:
	cmp dl, 64
	jne .Lf50c5
	inc rcx
	mov qword ptr [rdi], rcx
	ret
.Lf50c5:
	mov byte ptr [rdi + 28], 1
	xor eax, eax
	ret
	.size read_letter_hex_number, . - read_letter_hex_number
.endif

// Returns the exception state slot of this thread.
.ifndef FROM_C_get_thread_exception_slot
	.section .text.get_thread_exception_slot,"ax",@progbits
	.globl get_thread_exception_slot
	.type get_thread_exception_slot,@function
get_thread_exception_slot:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	lea rax, [rax + 2*rax]
	lea rcx, [rip + cpp_exceptions_data_3e4070]
	lea rax, [rcx + 8*rax]
	pop rbp
	ret
	.size get_thread_exception_slot, . - get_thread_exception_slot
.endif

// Calls the program terminate routine by name and never returns.
.ifndef FROM_C_terminate_f50f2
	.section .text.terminate_f50f2,"ax",@progbits
	.globl terminate_f50f2
	.type terminate_f50f2,@function
terminate_f50f2:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rdi, [rip + aTerminate]
	call look_up_function_by_name
	call rax
	ud2
	.size terminate_f50f2, . - terminate_f50f2
.endif

// Looks up a function by its name.
.ifndef FROM_C_look_up_function_by_name
	.section .text.look_up_function_by_name,"ax",@progbits
	.globl look_up_function_by_name
	.type look_up_function_by_name,@function
look_up_function_by_name:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp find_builtin_windows_function
	.size look_up_function_by_name, . - look_up_function_by_name
.endif

// Returns the table of C++ runtime functions.
.ifndef FROM_C_get_cpp_runtime_export_table
	.section .text.get_cpp_runtime_export_table,"ax",@progbits
	.globl get_cpp_runtime_export_table
	.type get_cpp_runtime_export_table,@function
get_cpp_runtime_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + cpp_exceptions_pointer_1f9860]
	pop rbp
	ret
	int3
	lea rax, [rip + __std_type_info_compare]
	jmp inside_434d7
	lea rax, [rip + __std_type_info_hash]
	jmp inside_434d7
	lea rax, [rip + __std_type_info_name]
	jmp inside_434d7
	lea rax, [rip + return_zero_runtime_stub_f5463]
	jmp inside_434d7
	lea rax, [rip + __std_exception_copy]
	jmp inside_434d7
	lea rax, [rip + __std_exception_destroy]
	jmp inside_434d7
	.size get_cpp_runtime_export_table, . - get_cpp_runtime_export_table
.endif

// Tells whether an exception is in flight on this thread.
.ifndef FROM_C___uncaught_exception
	.section .text.__uncaught_exception,"ax",@progbits
	.globl __uncaught_exception
	.type __uncaught_exception,@function
__uncaught_exception:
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
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	lea rax, [rax + 2*rax]
	lea rcx, [rip + cpp_exceptions_data_3e4070]
	cmp dword ptr [rcx + 8*rax + 16], 0
	setg al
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
	lea rax, [rip + __uncaught_exceptions]
	jmp inside_434d7
	lea rax, [rip + __processing_throw]
	jmp inside_434d7
	lea rax, [rip + set_unexpected]
	jmp inside_434d7
	lea rax, [rip + _get_terminate_f559d]
	jmp inside_434d7
	lea rax, [rip + set_terminate_f55c4]
	jmp inside_434d7
	lea rax, [rip + run_terminate_handler]
	jmp inside_434d7
	lea rax, [rip + __threadid]
	jmp inside_434d7
	lea rax, [rip + __threadhandle]
	jmp inside_434d7
	.size __uncaught_exception, . - __uncaught_exception
.endif

// Undecorates a C++ name.
.ifndef FROM_C___unDName
	.section .text.__unDName,"ax",@progbits
	.globl __unDName
	.type __unDName,@function
__unDName:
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
	mov eax, r8d
	movzx r8d, word ptr [rbp + 56]
	mov rdi, rcx
	mov rsi, rdx
	mov edx, eax
	mov rcx, r9
	call forward_undecorate_request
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
	.size __unDName, . - __unDName
.endif

// Forwards to the extended undecoration.
.ifndef FROM_C___unDNameEx
	.section .text.__unDNameEx,"ax",@progbits
	.globl __unDNameEx
	.type __unDNameEx,@function
__unDNameEx:
	lea rax, [rip + forward_extended_undecorate]
	jmp call_function_with_windows_args
	lea rax, [rip + UnDecorateSymbolName]
	jmp inside_434d7
	lea rax, [rip + UnDecorateSymbolNameW]
	jmp inside_434d7
	lea rax, [rip + get_type_info_name]
	jmp inside_434d7
	lea rax, [rip + get_type_raw_name]
	jmp inside_434d7
	lea rax, [rip + is_type_ordered_before]
	jmp inside_434d7
	lea rax, [rip + are_types_equal]
	jmp inside_434d7
	lea rax, [rip + are_types_different]
	jmp inside_434d7
	lea rax, [rip + __report_gsfailure]
	jmp inside_434d7
	.size __unDNameEx, . - __unDNameEx
.endif

// Compares two type records by their names.
.ifndef FROM_C___std_type_info_compare
	.section .text.__std_type_info_compare,"ax",@progbits
	.globl __std_type_info_compare
	.type __std_type_info_compare,@function
__std_type_info_compare:
	push rbp
	mov rbp, rsp
	cmp rdi, rsi
	je .Lf539d
	add rdi, 9
	add rsi, 9
	pop rbp
	jmp strcmp
.Lf539d:
	xor eax, eax
	pop rbp
	ret
	.size __std_type_info_compare, . - __std_type_info_compare
.endif

// Starts hashing the name of a type record.
.ifndef FROM_C___std_type_info_hash
	.section .text.__std_type_info_hash,"ax",@progbits
	.globl __std_type_info_hash
	.type __std_type_info_hash,@function
__std_type_info_hash:
	movabs rdx, -3750763034362895579
	mov cl, byte ptr [rdi + 9]
	test cl, cl
	.byte 0x74,0x2b
	.size __std_type_info_hash, . - __std_type_info_hash
.endif

// Computes an FNV hash of a type name.
.ifndef FROM_C_hash_type_name
	.section .text.hash_type_name,"ax",@progbits
	.globl hash_type_name
	.type hash_type_name,@function
hash_type_name:
	push rbp
	mov rbp, rsp
	add rdi, 10
	movabs rax, 1099511628211
.Lf53c4:
	movzx esi, cl
	xor rsi, rdx
	imul rsi, rax
	mov cl, byte ptr [rdi]
	inc rdi
	mov rdx, rsi
	test cl, cl
	jne .Lf53c4
	pop rbp
	jmp .Lf53e0
	.globl inside_f53dd
inside_f53dd:
	mov rsi, rdx
.Lf53e0:
	mov rax, rsi
	shr rax, 32
	xor rax, rsi
	ret
	.size hash_type_name, . - hash_type_name
.endif

// Undecorates a type name once and caches it.
.ifndef FROM_C___std_type_info_name
	.section .text.__std_type_info_name,"ax",@progbits
	.globl __std_type_info_name
	.type __std_type_info_name,@function
__std_type_info_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 4096
	mov r14, qword ptr [rdi]
	test r14, r14
	jne .Lf5450
	mov rbx, rdi
	lea r14, [rdi + 8]
	lea rsi, [rbp - 4128]
	mov edx, 4096
	mov rdi, r14
	xor ecx, ecx
	call undecorate_symbol_name
	mov r15, rax
	inc r15
	mov rdi, r15
	call malloc_a8935
	test rax, rax
	je .Lf5450
	mov r12, rax
	lea rsi, [rbp - 4128]
	mov rdi, rax
	mov rdx, r15
	call memcpy_import
	mov qword ptr [rbx], r12
	mov r14, r12
.Lf5450:
	mov rax, r14
	add rsp, 4096
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size __std_type_info_name, . - __std_type_info_name
.endif

// Unsure: returns zero.
.ifndef FROM_C_return_zero_runtime_stub_f5463
	.section .text.return_zero_runtime_stub_f5463,"ax",@progbits
	.globl return_zero_runtime_stub_f5463
	.type return_zero_runtime_stub_f5463,@function
return_zero_runtime_stub_f5463:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_runtime_stub_f5463, . - return_zero_runtime_stub_f5463
.endif

// Copies exception data, duplicating an owned message.
.ifndef FROM_C___std_exception_copy
	.section .text.__std_exception_copy,"ax",@progbits
	.globl __std_exception_copy
	.type __std_exception_copy,@function
__std_exception_copy:
	mov rax, qword ptr [rdi]
	mov qword ptr [rsi], rax
	mov byte ptr [rsi + 8], 0
	cmp byte ptr [rdi + 8], 0
	.byte 0x74,0x54
	.size __std_exception_copy, . - __std_exception_copy
.endif

// Makes an own copy of the exception message.
.ifndef FROM_C_duplicate_exception_message
	.section .text.duplicate_exception_message,"ax",@progbits
	.globl duplicate_exception_message
	.type duplicate_exception_message,@function
duplicate_exception_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	je .Lf54c7
	mov rbx, rsi
	call strlen
	mov r15, rax
	inc r15
	mov rdi, r15
	call malloc_a8935
	mov r12, rax
	test rax, rax
	je .Lf54bd
	mov rsi, qword ptr [r14]
	mov rdi, r12
	mov rdx, r15
	call memcpy_import
.Lf54bd:
	test r12, r12
	mov qword ptr [rbx], r12
	setne byte ptr [rbx + 8]
.Lf54c7:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	.globl inside_f54cf
inside_f54cf:
	ret
	.size duplicate_exception_message, . - duplicate_exception_message
.endif

// Frees an owned exception message.
.ifndef FROM_C___std_exception_destroy
	.section .text.__std_exception_destroy,"ax",@progbits
	.globl __std_exception_destroy
	.type __std_exception_destroy,@function
__std_exception_destroy:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp byte ptr [rdi + 8], 0
	je .Lf54e7
	mov rdi, qword ptr [rbx]
	call free_a8957
.Lf54e7:
	mov qword ptr [rbx], 0
	mov byte ptr [rbx + 8], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size __std_exception_destroy, . - __std_exception_destroy
.endif

// Returns the count of exceptions in flight.
.ifndef FROM_C___uncaught_exceptions
	.section .text.__uncaught_exceptions,"ax",@progbits
	.globl __uncaught_exceptions
	.type __uncaught_exceptions,@function
__uncaught_exceptions:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	lea rax, [rax + 2*rax]
	lea rcx, [rip + cpp_exceptions_data_3e4070]
	mov eax, dword ptr [rcx + 8*rax + 16]
	pop rbp
	ret
	.size __uncaught_exceptions, . - __uncaught_exceptions
.endif

// Returns the address of the throw counter.
.ifndef FROM_C___processing_throw
	.section .text.__processing_throw,"ax",@progbits
	.globl __processing_throw
	.type __processing_throw,@function
__processing_throw:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	lea rax, [rax + 2*rax]
	lea rcx, [rip + cpp_exceptions_data_3e4070]
	lea rax, [rcx + 8*rax]
	add rax, 16
	pop rbp
	ret
	.size __processing_throw, . - __processing_throw
.endif

// Unsure: swaps the first handler of this thread.
.ifndef FROM_C_set_unexpected
	.section .text.set_unexpected,"ax",@progbits
	.globl set_unexpected
	.type set_unexpected,@function
set_unexpected:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	lea rax, [rax + 2*rax]
	lea r15, [rip + cpp_exceptions_data_3e4070]
	mov r14, qword ptr [r15 + 8*rax]
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	lea rax, [rax + 2*rax]
	mov qword ptr [r15 + 8*rax], rbx
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_unexpected, . - set_unexpected
.endif

// Returns the terminate handler of this thread.
.ifndef FROM_C__get_terminate_f559d
	.section .text._get_terminate_f559d,"ax",@progbits
	.globl _get_terminate_f559d
	.type _get_terminate_f559d,@function
_get_terminate_f559d:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	lea rax, [rax + 2*rax]
	lea rcx, [rip + cpp_exceptions_data_3e4070]
	mov rax, qword ptr [rcx + 8*rax + 8]
	pop rbp
	ret
	.size _get_terminate_f559d, . - _get_terminate_f559d
.endif

// Swaps the terminate handler of this thread.
.ifndef FROM_C_set_terminate_f55c4
	.section .text.set_terminate_f55c4,"ax",@progbits
	.globl set_terminate_f55c4
	.type set_terminate_f55c4,@function
set_terminate_f55c4:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	lea rax, [rax + 2*rax]
	lea r15, [rip + cpp_exceptions_data_3e4070]
	mov r14, qword ptr [r15 + 8*rax + 8]
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	lea rax, [rax + 2*rax]
	mov qword ptr [r15 + 8*rax + 8], rbx
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_terminate_f55c4, . - set_terminate_f55c4
.endif

// Calls the thread terminate handler, then ends.
.ifndef FROM_C_run_terminate_handler
	.section .text.run_terminate_handler,"ax",@progbits
	.globl run_terminate_handler
	.type run_terminate_handler,@function
run_terminate_handler:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	lea rax, [rax + 2*rax]
	lea rcx, [rip + cpp_exceptions_data_3e4070]
	mov rax, qword ptr [rcx + 8*rax + 8]
	test rax, rax
	je .Lf564a
	call rax
.Lf564a:
	call terminate_f50f2
	.size run_terminate_handler, . - run_terminate_handler
.endif

// Passes an undecorate call on when a name is given.
.ifndef FROM_C_forward_undecorate_request
	.section .text.forward_undecorate_request,"ax",@progbits
	.globl forward_undecorate_request
	.type forward_undecorate_request,@function
forward_undecorate_request:
	test rsi, rsi
	je inside_f571a
	.size forward_undecorate_request, . - forward_undecorate_request
.endif

// Undecorates into a given or allocated buffer.
.ifndef FROM_C_write_undecorated_name
	.section .text.write_undecorated_name,"ax",@progbits
	.globl write_undecorated_name
	.type write_undecorated_name,@function
write_undecorated_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4136
	mov r15d, r8d
	mov ebx, edx
	mov r13, rsi
	mov r14, rdi
	mov qword ptr [rbp - 48], rcx
	bt r8d, 13
	jae .Lf56e3
	lea rsi, [rbp - 4144]
	mov edx, 4096
	mov rdi, r13
	mov ecx, 65536
	call undecorate_symbol_name
	test rax, rax
	je .Lf56e3
	mov r12, rax
	lea rdi, [rbp - 4144]
	mov rsi, r13
	call strcmp
	test eax, eax
	jne .Lf56fe
.Lf56e3:
	movzx ecx, r15w
	lea rsi, [rbp - 4144]
	mov edx, 4096
	mov rdi, r13
	call undecorate_symbol_name
	mov r12, rax
.Lf56fe:
	test r14, r14
	jne .Lf5728
	lea ebx, [r12 + 1]
	lea rcx, [r12 + 1]
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	je .Lf571d
	call rax
	jmp .Lf5725
	.globl inside_f571a
inside_f571a:
	xor eax, eax
	ret
.Lf571d:
	mov rdi, rcx
	call malloc_a8935
.Lf5725:
	mov r14, rax
.Lf5728:
	xor eax, eax
	test r14, r14
	je .Lf575a
	test ebx, ebx
	jle .Lf575a
	mov eax, ebx
	lea rbx, [rax - 1]
	cmp r12, rax
	cmovb rbx, r12
	lea rsi, [rbp - 4144]
	mov rdi, r14
	mov rdx, rbx
	call memcpy_import
	mov byte ptr [r14 + rbx], 0
	mov rax, r14
.Lf575a:
	add rsp, 4136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_undecorated_name, . - write_undecorated_name
.endif

// Passes the extended call to the basic one.
.ifndef FROM_C_forward_extended_undecorate
	.section .text.forward_extended_undecorate,"ax",@progbits
	.globl forward_extended_undecorate
	.type forward_extended_undecorate,@function
forward_extended_undecorate:
	push rbp
	mov rbp, rsp
	mov r8d, dword ptr [rbp + 16]
	pop rbp
	jmp forward_undecorate_request
	.size forward_extended_undecorate, . - forward_extended_undecorate
.endif

// Undecorates a narrow symbol into a narrow buffer.
.ifndef FROM_C_UnDecorateSymbolName
	.section .text.UnDecorateSymbolName,"ax",@progbits
	.globl UnDecorateSymbolName
	.type UnDecorateSymbolName,@function
UnDecorateSymbolName:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 6144
	test rdi, rdi
	je .Lf57cd
	mov r14, rsi
	test rsi, rsi
	je .Lf57cd
	mov ebx, edx
	test edx, edx
	je .Lf57cd
	mov r15d, ecx
	mov rsi, -1
.Lf57a9:
	cmp byte ptr [rdi + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lf57a9
	lea rdx, [rbp - 2080]
	mov ecx, 2048
	call copy_utf8_text_bounded
	cmp rax, 2048
	jb .Lf57e0
.Lf57cd:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	jmp .Lf581a
.Lf57e0:
	lea rdi, [rbp - 2080]
	lea r12, [rbp - 6176]
	mov edx, 4096
	mov rsi, r12
	mov ecx, r15d
	call undecorate_symbol_name
	mov r15d, ebx
	mov rdi, r12
	mov rsi, rax
	mov rdx, r14
	mov rcx, r15
	call copy_utf8_text_bounded
	dec ebx
	cmp rax, r15
	cmovae eax, ebx
.Lf581a:
	add rsp, 6144
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size UnDecorateSymbolName, . - UnDecorateSymbolName
.endif

// Undecorates a wide symbol into a wide buffer.
.ifndef FROM_C_UnDecorateSymbolNameW
	.section .text.UnDecorateSymbolNameW,"ax",@progbits
	.globl UnDecorateSymbolNameW
	.type UnDecorateSymbolNameW,@function
UnDecorateSymbolNameW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 6144
	test rdi, rdi
	je .Lf587e
	mov r14, rsi
	test rsi, rsi
	je .Lf587e
	mov ebx, edx
	test edx, edx
	je .Lf587e
	mov r15d, ecx
	mov rsi, -1
.Lf5859:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lf5859
	lea rdx, [rbp - 2080]
	mov ecx, 2048
	call convert_utf16_to_utf8_a7116
	cmp rax, 2048
	jb .Lf5891
.Lf587e:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	jmp .Lf58cb
.Lf5891:
	lea rdi, [rbp - 2080]
	lea r12, [rbp - 6176]
	mov edx, 4096
	mov rsi, r12
	mov ecx, r15d
	call undecorate_symbol_name
	mov r15d, ebx
	mov rdi, r12
	mov rsi, rax
	mov rdx, r14
	mov rcx, r15
	call convert_utf8_to_utf16_a81b7
	dec ebx
	cmp rax, r15
	cmovae eax, ebx
.Lf58cb:
	add rsp, 6144
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size UnDecorateSymbolNameW, . - UnDecorateSymbolNameW
.endif

// Returns the readable name of a type record.
.ifndef FROM_C_get_type_info_name
	.section .text.get_type_info_name,"ax",@progbits
	.globl get_type_info_name
	.type get_type_info_name,@function
get_type_info_name:
	push rbp
	mov rbp, rsp
	add rdi, 8
	pop rbp
	jmp __std_type_info_name
	.size get_type_info_name, . - get_type_info_name
.endif

// Returns the address of the decorated type name.
.ifndef FROM_C_get_type_raw_name
	.section .text.get_type_raw_name,"ax",@progbits
	.globl get_type_raw_name
	.type get_type_raw_name,@function
get_type_raw_name:
	push rbp
	mov rbp, rsp
	lea rax, [rdi + 16]
	pop rbp
	ret
	.size get_type_raw_name, . - get_type_raw_name
.endif

// Returns false for the same record, else compares names.
.ifndef FROM_C_is_type_ordered_before
	.section .text.is_type_ordered_before,"ax",@progbits
	.globl is_type_ordered_before
	.type is_type_ordered_before,@function
is_type_ordered_before:
	cmp rdi, rsi
	.byte 0x74,0x16
	.size is_type_ordered_before, . - is_type_ordered_before
.endif

// Tests whether one type name sorts before another.
.ifndef FROM_C_compare_type_order
	.section .text.compare_type_order,"ax",@progbits
	.globl compare_type_order
	.type compare_type_order,@function
compare_type_order:
	push rbp
	mov rbp, rsp
	add rdi, 17
	add rsi, 17
	call strcmp
	shr eax, 31
	pop rbp
	ret
	.globl inside_f590e
inside_f590e:
	xor eax, eax
	ret
	.size compare_type_order, . - compare_type_order
.endif

// True when two type records are the same or share a name.
.ifndef FROM_C_are_types_equal
	.section .text.are_types_equal,"ax",@progbits
	.globl are_types_equal
	.type are_types_equal,@function
are_types_equal:
	cmp rdi, rsi
	.byte 0x74,0x1c
	.size are_types_equal, . - are_types_equal
.endif

// Compares two type names for equality.
.ifndef FROM_C_are_type_names_equal
	.section .text.are_type_names_equal,"ax",@progbits
	.globl are_type_names_equal
	.type are_type_names_equal,@function
are_type_names_equal:
	push rbp
	mov rbp, rsp
	add rdi, 17
	add rsi, 17
	call strcmp
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	sete al
	pop rbp
	ret
	.globl inside_f5932
inside_f5932:
	mov eax, 1
	ret
	.size are_type_names_equal, . - are_type_names_equal
.endif

// True when two type records differ.
.ifndef FROM_C_are_types_different
	.section .text.are_types_different,"ax",@progbits
	.globl are_types_different
	.type are_types_different,@function
are_types_different:
	cmp rdi, rsi
	.byte 0x74,0x1c
	.size are_types_different, . - are_types_different
.endif

// Compares two type names for difference.
.ifndef FROM_C_are_type_names_different
	.section .text.are_type_names_different,"ax",@progbits
	.globl are_type_names_different
	.type are_type_names_different,@function
are_type_names_different:
	push rbp
	mov rbp, rsp
	add rdi, 17
	add rsi, 17
	call strcmp
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	setne al
	pop rbp
	ret
	.globl inside_f5959
inside_f5959:
	xor eax, eax
	ret
	.size are_type_names_different, . - are_type_names_different
.endif

// Logs that the mod overwrote its stack and ends the game.
.ifndef FROM_C___report_gsfailure
	.section .text.__report_gsfailure,"ax",@progbits
	.globl __report_gsfailure
	.type __report_gsfailure,@function
__report_gsfailure:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aTheModWroteOve]
	xor eax, eax
	call write_log_line_cc1cc
	ud2
	.size __report_gsfailure, . - __report_gsfailure
.endif
