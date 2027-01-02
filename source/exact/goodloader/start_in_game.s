// The exact code of goodloader/start_in_game.c, function by function. Assembled, it is byte for byte what the original has.
	.include "goodloader/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C___cxa_get_globals
	.section .text.__cxa_get_globals,"ax",@progbits
	.globl __cxa_get_globals
	.type __cxa_get_globals,@function
__cxa_get_globals:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdi, [rip + _ZN10__cxxabiv112_GLOBAL__N_15flag_E]
	lea rsi, [rip + _ZN10__cxxabiv112_GLOBAL__N_110construct_Ev]
	call qword ptr [rip + pthread_once_ptr]
	test eax, eax
	jne .L22d6
	mov edi, dword ptr [rip + _ZN10__cxxabiv112_GLOBAL__N_14key_E]
	call qword ptr [rip + pthread_getspecific_ptr]
	test rax, rax
	jne .L22cf
	mov edi, 1
	mov esi, 16
	.byte 0x67,0xe8,0xd1,0x02,0x00,0x00
	test rax, rax
	je .L22e7
	mov edi, dword ptr [rip + _ZN10__cxxabiv112_GLOBAL__N_14key_E]
	mov rsi, rax
	mov rbx, rax
	call qword ptr [rip + pthread_setspecific_ptr]
	mov ecx, eax
	mov rax, rbx
	test ecx, ecx
	jne .L22f8
.L22cf:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L22d6:
	lea rdi, [rip + aExecuteOnceFai]
	xor eax, eax
	.byte 0x67,0xe8,0x0b,0x05,0x00,0x00
	ud2
.L22e7:
	lea rdi, [rip + aCannotAllocate]
	xor eax, eax
	.byte 0x67,0xe8,0xfa,0x04,0x00,0x00
	ud2
.L22f8:
	lea rdi, [rip + aStdLibcppTlsSe]
	xor eax, eax
	.byte 0x67,0xe8,0xe9,0x04,0x00,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_get_globals, . - __cxa_get_globals
.endif

.ifndef FROM_C___cxa_get_globals_fast
	.section .text.__cxa_get_globals_fast,"ax",@progbits
	.globl __cxa_get_globals_fast
	.type __cxa_get_globals_fast,@function
__cxa_get_globals_fast:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + _ZN10__cxxabiv112_GLOBAL__N_15flag_E]
	lea rsi, [rip + _ZN10__cxxabiv112_GLOBAL__N_110construct_Ev]
	call qword ptr [rip + pthread_once_ptr]
	test eax, eax
	jne .L2339
	mov edi, dword ptr [rip + _ZN10__cxxabiv112_GLOBAL__N_14key_E]
	pop rbp
	jmp qword ptr [rip + pthread_getspecific_ptr]
.L2339:
	lea rdi, [rip + aExecuteOnceFai]
	xor eax, eax
	.byte 0x67,0xe8,0xa8,0x04,0x00,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_get_globals_fast, . - __cxa_get_globals_fast
.endif

.ifndef FROM_C_unwind_phase2
	.section .text.unwind_phase2,"ax",@progbits
	.globl unwind_phase2
	.type unwind_phase2,@function
unwind_phase2:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	mov r14, rsi
	mov rsi, rdi
	mov rbx, rdx
	mov rdi, r14
	.byte 0x67,0xe8,0x8a,0x0a,0x00,0x00
	.byte 0x67,0xe8,0x34,0x1c,0x00,0x00
	test al, al
	je .L2c55
	mov r15, qword ptr [rip + __stderrp_ptr]
	lea rsi, [rip + aLibunwindUnwin_8]
	mov rdx, rbx
	xor eax, eax
	mov rdi, qword ptr [r15]
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r15]
	call qword ptr [rip + fflush_ptr]
.L2c55:
	mov rdi, r14
	.byte 0x67,0xe8,0x32,0x0f,0x00,0x00
	test eax, eax
	je .L2dd1
	lea r12, [rip + unw_get_reg]
	lea r15, [rip + logUnwinding]
	jmp .L2c9f
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2c80:
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rbx + 24]
	je .L2f3e
.L2c8e:
	mov rdi, r14
	.byte 0x67,0xe8,0xf9,0x0e,0x00,0x00
	test eax, eax
	je .L2dd1
.L2c9f:
	test eax, eax
	js .L2ea3
	mov rdi, r14
	mov esi, 4294967294
	lea rdx, [rbp - 48]
	call r12
	mov rdi, r14
	lea rsi, [rbp - 128]
	.byte 0x67,0xe8,0x4d,0x0f,0x00,0x00
	mov r13d, eax
	call r15
	test r13d, r13d
	jne .L2eda
	test al, al
	je .L2d5d
	mov edx, 512
	mov rdi, r14
	lea rsi, [rbp - 640]
	lea rcx, [rbp - 56]
	.byte 0x67,0xe8,0x3d,0x10,0x00,0x00
	test eax, eax
	jne .L2d0c
	mov rax, qword ptr [rbp - 56]
	add rax, qword ptr [rbp - 128]
	lea r13, [rbp - 640]
	cmp rax, qword ptr [rbp - 120]
	jbe .L2d13
.L2d0c:
	lea r13, [rip + aAnonymous]
.L2d13:
	call r15
	test al, al
	je .L2d5d
	mov r12, qword ptr [rip + __stderrp_ptr]
	vmovups xmm0, xmmword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 128]
	mov r9, qword ptr [rbp - 48]
	lea rsi, [rip + aLibunwindUnwin_9]
	mov rdx, rbx
	mov r8, r13
	xor eax, eax
	mov rdi, qword ptr [r12]
	vmovups xmmword ptr [rsp], xmm0
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r12]
	lea r12, [rip + unw_get_reg]
	call qword ptr [rip + fflush_ptr]
.L2d5d:
	mov rax, qword ptr [rbp - 104]
	test rax, rax
	je .L2c8e
	mov rcx, qword ptr [rbp - 48]
	xor edx, edx
	cmp rcx, qword ptr [rbx + 24]
	mov edi, 1
	mov rcx, rbx
	mov r8, r14
	sete dl
	lea esi, [4*rdx + 2]
	mov rdx, qword ptr [rbx]
	call rax
	cmp eax, 8
	jne .L2df8
	call r15
	test al, al
	je .L2c80
	mov r12, qword ptr [rip + __stderrp_ptr]
	lea rsi, [rip + aLibunwindUnwin_10]
	mov rdx, rbx
	xor eax, eax
	mov rdi, qword ptr [r12]
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r12]
	lea r12, [rip + unw_get_reg]
	call qword ptr [rip + fflush_ptr]
	jmp .L2c80
.L2dd1:
	mov r14d, 5
	.byte 0x67,0xe8,0x83,0x1a,0x00,0x00
	test al, al
	je .L2f29
	mov r15, qword ptr [rip + __stderrp_ptr]
	lea rsi, [rip + aLibunwindUnwin_11]
	jmp .L2ec1
.L2df8:
	cmp eax, 7
	jne .L2eff
	.byte 0x67,0xe8,0x59,0x1a,0x00,0x00
	test al, al
	je .L2e30
	mov r15, qword ptr [rip + __stderrp_ptr]
	lea rsi, [rip + aLibunwindUnwin_12]
	mov rdx, rbx
	xor eax, eax
	mov rdi, qword ptr [r15]
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r15]
	call qword ptr [rip + fflush_ptr]
.L2e30:
	.byte 0x67,0xe8,0x2a,0x1a,0x00,0x00
	test al, al
	je .L2e95
	lea rdx, [rbp - 640]
	mov rdi, r14
	mov esi, 4294967295
	call r12
	lea rdx, [rbp - 48]
	mov rdi, r14
	mov esi, 4294967294
	call r12
	.byte 0x67,0xe8,0xff,0x19,0x00,0x00
	test al, al
	je .L2e95
	mov r15, qword ptr [rip + __stderrp_ptr]
	mov rcx, qword ptr [rbp - 640]
	mov r8, qword ptr [rbp - 48]
	lea rsi, [rip + aLibunwindUnwin_13]
	mov rdx, rbx
	xor eax, eax
	mov rdi, qword ptr [r15]
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r15]
	call qword ptr [rip + fflush_ptr]
.L2e95:
	mov rdi, r14
	.byte 0x67,0xe8,0x12,0x0e,0x00,0x00
	jmp .L2f23
.L2ea3:
	mov r14d, 2
	.byte 0x67,0xe8,0xb1,0x19,0x00,0x00
	test al, al
	je .L2f29
	mov r15, qword ptr [rip + __stderrp_ptr]
	lea rsi, [rip + aLibunwindUnwin_14]
.L2ec1:
	mov rdi, qword ptr [r15]
	mov rdx, rbx
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r15]
	call qword ptr [rip + fflush_ptr]
	jmp .L2f29
.L2eda:
	test al, al
	je .L2f23
	mov r14, qword ptr [rip + __stderrp_ptr]
	lea rsi, [rip + aLibunwindUnwin_15]
	mov rdx, rbx
	xor eax, eax
	mov rdi, qword ptr [r14]
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r14]
	jmp .L2f1d
.L2eff:
	mov rbx, qword ptr [rip + __stderrp_ptr]
	mov edx, eax
	lea rsi, [rip + aLibunwindPerso]
	xor eax, eax
	mov rdi, qword ptr [rbx]
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [rbx]
.L2f1d:
	call qword ptr [rip + fflush_ptr]
.L2f23:
	mov r14d, 2
.L2f29:
	mov eax, r14d
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L2f3e:
	mov rbx, qword ptr [rip + __stderrp_ptr]
	lea rsi, [rip + aLibunwindSS]
	lea rdx, [rip + aUnwindPhase2]
	lea rcx, [rip + aDuringPhase1Pe]
	xor eax, eax
	mov rdi, qword ptr [rbx]
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [rbx]
	call qword ptr [rip + fflush_ptr]
	call qword ptr [rip + abort_ptr]
	ud2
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
	.size unwind_phase2, . - unwind_phase2
.endif

.ifndef FROM_C_unwind_phase2_forced
	.section .text.unwind_phase2_forced,"ax",@progbits
	.globl unwind_phase2_forced
	.type unwind_phase2_forced,@function
unwind_phase2_forced:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	mov r12, rsi
	mov rsi, rdi
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbp - 56], rcx
	mov rbx, rdx
	mov rdi, r12
	.byte 0x67,0xe8,0x42,0x06,0x00,0x00
	mov rdi, r12
	.byte 0x67,0xe8,0x19,0x0b,0x00,0x00
	test eax, eax
	jle .L324b
	lea r15, [rip + logUnwinding]
	mov r14, qword ptr [rip + __stderrp_ptr]
	jmp .L30aa
	nop
.L3090:
	mov rdi, r12
	.byte 0x67,0xe8,0x17,0x0c,0x00,0x00
.L3099:
	mov rdi, r12
	.byte 0x67,0xe8,0xee,0x0a,0x00,0x00
	test eax, eax
	jle .L324b
.L30aa:
	mov rdi, r12
	lea rsi, [rbp - 136]
	.byte 0x67,0xe8,0x56,0x0b,0x00,0x00
	mov r13d, eax
	call r15
	test r13d, r13d
	jne .L3296
	test al, al
	je .L3144
	mov edx, 512
	mov rdi, r12
	lea rsi, [rbp - 656]
	lea rcx, [rbp - 64]
	.byte 0x67,0xe8,0x4a,0x0c,0x00,0x00
	test eax, eax
	jne .L3102
	mov rax, qword ptr [rbp - 64]
	add rax, qword ptr [rbp - 136]
	lea r13, [rbp - 656]
	cmp rax, qword ptr [rbp - 128]
	jbe .L3109
.L3102:
	lea r13, [rip + aAnonymous]
.L3109:
	call r15
	test al, al
	je .L3144
	mov rax, qword ptr [rbp - 112]
	mov rdi, qword ptr [r14]
	mov rcx, qword ptr [rbp - 136]
	mov r9, qword ptr [rbp - 120]
	lea rsi, [rip + aLibunwindUnwin_17]
	mov rdx, rbx
	mov r8, r13
	mov qword ptr [rsp], rax
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r14]
	call qword ptr [rip + fflush_ptr]
.L3144:
	mov rdx, qword ptr [rbx]
	mov r9, qword ptr [rbp - 48]
	mov edi, 1
	mov esi, 10
	mov rcx, rbx
	mov r8, r12
	call qword ptr [rbp - 56]
	mov r13d, eax
	call r15
	test al, al
	je .L3189
	mov rdi, qword ptr [r14]
	lea rsi, [rip + aLibunwindUnwin_18]
	mov rdx, rbx
	mov ecx, r13d
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r14]
	call qword ptr [rip + fflush_ptr]
.L3189:
	test r13d, r13d
	jne .L32a6
	mov r13, qword ptr [rbp - 112]
	test r13, r13
	je .L3099
	call r15
	test al, al
	je .L31c7
	mov rdi, qword ptr [r14]
	lea rsi, [rip + aLibunwindUnwin_19]
	mov rdx, rbx
	mov rcx, r13
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r14]
	call qword ptr [rip + fflush_ptr]
.L31c7:
	mov rdx, qword ptr [rbx]
	mov edi, 1
	mov esi, 10
	mov rcx, rbx
	mov r8, r12
	call r13
	mov r13d, eax
	call r15
	cmp r13d, 7
	je .L3220
	cmp r13d, 8
	jne .L32e0
	test al, al
	je .L3099
	mov rdi, qword ptr [r14]
	lea rsi, [rip + aLibunwindUnwin_20]
	mov rdx, rbx
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r14]
	call qword ptr [rip + fflush_ptr]
	jmp .L3099
	.byte 0x66,0x90
.L3220:
	test al, al
	je .L3090
	mov rdi, qword ptr [r14]
	lea rsi, [rip + aLibunwindUnwin_21]
	mov rdx, rbx
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r14]
	call qword ptr [rip + fflush_ptr]
	jmp .L3090
.L324b:
	.byte 0x67,0xe8,0x0f,0x16,0x00,0x00
	test al, al
	je .L327a
	mov r14, qword ptr [rip + __stderrp_ptr]
	lea rsi, [rip + aLibunwindUnwin_22]
	mov rdx, rbx
	xor eax, eax
	mov rdi, qword ptr [r14]
	call qword ptr [rip + fprintf_ptr]
	mov rdi, qword ptr [r14]
	call qword ptr [rip + fflush_ptr]
.L327a:
	mov rdx, qword ptr [rbx]
	mov r9, qword ptr [rbp - 48]
	mov edi, 1
	mov esi, 26
	mov rcx, rbx
	mov r8, r12
	call qword ptr [rbp - 56]
	jmp .L32ce
.L3296:
	test al, al
	je .L32ce
	mov rdi, qword ptr [r14]
	lea rsi, [rip + aLibunwindUnwin_23]
	jmp .L32ba
.L32a6:
	.byte 0x67,0xe8,0xb4,0x15,0x00,0x00
	test al, al
	je .L32ce
	mov rdi, qword ptr [r14]
	lea rsi, [rip + aLibunwindUnwin_24]
.L32ba:
	mov rdx, rbx
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
.L32c5:
	mov rdi, qword ptr [r14]
	call qword ptr [rip + fflush_ptr]
.L32ce:
	add rsp, 632
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L32e0:
	test al, al
	je .L32ce
	mov rdi, qword ptr [r14]
	lea rsi, [rip + aLibunwindUnwin_25]
	mov rdx, rbx
	mov ecx, r13d
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	jmp .L32c5
	int3
	int3
	.size unwind_phase2_forced, . - unwind_phase2_forced
.endif

.ifndef FROM_C_logAPIs
	.section .text.logAPIs,"ax",@progbits
	.globl logAPIs
	.type logAPIs,@function
logAPIs:
	cmp byte ptr [rip + _ZZ7logAPIsE7checked], 1
	jne .L37d4
	cmp byte ptr [rip + _ZZ7logAPIsE3log], 0
	setne al
	ret
.L37d4:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + name]
	call qword ptr [rip + getenv_ptr]
	test rax, rax
	mov byte ptr [rip + _ZZ7logAPIsE7checked], 1
	setne al
	setne byte ptr [rip + _ZZ7logAPIsE3log]
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size logAPIs, . - logAPIs
.endif

.ifndef FROM_C_logUnwinding
	.section .text.logUnwinding,"ax",@progbits
	.globl logUnwinding
	.type logUnwinding,@function
logUnwinding:
	cmp byte ptr [rip + _ZZ12logUnwindingE7checked], 1
	jne .L4874
	cmp byte ptr [rip + _ZZ12logUnwindingE3log], 0
	setne al
	ret
.L4874:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aLibunwindPrint_0]
	call qword ptr [rip + getenv_ptr]
	test rax, rax
	mov byte ptr [rip + _ZZ12logUnwindingE7checked], 1
	setne al
	setne byte ptr [rip + _ZZ12logUnwindingE3log]
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size logUnwinding, . - logUnwinding
.endif

.ifndef FROM_C___assert
	.section .text.__assert,"ax",@progbits
	.globl __assert
	.type __assert,@function
__assert:
	push rbp
	mov rbp, rsp
	mov r9d, edx
	mov r8, rsi
	mov rax, rdi
	mov rdx, qword ptr [rip + __stderrp_ptr]
	mov rdi, qword ptr [rdx]
	test rax, rax
	jne .L82dc
	lea rsi, [rip + aAssertionFaile]
	mov rdx, rcx
	mov rcx, r8
	mov r8d, r9d
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	call qword ptr [rip + abort_ptr]
	ud2
.L82dc:
	lea rsi, [rip + aAssertionFaile_0]
	mov rdx, rcx
	mov rcx, rax
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	call qword ptr [rip + abort_ptr]
	ud2
	int3
	int3
	int3
	.size __assert, . - __assert
.endif

.ifndef FROM_C___cxa_allocate_exception
	.section .text.__cxa_allocate_exception,"ax",@progbits
	.globl __cxa_allocate_exception
	.type __cxa_allocate_exception,@function
__cxa_allocate_exception:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	add rbx, 143
	and rbx, -16
	mov rdi, rbx
	.byte 0x67,0xe8,0xa3,0x9f,0xff,0xff
	test rax, rax
	je .L8431
	mov rdx, rbx
	mov rdi, rax
	xor esi, esi
	mov rbx, rax
	call qword ptr [rip + memset_ptr]
	sub rbx, -128
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L8431:
	call _ZSt9terminatev
	ud2
	mov rdi, rax
	call __clang_call_terminate
	ud2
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
	.size __cxa_allocate_exception, . - __cxa_allocate_exception
.endif

.ifndef FROM_C___cxa_begin_catch
	.section .text.__cxa_begin_catch,"ax",@progbits
	.globl __cxa_begin_catch
	.type __cxa_begin_catch,@function
__cxa_begin_catch:
	push rbp
	push r14
	push rbx
	mov rbx, rdi
	call _ZN10__cxxabiv121__isOurExceptionClassEPK17_Unwind_Exception
	mov ebp, eax
	.byte 0x67,0xe8,0x0c,0x9e,0xff,0xff
	mov rdi, rbx
	mov r14, rax
	call _ZN10__cxxabiv1L45cxa_exception_from_exception_unwind_exceptionEP17_Unwind_Excep
	test bpl, bpl
	je .L849c
	mov ecx, dword ptr [rax + 56]
	mov edx, ecx
	neg edx
	cmovs edx, ecx
	inc edx
	mov dword ptr [rax + 56], edx
	mov rcx, qword ptr [r14]
	cmp rax, rcx
	je .L8492
	mov qword ptr [rax + 48], rcx
	mov qword ptr [r14], rax
.L8492:
	dec dword ptr [r14 + 8]
	mov rbx, qword ptr [rax + 88]
	jmp .L84a9
.L849c:
	cmp qword ptr [r14], 0
	jne .L84b1
	add rbx, 32
	mov qword ptr [r14], rax
.L84a9:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
.L84b1:
	call _ZSt9terminatev
	ud2
	mov rdi, rax
	call __clang_call_terminate
	ud2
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
	.size __cxa_begin_catch, . - __cxa_begin_catch
.endif

.ifndef FROM_C___cxa_init_primary_exception
	.section .text.__cxa_init_primary_exception,"ax",@progbits
	.globl __cxa_init_primary_exception
	.type __cxa_init_primary_exception,@function
__cxa_init_primary_exception:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	lea r12, [rdi - 128]
	mov qword ptr [rdi - 120], 0
	.byte 0x67,0xe8,0x8a,0x9a,0xff,0xff
	mov qword ptr [r15 - 96], rax
	.byte 0x67,0xe8,0x20,0x9b,0xff,0xff
	movabs rdx, 4849336966747728640
	lea rcx, [rip + _ZN10__cxxabiv1L22exception_cleanup_funcE19_Unwind_Reason_CodeP17_Unwind_Excepti]
	mov qword ptr [r15 - 88], rax
	mov qword ptr [r15 - 112], r14
	mov qword ptr [r15 - 104], rbx
	mov rax, r12
	mov qword ptr [r15 - 32], rdx
	mov qword ptr [r15 - 24], rcx
	pop rbx
	pop r12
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
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_init_primary_exception, . - __cxa_init_primary_exception
.endif

.ifndef FROM_C___cxa_allocate_dependent_exception
	.section .text.__cxa_allocate_dependent_exception,"ax",@progbits
	.globl __cxa_allocate_dependent_exception
	.type __cxa_allocate_dependent_exception,@function
__cxa_allocate_dependent_exception:
	push rbp
	mov rbp, rsp
	mov edi, 128
	.byte 0x67,0xe8,0xe1,0x9d,0xff,0xff
	test rax, rax
	je .L85f0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rax + 96], ymm0
	vmovups ymmword ptr [rax + 64], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	pop rbp
	vzeroupper
	ret
.L85f0:
	call _ZSt9terminatev
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_allocate_dependent_exception, . - __cxa_allocate_dependent_exception
.endif

.ifndef FROM_C___cxa_throw
	.section .text.__cxa_throw,"ax",@progbits
	.globl __cxa_throw
	.type __cxa_throw,@function
__cxa_throw:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	.byte 0x67,0xe8,0x47,0x9c,0xff,0xff
	inc dword ptr [rax + 8]
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	call __cxa_init_primary_exception
	lea rdi, [rax + 96]
	mov rbx, rax
	mov qword ptr [rax + 8], 1
	.byte 0x67,0xe8,0x81,0xa2,0xff,0xff
	mov rdi, rbx
	call _ZN10__cxxabiv1L12failed_throwEPNS_15__cxa_exceptionE
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_throw, . - __cxa_throw
.endif

.ifndef FROM_C___cxa_end_catch
	.section .text.__cxa_end_catch,"ax",@progbits
	.globl __cxa_end_catch
	.type __cxa_end_catch,@function
__cxa_end_catch:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	.byte 0x67,0xe8,0x64,0x9c,0xff,0xff
	mov rdi, qword ptr [rax]
	test rdi, rdi
	je .L86d9
	mov rcx, qword ptr [rdi + 96]
	movabs rdx, 18942722526358315
	shr rcx, 8
	cmp rcx, rdx
	jne .L86e0
	mov ecx, dword ptr [rdi + 56]
	test ecx, ecx
	js .L86fc
	dec ecx
	mov dword ptr [rdi + 56], ecx
	je .L8709
.L86d9:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L86e0:
	add rdi, 96
	mov rbx, rax
	.byte 0x67,0xe8,0xd3,0xad,0xff,0xff
	mov rax, rbx
	xor ecx, ecx
.L86f2:
	mov qword ptr [rax], rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L86fc:
	inc ecx
	mov dword ptr [rdi + 56], ecx
	jne .L86d9
	mov rcx, qword ptr [rdi + 48]
	jmp .L86f2
.L8709:
	mov rcx, qword ptr [rdi + 48]
	mov qword ptr [rax], rcx
	cmp byte ptr [rdi + 96], 1
	jne .L8727
	mov rbx, qword ptr [rdi + 8]
	add rbx, -128
	.byte 0x67,0xe8,0xac,0x9e,0xff,0xff
	mov rdi, rbx
.L8727:
	lock
	dec qword ptr [rdi + 8]
	jne .L86d9
	mov rcx, qword ptr [rdi + 24]
	test rcx, rcx
	je .L8749
	lea rax, [rdi + 128]
	mov rbx, rdi
	mov rdi, rax
	call rcx
	mov rdi, rbx
.L8749:
	.byte 0x67,0xe8,0x81,0x9e,0xff,0xff
	jmp .L86d9
	mov rdi, rax
	call __clang_call_terminate
	ud2
	mov rdi, rax
	call __clang_call_terminate
	ud2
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
	.size __cxa_end_catch, . - __cxa_end_catch
.endif

.ifndef FROM_C___cxa_decrement_exception_refcount
	.section .text.__cxa_decrement_exception_refcount,"ax",@progbits
	.globl __cxa_decrement_exception_refcount
	.type __cxa_decrement_exception_refcount,@function
__cxa_decrement_exception_refcount:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L879d
	lock
	dec qword ptr [rdi - 120]
	jne .L879d
	mov rax, qword ptr [rdi - 104]
	test rax, rax
	je .L8793
	mov rbx, rdi
	call rax
	mov rdi, rbx
.L8793:
	add rdi, -128
	.byte 0x67,0xe8,0x33,0x9e,0xff,0xff
.L879d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	mov rdi, rax
	call __clang_call_terminate
	ud2
	mov rdi, rax
	call __clang_call_terminate
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_decrement_exception_refcount, . - __cxa_decrement_exception_refcount
.endif

.ifndef FROM_C___cxa_current_exception_type
	.section .text.__cxa_current_exception_type,"ax",@progbits
	.globl __cxa_current_exception_type
	.type __cxa_current_exception_type,@function
__cxa_current_exception_type:
	push rbp
	mov rbp, rsp
	.byte 0x67,0xe8,0x46,0x9b,0xff,0xff
	test rax, rax
	je .L87f4
	mov rax, qword ptr [rax]
	test rax, rax
	je .L87f4
	mov rcx, qword ptr [rax + 96]
	movabs rdx, 18942722526358315
	shr rcx, 8
	cmp rcx, rdx
	jne .L87f4
	mov rax, qword ptr [rax + 16]
	pop rbp
	ret
.L87f4:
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
	.size __cxa_current_exception_type, . - __cxa_current_exception_type
.endif

.ifndef FROM_C___cxa_rethrow
	.section .text.__cxa_rethrow,"ax",@progbits
	.globl __cxa_rethrow
	.type __cxa_rethrow,@function
__cxa_rethrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	.byte 0x67,0xe8,0x5f,0x9a,0xff,0xff
	mov r14, qword ptr [rax]
	test r14, r14
	je .L8869
	mov r15, -256
	and r15, qword ptr [r14 + 96]
	lea rbx, [r14 + 96]
	movabs r12, 4849336966747728640
	cmp r15, r12
	jne .L8840
	neg dword ptr [r14 + 56]
	inc dword ptr [rax + 8]
	jmp .L8847
.L8840:
	mov qword ptr [rax], 0
.L8847:
	mov rdi, rbx
	.byte 0x67,0xe8,0x80,0xa0,0xff,0xff
	mov rdi, rbx
	call __cxa_begin_catch
	cmp r15, r12
	jne .L8869
	mov rdi, qword ptr [r14 + 40]
	.byte 0x67,0xe8,0xe9,0x97,0xff,0xff
	ud2
.L8869:
	call _ZSt9terminatev
	ud2
	.size __cxa_rethrow, . - __cxa_rethrow
.endif

.ifndef FROM_C___cxa_current_primary_exception
	.section .text.__cxa_current_primary_exception,"ax",@progbits
	.globl __cxa_current_primary_exception
	.type __cxa_current_primary_exception,@function
__cxa_current_primary_exception:
	push rbp
	mov rbp, rsp
	.byte 0x67,0xe8,0x86,0x9a,0xff,0xff
	test rax, rax
	je .L88c9
	mov rax, qword ptr [rax]
	test rax, rax
	je .L88c9
	mov rcx, qword ptr [rax + 96]
	movabs rsi, 18942722526358315
	mov rdx, rcx
	shr rdx, 8
	cmp rdx, rsi
	jne .L88c9
	cmp cl, 1
	jne .L88be
	mov rax, qword ptr [rax + 8]
	add rax, -128
.L88be:
	lock
	inc qword ptr [rax + 8]
	sub rax, -128
	pop rbp
	ret
.L88c9:
	xor eax, eax
	pop rbp
	ret
	mov rdi, rax
	call __clang_call_terminate
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_current_primary_exception, . - __cxa_current_primary_exception
.endif

.ifndef FROM_C___cxa_rethrow_primary_exception
	.section .text.__cxa_rethrow_primary_exception,"ax",@progbits
	.globl __cxa_rethrow_primary_exception
	.type __cxa_rethrow_primary_exception,@function
__cxa_rethrow_primary_exception:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .L8990
	mov r14, rdi
	mov edi, 128
	.byte 0x67,0xe8,0xaf,0x9a,0xff,0xff
	test rax, rax
	je .L899b
	vxorps xmm0, xmm0, xmm0
	mov r15, rax
	mov rbx, rax
	vmovups ymmword ptr [rax], ymm0
	vmovups ymmword ptr [rax + 96], ymm0
	vmovups ymmword ptr [rax + 64], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	mov qword ptr [rax + 8], r14
	add r15, 96
	lock
	inc qword ptr [r14 - 120]
	mov rax, qword ptr [r14 - 112]
	mov qword ptr [rbx + 16], rax
	vzeroupper
	.byte 0x67,0xe8,0x5b,0x96,0xff,0xff
	mov qword ptr [rbx + 32], rax
	.byte 0x67,0xe8,0xf1,0x96,0xff,0xff
	movabs rcx, 4849336966747728641
	mov qword ptr [rbx + 40], rax
	mov qword ptr [rbx + 96], rcx
	.byte 0x67,0xe8,0x09,0x99,0xff,0xff
	inc dword ptr [rax + 8]
	lea rax, [rip + _ZN10__cxxabiv1L27dependent_exception_cleanupE19_Unwind_Reason_CodeP17_Unwind_Ex]
	mov rdi, r15
	mov qword ptr [rbx + 104], rax
	.byte 0x67,0xe8,0x52,0x9f,0xff,0xff
	mov rdi, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp __cxa_begin_catch
.L8990:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L899b:
	call _ZSt9terminatev
	ud2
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
	.size __cxa_rethrow_primary_exception, . - __cxa_rethrow_primary_exception
.endif

.ifndef FROM_C___dynamic_cast
	.section .text.__dynamic_cast,"ax",@progbits
	.globl __dynamic_cast
	.type __dynamic_cast,@function
__dynamic_cast:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, rdi
	mov r15, rsi
	mov rdi, rsp
	mov rbx, rcx
	mov r14, rdx
	mov rsi, r12
	call _ZN10__cxxabiv112_GLOBAL__N_125dyn_cast_get_derived_infoEPNS0_19derived_object_i
	mov r13, qword ptr [rsp + 8]
	mov rsi, r14
	xor edx, edx
	mov rdi, r13
	call _ZL8is_equalPKSt9type_infoS1_b
	mov rbp, qword ptr [rsp]
	test al, al
	je .L9c66
	mov r8, qword ptr [rsp + 16]
	mov rdi, r12
	mov rsi, rbp
	mov rdx, r15
	mov rcx, r14
	mov r9, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp _ZN10__cxxabiv112_GLOBAL__N_119dyn_cast_to_derivedEPKvS2_PKNS_17__class_type_inf
.L9c66:
	mov rdi, r12
	mov rsi, rbp
	mov rdx, r14
	mov rcx, r13
	mov r8, rbx
	call _ZN10__cxxabiv112_GLOBAL__N_121dyn_cast_try_downcastEPKvS2_PKNS_17__class_type_i
	test rax, rax
	je .L9c8e
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9c8e:
	mov rdi, r12
	mov rsi, rbp
	mov rdx, r15
	mov rcx, r14
	mov r8, r13
	mov r9, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp _ZN10__cxxabiv112_GLOBAL__N_113dyn_cast_slowEPKvS2_PKNS_17__class_type_infoES5_S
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
	.size __dynamic_cast, . - __dynamic_cast
.endif

.ifndef FROM_C___cxa_guard_acquire
	.section .text.__cxa_guard_acquire,"ax",@progbits
	.globl __cxa_guard_acquire
	.type __cxa_guard_acquire,@function
__cxa_guard_acquire:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov cl, byte ptr [rdi]
	xor eax, eax
	test cl, cl
	jne .L2a46b
	mov rbx, rdi
	lea rax, [rip + aCxaGuardAcquir_0]
	lea rdi, [rip + data_672768]
	mov qword ptr [rbp - 48], rax
	call qword ptr [rip + pthread_mutex_lock_ptr]
	test eax, eax
	jne .L2a47a
	mov r13, qword ptr [rip + pthread_cond_wait_ptr]
	lea r14, [rip + _ZN10__cxxabiv112_GLOBAL__N_112GlobalStaticINS0_13LibcppCondVarEE8instanceE]
	lea r15, [rip + data_672768]
.L2a42a:
	mov r12b, byte ptr [rbx + 1]
	test r12b, 2
	je .L2a447
	or r12b, 4
	mov byte ptr [rbx + 1], r12b
	mov rdi, r14
	mov rsi, r15
	call r13
	jmp .L2a42a
.L2a447:
	cmp r12b, 1
	je .L2a451
	mov byte ptr [rbx + 1], 2
.L2a451:
	lea rdi, [rip + data_672768]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test eax, eax
	jne .L2a492
	xor eax, eax
	cmp r12b, 1
	setne al
.L2a46b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L2a47a:
	lea rdi, [rip + aSFailedToAcqui]
	lea rsi, [rip + aCxaGuardAcquir_0]
	xor eax, eax
	.byte 0x67,0xe8,0x60,0x83,0xfd,0xff
	ud2
.L2a492:
	lea rdi, [rip + aSFailedToRelea]
	lea rsi, [rip + aCxaGuardAcquir_0]
	xor eax, eax
	.byte 0x67,0xe8,0x48,0x83,0xfd,0xff
	ud2
	mov rdi, rax
	call __clang_call_terminate
	ud2
	lea rdi, [rbp - 48]
	mov rbx, rax
	call _ZN10__cxxabiv112_GLOBAL__N_119InitByteGlobalMutexINS0_11LibcppMutexENS0_13Libcp
	mov rdi, rbx
	call _Unwind_Resume
	ud2
	.size __cxa_guard_acquire, . - __cxa_guard_acquire
.endif

.ifndef FROM_C___cxa_guard_release
	.section .text.__cxa_guard_release,"ax",@progbits
	.globl __cxa_guard_release
	.type __cxa_guard_release,@function
__cxa_guard_release:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov byte ptr [rdi], 1
	lea rdi, [rip + data_672768]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	test eax, eax
	jne .L2a51d
	mov r14b, byte ptr [rbx + 1]
	mov byte ptr [rbx + 1], 1
	lea rdi, [rip + data_672768]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test eax, eax
	jne .L2a526
	test r14b, 4
	je .L2a518
	lea rdi, [rip + _ZN10__cxxabiv112_GLOBAL__N_112GlobalStaticINS0_13LibcppCondVarEE8instanceE]
	call qword ptr [rip + pthread_cond_broadcast_ptr]
	test eax, eax
	jne .L2a53e
.L2a518:
	pop rbx
	pop r14
	pop rbp
	ret
.L2a51d:
	lea rdi, [rip + aSFailedToAcqui]
	jmp .L2a545
.L2a526:
	lea rdi, [rip + aSFailedToRelea]
	lea rsi, [rip + aCxaGuardReleas_0]
	xor eax, eax
	.byte 0x67,0xe8,0xb4,0x82,0xfd,0xff
	ud2
.L2a53e:
	lea rdi, [rip + aSFailedToBroad]
.L2a545:
	lea rsi, [rip + aCxaGuardReleas_0]
	xor eax, eax
	.byte 0x67,0xe8,0x9c,0x82,0xfd,0xff
	ud2
	mov rdi, rax
	call __clang_call_terminate
	ud2
	.size __cxa_guard_release, . - __cxa_guard_release
.endif

.ifndef FROM_C___cxa_guard_abort
	.section .text.__cxa_guard_abort,"ax",@progbits
	.globl __cxa_guard_abort
	.type __cxa_guard_abort,@function
__cxa_guard_abort:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	lea rdi, [rip + data_672768]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	test eax, eax
	jne .L2a5b0
	mov r14b, byte ptr [rbx + 1]
	mov byte ptr [rbx + 1], 0
	lea rdi, [rip + data_672768]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test eax, eax
	jne .L2a5b9
	test r14b, 4
	je .L2a5ab
	lea rdi, [rip + _ZN10__cxxabiv112_GLOBAL__N_112GlobalStaticINS0_13LibcppCondVarEE8instanceE]
	call qword ptr [rip + pthread_cond_broadcast_ptr]
	test eax, eax
	jne .L2a5d1
.L2a5ab:
	pop rbx
	pop r14
	pop rbp
	ret
.L2a5b0:
	lea rdi, [rip + aSFailedToAcqui]
	jmp .L2a5d8
.L2a5b9:
	lea rdi, [rip + aSFailedToRelea]
	lea rsi, [rip + aCxaGuardAbort_0]
	xor eax, eax
	.byte 0x67,0xe8,0x21,0x82,0xfd,0xff
	ud2
.L2a5d1:
	lea rdi, [rip + aSFailedToBroad]
.L2a5d8:
	lea rsi, [rip + aCxaGuardAbort_0]
	xor eax, eax
	.byte 0x67,0xe8,0x09,0x82,0xfd,0xff
	ud2
	mov rdi, rax
	call __clang_call_terminate
	ud2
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
	.size __cxa_guard_abort, . - __cxa_guard_abort
.endif

.ifndef FROM_C_main
	.section .text.main,"ax",@progbits
	.globl main
	.type main,@function
main:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 3616
	mov rax, qword ptr [rip + __stdoutp_ptr]
	xor esi, esi
	mov edx, 1
	xor ecx, ecx
	mov ebx, 1
	mov rdi, qword ptr [rax]
	call qword ptr [rip + setvbuf_ptr]
	mov r15, qword ptr [rip + signal_ptr]
	mov esi, 1
	mov edi, 13
	call r15
	lea rdi, [rip + kernel_rest]
	call qword ptr [rip + atexit_ptr]
	lea r14, [rip + rest_and_die]
	mov edi, 1
	mov rsi, r14
	call r15
	mov edi, 2
	mov rsi, r14
	call r15
	mov edi, 3
	mov rsi, r14
	call r15
	mov edi, 4
	mov rsi, r14
	call r15
	mov edi, 6
	mov rsi, r14
	call r15
	mov edi, 8
	mov rsi, r14
	call r15
	mov edi, 10
	mov rsi, r14
	call r15
	mov edi, 11
	mov rsi, r14
	call r15
	mov edi, 15
	mov rsi, r14
	call r15
	mov edi, 2
	mov esi, 1
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	test eax, eax
	js .L36b25
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rsp + 176]
	mov edi, eax
	mov edx, 16
	mov r14d, eax
	vmovdqa xmmword ptr [rsp + 176], xmm0
	mov byte ptr [rsp + 177], 2
	mov word ptr [rsp + 178], 4381
	mov dword ptr [rsp + 180], 16777343
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L36b13
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	lea rsi, [rsp + 176]
	mov edi, r14d
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L36b13
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	lea rsi, [rsp + 176]
	mov edi, r14d
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L36b13
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	lea rsi, [rsp + 176]
	mov edi, r14d
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L36b13
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	lea rsi, [rsp + 176]
	mov edi, r14d
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L36b13
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	lea rsi, [rsp + 176]
	mov edi, r14d
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L36b13
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	lea rsi, [rsp + 176]
	mov edi, r14d
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L36b13
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	lea rsi, [rsp + 176]
	mov edi, r14d
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L36b13
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	lea rsi, [rsp + 176]
	mov edi, r14d
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L36b13
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	lea rsi, [rsp + 176]
	mov edi, r14d
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L36b13
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	jmp .L36b25
.L36b13:
	mov edi, r14d
	mov esi, 1
	.byte 0xff, 0x15, 0xf, 0x8d, 9, 0
	test eax, eax
	je .L36b38
.L36b25:
	lea rdi, [rip + aAlreadyRunning]
	xor eax, eax
	call notice
	jmp .L3a82d
.L36b38:
	lea rdi, [rip + aGoodloaderElf]
	call qword ptr [rip + sceKernelSetProcessName_ptr]
	mov r14, qword ptr [rip + strchr_ptr]
	mov r15, qword ptr [rip + mkdir_ptr]
	mov cl, 1
	lea r13, [rsp + 176]
	xor eax, eax
	jmp .L36b85
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L36b70:
	test byte ptr [rsp + 44], 1
	mov eax, 1
	mov ecx, 0
	je .L36d5f
.L36b85:
	lea rdx, [rip + kKinds]
	mov dword ptr [rsp + 44], ecx
	mov rbx, qword ptr [rip + snprintf_ptr]
	lea r12, [rsp + 1504]
	mov esi, 128
	mov rcx, qword ptr [rdx + 8*rax]
	mov rdi, r12
	lea rdx, [rip + aDataLeonidaMod]
	xor eax, eax
	mov qword ptr [rsp + 48], rcx
	call rbx
	mov esi, 256
	mov rdi, r13
	lea rdx, [rip + aS_1]
	mov rcx, r12
	xor eax, eax
	call rbx
	lea rdi, [rsp + 177]
	mov esi, 47
	call r14
	test rax, rax
	je .L36c17
	mov rbx, rax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L36bf0:
	mov rdi, r13
	mov esi, 511
	mov byte ptr [rbx], 0
	call r15
	mov byte ptr [rbx], 47
	inc rbx
	mov esi, 47
	mov rdi, rbx
	call r14
	mov rbx, rax
	test rax, rax
	jne .L36bf0
.L36c17:
	mov rdi, r13
	mov esi, 511
	call r15
	mov rcx, qword ptr [rsp + 48]
	lea rbx, [rsp + 1504]
	mov esi, 128
	lea rdx, [rip + aDataLeonidaMod_0]
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	vpxor xmm0, xmm0, xmm0
	mov rdi, rbx
	lea rsi, [rip + modes]
	vmovdqu ymmword ptr [rsp + 240], ymm0
	vmovdqu ymmword ptr [rsp + 208], ymm0
	vmovdqu ymmword ptr [rsp + 176], ymm0
	vzeroupper
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	.byte 0x0f,0x84,0x7f,0x00,0x00,0x00
	mov rdi, r13
	mov esi, 96
	mov rdx, rax
	mov r12, rax
	call qword ptr [rip + fgets_ptr]
	xor ebx, ebx
	test rax, rax
	je .L36ce3
	mov rax, qword ptr [rsp + 176]
	mov rsi, qword ptr [rsp + 179]
	movabs rcx, 7233184850426949447
	movabs rdx, 2338042638364527716
	xor rax, rcx
	xor rsi, rdx
	or rsi, rax
	jne .L36ce3
	mov rdi, r13
	lea rsi, [rip + needle]
	call qword ptr [rip + strstr_ptr]
	xor ebx, ebx
	test rax, rax
	setne bl
.L36ce3:
	mov rdi, r12
	call qword ptr [rip + fclose_ptr]
	test ebx, ebx
	jne .L36d16
	jmp .L36b70
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	call qword ptr [rip + __error_ptr]
	xor ebx, ebx
	cmp dword ptr [rax], 2
	sete bl
	test ebx, ebx
	je .L36b70
.L36d16:
	lea rdi, [rsp + 1504]
	lea rsi, [rip + aWb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L36b70
	mov esi, 1453
	mov edx, 1
	lea rdi, [rip + kReadme]
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fwrite_ptr]
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	jmp .L36b70
.L36d5f:
	vmovups ymm0, ymmword ptr [rip + data_d7084]
	vmovups ymm1, ymmword ptr [rip + block_d7074]
	lea rdi, [rsp + 177]
	mov esi, 47
	vmovups ymmword ptr [rsp + 192], ymm0
	vmovups ymmword ptr [rsp + 176], ymm1
	vzeroupper
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L36dd7
	mov rbx, rax
	lea r12, [rsp + 176]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L36db0:
	mov rdi, r12
	mov esi, 511
	mov byte ptr [rbx], 0
	call r15
	mov byte ptr [rbx], 47
	inc rbx
	mov esi, 47
	mov rdi, rbx
	call r14
	mov rbx, rax
	test rax, rax
	jne .L36db0
.L36dd7:
	lea rdi, [rsp + 176]
	mov esi, 511
	call qword ptr [rip + mkdir_ptr]
	vmovdqu xmm0, xmmword ptr [rip + data_d310b]
	vmovdqu xmm1, xmmword ptr [rip + block_d30fd]
	lea rdi, [rsp + 177]
	mov esi, 47
	vmovdqu xmmword ptr [rsp + 190], xmm0
	vmovdqa xmmword ptr [rsp + 176], xmm1
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L36e57
	mov rbx, rax
	lea r12, [rsp + 176]
	nop
.L36e30:
	mov rdi, r12
	mov esi, 511
	mov byte ptr [rbx], 0
	call r15
	mov byte ptr [rbx], 47
	inc rbx
	mov esi, 47
	mov rdi, rbx
	call r14
	mov rbx, rax
	test rax, rax
	jne .L36e30
.L36e57:
	lea r12, [rsp + 176]
	mov esi, 511
	mov rdi, r12
	call qword ptr [rip + mkdir_ptr]
	.byte 0x67,0xe8,0x2d,0x3e,0x06,0x00
	mov esi, eax
	lea rdi, [rip + aGoodloader01Gp]
	xor eax, eax
	xor r14d, r14d
	call say
	lea rbx, [rip + g_say_lock]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + g_say_all]
	mov esi, 1
	call say_write
	lea rdi, [rip + data_672e38]
	xor esi, esi
	call say_write
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdi, [rip + kPrepareHooks]
	lea rsi, [rip + aDataLeonidaMod_1]
	.byte 0x67,0xe8,0xfe,0x3e,0x05,0x00
	lea rax, [rip + prepare_refused]
	mov edi, 4294967295
	mov qword ptr [rip + g_loose_refused], rax
	call find_game
	test eax, eax
	jns .L36f08
	call list_mods
	lea rdi, [rip + aVersion01IsRea]
	lea rsi, [rip + tell_needs_text]
	xor eax, eax
	call notice
.L36f08:
	call qword ptr [rip + getpid_ptr]
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x78,0x5d,0x06,0x00
	mov qword ptr [rip + g_own_authid], rax
	test rax, rax
	je .L36f3c
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0xbd,0x5e,0x06,0x00
	xor r14d, r14d
	test eax, eax
	sete r14b
.L36f3c:
	lea rdi, [rip + aWaitingForTheG]
	xor eax, eax
	mov dword ptr [rip + g_own_known], r14d
	call say
	lea rbx, [rip + g_say_lock]
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + g_say_all]
	mov esi, 1
	call say_write
	lea rdi, [rip + data_672e38]
	xor esi, esi
	call say_write
	mov rdi, rbx
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	mov r14, qword ptr [rip + unlink_ptr]
	lea rbx, [rip + aDataLeonidaMod_2]
	mov rdi, rbx
	call r14
	mov rdi, rbx
	call r14
	test eax, eax
	je .L3a7de
	lea rax, [rip + data_664578]
	vpbroadcastd xmm0, dword ptr [rip + int_da7d0]
	vpbroadcastd ymm1, dword ptr [rip + int_da7d0]
	mov r15d, 4294967295
	mov dword ptr [rsp + 44], 4294967295
	mov dword ptr [rsp + 84], 4294967295
	mov dword ptr [rsp + 60], 4294967295
	mov dword ptr [rsp + 116], 0
	mov dword ptr [rsp + 108], 0
	mov rax, qword ptr [rax]
	mov qword ptr [rsp + 168], rax
	vmovdqa xmmword ptr [rsp + 1488], xmm0
	vmovdqa ymmword ptr [rsp + 2016], ymm1
	jmp .L3703d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37020:
	mov dword ptr [rsp + 44], r13d
.L37025:
	lea rdi, [rip + aDataLeonidaMod_2]
	call qword ptr [rip + unlink_ptr]
	mov r15d, r13d
	test eax, eax
	je .L3a7c5
.L3703d:
	mov edi, 4
	mov rsi, r12
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov r14, qword ptr [rsp + 176]
	mov rbx, qword ptr [rsp + 184]
	mov edi, r15d
	call find_game
	mov r13d, eax
	test r15d, r15d
	jle .L37090
	test r13d, r13d
	jg .L37090
	mov dl, 1
	cmp r13d, -2
	jne .L370d0
	mov r13d, r15d
	jmp .L37c36
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37090:
	mov rdx, rbx
	movabs rax, 4835703278458516699
	imul rcx, r14, 1000
	mulx rax, rax, rax
	shr rax, 18
	add rcx, rax
	test r13d, r13d
	mov eax, 4294967295
	mov qword ptr [rsp + 72], rcx
	cmovle r13d, eax
	jmp .L3712d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L370d0:
	mov edi, 4
	mov rsi, r12
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 176], 1000
	mulx rcx, rcx, qword ptr [rsp + 184]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rsp + 72], rcx
	call kernel_rest
	mov edi, 250000
	call qword ptr [rip + usleep_ptr]
	mov edi, r15d
	call find_game
	mov r13d, eax
	test eax, eax
	jle .L371b3
.L3712d:
	mov dword ptr [rsp + 48], r13d
	cmp r13d, r15d
	sete dl
	je .L37c1a
	cmp dword ptr [rip + g_run], 0
	mov byte ptr [rsp + 64], dl
	je .L37bd4
	vmovdqu xmm0, xmmword ptr [rip + block_cfdb0]
	mov edi, dword ptr [rip + fd]
	mov r8d, 4294967295
	vmovdqa xmmword ptr [rsp + 1504], xmm0
	test edi, edi
	js .L37200
	xor esi, esi
	xor edx, edx
	lea rcx, [rsp + 176]
	mov r8d, 1
	lea r9, [rsp + 1504]
	call qword ptr [rip + kevent_ptr]
	cmp eax, 1
	jne .L371f9
	cmp dword ptr [rsp + 188], 0
	mov r8d, 4294967295
	jns .L37200
	mov r8d, dword ptr [rsp + 192]
	jmp .L37200
.L371b3:
	cmp r13d, -2
	jne .L371c3
	mov r13d, r15d
	mov dl, 1
	jmp .L37c36
.L371c3:
	call kernel_rest
	mov edi, 250000
	call qword ptr [rip + usleep_ptr]
	mov edi, r15d
	call find_game
	mov r13d, eax
	test eax, eax
	jg .L3712d
	cmp r13d, -2
	mov r13d, 4294967295
	cmove r13d, r15d
	jmp .L3712d
.L371f9:
	mov r8d, 4294967295
	nop
.L37200:
	mov r9, qword ptr [rip + long_670270]
	test r9, r9
	je .L37258
	cmp dword ptr [rip + block_6702d8], 0
	je .L3725c
	cmp dword ptr [rip + int_6702b0], 0
	jne .L3723d
	mov rcx, qword ptr [rip + long_670298]
	xor eax, eax
	test rcx, rcx
	je .L37272
	mov rdx, qword ptr [rsp + 72]
	sub rdx, rcx
	cmp rdx, 5000
	ja .L37272
.L3723d:
	mov rcx, qword ptr [rip + long_670280]
	mov eax, 3000
	add rcx, rax
	cmp qword ptr [rip + long_670290], rcx
	setbe al
	jmp .L37272
.L37258:
	xor eax, eax
	jmp .L37272
.L3725c:
	mov rcx, qword ptr [rsp + 72]
	sub rcx, qword ptr [rip + long_670280]
	cmp rcx, 3001
	setae al
.L37272:
	mov rdi, qword ptr [rsp + 72]
	sub rdi, qword ptr [rip + long_670278]
	mov esi, dword ptr [rip + block_6702b8]
	mov dword ptr [rsp + 136], eax
	test esi, esi
	jne .L37295
	mov esi, dword ptr [rip + data_6702bc]
.L37295:
	mov rdx, rdi
	movabs rax, 2361183241434822607
	shr rdx, 3
	mulx rax, rax, rax
	movzx edx, byte ptr [rip + data_6702c4]
	mov qword ptr [rsp + 152], rsi
	mov qword ptr [rsp + 88], rdi
	mov qword ptr [rsp + 128], rax
	dec edx
	cmp edx, 31
	ja .L373eb
	mov ecx, dword ptr [rip + g_code_count]
	test ecx, ecx
	jle .L373eb
	mov edx, edx
	lea rax, [rip + g_run]
	lea rsi, [rip + data_6b2f31]
	xor edi, edi
	mov qword ptr [rsp + 144], r9
	mov dword ptr [rsp + 112], r8d
	lea rdx, [rdx + 2*rdx]
	shl rdx, 6
	lea rdx, [rdx + rax + 432]
	nop
.L37310:
	imul r8, rdi, 100
	lea rax, [rip + data_6b2f30]
	xor r9d, r9d
	movzx r13d, byte ptr [r8 + rax]
	test r13b, r13b
	je .L37390
	mov r11, rsi
	mov r10, rdx
	.byte 0x66,0x90
.L37330:
	mov r14d, r13d
	lea eax, [r13 - 65]
	movzx ebx, r13b
	mov r12d, 47
	or r14b, 32
	cmp r13b, 92
	cmove ebx, r12d
	cmp al, 26
	movzx eax, byte ptr [r10]
	movzx r13d, r14b
	cmovae r13d, ebx
	mov r14d, eax
	lea ebx, [rax - 65]
	or r14b, 32
	cmp al, 92
	cmove eax, r12d
	cmp bl, 26
	movzx ebx, r14b
	cmovae ebx, eax
	cmp r13b, bl
	jne .L373a0
	movzx r13d, byte ptr [r11]
	inc r10
	inc r11
	test r13b, r13b
	jne .L37330
	jmp .L373a4
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L37390:
	mov r10, rdx
	jmp .L373a4
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L373a0:
	movzx r9d, r13b
.L373a4:
	movzx eax, byte ptr [r10]
	mov ebx, 47
	mov r11d, eax
	lea r10d, [rax - 65]
	or r11b, 32
	cmp al, 92
	cmove eax, ebx
	cmp r10b, 26
	movzx r10d, r11b
	cmovae r10d, eax
	movzx eax, r10b
	cmp r9d, eax
	je .L373f4
	inc rdi
	add rsi, 100
	cmp rdi, rcx
	jne .L37310
	xor eax, eax
	mov qword ptr [rsp + 120], rax
	jmp .L37416
.L373eb:
	xor eax, eax
	mov qword ptr [rsp + 120], rax
	jmp .L37430
.L373f4:
	lea rax, [rip + data_6b2f30]
	movsxd rax, dword ptr [r8 + rax + 96]
	imul rcx, rax, 664
	lea rax, [rip + g_mods]
	add rcx, rax
	mov qword ptr [rsp + 120], rcx
.L37416:
	mov rdi, qword ptr [rsp + 88]
	mov rsi, qword ptr [rsp + 152]
	mov r8d, dword ptr [rsp + 112]
	mov r9, qword ptr [rsp + 144]
.L37430:
	movzx edx, sil
	dec edx
	cmp edx, 31
	ja .L37556
	mov ecx, dword ptr [rip + g_code_count]
	test ecx, ecx
	jle .L37556
	mov eax, edx
	lea rdx, [rip + g_run]
	lea rsi, [rip + data_6b2f31]
	xor edi, edi
	mov qword ptr [rsp + 144], r9
	mov dword ptr [rsp + 112], r8d
	lea rax, [rax + 2*rax]
	shl rax, 6
	lea rdx, [rax + rdx + 432]
	.byte 0x0f,0x1f,0x40,0x00
.L37480:
	imul r8, rdi, 100
	lea rax, [rip + data_6b2f30]
	xor r9d, r9d
	movzx r13d, byte ptr [r8 + rax]
	test r13b, r13b
	je .L37500
	mov r11, rsi
	mov r10, rdx
	.byte 0x66,0x90
.L374a0:
	mov ebx, r13d
	lea eax, [r13 - 65]
	movzx r14d, r13b
	mov r12d, 47
	or bl, 32
	cmp r13b, 92
	cmove r14d, r12d
	cmp al, 26
	movzx eax, byte ptr [r10]
	movzx r13d, bl
	cmovae r13d, r14d
	mov r14d, eax
	lea ebx, [rax - 65]
	or r14b, 32
	cmp al, 92
	cmove eax, r12d
	cmp bl, 26
	movzx ebx, r14b
	cmovae ebx, eax
	cmp r13b, bl
	jne .L37510
	movzx r13d, byte ptr [r11]
	inc r10
	inc r11
	test r13b, r13b
	jne .L374a0
	jmp .L37514
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L37500:
	mov r10, rdx
	jmp .L37514
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37510:
	movzx r9d, r13b
.L37514:
	movzx eax, byte ptr [r10]
	mov ebx, 47
	mov r11d, eax
	lea r10d, [rax - 65]
	or r11b, 32
	cmp al, 92
	cmove eax, ebx
	cmp r10b, 26
	movzx r10d, r11b
	cmovae r10d, eax
	movzx eax, r10b
	cmp r9d, eax
	je .L3755a
	inc rdi
	add rsi, 100
	cmp rdi, rcx
	jne .L37480
	xor ebx, ebx
	jmp .L37577
.L37556:
	xor ebx, ebx
	jmp .L37589
.L3755a:
	lea rax, [rip + data_6b2f30]
	movsxd rax, dword ptr [r8 + rax + 96]
	imul rbx, rax, 664
	lea rax, [rip + g_mods]
	add rbx, rax
.L37577:
	mov rdi, qword ptr [rsp + 88]
	mov r8d, dword ptr [rsp + 112]
	mov r9, qword ptr [rsp + 144]
.L37589:
	mov ecx, dword ptr [rip + int_6702a4]
	test r8d, r8d
	js .L375ba
	mov esi, r8d
	xor edx, edx
	and esi, 127
	cmp esi, 127
	je .L375af
	cmp r8d, 19
	mov eax, 0
	cmove esi, eax
	mov edx, esi
.L375af:
	cmp rdi, 60000
	jae .L375c8
	jmp .L375d2
.L375ba:
	mov edx, 9
	cmp rdi, 60000
	jb .L375d2
.L375c8:
	cmp ecx, 2
	jne .L375d2
.L375cd:
	xor r13d, r13d
	jmp .L375f5
.L375d2:
	xor eax, eax
	test ecx, ecx
	sete al
	cmp qword ptr [rsp + 120], 0
	lea r13d, [rax + rax + 1]
	mov eax, 3
	cmove r13d, eax
	test ecx, ecx
	je .L38ef1
.L375f5:
	vmovdqu ymm0, ymmword ptr [rip + block_dc1e0]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	test r8d, r8d
	js .L3764f
	mov eax, r8d
	shr r8d, 8
	lea rdx, [rip + aSignalD]
	lea rcx, [rip + aExitD]
	mov esi, 32
	lea rdi, [rsp + 176]
	and eax, 127
	test eax, eax
	cmovne r8d, eax
	cmove rdx, rcx
	xor eax, eax
	mov ecx, r8d
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov r9, qword ptr [rip + long_670270]
.L3764f:
	mov rdx, qword ptr [rsp + 128]
	shr rdx, 4
	test r9, r9
	je .L37721
	mov r8, qword ptr [rsp + 72]
	sub r8d, dword ptr [rip + long_670280]
	cmp byte ptr [rsp + 136], 0
	lea r9, [rip + data_d2228]
	lea rax, [rip + aUnderTheConsol]
	lea rcx, [rip + aAModIsNamed]
	lea rsi, [rip + aACleanEnd]
	mov r14, rdx
	cmovne r9, rax
	cmp dword ptr [rip + block_6702d8], 0
	lea rax, [rip + aAndItHasNeverA]
	cmove r9, rax
	cmp r13d, 1
	lea rax, [rip + aNoModIsNamed]
	cmove rax, rcx
	test r13d, r13d
	lea rcx, [rsp + 176]
	cmove rax, rsi
	xor edi, edi
	lea rsi, [rip + aTheGameEndedUS]
	mov qword ptr [rsp], rax
	xor eax, eax
	vzeroupper
	call say_for
	cmp r13d, 2
	je .L37745
.L376e8:
	cmp r13d, 1
	jne .L3783b
	cmp dword ptr [rip + int_6702a4], 2
	mov rdi, qword ptr [rsp + 120]
	lea rsi, [rip + aClosedTheGame]
	lea rax, [rip + aEndedTheGameBy]
	lea rdx, [rip + data_670378]
	cmove rsi, rax
	call mod_crashed
	jmp .L378f5
.L37721:
	xor edi, edi
	lea rsi, [rip + aTheGameEndedUS_0]
	lea rcx, [rsp + 176]
	xor eax, eax
	mov r14, rdx
	vzeroupper
	call say_for
	cmp r13d, 2
	jne .L376e8
.L37745:
	mov rdi, rbx
	call suspected
	mov rdi, rbx
	mov ebx, eax
	lea rdx, [rip + aSuspectedTheGa]
	mov ecx, r14d
	xor eax, eax
	mov esi, dword ptr [rdi + 648]
	mov r12, rdi
	call mod_set
	mov rdx, qword ptr [rsp + 152]
	lea rcx, [rip + aAtWork]
	cmp edx, 2303
	ja .L37794
	shr edx, 8
	lea rax, [rip + data_dcbf8]
	movsxd rcx, dword ptr [rax + 4*rdx]
	add rcx, rax
.L37794:
	test ebx, ebx
	lea r8, [rip + aAndItIsNotTheF]
	lea rax, [rip + aItStaysOnIfTha]
	mov rdi, r12
	lea rsi, [rip + aSuspectedTheGa_0]
	mov edx, r14d
	cmove r8, rax
	xor eax, eax
	call say_for
	test ebx, ebx
	je .L377d6
	mov rdi, r12
	lea rsi, [rip + aClosedTheGame]
	lea rdx, [rip + aTheGameEndedTw]
	call mod_crashed
.L377d6:
	xor ecx, ecx
	test ebx, ebx
	lea rbx, [rsp + 1504]
	mov esi, 12
	lea rdx, [rip + aD]
	sete cl
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + g_suspects]
	mov rsi, r12
	mov rdx, rbx
	xor ecx, ecx
	call cfg_set
	or eax, dword ptr [rip + long_6b2ef8]
	jne .L378f5
	mov rsi, qword ptr [rip + g_suspects]
	mov rdx, qword ptr [rip + data_6b2ef0]
	lea rdi, [rip + aDataLeonidaMod_3]
	call replace_file
	jmp .L378f5
.L3783b:
	mov rax, qword ptr [rsp + 88]
	cmp r13d, 3
	jne .L378fa
	cmp rax, 59999
	ja .L378fa
	cmp qword ptr [rip + long_670270], 0
	je .L378fa
	lea r14, [rip + aNobody]
	mov rdi, r14
	call suspected
	lea rbx, [rsp + 1504]
	lea ecx, [rax + 1]
	mov esi, 12
	lea rdx, [rip + aD]
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + g_suspects]
	mov rsi, r14
	mov rdx, rbx
	xor ecx, ecx
	call cfg_set
	or eax, dword ptr [rip + long_6b2ef8]
	jne .L378cb
	mov rsi, qword ptr [rip + g_suspects]
	mov rdx, qword ptr [rip + data_6b2ef0]
	lea rdi, [rip + aDataLeonidaMod_3]
	call replace_file
.L378cb:
	lea rdi, [rip + aNobody]
	call suspected
	cmp eax, 2
	lea rsi, [rip + aNotForTheFirst]
	lea rax, [rip + aIfTheGameEndsL]
	cmovl rsi, rax
	xor edi, edi
	xor eax, eax
	call say_for
.L378f5:
	mov rax, qword ptr [rsp + 88]
.L378fa:
	test r13d, r13d
	je .L37907
	cmp rax, 60000
	jb .L37944
.L37907:
	lea rdi, [rip + aNobody]
	call suspected
	mov rdi, qword ptr [rip + g_suspects]
	call qword ptr [rip + free_ptr]
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + aDataLeonidaMod_3]
	mov qword ptr [rip + long_6b2ef8], 0
	vmovdqu xmmword ptr [rip + g_suspects], xmm0
	call qword ptr [rip + unlink_ptr]
.L37944:
	vmovdqa xmm2, xmmword ptr [rsp + 1488]
	vmovdqa ymm3, ymmword ptr [rsp + 2016]
	xor eax, eax
	test r13d, r13d
	lea r8, [rip + g_mods]
	sete al
	mov dword ptr [rip + g_ended_well], eax
	mov eax, dword ptr [rip + int_6a0748]
	test eax, eax
	jle .L37b10
	cmp eax, 8
	jae .L37985
	xor ecx, ecx
	jmp .L388a4
.L37985:
	mov ecx, 7171
	xor esi, esi
	bextr edx, eax, ecx
	mov ecx, eax
	imul rdx, rdx, 5312
	and ecx, 2147483640
	jmp .L379c0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L379b0:
	add rsi, 5312
	cmp rdx, rsi
	je .L37b02
.L379c0:
	vmovd xmm0, dword ptr [rsi + r8 + 648]
	vpinsrd xmm0, xmm0, dword ptr [rsi + r8 + 1312], 1
	vpinsrd xmm0, xmm0, dword ptr [rsi + r8 + 1976], 2
	vpinsrd xmm0, xmm0, dword ptr [rsi + r8 + 2640], 3
	vpcmpeqd xmm1, xmm0, xmm2
	vmovd edi, xmm1
	test dil, 1
	je .L37a05
	mov dword ptr [rsi + r8 + 648], 0
.L37a05:
	vmovd xmm1, dword ptr [rsi + r8 + 3304]
	vpinsrd xmm1, xmm1, dword ptr [rsi + r8 + 3968], 1
	vpinsrd xmm1, xmm1, dword ptr [rsi + r8 + 4632], 2
	vpinsrd xmm1, xmm1, dword ptr [rsi + r8 + 5296], 3
	vinserti128 ymm0, ymm0, xmm1, 1
	vpcmpeqd xmm1, xmm0, xmm2
	vpextrb edi, xmm1, 4
	test dil, 1
	je .L37a52
	mov dword ptr [rsi + r8 + 1312], 0
.L37a52:
	vpshufd xmm1, xmm0, 170
	vpcmpeqd xmm1, xmm1, xmm2
	vpextrb edi, xmm1, 4
	test dil, 1
	je .L37a73
	mov dword ptr [rsi + r8 + 1976], 0
.L37a73:
	vpcmpeqd xmm1, xmm0, xmm2
	vpextrb edi, xmm1, 12
	test dil, 1
	je .L37a8f
	mov dword ptr [rsi + r8 + 2640], 0
.L37a8f:
	vpcmpeqd ymm0, ymm0, ymm3
	vextracti128 xmm0, ymm0, 1
	vpextrb edi, xmm0, 0
	test dil, 1
	je .L37ab1
	mov dword ptr [rsi + r8 + 3304], 0
.L37ab1:
	vpextrb edi, xmm0, 4
	test dil, 1
	je .L37ac9
	mov dword ptr [rsi + r8 + 3968], 0
.L37ac9:
	vpextrb edi, xmm0, 8
	test dil, 1
	je .L37ae1
	mov dword ptr [rsi + r8 + 4632], 0
.L37ae1:
	vpextrb edi, xmm0, 12
	test dil, 1
	je .L379b0
	mov dword ptr [rsi + r8 + 5296], 0
	jmp .L379b0
.L37b02:
	cmp rcx, rax
	jne .L388a4
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L37b10:
	lea rdi, [rip + aNobody]
	mov dword ptr [rip + int_6a0768], 0
	vzeroupper
	call suspected
	mov r13d, dword ptr [rip + int_6a0748]
	test r13d, r13d
	jle .L37bc0
	mov ebx, eax
	lea r12, [rip + s1]
	xor r14d, r14d
	jmp .L37b82
.L37b47:
	lea rdi, [r12 - 352]
	xor esi, esi
	lea rdx, [rip + aS_1]
	lea rcx, [rip + mods_wait_kWhy]
	xor eax, eax
	call mod_set
	mov r13d, dword ptr [rip + int_6a0748]
	nop dword ptr [rax]
.L37b70:
	inc r14
	movsxd rax, r13d
	add r12, 664
	cmp r14, rax
	jge .L37bc0
.L37b82:
	cmp dword ptr [r12 + 296], 0
	jne .L37b70
	cmp dword ptr [r12 + 304], 0
	je .L37b70
	cmp ebx, 2
	jge .L37b47
	mov rdi, r12
	lea rsi, [rip + mods_wait_kWhy]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .L37b70
	mov byte ptr [r12], 0
	jmp .L37b70
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37bc0:
	call state_write
	mov r13d, dword ptr [rsp + 48]
	mov dword ptr [rip + g_run], 0
.L37bd4:
	mov edi, 4
	lea rsi, [rsp + 176]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 176], 1000
	mulx rcx, rcx, qword ptr [rsp + 184]
	movzx edx, byte ptr [rsp + 64]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rip + g_born], rcx
.L37c1a:
	test r13d, r13d
	js .L385b0
	mov ecx, dword ptr [rsp + 108]
	cmp r13d, r15d
	mov eax, 0
	cmovne ecx, eax
	mov dword ptr [rsp + 108], ecx
.L37c36:
	mov edi, dword ptr [rsp + 84]
	mov r15, qword ptr [rip + clock_gettime_ptr]
	mov dword ptr [rsp + 48], r13d
	cmp r13d, edi
	jne .L38540
	xor esi, esi
	xor r14d, r14d
	call watch
	lea r12, [rsp + 176]
.L37c61:
	mov eax, dword ptr [rsp + 60]
	mov ecx, dword ptr [rsp + 44]
.L37c69:
	mov dword ptr [rsp + 116], 0
	mov dword ptr [rsp + 60], eax
	test ecx, ecx
	jle .L38530
	cmp ecx, r13d
	jne .L38530
	xor ebx, ebx
	lea r15, [rip + g_index]
	mov dword ptr [rsp + 116], 0
	mov dword ptr [rsp + 128], 0
	mov dword ptr [rsp + 120], 0
	mov dword ptr [rsp + 88], 0
	jmp .L37cd6
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37cc0:
	lea eax, [rbx + 30]
	mov dword ptr [rsp + 120], eax
.L37cc7:
	add ebx, r14d
	cmp ebx, 2000
	jae .L37020
.L37cd6:
	cmp dword ptr [rip + wait_and_serve_busy], 0
	mov r14d, 10
	mov eax, 3
	cmovg r14d, eax
	call kernel_rest
	imul edi, r14d, 1000
	call qword ptr [rip + usleep_ptr]
	mov rsi, qword ptr [rip + g_reads]
	mov edi, r13d
	call serve_reads
	test eax, eax
	js .L37020
	mov ecx, dword ptr [rip + wait_and_serve_busy]
	mov edi, r13d
	mov r13, r12
	mov r12d, dword ptr [rsp + 88]
	mov edx, 500
	mov dword ptr [rsp + 64], r14d
	sub ecx, r14d
	test eax, eax
	mov r14d, edi
	cmovne ecx, edx
	xor esi, esi
	cmp ebx, r12d
	setge sil
	mov dword ptr [rip + wait_and_serve_busy], ecx
	call watch
	cmp ebx, r12d
	mov r12, r13
	jl .L38304
	mov rsi, qword ptr [rip + g_watches]
	lea eax, [rbx + 400]
	mov dword ptr [rsp + 88], eax
	test rsi, rsi
	je .L38304
	vpxor xmm0, xmm0, xmm0
	mov ecx, 512
	mov edi, r14d
	mov rdx, r12
	mov r13d, r14d
	vmovdqu ymmword ptr [rsp + 656], ymm0
	vmovdqu ymmword ptr [rsp + 624], ymm0
	vmovdqu ymmword ptr [rsp + 592], ymm0
	vmovdqu ymmword ptr [rsp + 560], ymm0
	vmovdqu ymmword ptr [rsp + 528], ymm0
	vmovdqu ymmword ptr [rsp + 496], ymm0
	vmovdqu ymmword ptr [rsp + 464], ymm0
	vmovdqu ymmword ptr [rsp + 432], ymm0
	vmovdqu ymmword ptr [rsp + 400], ymm0
	vmovdqu ymmword ptr [rsp + 368], ymm0
	vmovdqu ymmword ptr [rsp + 336], ymm0
	vmovdqu ymmword ptr [rsp + 304], ymm0
	vmovdqu ymmword ptr [rsp + 272], ymm0
	vmovdqu ymmword ptr [rsp + 240], ymm0
	vmovdqu ymmword ptr [rsp + 208], ymm0
	vmovdqu ymmword ptr [rsp + 176], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x20,0x8e,0x06,0x00
	test eax, eax
	jne .L38ea8
	mov qword ptr [rsp + 136], rbx
	mov al, 1
	mov r13d, 4294967227
	mov r12d, 2147483579
	xor r14d, r14d
	xor ebx, ebx
	jmp .L37ebc
.L37e45:
	mov rax, qword ptr [rsp + 72]
	lea rdi, [rip + aWatchD0xLlxDoe]
	mov esi, ebx
	mov rdx, qword ptr [rax]
	xor eax, eax
	call say
.L37e5d:
	mov r15d, 3
.L37e63:
	mov rsi, qword ptr [rip + g_watches]
	mov edi, dword ptr [rsp + 48]
	mov ecx, 4
	lea rdx, [rsp + 1504]
	mov dword ptr [rsp + 1504], r15d
	add rsi, r14
	call mem_write
	test eax, eax
	movzx eax, byte ptr [rsp + 44]
	jne .L382e0
.L37e98:
	cmp rbx, 15
	lea rbx, [rbx + 1]
	setb al
	add r14, 32
	add r13d, -32
	add r12, -32
	cmp r14, 512
	je .L382e0
.L37ebc:
	cmp dword ptr [rsp + r14 + 176], 1
	jne .L37e98
	mov byte ptr [rsp + 44], al
	mov rax, qword ptr [rip + g_near]
	movzx esi, byte ptr [rip + g_only_data]
	lea rdx, [rsp + r14 + 184]
	lea rcx, [rsp + 2560]
	lea r15, [r14 + rax + 64]
	test sil, sil
	mov qword ptr [rsp + 2560], r15
	cmovne rcx, rdx
	mov rcx, qword ptr [rcx]
	mov qword ptr [rsp + 3072], rcx
	cmp sil, 1
	.byte 0x0f,0x85,0x7e,0x00,0x00,0x00
	cmp dword ptr [rsp + r14 + 180], 0
	je .L37f4d
	mov rax, qword ptr [rip + g_watches]
	mov edi, dword ptr [rsp + 48]
	mov r15, rdx
	mov ecx, 8
	lea rdx, [rsp + 3072]
	lea rsi, [r14 + rax + 24]
	call mem_write
	mov rdx, r15
	test eax, eax
	je .L38133
.L37f4d:
	mov rdx, qword ptr [rdx]
.L37f50:
	cmp dword ptr [rsp + r14 + 180], 0
	lea rcx, [rip + aCouldNotBeSet]
	lea rax, [rip + aNotOneOfTheScr]
	mov r15d, 3
	cmove rcx, rax
.L37f71:
	lea rdi, [rip + aWatchD0xLlxS]
	mov esi, ebx
	xor eax, eax
	call say
	jmp .L37e63
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	mov rsi, qword ptr [rdx]
	mov edi, dword ptr [rsp + 48]
	mov qword ptr [rsp + 72], rdx
	mov ecx, 6
	lea rdx, [rsp + 96]
	mov word ptr [rsp + 100], 0
	mov dword ptr [rsp + 96], 0
	.byte 0x67,0xe8,0x85,0x8c,0x06,0x00
	test eax, eax
	je .L3800b
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L37e45
	mov edi, eax
	mov r15d, eax
	.byte 0x67,0xe8,0xb3,0x4c,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L37e45
	mov edi, r15d
	.byte 0x67,0xe8,0x8a,0x4d,0x06,0x00
	mov edi, r15d
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x5a,0x4e,0x06,0x00
	jmp .L37e45
.L3800b:
	movzx edx, word ptr [rsp + 100]
	mov eax, dword ptr [rsp + 96]
	mov ecx, 3850979413
	xor eax, ecx
	xor edx, 22337
	or edx, eax
	je .L3805d
	movzx edx, word ptr [rsp + 100]
	mov eax, dword ptr [rsp + 96]
	mov ecx, 3850979413
	xor eax, ecx
	xor edx, 22081
	or edx, eax
	je .L3805d
	movzx edx, word ptr [rsp + 100]
	mov eax, dword ptr [rsp + 96]
	mov ecx, 3850979413
	xor eax, ecx
	xor edx, 20563
	or edx, eax
	jne .L37e45
.L3805d:
	vpbroadcastb ymm0, byte ptr [rip + byte_dc300]
	mov rcx, qword ptr [rsp + r14 + 184]
	mov rax, qword ptr [rip + g_near]
	lea rsi, [rsp + 1520]
	movzx edi, word ptr [rsp + 100]
	mov rdx, qword ptr [rsp + r14 + 192]
	mov r8d, dword ptr [rsp + 96]
	vmovdqu ymmword ptr [rsp + 1504], ymm0
	mov word ptr [rsi + 4], 0
	mov dword ptr [rsi], 9727
	mov rsi, rcx
	mov qword ptr [rsp + 1526], rdx
	mov dword ptr [rsp + 1504], r8d
	mov word ptr [rsp + 1508], di
	sub rsi, rax
	add rsi, r12
	shr rsi, 32
	jne .L3811b
	mov edx, ecx
	mov byte ptr [rsp + 1510], -23
	sub edx, eax
	sub rax, rcx
	movabs rcx, -4294967296
	add edx, r13d
	lea rax, [r14 + rax - 2147483573]
	mov dword ptr [rsp + 1511], edx
	cmp rax, rcx
	jb .L3811b
	mov edi, dword ptr [rsp + 48]
	mov ecx, 32
	mov rsi, r15
	lea rdx, [rsp + 1504]
	vzeroupper
	call mem_write
	test eax, eax
	je .L38178
.L3811b:
	lea rdi, [rip + aWatchDCouldNot]
	mov esi, ebx
	xor eax, eax
	vzeroupper
	call say
	jmp .L37e5d
.L38133:
	mov rsi, qword ptr [rip + g_near]
	mov rcx, qword ptr [rsp + r14 + 184]
	mov r8, qword ptr [rsp + r14 + 192]
	mov edi, dword ptr [rsp + 48]
	lea edx, [rbx + 2]
	call gate_add
	mov rdx, qword ptr [rsp + r14 + 184]
	test eax, eax
	jne .L37f50
	mov r15d, 2
	lea rcx, [rip + aSetInTheGate]
	jmp .L37f71
.L38178:
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	mov rsi, r15
	lea rdx, [rsp + 2048]
	vmovdqu ymmword ptr [rsp + 2048], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x9e,0x8a,0x06,0x00
	test eax, eax
	je .L381f2
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L3811b
	mov edi, eax
	mov r15d, eax
	.byte 0x67,0xe8,0xcc,0x4a,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L3811b
	mov edi, r15d
	.byte 0x67,0xe8,0xa3,0x4b,0x06,0x00
	mov edi, r15d
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x73,0x4c,0x06,0x00
	jmp .L3811b
.L381f2:
	vmovdqu ymm0, ymmword ptr [rsp + 2048]
	vpxor ymm0, ymm0, ymmword ptr [rsp + 1504]
	vptest ymm0, ymm0
	jne .L3811b
	mov rax, qword ptr [rip + g_watches]
	mov edi, dword ptr [rsp + 48]
	mov ecx, 8
	lea rdx, [rsp + 2560]
	lea rsi, [r14 + rax + 24]
	vzeroupper
	call mem_write
	test eax, eax
	jne .L3811b
	mov rax, qword ptr [rip + g_near]
	mov rsi, qword ptr [rsp + r14 + 184]
	mov edx, 2147483648
	lea rdi, [rip + aTargetOutOfRea]
	add rdx, r14
	mov rcx, rax
	sub rcx, rsi
	lea rcx, [rcx + rdx + 75]
	shr rcx, 32
	jne .L382a2
	mov edi, dword ptr [rsp + 48]
	sub eax, esi
	mov ecx, 5
	lea rdx, [rsp + 163]
	mov byte ptr [rsp + 163], -23
	lea eax, [r14 + rax + 75]
	mov dword ptr [rsp + 164], eax
	call mem_write
	lea rdi, [rip + aPatchFailed]
	test eax, eax
	je .L382ae
.L382a2:
	xor eax, eax
	call say
	jmp .L3811b
.L382ae:
	mov rax, qword ptr [rsp + 72]
	lea rdi, [rip + aWatchDSetAt0xL]
	mov esi, ebx
	mov rdx, qword ptr [rax]
	xor eax, eax
	call say
	mov r15d, 2
	jmp .L37e63
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L382e0:
	mov r14d, dword ptr [rsp + 48]
	mov rbx, qword ptr [rsp + 136]
	lea r12, [rsp + 176]
	lea r15, [rip + g_index]
	test al, 1
	jne .L39083
.L38304:
	mov r13d, r14d
	mov r14d, dword ptr [rsp + 64]
	cmp ebx, dword ptr [rsp + 128]
	jl .L384f9
	cmp dword ptr [rip + g_pak], 0
	lea eax, [rbx + 40]
	mov dword ptr [rsp + 128], eax
	js .L384f9
	mov rsi, qword ptr [rip + g_fetches]
	test rsi, rsi
	je .L384f9
	vpxor xmm0, xmm0, xmm0
	mov ecx, 128
	mov edi, r13d
	mov rdx, r12
	vmovdqu ymmword ptr [rsp + 272], ymm0
	vmovdqu ymmword ptr [rsp + 240], ymm0
	vmovdqu ymmword ptr [rsp + 208], ymm0
	vmovdqu ymmword ptr [rsp + 176], ymm0
	vzeroupper
	.byte 0x67,0xe8,0xc4,0x88,0x06,0x00
	test eax, eax
	jne .L38ea8
	mov cl, 1
	xor r12d, r12d
	mov qword ptr [rsp + 136], rbx
	jmp .L383e4
.L38393:
	mov r13d, dword ptr [rsp + 48]
.L38398:
	add rbx, qword ptr [rip + g_fetches]
	mov dword ptr [rsp + 1504], edx
	mov ecx, 4
	mov edi, r13d
	lea rdx, [rsp + 1504]
	mov rsi, rbx
	call mem_write
	movzx ecx, byte ptr [rsp + 72]
	test eax, eax
	jne .L384e0
.L383cb:
	cmp r12, 7
	lea rax, [r12 + 1]
	setb cl
	mov r12, rax
	cmp rax, 8
	je .L384e0
.L383e4:
	mov rbx, r12
	shl rbx, 4
	cmp dword ptr [rsp + rbx + 176], 1
	jne .L383cb
	mov eax, dword ptr [rsp + rbx + 180]
	mov edx, 3
	mov byte ptr [rsp + 72], cl
	cmp eax, dword ptr [rip + int_6e6638]
	jae .L38398
	lea rax, [rax + 2*rax]
	mov r13d, dword ptr [r15 + 8*rax + 28]
	cmp r13, 65536
	ja .L38393
	mov edx, dword ptr [rip + g_pak]
	mov r14d, dword ptr [r15 + 8*rax + 24]
	lea rcx, [r15 + 8*rax + 28]
	xor r15d, r15d
	mov qword ptr [rsp + 152], rcx
	mov dword ptr [rsp + 44], edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L38450:
	mov rdx, r13
	sub rdx, r15
	jbe .L38494
	mov edi, dword ptr [rsp + 44]
	lea rax, [rip + data_7b7390]
	lea rcx, [r15 + r14]
	lea rsi, [rax + r15]
	call qword ptr [rip + pread_ptr]
	add r15, rax
	test rax, rax
	jg .L38450
	mov r13d, dword ptr [rsp + 48]
	mov r14d, dword ptr [rsp + 64]
	lea r15, [rip + g_index]
	mov edx, 3
	jmp .L38398
.L38494:
	mov rax, qword ptr [rsp + 152]
	mov r13d, dword ptr [rsp + 48]
	mov rsi, qword ptr [rsp + rbx + 184]
	lea rdx, [rip + data_7b7390]
	mov ecx, dword ptr [rax]
	mov edi, r13d
	call mem_write
	mov r14d, dword ptr [rsp + 64]
	cmp eax, 1
	mov edx, 3
	lea r15, [rip + g_index]
	sbb edx, 0
	jmp .L38398
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L384e0:
	mov rbx, qword ptr [rsp + 136]
	lea r12, [rsp + 176]
	test cl, 1
	jne .L37020
.L384f9:
	cmp ebx, dword ptr [rsp + 120]
	jl .L37cc7
	mov edi, r13d
	xor esi, esi
	call serve_map
	test eax, eax
	je .L37cc0
	mov dword ptr [rsp + 44], r13d
	mov dword ptr [rsp + 116], 0
	jmp .L37025
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L38530:
	mov dword ptr [rsp + 44], ecx
	jmp .L38fd7
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L38540:
	mov ebx, dword ptr [rsp + 44]
	lea r12, [rsp + 176]
	cmp r13d, ebx
	jne .L3871f
	mov edi, ebx
	call print_log
	mov rsi, qword ptr [rip + base_glob]
	mov eax, 160
	mov ecx, 8
	mov edi, ebx
	lea rdx, [rsp + 96]
	mov qword ptr [rsp + 96], 0
	add rsi, rax
	.byte 0x67,0xe8,0xba,0x86,0x06,0x00
	test eax, eax
	je .L38bbf
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	jne .L38c74
	jmp .L38ca1
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L385b0:
	cmp dword ptr [rsp + 116], 0
	mov r15, qword ptr [rip + clock_gettime_ptr]
	lea r12, [rsp + 176]
	jne .L385ee
	mov edi, dword ptr [rip + data_671c34]
	test edi, edi
	js .L385d6
	call qword ptr [rip + close_ptr]
.L385d6:
	lea rdi, [rip + aNoGame]
	xor eax, eax
	mov dword ptr [rip + data_671c34], 4294967295
	call say
.L385ee:
	cmp dword ptr [rip + g_data_shown], 0
	je .L38f87
	lea rdi, [rip + aMntSandbox]
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L38e93
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L38f3a
	mov r15, rax
	xor r14d, r14d
	jmp .L38655
.L3862e:
	inc r14d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L38640:
	mov rdi, rbx
	call qword ptr [rip + readdir_ptr]
	mov r15, rax
	test rax, rax
	je .L38f3d
.L38655:
	add r15, 8
	mov edx, 4
	lea rsi, [rip + s2]
	mov rdi, r15
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .L38640
	mov esi, 1300
	mov rdi, r12
	lea rdx, [rip + aSSDataLeonidaM]
	lea rcx, [rip + aMntSandbox]
	mov r8, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	call box_ours
	test eax, eax
	je .L38640
	mov rdi, r12
	xor esi, esi
	.byte 0x67,0xe8,0x26,0x53,0x02,0x00
	test eax, eax
	jne .L3862e
	mov r13, qword ptr [rip + strlen_ptr]
	mov rdi, r15
	call r13
	mov r15, rax
	mov rdi, r12
	add r15, 13
	call r13
	cmp rax, r15
	jbe .L38715
	mov r13d, dword ptr [rsp + 48]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L386e0:
	mov rdi, r12
	call qword ptr [rip + rmdir_ptr]
	test eax, eax
	jne .L38640
	mov rdi, r12
	mov esi, 47
	call qword ptr [rip + strrchr_ptr]
	mov rdi, r12
	mov byte ptr [rax], 0
	call qword ptr [rip + strlen_ptr]
	cmp rax, r15
	ja .L386e0
	jmp .L38640
.L38715:
	mov r13d, dword ptr [rsp + 48]
	jmp .L38640
.L3871f:
	test dl, dl
	je .L388dd
	cmp qword ptr [rip + g_game], 0
	je .L388f9
	cmp dword ptr [rip + can_enter_seen_pid], r13d
	je .L38750
.L3873e:
	mov dword ptr [rip + can_enter_seen_pid], r13d
	mov qword ptr [rip + can_enter_since], 0
.L38750:
	mov rax, qword ptr [rip + g_game]
	mov edi, r13d
	mov rsi, qword ptr [rax + 376]
	call import_at
	mov r15, qword ptr [rip + clock_gettime_ptr]
	mov r14d, 1
	test rax, rax
	je .L37c61
	mov rax, qword ptr [rip + g_game]
	mov edi, r13d
	mov rsi, qword ptr [rax + 392]
	call import_at
	test rax, rax
	je .L37c61
	cmp byte ptr [rip + g_only_data], 1
	mov rax, qword ptr [rip + can_enter_since]
	jne .L387e9
	test rax, rax
	jne .L387e2
	mov edi, 4
	mov rsi, r12
	call r15
	movabs rdx, 4835703278458516699
	imul rcx, qword ptr [rsp + 176], 1000
	mulx rax, rax, qword ptr [rsp + 184]
	shr rax, 18
	add rax, rcx
.L387e2:
	mov qword ptr [rip + can_enter_since], rax
.L387e9:
	test rax, rax
	je .L38830
	mov edi, 4
	mov rsi, r12
	call r15
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 176], 1000
	mulx rcx, rcx, qword ptr [rsp + 184]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + can_enter_since]
	cmp rcx, 499
	ja .L38876
.L38830:
	mov edi, 4
	mov rsi, r12
	call r15
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 176], 1000
	mulx rcx, rcx, qword ptr [rsp + 184]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + g_born]
	cmp rcx, 6000
	jb .L37c61
.L38876:
	mov edi, r13d
	mov qword ptr [rip + base_glob], 0
	call install
	mov ebx, eax
	cmp eax, -2
	je .L39280
	test ebx, ebx
	jne .L39285
	mov ecx, r13d
	jmp .L392cd
.L388a4:
	sub rax, rcx
	imul rcx, rcx, 664
	lea rcx, [rcx + r8 + 648]
	jmp .L388d0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L388c0:
	add rcx, 664
	dec rax
	je .L37b10
.L388d0:
	cmp dword ptr [rcx], 2
	jne .L388c0
	mov dword ptr [rcx], 0
	jmp .L388c0
.L388dd:
	lea rdi, [rip + aNewGamePidD]
	mov esi, r13d
	xor eax, eax
	call say
	mov qword ptr [rip + g_game], 0
.L388f9:
	call read_mode
	mov byte ptr [rip + g_only_data], 0
	mov dword ptr [rip + g_ours_count], 0
	mov qword ptr [rip + g_shift], 0
	mov dword ptr [rsp + 72], eax
	cmp eax, 13
	jne .L38e37
	mov r15b, 1
	xor eax, eax
	xor r14d, r14d
	lea rcx, [rip + kGames]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L38940:
	imul rbx, rax, 704
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov r13, rcx
	mov rdx, r12
	vmovdqu ymmword ptr [rsp + 176], ymm0
	mov rsi, qword ptr [rbx + rcx + 16]
	mov ecx, 32
	vzeroupper
	.byte 0x67,0xe8,0xcf,0x82,0x06,0x00
	test eax, eax
	je .L389c0
.L38975:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L389d7
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x02,0x43,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L389d7
	mov edi, ebx
	.byte 0x67,0xe8,0xde,0x43,0x06,0x00
	mov edi, ebx
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0xaf,0x44,0x06,0x00
	jmp .L389d7
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L389c0:
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vpxor ymm0, ymm0, ymmword ptr [rbx + r13 + 24]
	vptest ymm0, ymm0
	je .L389f8
.L389d7:
	lea rcx, [rip + kGames]
.L389de:
	mov eax, 1
	test r15b, 1
	mov r15d, 0
	jne .L38940
	jmp .L38deb
.L389f8:
	lea r13, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	mov rdx, r12
	mov rsi, qword ptr [rbx + r13 + 56]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x1a,0x82,0x06,0x00
	test eax, eax
	jne .L38975
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vpxor ymm0, ymm0, ymmword ptr [rbx + r13 + 64]
	vptest ymm0, ymm0
	jne .L389d7
	lea r13, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	mov rdx, r12
	mov rsi, qword ptr [rbx + r13 + 96]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	vzeroupper
	.byte 0x67,0xe8,0xcd,0x81,0x06,0x00
	test eax, eax
	jne .L38975
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vpxor ymm0, ymm0, ymmword ptr [rbx + r13 + 104]
	vptest ymm0, ymm0
	jne .L389d7
	lea r13, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	mov rdx, r12
	mov rsi, qword ptr [rbx + r13 + 136]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x79,0x81,0x06,0x00
	test eax, eax
	jne .L38975
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vpxor ymm0, ymm0, ymmword ptr [rbx + r13 + 144]
	vptest ymm0, ymm0
	jne .L389d7
	lea r13, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	mov rdx, r12
	mov rsi, qword ptr [rbx + r13 + 176]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x22,0x81,0x06,0x00
	test eax, eax
	jne .L38975
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vpxor ymm0, ymm0, ymmword ptr [rbx + r13 + 184]
	vptest ymm0, ymm0
	jne .L389d7
	lea r13, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	mov rdx, r12
	mov rsi, qword ptr [rbx + r13 + 216]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	vzeroupper
	.byte 0x67,0xe8,0xcb,0x80,0x06,0x00
	test eax, eax
	jne .L38975
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vpxor ymm0, ymm0, ymmword ptr [rbx + r13 + 224]
	vptest ymm0, ymm0
	je .L38b9f
	mov rcx, r13
	jmp .L389de
.L38b9f:
	mov r13d, dword ptr [rsp + 48]
	test r14, r14
	jne .L38e37
	lea rcx, [rip + kGames]
	add rbx, rcx
	mov r14, rbx
	jmp .L389de
.L38bbf:
	mov r14, qword ptr [rsp + 96]
	test r14, r14
	je .L38ca1
	mov rbx, qword ptr [rip + base_glob]
	xor r13d, r13d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L38be0:
	lea rax, [rip + sync_files_at_t]
	mov edx, 2048
	xor esi, esi
	lea r15, [r14 + r13]
	lea r12, [rax + r13]
	mov rdi, r12
	call qword ptr [rip + memset_ptr]
	mov edi, dword ptr [rsp + 44]
	mov ecx, 2048
	mov rsi, r15
	mov rdx, r12
	.byte 0x67,0xe8,0x2c,0x80,0x06,0x00
	test eax, eax
	jne .L38c58
	lea rax, [r13 + 2048]
	cmp r13, 32768
	mov r13, rax
	jb .L38be0
	mov edi, dword ptr [rsp + 44]
	mov ecx, 4
	mov rsi, rbx
	lea rdx, [rsp + 1504]
	mov dword ptr [rsp + 1504], 0
	.byte 0x67,0xe8,0xf0,0x7f,0x06,0x00
	test eax, eax
	je .L391bb
.L38c58:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	mov r13d, dword ptr [rsp + 48]
	lea r12, [rsp + 176]
	je .L38ca1
.L38c74:
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x12,0x40,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L38ca1
	mov edi, ebx
	.byte 0x67,0xe8,0xee,0x40,0x06,0x00
	mov edi, ebx
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0xbf,0x41,0x06,0x00
.L38ca1:
	mov rsi, qword ptr [rip + base_glob]
	lea r14, [rip + mdbg_copyout]
	test rsi, rsi
	je .L38d5b
	mov ebx, dword ptr [rsp + 44]
	vpxor xmm0, xmm0, xmm0
	add rsi, 56
	mov ecx, 32
	mov rdx, r12
	vmovdqu ymmword ptr [rsp + 176], ymm0
	mov edi, ebx
	vzeroupper
	call r14
	test eax, eax
	jne .L38d1f
	mov rsi, qword ptr [rip + base_glob]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 24
	mov edi, ebx
	lea rdx, [rsp + 1504]
	mov qword ptr [rsp + 1520], 0
	vmovdqa xmmword ptr [rsp + 1504], xmm0
	add rsi, 112
	call r14
	test eax, eax
	je .L39090
.L38d1f:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L38d5b
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x58,0x3f,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L38d5b
	mov edi, ebx
	.byte 0x67,0xe8,0x34,0x40,0x06,0x00
	mov edi, ebx
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x05,0x41,0x06,0x00
.L38d5b:
	cmp byte ptr [rip + g_only_data], 1
	jne .L390f1
.L38d68:
	mov rax, qword ptr [rip + g_game]
	mov edi, dword ptr [rsp + 44]
	mov ecx, 8
	mov rdx, r12
	mov rsi, qword ptr [rax + 656]
	mov qword ptr [rsp + 176], 0
	vzeroupper
	call r14
	test eax, eax
	je .L39061
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	mov r15d, 1
	je .L39174
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0xd1,0x3e,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L39174
	mov edi, ebx
	.byte 0x67,0xe8,0xa9,0x3f,0x06,0x00
	mov edi, ebx
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x7a,0x40,0x06,0x00
	jmp .L39174
.L38deb:
	mov r13d, dword ptr [rsp + 48]
	mov qword ptr [rip + g_game], r14
	test r14, r14
	je .L38e42
	mov esi, 4194304
	mov edi, r13d
	vzeroupper
	call only_runs
	test eax, eax
	jne .L38e37
	mov rsi, qword ptr [r14 + 256]
	mov edi, r13d
	call only_runs
	test eax, eax
	jne .L38e37
	mov rsi, qword ptr [r14 + 16]
	mov edi, r13d
	call only_runs
	test eax, eax
	je .L3a584
.L38e37:
	mov qword ptr [rip + g_game], 0
.L38e42:
	mov edi, r13d
	xor esi, esi
	vzeroupper
	.byte 0x67,0xe8,0x40,0x3c,0x06,0x00
	mov r15, qword ptr [rip + clock_gettime_ptr]
	lea r12, [rax - 4194304]
	lea rdx, [rip + kGames]
	mov qword ptr [rsp + 64], rax
	cmp r12, 2143289343
	ja .L39e3a
	mov rax, qword ptr [rsp + 64]
	and eax, 16383
	jne .L39e3a
	mov r14b, 1
	xor eax, eax
	xor ebx, ebx
	jmp .L39998
.L38e93:
	xor r14d, r14d
	cmp dword ptr [rip + g_data_shown], 2
	je .L38f56
	jmp .L38f79
.L38ea8:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L37020
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0xcb,0x3d,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L37020
	mov edi, ebx
	.byte 0x67,0xe8,0xa3,0x3e,0x06,0x00
	mov edi, ebx
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x74,0x3f,0x06,0x00
	jmp .L37020
.L38ef1:
	test edx, edx
	je .L375cd
	cmp edx, 15
	je .L375cd
	cmp edx, 9
	mov r13d, 0
	sete al
	test byte ptr [rsp + 136], al
	jne .L375f5
	test rbx, rbx
	setne al
	cmp rdi, 60000
	setb cl
	and cl, al
	movzx r13d, cl
	xor r13d, 3
	jmp .L375f5
.L38f3a:
	xor r14d, r14d
.L38f3d:
	mov rdi, rbx
	call qword ptr [rip + closedir_ptr]
	mov r15, qword ptr [rip + clock_gettime_ptr]
	cmp dword ptr [rip + g_data_shown], 2
	jne .L38f79
.L38f56:
	test r14d, r14d
	lea rsi, [rip + aStillInUseTake]
	lea rax, [rip + aTakenAway]
	lea rdi, [rip + aTheModsFolderI]
	cmove rsi, rax
	xor eax, eax
	call say
.L38f79:
	xor eax, eax
	test r14d, r14d
	setne al
	mov dword ptr [rip + g_data_shown], eax
.L38f87:
	call switches_load
	mov rdi, r12
	call mod_roots
	mov ecx, dword ptr [rip + prepare_idle_wait]
	lea edx, [rcx - 1]
	mov dword ptr [rip + prepare_idle_wait], edx
	test ecx, ecx
	jg .L38fc8
	mov rdi, r12
	mov esi, eax
	mov edx, 1
	.byte 0x67,0xe8,0x09,0x21,0x05,0x00
	xor ecx, ecx
	cmp eax, 1
	setne cl
	lea eax, [rcx + 4*rcx]
	mov dword ptr [rip + prepare_idle_wait], eax
.L38fc8:
	inc dword ptr [rsp + 116]
	xor r14d, r14d
	mov dword ptr [rsp + 44], 4294967295
.L38fd7:
	xor ebx, ebx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L38fe0:
	call kernel_rest
	mov edi, 200000
	call qword ptr [rip + usleep_ptr]
	test r14d, r14d
	je .L3903b
	mov edi, 4
	mov rsi, r12
	call r15
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 176], 1000
	mulx rcx, rcx, qword ptr [rsp + 184]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + g_born]
	cmp rcx, 60000
	jb .L37025
.L3903b:
	mov edi, r13d
	call find_game
	cmp eax, r13d
	jne .L37025
	lea eax, [rbx + 200]
	cmp ebx, 1800
	mov ebx, eax
	jb .L38fe0
	jmp .L37025
.L39061:
	mov rcx, qword ptr [rip + g_game]
	mov rax, qword ptr [rsp + 176]
	xor r15d, r15d
	cmp rax, qword ptr [rcx + 664]
	setne r15b
	jmp .L39174
.L39083:
	mov r13d, r14d
	mov dword ptr [rsp + 44], r14d
	jmp .L37025
.L39090:
	mov rax, qword ptr [rip + __stdoutp_ptr]
	vmovdqa xmm0, xmmword ptr [rsp + 1504]
	mov rdx, qword ptr [rsp + 176]
	mov rcx, qword ptr [rsp + 184]
	mov r8, qword ptr [rsp + 192]
	mov r9, qword ptr [rsp + 200]
	lea rsi, [rip + aDbgInLluTickLl]
	mov rdi, qword ptr [rax]
	mov rax, qword ptr [rsp + 1520]
	mov qword ptr [rsp + 16], rax
	xor eax, eax
	vmovdqu xmmword ptr [rsp], xmm0
	call qword ptr [rip + fprintf_ptr]
	cmp byte ptr [rip + g_only_data], 1
	je .L38d68
.L390f1:
	mov rax, qword ptr [rip + g_game]
	mov edi, dword ptr [rsp + 44]
	mov ecx, 1
	mov rdx, r12
	mov rsi, qword ptr [rax + 256]
	mov byte ptr [rsp + 176], 0
	vzeroupper
	call r14
	mov ebx, eax
	test eax, eax
	je .L3915e
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L3915e
	mov edi, eax
	mov r15d, eax
	.byte 0x67,0xe8,0x57,0x3b,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L3915e
	mov edi, r15d
	.byte 0x67,0xe8,0x32,0x3c,0x06,0x00
	mov edi, r15d
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x02,0x3d,0x06,0x00
.L3915e:
	test ebx, ebx
	setne al
	cmp byte ptr [rsp + 176], -23
	sete cl
	or cl, al
	movzx r15d, cl
.L39174:
	mov eax, dword ptr [rsp + 60]
	mov ecx, dword ptr [rsp + 44]
	xor r14d, r14d
	test r15d, r15d
	jne .L391af
	mov r15, qword ptr [rip + clock_gettime_ptr]
	cmp eax, ecx
	je .L37c69
	lea rdi, [rip + aAnotherProgram]
	xor eax, eax
	xor r14d, r14d
	call say
	mov ecx, dword ptr [rsp + 44]
	mov eax, ecx
	jmp .L37c69
.L391af:
	mov r15, qword ptr [rip + clock_gettime_ptr]
	jmp .L37c69
.L391bb:
	cmp dword ptr [rsp + 1504], 1414744150
	mov r13d, dword ptr [rsp + 48]
	lea r12, [rsp + 176]
	jne .L38ca1
	mov edi, dword ptr [rsp + 44]
	call page_tables
	test rax, rax
	je .L3a484
	mov rax, qword ptr [rip + g_record]
	test rax, rax
	je .L3a484
	mov rcx, qword ptr [rsp + 168]
	mov edx, 16
	mov rsi, r12
	lea rdi, [rax + rcx - 12]
	.byte 0x67,0xe8,0x0a,0x2b,0x06,0x00
	test eax, eax
	jne .L3a484
	mov eax, dword ptr [rsp + 44]
	cmp dword ptr [rsp + 188], eax
	jne .L3a484
	cmp dword ptr [rip + g_record_odd], 0
	jne .L3925a
	cmp dword ptr [rsp + 184], 1
	jne .L3a484
	mov eax, dword ptr [rsp + 176]
	mov ecx, 8192
	and eax, ecx
	jne .L3a484
.L3925a:
	mov eax, 95
	lea rcx, [rip + sync_files_at_t]
.L39266:
	mov byte ptr [rax + rcx], 0
	add rax, 136
	cmp rax, 34911
	jne .L39266
	xor r15d, r15d
	jmp .L39324
.L39280:
	mov eax, r13d
	jmp .L3929c
.L39285:
	mov eax, dword ptr [rsp + 108]
	inc eax
	mov dword ptr [rsp + 108], eax
	cmp eax, 30
	mov eax, dword ptr [rsp + 84]
	je .L3a4bb
.L3929c:
	xor r14d, r14d
	cmp eax, r13d
	jne .L3994a
	cmp dword ptr [rsp + 108], 29
	jg .L3994a
	mov edi, r13d
	call find_game
	mov ecx, dword ptr [rsp + 44]
	mov dword ptr [rsp + 84], r13d
	cmp eax, r13d
	jne .L3a4b1
.L392cd:
	mov eax, dword ptr [rip + g_start]
	test eax, eax
	je .L3a777
	mov dword ptr [rsp + 44], ecx
	cmp eax, 2
	jne .L3a3c8
	lea rdi, [rip + aThisStartIsWit]
	xor eax, eax
	call notice
	jmp .L3a773
.L392fb:
	cmp dword ptr [rdi + r12 + 124], 0
	je .L39496
.L39307:
	mov r13d, dword ptr [rsp + 48]
	inc r15
	lea r12, [rsp + 176]
	cmp r15, 256
	je .L38ca1
.L39324:
	lea rax, [r15 + 2*r15]
	lea rcx, [rip + data_6bea80]
	lea rdi, [rip + sync_files_at_t]
	shl rax, 5
	cmp byte ptr [rax + rcx], 0
	lea r13, [rcx + rax]
	je .L39433
	mov rax, r15
	shl rax, 7
	lea rsi, [rax + 8*r15]
	add rsi, rdi
	mov rdi, r13
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	lea rdi, [rip + sync_files_at_t]
	test eax, eax
	je .L39433
	mov edx, 96
	mov rsi, r13
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L39427
	mov r12, -1
	lea rbx, [rip + byte_6b6308]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L393a0:
	cmp r12, 254
	je .L393d1
	mov edx, 96
	mov rdi, rbx
	mov rsi, r13
	call qword ptr [rip + strncmp_ptr]
	inc r12
	add rbx, 136
	test eax, eax
	jne .L393a0
	cmp r12, 255
	jb .L39427
.L393d1:
	lea rbx, [rsp + 176]
	mov rdi, r13
	mov rsi, rbx
	call saved_path
	test eax, eax
	je .L39427
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rsp + 224]
	call put_away
	mov rdi, r13
	lea rsi, [rsp + 1504]
	call home_of
	test eax, eax
	je .L39427
	mov rdi, r13
	lea rsi, [rsp + 1504]
	lea rdx, [rsp + 224]
	call put_away
.L39427:
	lea rdi, [rip + sync_files_at_t]
	mov byte ptr [r13], 0
.L39433:
	mov rax, r15
	mov qword ptr [rsp + 72], r13
	shl rax, 7
	lea r12, [rax + 8*r15]
	cmp byte ptr [rdi + r12], 0
	je .L39307
	mov r13d, dword ptr [rdi + r12 + 112]
	test r13d, r13d
	je .L39307
	lea rbx, [rdi + r12]
	lea rax, [rip + data_6c4a80]
	cmp r13d, dword ptr [rax + 4*r15]
	jne .L392fb
	mov rsi, qword ptr [rsp + 72]
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	lea rdi, [rip + sync_files_at_t]
	test eax, eax
	jne .L392fb
	jmp .L39307
.L39496:
	mov eax, dword ptr [rdi + r12 + 120]
	lea rcx, [rip + data_6c4e90]
	cmp eax, 1
	je .L394c3
	test eax, eax
	jne .L394b6
	mov dword ptr [rcx + 8*r15 + 4], 0
	jmp .L394dc
.L394b6:
	cmp r13d, dword ptr [rcx + 8*r15]
	jne .L394c3
	mov eax, dword ptr [rcx + 8*r15 + 4]
	jmp .L394cf
.L394c3:
	mov eax, dword ptr [rcx + 8*r15 + 4]
	inc eax
	mov dword ptr [rcx + 8*r15 + 4], eax
.L394cf:
	mov dword ptr [rcx + 8*r15], r13d
	cmp eax, 6
	jl .L39307
.L394dc:
	lea rax, [rdi + r12 + 112]
	mov r13, rdi
	mov rdi, rbx
	lea rsi, [rsp + 2560]
	mov qword ptr [rsp + 88], rax
	vzeroupper
	call saved_path
	mov qword ptr [rsp + 64], rbx
	test eax, eax
	je .L3957e
	cmp dword ptr [r13 + r12 + 116], 0
	je .L395eb
	mov r13, qword ptr [rsp + 64]
	lea r12, [rsp + 176]
	mov rsi, r12
	mov rdi, r13
	call saved_path
	mov rbx, qword ptr [rsp + 72]
	test eax, eax
	je .L39643
	mov rdi, r13
	mov rsi, r12
	lea rdx, [rsp + 224]
	call put_away
	mov rdi, r13
	lea rsi, [rsp + 1504]
	call home_of
	test eax, eax
	je .L39643
	mov rdi, r13
	lea rsi, [rsp + 1504]
	lea rdx, [rsp + 224]
	call put_away
	jmp .L39643
.L3957e:
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov rbx, qword ptr [rsp + 72]
	cmp rax, 4
	jb .L39643
	mov rcx, qword ptr [rsp + 64]
	lea rsi, [rip + aTmp]
	lea rdi, [rcx + rax - 4]
	.byte 0x67,0xe8,0x73,0x44,0x02,0x00
	test eax, eax
	jne .L39643
	mov eax, dword ptr [rip + g_tmp_told]
	lea ecx, [rax + 1]
	mov dword ptr [rip + g_tmp_told], ecx
	test eax, eax
	jne .L39643
	mov r12, qword ptr [rsp + 64]
	mov rdi, r12
	call mod_of_data
	mov rdi, rax
	lea rsi, [rip + aSIsNotSavedNoF]
	mov rdx, r12
	xor eax, eax
	call say_for
	jmp .L39643
.L395eb:
	mov rdi, qword ptr [rsp + 64]
	lea rsi, [rsp + 2048]
	call home_of
	xor ecx, ecx
	test eax, eax
	mov edx, dword ptr [r13 + r12 + 104]
	lea rbx, [r13 + r12 + 104]
	setne cl
	shl ecx, 22
	add ecx, 4194304
	cmp edx, ecx
	jbe .L3967b
	mov r12, qword ptr [rsp + 64]
	mov rdi, r12
	call mod_of_data
	mov ecx, dword ptr [rbx]
	mov rdi, rax
	lea rsi, [rip + aErrorSIsTooLar]
	mov rdx, r12
	xor eax, eax
	call say_for
.L3963e:
	mov rbx, qword ptr [rsp + 72]
.L39643:
	mov rax, qword ptr [rsp + 88]
	lea rcx, [rip + data_6c4a80]
	mov eax, dword ptr [rax]
	mov dword ptr [rcx + 4*r15], eax
	mov rcx, qword ptr [rsp + 64]
	vmovdqu ymm0, ymmword ptr [rcx]
	vmovdqu ymm1, ymmword ptr [rcx + 32]
	vmovdqu ymm2, ymmword ptr [rcx + 64]
	vmovdqu ymmword ptr [rbx + 64], ymm2
	vmovdqu ymmword ptr [rbx + 32], ymm1
	vmovdqu ymmword ptr [rbx], ymm0
	jmp .L39307
.L3967b:
	lea rdi, [rdx + 1]
	mov dword ptr [rsp + 120], eax
	mov r13, rdx
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rsp + 128], rax
	test rax, rax
	je .L39307
	test r13, r13
	je .L396ca
	lea rax, [rip + sync_files_at_t]
	mov edi, dword ptr [rsp + 44]
	mov rdx, qword ptr [rsp + 128]
	mov rcx, r13
	mov rsi, qword ptr [rax + r12 + 96]
	call mem_read
	test eax, eax
	jne .L398e5
.L396ca:
	mov edi, dword ptr [rsp + 44]
	add r12, r14
	vpxor xmm0, xmm0, xmm0
	mov ecx, 136
	lea rdx, [rsp + 176]
	mov qword ptr [rsp + 304], 0
	mov rsi, r12
	vmovdqu ymmword ptr [rsp + 272], ymm0
	vmovdqu ymmword ptr [rsp + 240], ymm0
	vmovdqu ymmword ptr [rsp + 208], ymm0
	vmovdqu ymmword ptr [rsp + 176], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x22,0x75,0x06,0x00
	test eax, eax
	je .L3976b
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L398e5
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x51,0x35,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L398e5
	mov edi, ebx
	.byte 0x67,0xe8,0x29,0x36,0x06,0x00
	mov edi, ebx
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0xfa,0x36,0x06,0x00
	jmp .L398e5
.L3976b:
	mov rcx, qword ptr [rsp + 88]
	mov eax, dword ptr [rsp + 288]
	cmp eax, dword ptr [rcx]
	jne .L398e5
	cmp dword ptr [rsp + 300], 0
	jne .L398e5
	cmp dword ptr [rsp + 120], 0
	je .L3982e
	lea r13, [rsp + 2048]
	mov esi, 47
	mov rdi, r13
	call qword ptr [rip + strrchr_ptr]
	sub eax, r13d
	lea r12, [rsp + 3072]
	mov esi, 512
	lea rdx, [rip + aS_2]
	mov r8, r13
	mov ecx, eax
	mov rdi, r12
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	call make_folders
	mov edx, dword ptr [rbx]
	mov rsi, qword ptr [rsp + 128]
	mov rdi, r13
	call replace_file
	test eax, eax
	je .L398f8
	mov rdi, qword ptr [rsp + 64]
	call mod_of_data
	mov r12, rax
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rcx, rax
	mov rdi, r12
	lea rsi, [rip + aCouldNotWriteS]
	lea rdx, [rsp + 2048]
	xor eax, eax
	call say_for
.L3982e:
	lea rdi, [rsp + 2608]
	call left_out
	test rax, rax
	je .L39881
	cmp qword ptr [rax + 288], 0
	js .L39937
	mov rdi, qword ptr [rsp + 64]
	mov qword ptr [rax + 288], -1
	call mod_of_data
	mov rdi, rax
	lea rsi, [rip + aSIsNotWrittenW]
	lea rdx, [rsp + 2560]
	xor eax, eax
	call say_for
	jmp .L39937
.L39881:
	lea r12, [rsp + 2048]
	lea rsi, [rsp + 2560]
	mov rdi, r12
	call qword ptr [rip + strcpy_ptr]
	mov edx, dword ptr [rbx]
	mov rsi, qword ptr [rsp + 128]
	mov rdi, r12
	call replace_file
	test eax, eax
	je .L39912
	mov rbx, qword ptr [rsp + 64]
	mov rdi, rbx
	call mod_of_data
	mov r12, rax
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rcx, rax
	mov rdi, r12
	lea rsi, [rip + aErrorCouldNotS]
	mov rdx, rbx
	xor eax, eax
	call say_for
.L398e5:
	mov rdi, qword ptr [rsp + 128]
	call qword ptr [rip + free_ptr]
	jmp .L39307
.L398f8:
	mov rdi, qword ptr [rsp + 64]
	lea rsi, [rsp + 2560]
	lea rdx, [rsp + 2608]
	call put_away
.L39912:
	mov rdi, qword ptr [rsp + 64]
	call mod_of_data
	mov ecx, dword ptr [rbx]
	mov rdi, rax
	lea rsi, [rip + aSavedToTheDisk]
	lea rdx, [rsp + 2048]
	xor eax, eax
	call say_for
.L39937:
	mov rdi, qword ptr [rsp + 128]
	call qword ptr [rip + free_ptr]
	jmp .L3963e
.L3994a:
	mov dword ptr [rsp + 84], eax
	jmp .L37c61
.L39953:
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vptest ymm0, ymm0
	je .L39afe
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L39970:
	mov r15, qword ptr [rip + clock_gettime_ptr]
	lea rdx, [rip + kGames]
.L3997e:
	mov r13d, dword ptr [rsp + 48]
.L39983:
	mov eax, 1
	test r14b, 1
	mov r14d, 0
	je .L39ca6
.L39998:
	imul r13, rax, 704
	mov rax, qword ptr [r13 + rdx + 296]
	mov rcx, qword ptr [r13 + rdx + 312]
	mov rsi, qword ptr [r13 + rdx + 328]
	cmp rcx, rax
	cmova rax, rcx
	mov ecx, 2147483648
	cmp rsi, rax
	cmova rax, rsi
	add rax, r12
	cmp rax, rcx
	ja .L3997e
	mov edi, dword ptr [rsp + 48]
	lea r15, [rdx + r13]
	mov rdx, r12
	mov rsi, r15
	vzeroupper
	call data_marks_seen
	cmp eax, 6
	jne .L39970
	cmp dword ptr [rsp + 72], 13
	jne .L39a50
	mov edi, dword ptr [rsp + 48]
	mov rsi, qword ptr [rsp + 64]
	call only_runs
	test eax, eax
	jne .L39a50
	lea rax, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	mov rsi, qword ptr [r13 + rax + 256]
	add rsi, r12
	call only_runs
	test eax, eax
	jne .L39a50
	lea rax, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	mov rsi, qword ptr [r13 + rax + 16]
	add rsi, r12
	call only_runs
	test eax, eax
	je .L39a74
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L39a50:
	lea rdx, [rip + kGames]
	mov r13d, dword ptr [rsp + 48]
	test rbx, rbx
	mov rbx, r15
	mov r15, qword ptr [rip + clock_gettime_ptr]
	je .L39983
	jmp .L39e3a
.L39a74:
	lea rax, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	lea rdx, [rsp + 176]
	mov rsi, qword ptr [r13 + rax + 16]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	add rsi, r12
	vzeroupper
	.byte 0x67,0xe8,0x96,0x71,0x06,0x00
	test eax, eax
	je .L39953
.L39ab2:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L39970
	mov edi, eax
	mov r15d, eax
	.byte 0x67,0xe8,0xc0,0x31,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L39970
	mov edi, r15d
	.byte 0x67,0xe8,0x97,0x32,0x06,0x00
	mov edi, r15d
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x67,0x33,0x06,0x00
	jmp .L39970
.L39afe:
	lea rax, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	lea rdx, [rsp + 176]
	mov rsi, qword ptr [r13 + rax + 56]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	add rsi, r12
	vzeroupper
	.byte 0x67,0xe8,0x0c,0x71,0x06,0x00
	test eax, eax
	jne .L39ab2
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vptest ymm0, ymm0
	jne .L39970
	lea rax, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	lea rdx, [rsp + 176]
	mov rsi, qword ptr [r13 + rax + 96]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	add rsi, r12
	vzeroupper
	.byte 0x67,0xe8,0xba,0x70,0x06,0x00
	test eax, eax
	jne .L39ab2
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vptest ymm0, ymm0
	jne .L39970
	lea rax, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	lea rdx, [rsp + 176]
	mov rsi, qword ptr [r13 + rax + 136]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	add rsi, r12
	vzeroupper
	.byte 0x67,0xe8,0x65,0x70,0x06,0x00
	test eax, eax
	jne .L39ab2
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vptest ymm0, ymm0
	jne .L39970
	lea rax, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	lea rdx, [rsp + 176]
	mov rsi, qword ptr [r13 + rax + 176]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	add rsi, r12
	vzeroupper
	.byte 0x67,0xe8,0x10,0x70,0x06,0x00
	test eax, eax
	jne .L39ab2
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vptest ymm0, ymm0
	jne .L39970
	lea rax, [rip + kGames]
	mov edi, dword ptr [rsp + 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	lea rdx, [rsp + 176]
	mov rsi, qword ptr [r13 + rax + 216]
	vmovdqu ymmword ptr [rsp + 176], ymm0
	add rsi, r12
	vzeroupper
	.byte 0x67,0xe8,0xbb,0x6f,0x06,0x00
	test eax, eax
	jne .L39ab2
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vptest ymm0, ymm0
	jne .L39970
	jmp .L39a50
.L39ca6:
	test rbx, rbx
	je .L39e3a
	mov edx, 704
	lea rdi, [rip + data_6c56c8]
	mov rsi, rbx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vmovq xmm0, r12
	mov qword ptr [rip + g_shift], r12
	vpbroadcastq ymm0, xmm0
	vpaddq xmm1, xmm0, xmmword ptr [rip + block_6c57c8]
	vmovdqu xmmword ptr [rip + block_6c57c8], xmm1
	vpaddq xmm1, xmm0, xmmword ptr [rip + block_6c57e0]
	vmovdqu xmmword ptr [rip + block_6c57e0], xmm1
	add qword ptr [rip + long_6c57f0], r12
	vpaddq ymm1, ymm0, ymmword ptr [rip + block_6c5838]
	vmovdqu ymmword ptr [rip + block_6c5838], ymm1
	vpaddq xmm1, xmm0, xmmword ptr [rip + block_6c5858]
	vmovdqu xmmword ptr [rip + block_6c5858], xmm1
	vpaddq ymm1, ymm0, ymmword ptr [rip + block_6c5958]
	vmovdqu ymmword ptr [rip + block_6c5958], ymm1
	vpaddq xmm0, xmm0, xmmword ptr [rip + block_6c5978]
	vmovdqu xmmword ptr [rip + block_6c5978], xmm0
	add qword ptr [rip + long_6c56d8], r12
	add qword ptr [rip + long_6c5868], r12
	add qword ptr [rip + long_6c5700], r12
	add qword ptr [rip + long_6c5890], r12
	add qword ptr [rip + long_6c5728], r12
	add qword ptr [rip + long_6c58b8], r12
	add qword ptr [rip + long_6c5750], r12
	add qword ptr [rip + long_6c58e0], r12
	add qword ptr [rip + long_6c5778], r12
	add qword ptr [rip + long_6c5908], r12
	add qword ptr [rip + long_6c57a0], r12
	add qword ptr [rip + long_6c5930], r12
	mov rax, qword ptr [rip + long_6c5800]
	test rax, rax
	je .L39db0
	add qword ptr [rip + long_6c57f8], r12
	add rax, r12
	mov qword ptr [rip + long_6c5800], rax
.L39db0:
	mov rax, qword ptr [rip + long_6c5810]
	test rax, rax
	je .L39dcd
	add qword ptr [rip + long_6c5808], r12
	add rax, r12
	mov qword ptr [rip + long_6c5810], rax
.L39dcd:
	mov rax, qword ptr [rip + long_6c5820]
	test rax, rax
	je .L39dea
	add qword ptr [rip + long_6c5818], r12
	add rax, r12
	mov qword ptr [rip + long_6c5820], rax
.L39dea:
	mov rax, qword ptr [rip + long_6c5830]
	test rax, rax
	je .L39e07
	add qword ptr [rip + long_6c5828], r12
	add rax, r12
	mov qword ptr [rip + long_6c5830], rax
.L39e07:
	lea r12, [rsp + 176]
	cmp dword ptr [rip + hidden_game_seen_pid], r13d
	jne .L39f34
	cmp qword ptr [rip + hidden_game_since], 0
	je .L39f34
	cmp dword ptr [rsp + 72], 13
	je .L39f7e
	jmp .L39feb
.L39e3a:
	lea r12, [rsp + 176]
	mov qword ptr [rip + hidden_game_since], 0
.L39e4d:
	mov edi, 4
	mov rsi, r12
	mov qword ptr [rip + g_game], 0
	vzeroupper
	call r15
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 176], 1000
	mov r14d, 1
	mulx rcx, rcx, qword ptr [rsp + 184]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + g_born]
	cmp rcx, 20000
	jb .L37c61
	mov edi, r13d
	xor esi, esi
	xor r14d, r14d
	.byte 0x67,0xe8,0xdb,0x2b,0x06,0x00
	mov rbx, rax
	test rax, rax
	je .L3a05f
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	mov edi, r13d
	mov rsi, rbx
	mov rdx, r12
	vmovdqu ymmword ptr [rsp + 176], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x5b,0x6d,0x06,0x00
	test eax, eax
	je .L3a05c
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L39f2c
	mov edi, eax
	mov r15d, eax
	.byte 0x67,0xe8,0x89,0x2d,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L39f2c
	mov edi, r15d
	.byte 0x67,0xe8,0x64,0x2e,0x06,0x00
	mov edi, r15d
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x34,0x2f,0x06,0x00
.L39f2c:
	xor r14d, r14d
	jmp .L3a05f
.L39f34:
	mov edi, 4
	mov rsi, r12
	mov dword ptr [rip + hidden_game_seen_pid], r13d
	vzeroupper
	call r15
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 176], 1000
	mulx rcx, rcx, qword ptr [rsp + 184]
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rip + hidden_game_since], rcx
	cmp dword ptr [rsp + 72], 13
	jne .L39feb
.L39f7e:
	mov rsi, qword ptr [rsp + 64]
	mov edi, r13d
	vzeroupper
	call only_runs
	test eax, eax
	jne .L39feb
	mov rsi, qword ptr [rip + block_6c57c8]
	mov edi, r13d
	call only_runs
	test eax, eax
	jne .L39feb
	mov edi, 4
	mov rsi, r12
	call r15
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rsp + 176], 1000
	mulx rcx, rcx, qword ptr [rsp + 184]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + hidden_game_since]
	cmp rcx, 3000
	jb .L39e4d
.L39feb:
	lea rax, [rip + data_6c56c8]
	mov byte ptr [rip + g_only_data], 1
	mov qword ptr [rip + g_game], rax
.L3a000:
	mov rsi, qword ptr [rax]
	lea rdi, [rip + aGameVersionS]
	xor eax, eax
	vzeroupper
	call say
	cmp byte ptr [rip + g_only_data], 0
	mov rdx, qword ptr [rip + g_shift]
	lea rsi, [rip + aCodeIsChangedT]
	lea rax, [rip + aOnlyDataIsChan]
	lea rdi, [rip + aWayInSTheGameS]
	cmovne rsi, rax
	mov eax, 4194304
	add rdx, rax
	xor eax, eax
	call say
	cmp dword ptr [rip + can_enter_seen_pid], r13d
	jne .L3873e
	jmp .L38750
.L3a05c:
	mov r14b, 1
.L3a05f:
	mov edi, r13d
	mov rsi, rbx
	call only_runs
	lea rcx, [rip + data_d2228]
	test eax, eax
	setne al
	jne .L3a08e
	test r14b, r14b
	je .L3a08e
	vmovdqu ymm0, ymmword ptr [rsp + 176]
	vptest ymm0, ymm0
	sete al
.L3a08e:
	test r14b, r14b
	lea rdx, [rip + aAndItsCodeCoul]
	lea rsi, [rip + aAndItsCodeIsPr]
	movzx r14d, al
	lea rdi, [rip + aTheGameStartsA]
	cmovne rdx, rcx
	test al, al
	cmovne rdx, rsi
	mov rsi, rbx
	xor eax, eax
	vzeroupper
	call say
	lea rdi, [rip + aUnknownGameItI]
	xor eax, eax
	mov dword ptr [rip + g_hidden], r14d
	call say
	mov edi, r13d
	xor esi, esi
	.byte 0x67,0xe8,0xaf,0x29,0x06,0x00
	mov rbx, rax
	cmp rax, 4194303
	jbe .L3a13b
	lea r15, [rbx - 4194304]
	mov edi, r13d
	lea rsi, [rip + kGames]
	mov rdx, r15
	call data_marks_seen
	lea r14, [rip + aSDOfDOfItsCons]
	mov edx, eax
	lea rsi, [rip + a01002001]
	mov ecx, 6
	xor eax, eax
	mov rdi, r14
	call say
	mov edi, r13d
	lea rsi, [rip + pointer_ce970]
	mov rdx, r15
	call data_marks_seen
	mov r15d, eax
	jmp .L3a15d
.L3a13b:
	lea r14, [rip + aSDOfDOfItsCons]
	lea rsi, [rip + a01002001]
	xor edx, edx
	mov ecx, 6
	xor eax, eax
	xor r15d, r15d
	mov rdi, r14
	call say
.L3a15d:
	mov rdi, r14
	lea rsi, [rip + a01003001]
	mov edx, r15d
	mov ecx, 6
	xor eax, eax
	call say
	mov edi, r13d
	mov qword ptr [rsp + 176], 0
	mov qword ptr [rip + g_page_marks], 0
	call page_tables
	test rax, rax
	je .L3a309
	mov ecx, 2343
	mov edx, 8
	mov rsi, r12
	bextr rcx, rbx, rcx
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0x66,0x1b,0x06,0x00
	mov r15, qword ptr [rip + clock_gettime_ptr]
	test eax, eax
	jne .L3a305
	mov rsi, qword ptr [rsp + 176]
	test sil, 1
	je .L3a305
	mov rax, rsi
	movabs rcx, -8935141660703064064
	and rax, rcx
	or qword ptr [rip + g_page_marks], rax
	test sil, sil
	js .L3a312
	movabs rax, 4503599627366400
	mov edx, 8
	and rsi, rax
	mov eax, 2334
	bextr rax, rbx, rax
	lea rdi, [rsi + 8*rax]
	lea rax, [rip + data_7c7590]
	mov rsi, r12
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0xf2,0x1a,0x06,0x00
	test eax, eax
	jne .L3a305
	mov rsi, qword ptr [rsp + 176]
	test sil, 1
	je .L3a305
	mov rax, rsi
	movabs rcx, -8935141660703064064
	and rax, rcx
	or qword ptr [rip + g_page_marks], rax
	test sil, sil
	js .L3a312
	movabs rax, 4503599627366400
	mov edi, ebx
	mov edx, 8
	and rsi, rax
	lea rax, [rip + data_7c7590]
	shr edi, 18
	and edi, 4088
	or rdi, rsi
	mov rsi, r12
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0x85,0x1a,0x06,0x00
	test eax, eax
	jne .L3a305
	mov rsi, qword ptr [rsp + 176]
	test sil, 1
	je .L3a305
	mov rax, rsi
	movabs rcx, -8935141660703064064
	and rax, rcx
	or qword ptr [rip + g_page_marks], rax
	test sil, sil
	js .L3a312
	movabs rax, 4503599627366400
	shr ebx, 9
	mov edx, 8
	and rsi, rax
	lea rax, [rip + data_7c7590]
	and ebx, 4088
	or rbx, rsi
	mov rsi, r12
	add rbx, qword ptr [rax]
	mov rdi, rbx
	.byte 0x67,0xe8,0x23,0x1a,0x06,0x00
	test eax, eax
	je .L3a783
.L3a305:
	xor esi, esi
	jmp .L3a312
.L3a309:
	mov r15, qword ptr [rip + clock_gettime_ptr]
	xor esi, esi
.L3a312:
	lea rdi, [rip + aFirstPage0x016]
	xor eax, eax
	call say
	mov edi, r13d
	mov rsi, r12
	call box_title
	test eax, eax
	je .L3a3bb
	mov rax, qword ptr [rsp + 176]
	movabs rcx, 3473744480376672336
	xor rax, rcx
	movzx ecx, word ptr [rsp + 184]
	xor rcx, 48
	or rcx, rax
	je .L3a39b
	mov edi, r13d
	mov rsi, r12
	call box_title
	test eax, eax
	je .L3a3bb
	mov rax, qword ptr [rsp + 176]
	movabs rcx, 3761967147062087760
	xor rax, rcx
	movzx ecx, word ptr [rsp + 184]
	xor rcx, 55
	or rcx, rax
	je .L3a39b
	mov edi, r13d
	mov rsi, r12
	call box_title
	jmp .L3a3bb
.L3a39b:
	cmp dword ptr [rip + g_hidden], 0
	lea rdi, [rip + aThisConsolePro]
	lea rax, [rip + aThisVersionOfT]
	cmove rdi, rax
	xor eax, eax
	call notice
.L3a3bb:
	xor r14d, r14d
.L3a3be:
	mov dword ptr [rsp + 84], r13d
	jmp .L37c61
.L3a3c8:
	mov r14d, dword ptr [rip + int_6a0748]
	mov byte ptr [rsp + 176], 0
	test r14d, r14d
	jle .L3a644
	lea rcx, [rip + g_mods]
	xor r12d, r12d
	xor r13d, r13d
	mov r15, rcx
	jmp .L3a40f
.L3a3f2:
	lea rcx, [rip + g_mods]
.L3a3f9:
	inc r12
	movsxd rax, r14d
	add r15, 664
	cmp r12, rax
	jge .L3a4d9
.L3a40f:
	cmp dword ptr [r15 + 656], 0
	je .L3a3f9
	test dword ptr [r15 + 648], 4294967293
	jne .L3a3f9
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	lea rax, [r13 + rax + 3]
	cmp rax, 699
	ja .L3a3f2
	mov esi, 700
	lea rcx, [rip + text_d19d7]
	lea rax, [rip + data_d2228]
	lea rdi, [rsp + r13 + 176]
	lea rdx, [rip + aSS]
	mov r8, r15
	sub rsi, r13
	test r13, r13
	cmove rcx, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r14d, dword ptr [rip + int_6a0748]
	cdqe
	add r13, rax
	jmp .L3a3f2
.L3a484:
	mov eax, dword ptr [rsp + 44]
	cmp dword ptr [rip + game_alive_told], eax
	je .L38ca1
	mov eax, dword ptr [rsp + 44]
	lea rdi, [rip + aTheGameIsClosi]
	mov dword ptr [rip + game_alive_told], eax
	xor eax, eax
	call say
	jmp .L38ca1
.L3a4b1:
	mov dword ptr [rsp + 84], r13d
	jmp .L3a77a
.L3a4bb:
	lea rdi, [rip + aUnknownGameGiv]
	xor eax, eax
	xor r14d, r14d
	call say
	mov dword ptr [rsp + 108], 30
	jmp .L3a3be
.L3a4d9:
	mov byte ptr [rsp + 1504], 0
	test r14d, r14d
	jle .L3a653
	mov r15, rcx
	xor r12d, r12d
	xor r13d, r13d
	jmp .L3a512
.L3a4f5:
	lea rcx, [rip + g_mods]
.L3a4fc:
	inc r12
	movsxd rax, r14d
	add r15, 664
	cmp r12, rax
	jge .L3a599
.L3a512:
	cmp dword ptr [r15 + 656], 0
	je .L3a4fc
	cmp dword ptr [r15 + 648], 3
	jne .L3a4fc
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	lea rax, [r13 + rax + 3]
	cmp rax, 399
	ja .L3a4f5
	mov esi, 400
	lea rcx, [rip + text_d19d7]
	lea rax, [rip + data_d2228]
	lea rdi, [rsp + r13 + 1504]
	lea rdx, [rip + aSS]
	mov r8, r15
	sub rsi, r13
	test r13, r13
	cmove rcx, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r14d, dword ptr [rip + int_6a0748]
	cdqe
	add r13, rax
	jmp .L3a4f5
.L3a584:
	mov rax, qword ptr [rip + g_game]
	test rax, rax
	jne .L3a000
	jmp .L38e42
.L3a599:
	mov byte ptr [rsp + 2048], 0
	test r14d, r14d
	jle .L3a65b
	mov r15, rcx
	xor r12d, r12d
	xor r13d, r13d
	jmp .L3a5d2
.L3a5b5:
	lea rcx, [rip + g_mods]
.L3a5bc:
	inc r12
	movsxd rax, r14d
	add r15, 664
	cmp r12, rax
	jge .L3a65b
.L3a5d2:
	cmp dword ptr [r15 + 656], 0
	je .L3a5bc
	cmp dword ptr [r15 + 648], 4
	jne .L3a5bc
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	lea rax, [r13 + rax + 3]
	cmp rax, 399
	ja .L3a5b5
	mov esi, 400
	lea rcx, [rip + text_d19d7]
	lea rax, [rip + data_d2228]
	lea rdi, [rsp + r13 + 2048]
	lea rdx, [rip + aSS]
	mov r8, r15
	sub rsi, r13
	test r13, r13
	cmove rcx, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r14d, dword ptr [rip + int_6a0748]
	cdqe
	add r13, rax
	jmp .L3a5b5
.L3a644:
	lea rcx, [rip + g_mods]
	mov byte ptr [rsp + 1504], 0
.L3a653:
	mov byte ptr [rsp + 2048], 0
.L3a65b:
	mov eax, dword ptr [rip + g_start]
	test ebx, ebx
	je .L3a6c6
	cmp eax, 3
	jne .L3a6c6
	mov r13d, dword ptr [rsp + 48]
	lea r12, [rsp + 176]
	test r14d, r14d
	jle .L3a759
	mov rbx, rcx
	xor r15d, r15d
	jmp .L3a69e
.L3a688:
	inc r15
	movsxd rax, r14d
	add rbx, 664
	cmp r15, rax
	jge .L3a759
.L3a69e:
	cmp dword ptr [rbx + 648], 0
	jne .L3a688
	mov rdi, rbx
	mov esi, 3
	lea rdx, [rip + aGoodloaderDidN]
	xor eax, eax
	call mod_set
	mov r14d, dword ptr [rip + int_6a0748]
	jmp .L3a688
.L3a6c6:
	test r14d, r14d
	lea rsi, [rip + aNoModToStartSe]
	lea rcx, [rip + aNoModsInDataLe]
	lea r12, [rsp + 176]
	lea r9, [rip + aSwitchedOffAft]
	lea rdi, [rip + aSSSSSS]
	lea r8, [rsp + 1504]
	cmove rsi, rcx
	cmp eax, 3
	lea rax, [rip + data_d2228]
	lea rcx, [rip + aModsLoaded]
	mov rdx, rax
	cmove rsi, rcx
	lea rcx, [rip + aNotRunningSeeS]
	cmove rdx, r12
	cmp byte ptr [rsp + 1504], 0
	cmove rcx, rax
	cmp byte ptr [rsp + 2048], 0
	cmove r9, rax
	lea rax, [rsp + 2048]
	mov qword ptr [rsp], rax
	xor eax, eax
	call notice
	mov ecx, dword ptr [rsp + 44]
	mov r15, qword ptr [rip + clock_gettime_ptr]
	mov r13d, dword ptr [rsp + 48]
	jmp .L3a777
.L3a759:
	call state_write
	lea rdi, [rip + aCouldNotLoadTh]
	xor eax, eax
	call notice
	mov r15, qword ptr [rip + clock_gettime_ptr]
.L3a773:
	mov ecx, dword ptr [rsp + 44]
.L3a777:
	xor r14d, r14d
.L3a77a:
	mov eax, dword ptr [rsp + 60]
	jmp .L37c69
.L3a783:
	mov rsi, qword ptr [rsp + 176]
	test sil, 1
	jne .L3a795
	xor esi, esi
	jmp .L3a7ac
.L3a795:
	mov rax, rsi
	movabs rcx, -8935141660703064064
	and rax, rcx
	or qword ptr [rip + g_page_marks], rax
.L3a7ac:
	mov r15, qword ptr [rip + clock_gettime_ptr]
	mov r13d, dword ptr [rsp + 48]
	lea r12, [rsp + 176]
	jmp .L3a312
.L3a7c5:
	cmp dword ptr [rsp + 44], 0
	lea rax, [rip + aTheModsInThisG]
	lea rsi, [rip + data_d2228]
	cmovg rsi, rax
	jmp .L3a7e5
.L3a7de:
	lea rsi, [rip + data_d2228]
.L3a7e5:
	lea rdi, [rip + aToldToStopData]
	xor eax, eax
	xor ebx, ebx
	call say
	lea r14, [rip + g_say_lock]
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_lock_ptr]
	lea rdi, [rip + g_say_all]
	mov esi, 1
	call say_write
	lea rdi, [rip + data_672e38]
	xor esi, esi
	call say_write
	mov rdi, r14
	call qword ptr [rip + pthread_mutex_unlock_ptr]
.L3a82d:
	mov eax, ebx
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size main, . - main
.endif

.ifndef FROM_C_find_game
	.section .text.find_game,"ax",@progbits
	.globl find_game
	.type find_game,@function
find_game:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vmovaps xmm0, xmmword ptr [rip + block_dc920]
	mov dword ptr [rbp - 68], edi
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 48]
	mov esi, 4
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 48], 0
	vmovaps xmmword ptr [rbp - 64], xmm0
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L3ac3f
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	je .L3ac3f
	mov rcx, rax
	shr rcx, 2
	lea rdi, [rax + rcx + 8192]
	mov qword ptr [rbp - 48], rdi
	call qword ptr [rip + malloc_ptr]
	mov r14, rax
	test rax, rax
	je .L3ac36
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 48]
	mov esi, 4
	mov rdx, r14
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	je .L3adf6
.L3ac36:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.L3ac3f:
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 48]
	mov esi, 4
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 48], 0
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L3acbd
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	je .L3acbd
	mov rcx, rax
	shr rcx, 2
	lea rdi, [rax + rcx + 8192]
	mov qword ptr [rbp - 48], rdi
	call qword ptr [rip + malloc_ptr]
	mov r14, rax
	test rax, rax
	je .L3acb4
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 48]
	mov esi, 4
	mov rdx, r14
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	je .L3adf6
.L3acb4:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.L3acbd:
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 48]
	mov esi, 4
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 48], 0
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L3ad3b
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	je .L3ad3b
	mov rcx, rax
	shr rcx, 2
	lea rdi, [rax + rcx + 8192]
	mov qword ptr [rbp - 48], rdi
	call qword ptr [rip + malloc_ptr]
	mov r14, rax
	test rax, rax
	je .L3ad32
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 48]
	mov esi, 4
	mov rdx, r14
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	je .L3adf6
.L3ad32:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.L3ad3b:
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 48]
	mov esi, 4
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 48], 0
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L3adb5
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	je .L3adb5
	mov rcx, rax
	shr rcx, 2
	lea rdi, [rax + rcx + 8192]
	mov qword ptr [rbp - 48], rdi
	call qword ptr [rip + malloc_ptr]
	mov r14, rax
	test rax, rax
	je .L3adac
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 48]
	mov esi, 4
	mov rdx, r14
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	je .L3adf6
.L3adac:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.L3adb5:
	mov eax, dword ptr [rip + find_process_told]
	mov r15d, 4294967294
	lea ecx, [rax + 1]
	mov dword ptr [rip + find_process_told], ecx
	test eax, eax
	jne .L3ae73
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	lea rdi, [rip + aTheListOfProce]
	xor eax, eax
	call say
	.byte 0xe9,0x7d,0x00,0x00,0x00
.L3adf6:
	mov rax, qword ptr [rbp - 48]
	mov r15d, 4294967295
	mov qword ptr [rbp - 80], rax
	cmp rax, 129
	jb .L3ae6a
	xor ebx, ebx
	.byte 0x66,0x90
.L3ae10:
	mov r13d, dword ptr [r14 + rbx + 72]
	test r13d, r13d
	je .L3ae6a
	lea rdi, [r14 + rbx]
	movsxd r12, dword ptr [rdi]
	test r12, r12
	je .L3ae6a
	add rdi, 447
	mov edx, 10
	lea rsi, [rip + aEbootBin]
	call qword ptr [rip + strncmp_ptr]
	cmp r13d, dword ptr [rbp - 68]
	mov ecx, r15d
	cmove ecx, r13d
	cmp r15d, -1
	cmove ecx, r13d
	test eax, eax
	lea rax, [rbx + r12 + 128]
	lea rbx, [rbx + r12]
	cmove r15d, ecx
	cmp rax, qword ptr [rbp - 80]
	jb .L3ae10
.L3ae6a:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.L3ae73:
	mov eax, r15d
	add rsp, 40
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
	int3
	int3
	.size find_game, . - find_game
.endif

.ifndef FROM_C_install
	.section .text.install,"ax",@progbits
	.globl install
	.type install,@function
install:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1800
	mov ebx, edi
	call read_mode
	xor r13d, r13d
	cmp eax, 13
	mov dword ptr [rip + g_start], 0
	cmovne r13d, eax
	cmp r13d, -1
	je .L3b780
	movzx eax, byte ptr [rip + g_only_data]
	cmp r13d, 11
	je .L3b793
	test al, 1
	je .L3b793
	mov edi, ebx
	call data_ready
	test eax, eax
	je .L3b949
	cmp byte ptr [rip + g_only_data], 0
	je .L3b797
	jmp .L3b7e8
.L3b780:
	lea rdi, [rip + aUnknownModeDoi]
.L3b787:
	xor eax, eax
	call say
	jmp .L3c1dc
.L3b793:
	test al, 1
	jne .L3b7e8
.L3b797:
	mov rax, qword ptr [rip + g_game]
	lea rdx, [rip + kPrologue]
	mov edi, ebx
	mov rsi, qword ptr [rax + 256]
	call has_prologue
	test eax, eax
	je .L3bda3
	cmp byte ptr [rip + g_only_data], 0
	jne .L3b7e8
	mov rdx, qword ptr [rip + g_game]
	mov edi, ebx
	mov rsi, qword ptr [rdx + 264]
	add rdx, 272
	call has_prologue
	test eax, eax
	je .L3c0a1
.L3b7e8:
	mov dword ptr [rbp - 44], ebx
	cmp r13d, 11
	jne .L3b889
	lea rsi, [rbp - 640]
	mov edi, ebx
	mov r13d, 2147483648
	mov qword ptr [rbp - 640], 0
	call mem_map
	mov r12, qword ptr [rbp - 640]
	mov rbx, rax
	xor eax, eax
	lea rdi, [rip + aMapZuPieces]
	mov qword ptr [rbp - 112], rax
	xor eax, eax
	mov rsi, r12
	call say
	mov qword ptr [rbp - 56], rbx
	test rbx, rbx
	je .L3bbab
	test r12, r12
	je .L3bbab
	mov rax, qword ptr [rbp - 56]
	lea rbx, [rip + a0x09llx0x09llx]
	mov r15, r12
	lea r14, [rax + 16]
	jmp .L3b86d
	nop
.L3b860:
	add r14, 24
	dec r15
	je .L3b955
.L3b86d:
	mov rsi, qword ptr [r14 - 16]
	cmp rsi, r13
	jae .L3b860
	mov rdx, qword ptr [r14 - 8]
	mov ecx, dword ptr [r14]
	mov rdi, rbx
	xor eax, eax
	call say
	jmp .L3b860
.L3b889:
	lea rdi, [rip + aNobody]
	call suspected
	cmp eax, 2
	jl .L3be1f
	call list_mods
	lea rdi, [rip + aNobody]
	call suspected
	mov r12d, dword ptr [rip + int_6a0748]
	test r12d, r12d
	jle .L3be1f
	mov dword ptr [rbp - 56], r13d
	mov ebx, eax
	lea r14, [rip + s1]
	xor r13d, r13d
	xor r15d, r15d
	jmp .L3b916
.L3b8d4:
	lea rdi, [r14 - 352]
	xor esi, esi
	lea rdx, [rip + aS_1]
	lea rcx, [rip + mods_wait_kWhy]
	xor eax, eax
	inc r15d
	call mod_set
	mov r12d, dword ptr [rip + int_6a0748]
	.byte 0x0f,0x1f,0x40,0x00
.L3b900:
	inc r13
	movsxd rax, r12d
	add r14, 664
	cmp r13, rax
	jge .L3be01
.L3b916:
	cmp dword ptr [r14 + 296], 0
	jne .L3b900
	cmp dword ptr [r14 + 304], 0
	je .L3b900
	cmp ebx, 2
	jge .L3b8d4
	mov rdi, r14
	lea rsi, [rip + mods_wait_kWhy]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .L3b900
	mov byte ptr [r14], 0
	jmp .L3b900
.L3b949:
	lea rdi, [rip + aTheScriptSlots]
	jmp .L3c0a8
.L3b955:
	mov rax, qword ptr [rbp - 56]
	lea r15, [rax + 16]
	xor eax, eax
	mov qword ptr [rbp - 112], rax
	jmp .L3b99f
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3b970:
	xor r8d, r8d
.L3b973:
	mov ecx, dword ptr [r15]
	shr r14, 10
	lea rdi, [rip + a0xLlxLluKbRigh]
	mov rsi, rbx
	xor eax, eax
	mov r9, qword ptr [rbp - 112]
	mov rdx, r14
	call say
.L3b992:
	add r15, 24
	dec r12
	je .L3bbab
.L3b99f:
	mov rbx, qword ptr [r15 - 16]
	cmp rbx, r13
	jb .L3b992
	mov r14, qword ptr [r15 - 8]
	sub r14, rbx
	cmp r14, 16777216
	jb .L3b992
	mov edi, dword ptr [rbp - 44]
	mov qword ptr [rbp - 1328], 0
	mov qword ptr [rip + g_page_marks], 0
	call page_tables
	test rax, rax
	je .L3b970
	mov ecx, 2343
	mov edx, 8
	lea rsi, [rbp - 1328]
	bextr rcx, rbx, rcx
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0x25,0x03,0x06,0x00
	mov ecx, 3
	mov qword ptr [rbp - 112], rcx
	test eax, eax
	jne .L3b970
	mov r8, qword ptr [rbp - 1328]
	test r8b, 1
	je .L3b970
	mov rax, r8
	movabs rcx, -8935141660703064064
	and rax, rcx
	or qword ptr [rip + g_page_marks], rax
	test r8b, r8b
	js .L3b973
	movabs rax, 4503599627366400
	mov edx, 8
	lea rsi, [rbp - 1328]
	and r8, rax
	mov eax, 2334
	bextr rax, rbx, rax
	lea rdi, [r8 + 8*rax]
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0xac,0x02,0x06,0x00
	mov ecx, 2
	mov qword ptr [rbp - 112], rcx
	test eax, eax
	jne .L3b970
	mov r8, qword ptr [rbp - 1328]
	test r8b, 1
	je .L3b970
	mov rax, r8
	movabs rcx, -8935141660703064064
	and rax, rcx
	or qword ptr [rip + g_page_marks], rax
	test r8b, r8b
	js .L3b973
	movabs rax, 4503599627366400
	mov edi, ebx
	mov edx, 8
	lea rsi, [rbp - 1328]
	and r8, rax
	lea rax, [rip + data_7c7590]
	shr edi, 18
	and edi, 4088
	or rdi, r8
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0x33,0x02,0x06,0x00
	mov ecx, 1
	mov qword ptr [rbp - 112], rcx
	test eax, eax
	jne .L3b970
	mov r8, qword ptr [rbp - 1328]
	test r8b, 1
	je .L3b970
	mov rax, r8
	movabs rcx, -8935141660703064064
	and rax, rcx
	or qword ptr [rip + g_page_marks], rax
	test r8b, r8b
	js .L3b973
	movabs rax, 4503599627366400
	mov edi, ebx
	mov edx, 8
	lea rsi, [rbp - 1328]
	and r8, rax
	lea rax, [rip + data_7c7590]
	shr edi, 9
	and edi, 4088
	or rdi, r8
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0xba,0x01,0x06,0x00
	test eax, eax
	je .L3bb78
	xor eax, eax
	xor r8d, r8d
	mov qword ptr [rbp - 112], rax
	jmp .L3b973
.L3bb78:
	mov r8, qword ptr [rbp - 1328]
	xor eax, eax
	mov qword ptr [rbp - 112], rax
	test r8b, 1
	je .L3b970
	mov rax, r8
	movabs rcx, -8935141660703064064
	and rax, rcx
	or qword ptr [rip + g_page_marks], rax
	jmp .L3b973
.L3bbab:
	mov rax, qword ptr [rip + g_game]
	mov r12d, dword ptr [rbp - 44]
	mov rbx, qword ptr [rax + 256]
	mov edi, r12d
	mov qword ptr [rbp - 1328], 0
	mov qword ptr [rip + g_page_marks], 0
	call page_tables
	test rax, rax
	je .L3bc1e
	mov ecx, 2343
	lea rsi, [rbp - 1328]
	mov edx, 8
	bextr rcx, rbx, rcx
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0x20,0x01,0x06,0x00
	mov ecx, 3
	mov qword ptr [rbp - 112], rcx
	test eax, eax
	jne .L3bc1e
	mov rsi, qword ptr [rbp - 1328]
	test sil, 1
	jne .L3c0b9
.L3bc1e:
	xor esi, esi
.L3bc20:
	lea rdi, [rip + aPageOfTheGameS]
	xor eax, eax
	mov rdx, qword ptr [rbp - 112]
	call say
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + free_ptr]
	lea rsi, [rbp - 1328]
	mov edi, r12d
	call borrow_find
	cmp byte ptr [rip + g_only_data], 0
	mov ebx, eax
	je .L3bc90
	mov r14d, 4194304
	add r14, qword ptr [rip + g_shift]
	mov edi, r12d
	call data_ready
	test eax, eax
	lea rax, [rip + aDifferent]
	lea rdx, [rip + aAsExpected]
	lea rdi, [rip + aThroughDataThe]
	mov rsi, r14
	cmove rdx, rax
	xor eax, eax
	call say
.L3bc90:
	mov rsi, qword ptr [rbp - 1320]
	mov rdx, qword ptr [rbp - 1312]
	lea rdi, [rip + aPaddingCode0xL]
	xor eax, eax
	xor r15d, r15d
	call say
	lea rsi, [rip + aMmap]
	mov edi, r12d
	call kernel_function
	test rax, rax
	je .L3bcd9
	lea rsi, [rip + aError_0]
	mov edi, r12d
	call kernel_function
	test rax, rax
	setne r15b
.L3bcd9:
	lea rsi, [rbp - 1832]
	mov edi, r12d
	mov qword ptr [rbp - 1832], 0
	call mem_map
	test rax, rax
	je .L3bdaf
	movabs rdx, 4299145216
	add rdx, qword ptr [rip + g_shift]
	cmp byte ptr [rip + g_only_data], 0
	mov rsi, qword ptr [rip + g_game]
	mov rcx, qword ptr [rbp - 1832]
	cmovne r13, rdx
	mov edx, 2113535
	add rdx, qword ptr [rsi + 280]
	and rdx, -16384
	test rcx, rcx
	je .L3bd84
	mov rsi, rax
	add rsi, 8
	jmp .L3bd6a
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3bd50:
	add rdi, 16383
	and rdi, -16384
	mov rdx, rdi
.L3bd61:
	add rsi, 24
	dec rcx
	je .L3bd84
.L3bd6a:
	mov rdi, qword ptr [rsi]
	cmp rdi, rdx
	jbe .L3bd61
	mov r8, qword ptr [rsi - 8]
	sub r8, rdx
	jb .L3bd50
	cmp r8, 16383
	jbe .L3bd50
.L3bd84:
	mov rcx, r13
	xor esi, esi
	mov r14, rdx
	sub rcx, rdx
	cmp rcx, 16384
	cmovb r14, rsi
	cmp r13, rdx
	cmovbe r14, rsi
	jmp .L3bdb2
.L3bda3:
	lea rdi, [rip + aTheFirstBytesO]
	jmp .L3c0a8
.L3bdaf:
	xor r14d, r14d
.L3bdb2:
	mov rdi, rax
	call qword ptr [rip + free_ptr]
	lea rdi, [rip + aFreePlaceNearb]
	mov rsi, r14
	xor eax, eax
	call say
	test r14, r14
	lea rax, [rip + aSomethingIsMis]
	lea rsi, [rip + aEverythingRead]
	lea rdi, [rip + aLookS]
	cmove rsi, rax
	test r15b, r15b
	cmove rsi, rax
	test ebx, ebx
	cmovne rsi, rax
	xor eax, eax
	call say
	jmp .L3c1dc
.L3be01:
	mov r13d, dword ptr [rbp - 56]
	test r15d, r15d
	je .L3be1f
	mov r12d, dword ptr [rbp - 44]
	lea rdi, [rip + aAStartWithoutM]
	mov eax, 2
	jmp .L3bf02
.L3be1f:
	mov r12d, dword ptr [rbp - 44]
	mov edi, r12d
	call read_mods
	test eax, eax
	je .L3bef6
	lea rsi, [rbp - 1328]
	mov edi, 4
	mov dword ptr [rip + g_start], 3
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1328], 1000
	lea rdi, [rip + aTimeSLluMsAfte]
	lea rsi, [rip + aFolderRead]
	mulx rdx, rdx, qword ptr [rbp - 1320]
	shr rdx, 18
	add rdx, rax
	sub rdx, qword ptr [rip + g_born]
	xor eax, eax
	call say
	lea r15, [rip + vp_host_end]
	mov rbx, r15
	sub rbx, qword ptr [rip + vp_host_begin_ptr]
	mov rdi, rbx
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L3bff9
	lea r14, [rip + vp_host_begin]
	mov rdx, r15
	mov rdi, rax
	mov qword ptr [rbp - 112], rax
	sub rdx, r14
	mov rsi, r14
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rip + g_game]
	cmp r15, r14
	jne .L3c003
.L3bee0:
	mov rsi, qword ptr [rax]
	lea rdi, [rip + aErrorThereIsNo]
	xor eax, eax
	call say
	jmp .L3c1d2
.L3bef6:
	lea rdi, [rip + aNoModsToStart]
	mov eax, 1
.L3bf02:
	mov dword ptr [rip + g_start], eax
	xor eax, eax
	call say
	lea rsi, [rbp - 1328]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1328], 1000
	mulx rbx, rbx, qword ptr [rbp - 1320]
	mov edi, dword ptr [rip + fd]
	shr rbx, 18
	add rbx, rax
	test edi, edi
	js .L3bf56
	call qword ptr [rip + close_ptr]
.L3bf56:
	lea rdi, [rip + g_run]
	mov edx, 6576
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov eax, r12d
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rip + g_run], r12d
	mov qword ptr [rip + long_670280], rbx
	mov qword ptr [rip + long_670278], rbx
	mov qword ptr [rbp - 1328], rax
	movabs rax, -9223372036854644741
	mov qword ptr [rbp - 1320], rax
	vmovdqu xmmword ptr [rbp - 1312], xmm0
	call qword ptr [rip + kqueue_ptr]
	mov dword ptr [rip + fd], eax
	test eax, eax
	js .L3c1dc
	lea rsi, [rbp - 1328]
	mov edi, eax
	mov edx, 1
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + kevent_ptr]
	test eax, eax
	je .L3c1dc
	mov edi, dword ptr [rip + fd]
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + fd], 4294967295
	jmp .L3c1dc
.L3bff9:
	mov eax, 4294967295
	jmp .L3c1e1
.L3c003:
	mov r10, qword ptr [rbp - 112]
.L3c007:
	cmp rbx, 504
	jb .L3c18b
	cmp dword ptr [r10], 1414744150
	jne .L3c18b
	mov esi, dword ptr [r10 + 4]
	cmp esi, 27
	jne .L3c194
	mov rcx, qword ptr [r10 + 16]
	add rcx, 8
	cmp rcx, rbx
	ja .L3c1bb
	mov rcx, qword ptr [r10 + 96]
	add rcx, 8
	cmp rcx, rbx
	ja .L3c1bb
	mov r11, qword ptr [r10 + 272]
	add r11, qword ptr [r10 + 280]
	mov rdx, qword ptr [r10 + 384]
	lea rcx, [r11 + 4*rdx]
	cmp rcx, 504
	jb .L3c1c4
	cmp rbx, rcx
	jb .L3c1c4
	mov rsi, qword ptr [r10 + 368]
	cmp rsi, qword ptr [rax + 8]
	je .L3c1f3
	add r10, rcx
	sub rbx, rcx
	jne .L3c007
	jmp .L3bee0
.L3c0a1:
	lea rdi, [rip + aTheFirstBytesO_0]
.L3c0a8:
	xor eax, eax
	call say
	mov eax, 4294967295
	jmp .L3c1e1
.L3c0b9:
	movabs r14, -8935141660703064064
	mov rax, rsi
	and rax, r14
	or qword ptr [rip + g_page_marks], rax
	test sil, sil
	js .L3bc20
	lea r15, [rip + data_7c7590]
	mov eax, 2334
	movabs r12, 4503599627366400
	mov edx, 8
	and rsi, r12
	bextr rax, rbx, rax
	lea rdi, [rsi + 8*rax]
	lea rsi, [rbp - 1328]
	add rdi, qword ptr [r15]
	.byte 0x67,0xe8,0x10,0xfc,0x05,0x00
	mov ecx, 2
	mov qword ptr [rbp - 112], rcx
	test eax, eax
	jne .L3c180
	mov rsi, qword ptr [rbp - 1328]
	test sil, 1
	je .L3c180
	mov rax, rsi
	and rax, r14
	or qword ptr [rip + g_page_marks], rax
	test sil, sil
	js .L3c182
	mov edi, ebx
	and rsi, r12
	mov edx, 8
	shr edi, 18
	and edi, 4088
	or rdi, rsi
	add rdi, qword ptr [r15]
	lea rsi, [rbp - 1328]
	.byte 0x67,0xe8,0xbe,0xfb,0x05,0x00
	mov ecx, 1
	mov qword ptr [rbp - 112], rcx
	test eax, eax
	jne .L3c180
	mov rsi, qword ptr [rbp - 1328]
	test sil, 1
	jne .L3c7e0
.L3c180:
	xor esi, esi
.L3c182:
	mov r12d, dword ptr [rbp - 44]
	jmp .L3bc20
.L3c18b:
	lea rdi, [rip + aErrorDataHostB]
	jmp .L3c1cb
.L3c194:
	lea rax, [rip + aTheNewLoader]
	lea rcx, [rip + aANewInGamePart]
	lea rdi, [rip + aErrorTheInGame]
	mov edx, 27
	cmova rcx, rax
	xor eax, eax
	call say
	jmp .L3c1d2
.L3c1bb:
	lea rdi, [rip + aErrorTheInGame_0]
	jmp .L3c1cb
.L3c1c4:
	lea rdi, [rip + aErrorTheInGame_1]
.L3c1cb:
	xor eax, eax
	call say
.L3c1d2:
	mov rdi, qword ptr [rbp - 112]
	call qword ptr [rip + free_ptr]
.L3c1dc:
	mov eax, 4294967294
.L3c1e1:
	add rsp, 1800
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L3c1f3:
	mov rsi, qword ptr [rip + g_shift]
	test rsi, rsi
	je .L3c26f
	test rdx, rdx
	je .L3c627
	lea rcx, [r10 + r11]
	xor edi, edi
.L3c20e:
	mov eax, dword ptr [rcx + 4*rdi]
	mov r8, r11
	sub r8, rax
	jb .L3c63f
	cmp r8, 3
	jbe .L3c63f
	mov r8d, dword ptr [r10 + rax]
	cmp r8, 4194304
	jb .L3c64b
	lea r9, [rsi + r8]
	shr r9, 31
	jne .L3c64b
	add r8d, esi
	inc rdi
	mov dword ptr [r10 + rax], r8d
	cmp rdx, rdi
	jne .L3c20e
	lea rdi, [rip + aInGamePartMove]
	xor eax, eax
	mov rbx, r10
	mov r14, r11
	call say
	mov r11, r14
	mov r10, rbx
.L3c26f:
	lea rdi, [rbp - 1832]
	mov edx, 504
	mov rsi, r10
	mov qword ptr [rbp - 104], r11
	mov qword ptr [rbp - 192], r10
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rip + g_from_folder_1]
	mov rdi, qword ptr [rip + g_from_folder_0]
	lea rsi, [rcx + 4194304]
	mov qword ptr [rbp - 256], rcx
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L3c633
	lea rdi, [rip + block_d7074]
	mov qword ptr [rbp - 272], rax
	mov qword ptr [rip + g_from_folder_0], 0
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L3c669
	mov rdi, rax
	mov r15, rax
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L3c660
	mov rdx, rax
	mov rax, qword ptr [rbp - 272]
	mov rcx, qword ptr [rbp - 256]
	mov r14, qword ptr [rip + strncmp_ptr]
	mov dword ptr [rbp - 120], 0
	mov dword ptr [rbp - 56], r13d
	mov qword ptr [rbp - 72], r15
	add rax, rcx
	mov qword ptr [rbp - 264], rax
	xor eax, eax
	mov qword ptr [rbp - 136], rax
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	mov rax, rdx
.L3c33a:
	movzx ebx, byte ptr [rax + 8]
	cmp bl, 46
	je .L3c56c
	add rax, 8
	mov rdi, rax
	mov qword ptr [rbp - 88], rax
	call qword ptr [rip + strlen_ptr]
	cmp rax, 287
	ja .L3c56c
	mov qword ptr [rbp - 232], rax
	cmp rax, 4
	jb .L3c3b5
	mov rcx, rax
	mov rax, qword ptr [rbp - 88]
	lea r15, [rip + strcasecmp]
	lea rsi, [rip + aNew]
	lea r14, [rax + rcx - 4]
	mov rdi, r14
	call r15
	test eax, eax
	je .L3c565
	mov rdi, r14
	lea rsi, [rip + aLog]
	call r15
	mov r14, qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L3c56c
.L3c3b5:
	mov rdi, qword ptr [rbp - 88]
	mov edx, 5
	lea rsi, [rip + aLogs]
	call r14
	test eax, eax
	je .L3c56c
	lea r12, [rbp - 640]
	test bl, bl
	je .L3c46c
	mov r14, qword ptr [rbp - 88]
	jmp .L3c3fa
.L3c3e5:
	mov al, 43
.L3c3e7:
	mov byte ptr [r12], al
	inc r12
	movzx ebx, byte ptr [r14 + r13]
	add r14, r13
	test bl, bl
	je .L3c46c
.L3c3fa:
	mov rax, qword ptr [rip + strncmp_ptr]
	mov edx, 3
	mov rdi, r14
	lea rsi, [rip + a2b]
	mov r13d, 3
	mov r15, rax
	call rax
	test eax, eax
	je .L3c3e5
	mov edx, 3
	mov rdi, r14
	lea rsi, [rip + a25]
	call r15
	test eax, eax
	je .L3c461
	mov edx, 3
	mov rdi, r14
	lea rsi, [rip + a2e]
	call r15
	test eax, eax
	je .L3c465
	cmp bl, 43
	movzx eax, bl
	mov ecx, 47
	mov r13d, 1
	cmove eax, ecx
	jmp .L3c3e7
.L3c461:
	mov al, 37
	jmp .L3c3e7
.L3c465:
	mov al, 46
	jmp .L3c3e7
.L3c46c:
	lea rdi, [rbp - 640]
	mov byte ptr [r12], 0
	call qword ptr [rip + strlen_ptr]
	cmp rax, 95
	jbe .L3c491
	mov r12d, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 56]
	jmp .L3c565
.L3c491:
	mov rcx, qword ptr [rbp - 232]
	mov r12d, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 56]
	lea rbx, [rip + strcasecmp]
	cmp rcx, 4
	jb .L3c4da
	mov rax, qword ptr [rbp - 88]
	lea rsi, [rip + aAsi]
	lea r14, [rax + rcx - 4]
	mov rdi, r14
	call rbx
	test eax, eax
	je .L3c553
	mov rdi, r14
	lea rsi, [rip + aDll]
	call rbx
	test eax, eax
	je .L3c553
.L3c4da:
	mov rcx, qword ptr [rbp - 88]
	lea rbx, [rbp - 1328]
	mov esi, 512
	lea rdx, [rip + aDataLeonidaMod_4]
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	lea rsi, [rbp - 784]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L3c565
	movzx eax, word ptr [rbp - 776]
	and eax, 61440
	cmp eax, 32768
	jne .L3c565
	mov rdi, qword ptr [rbp - 88]
	call qword ptr [rip + strlen_ptr]
	lea rcx, [rip + strcasecmp]
	cmp rax, 4
	jae .L3c587
.L3c53a:
	mov r15, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 136]
	cmp dword ptr [rbp - 120], eax
	jge .L3c5ac
	mov r14, qword ptr [rbp - 64]
	jmp .L3c5d4
.L3c553:
	mov rsi, qword ptr [rbp - 88]
	lea rdi, [rip + aRefusedAProgra]
	xor eax, eax
	call say
.L3c565:
	mov r14, qword ptr [rip + strncmp_ptr]
.L3c56c:
	mov r15, qword ptr [rbp - 72]
.L3c570:
	mov rdi, r15
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	jne .L3c33a
	jmp .L3d8b6
.L3c587:
	mov rdx, qword ptr [rbp - 88]
	lea rsi, [rip + aPng]
	lea rdi, [rdx + rax - 4]
	call rcx
	test eax, eax
	jne .L3c53a
	cmp qword ptr [rbp - 712], 1048576
	jg .L3c565
	jmp .L3c53a
.L3c5ac:
	mov rax, qword ptr [rbp - 136]
	mov rdi, qword ptr [rbp - 64]
	lea eax, [rax + rax + 64]
	mov qword ptr [rbp - 136], rax
	cdqe
	imul rsi, rax, 296
	call qword ptr [rip + realloc_ptr]
	mov r14, rax
.L3c5d4:
	test r14, r14
	je .L3d8ae
	mov r12d, dword ptr [rbp - 120]
	mov rsi, qword ptr [rbp - 88]
	movsxd rax, r12d
	imul rbx, rax, 296
	lea rdi, [r14 + rbx]
	call qword ptr [rip + strcpy_ptr]
	mov rax, qword ptr [rbp - 712]
	inc r12d
	mov qword ptr [rbp - 64], r14
	mov r13d, dword ptr [rbp - 56]
	mov dword ptr [rbp - 120], r12d
	mov r12d, dword ptr [rbp - 44]
	mov qword ptr [r14 + rbx + 288], rax
	mov r14, qword ptr [rip + strncmp_ptr]
	jmp .L3c570
.L3c627:
	lea rdi, [rip + aErrorThisInGam]
	jmp .L3c1cb
.L3c633:
	lea rdi, [rip + aErrorNoMemoryF]
	jmp .L3c1cb
.L3c63f:
	lea rdi, [rip + aErrorTheAddres]
	jmp .L3c1cb
.L3c64b:
	mov esi, eax
	lea rdi, [rip + aErrorNoGameAdd]
	xor eax, eax
	call say
	jmp .L3c1d2
.L3c660:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
.L3c669:
	xor eax, eax
	mov dword ptr [rip + g_left_out_1], 0
	mov qword ptr [rbp - 64], rax
.L3c679:
	xor eax, eax
	mov qword ptr [rbp - 120], rax
.L3c67f:
	mov rdi, qword ptr [rip + g_left_out_0]
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 192]
	lea rdi, [rbp - 1328]
	mov edx, 504
	mov qword ptr [rip + g_from_folder_1], 0
	mov qword ptr [rip + g_left_out_0], rax
	call qword ptr [rip + memcpy_ptr]
	mov rbx, qword ptr [rbp - 1056]
	cmp rbx, 504
	jb .L3c771
	mov rax, qword ptr [rbp - 1048]
	lea rcx, [rax + rbx]
	cmp rcx, qword ptr [rbp - 104]
	jne .L3c771
	cmp rax, qword ptr [rbp - 1040]
	ja .L3c771
	mov rdx, qword ptr [rbp - 1296]
	mov rax, qword ptr [rip + g_from_folder_2]
	cmp rdx, rbx
	cmovbe rdx, rbx
	test rax, rax
	je .L3c73f
	mov rcx, qword ptr [rbp - 192]
	add rdx, 16383
	and rdx, -16384
	mov qword ptr [rbp - 1016], rdx
	mov qword ptr [rbp - 1008], rax
	mov qword ptr [rcx + 312], rdx
	add rdx, rax
	mov qword ptr [rcx + 320], rax
.L3c73f:
	lea rsi, [rdx + 4095]
	and rsi, -4096
	cmp rsi, 33554433
	jb .L3c77d
	lea rdi, [rip + aErrorTheModsTa]
	mov edx, 33554432
	xor eax, eax
	xor r15d, r15d
	call say
	jmp .L3ccd8
.L3c771:
	lea rdi, [rip + aErrorTheInGame_1]
	jmp .L3ccce
.L3c77d:
	mov r12, qword ptr [rbp - 976]
	mov qword ptr [rbp - 88], rsi
	mov qword ptr [rbp - 232], rdx
	test r12, r12
	je .L3ca80
	lea rdi, [rip + file]
	xor esi, esi
	xor eax, eax
	xor r14d, r14d
	call qword ptr [rip + open_ptr]
	mov r15d, eax
	call disk_clear
	test r15d, r15d
	js .L3c82e
	lea rsi, [rbp - 640]
	mov edi, r15d
	call qword ptr [rip + fstat_ptr]
	lea rcx, [rip + aNotAPackageOfT]
	mov qword ptr [rbp - 72], rcx
	test eax, eax
	je .L3c83e
	xor r14d, r14d
	jmp .L3ca19
.L3c7e0:
	mov rax, rsi
	and rax, r14
	or qword ptr [rip + g_page_marks], rax
	test sil, sil
	js .L3c182
	shr ebx, 9
	and rsi, r12
	mov edx, 8
	and ebx, 4088
	or rbx, rsi
	add rbx, qword ptr [r15]
	lea rsi, [rbp - 1328]
	mov rdi, rbx
	.byte 0x67,0xe8,0x03,0xf5,0x05,0x00
	test eax, eax
	je .L3c87a
	xor eax, eax
	xor esi, esi
	mov qword ptr [rbp - 112], rax
	jmp .L3c182
.L3c82e:
	lea rax, [rip + aNotThere]
	mov qword ptr [rbp - 72], rax
	jmp .L3ca19
.L3c83e:
	mov qword ptr [rbp - 64], rbx
	xor r14d, r14d
	xor ebx, ebx
	mov dword ptr [rbp - 56], r13d
.L3c84b:
	cmp rbx, 39
	ja .L3c8a0
	mov edx, 40
	lea rsi, [rbp + rbx - 784]
	mov edi, r15d
	mov rcx, rbx
	sub rdx, rbx
	call qword ptr [rip + pread_ptr]
	add rbx, rax
	test rax, rax
	jg .L3c84b
	jmp .L3ca11
.L3c87a:
	mov rsi, qword ptr [rbp - 1328]
	xor eax, eax
	mov qword ptr [rbp - 112], rax
	test sil, 1
	je .L3c180
	and r14, rsi
	or qword ptr [rip + g_page_marks], r14
	jmp .L3c182
.L3c8a0:
	xor r14d, r14d
	cmp dword ptr [rbp - 784], 1279870550
	jne .L3ca11
	cmp dword ptr [rbp - 780], 1
	mov r13d, dword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 64]
	jne .L3ca19
	mov rax, qword ptr [rbp - 760]
	cmp rax, qword ptr [rbp - 568]
	jne .L3c9fa
	cmp qword ptr [rbp - 768], r12
	jne .L3ca03
	mov r12d, dword ptr [rbp - 776]
	mov r13d, dword ptr [rbp - 772]
	call disk_clear
	lea rax, [rip + aItsIndexDoesNo]
	xor r14d, r14d
	mov qword ptr [rbp - 72], rax
	cmp r12, 65536
	ja .L3ca11
	cmp r13d, 8388608
	ja .L3ca11
	mov rbx, qword ptr [rip + calloc_ptr]
	lea rax, [r12 + 4*r12]
	mov edi, 1
	lea r14, [r13 + 8*rax + 16]
	mov rsi, r14
	call rbx
	cmp r12d, 1
	mov edi, r12d
	mov rcx, rbx
	mov esi, 40
	mov rbx, rax
	mov qword ptr [rip + g_disk], rax
	adc edi, 0
	call rcx
	mov qword ptr [rip + data_671c28], rax
	test rbx, rbx
	je .L3dbec
	test rax, rax
	je .L3dbec
	movabs rax, 5558715478
	mov dword ptr [rip + data_671c20], r14d
	mov dword ptr [rip + data_671c24], r12d
	mov qword ptr [rbx], rax
	mov dword ptr [rbx + 8], r12d
	mov r12d, dword ptr [rbp - 776]
	mov dword ptr [rbx + 12], r13d
	lea rdi, [8*r12 + 1]
	call qword ptr [rip + malloc_ptr]
	lea rcx, [rip + aCannotBeRead]
	mov r14, rax
	mov qword ptr [rbp - 72], rcx
	test r14, r14
	je .L3dbf1
	shl r12, 3
	add rbx, 16
	xor r13d, r13d
	lea r12, [r12 + 4*r12]
.L3c9d3:
	mov rdx, r12
	sub rdx, r13
	jbe .L3dbf9
	lea rsi, [rbx + r13]
	lea rcx, [r13 + 40]
	mov edi, r15d
	call qword ptr [rip + pread_ptr]
	add r13, rax
	test rax, rax
	jg .L3c9d3
	jmp .L3ca11
.L3c9fa:
	lea rax, [rip + aCopiedOnlyInPa]
	jmp .L3ca0a
.L3ca03:
	lea rax, [rip + aBelongsToAnoth]
.L3ca0a:
	xor r14d, r14d
	mov qword ptr [rbp - 72], rax
.L3ca11:
	mov r13d, dword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 64]
.L3ca19:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.L3ca22:
	mov rsi, qword ptr [rbp - 72]
	lea rdi, [rip + aFilesPakSS]
	lea rdx, [rip + file]
	xor eax, eax
	call say
	call disk_clear
	test r15d, r15d
	js .L3ca4e
	mov edi, r15d
	call qword ptr [rip + close_ptr]
.L3ca4e:
	cmp qword ptr [rbp - 968], 0
	je .L3ca72
	lea rdi, [rip + aErrorThisInGam_0]
	xor eax, eax
	xor r15d, r15d
	call say
	mov r12d, dword ptr [rbp - 44]
	jmp .L3ccd8
.L3ca72:
	lea rdi, [rip + aGoingOnWithout]
	xor eax, eax
	call say
.L3ca80:
	cmp dword ptr [rip + data_671c24], 0
	mov qword ptr [rbp - 64], rbx
	mov dword ptr [rbp - 56], r13d
	je .L3cb1f
	mov rcx, qword ptr [rip + g_disk]
	movabs r15, 8589918208
	mov r12d, 48
	xor ebx, ebx
	lea r14, [rip + disk_dll_size_l]
	xor r13d, r13d
	jmp .L3cacc
.L3caba:
	mov eax, dword ptr [rip + data_671c24]
	inc rbx
	add r12, 40
	cmp rbx, rax
	jae .L3cafc
.L3cacc:
	test byte ptr [rcx + r12], 1
	je .L3caba
	mov edi, ebx
	mov rsi, r14
	call disk_layout
	mov rcx, qword ptr [rip + g_disk]
	test eax, eax
	jne .L3caba
	mov eax, dword ptr [rip + disk_dll_size_l]
	add rax, 16383
	and rax, r15
	add r13, rax
	jmp .L3caba
.L3cafc:
	cmp r13, 67108865
	jb .L3cb22
	shr r13, 10
	lea rdi, [rip + aErrorTheLargeD]
	mov edx, 65536
	xor eax, eax
	mov rsi, r13
	call say
.L3cb1f:
	xor r13d, r13d
.L3cb22:
	mov edi, dword ptr [rip + g_pak]
	test edi, edi
	js .L3cb32
	call qword ptr [rip + close_ptr]
.L3cb32:
	lea rdi, [rip + aDataLeonidaMod_6]
	xor esi, esi
	xor eax, eax
	xor r14d, r14d
	call qword ptr [rip + open_ptr]
	mov dword ptr [rip + g_pak], eax
	mov qword ptr [rbp - 72], r13
	test eax, eax
	js .L3cb8b
	mov r12, qword ptr [rip + pread_ptr]
	mov ebx, eax
	xor r14d, r14d
	lea r15, [rip + g_index]
.L3cb67:
	cmp r14, 15
	ja .L3cb9b
	mov edx, 16
	lea rsi, [r15 + r14]
	mov edi, ebx
	mov rcx, r14
	sub rdx, r14
	call r12
	add r14, rax
	test rax, rax
	jg .L3cb67
	jmp .L3cbf1
.L3cb8b:
	lea rdi, [rip + aNoPicturePacka]
	xor eax, eax
	call say
	jmp .L3cc18
.L3cb9b:
	cmp dword ptr [rip + g_index], 1262571606
	jne .L3cbf1
	cmp dword ptr [rip + int_6e6634], 1
	jne .L3cbf1
	mov eax, dword ptr [rip + int_6e6638]
	cmp rax, 21844
	ja .L3cbf1
	mov ebx, dword ptr [rip + g_pak]
	shl rax, 3
	xor r13d, r13d
	lea r14, [rax + 2*rax]
.L3cbcf:
	mov rdx, r14
	sub rdx, r13
	jbe .L3d83c
	lea rsi, [r13 + r15 + 16]
	lea rcx, [r13 + 16]
	mov edi, ebx
	call r12
	add r13, rax
	test rax, rax
	jg .L3cbcf
.L3cbf1:
	lea rdi, [rip + aThePicturePack]
	xor eax, eax
	xor r14d, r14d
	call say
	mov edi, dword ptr [rip + g_pak]
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + g_pak], 4294967295
.L3cc18:
	mov rbx, qword ptr [rbp - 64]
	mov dword ptr [rbp - 136], r14d
	cmp rbx, 1304
	jae .L3ce5c
	xor r14d, r14d
.L3cc33:
	mov r12d, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 56]
	lea rsi, [rbp - 640]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 640], 1000
	lea rdi, [rip + aTimeSLluMsAfte]
	lea rsi, [rip + aFilesReady]
	mulx rdx, rdx, qword ptr [rbp - 632]
	shr rdx, 18
	add rdx, rax
	sub rdx, qword ptr [rip + g_born]
	xor eax, eax
	call say
	call install_lock
	test r14, r14
	je .L3cf65
	mov eax, dword ptr [r14 + 20]
	test rax, rax
	je .L3cf65
	mov edx, dword ptr [r14 + 24]
	test edx, 16383
	je .L3cef1
.L3ccb9:
	lea rdi, [rip + aMemoryTheListO]
	xor eax, eax
	call say
.L3ccc7:
	lea rdi, [rip + aGivingUpOnThis]
.L3ccce:
	xor eax, eax
	xor r15d, r15d
	call say
.L3ccd8:
	mov ebx, 4294967294
.L3ccdd:
	mov edi, dword ptr [rip + g_install_lock]
	test edi, edi
	js .L3cced
	call qword ptr [rip + close_ptr]
.L3cced:
	mov r14, qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rbp - 272]
	mov dword ptr [rip + g_install_lock], 4294967295
	call r14
	mov rdi, qword ptr [rbp - 112]
	call r14
	mov eax, ebx
	test ebx, ebx
	jne .L3c1e1
	mov qword ptr [rip + base_glob], r15
	cmp r13d, 9
	je .L3cd38
	cmp r13d, 8
	jne .L3cd41
	lea rdi, [rip + aModeInitNothin]
	jmp .L3b787
.L3cd38:
	mov rbx, qword ptr [rip + g_near]
	jmp .L3cd4c
.L3cd41:
	mov rbx, qword ptr [rip + g_near]
	add rbx, 16
.L3cd4c:
	cmp byte ptr [rip + g_only_data], 0
	lea rax, [rip + aTheScriptSlots_0]
	lea rsi, [rip + aHookOnTheScrip]
	lea rdi, [rip + aStepS]
	cmovne rsi, rax
	xor eax, eax
	call say
	cmp byte ptr [rip + g_only_data], 1
	jne .L3cde2
	call install_lock
	test r13d, r13d
	je .L3ceb1
.L3cd8a:
	mov rsi, qword ptr [rip + g_near]
	mov edi, r12d
	call gate_open
	mov edi, dword ptr [rip + g_install_lock]
	mov ebx, eax
	test edi, edi
	js .L3cdab
	call qword ptr [rip + close_ptr]
.L3cdab:
	mov dword ptr [rip + g_install_lock], 4294967295
	test ebx, ebx
	jne .L3cee5
	mov ecx, 1024
	add rcx, qword ptr [rip + g_near]
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rip + aInGamePartInst]
	mov rdx, r15
	xor eax, eax
	call say
	jmp .L3d8a7
.L3cde2:
	mov rax, qword ptr [rip + g_game]
	mov edi, r12d
	mov rdx, rbx
	mov rsi, qword ptr [rax + 256]
	call patch
	mov ecx, eax
	mov eax, 4294967294
	test ecx, ecx
	jne .L3c1e1
	mov rax, qword ptr [rbp - 1648]
	lea rsi, [r15 + 192]
	lea rdx, [rbp - 1328]
	mov ecx, 8
	mov edi, r12d
	mov qword ptr [rbp - 1328], 0
	mov r14, r15
	add rax, r15
	mov qword ptr [rbp - 640], rax
	call mem_read
	test eax, eax
	je .L3d7da
	mov qword ptr [rbp - 1328], 0
	jmp .L3d87b
.L3ce5c:
	mov rsi, qword ptr [rbp - 192]
	xor r14d, r14d
	movabs rcx, 3550891808262213718
	xor eax, eax
	jmp .L3ce8a
.L3ce74:
	lea rdx, [rax + 8]
	add rax, 1312
	cmp rax, rbx
	mov rax, rdx
	ja .L3cc33
.L3ce8a:
	cmp qword ptr [rsi + rax], rcx
	jne .L3ce74
	cmp qword ptr [rsi + rax + 8], 0
	jne .L3ce74
	mov edx, dword ptr [rsi + rax + 20]
	dec edx
	cmp edx, 160
	jae .L3ce74
	add rax, rsi
	mov r14, rax
	jmp .L3cc33
.L3ceb1:
	lea rdx, [rbp - 1832]
	mov edi, r12d
	mov rsi, r15
	call turn_on
	test eax, eax
	je .L3cd8a
	mov edi, dword ptr [rip + g_install_lock]
	test edi, edi
	js .L3cedb
	call qword ptr [rip + close_ptr]
.L3cedb:
	mov dword ptr [rip + g_install_lock], 4294967295
.L3cee5:
	lea rdi, [rip + aCouldNotChange]
	jmp .L3b787
.L3cef1:
	mov esi, dword ptr [r14 + 28]
	test rsi, rsi
	je .L3ccb9
	mov ecx, esi
	and ecx, 16383
	jne .L3ccb9
	mov ecx, dword ptr [r14 + 16]
	add rsi, rdx
	cmp rsi, rcx
	ja .L3ccb9
	lea rdx, [rax - 1]
	xor edi, edi
.L3cf22:
	cmp rdx, rdi
	je .L3cf65
	mov rsi, rdi
	mov edi, dword ptr [r14 + 8*rdi + 32]
	test edi, 16383
	jne .L3cf59
	mov r8d, dword ptr [r14 + 8*rsi + 36]
	test r8, r8
	je .L3cf59
	mov r9d, r8d
	and r9d, 16383
	jne .L3cf59
	add r8, rdi
	lea rdi, [rsi + 1]
	cmp r8, rcx
	jbe .L3cf22
.L3cf59:
	inc rsi
	cmp rsi, rax
	jb .L3ccb9
.L3cf65:
	mov rax, qword ptr [rbp - 256]
	mov rcx, qword ptr [rbp - 192]
	mov qword ptr [rbp - 104], r14
	lea r14, [rip + mdbg_copyout]
	movsxd rdx, r13d
	mov r15b, 1
	mov qword ptr [rbp - 256], rdx
	add qword ptr [rbp - 120], rax
	lea rax, [rcx + rbx]
	xor ebx, ebx
	mov qword ptr [rbp - 264], rax
	jmp .L3cfd6
.L3cf9e:
	mov ecx, 3
.L3cfa3:
	lea rdi, [rip + aCouldNotWriteI]
	mov esi, ecx
	xor eax, eax
	vzeroupper
	call say
	mov qword ptr [rbp - 176], 0
.L3cfc1:
	mov ebx, 1
	test r15b, 1
	mov r15d, 0
	je .L3ccc7
.L3cfd6:
	lea rdi, [rip + aStepWritingInt]
	mov esi, ebx
	xor eax, eax
	call say
	test r15b, 1
	je .L3cffa
	mov rax, qword ptr [rip + g_game]
	mov ecx, 400
	jmp .L3d00f
.L3cffa:
	cmp byte ptr [rip + g_only_data], 1
	jne .L3d017
	mov rax, qword ptr [rip + g_game]
	mov ecx, 368
.L3d00f:
	add rax, rcx
	mov rsi, qword ptr [rax]
	jmp .L3d019
.L3d017:
	xor esi, esi
.L3d019:
	lea rax, [rbp - 176]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbp - 184], 0
	mov dword ptr [rbp - 180], ebx
	vmovdqu xmmword ptr [rax], xmm0
	mov qword ptr [rbp - 160], rsi
	mov qword ptr [rbp - 152], 0
	test rsi, rsi
	je .L3d109
	mov ecx, 8
	mov edi, r12d
	lea rdx, [rbp - 152]
	mov qword ptr [rbp - 152], 0
	call r14
	test eax, eax
	je .L3d0bd
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L3cfc1
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0xff,0xfb,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L3cfc1
	mov edi, ebx
	.byte 0x67,0xe8,0xd7,0xfc,0x05,0x00
	mov edi, ebx
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0xa8,0xfd,0x05,0x00
	jmp .L3cfc1
.L3d0bd:
	mov rax, qword ptr [rbp - 152]
	mov rcx, rax
	shr rcx, 47
	jne .L3cfc1
	mov rcx, qword ptr [rip + g_game]
	cmp rax, qword ptr [rcx + 280]
	jb .L3cfc1
	mov rsi, qword ptr [rbp - 160]
	test rsi, rsi
	je .L3d109
	and rsi, -16384
	mov edi, r12d
	call physical_page
	test rax, rax
	je .L3cfc1
.L3d109:
	mov edi, r12d
	lea rsi, [rbp - 184]
	call borrow_find
	test eax, eax
	jne .L3cfc1
	cmp qword ptr [rbp - 160], 0
	je .L3d1b2
	vmovups ymm1, ymmword ptr [rip + block_dd230]
	vmovdqu ymm0, ymmword ptr [rip + borrow_code_kCode]
	vmovups ymm2, ymmword ptr [rip + block_dd250]
	mov rax, qword ptr [rbp - 168]
	mov rcx, qword ptr [rbp - 152]
	lea rsi, [rbp - 514]
	movabs rdx, -3682819415620976640
	vmovups ymmword ptr [rbp - 608], ymm1
	vmovdqu ymm1, ymmword ptr [rip + data_dd26e]
	vmovups ymmword ptr [rbp - 576], ymm2
	vmovdqu ymmword ptr [rbp - 640], ymm0
	vmovdqu ymmword ptr [rbp - 546], ymm1
	mov qword ptr [rbp - 620], rax
	mov qword ptr [rsi + 6], rdx
	mov qword ptr [rsi], 47945
	mov rsi, qword ptr [rbp - 176]
	mov qword ptr [rbp - 512], rcx
	jmp .L3d26a
.L3d1b2:
	vmovups ymm2, ymmword ptr [rip + block_dd230]
	vmovups ymm1, ymmword ptr [rip + block_dd250]
	mov rdx, qword ptr [rip + g_game]
	vmovdqu ymm0, ymmword ptr [rip + borrow_code_kCode]
	mov rcx, qword ptr [rbp - 168]
	lea rdi, [rbp - 514]
	mov rsi, qword ptr [rbp - 176]
	mov rax, qword ptr [rdx + 264]
	vmovups ymmword ptr [rbp - 608], ymm2
	vmovups ymmword ptr [rbp - 576], ymm1
	vmovups ymm2, ymmword ptr [rip + block_dd270]
	vmovdqu ymm1, ymmword ptr [rip + data_dd27c]
	vmovdqu ymmword ptr [rbp - 640], ymm0
	sub rax, rsi
	vmovups ymmword ptr [rbp - 544], ymm2
	vmovdqu ymmword ptr [rbp - 532], ymm1
	mov qword ptr [rbp - 620], rcx
	movzx ecx, word ptr [rdx + 276]
	mov word ptr [rdi + 4], cx
	mov ecx, dword ptr [rdx + 272]
	mov dword ptr [rdi], ecx
	lea rcx, [rax + 2147483517]
	shr rcx, 32
	mov ecx, 1
	jne .L3cfa3
	add eax, 4294967165
	mov byte ptr [rbp - 508], -23
	mov dword ptr [rbp - 507], eax
.L3d26a:
	mov ecx, 140
	mov edi, r12d
	lea rdx, [rbp - 640]
	vzeroupper
	call mem_write
	mov ecx, 2
	test eax, eax
	jne .L3cfa3
	mov rsi, qword ptr [rbp - 176]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 140
	mov edi, r12d
	lea rdx, [rbp - 784]
	vmovdqu ymmword ptr [rbp - 688], ymm0
	vmovdqu ymmword ptr [rbp - 784], ymm0
	vmovdqu ymmword ptr [rbp - 752], ymm0
	vmovdqu ymmword ptr [rbp - 720], ymm0
	vmovdqu ymmword ptr [rbp - 676], ymm0
	vzeroupper
	call r14
	test eax, eax
	je .L3d323
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L3cf9e
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x99,0xf9,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L3cf9e
	mov edi, ebx
	.byte 0x67,0xe8,0x71,0xfa,0x05,0x00
	mov edi, ebx
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x42,0xfb,0x05,0x00
	jmp .L3cf9e
.L3d323:
	mov edx, 140
	lea rdi, [rbp - 784]
	lea rsi, [rbp - 640]
	call qword ptr [rip + memcmp_ptr]
	mov ecx, 3
	test eax, eax
	jne .L3cfa3
	cmp byte ptr [rip + g_only_data], 1
	jne .L3d3c6
	mov rbx, qword ptr [rbp - 176]
	mov edi, dword ptr [rbp - 44]
	mov r12, rbx
	add rbx, 16523
	and r12, -16384
	and rbx, -16384
	sub rbx, r12
	mov rsi, r12
	mov rdx, rbx
	call mem_make_executable
	test eax, eax
	jne .L3d398
	mov edi, dword ptr [rbp - 44]
	mov rsi, r12
	mov rdx, rbx
	call page_set_execute
	test eax, eax
	je .L3d3b6
.L3d398:
	lea rdi, [rip + aCouldNotMakeTh]
	xor eax, eax
	call say
	mov qword ptr [rbp - 176], 0
	jmp .L3d43f
.L3d3b6:
	call kernel_rest
	mov edi, 1000000
	call qword ptr [rip + usleep_ptr]
.L3d3c6:
	mov rsi, qword ptr [rbp - 160]
	test rsi, rsi
	je .L3d3e3
	mov edi, dword ptr [rbp - 44]
	mov ecx, 8
	lea rdx, [rbp - 176]
	jmp .L3d42a
.L3d3e3:
	mov rcx, qword ptr [rip + g_game]
	mov rax, qword ptr [rbp - 176]
	mov rsi, qword ptr [rcx + 264]
	sub rax, rsi
	lea rcx, [rax + 2147483643]
	shr rcx, 32
	jne .L3d433
	mov edi, dword ptr [rbp - 184]
	add eax, -5
	mov ecx, 5
	lea rdx, [rbp - 336]
	mov byte ptr [rbp - 336], -23
	mov dword ptr [rbp - 335], eax
.L3d42a:
	call mem_write
	test eax, eax
	je .L3d44c
.L3d433:
	lea rdi, [rbp - 184]
	call borrow_end
.L3d43f:
	mov r12d, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 56]
	jmp .L3cfc1
.L3d44c:
	mov r13d, dword ptr [rbp - 184]
	lea rsi, [rip + aScekernelavail]
	mov edi, r13d
	call kernel_function
	mov rdx, qword ptr [rbp - 168]
	mov rcx, qword ptr [rip + g_game]
	vpxor xmm0, xmm0, xmm0
	mov edi, r13d
	mov qword ptr [rbp - 80], rax
	vmovdqu ymmword ptr [rbp - 784], ymm0
	vmovdqu ymmword ptr [rbp - 768], ymm0
	add rdx, 72
	mov qword ptr [rbp - 784], rdx
	mov rsi, qword ptr [rcx + 376]
	vzeroupper
	call import_at
	mov rcx, qword ptr [rip + g_game]
	mov edi, r13d
	mov qword ptr [rbp - 144], rax
	mov rsi, qword ptr [rcx + 392]
	call import_at
	mov edi, r13d
	lea rsi, [rip + aMmap]
	mov r12, rax
	call kernel_function
	mov edi, r13d
	lea rsi, [rip + aError_0]
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 336], rax
	call kernel_function
	mov edi, r13d
	lea rsi, [rip + aScekernelmapna]
	mov rbx, rax
	mov qword ptr [rbp - 328], rax
	call kernel_function
	mov edi, r13d
	lea rsi, [rip + aMunmap]
	mov qword ptr [rbp - 320], rax
	mov dword ptr [rbp - 244], r13d
	call kernel_function
	cmp qword ptr [rbp - 128], 0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 312], rax
	mov qword ptr [rbp - 304], r12
	mov dword ptr [rbp - 296], 0
	mov qword ptr [rbp - 344], 0
	mov qword ptr [rbp - 288], 0
	mov qword ptr [rbp - 280], 0
	mov qword ptr [rbp - 800], 0
	vmovdqa xmmword ptr [rbp - 816], xmm0
	je .L3dd13
	test rbx, rbx
	je .L3dd13
	cmp qword ptr [rbp - 144], 0
	je .L3dd13
	mov r13, r12
	test r12, r12
	je .L3dd13
	cmp qword ptr [rbp - 80], 0
	je .L3d5f5
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rbp - 184]
	lea rdx, [rbp - 784]
	lea rcx, [rbp - 816]
	lea r8, [rbp - 344]
	call borrow_ask
	test eax, eax
	jne .L3d5f5
	cmp qword ptr [rbp - 344], 0
	jne .L3d5f5
	mov rsi, qword ptr [rbp - 816]
	lea rdi, [rip + aMemoryTheGameH]
	xor eax, eax
	shr rsi, 10
	call say
.L3d5f5:
	mov rsi, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 88]
	lea rdi, [rbp - 184]
	mov rdx, r13
	lea r8, [rbp - 288]
	lea r9, [rip + aTheInGamePartA]
	call ask_block
	cmp qword ptr [rbp - 72], 0
	mov qword ptr [rbp - 80], rax
	je .L3d660
	cmp qword ptr [rbp - 80], 0
	je .L3d660
	mov rsi, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 72]
	lea rdi, [rbp - 184]
	mov rdx, r13
	lea r8, [rbp - 280]
	lea r9, [rip + aTheLargeDlls]
	call ask_block
	mov qword ptr [rbp - 144], rax
	jmp .L3d67e
.L3d660:
	cmp qword ptr [rbp - 80], 0
	je .L3d699
	cmp qword ptr [rbp - 72], 0
	mov eax, 0
	mov qword ptr [rbp - 144], rax
	je .L3dc43
.L3d67e:
	cmp qword ptr [rbp - 144], 0
	jne .L3dc43
	cmp dword ptr [rbp - 180], 0
	jne .L3dc43
.L3d699:
	mov rax, qword ptr [rbp - 288]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 640], ymm0
	vmovdqu ymmword ptr [rbp - 624], ymm0
	mov qword ptr [rbp - 640], rax
	test rax, rax
	je .L3d71c
	mov rax, qword ptr [rip + g_game]
	mov edi, dword ptr [rbp - 184]
	mov rsi, qword ptr [rax + 384]
	vzeroupper
	call import_at
	test rax, rax
	je .L3d71c
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rbp - 184]
	mov rsi, rax
	lea rdx, [rbp - 640]
	lea rcx, [rbp - 224]
	lea r8, [rbp - 240]
	mov qword ptr [rbp - 208], 0
	vmovdqa xmmword ptr [rbp - 224], xmm0
	call borrow_ask
.L3d71c:
	mov rax, qword ptr [rbp - 280]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 640], ymm0
	vmovdqu ymmword ptr [rbp - 624], ymm0
	mov qword ptr [rbp - 640], rax
	test rax, rax
	je .L3d79f
	mov rax, qword ptr [rip + g_game]
	mov edi, dword ptr [rbp - 184]
	mov rsi, qword ptr [rax + 384]
	vzeroupper
	call import_at
	test rax, rax
	je .L3d79f
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rbp - 184]
	mov rsi, rax
	lea rdx, [rbp - 640]
	lea rcx, [rbp - 224]
	lea r8, [rbp - 240]
	mov qword ptr [rbp - 208], 0
	vmovdqa xmmword ptr [rbp - 224], xmm0
	call borrow_ask
.L3d79f:
	cmp dword ptr [rbp - 180], 0
	lea rdi, [rbp - 184]
	sete r12b
	vzeroupper
	call borrow_end
	mov ebx, 1
	mov r13d, dword ptr [rbp - 56]
	test r15b, r12b
	mov r12d, dword ptr [rbp - 44]
	mov r15d, 0
	jne .L3cfd6
	jmp .L3ccc7
.L3d7da:
	mov rdx, qword ptr [rbp - 1328]
	test rdx, rdx
	je .L3d87b
	mov rax, qword ptr [rip + g_game]
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rax + 368]
	call slot_holds
	test eax, eax
	je .L3d866
	mov rax, qword ptr [rip + g_game]
	mov edi, dword ptr [rbp - 44]
	lea rdx, [rbp - 640]
	mov ecx, 8
	mov rsi, qword ptr [rax + 368]
	call mem_write
	test eax, eax
	lea rax, [rip + aInPlace]
	lea rsi, [rip + aFailed]
	cmove rsi, rax
	jmp .L3d86d
.L3d83c:
	mov esi, dword ptr [rip + int_6e6638]
	lea rdi, [rip + aPicturesU]
	xor eax, eax
	call say
	mov eax, dword ptr [rip + int_6e6638]
	lea eax, [rax + 2*rax]
	lea r14d, [8*rax + 16]
	jmp .L3cc18
.L3d866:
	lea rsi, [rip + aLeftOutAnother]
.L3d86d:
	lea rdi, [rip + aPadFilterS]
	xor eax, eax
	call say
.L3d87b:
	mov esi, dword ptr [rbp - 44]
	test r13d, r13d
	lea rax, [rip + aYes_1]
	lea r8, [rip + aNo]
	lea rdi, [rip + aInGamePartInst_0]
	mov rdx, r14
	mov rcx, rbx
	cmove r8, rax
	xor eax, eax
	call say
.L3d8a7:
	xor eax, eax
	jmp .L3c1e1
.L3d8ae:
	mov r12d, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 56]
.L3d8b6:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
	mov ebx, dword ptr [rbp - 120]
	test ebx, ebx
	je .L3dbdd
	mov rdi, qword ptr [rbp - 64]
	movsxd rsi, ebx
	lea rcx, [rip + by_saved_size]
	mov edx, 296
	call qword ptr [rip + qsort_ptr]
	mov dword ptr [rip + g_left_out_1], 0
	test ebx, ebx
	jle .L3c679
	mov eax, ebx
	xor ecx, ecx
	mov qword ptr [rbp - 136], rax
	xor eax, eax
	mov qword ptr [rbp - 120], rax
	jmp .L3d991
.L3d90b:
	mov r13d, dword ptr [rbp - 56]
.L3d90f:
	xor edi, edi
.L3d911:
	mov r14, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 72]
	lea rbx, [r14 + rax + 288]
	call qword ptr [rip + free_ptr]
	movsxd rax, dword ptr [rip + g_left_out_1]
	mov rsi, qword ptr [rbp - 88]
	mov edx, 296
	imul rdi, rax, 296
	lea ecx, [rax + 1]
	mov dword ptr [rip + g_left_out_1], ecx
	add rdi, r14
	call qword ptr [rip + memcpy_ptr]
	lea r14, [rbp - 640]
	mov rdi, r14
	call mod_of_data
	mov rcx, qword ptr [rbx]
	mov rdi, rax
	lea rsi, [rip + aErrorSLldBytes]
	mov rdx, r14
	xor eax, eax
	call say_for
.L3d976:
	mov rcx, qword ptr [rbp - 232]
	mov r12d, dword ptr [rbp - 44]
	inc rcx
	cmp rcx, qword ptr [rbp - 136]
	je .L3c67f
.L3d991:
	imul r14, rcx, 296
	mov rbx, qword ptr [rbp - 64]
	mov qword ptr [rbp - 232], rcx
	mov esi, 512
	lea rdi, [rbp - 1328]
	lea rdx, [rip + aDataLeonidaMod_4]
	xor eax, eax
	mov qword ptr [rbp - 336], 0
	lea rcx, [rbx + r14]
	mov qword ptr [rbp - 88], rcx
	call qword ptr [rip + snprintf_ptr]
	movzx r13d, byte ptr [rbx + r14]
	lea r12, [rbp - 640]
	mov qword ptr [rbp - 72], r14
	test r13b, r13b
	je .L3da76
	mov r14, qword ptr [rbp - 88]
	jmp .L3da06
.L3d9f0:
	mov al, 43
.L3d9f2:
	mov byte ptr [r12], al
	inc r12
	movzx r13d, byte ptr [r14 + rbx]
	add r14, rbx
	test r13b, r13b
	je .L3da76
.L3da06:
	mov r15, qword ptr [rip + strncmp_ptr]
	mov edx, 3
	mov rdi, r14
	lea rsi, [rip + a2b]
	mov ebx, 3
	call r15
	test eax, eax
	je .L3d9f0
	mov edx, 3
	mov rdi, r14
	lea rsi, [rip + a25]
	call r15
	test eax, eax
	je .L3da6b
	mov edx, 3
	mov rdi, r14
	lea rsi, [rip + a2e]
	call r15
	test eax, eax
	je .L3da6f
	cmp r13b, 43
	movzx eax, r13b
	mov ecx, 47
	mov ebx, 1
	cmove eax, ecx
	jmp .L3d9f2
.L3da6b:
	mov al, 37
	jmp .L3d9f2
.L3da6f:
	mov al, 46
	jmp .L3d9f2
.L3da76:
	lea rdi, [rbp - 640]
	mov byte ptr [r12], 0
	call qword ptr [rip + strlen_ptr]
	mov r14, rax
	mov rax, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 72]
	lea r12, [r14 + rax + 16]
	mov rax, qword ptr [rdx + rcx + 288]
	add rax, r12
	cmp rax, 4194304
	ja .L3d90b
	lea rdi, [rbp - 1328]
	lea rsi, [rbp - 336]
	call slurp
	mov r13d, dword ptr [rbp - 56]
	test rax, rax
	je .L3d90f
	mov rdi, rax
	mov rax, qword ptr [rbp - 336]
	add r12, rax
	cmp r12, 4194305
	jae .L3d911
	mov rbx, qword ptr [rip + strlen_ptr]
	lea r15, [rbp - 640]
	mov qword ptr [rbp - 72], rdi
	add r14, 16
	mov rdi, r15
	mov r15, rax
	call rbx
	mov rbx, rax
	lea rdi, [rbp - 1328]
	lea rsi, [rbp - 784]
	or ebx, 2147483648
	call qword ptr [rip + stat_ptr]
	imul rcx, qword ptr [rbp - 744], 10000000
	movabs rdx, 116444736000000000
	mov rsi, qword ptr [rbp - 264]
	add rcx, rdx
	mov rdx, qword ptr [rbp - 120]
	test eax, eax
	mov eax, 0
	cmovne rcx, rax
	mov dword ptr [rsi + rdx], ebx
	lea rbx, [rbp - 640]
	mov dword ptr [rsi + rdx + 4], r15d
	mov qword ptr [rsi + rdx + 8], rcx
	lea rcx, [rsi + rdx + 16]
	mov rdi, rbx
	add r14, rsi
	add r14, rdx
	mov qword ptr [rbp - 88], rcx
	call qword ptr [rip + strlen_ptr]
	mov rsi, rbx
	mov rdi, qword ptr [rbp - 88]
	mov rbx, qword ptr [rip + memcpy_ptr]
	mov rdx, rax
	call rbx
	mov rdi, r14
	mov r14, qword ptr [rbp - 72]
	mov rdx, r15
	mov rsi, r14
	call rbx
	lea rdi, [rbp - 640]
	call mod_of_data
	mov rdi, rax
	lea rsi, [rip + aSavedFileSZuBy]
	lea rdx, [rbp - 640]
	mov rcx, r15
	xor eax, eax
	call say_for
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	mov qword ptr [rbp - 120], r12
	jmp .L3d976
.L3dbdd:
	mov dword ptr [rip + g_left_out_1], 0
	jmp .L3c679
.L3dbec:
	call disk_clear
.L3dbf1:
	xor r14d, r14d
	jmp .L3ca11
.L3dbf9:
	mov r13d, dword ptr [rbp - 776]
	lea rax, [r12 + 40]
	xor ebx, ebx
	mov qword ptr [rbp - 136], rax
	shl r13, 3
.L3dc12:
	mov rdx, r13
	sub rdx, rbx
	jbe .L3dd35
	mov rax, qword ptr [rbp - 136]
	lea rsi, [r14 + rbx]
	mov edi, r15d
	lea rcx, [rbx + rax]
	call qword ptr [rip + pread_ptr]
	add rbx, rax
	test rax, rax
	jg .L3dc12
	jmp .L3ca11
.L3dc43:
	mov edi, dword ptr [rbp - 244]
	lea rsi, [rbp - 640]
	mov qword ptr [rbp - 640], 0
	call mem_map
	test rax, rax
	je .L3dd8e
	movabs rsi, 4299145216
	add rsi, qword ptr [rip + g_shift]
	cmp byte ptr [rip + g_only_data], 0
	mov rdi, qword ptr [rip + g_game]
	mov ecx, 2147483648
	mov rdx, qword ptr [rbp - 640]
	cmovne rcx, rsi
	mov esi, 2113535
	add rsi, qword ptr [rdi + 280]
	and rsi, -16384
	test rdx, rdx
	je .L3dced
	mov rdi, rax
	add rdi, 8
	jmp .L3dcd3
.L3dcb9:
	add r8, 16383
	and r8, -16384
	mov rsi, r8
.L3dcca:
	add rdi, 24
	dec rdx
	je .L3dced
.L3dcd3:
	mov r8, qword ptr [rdi]
	cmp r8, rsi
	jbe .L3dcca
	mov r9, qword ptr [rdi - 8]
	sub r9, rsi
	jb .L3dcb9
	cmp r9, 16383
	jbe .L3dcb9
.L3dced:
	mov rdx, rcx
	xor edi, edi
	mov r8, rsi
	sub rdx, rsi
	cmp rdx, 16384
	cmovb r8, rdi
	cmp rcx, rsi
	cmovbe r8, rdi
	mov qword ptr [rbp - 96], r8
	jmp .L3dd94
.L3dd13:
	lea rdi, [rip + aMemoryASystemF]
	xor eax, eax
	call say
.L3dd21:
	lea rdi, [rbp - 184]
	vzeroupper
	call borrow_end
	jmp .L3e0ca
.L3dd35:
	mov rax, qword ptr [rip + g_disk]
	mov rcx, qword ptr [rbp - 136]
	mov r13d, dword ptr [rbp - 772]
	lea rax, [rax + r12 + 16]
	xor r12d, r12d
	mov qword ptr [rbp - 104], rax
	mov eax, dword ptr [rbp - 776]
	lea rbx, [rcx + 8*rax]
.L3dd60:
	mov rdx, r13
	sub rdx, r12
	jbe .L3df24
	mov rax, qword ptr [rbp - 104]
	lea rcx, [rbx + r12]
	mov edi, r15d
	lea rsi, [rax + r12]
	call qword ptr [rip + pread_ptr]
	add r12, rax
	test rax, rax
	jg .L3dd60
	jmp .L3ca11
.L3dd8e:
	xor ecx, ecx
	mov qword ptr [rbp - 96], rcx
.L3dd94:
	mov rdi, rax
	call qword ptr [rip + free_ptr]
	mov rdx, qword ptr [rbp - 96]
	lea rdi, [rbp - 184]
	lea rsi, [rbp - 336]
	mov ecx, 16384
	call map_new
	cmp qword ptr [rbp - 104], 0
	je .L3df02
	test eax, eax
	jne .L3df02
	mov rax, qword ptr [rbp - 104]
	mov edi, dword ptr [rbp - 244]
	lea rsi, [rbp - 640]
	mov ebx, dword ptr [rax + 16]
	mov qword ptr [rbp - 640], 0
	call mem_map
	test rax, rax
	je .L3dff6
	movabs rsi, 4299145216
	add rsi, qword ptr [rip + g_shift]
	cmp byte ptr [rip + g_only_data], 0
	mov rdi, qword ptr [rip + g_game]
	mov ecx, 2147483648
	mov rdx, qword ptr [rbp - 640]
	cmovne rcx, rsi
	mov esi, 2113535
	add rsi, qword ptr [rdi + 280]
	and rsi, -16384
	test rdx, rdx
	je .L3de79
	mov rdi, rax
	add rdi, 8
	jmp .L3de63
.L3de49:
	add r8, 16383
	and r8, -16384
	mov rsi, r8
.L3de5a:
	add rdi, 24
	dec rdx
	je .L3de79
.L3de63:
	mov r8, qword ptr [rdi]
	cmp r8, rsi
	jbe .L3de5a
	mov r9, qword ptr [rdi - 8]
	sub r9, rsi
	jb .L3de49
	cmp r9, rbx
	jb .L3de49
.L3de79:
	mov rdx, rcx
	xor edi, edi
	mov r8, rsi
	sub rdx, rsi
	cmp rdx, rbx
	cmovb r8, rdi
	cmp rcx, rsi
	cmovbe r8, rdi
	mov rdi, rax
	mov qword ptr [rbp - 128], r8
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rbp - 104]
	cmp dword ptr [rax + 20], 0
	je .L3e018
	cmp qword ptr [rbp - 128], 0
	je .L3e0f8
	xor r14d, r14d
	lea r12, [rbp - 184]
	lea rbx, [rbp - 336]
.L3dec9:
	mov rax, qword ptr [rbp - 104]
	mov rdi, r12
	mov rsi, rbx
	mov edx, dword ptr [rax + 8*r14 + 24]
	add rdx, qword ptr [rbp - 128]
	mov ecx, dword ptr [rax + 8*r14 + 28]
	call map_new
	test eax, eax
	jne .L3e101
	mov rax, qword ptr [rbp - 104]
	inc r14
	mov eax, dword ptr [rax + 20]
	cmp r14, rax
	jb .L3dec9
	jmp .L3e018
.L3df02:
	test eax, eax
	je .L3e012
	lea rdi, [rip + aMemoryNoRoomFo]
	lea rsi, [rip + aTheHooks]
	xor eax, eax
	call say
	jmp .L3e21f
.L3df24:
	cmp dword ptr [rbp - 776], 0
	je .L3df79
	mov rax, qword ptr [rip + data_671c28]
	mov rcx, qword ptr [rbp - 760]
	mov rdx, qword ptr [rip + g_disk]
	xor esi, esi
	xor edi, edi
.L3df46:
	mov r9, qword ptr [r14 + 8*rdi]
	mov r8, rcx
	sub r8, r9
	mov qword ptr [rax + rsi + 8], r9
	jb .L3e0d7
	cmp qword ptr [rdx + rsi + 16], r8
	ja .L3e0d7
	mov r8d, dword ptr [rbp - 776]
	inc rdi
	add rsi, 40
	cmp rdi, r8
	jb .L3df46
.L3df79:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	vmovups ymm0, ymmword ptr [rbp - 640]
	vmovups ymm1, ymmword ptr [rbp - 608]
	vmovups ymm2, ymmword ptr [rbp - 576]
	vmovups ymm3, ymmword ptr [rbp - 552]
	mov dword ptr [rip + data_671c30], r15d
	lea rdi, [rip + aFilesPakUFiles]
	xor eax, eax
	vmovups ymmword ptr [rip + block_671c80], ymm2
	vmovups ymmword ptr [rip + data_671c40], ymm0
	vmovups ymmword ptr [rip + data_671c60], ymm1
	vmovups ymmword ptr [rip + data_671c98], ymm3
	mov edx, dword ptr [rip + data_671c20]
	mov esi, dword ptr [rip + data_671c24]
	shr edx, 10
	vzeroupper
	call say
	mov r13d, dword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 64]
	jmp .L3ca80
.L3dff6:
	mov rcx, qword ptr [rbp - 104]
	xor eax, eax
	mov r14d, 0
	mov qword ptr [rbp - 128], rax
	cmp dword ptr [rcx + 20], 0
	jne .L3e101
	jmp .L3e018
.L3e012:
	xor eax, eax
	mov qword ptr [rbp - 128], rax
.L3e018:
	cmp dword ptr [rbp - 296], 0
	lea rax, [rip + aTheGameSOwnBud]
	lea rsi, [rip + aTheSystemSPool]
	lea rdi, [rip + aMemoryHooksAnd]
	cmove rsi, rax
	xor eax, eax
	call say
	lea rdi, [rbp - 184]
	call borrow_end
	lea rax, [rip + aWhileTheGameLo]
	lea rsi, [rip + aAtTheGameSFirs]
	test r15b, 1
	lea rdi, [rip + aMemoryAskedFor]
	cmovne rsi, rax
	xor eax, eax
	call say
	lea rdi, [rip + aStepMakingTheM]
	xor eax, eax
	call say
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 96]
	call physical_page
	test rax, rax
	je .L3e0bc
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 96]
	mov edx, 16384
	call mem_make_executable
	test eax, eax
	jne .L3e0bc
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 96]
	mov edx, 16384
	call page_set_execute
	test eax, eax
	je .L3e332
.L3e0bc:
	lea rdi, [rip + aMemoryAPieceDi]
	xor eax, eax
	call say
.L3e0ca:
	mov r12d, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 56]
	jmp .L3ccc7
.L3e0d7:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	mov r13d, dword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 64]
	lea rax, [rip + aItsIndexIsBrok]
	mov qword ptr [rbp - 72], rax
	jmp .L3ca22
.L3e0f8:
	xor eax, eax
	xor r14d, r14d
	mov qword ptr [rbp - 128], rax
.L3e101:
	lea rdi, [rip + aMemoryNoRoomFo]
	lea rsi, [rip + aThePcImage]
	xor eax, eax
	call say
	mov rax, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 312]
	vpxor xmm0, xmm0, xmm0
	lea rcx, [rbp - 514]
	mov qword ptr [rbp - 640], rax
	mov qword ptr [rbp - 632], 16384
	vmovdqu ymmword ptr [rcx - 110], ymm0
	test rbx, rbx
	je .L3e21f
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rbp - 184]
	lea rdx, [rbp - 640]
	lea rcx, [rbp - 224]
	lea r8, [rbp - 240]
	mov rsi, rbx
	mov qword ptr [rbp - 208], 0
	vmovdqa xmmword ptr [rbp - 224], xmm0
	vzeroupper
	call borrow_ask
	test r14, r14
	je .L3e21f
	test eax, eax
	jne .L3e21f
	lea r13, [rbp - 184]
	lea r12, [rbp - 224]
	lea r15, [rbp - 240]
.L3e1b0:
	mov rcx, qword ptr [rbp - 104]
	vpxor xmm0, xmm0, xmm0
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rbp - 640]
	mov r8, r15
	mov eax, dword ptr [rcx + 8*r14 + 16]
	add rax, qword ptr [rbp - 128]
	mov ecx, dword ptr [rcx + 8*r14 + 20]
	mov qword ptr [rbp - 208], 0
	mov qword ptr [rbp - 640], rax
	lea rax, [rbp - 514]
	mov qword ptr [rbp - 632], rcx
	mov rcx, r12
	vmovdqu ymmword ptr [rax - 110], ymm0
	vpxor xmm0, xmm0, xmm0
	vmovdqa xmmword ptr [rbp - 224], xmm0
	vzeroupper
	call borrow_ask
	cmp r14, 1
	je .L3e21f
	dec r14
	test eax, eax
	je .L3e1b0
.L3e21f:
	mov rax, qword ptr [rbp - 288]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 640], ymm0
	vmovdqu ymmword ptr [rbp - 624], ymm0
	mov qword ptr [rbp - 640], rax
	test rax, rax
	je .L3e2a2
	mov rax, qword ptr [rip + g_game]
	mov edi, dword ptr [rbp - 184]
	mov rsi, qword ptr [rax + 384]
	vzeroupper
	call import_at
	test rax, rax
	je .L3e2a2
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rbp - 184]
	lea rdx, [rbp - 640]
	lea rcx, [rbp - 224]
	lea r8, [rbp - 240]
	mov rsi, rax
	mov qword ptr [rbp - 208], 0
	vmovdqa xmmword ptr [rbp - 224], xmm0
	call borrow_ask
.L3e2a2:
	mov rax, qword ptr [rbp - 280]
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 640], ymm0
	vmovdqu ymmword ptr [rbp - 624], ymm0
	mov qword ptr [rbp - 640], rax
	test rax, rax
	je .L3dd21
	mov rax, qword ptr [rip + g_game]
	mov edi, dword ptr [rbp - 184]
	mov rsi, qword ptr [rax + 384]
	vzeroupper
	call import_at
	test rax, rax
	je .L3dd21
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rbp - 184]
	lea rdx, [rbp - 640]
	lea rcx, [rbp - 224]
	lea r8, [rbp - 240]
	mov rsi, rax
	mov qword ptr [rbp - 208], 0
	vmovdqa xmmword ptr [rbp - 224], xmm0
	call borrow_ask
	jmp .L3dd21
.L3e332:
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 80]
	call physical_page
	test rax, rax
	je .L3e0bc
	mov rax, qword ptr [rbp - 88]
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 80]
	lea ebx, [rax + 16383]
	and ebx, 134201344
	mov rdx, rbx
	call mem_make_executable
	test eax, eax
	jne .L3e0bc
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 80]
	mov rdx, rbx
	call page_set_execute
	cmp qword ptr [rbp - 104], 0
	je .L3e401
	test eax, eax
	jne .L3e401
	movabs r15, 8589918208
	xor r12d, r12d
.L3e395:
	mov rax, qword ptr [rbp - 104]
	mov eax, dword ptr [rax + 20]
	cmp r12, rax
	jae .L3e409
	mov rax, qword ptr [rbp - 104]
	mov edi, dword ptr [rbp - 44]
	mov ebx, dword ptr [rax + 8*r12 + 24]
	add rbx, qword ptr [rbp - 128]
	mov r14d, dword ptr [rax + 8*r12 + 28]
	mov rsi, rbx
	call physical_page
	test rax, rax
	je .L3e0bc
	mov edi, dword ptr [rbp - 44]
	add r14, 16383
	mov rsi, rbx
	and r14, r15
	mov rdx, r14
	call mem_make_executable
	test eax, eax
	jne .L3e0bc
	mov edi, dword ptr [rbp - 44]
	mov rsi, rbx
	mov rdx, r14
	call page_set_execute
	inc r12
	test eax, eax
	je .L3e395
	jmp .L3e0bc
.L3e401:
	test eax, eax
	jne .L3e0bc
.L3e409:
	mov rsi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 96]
	mov r8, qword ptr [rbp - 128]
	lea rdi, [rip + aMemoryCodeLluK]
	xor eax, eax
	shr rsi, 10
	call say
	cmp qword ptr [rbp - 144], 0
	je .L3e452
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 144]
	lea rdi, [rip + aMemoryLargeDll]
	xor eax, eax
	shr rsi, 10
	call say
.L3e452:
	lea rdi, [rip + aMemoryReady]
	call tell_time
	cmp dword ptr [rbp - 56], 12
	jne .L3e469
	xor r15d, r15d
	jmp .L3e497
.L3e469:
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 144]
	call disk_place
	test eax, eax
	je .L3e4a4
	cmp qword ptr [rbp - 968], 0
	je .L3e4a4
	lea rdi, [rip + aWithoutThatDll]
	xor eax, eax
	xor r15d, r15d
	call say
.L3e497:
	mov r12d, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 56]
	jmp .L3ccd8
.L3e4a4:
	lea rdi, [rip + aLargeDllsInPla]
	call tell_time
	cmp qword ptr [rbp - 104], 0
	je .L3e4c3
	mov rax, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 128]
	mov qword ptr [rax + 8], rcx
.L3e4c3:
	movzx ecx, byte ptr [rip + g_only_data]
	mov rax, qword ptr [rbp - 96]
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 88], rcx
	cmp rcx, 1
	jne .L3e4ee
	mov rax, qword ptr [rip + g_game]
	mov rax, qword ptr [rax + 256]
	mov qword ptr [rbp - 72], rax
.L3e4ee:
	mov rax, qword ptr [rbp - 96]
	xor ebx, ebx
	cmp dword ptr [rbp - 56], 0
	mov rsi, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 232]
	lea rdi, [rip + aMemoryAt0xLlxF]
	lea rax, [rax + 32]
	mov qword ptr [rbp - 104], rax
	sete bl
	xor eax, eax
	call say
	mov r15d, dword ptr [rbp - 136]
	mov r12d, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 192]
	lea rsi, [rip + aSysarch]
	mov eax, r15d
	mov edi, r12d
	mov qword ptr [rbp - 1120], rax
	mov qword ptr [r14 + 208], rax
	call kernel_function
	lea rsi, [rip + aSigaction]
	mov edi, r12d
	mov qword ptr [rbp - 1104], rax
	mov qword ptr [r14 + 224], rax
	call kernel_function
	lea rsi, [rip + aSigaltstack]
	mov edi, r12d
	mov qword ptr [rbp - 1096], rax
	mov qword ptr [r14 + 232], rax
	call kernel_function
	lea rsi, [rip + aScekernelmprot]
	mov edi, r12d
	mov qword ptr [rbp - 840], rax
	mov qword ptr [r14 + 488], rax
	call kernel_function
	mov qword ptr [rbp - 832], rax
	mov qword ptr [r14 + 496], rax
	mov eax, 4194304
	add rax, qword ptr [rip + g_shift]
	mov rdx, qword ptr [rip + g_game]
	lea rsi, [rip + aMmap]
	mov edi, r12d
	mov qword ptr [rbp - 880], rax
	mov rax, qword ptr [rdx + 296]
	mov qword ptr [rbp - 872], rax
	mov rax, qword ptr [rbp - 880]
	mov rcx, qword ptr [rbp - 872]
	mov qword ptr [r14 + 448], rax
	mov qword ptr [r14 + 456], rcx
	call kernel_function
	mov rcx, qword ptr [rbp - 120]
	mov qword ptr [rbp - 904], rax
	mov qword ptr [r14 + 424], rax
	mov eax, dword ptr [rip + data_671c20]
	mov rdi, qword ptr [rbp - 272]
	mov rdx, qword ptr [rbp - 264]
	xor esi, esi
	mov dword ptr [rip + g_tmp_told], 0
	mov r12d, ecx
	mov qword ptr [rbp - 336], rdi
	mov qword ptr [rbp - 328], rdx
	mov dword ptr [rbp - 320], ecx
	mov dword ptr [rbp - 316], r15d
	mov r15, qword ptr [rip + memset_ptr]
	lea rdi, [rip + data_6c4a80]
	mov edx, 1024
	mov qword ptr [r14 + 336], rax
	mov qword ptr [rbp - 1152], r12
	mov qword ptr [rbp - 992], rax
	vpshufd xmm0, xmmword ptr [rbp - 1048], 232
	vmovq qword ptr [rbp - 312], xmm0
	call r15
	lea rdi, [rip + data_6bea80]
	mov edx, 24576
	xor esi, esi
	call r15
	lea rdi, [rip + data_6c4e90]
	mov edx, 2048
	xor esi, esi
	call r15
	mov rax, qword ptr [rbp - 256]
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rbp - 1224], rbx
	mov qword ptr [r14 + 176], r12
	cmp byte ptr [rip + g_only_data], 1
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rip + g_log_seen], 0
	mov qword ptr [rip + long_6d59e8], 0
	vmovdqu xmmword ptr [rip + g_list], xmm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 608], ymm0
	vmovdqu ymmword ptr [rbp - 640], ymm0
	mov qword ptr [r14 + 24], rax
	mov qword ptr [r14 + 104], rbx
	mov qword ptr [r14 + 392], rcx
	mov rax, qword ptr [rbp - 1312]
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [r14 + rax], rcx
	mov rcx, qword ptr [rbp - 104]
	mov rax, qword ptr [rbp - 1232]
	mov qword ptr [r14 + rax], rcx
	jne .L3e7b4
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 96]
	vzeroupper
	call gate_build
	test eax, eax
	jne .L3e7a8
	mov rax, qword ptr [rip + g_game]
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 96]
	mov rcx, qword ptr [rax + 256]
	xor eax, eax
	cmp dword ptr [rbp - 56], 10
	sete al
	xor edx, edx
	shl eax, 5
	mov r8, qword ptr [rbp + rax - 1320]
	add r8, qword ptr [rbp - 80]
	call gate_add
	test eax, eax
	jne .L3e7a8
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 96]
	lea rdx, [rbp - 640]
	mov ecx, 64
	call mem_read
	test eax, eax
	je .L3e8ed
.L3e7a8:
	lea rdi, [rip + aCouldNotPrepar]
	jmp .L3e91a
.L3e7b4:
	xor edx, edx
	cmp dword ptr [rbp - 56], 10
	mov rax, qword ptr [rip + g_game]
	vpbroadcastb ymm0, byte ptr [rip + byte_dc301]
	mov rdi, rcx
	mov rcx, qword ptr [rax + 256]
	sete dl
	shl edx, 5
	mov rdx, qword ptr [rbp + rdx - 1320]
	add rdx, qword ptr [rbp - 80]
	vmovdqu ymmword ptr [rbp - 640], ymm0
	mov word ptr [rbp - 620], 0
	mov dword ptr [rbp - 624], 9727
	mov qword ptr [rbp - 618], rdx
	mov rdx, rcx
	sub rdx, qword ptr [rbp - 96]
	mov dword ptr [rbp - 640], 3850979413
	mov word ptr [rbp - 636], 22337
	lea rsi, [rdx + 2147483643]
	shr rsi, 32
	jne .L3e913
	mov rsi, qword ptr [rbp - 96]
	add edx, -5
	mov byte ptr [rbp - 634], -23
	mov dword ptr [rbp - 633], edx
	sub rsi, rcx
	movabs rcx, -4294967296
	add rsi, -2147483637
	cmp rsi, rcx
	jb .L3e913
	mov rdx, qword ptr [rbp - 1240]
	add rdx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rax + 264]
	vmovdqu ymmword ptr [rbp - 608], ymm0
	mov word ptr [rbp - 588], 0
	mov dword ptr [rbp - 592], 9727
	mov qword ptr [rbp - 586], rdx
	mov edx, dword ptr [rax + 272]
	mov dword ptr [rbp - 608], edx
	movzx eax, word ptr [rax + 276]
	mov word ptr [rbp - 604], ax
	mov rax, rcx
	sub rax, rdi
	lea rdx, [rax + 2147483643]
	shr rdx, 32
	jne .L3e913
	mov rdx, qword ptr [rbp - 96]
	add eax, -5
	mov byte ptr [rbp - 602], -23
	mov dword ptr [rbp - 601], eax
	sub rdx, -2147483648
	sub rdx, rcx
	add rdx, 43
	shr rdx, 32
	jne .L3e913
.L3e8ed:
	mov ecx, dword ptr [rbp - 64]
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 192]
	vzeroupper
	call mem_write
	test eax, eax
	je .L3e940
	lea rdi, [rip + aCouldNotWriteT]
	jmp .L3e91a
.L3e913:
	lea rdi, [rip + aHooksOutOfReac]
.L3e91a:
	xor eax, eax
	mov qword ptr [rbp - 80], rax
	xor eax, eax
	vzeroupper
	call say
	mov ebx, 4294967294
.L3e92f:
	mov r12d, dword ptr [rbp - 44]
	mov r13d, dword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	jmp .L3ccdd
.L3e940:
	cmp byte ptr [rip + g_only_data], 0
	jne .L3e96e
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 96]
	lea rdx, [rbp - 640]
	mov ecx, 64
	call mem_write
	test eax, eax
	je .L3e96e
	lea rdi, [rip + aCouldNotWriteT_0]
	jmp .L3e91a
.L3e96e:
	mov rdi, qword ptr [rbp - 64]
	call qword ptr [rip + malloc_ptr]
	mov rbx, rax
	test rax, rax
	je .L3e9c7
	mov r15, qword ptr [rbp - 64]
	xor r14d, r14d
.L3e987:
	mov rax, qword ptr [rbp - 80]
	mov edi, dword ptr [rbp - 44]
	cmp r15, 4096
	mov ecx, 4096
	lea rdx, [rbx + r14]
	cmovb rcx, r15
	lea rsi, [rax + r14]
	call mem_read
	test eax, eax
	jne .L3e9c3
	add r14, 4096
	add r15, -4096
	cmp r14, qword ptr [rbp - 64]
	jb .L3e987
.L3e9c3:
	test eax, eax
	je .L3e9e8
.L3e9c7:
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	lea rdi, [rip + aInGamePartWrit]
	call tell_time
.L3e9dc:
	lea rdi, [rip + aTheInGamePartW]
	jmp .L3e91a
.L3e9e8:
	mov rsi, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 64]
	mov rdi, rbx
	call qword ptr [rip + memcmp_ptr]
	mov rdi, rbx
	mov r14d, eax
	call qword ptr [rip + free_ptr]
	lea rdi, [rip + aInGamePartWrit]
	call tell_time
	test r14d, r14d
	jne .L3e9dc
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 96]
	lea rdx, [rbp - 784]
	mov ecx, 64
	call mem_read
	test eax, eax
	jne .L3ea60
	vmovdqu ymm0, ymmword ptr [rbp - 784]
	vmovdqu ymm1, ymmword ptr [rbp - 752]
	vpxor ymm1, ymm1, ymmword ptr [rbp - 608]
	vpxor ymm0, ymm0, ymmword ptr [rbp - 640]
	vpor ymm0, ymm0, ymm1
	vptest ymm0, ymm0
	je .L3ea6c
.L3ea60:
	lea rdi, [rip + aTheHookPageWas]
	jmp .L3e91a
.L3ea6c:
	vzeroupper
	call kernel_rest
	mov edi, 1000000
	call qword ptr [rip + usleep_ptr]
	mov rax, qword ptr [rbp - 96]
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 80]
	lea rdx, [rbp - 336]
	lea rcx, [rbp - 1328]
	mov qword ptr [rip + g_near], rax
	call start_host
	mov ebx, 4294967294
	test eax, eax
	jne .L3eb18
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 96]
	lea rdx, [rbp - 784]
	mov ecx, 64
	call mem_read
	test eax, eax
	jne .L3eaf4
	vmovdqu ymm0, ymmword ptr [rbp - 784]
	vmovdqu ymm1, ymmword ptr [rbp - 752]
	vpxor ymm1, ymm1, ymmword ptr [rbp - 608]
	vpxor ymm0, ymm0, ymmword ptr [rbp - 640]
	vpor ymm0, ymm0, ymm1
	vptest ymm0, ymm0
	je .L3eb23
.L3eaf4:
	lea rdi, [rip + aTheHookPageCha]
	xor eax, eax
	vzeroupper
	call say
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 80]
	lea rdx, [rbp - 1328]
	call unpatch_frame
.L3eb18:
	xor eax, eax
	mov qword ptr [rbp - 80], rax
	jmp .L3e92f
.L3eb23:
	cmp dword ptr [rbp - 56], 0
	je .L3eb3f
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 80]
	lea rdx, [rbp - 1328]
	vzeroupper
	call unpatch_frame
.L3eb3f:
	mov rax, qword ptr [rbp - 80]
	mov edi, dword ptr [rbp - 44]
	lea rdx, [rip + g_fetches]
	mov ecx, 8
	lea rsi, [rax + 216]
	vzeroupper
	call mem_read
	test eax, eax
	je .L3eb70
	mov qword ptr [rip + g_fetches], 0
.L3eb70:
	mov rsi, qword ptr [rbp - 80]
	mov edi, dword ptr [rbp - 44]
	lea rdx, [rip + g_watches]
	mov ecx, 8
	add rsi, 248
	call mem_read
	xor ebx, ebx
	test eax, eax
	je .L3e92f
	mov qword ptr [rip + g_watches], 0
	jmp .L3e92f
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size install, . - install
.endif

.ifndef FROM_C_rest_and_die
	.section .text.rest_and_die,"ax",@progbits
	.globl rest_and_die
	.type rest_and_die,@function
rest_and_die:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call kernel_rest
	mov edi, ebx
	xor esi, esi
	call qword ptr [rip + signal_ptr]
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp qword ptr [rip + raise_ptr]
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
	.size rest_and_die, . - rest_and_die
.endif

.ifndef FROM_C_run_lives
	.section .text.run_lives,"ax",@progbits
	.globl run_lives
	.type run_lives,@function
run_lives:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp dword ptr [rip + int_6702a8], 0
	jne .L43748
	sub rdi, qword ptr [rip + long_670278]
	cmp rdi, 60000
	jb .L43748
	lea rdi, [rip + aNobody]
	mov dword ptr [rip + int_6702a8], 1
	call suspected
	mov rdi, qword ptr [rip + g_suspects]
	call qword ptr [rip + free_ptr]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aDataLeonidaMod_3]
	mov qword ptr [rip + long_6b2ef8], 0
	vmovups xmmword ptr [rip + g_suspects], xmm0
	call qword ptr [rip + unlink_ptr]
	cmp qword ptr [rip + long_670270], 0
	je .L43757
.L43748:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L43757:
	lea rdi, [rip + aNobody]
	call suspected
	mov r15d, dword ptr [rip + int_6a0748]
	test r15d, r15d
	.byte 0x0f,0x8e,0x7e,0x00,0x00,0x00
	mov ebx, eax
	lea r14, [rip + s1]
	lea r12, [rip + mods_wait_kWhy]
	xor r13d, r13d
	jmp .L437c2
.L43788:
	lea rdi, [r14 - 352]
	xor esi, esi
	lea rdx, [rip + aS_1]
	mov rcx, r12
	xor eax, eax
	call mod_set
	mov r15d, dword ptr [rip + int_6a0748]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L437b0:
	inc r13
	movsxd rax, r15d
	add r14, 664
	cmp r13, rax
	jge .L437f1
.L437c2:
	cmp dword ptr [r14 + 296], 0
	jne .L437b0
	cmp dword ptr [r14 + 304], 0
	je .L437b0
	cmp ebx, 2
	jge .L43788
	mov rdi, r14
	mov rsi, r12
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .L437b0
	mov byte ptr [r14], 0
	jmp .L437b0
.L437f1:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp state_write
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
	.size run_lives, . - run_lives
.endif

.ifndef FROM_C_mem_read
	.section .text.mem_read,"ax",@progbits
	.globl mem_read
	.type mem_read,@function
mem_read:
	test rcx, rcx
	je .L43874
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12d, edi
	nop
.L43830:
	cmp rbx, 65536
	mov r13d, 65536
	mov rdi, r14
	cmovb r13, rbx
	xor esi, esi
	mov rdx, r13
	call qword ptr [rip + memset_ptr]
	mov edi, r12d
	mov rsi, r15
	mov rdx, r14
	mov rcx, r13
	.byte 0x67,0xe8,0xdf,0xd3,0x05,0x00
	test eax, eax
	jne .L43877
	add r14, r13
	add r15, r13
	sub rbx, r13
	jne .L43830
	xor eax, eax
	jmp .L438bd
.L43874:
	xor eax, eax
	ret
.L43877:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	mov ebx, eax
	mov eax, 4294967295
	je .L438bd
	mov edi, ebx
	.byte 0x67,0xe8,0xfb,0x93,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L438b8
	mov edi, ebx
	.byte 0x67,0xe8,0xd7,0x94,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0xa8,0x95,0x05,0x00
.L438b8:
	mov eax, 4294967295
.L438bd:
	add rsp, 8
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
	.size mem_read, . - mem_read
.endif

.ifndef FROM_C_mem_write
	.section .text.mem_write,"ax",@progbits
	.globl mem_write
	.type mem_write,@function
mem_write:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov qword ptr [rbp - 48], rdx
	test rcx, rcx
	je .L43a47
	lea rax, [rip + data_664578]
	mov r15, rcx
	mov r13, rsi
	mov ebx, edi
	mov rax, qword ptr [rax]
	mov qword ptr [rbp - 96], rax
.L43904:
	mov rsi, r13
	mov r14d, r13d
	mov edi, ebx
	and rsi, -16384
	and r14d, 16383
	call physical_page
	mov r12d, 16384
	sub r12, r14
	cmp r15, r12
	cmovb r12, r15
	test rax, rax
	je .L43a17
	mov qword ptr [rbp - 80], r13
	mov qword ptr [rbp - 88], r15
	mov qword ptr [rbp - 72], rax
	add r14, rax
	mov r13, r12
	xor r15d, r15d
	nop dword ptr [rax]
.L43950:
	mov edi, ebx
	call page_tables
	test rax, rax
	je .L43a1f
	mov rax, qword ptr [rip + g_record]
	test rax, rax
	je .L43a1f
	mov rcx, qword ptr [rbp - 96]
	mov edx, 16
	lea rsi, [rbp - 64]
	lea rdi, [rax + rcx - 12]
	.byte 0x67,0xe8,0x98,0x83,0x05,0x00
	test eax, eax
	jne .L43a1f
	cmp dword ptr [rbp - 52], ebx
	jne .L43a1f
	cmp dword ptr [rip + g_record_odd], 0
	jne .L439b4
	cmp dword ptr [rbp - 56], 1
	jne .L43a1f
	mov eax, dword ptr [rbp - 64]
	mov ecx, 8192
	and eax, ecx
	jne .L43a1f
.L439b4:
	lea rax, [rip + data_7c7590]
	lea rsi, [r14 + r15]
	mov edx, 4096
	add rsi, qword ptr [rax]
	mov rax, qword ptr [rbp - 48]
	cmp r13, 4096
	cmovb rdx, r13
	lea rdi, [rax + r15]
	.byte 0x67,0xe8,0x50,0x81,0x05,0x00
	test eax, eax
	jne .L43a40
	add r15, 4096
	add r13, -4096
	cmp r15, r12
	jb .L43950
	mov r13, qword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 88]
	add qword ptr [rbp - 48], r12
	mov rax, qword ptr [rbp - 72]
	add r13, r12
	sub r15, r12
	jne .L43904
.L43a17:
	cmp rax, 1
	sbb eax, eax
	jmp .L43a49
.L43a1f:
	mov eax, 4294967295
	cmp dword ptr [rip + game_alive_told], ebx
	je .L43a49
	lea rdi, [rip + aTheGameIsClosi]
	xor eax, eax
	mov dword ptr [rip + game_alive_told], ebx
	call say
.L43a40:
	mov eax, 4294967295
	jmp .L43a49
.L43a47:
	xor eax, eax
.L43a49:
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
	.size mem_write, . - mem_write
.endif

.ifndef FROM_C_physical_page
	.section .text.physical_page,"ax",@progbits
	.globl physical_page
	.type physical_page,@function
physical_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rsi
	mov r14d, edi
	xor r13d, r13d
	lea r12, [rbp - 48]
	jmp .L44252
.L44230:
	bt rax, 58
	jb .L444af
.L4423b:
	lea rax, [r13 + 4096]
	cmp r13, 12288
	mov r13, rax
	jae .L444ca
.L44252:
	mov edi, r14d
	lea r15, [r13 + rbx]
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rip + g_page_marks], 0
	call page_tables
	test rax, rax
	je .L443e0
	mov ecx, 2343
	mov edx, 8
	mov rsi, r12
	bextr rcx, r15, rcx
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0x89,0x7a,0x05,0x00
	mov r8d, 3
	test eax, eax
	jne .L443e3
	mov rcx, qword ptr [rbp - 48]
	test cl, 1
	je .L443e3
	mov rax, rcx
	movabs rdx, -8935141660703064064
	and rax, rdx
	or qword ptr [rip + g_page_marks], rax
	test cl, cl
	js .L443e5
	movabs rax, 4503599627366400
	mov edx, 8
	mov rsi, r12
	and rcx, rax
	mov eax, 2334
	bextr rax, r15, rax
	lea rdi, [rcx + 8*rax]
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0x1c,0x7a,0x05,0x00
	mov r8d, 2
	test eax, eax
	jne .L443e3
	mov rcx, qword ptr [rbp - 48]
	test cl, 1
	je .L443e3
	mov rax, rcx
	movabs rdx, -8935141660703064064
	and rax, rdx
	or qword ptr [rip + g_page_marks], rax
	test cl, cl
	js .L443e5
	movabs rax, 4503599627366400
	mov edi, r15d
	mov edx, 8
	mov rsi, r12
	and rcx, rax
	lea rax, [rip + data_7c7590]
	shr edi, 18
	and edi, 4088
	or rdi, rcx
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0xae,0x79,0x05,0x00
	mov r8d, 1
	test eax, eax
	jne .L443e3
	mov rcx, qword ptr [rbp - 48]
	test cl, 1
	je .L443e3
	mov rax, rcx
	movabs rdx, -8935141660703064064
	and rax, rdx
	or qword ptr [rip + g_page_marks], rax
	test cl, cl
	js .L443e5
	movabs rax, 4503599627366400
	mov edi, r15d
	mov edx, 8
	mov rsi, r12
	and rcx, rax
	lea rax, [rip + data_7c7590]
	shr edi, 9
	and edi, 4088
	or rdi, rcx
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0x4c,0x79,0x05,0x00
	test eax, eax
	je .L44483
	.byte 0x0f,0x1f,0x40,0x00
.L443e0:
	xor r8d, r8d
.L443e3:
	xor ecx, ecx
.L443e5:
	cmp byte ptr [rip + g_only_data], 0
	mov rax, qword ptr [rip + g_page_marks]
	je .L44230
	test cl, 4
	je .L444af
	mov rdx, rax
	movabs rsi, 288230376151711744
	and rdx, rsi
	jne .L444af
	test cl, 2
	jne .L4423b
	test rax, rax
	js .L4423b
	mov eax, dword ptr [rip + g_ours_count]
	test eax, eax
	jle .L4487e
	mov rdx, rax
	mov sil, 1
	mov edi, 1
	lea r9, [rip + data_6b5bf8]
	neg rdx
	jmp .L44469
	nop
.L44450:
	cmp rdi, rax
	lea r10, [rdx + rdi + 1]
	setb sil
	inc rdi
	add r9, 16
	cmp r10, 1
	je .L44474
.L44469:
	cmp qword ptr [r9 - 8], r15
	ja .L44450
	cmp qword ptr [r9], r15
	jbe .L44450
.L44474:
	test sil, 1
	jne .L4423b
	jmp .L4487e
.L44483:
	mov rcx, qword ptr [rbp - 48]
	xor r8d, r8d
	test cl, 1
	je .L443e3
	mov rax, rcx
	movabs rdx, -8935141660703064064
	and rax, rdx
	or qword ptr [rip + g_page_marks], rax
	jmp .L443e5
.L444af:
	test rcx, rcx
	sete al
	test cl, 4
	jne .L44884
	lea rsi, [rip + aBelongsToTheSy]
	jmp .L4488b
.L444ca:
	mov edi, r14d
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rip + g_page_marks], 0
	call page_tables
	test rax, rax
	je .L448b1
	xor ecx, ecx
	mov edx, 2343
	lea r12, [rbp - 48]
	mov r15, rbx
	xor r13d, r13d
	mov dword ptr [rbp - 76], 1
	mov qword ptr [rbp - 64], rcx
.L4450a:
	bextr rcx, r15, rdx
	mov edx, 8
	mov rsi, r12
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0xff,0x77,0x05,0x00
	test eax, eax
	jne .L448b4
	mov rax, qword ptr [rbp - 48]
	test al, 1
	je .L448b4
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	mov ecx, 39
	test al, al
	js .L44690
	movabs rcx, 4503599627366400
	mov edx, 8
	mov rsi, r12
	and rax, rcx
	mov ecx, 2334
	bextr rcx, r15, rcx
	lea rdi, [rax + 8*rcx]
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0x94,0x77,0x05,0x00
	test eax, eax
	jne .L448b4
	mov rax, qword ptr [rbp - 48]
	test al, 1
	je .L448b4
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	mov ecx, 30
	test al, al
	js .L44690
	mov edi, r15d
	movabs rcx, 4503599627366400
	mov edx, 8
	mov rsi, r12
	shr edi, 18
	and rax, rcx
	and edi, 4088
	or rdi, rax
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0x28,0x77,0x05,0x00
	test eax, eax
	jne .L448b4
	mov rax, qword ptr [rbp - 48]
	test al, 1
	je .L448b4
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	mov ecx, 21
	test al, al
	js .L44690
	mov edi, r15d
	movabs rcx, 4503599627366400
	mov edx, 8
	mov rsi, r12
	shr edi, 9
	and rax, rcx
	and edi, 4088
	or rdi, rax
	lea rax, [rip + data_7c7590]
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0xc0,0x76,0x05,0x00
	test eax, eax
	jne .L448b4
	mov rax, qword ptr [rbp - 48]
	test al, 1
	je .L448b4
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	mov ecx, 12
.L44690:
	mov rdx, -1
	movabs rsi, 4503599627366400
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 88], 0
	shlx rdx, rdx, rcx
	and rax, rsi
	bzhi rcx, r15, rcx
	and rax, rdx
	add rcx, rax
	je .L44972
	mov rax, qword ptr [rbp - 64]
	test rax, rax
	je .L446e0
	add rax, r13
	cmp rcx, rax
	je .L446ed
	jmp .L44980
.L446e0:
	mov rax, rcx
	shl rax, 50
	jne .L44980
.L446ed:
	cmp dword ptr [rip + g_proven], r14d
	je .L44722
	mov r12, rcx
	mov edi, r14d
	mov rsi, r15
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 88]
	.byte 0x67,0xe8,0xe3,0xc9,0x05,0x00
	test eax, eax
	jne .L44998
	mov rcx, r12
	cmp qword ptr [rbp - 48], r12
	jne .L4498c
.L44722:
	mov qword ptr [rbp - 72], r15
	mov r15d, 100
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 96], r13
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L44740:
	mov r13, rbx
	lea rbx, [rip + data_6b3bc0]
	mov edx, 4096
	xor esi, esi
	mov rdi, rbx
	call qword ptr [rip + memset_ptr]
	mov rsi, qword ptr [rbp - 72]
	mov ecx, 4096
	mov edi, r14d
	mov rdx, rbx
	.byte 0x67,0xe8,0xd1,0xc4,0x05,0x00
	test eax, eax
	jne .L448dc
	lea rax, [rip + data_7c7590]
	mov r12d, r14d
	lea r14, [rip + data_6b4bc0]
	mov edx, 4096
	mov rsi, r14
	mov rdi, qword ptr [rax]
	add rdi, qword ptr [rbp - 56]
	.byte 0x67,0xe8,0x83,0x75,0x05,0x00
	test eax, eax
	jne .L44914
	mov edx, 4096
	lea rdi, [rip + data_6b3bc0]
	mov rsi, r14
	mov rbx, r13
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L447d2
	dec r15d
	mov r14d, r12d
	jne .L44740
	jmp .L44921
.L447d2:
	mov rax, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 96]
	mov r14d, r12d
	test rax, rax
	cmove r13, qword ptr [rbp - 56]
	cmp dword ptr [rbp - 76], 0
	je .L4482c
	xor ecx, ecx
	nop dword ptr [rax]
.L447f0:
	lea rax, [rip + data_6b3bc0]
	movzx eax, byte ptr [rcx + rax]
	test al, al
	jne .L4480f
	lea rdx, [rcx + 1]
	cmp rcx, 4095
	mov rcx, rdx
	jb .L447f0
.L4480f:
	xor edx, edx
	test al, al
	sete cl
	cmp qword ptr [rbp - 64], 12287
	ja .L449a7
	mov rax, qword ptr [rbp - 64]
	mov dl, cl
	jmp .L4483a
.L4482c:
	xor edx, edx
	cmp rax, 12287
	ja .L449ab
.L4483a:
	lea r15, [rax + rbx + 4096]
	add rax, 4096
	mov edi, r14d
	mov dword ptr [rbp - 76], edx
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rip + g_page_marks], 0
	mov qword ptr [rbp - 64], rax
	call page_tables
	mov edx, 2343
	lea r12, [rbp - 48]
	test rax, rax
	jne .L4450a
	jmp .L448b4
.L4487e:
	test rcx, rcx
	sete al
.L44884:
	lea rsi, [rip + aIsCode]
.L4488b:
	lea rdx, [rip + aNotThere]
	test al, al
	lea rdi, [rip + aPage0xLlxSLeft]
	cmove rdx, rsi
	mov rsi, r15
	xor eax, eax
	xor r13d, r13d
	call say
	jmp .L44944
.L448b1:
	mov r15, rbx
.L448b4:
	lea rdx, [rip + aIsNotInTheMap]
	xor ecx, ecx
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 88], 0
.L448cd:
	lea rdi, [rip + aPage0xLlxSPhys]
	xor r13d, r13d
	mov rsi, r15
	jmp .L4493d
.L448dc:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	lea rdx, [rip + aCannotBeReadFr]
	je .L44928
	mov edi, eax
	mov ebx, eax
	mov r14, rdx
	.byte 0x67,0xe8,0x91,0x83,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	mov r13, qword ptr [rbp - 72]
	cmp rax, rsi
	jne .L44956
	mov rdx, r14
	jmp .L4492c
.L44914:
	mov r13, qword ptr [rbp - 72]
	lea rdx, [rip + aItsPhysicalPag]
	jmp .L4492c
.L44921:
	lea rdx, [rip + aDoesNotMatch]
.L44928:
	mov r13, qword ptr [rbp - 72]
.L4492c:
	mov rcx, qword ptr [rbp - 56]
	mov rsi, r13
	lea rdi, [rip + aPage0xLlxSPhys]
	xor r13d, r13d
.L4493d:
	xor eax, eax
	call say
.L44944:
	mov rax, r13
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L44956:
	mov edi, ebx
	.byte 0x67,0xe8,0x22,0x84,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0xf3,0x84,0x05,0x00
	mov rdx, r14
	jmp .L4492c
.L44972:
	xor ecx, ecx
	lea rdx, [rip + aIsNotInTheMap]
	jmp .L448cd
.L44980:
	lea rdx, [rip + aIsNotContiguou]
	jmp .L448cd
.L4498c:
	lea rdx, [rip + aTheSdkSaysAnot]
	jmp .L448cd
.L44998:
	lea rdx, [rip + aTheSdkSaysAnot]
	mov rcx, r12
	jmp .L448cd
.L449a7:
	test al, al
	je .L449b4
.L449ab:
	mov dword ptr [rip + g_proven], r14d
	jmp .L44944
.L449b4:
	cmp dword ptr [rip + g_proven], r14d
	je .L44944
	lea rdi, [rip + aPage0xLlxEmpty]
	mov rsi, rbx
	xor eax, eax
	xor r13d, r13d
	call say
	jmp .L44944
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
	.size physical_page, . - physical_page
.endif

.ifndef FROM_C_page_tables
	.section .text.page_tables,"ax",@progbits
	.globl page_tables
	.type page_tables,@function
page_tables:
	cmp dword ptr [rip + page_tables_known], edi
	jne .L449f0
	mov rax, qword ptr [rip + page_tables_tables]
	ret
.L449f0:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14d, edi
	.byte 0x67,0xe8,0x4c,0x79,0x05,0x00
	mov qword ptr [rbp - 24], 0
	test rax, rax
	je .L44ad9
	mov rbx, rax
	lea rax, [rip + data_664580]
	lea rsi, [rbp - 24]
	mov edx, 8
	mov rdi, qword ptr [rax]
	add rdi, rbx
	.byte 0x67,0xe8,0xec,0x72,0x05,0x00
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L44afc
	mov rcx, qword ptr [rbp - 24]
	test rcx, rcx
	je .L44afc
	lea rax, [rip + data_7c75e8]
	lea rsi, [rip + page_tables_tables]
	mov edx, 8
	mov rax, qword ptr [rax]
	lea rdi, [rcx + rax + 32]
	.byte 0x67,0xe8,0xb2,0x72,0x05,0x00
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L44afc
	cmp qword ptr [rip + page_tables_tables], 0
	je .L44afc
	lea rax, [rip + data_664578]
	lea rsi, [rbp - 48]
	mov edx, 16
	mov dword ptr [rip + page_tables_known], r14d
	mov qword ptr [rip + g_record], rbx
	mov dword ptr [rip + g_record_odd], 0
	mov rax, qword ptr [rax]
	lea rdi, [rbx + rax - 12]
	.byte 0x67,0xe8,0x66,0x72,0x05,0x00
	test eax, eax
	jne .L44add
	cmp dword ptr [rbp - 36], r14d
	jne .L44add
	cmp dword ptr [rip + g_record_odd], 0
	je .L44b05
	mov dword ptr [rip + g_record_odd], 0
	jmp .L44af5
.L44ad9:
	xor eax, eax
	jmp .L44afc
.L44add:
	mov dword ptr [rip + g_record_odd], 1
.L44ae7:
	lea rdi, [rip + aTheGameSRecord]
	xor eax, eax
	call say
.L44af5:
	mov rax, qword ptr [rip + page_tables_tables]
.L44afc:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.L44b05:
	mov eax, dword ptr [rbp - 40]
	mov ecx, 8192
	and ecx, dword ptr [rbp - 48]
	xor edx, edx
	xor eax, 1
	or ecx, eax
	setne dl
	mov dword ptr [rip + g_record_odd], edx
	jne .L44ae7
	jmp .L44af5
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
	.size page_tables, . - page_tables
.endif

.ifndef FROM_C_put_away
	.section .text.put_away,"ax",@progbits
	.globl put_away
	.type put_away,@function
put_away:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 608
	mov r14, rdi
	mov rbx, rsi
	mov rdi, rsi
	xor esi, esi
	mov r15, rdx
	mov qword ptr [rbp - 40], 0
	call qword ptr [rip + access_ptr]
	test eax, eax
	jne .L44f48
	lea rdi, [rip + old]
	mov esi, 511
	call qword ptr [rip + mkdir_ptr]
	lea r12, [rbp - 640]
	lea rdx, [rip + aDataLeonidaMod_11]
	mov esi, 600
	mov rcx, r15
	xor eax, eax
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	mov rsi, r12
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .L44f25
	lea rsi, [rbp - 40]
	mov rdi, rbx
	call slurp
	mov r15, rax
	test rax, rax
	je .L44ee4
	mov rdx, qword ptr [rbp - 40]
	lea rdi, [rbp - 640]
	mov rsi, r15
	call replace_file
	test eax, eax
	je .L44f0b
.L44ee4:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
.L44eed:
	mov rdi, r14
	call mod_of_data
	mov rdi, rax
	lea rsi, [rip + aSIsGoneInTheGa]
	mov rdx, rbx
	xor eax, eax
	call say_for
	jmp .L44f48
.L44f0b:
	mov rdi, rbx
	call qword ptr [rip + unlink_ptr]
	mov rdi, r15
	mov r12d, eax
	call qword ptr [rip + free_ptr]
	test r12d, r12d
	jne .L44eed
.L44f25:
	mov rdi, r14
	call mod_of_data
	mov rdi, rax
	lea rsi, [rip + aNoLongerUsedSK]
	lea rcx, [rbp - 640]
	mov rdx, rbx
	xor eax, eax
	call say_for
.L44f48:
	add rsp, 608
	pop rbx
	pop r12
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
	.size put_away, . - put_away
.endif

.ifndef FROM_C_data_marks_seen
	.section .text.data_marks_seen,"ax",@progbits
	.globl data_marks_seen
	.type data_marks_seen,@function
data_marks_seen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rsi
	mov r15d, edi
	xor r12d, r12d
	mov ebx, 6
	mov qword ptr [rbp - 48], rdx
	add r14, 424
	jmp .L456e5
	.byte 0x0f,0x1f,0x40,0x00
.L456d0:
	xor eax, eax
.L456d2:
	movzx eax, al
	add r14, 40
	add r12d, eax
	dec rbx
	je .L45777
.L456e5:
	mov rsi, qword ptr [r14 - 8]
	add rsi, qword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 32
	mov edi, r15d
	lea rdx, [rbp - 80]
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x35,0xb5,0x05,0x00
	test eax, eax
	je .L45760
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L456d0
	mov edi, eax
	mov r13d, eax
	.byte 0x67,0xe8,0x67,0x75,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L456d0
	mov edi, r13d
	.byte 0x67,0xe8,0x42,0x76,0x05,0x00
	mov edi, r13d
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x12,0x77,0x05,0x00
	xor eax, eax
	jmp .L456d2
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L45760:
	vmovdqu ymm0, ymmword ptr [rbp - 80]
	vpxor ymm0, ymm0, ymmword ptr [r14]
	vptest ymm0, ymm0
	sete al
	jmp .L456d2
.L45777:
	mov eax, r12d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	.size data_marks_seen, . - data_marks_seen
.endif

.ifndef FROM_C_import_at
	.section .text.import_at,"ax",@progbits
	.globl import_at
	.type import_at,@function
import_at:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rdx, [rbp - 24]
	mov ecx, 8
	mov qword ptr [rbp - 24], 0
	.byte 0x67,0xe8,0xee,0xb1,0x05,0x00
	mov ebx, eax
	test eax, eax
	je .L45a97
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L45a97
	mov edi, eax
	mov r14d, eax
	.byte 0x67,0xe8,0x1e,0x72,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L45a97
	mov edi, r14d
	.byte 0x67,0xe8,0xf9,0x72,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r14d
	.byte 0x67,0xe8,0xc9,0x73,0x05,0x00
.L45a97:
	mov rax, qword ptr [rbp - 24]
	xor edx, edx
	mov rcx, rax
	mov rsi, rax
	shr rcx, 31
	shr rsi, 47
	cmovne rax, rdx
	test rcx, rcx
	cmove rax, rcx
	test ebx, ebx
	cmovne rax, rdx
	add rsp, 16
	pop rbx
	pop r14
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
	.size import_at, . - import_at
.endif

.ifndef FROM_C_data_ready
	.section .text.data_ready,"ax",@progbits
	.globl data_ready
	.type data_ready,@function
data_ready:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, qword ptr [rip + g_game]
	lea rdx, [rbp - 32]
	mov ecx, 8
	mov ebx, edi
	mov rsi, qword ptr [rax + 656]
	mov r14, qword ptr [rax + 664]
	mov qword ptr [rbp - 32], 0
	.byte 0x67,0xe8,0x38,0xb1,0x05,0x00
	test eax, eax
	je .L45b4d
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L45b53
	mov edi, eax
	mov r14d, eax
	.byte 0x67,0xe8,0x6a,0x71,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L45b53
	mov edi, r14d
	.byte 0x67,0xe8,0x45,0x72,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r14d
	.byte 0x67,0xe8,0x15,0x73,0x05,0x00
	jmp .L45b53
.L45b4d:
	cmp qword ptr [rbp - 32], r14
	je .L45b63
.L45b53:
	mov edi, ebx
	call leonida_page
	test rax, rax
	je .L45be9
.L45b63:
	mov rax, qword ptr [rip + g_game]
	lea rdx, [rbp - 32]
	mov ecx, 8
	mov edi, ebx
	mov rsi, qword ptr [rax + 672]
	mov r15, qword ptr [rax + 680]
	mov qword ptr [rbp - 32], 0
	.byte 0x67,0xe8,0xaf,0xb0,0x05,0x00
	mov ebx, eax
	test eax, eax
	je .L45bd6
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L45bd6
	mov edi, eax
	mov r14d, eax
	.byte 0x67,0xe8,0xdf,0x70,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L45bd6
	mov edi, r14d
	.byte 0x67,0xe8,0xba,0x71,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r14d
	.byte 0x67,0xe8,0x8a,0x72,0x05,0x00
.L45bd6:
	test ebx, ebx
	sete al
	cmp qword ptr [rbp - 32], r15
	sete cl
	and cl, al
	movzx eax, cl
	jmp .L45beb
.L45be9:
	xor eax, eax
.L45beb:
	add rsp, 8
	pop rbx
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
	int3
	.size data_ready, . - data_ready
.endif

.ifndef FROM_C_read_mods
	.section .text.read_mods,"ax",@progbits
	.globl read_mods
	.type read_mods,@function
read_mods:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4904
	vxorps xmm0, xmm0, xmm0
	mov r15d, edi
	lea rdi, [rbp - 560]
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	vzeroupper
	call mod_roots
	cmp dword ptr [rip + g_ended_well], 0
	mov dword ptr [rbp - 108], eax
	mov dword ptr [rbp - 260], r15d
	je .L45dba
	lea rdi, [rip + new]
	mov dword ptr [rip + g_ended_well], 0
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	.byte 0x0f,0x84,0x79,0x00,0x00,0x00
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L45d8a
	mov r13, qword ptr [rip + snprintf_ptr]
	mov r14, qword ptr [rip + readdir_ptr]
	mov r12, rax
	lea r15, [rbp - 1872]
	jmp .L45d5e
	.byte 0x0f,0x1f,0x40,0x00
.L45d50:
	mov rdi, rbx
	call r14
	mov r12, rax
	test rax, rax
	je .L45d8a
.L45d5e:
	lea rcx, [r12 + 8]
	mov esi, 600
	mov rdi, r15
	lea rdx, [rip + aDataLeonidaMod_14]
	xor eax, eax
	call r13
	cmp byte ptr [r12 + 8], 46
	je .L45d50
	mov rdi, r15
	call qword ptr [rip + unlink_ptr]
	jmp .L45d50
.L45d8a:
	mov rdi, rbx
	call qword ptr [rip + closedir_ptr]
	mov r15d, dword ptr [rbp - 260]
	lea rbx, [rip + new]
	mov rdi, rbx
	call qword ptr [rip + rmdir_ptr]
	lea rdi, [rip + old]
	mov rsi, rbx
	call qword ptr [rip + rename_ptr]
.L45dba:
	mov dword ptr [rip + g_code_count], 0
	mov dword ptr [rip + int_6a0748], 0
	call switches_read
	mov esi, dword ptr [rbp - 108]
	lea rdi, [rbp - 560]
	xor edx, edx
	.byte 0x67,0xe8,0xdb,0x52,0x04,0x00
	cmp eax, 3
	jne .L45df8
	lea rdi, [rip + aThereAreNewMod]
	xor eax, eax
	call notice
.L45df8:
	lea rsi, [rip + aApp0]
	lea rcx, [rip + box_folder]
	lea rdx, [rbp - 4944]
	mov edi, r15d
	call box_each
	test eax, eax
	jle .L45e26
	cmp byte ptr [rbp - 4944], 0
	jne .L45f55
.L45e26:
	lea rbx, [rbp - 2896]
	mov edi, r15d
	mov rsi, rbx
	call box_title
	test eax, eax
	je .L460ec
	lea r14, [rbp - 4944]
	lea rdx, [rip + aSPfsmntSS]
	lea rcx, [rip + aMntSandbox]
	lea r9, [rip + aApp0Patch0Unio]
	lea r8, [rbp - 2896]
	mov esi, 1024
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 1872]
	mov rdi, r14
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L45ea1
	movzx eax, word ptr [rbp - 1864]
	and eax, 61440
	movzx eax, ax
	cmp eax, 16384
	je .L45f55
.L45ea1:
	lea rdx, [rip + aSPfsmntSS]
	lea rcx, [rip + aMntSandbox]
	lea r9, [rip + aApp0Patch0]
	lea r8, [rbp - 2896]
	mov esi, 1024
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 1872]
	mov rdi, r14
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L45ef7
	movzx eax, word ptr [rbp - 1864]
	and eax, 61440
	movzx eax, ax
	cmp eax, 16384
	je .L45f55
.L45ef7:
	lea rdx, [rip + aSPfsmntSS]
	lea rcx, [rip + aMntSandbox]
	lea r9, [rip + aApp0_0]
	lea r8, [rbp - 2896]
	mov esi, 1024
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 1872]
	mov rdi, r14
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L460e5
	movzx eax, word ptr [rbp - 1864]
	and eax, 61440
	movzx eax, ax
	cmp eax, 16384
	jne .L460e5
.L45f55:
	lea rbx, [rbp - 1872]
	lea rdx, [rip + aSS_0]
	lea r8, [rip + aDataTtdbUiTtdb]
	lea rcx, [rbp - 4944]
	mov esi, 1024
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	xor esi, esi
	xor eax, eax
	mov qword ptr [rbp - 400], 0
	mov dword ptr [rbp - 264], 0
	vmovaps xmmword ptr [rbp - 416], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 2808], ymm0
	vmovups ymmword ptr [rbp - 3904], ymm0
	vmovups ymmword ptr [rbp - 2832], ymm0
	vmovups ymmword ptr [rbp - 2864], ymm0
	vmovups ymmword ptr [rbp - 2896], ymm0
	vmovups ymmword ptr [rbp - 3920], ymm0
	vzeroupper
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L4605c
	lea rsi, [rbp - 2896]
	mov edi, eax
	mov r14d, eax
	call qword ptr [rip + fstat_ptr]
	lea rbx, [rip + aCannotBeRead]
	test eax, eax
	jne .L46186
	movzx eax, word ptr [rbp - 2888]
	and eax, 61440
	cmp eax, 32768
	jne .L46186
	mov r12, qword ptr [rip + pread_ptr]
	xor r15d, r15d
	.byte 0x0f,0x1f,0x40,0x00
.L46030:
	cmp r15, 23
	ja .L46068
	mov edx, 24
	lea rsi, [rbp + r15 - 416]
	mov edi, r14d
	mov rcx, r15
	sub rdx, r15
	call r12
	add r15, rax
	test rax, rax
	jg .L46030
	jmp .L46186
.L4605c:
	lea rbx, [rip + aCannotBeRead]
	jmp .L4618f
.L46068:
	mov eax, dword ptr [rbp - 416]
	cmp eax, 894649426
	je .L46176
	cmp eax, 1179669573
	jne .L4617f
	mov rdx, qword ptr [rbp - 2824]
	lea rdi, [rbp - 3920]
	mov esi, r14d
	call store_read
	mov rbx, qword ptr [rbp - 3880]
	test rbx, rbx
	jne .L46186
	lea rdi, [rbp - 3920]
	lea rsi, [rbp - 264]
	call store_front
	mov edi, r14d
	mov r15, rax
	call qword ptr [rip + close_ptr]
	mov r12d, dword ptr [rbp - 248]
	test r15, r15
	je .L4864c
	lea rbx, [rip + aTranslated]
	jmp .L461b9
.L460e5:
	mov byte ptr [rbp - 4944], 0
.L460ec:
	lea rdi, [rip + aGameFilesItsFo]
	xor eax, eax
	call say
	mov edi, r15d
	mov rsi, rbx
	call box_title
	test eax, eax
	lea rsi, [rip + aUnknown]
	lea rdi, [rip + aTitleOfTheGame]
	cmovne rsi, rbx
	xor eax, eax
	call say
	lea rbx, [rip + aMntSandbox]
	lea r14, [rbp - 1872]
	lea rdx, [rip + aSPfsmnt]
	mov esi, 1024
	xor eax, eax
	mov rdi, r14
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call box_names
	mov rdi, r14
	call box_names
	lea rsi, [rip + data_d2228]
	lea rcx, [rip + box_told]
	mov edi, r15d
	mov rdx, r14
	call box_each
	jmp .L462c5
.L46176:
	lea rbx, [rip + aAsOnPc]
	jmp .L46186
.L4617f:
	lea rbx, [rip + aUnknownFormat]
.L46186:
	mov edi, r14d
	call qword ptr [rip + close_ptr]
.L4618f:
	mov r12d, dword ptr [rbp - 248]
.L46196:
	lea rsi, [rip + aAsOnPc]
	mov rdi, rbx
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L461b6
	mov r14, qword ptr [rbp - 3888]
	xor r15d, r15d
	jmp .L46231
.L461b6:
	xor r15d, r15d
.L461b9:
	lea rdx, [rip + aDataTtdbUiTtdb]
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 1872]
	lea rcx, [rbp - 2896]
	call mods_note
	mov r14, qword ptr [rbp - 3888]
	cmp dword ptr [rbp - 248], r12d
	jle .L46231
	mov rax, qword ptr [rbp - 3896]
	movsxd rsi, r12d
	mov ecx, dword ptr [rbp - 264]
	mov rdx, qword ptr [rbp - 256]
	imul rsi, rsi, 88
	shr rax, 12
	mov dword ptr [rdx + rsi + 44], 1
	mov qword ptr [rdx + rsi + 48], r15
	mov qword ptr [rdx + rsi + 56], r14
	mov dword ptr [rdx + rsi + 64], ecx
	mov dword ptr [rdx + rsi + 68], eax
	mov rax, qword ptr [rbp - 256]
	add qword ptr [rax + rsi + 16], rcx
	jmp .L46244
.L46231:
	mov r12, qword ptr [rip + free_ptr]
	mov rdi, r15
	call r12
	mov rdi, r14
	call r12
.L46244:
	mov rcx, qword ptr [rbp - 2824]
	mov r8d, dword ptr [rbp - 3920]
	mov r9, qword ptr [rbp - 3904]
	lea rdi, [rip + aGameFileSSLluB]
	lea rsi, [rip + aDataTtdbUiTtdb]
	mov rdx, rbx
	xor eax, eax
	call say
	lea r14, [rip + text_d0ac9]
	lea r15, [rip + data_d2228]
	lea rbx, [rip + aS02x]
	xor r12d, r12d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L46290:
	movzx edx, byte ptr [rbp + r12 - 416]
	test r12b, 3
	mov rsi, r15
	mov rdi, rbx
	cmove rsi, r14
	xor eax, eax
	call say
	inc r12
	cmp r12, 24
	jne .L46290
	lea rdi, [rip + text_d5ecd]
	xor eax, eax
	call say
.L462c5:
	mov esi, dword ptr [rbp - 108]
	lea rdi, [rbp - 560]
	call tell_needs
	lea rsi, [rbp - 1872]
	xor edi, edi
	mov dword ptr [rbp - 1872], 0
	.byte 0x67,0xe8,0x13,0x79,0x04,0x00
	test rax, rax
	je .L4635c
	lea r13, [rip + prepare_folder]
	mov ebx, 1
	lea r14, [rip + data_d2228]
	lea r15, [rbp - 256]
	lea r12, [rbp - 1872]
	jmp .L4632f
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L46320:
	mov edi, ebx
	mov rsi, r12
	call r13
	inc ebx
	test rax, rax
	je .L4635c
.L4632f:
	cmp dword ptr [rbp - 1872], 0
	jne .L46320
	mov rdi, r15
	mov rsi, rax
	mov rdx, r14
	mov dword ptr [rbp - 168], 1
	call mods_add_in
	mov dword ptr [rbp - 168], 0
	jmp .L46320
.L4635c:
	mov eax, dword ptr [rbp - 108]
	mov r13d, eax
	test eax, eax
	jle .L463dd
	mov rsi, qword ptr [rbp - 560]
	lea rdx, [rip + data_d2228]
	lea rdi, [rbp - 256]
	call mods_add_in
	cmp dword ptr [rbp - 108], 1
	je .L463dd
	mov r12d, 1
	lea rbx, [rip + aModsAlsoInS]
	lea r14, [rip + data_d2228]
	lea r15, [rbp - 256]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L463b0:
	mov rsi, qword ptr [rbp + 8*r12 - 560]
	mov rdi, rbx
	xor eax, eax
	call say
	mov rsi, qword ptr [rbp + 8*r12 - 560]
	mov rdi, r15
	mov rdx, r14
	call mods_add_in
	inc r12
	cmp r13, r12
	jne .L463b0
.L463dd:
	lea rsi, [rbp - 1872]
	xor edi, edi
	mov qword ptr [rbp - 288], r13
	mov dword ptr [rbp - 1872], 0
	mov dword ptr [rbp - 96], 0
	.byte 0x67,0xe8,0xfc,0x77,0x04,0x00
	test rax, rax
	je .L4646c
	lea r13, [rip + prepare_folder]
	mov ebx, 1
	lea r14, [rip + data_d2228]
	lea r15, [rbp - 256]
	lea r12, [rbp - 1872]
	jmp .L4643f
	.byte 0x0f,0x1f,0x40,0x00
.L46430:
	mov edi, ebx
	mov rsi, r12
	call r13
	inc ebx
	test rax, rax
	je .L4646c
.L4643f:
	cmp dword ptr [rbp - 1872], 1
	jne .L46430
	mov rdi, r15
	mov rsi, rax
	mov rdx, r14
	mov dword ptr [rbp - 168], 1
	call mods_add_in
	mov dword ptr [rbp - 168], 0
	jmp .L46430
.L4646c:
	movsxd rbx, dword ptr [rbp - 248]
	imul rdi, rbx, 88
	add rdi, 88
	call qword ptr [rip + malloc_ptr]
	mov edx, 0
	mov qword ptr [rbp - 64], rax
	test rbx, rbx
	jle .L46963
	mov rax, qword ptr [rbp - 64]
	xor esi, esi
	xor edx, edx
	mov dword ptr [rbp - 96], 0
	add rax, 8
	mov qword ptr [rbp - 280], rax
	nop dword ptr [rax]
.L464b0:
	imul r14, rsi, 88
	mov r13, qword ptr [rbp - 256]
	cmp qword ptr [rbp - 64], 0
	lea r15, [r13 + r14]
	je .L46680
	mov r12, qword ptr [r13 + r14 + 16]
	cmp r12, 17
	jb .L46680
	mov rdi, qword ptr [r13 + r14 + 8]
	mov qword ptr [rbp - 72], rsi
	xor esi, esi
	xor eax, eax
	mov dword ptr [rbp - 80], edx
	vzeroupper
	call qword ptr [rip + open_ptr]
	mov rsi, qword ptr [rbp - 72]
	mov edx, dword ptr [rbp - 80]
	test eax, eax
	js .L46680
	mov edx, 16
	mov edi, eax
	lea rsi, [rbp - 3920]
	mov ebx, eax
	call qword ptr [rip + read_ptr]
	mov edi, ebx
	mov qword ptr [rbp - 48], rax
	call qword ptr [rip + close_ptr]
	cmp qword ptr [rbp - 48], 16
	mov rsi, qword ptr [rbp - 72]
	mov edx, dword ptr [rbp - 80]
	jne .L46680
	cmp dword ptr [rbp - 3920], 943936338
	jne .L46680
	mov eax, dword ptr [rbp - 3912]
	mov ecx, dword ptr [rbp - 3908]
	and eax, 2147483632
	and ecx, -16
	lea rax, [rax + rcx + 16]
	cmp rax, r12
	jne .L46680
	vmovups ymm0, ymmword ptr [r15 + 44]
	lea rax, [r13 + r14 + 16]
	mov r12, qword ptr [r15]
	mov r13, qword ptr [r15 + 8]
	mov r14, qword ptr [rip + strdup_ptr]
	mov rdi, r12
	vmovups ymmword ptr [rbp - 1844], ymm0
	vmovups ymm0, ymmword ptr [r15 + 16]
	vmovups ymmword ptr [rbp - 1872], ymm0
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymm1, ymmword ptr [rax + 24]
	mov edx, dword ptr [r15 + 76]
	mov dword ptr [rbp - 136], edx
	mov rdx, qword ptr [r15 + 80]
	vmovups ymmword ptr [rbp - 2896], ymm0
	vmovups ymmword ptr [rbp - 2872], ymm1
	mov qword ptr [rbp - 128], rdx
	mov rax, qword ptr [r15 + 76]
	mov qword ptr [rbp - 416], rax
	mov eax, dword ptr [r15 + 84]
	mov dword ptr [rbp - 408], eax
	vzeroupper
	call r14
	mov rdi, r13
	mov rbx, rax
	call r14
	mov r14, rax
	test rbx, rbx
	je .L466ca
	test r14, r14
	je .L466ca
	cmp dword ptr [rbp - 136], 0
	jne .L466ca
	mov edx, dword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 256]
	movsxd rcx, edx
	inc edx
	imul rcx, rcx, 88
	mov dword ptr [rbp - 80], edx
	mov qword ptr [rax + rcx], rbx
	mov qword ptr [rax + rcx + 8], r14
	vmovups ymm0, ymmword ptr [rbp - 2896]
	vmovups ymm1, ymmword ptr [rbp - 2872]
	vmovups ymmword ptr [rax + rcx + 16], ymm0
	vmovups ymmword ptr [rax + rcx + 40], ymm1
	mov dword ptr [rax + rcx + 72], 1
	mov rdx, qword ptr [rbp - 416]
	mov qword ptr [rax + rcx + 76], rdx
	mov edx, dword ptr [rbp - 408]
	mov dword ptr [rax + rcx + 84], edx
	cmp qword ptr [rip + g_loose_refused], 0
	jne .L466f3
	jmp .L46710
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L46680:
	vmovups ymm0, ymmword ptr [r15]
	vmovups ymm1, ymmword ptr [r15 + 32]
	vmovups ymm2, ymmword ptr [r15 + 56]
	movsxd rcx, edx
	mov rax, qword ptr [rbp - 256]
	inc edx
	imul rcx, rcx, 88
	vmovups ymmword ptr [rax + rcx + 56], ymm2
	vmovups ymmword ptr [rax + rcx + 32], ymm1
	vmovups ymmword ptr [rax + rcx], ymm0
.L466b2:
	movsxd rax, dword ptr [rbp - 248]
	inc rsi
	cmp rsi, rax
	jl .L464b0
	jmp .L46963
.L466ca:
	mov rdi, rbx
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, r14
	call rbx
	cmp dword ptr [rbp - 136], 1
	adc dword ptr [rbp - 196], 0
	cmp qword ptr [rip + g_loose_refused], 0
	je .L46710
.L466f3:
	mov rdi, r13
	vzeroupper
	.byte 0x67,0xe8,0x41,0x75,0x04,0x00
	cmp eax, 2
	je .L468b7
	test eax, eax
	jne .L46865
.L46710:
	mov eax, dword ptr [rbp - 96]
	test eax, eax
	jle .L4685e
	mov rdi, r13
	mov esi, 47
	mov qword ptr [rbp - 120], r12
	mov ebx, eax
	vzeroupper
	call qword ptr [rip + strrchr_ptr]
	mov r15, qword ptr [rbp - 280]
	lea rcx, [rax + 1]
	test rax, rax
	mov eax, ebx
	mov bl, 1
	mov qword ptr [rbp - 272], r13
	cmove rcx, r13
	xor r14d, r14d
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 48], rcx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L46760:
	mov dword ptr [rbp - 88], ebx
	mov rbx, qword ptr [r15]
	mov r12, qword ptr [rip + strrchr_ptr]
	mov esi, 47
	mov rdi, rbx
	call r12
	lea r13, [rax + 1]
	test rax, rax
	mov esi, 46
	cmove r13, rbx
	mov rdi, r13
	call r12
	mov rbx, rax
	sub rbx, r13
	inc rbx
	sete cl
	test rax, rax
	.byte 0x0f,0x84,0x7d,0x00,0x00,0x00
	test cl, cl
	jne .L46820
	mov rdi, qword ptr [rbp - 48]
	call qword ptr [rip + strlen_ptr]
	cmp rax, rbx
	jbe .L46820
	movsx esi, byte ptr [r13 + rbx]
	test esi, esi
	je .L46820
	mov edx, 5
	lea rdi, [rip + aPpzz]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L46820
	mov rax, qword ptr [rbp - 48]
	mov edx, 5
	lea rdi, [rip + aPpzz]
	movsx esi, byte ptr [rax + rbx]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L46820
	mov rsi, qword ptr [rbp - 48]
	mov rdi, r13
	mov rdx, rbx
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L46831
	add r13, rbx
	add rbx, qword ptr [rbp - 48]
	inc r13
	mov rdi, r13
	inc rbx
	mov rsi, rbx
	jmp .L46827
	nop
.L46820:
	mov rsi, qword ptr [rbp - 48]
	mov rdi, r13
.L46827:
	.byte 0x67,0xe8,0xf3,0x71,0x01,0x00
	test eax, eax
	je .L46872
.L46831:
	mov rax, qword ptr [rbp - 104]
	inc r14
	cmp r14, rax
	setb bl
	add r15, 88
	cmp rax, r14
	jne .L46760
	mov eax, dword ptr [rbp - 96]
	mov r13, qword ptr [rbp - 272]
	mov r12, qword ptr [rbp - 120]
	mov r14d, eax
	jmp .L46880
.L4685e:
	xor r14d, r14d
	xor ebx, ebx
	jmp .L46880
.L46865:
	mov rdi, qword ptr [rbp - 128]
	lea rsi, [rip + aSCannotBeUsedO]
	jmp .L468a7
.L46872:
	mov r13, qword ptr [rbp - 272]
	mov r12, qword ptr [rbp - 120]
	mov ebx, dword ptr [rbp - 88]
.L46880:
	mov edx, 30
	mov rdi, r13
	lea rsi, [rip + aDataLeonidaMod_15]
	vzeroupper
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L468d4
.L4689c:
	mov rdi, qword ptr [rbp - 128]
	lea rsi, [rip + aSTheGameCannot]
.L468a7:
	mov rdx, r13
	xor eax, eax
	call say_for
	inc dword ptr [rbp - 196]
.L468b7:
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, r12
	call rbx
	mov rdi, r13
	call rbx
.L468c8:
	mov edx, dword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 72]
	jmp .L466b2
.L468d4:
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	cmp r14d, 4096
	je .L4689c
	cmp rax, 249
	ja .L4689c
	mov eax, r14d
	mov rdx, qword ptr [rbp - 64]
	mov ecx, ebx
	imul r15, rax, 88
	lea rbx, [rdx + r15]
	test cl, 1
	je .L4691c
	mov rdi, qword ptr [rbx]
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rbp - 64]
	mov rdi, qword ptr [rax + r15 + 8]
	call qword ptr [rip + free_ptr]
.L4691c:
	vmovups ymm0, ymmword ptr [rbp - 1872]
	vmovups ymm1, ymmword ptr [rbp - 1844]
	mov eax, dword ptr [rbp - 136]
	mov qword ptr [rbx], r12
	mov qword ptr [rbx + 8], r13
	mov ecx, dword ptr [rbp - 96]
	vmovups ymmword ptr [rbx + 16], ymm0
	vmovups ymmword ptr [rbx + 44], ymm1
	mov dword ptr [rbx + 76], eax
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rbx + 80], rax
	xor eax, eax
	cmp r14d, ecx
	sete al
	add ecx, eax
	mov dword ptr [rbp - 96], ecx
	jmp .L468c8
.L46963:
	mov ebx, dword ptr [rbp - 96]
	lea rdi, [rip + filename]
	mov dword ptr [rbp - 248], edx
	mov dword ptr [rbp - 172], ebx
	vzeroupper
	call qword ptr [rip + unlink_ptr]
	test ebx, ebx
	je .L46b71
	lea rdi, [rip + filename]
	lea rsi, [rip + aWb]
	call qword ptr [rip + fopen_ptr]
	mov r12, rax
	mov eax, dword ptr [rbp - 96]
	mov r15, qword ptr [rbp - 64]
	test eax, eax
	jle .L46aad
	mov eax, eax
	xor ebx, ebx
	mov qword ptr [rbp - 80], r12
	imul rax, rax, 88
	mov qword ptr [rbp - 72], rax
	jmp .L469f6
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L469d0:
	mov rdi, qword ptr [r15 + rbx]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, r13
	call r14
	mov r12, qword ptr [rbp - 80]
	add rbx, 88
	cmp qword ptr [rbp - 72], rbx
	je .L46aad
.L469f6:
	mov r13, qword ptr [r15 + rbx + 8]
	test r12, r12
	je .L469d0
	mov r12, qword ptr [r15 + rbx + 16]
	cmp r12, 17
	jb .L469d0
	mov rdi, r13
	xor esi, esi
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L469d0
	mov edx, 16
	mov edi, eax
	lea rsi, [rbp - 1872]
	mov r14d, eax
	call qword ptr [rip + read_ptr]
	mov edi, r14d
	mov r15, rax
	call qword ptr [rip + close_ptr]
	cmp r15, 16
	mov r15, qword ptr [rbp - 64]
	jne .L469d0
	cmp dword ptr [rbp - 1872], 943936338
	jne .L469d0
	mov ecx, dword ptr [rbp - 1864]
	mov r8d, dword ptr [rbp - 1860]
	mov eax, ecx
	mov edx, r8d
	and eax, 2147483632
	and edx, -16
	lea rax, [rax + rdx + 16]
	cmp rax, r12
	jne .L469d0
	mov edx, dword ptr [rbp - 1868]
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rip + aXXXLlxLlxS]
	mov r9, r12
	xor eax, eax
	push r13
	push qword ptr [r15 + rbx + 24]
	call qword ptr [rip + fprintf_ptr]
	add rsp, 16
	jmp .L469d0
.L46aad:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	test r12, r12
	je .L46b7b
	lea rdi, [rip + aDataLeonidaMod_17]
	lea rsi, [rip + modes]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L46b29
	mov rdi, rax
	mov r14, rax
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L46b12
	mov rbx, qword ptr [rip + fputc_ptr]
	mov r15, qword ptr [rip + fgetc_ptr]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L46b00:
	mov edi, eax
	mov rsi, r12
	call rbx
	mov rdi, r14
	call r15
	cmp eax, -1
	jne .L46b00
.L46b12:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	lea rdi, [rip + aModsWithTheReq]
	xor eax, eax
	call say
.L46b29:
	mov rdi, r12
	call qword ptr [rip + fclose_ptr]
	test eax, eax
	jne .L46b7b
	lea rdi, [rip + filename]
	lea rsi, [rbp - 1872]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L46b7b
	lea rsi, [rip + filename]
	lea rdx, [rip + aLayerLooseTxt]
	lea rdi, [rbp - 256]
	lea rcx, [rbp - 1872]
	call mods_note
	jmp .L46b7b
.L46b71:
	mov rdi, qword ptr [rbp - 64]
	call qword ptr [rip + free_ptr]
.L46b7b:
	lea rdi, [rip + aDataLeonidaMod_18]
	lea rsi, [rbp - 1872]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L46bb4
	lea rsi, [rip + aDataLeonidaMod_18]
	lea rdx, [rip + aLayerRowsOffTx]
	lea rdi, [rbp - 256]
	lea rcx, [rbp - 1872]
	call mods_note
.L46bb4:
	movsxd rsi, dword ptr [rbp - 248]
	xor ebx, ebx
	test rsi, rsi
	je .L46d4e
	mov rdi, qword ptr [rbp - 256]
	lea rcx, [rip + by_place]
	mov edx, 88
	call qword ptr [rip + qsort_ptr]
	mov ecx, dword ptr [rbp - 248]
	test ecx, ecx
	jle .L46d4e
	xor eax, eax
	mov r14d, 47
	xor ebx, ebx
	jmp .L46c4a
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L46c00:
	imul rax, rax, 88
	movsxd rcx, ebx
	inc ebx
	imul rcx, rcx, 88
	vmovups ymm0, ymmword ptr [r13 + rax]
	vmovups ymm1, ymmword ptr [r13 + rax + 32]
	vmovups ymm2, ymmword ptr [r13 + rax + 56]
	vmovups ymmword ptr [r13 + rcx + 56], ymm2
	vmovups ymmword ptr [r13 + rcx + 32], ymm1
	vmovups ymmword ptr [r13 + rcx], ymm0
.L46c37:
	movsxd rcx, dword ptr [rbp - 248]
	mov rax, r12
	cmp r12, rcx
	jge .L46d4e
.L46c4a:
	mov r13, qword ptr [rbp - 256]
	lea r12, [rax + 1]
	movsxd rcx, ecx
	cmp r12, rcx
	jge .L46c00
	imul r15, rax, 88
	imul rcx, r12, 88
	mov rdi, qword ptr [r13 + r15]
	mov rdx, qword ptr [r13 + rcx]
	xor ecx, ecx
	movzx r8d, byte ptr [rdi]
	test r8b, r8b
	je .L46ce0
	lea rsi, [rdi + 1]
	.byte 0x66,0x90
.L46c80:
	mov r10d, r8d
	lea r9d, [r8 - 65]
	movzx r11d, r8b
	or r10b, 32
	cmp r8b, 92
	cmove r11d, r14d
	cmp r9b, 26
	movzx r9d, byte ptr [rdx]
	movzx r8d, r10b
	cmovae r8d, r11d
	mov r11d, r9d
	lea r10d, [r9 - 65]
	or r11b, 32
	cmp r9b, 92
	cmove r9d, r14d
	cmp r10b, 26
	movzx r10d, r11b
	cmovae r10d, r9d
	cmp r8b, r10b
	jne .L46cdc
	movzx r8d, byte ptr [rsi]
	inc rdx
	inc rsi
	test r8b, r8b
	jne .L46c80
	jmp .L46ce0
.L46cdc:
	movzx ecx, r8b
.L46ce0:
	movzx edx, byte ptr [rdx]
	mov r8d, edx
	lea esi, [rdx - 65]
	or r8b, 32
	cmp dl, 92
	cmove edx, r14d
	cmp sil, 26
	movzx esi, r8b
	cmovae esi, edx
	movzx edx, sil
	cmp ecx, edx
	jne .L46c00
	mov rax, qword ptr [rip + free_ptr]
	mov dword ptr [rbp - 64], ebx
	mov rbx, rax
	vzeroupper
	call rax
	mov rdi, qword ptr [r13 + r15 + 8]
	call rbx
	mov rdi, qword ptr [r13 + r15 + 48]
	call rbx
	mov rdi, qword ptr [r13 + r15 + 56]
	call rbx
	mov ebx, dword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r13 + r15 + 64], 0
	vmovups xmmword ptr [r13 + r15 + 48], xmm0
	jmp .L46c37
.L46d4e:
	mov dword ptr [rbp - 248], ebx
	movsxd rbx, ebx
	lea rdi, [8*rbx + 8]
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov r14, rax
	test ebx, ebx
	jle .L47152
	mov qword ptr [rbp - 88], r14
	xor eax, eax
	xor r14d, r14d
	xor r15d, r15d
	mov dword ptr [rbp - 104], 0
	mov dword ptr [rbp - 96], 0
	mov qword ptr [rbp - 80], rax
	jmp .L46db7
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L46da0:
	movsxd r12, dword ptr [rbp - 248]
	inc r15
	add r14, 88
	cmp r15, r12
	jge .L470dd
.L46db7:
	mov rbx, qword ptr [rbp - 256]
	mov r12, qword ptr [rbx + r14]
	lea rax, [rbx + r14]
	mov qword ptr [rbp - 64], rax
	mov rdi, r12
	call is_mod_file
	test eax, eax
	je .L46e30
	mov rdi, r12
	mov esi, 47
	call qword ptr [rip + strrchr_ptr]
	mov r13, qword ptr [rbx + r14 + 80]
	mov r12, rax
	inc r12
	mov rdi, r12
	test r13, r13
	cmove r13, r12
	call is_pc_only
	test eax, eax
	je .L46e60
	mov rdi, r13
	lea rsi, [rip + aSIsNotNeededHe]
	mov rdx, r12
	xor eax, eax
	call say_for
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rbx + r14 + 36], 3
	jmp .L46f29
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L46e30:
	cmp qword ptr [rbx + r14 + 48], 0
	jne .L46e44
	cmp dword ptr [rbx + r14 + 72], 0
	je .L46f5a
.L46e44:
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rbx + r14 + 36], 1
	jmp .L46f29
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L46e60:
	mov rdi, qword ptr [rbx + r14 + 8]
	xor esi, esi
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L46ee0
	mov edx, 65536
	mov edi, eax
	lea rsi, [rip + mods_dll_head]
	mov dword ptr [rbp - 72], eax
	call qword ptr [rip + read_ptr]
	mov edi, dword ptr [rbp - 72]
	mov qword ptr [rbp - 48], rax
	call qword ptr [rip + close_ptr]
	mov rcx, qword ptr [rbp - 48]
	cmp rcx, 64
	jl .L46ee0
	movzx eax, word ptr [rip + mods_dll_head]
	cmp eax, 23117
	jne .L46ee0
	mov eax, dword ptr [rip + int_6c5a0c]
	sub rcx, rax
	jb .L46ee0
	cmp rcx, 84
	jb .L46ee0
	lea rcx, [rip + mods_dll_head]
	cmp dword ptr [rax + rcx], 17744
	je .L47000
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L46ee0:
	mov rdx, qword ptr [rbx + r14 + 8]
	mov rdi, r13
	lea rsi, [rip + aSIsNotA64BitWi]
	xor eax, eax
	call say_for
	mov rdi, qword ptr [rbx + r14 + 80]
	test rdi, rdi
	je .L46f16
	mov esi, 3
	lea rdx, [rip + aSIsNotA64BitWi_0]
	mov rcx, r12
	xor eax, eax
	call mod_set
.L46f16:
	mov dword ptr [rbx + r14 + 36], 3
	inc dword ptr [rbp - 196]
	mov rdx, qword ptr [rbp - 64]
.L46f29:
	mov rdi, qword ptr [rdx]
	call is_mod_file
	test eax, eax
	je .L46da0
	cmp dword ptr [rbx + r14 + 36], 0
	jne .L46da0
	mov rax, qword ptr [rbp - 80]
	add rax, qword ptr [rbx + r14 + 16]
	inc dword ptr [rbp - 104]
	mov qword ptr [rbp - 80], rax
	jmp .L46da0
.L46f5a:
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp rax, 4
	jae .L46f9c
.L46f69:
	cmp qword ptr [rbp - 88], 0
	je .L46e44
	cmp qword ptr [rbx + r14 + 16], 1048577
	jae .L46e44
	mov ecx, dword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 88]
	movsxd rax, ecx
	inc ecx
	mov dword ptr [rbp - 96], ecx
	mov qword ptr [rsi + 8*rax], rdx
	jmp .L46f29
.L46f9c:
	add r12, rax
	lea rsi, [rip + aPng]
	mov r13, rax
	lea rdi, [r12 - 4]
	mov qword ptr [rbp - 72], rdi
	.byte 0x67,0xe8,0x68,0x6a,0x01,0x00
	test eax, eax
	je .L46e44
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + aJpg]
	.byte 0x67,0xe8,0x4f,0x6a,0x01,0x00
	test eax, eax
	je .L46e44
	cmp r13, 4
	je .L46f69
	add r12, -5
	lea rsi, [rip + aJpeg]
	mov rdi, r12
	.byte 0x67,0xe8,0x2d,0x6a,0x01,0x00
	test eax, eax
	jne .L46f69
	jmp .L46e44
.L47000:
	lea rcx, [rip + mods_dll_head]
	mov esi, dword ptr [rax + rcx + 80]
	cmp esi, 4294963199
	ja .L46ee0
	add esi, 4095
	and esi, 4294963200
	je .L46ee0
	mov r12, qword ptr [rbx + r14 + 80]
	mov rdx, qword ptr [rbp - 64]
	test r12, r12
	je .L470af
	mov rcx, qword ptr [rdx]
	inc dword ptr [r12 + 660]
	movsxd rax, dword ptr [rip + g_code_count]
	cmp rax, 32
	je .L470af
	imul rdi, rax, 100
	lea rax, [rip + data_6b2f30]
	mov r13d, esi
	mov esi, 96
	lea rdx, [rip + aS_1]
	add rdi, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	movsxd rcx, dword ptr [rip + g_code_count]
	lea rax, [rip + g_mods]
	mov esi, r13d
	lea rdi, [rip + data_6b2f30]
	sub r12, rax
	shr r12, 3
	imul eax, r12d, 724452315
	lea edx, [rcx + 1]
	imul rcx, rcx, 100
	mov dword ptr [rip + g_code_count], edx
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rcx + rdi + 96], eax
.L470af:
	xor eax, eax
	cmp esi, 12582913
	setae al
	add eax, eax
	mov dword ptr [rbx + r14 + 36], eax
	cmp esi, 12582912
	ja .L470d2
	mov eax, esi
	add qword ptr [rbp - 216], rax
.L470d2:
	inc dword ptr [rbp - 208]
	jmp .L46f29
.L470dd:
	mov ebx, dword ptr [rbp - 96]
	test ebx, ebx
	je .L4715b
	mov r14, qword ptr [rbp - 88]
	movsxd rsi, ebx
	lea rcx, [rip + by_size]
	mov edx, 8
	mov rdi, r14
	call qword ptr [rip + qsort_ptr]
	mov edi, dword ptr [rbp - 104]
	mov r8, qword ptr [rbp - 80]
	test ebx, ebx
	jle .L47152
	mov eax, ebx
	xor ecx, ecx
	jmp .L4712f
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47120:
	mov dword ptr [rdx + 36], 1
.L47127:
	inc rcx
	cmp rax, rcx
	je .L47152
.L4712f:
	mov rdx, qword ptr [r14 + 8*rcx]
	cmp edi, 192
	je .L47120
	mov rsi, qword ptr [rdx + 16]
	add rsi, r8
	cmp rsi, 16777217
	jae .L47120
	inc edi
	mov r8, rsi
	jmp .L47127
.L47152:
	mov r12d, dword ptr [rbp - 248]
	jmp .L4715f
.L4715b:
	mov r14, qword ptr [rbp - 88]
.L4715f:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	test r12d, r12d
	jle .L475dd
	mov r15d, 40
	xor r13d, r13d
	lea rbx, [rip + aCreatetexture]
	jmp .L471b3
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47190:
	movzx eax, cl
	mov dword ptr [r14 + r15], eax
	or dword ptr [rbp - 188], eax
	mov r12d, dword ptr [rbp - 248]
.L471a4:
	inc r13
	movsxd rax, r12d
	add r15, 88
	cmp r13, rax
	jge .L471fb
.L471b3:
	mov r14, qword ptr [rbp - 256]
	mov rdi, qword ptr [r14 + r15 - 40]
	call is_mod_file
	test eax, eax
	je .L471a4
	cmp dword ptr [r14 + r15 - 4], 3
	je .L471a4
	mov rdi, qword ptr [r14 + r15 - 32]
	mov rsi, rbx
	call file_says
	mov cl, 1
	test eax, eax
	jne .L47190
	mov rdi, qword ptr [r14 + r15 - 32]
	lea rsi, [rip + aViseUiDrawImag]
	call file_says
	test eax, eax
	setne cl
	jmp .L47190
.L471fb:
	test r12d, r12d
	jle .L475dd
	xor ecx, ecx
	jmp .L47227
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47210:
	mov rcx, qword ptr [rbp - 80]
	movsxd rax, dword ptr [rbp - 248]
	inc rcx
	cmp rcx, rax
	jge .L47590
.L47227:
	imul r12, rcx, 88
	mov rbx, qword ptr [rbp - 256]
	mov qword ptr [rbp - 80], rcx
	cmp dword ptr [rbx + r12 + 36], 0
	mov rdi, qword ptr [rbx + r12]
	mov qword ptr [rbp - 72], r12
	mov qword ptr [rbp - 48], rbx
	jne .L473ca
	lea rax, [rbx + r12]
	mov qword ptr [rbp - 64], rax
	call qword ptr [rip + strlen_ptr]
	mov rcx, qword ptr [rbx + r12 + 16]
	mov r13, qword ptr [rbp - 232]
	mov qword ptr [rbp - 104], rax
	mov eax, eax
	mov qword ptr [rbp - 88], rax
	lea rax, [rax + rcx + 16]
	mov qword ptr [rbp - 136], rcx
	mov qword ptr [rbp - 96], rax
	add rax, r13
	cmp rax, 201326592
	ja .L47360
	cmp rax, qword ptr [rbp - 224]
	jbe .L472d4
	mov rdi, qword ptr [rbp - 240]
	lea r15, [rax + 2*rax]
	shr r15
	mov rsi, r15
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L47360
	mov qword ptr [rbp - 240], rax
	mov qword ptr [rbp - 224], r15
	mov r14, rax
	mov r13, qword ptr [rbp - 232]
	jmp .L472db
.L472d4:
	mov r14, qword ptr [rbp - 240]
.L472db:
	mov rdi, qword ptr [rbx + r12 + 8]
	xor esi, esi
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L47360
	mov rcx, qword ptr [rbp - 88]
	lea rdx, [rbx + r12 + 16]
	mov r15d, eax
	mov rax, qword ptr [rbp - 104]
	add r14, r13
	xor r13d, r13d
	mov r12, qword ptr [rdx]
	lea rbx, [rcx + 16]
	or eax, 2147483648
	add rbx, r14
	mov qword ptr [rbp - 104], rax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47320:
	mov rdx, r12
	sub rdx, r13
	jbe .L47535
	lea rsi, [rbx + r13]
	mov edi, r15d
	mov rcx, r13
	call qword ptr [rip + pread_ptr]
	add r13, rax
	test rax, rax
	jg .L47320
	mov edi, r15d
	call qword ptr [rip + close_ptr]
	mov r12, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 48]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47360:
	mov rdx, qword ptr [rbx + r12 + 8]
	mov rdi, qword ptr [rbx + r12 + 80]
	lea rsi, [rip + aSCannotBeReadL]
	xor eax, eax
	call say_for
	mov r14, rbx
	mov rbx, qword ptr [rbx + r12 + 80]
	mov r15, qword ptr [rbp - 64]
	test rbx, rbx
	je .L473b3
	mov rdi, qword ptr [r15]
	call is_mod_file
	test eax, eax
	je .L473b3
	lea rax, [r14 + r12 + 8]
	mov rdi, rbx
	mov esi, 3
	lea rdx, [rip + aSCannotBeReadO]
	mov rcx, qword ptr [rax]
	xor eax, eax
	call mod_set
.L473b3:
	lea rax, [r14 + r12 + 36]
	mov dword ptr [rax], 3
	lea rax, [rbp - 196]
.L473c5:
	inc dword ptr [rax]
	mov rdi, qword ptr [r15]
.L473ca:
	mov qword ptr [rbp - 64], rdi
	call qword ptr [rip + strlen_ptr]
	cmp rax, 4
	jb .L47210
	mov r15, rax
	mov rax, qword ptr [rbp - 64]
	lea rsi, [rip + aPng]
	lea r14, [rax + r15]
	lea r12, [r14 - 4]
	mov rdi, r12
	.byte 0x67,0xe8,0x23,0x66,0x01,0x00
	test eax, eax
	je .L47440
	mov rdi, r12
	lea rsi, [rip + aJpg]
	.byte 0x67,0xe8,0x0f,0x66,0x01,0x00
	test eax, eax
	je .L47440
	cmp r15, 4
	je .L47210
	add r14, -5
	lea rsi, [rip + aJpeg]
	mov rdi, r14
	.byte 0x67,0xe8,0xed,0x65,0x01,0x00
	test eax, eax
	jne .L47210
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L47440:
	mov eax, dword ptr [rbp - 248]
	test eax, eax
	jle .L474c0
	mov r12, qword ptr [rbp - 256]
	imul r13, rax, 88
	xor ebx, ebx
	jmp .L47469
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L47460:
	add rbx, 88
	cmp r13, rbx
	je .L474c0
.L47469:
	mov r14, qword ptr [r12 + rbx]
	mov rdi, r14
	call is_mod_file
	test eax, eax
	je .L47460
	cmp dword ptr [r12 + rbx + 36], 3
	je .L47460
	mov rdi, r14
	mov esi, 46
	call qword ptr [rip + strrchr_ptr]
	mov rdi, qword ptr [rbp - 64]
	mov r15, rax
	mov rsi, r14
	sub r15, r14
	mov rdx, r15
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L47460
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + r15], 47
	jne .L47460
	cmp dword ptr [r12 + rbx + 40], 0
	je .L47210
.L474c0:
	mov rax, qword ptr [rbp - 184]
	test rax, rax
	jne .L474ec
	mov edi, 16384
	mov esi, 24
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [rbp - 184], rax
	test rax, rax
	je .L47210
.L474ec:
	movsxd rcx, dword ptr [rbp - 176]
	cmp rcx, 16383
	jg .L47210
	lea edx, [rcx + 1]
	mov rsi, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	lea rcx, [rcx + 2*rcx]
	mov dword ptr [rbp - 176], edx
	mov rdx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rsi + rdx + 8]
	mov qword ptr [rax + 8*rcx], rdi
	mov qword ptr [rax + 8*rcx + 8], rdx
	mov qword ptr [rax + 8*rcx + 16], 0
	jmp .L47210
.L47535:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
	mov rax, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 88]
	mov dword ptr [r14], eax
	mov rax, qword ptr [rbp - 136]
	mov dword ptr [r14 + 4], eax
	mov rax, qword ptr [rbp - 72]
	mov rax, qword ptr [rcx + rax + 24]
	mov qword ptr [r14 + 8], rax
	add r14, 16
	mov rsi, qword ptr [r15]
	mov rdi, r14
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 96]
	add qword ptr [rbp - 232], rax
	lea rax, [rbp - 204]
	jmp .L473c5
.L47590:
	mov eax, eax
	test eax, eax
	jle .L475dd
	imul rbx, rax, 88
	mov r15, qword ptr [rbp - 256]
	xor r12d, r12d
	xor r13d, r13d
	xor r14d, r14d
	jmp .L475bd
	.byte 0x0f,0x1f,0x40,0x00
.L475b0:
	add r12, 88
	cmp rbx, r12
	je .L47857
.L475bd:
	mov eax, dword ptr [r15 + r12 + 36]
	dec eax
	cmp eax, 1
	ja .L475b0
	mov rdi, qword ptr [r15 + r12]
	inc r13d
	call qword ptr [rip + strlen_ptr]
	lea r14d, [r14 + rax + 1]
	jmp .L475b0
.L475dd:
	call disk_clear
.L475e2:
	mov eax, dword ptr [rip + int_6a0748]
	test eax, eax
	jle .L47686
	lea rbx, [rip + s1]
	lea r14, [rip + aSLiesOneFolder]
	lea r15, [rip + aS_1]
	xor r13d, r13d
	jmp .L47622
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L47610:
	inc r13
	movsxd rcx, eax
	add rbx, 664
	cmp r13, rcx
	jge .L47686
.L47622:
	mov ecx, dword ptr [rbx + 296]
	cmp ecx, 1
	je .L47610
	cmp ecx, 4
	je .L47610
	cmp dword ptr [rbx + 304], 0
	jne .L47610
	cmp byte ptr [rbx + 200], 0
	je .L47610
	lea r12, [rbx - 352]
	lea rcx, [rbx + 200]
	mov esi, 3
	mov rdx, r14
	xor eax, eax
	mov dword ptr [rbx + 304], 1
	mov rdi, r12
	call mod_set
	mov rdi, r12
	mov rsi, r15
	mov rdx, rbx
	xor eax, eax
	call say_for
	mov eax, dword ptr [rip + int_6a0748]
	jmp .L47610
.L47686:
	call switches_complete
	call state_write
	mov eax, dword ptr [rbp - 208]
	xor r13d, r13d
	mov dword ptr [rbp - 96], eax
	test eax, eax
	je .L47eb2
	cmp dword ptr [rbp - 188], 0
	je .L47a4e
	movsxd rdi, dword ptr [rbp - 176]
	test rdi, rdi
	je .L47a60
	mov esi, 40
	call qword ptr [rip + calloc_ptr]
	lea rdi, [rip + aDataLeonidaMod_6]
	mov r14, rax
	call qword ptr [rip + unlink_ptr]
	test r14, r14
	je .L47dea
	cmp dword ptr [rbp - 176], 0
	jle .L47e96
	xor r13d, r13d
	xor ebx, ebx
	mov qword ptr [rbp - 120], r14
	jmp .L4773e
	nop dword ptr [rax]
.L47700:
	vmovsd xmm0, qword ptr [rcx]
	mov rdi, r12
	vmovaps xmmword ptr [rbp - 64], xmm0
	call qword ptr [rip + free_ptr]
	vmovaps xmm0, xmmword ptr [rbp - 64]
.L47717:
	vmovlps qword ptr [r14 + r13 + 16], xmm0
.L4771e:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	movsxd r14, dword ptr [rbp - 176]
	inc rbx
	add r13, 24
	cmp rbx, r14
	jge .L47a75
.L4773e:
	mov rax, qword ptr [rbp - 184]
	mov qword ptr [rbp - 3920], 0
	lea rsi, [rbp - 3920]
	mov rdi, qword ptr [rax + r13 + 8]
	call read_whole
	mov r15, rax
	test rax, rax
	je .L4771e
	movsxd rax, dword ptr [rbp - 3920]
	mov r14, qword ptr [rbp - 184]
	mov rcx, r15
	mov edi, 1
	mov esi, 18568
	mov qword ptr [rbp - 1856], 0
	mov dword ptr [rbp - 1824], 0
	mov dword ptr [rbp - 1688], 0
	mov qword ptr [rbp - 1664], r15
	mov qword ptr [rbp - 1680], r15
	add rcx, rax
	mov qword ptr [rbp - 1656], rcx
	mov qword ptr [rbp - 1672], rcx
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .L4780d
	mov r12, rax
	lea rax, [rbp - 1872]
	mov esi, 2
	mov rdi, r12
	mov qword ptr [r12], rax
	call stbi__decode_jpeg_header
	mov rcx, qword ptr [r12]
	test eax, eax
	jne .L47700
	vmovups xmm0, xmmword ptr [rcx + 208]
	mov rdi, r12
	vmovups xmmword ptr [rcx + 192], xmm0
	call qword ptr [rip + free_ptr]
.L4780d:
	lea rax, [rbp - 1872]
	lea rdi, [rbp - 2896]
	mov esi, 2
	xor edx, edx
	mov qword ptr [rbp - 2896], rax
	call stbi__parse_png_file
	mov rcx, qword ptr [rbp - 2896]
	test eax, eax
	je .L47842
	vmovsd xmm0, qword ptr [rcx]
	jmp .L47717
.L47842:
	vmovups xmm0, xmmword ptr [rcx + 208]
	vmovups xmmword ptr [rcx + 192], xmm0
	jmp .L4771e
.L47857:
	call disk_clear
	test r13d, r13d
	je .L475e2
	call disk_clear
	cmp r14d, 8388608
	ja .L4851f
	cmp r13d, 65536
	ja .L4851f
	mov r15d, r13d
	mov dword ptr [rbp - 72], r13d
	mov r13, qword ptr [rip + calloc_ptr]
	mov eax, r14d
	mov edi, 1
	lea rcx, [r15 + 4*r15]
	lea r12, [rax + 8*rcx + 16]
	mov qword ptr [rbp - 64], rcx
	mov rsi, r12
	call r13
	mov esi, 40
	mov rdi, r15
	mov rbx, rax
	mov qword ptr [rip + g_disk], rax
	call r13
	mov qword ptr [rip + data_671c28], rax
	test rbx, rbx
	je .L48516
	test rax, rax
	je .L48516
	mov qword ptr [rbp - 48], rax
	mov rcx, rbx
	movabs rax, 5558715478
	mov r13d, dword ptr [rbp - 72]
	mov dword ptr [rip + data_671c20], r12d
	mov rdx, rbx
	mov qword ptr [rcx], rax
	mov eax, dword ptr [rbp - 248]
	mov dword ptr [rcx + 8], r13d
	mov dword ptr [rcx + 12], r14d
	mov dword ptr [rip + data_671c24], r13d
	test eax, eax
	jle .L4853c
	mov rdx, qword ptr [rbp - 64]
	xor r15d, r15d
	mov r14d, 48
	xor esi, esi
	xor edi, edi
	lea rdx, [rcx + 8*rdx + 16]
	add rcx, 16
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 104], rcx
	jmp .L47953
	.byte 0x66,0x90
.L47940:
	inc r15
	movsxd rcx, eax
	add r14, 88
	cmp r15, rcx
	jge .L4853c
.L47953:
	mov rbx, qword ptr [rbp - 256]
	mov ecx, dword ptr [rbx + r14 - 12]
	lea edx, [rcx - 1]
	cmp edx, 1
	ja .L47940
	mov eax, esi
	xor edx, edx
	vmovups xmm0, xmmword ptr [rbx + r14 - 32]
	mov qword ptr [rbp - 64], rdi
	shl rax, 3
	cmp ecx, 2
	sete dl
	xor ecx, ecx
	cmp dword ptr [rbx + r14 - 4], 0
	lea r12, [rax + 4*rax]
	setne cl
	inc esi
	lea eax, [rdx + 4*rcx]
	mov rdx, qword ptr [rbp - 104]
	mov dword ptr [rbp - 80], esi
	vmovups xmmword ptr [rdx + r12], xmm0
	mov qword ptr [rdx + r12 + 16], 0
	mov dword ptr [rdx + r12 + 24], 0
	mov dword ptr [rdx + r12 + 28], edi
	mov dword ptr [rdx + r12 + 32], eax
	mov dword ptr [rdx + r12 + 36], 0
	mov rdi, qword ptr [rbx + r14 - 40]
	call qword ptr [rip + strdup_ptr]
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx + r12], rax
	mov rax, qword ptr [rbx + r14 + 16]
	mov qword ptr [rcx + r12 + 32], rax
	vmovups xmm0, xmmword ptr [rbx + r14]
	vmovups xmmword ptr [rcx + r12 + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + r14 + 16], 0
	mov r12d, dword ptr [rbp - 64]
	add r12, qword ptr [rbp - 88]
	vmovups xmmword ptr [rbx + r14], xmm0
	mov r13, qword ptr [rbx + r14 - 48]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	mov rsi, r13
	mov r13d, dword ptr [rbp - 72]
	lea rdx, [rax + 1]
	mov rdi, r12
	call qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rbx + r14 - 48]
	call qword ptr [rip + strlen_ptr]
	mov rdi, qword ptr [rbp - 64]
	mov esi, dword ptr [rbp - 80]
	lea edi, [rdi + rax + 1]
	mov eax, dword ptr [rbp - 248]
	jmp .L47940
.L47a4e:
	lea rdi, [rip + aDataLeonidaMod_6]
	call qword ptr [rip + unlink_ptr]
	jmp .L47eb2
.L47a60:
	lea rdi, [rip + aDataLeonidaMod_6]
	call qword ptr [rip + unlink_ptr]
	xor r14d, r14d
	jmp .L47e96
.L47a75:
	test r14d, r14d
	jle .L47e92
	xor eax, eax
	xor r15d, r15d
	xor r13d, r13d
	xor ebx, ebx
	mov qword ptr [rbp - 128], rax
	jmp .L47acc
	.byte 0x66,0x90
.L47a90:
	mov rax, qword ptr [rbp - 184]
	lea rdi, [rip + aModsPictureEmp]
	mov rsi, qword ptr [rax + 8*r12]
	xor eax, eax
	call say
.L47aa9:
	mov rdi, rbx
	dec r13d
	call qword ptr [rip + free_ptr]
	mov rbx, qword ptr [rbp - 104]
	movsxd r14, dword ptr [rbp - 176]
	inc rbx
	cmp rbx, r14
	jge .L47df2
.L47acc:
	mov rdi, qword ptr [rbp - 184]
	lea r12, [rbx + 2*rbx]
	mov qword ptr [rbp - 104], rbx
	test r13d, r13d
	jne .L47c90
	mov r15, qword ptr [rdi + 8*r12]
	mov qword ptr [rbp - 64], rdi
	mov esi, 47
	mov rdi, r15
	call qword ptr [rip + strrchr_ptr]
	mov rdi, qword ptr [rbp - 64]
	mov rcx, rax
	mov qword ptr [rbp - 72], r15
	mov qword ptr [rbp - 272], r12
	mov dword ptr [rbp - 88], 1
	mov dword ptr [rbp - 136], 0
	mov dword ptr [rbp - 48], 0
	sub rcx, r15
	test rax, rax
	cmove rcx, rax
	sub r14d, ebx
	xor r13d, r13d
	mov qword ptr [rbp - 80], rcx
	lea rax, [rdi + 8*r12 + 20]
	mov qword ptr [rbp - 280], rax
	jmp .L47b63
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47b50:
	mov rdi, qword ptr [rbp - 64]
.L47b54:
	inc rbx
	inc r13d
	cmp r13d, r14d
	je .L47c66
.L47b63:
	lea r15, [rbx + 2*rbx]
	mov esi, 47
	mov r12, qword ptr [rdi + 8*r15]
	mov rdi, r12
	call qword ptr [rip + strrchr_ptr]
	mov rdx, qword ptr [rbp - 80]
	mov rcx, rax
	sub rcx, r12
	test rax, rax
	cmove rcx, rax
	cmp rcx, rdx
	jne .L47c60
	mov rsi, qword ptr [rbp - 72]
	mov rdi, r12
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .L47c60
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp rax, 4
	jb .L47b50
	lea rdi, [r12 + rax - 4]
	lea rsi, [rip + aPng]
	.byte 0x67,0xe8,0x57,0x5e,0x01,0x00
	test eax, eax
	jne .L47b50
	xor eax, eax
	cmp dword ptr [rbp - 88], 0
	mov rdi, qword ptr [rbp - 64]
	je .L47bec
	mov rdx, qword ptr [rbp - 280]
	mov ecx, dword ptr [rdi + 8*r15 + 20]
	cmp ecx, dword ptr [rdx]
	sete cl
	jmp .L47bee
.L47bec:
	xor ecx, ecx
.L47bee:
	mov esi, dword ptr [rbp - 48]
	test esi, esi
	jle .L47c1b
	mov edx, dword ptr [rdi + 8*r15 + 16]
	mov esi, esi
	xor eax, eax
	.byte 0x66,0x90
.L47c00:
	cmp dword ptr [rbp + 4*rax - 1872], edx
	je .L47c18
	inc rax
	cmp rsi, rax
	jne .L47c00
	mov esi, dword ptr [rbp - 48]
	mov eax, esi
	jmp .L47c1b
.L47c18:
	mov esi, dword ptr [rbp - 48]
.L47c1b:
	inc dword ptr [rbp - 136]
	movzx ecx, cl
	mov dword ptr [rbp - 88], ecx
	cmp esi, 63
	jg .L47b54
	cmp eax, esi
	jne .L47b54
	mov eax, dword ptr [rdi + 8*r15 + 16]
	movsxd rcx, esi
	inc esi
	mov dword ptr [rbp - 48], esi
	mov dword ptr [rbp + 4*rcx - 1872], eax
	jmp .L47b54
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47c60:
	mov rdi, qword ptr [rbp - 64]
	jmp .L47c69
.L47c66:
	mov r13d, r14d
.L47c69:
	cmp dword ptr [rbp - 136], 60
	mov r12, qword ptr [rbp - 272]
	setge al
	cmp dword ptr [rbp - 88], 0
	setne cl
	cmp dword ptr [rbp - 48], 5
	setge dl
	and dl, al
	and dl, cl
	movzx r15d, dl
.L47c90:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 2896], 0
	mov qword ptr [rbp - 1856], 0
	lea rsi, [rbp - 2896]
	vmovaps xmmword ptr [rbp - 1872], xmm0
	mov rdi, qword ptr [rdi + 8*r12 + 8]
	call read_whole
	mov rbx, rax
	test rax, rax
	je .L47a90
	mov rsi, qword ptr [rbp - 2896]
	test r15d, r15d
	mov edx, 64
	mov eax, 256
	mov rdi, rbx
	lea rcx, [rbp - 1872]
	cmove edx, eax
	call img_encode
	test eax, eax
	jne .L47a90
	mov rax, qword ptr [rbp - 184]
	mov r10, qword ptr [rbp - 120]
	mov dl, 47
	movabs r11, 1099511628211
	mov rcx, qword ptr [rax + 8*r12]
	movabs rax, -3750763034362895579
	jmp .L47d6e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47d30:
	lea edi, [rsi - 65]
	movzx r8d, sil
	or sil, 32
	cmp dil, 26
	movzx esi, sil
	movzx edi, dl
	cmovae esi, r8d
	xor dl, 47
	movzx r8d, sil
	mov r9d, esi
	xor r8, rax
	xor r9b, 47
	imul r8, r11
	or r9b, dl
	cmovne edi, esi
	mov edx, edi
	cmovne rax, r8
	inc rcx
.L47d6e:
	movzx edi, byte ptr [rcx]
	mov sil, 47
	cmp edi, 92
	je .L47d30
	test edi, edi
	je .L47d90
	mov esi, edi
	jmp .L47d30
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47d90:
	mov r8, qword ptr [rbp - 128]
	mov esi, dword ptr [rbp - 1864]
	mov edx, dword ptr [rbp - 1868]
	mov rdi, qword ptr [rbp - 1856]
	movsxd r8, r8d
	lea rcx, [r8 + 4*r8]
	inc r8d
	mov qword ptr [r10 + 8*rcx], rax
	mov dword ptr [r10 + 8*rcx + 8], 0
	mov dword ptr [r10 + 8*rcx + 12], esi
	mov esi, dword ptr [rbp - 1872]
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbp - 128], r8
	mov dword ptr [r10 + 8*rcx + 16], esi
	mov dword ptr [r10 + 8*rcx + 20], edx
	mov qword ptr [r10 + 8*rcx + 24], rdi
	mov dword ptr [r10 + 8*rcx + 32], eax
	jmp .L47aa9
.L47dea:
	xor r14d, r14d
	jmp .L47e96
.L47df2:
	mov r13, qword ptr [rbp - 128]
	test r13d, r13d
	je .L47e92
	mov r14, qword ptr [rbp - 120]
	movsxd rsi, r13d
	lea rcx, [rip + by_hash]
	mov edx, 40
	mov rdi, r14
	call qword ptr [rip + qsort_ptr]
	movabs rax, 5557538902
	lea rdi, [rip + aDataLeonidaMod_6]
	mov esi, 1537
	mov edx, 438
	xor r15d, r15d
	mov qword ptr [rbp - 1872], rax
	xor eax, eax
	mov dword ptr [rbp - 1864], r13d
	mov dword ptr [rbp - 1860], 0
	call qword ptr [rip + open_ptr]
	mov r12d, eax
	test eax, eax
	js .L48552
	lea rsi, [rbp - 1872]
	mov edx, 16
	mov edi, r12d
	call qword ptr [rip + write_ptr]
	xor r15d, r15d
	cmp rax, 16
	sete r15b
	test r13d, r13d
	jg .L4855b
	jmp .L48616
.L47e92:
	mov r14, qword ptr [rbp - 120]
.L47e96:
	vmovaps xmm0, xmmword ptr [rip + block_cff80]
	vmovaps xmmword ptr [rbp - 1872], xmm0
.L47ea6:
	xor r13d, r13d
.L47ea9:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.L47eb2:
	mov eax, dword ptr [rbp - 172]
	mov r12d, dword ptr [rip + int_6a0748]
	mov byte ptr [rbp - 3920], 0
	mov r10d, eax
	mov dword ptr [rbp - 136], eax
	test r12d, r12d
	jle .L47f87
	mov r15, qword ptr [rip + strlen_ptr]
	mov qword ptr [rbp - 128], r13
	lea rbx, [rip + g_mods]
	xor r13d, r13d
	xor r14d, r14d
	jmp .L47f12
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47f00:
	inc r13
	movsxd rax, r12d
	add rbx, 664
	cmp r13, rax
	jge .L47f7c
.L47f12:
	cmp dword ptr [rbx + 656], 0
	je .L47f00
	cmp dword ptr [rbx + 648], 0
	jne .L47f00
	mov rdi, rbx
	call r15
	lea rax, [r14 + rax + 3]
	cmp rax, 1023
	ja .L47f00
	mov esi, 1024
	lea rcx, [rip + text_d19d7]
	lea rax, [rip + data_d2228]
	lea rdi, [rbp + r14 - 3920]
	lea rdx, [rip + aSS]
	mov r8, rbx
	sub rsi, r14
	test r14, r14
	cmove rcx, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r12d, dword ptr [rip + int_6a0748]
	cdqe
	add r14, rax
	jmp .L47f00
.L47f7c:
	mov r10d, dword ptr [rbp - 172]
	mov r13, qword ptr [rbp - 128]
.L47f87:
	mov r11, qword ptr [rbp - 216]
	mov r8, qword ptr [rbp - 232]
	mov ecx, dword ptr [rbp - 204]
	mov r9d, dword ptr [rbp - 200]
	mov ebx, dword ptr [rbp - 196]
	mov esi, dword ptr [rbp - 96]
	lea rdi, [rip + aModsDFilesOfCo]
	lea rdx, [rbp - 3920]
	xor eax, eax
	shr r11, 10
	shr r8, 10
	push r11
	push r10
	push r13
	push rbx
	call say
	add rsp, 32
	mov eax, dword ptr [rbp - 172]
	mov dword ptr [rip + g_models_in], eax
	test eax, eax
	je .L482d9
	mov ebx, dword ptr [rbp - 260]
	lea rsi, [rip + aApp0]
	lea rcx, [rip + box_folder]
	lea rdx, [rbp - 2896]
	mov edi, ebx
	call box_each
	test eax, eax
	jle .L4803b
	cmp byte ptr [rbp - 2896], 0
	je .L4803b
	lea rdi, [rbp - 2896]
	call qword ptr [rip + strlen_ptr]
	mov byte ptr [rbp + rax - 2901], 0
	cmp byte ptr [rbp - 2896], 0
	jne .L48060
.L48034:
	xor ebx, ebx
	jmp .L48273
.L4803b:
	lea rsi, [rip + data_d2228]
	lea rcx, [rip + box_folder]
	lea rdx, [rbp - 2896]
	mov edi, ebx
	call box_each
	cmp byte ptr [rbp - 2896], 0
	je .L48034
.L48060:
	lea rbx, [rbp - 1872]
	lea rdx, [rip + aSDataLeonidaMo]
	lea rcx, [rbp - 2896]
	mov esi, 1300
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 416]
	mov rdi, rbx
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L480cb
	movzx eax, word ptr [rbp - 408]
	and eax, 61440
	movzx eax, ax
	cmp eax, 16384
	jne .L480cb
	lea rdi, [rbp - 1872]
	call box_ours
	cmp eax, 1
	mov ebx, 2
	sbb ebx, 0
	jmp .L48273
.L480cb:
	mov r15, qword ptr [rip + strlen_ptr]
	lea rax, [rip + aFstype]
	lea rdx, [rip + aNullfs]
	lea rcx, [rip + aFrom]
	mov rdi, rbx
	mov qword ptr [rbp - 416], rax
	mov qword ptr [rbp - 408], 7
	mov qword ptr [rbp - 400], rdx
	mov qword ptr [rbp - 392], 7
	mov qword ptr [rbp - 384], rcx
	lea rdx, [rip + aDataLeonidaMod_9]
	lea rcx, [rip + aFspath]
	mov qword ptr [rbp - 376], 5
	mov qword ptr [rbp - 368], rdx
	mov qword ptr [rbp - 360], 30
	mov qword ptr [rbp - 352], rcx
	mov qword ptr [rbp - 344], 7
	call r15
	lea rdi, [rbp - 2896]
	inc rax
	mov qword ptr [rbp - 336], rbx
	mov qword ptr [rbp - 328], rax
	call r15
	lea rdi, [rbp + rax - 1871]
	mov esi, 47
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L481c7
	mov r12, qword ptr [rip + mkdir_ptr]
	mov r13, qword ptr [rip + strchr_ptr]
	mov rbx, rax
	lea r14, [rbp - 1872]
.L481a0:
	mov rdi, r14
	mov esi, 511
	mov byte ptr [rbx], 0
	call r12
	mov byte ptr [rbx], 47
	inc rbx
	mov esi, 47
	mov rdi, rbx
	call r13
	mov rbx, rax
	test rax, rax
	jne .L481a0
.L481c7:
	lea rdi, [rbp - 1872]
	mov esi, 511
	call qword ptr [rip + mkdir_ptr]
	test eax, eax
	jne .L481fc
	lea rdi, [rbp - 416]
	mov esi, 6
	mov edx, 1
	.byte 0x67,0xe8,0x8c,0x57,0x01,0x00
	test eax, eax
	je .L48548
.L481fc:
	call qword ptr [rip + __error_ptr]
	mov eax, dword ptr [rax]
	lea rdi, [rbp - 2896]
	mov dword ptr [rbp - 64], eax
	call r15
	lea rdi, [rbp - 1872]
	mov rbx, rax
	call r15
	cmp rax, rbx
	jbe .L48263
	mov r13, qword ptr [rip + rmdir_ptr]
	mov r12, qword ptr [rip + strrchr_ptr]
	lea r14, [rbp - 1872]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L48240:
	mov rdi, r14
	call r13
	test eax, eax
	jne .L48263
	mov rdi, r14
	mov esi, 47
	call r12
	mov rdi, r14
	mov byte ptr [rax], 0
	call r15
	cmp rax, rbx
	ja .L48240
.L48263:
	call qword ptr [rip + __error_ptr]
	mov ecx, dword ptr [rbp - 64]
	mov ebx, 3
	mov dword ptr [rax], ecx
.L48273:
	mov eax, ebx
	lea rcx, [rip + data_dd200]
	lea rdi, [rip + aTheModsFolderI_0]
	movsxd rsi, dword ptr [rcx + 4*rax]
	xor eax, eax
	add rsi, rcx
	call say
	cmp ebx, 3
	jne .L482bc
	call qword ptr [rip + __error_ptr]
	mov esi, dword ptr [rax]
	lea rdi, [rip + aErrnoD]
	xor eax, eax
	call say
	lea rdi, [rip + text_d5ecd]
	xor eax, eax
	call say
	jmp .L482d9
.L482bc:
	lea rdi, [rip + text_d5ecd]
	xor eax, eax
	call say
	cmp ebx, 2
	jne .L482d9
	mov dword ptr [rip + g_data_shown], 2
.L482d9:
	mov rdi, qword ptr [rip + g_from_folder_0]
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 232]
	mov rbx, qword ptr [rip + g_homes_0]
	mov qword ptr [rip + g_from_folder_0], rax
	mov qword ptr [rip + g_from_folder_1], rcx
	mov rcx, qword ptr [rbp - 216]
	movsxd rax, dword ptr [rip + g_homes_1]
	mov qword ptr [rbp - 240], 0
	mov qword ptr [rip + g_from_folder_2], rcx
	test rax, rax
	je .L48376
	mov r12, qword ptr [rip + free_ptr]
	lea r14, [rax - 1]
	shl rax, 4
	lea r15, [rax + rbx - 8]
	mov r13, r14
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L48350:
	mov rdi, qword ptr [r15 - 8]
	call r12
	mov rdi, qword ptr [r15]
	call r12
	dec r13
	add r15, -16
	test r14d, r14d
	mov r14, r13
	jne .L48350
	mov dword ptr [rip + g_homes_1], 0
.L48376:
	mov rdi, rbx
	call qword ptr [rip + free_ptr]
	movsxd rdi, dword ptr [rbp - 248]
	mov rbx, rdi
	shl rdi, 4
	add rdi, 16
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rip + g_homes_0], rax
	mov qword ptr [rbp - 88], rax
	test rax, rax
	je .L484ed
	mov eax, 0
	xor ecx, ecx
	mov qword ptr [rbp - 104], rax
	test ebx, ebx
	cmovle ebx, ecx
	mov qword ptr [rbp - 80], rbx
	jle .L484ed
	mov rax, qword ptr [rbp - 256]
	xor r15d, r15d
	mov qword ptr [rbp - 72], rax
	jmp .L48404
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L483e0:
	mov r15, qword ptr [rbp - 64]
.L483e4:
	xor r14d, r14d
	xor edi, edi
.L483e9:
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, r14
	call rbx
.L483f7:
	inc r15
	cmp r15, qword ptr [rbp - 80]
	je .L484ed
.L48404:
	cmp dword ptr [rbp - 108], 0
	jle .L483e4
	imul rcx, r15, 88
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 64], r15
	xor ebx, ebx
	xor r15d, r15d
	mov r14, qword ptr [rax + rcx + 8]
	mov qword ptr [rbp - 48], rcx
	jmp .L4844d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L48430:
	cmp byte ptr [r14 + r12], 47
	sete al
.L48438:
	mov rcx, qword ptr [rbp - 288]
	movzx eax, al
	inc rbx
	or r15d, eax
	cmp rcx, rbx
	je .L48480
.L4844d:
	mov r13, qword ptr [rbp + 8*rbx - 560]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	mov rdi, r14
	mov rsi, r13
	mov rdx, rax
	mov r12, rax
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L48430
	xor eax, eax
	jmp .L48438
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L48480:
	test r15d, r15d
	je .L483e0
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 48]
	mov rbx, qword ptr [rip + strdup_ptr]
	mov rdi, qword ptr [rax + rcx]
	call rbx
	mov rdi, r14
	mov r12, rax
	call rbx
	mov r15, qword ptr [rbp - 64]
	mov rdi, r12
	mov r14, rax
	test r12, r12
	je .L483e9
	test r14, r14
	je .L483e9
	mov rcx, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 88]
	movsxd rax, ecx
	inc ecx
	shl rax, 4
	mov dword ptr [rip + g_homes_1], ecx
	mov qword ptr [rdx + rax], rdi
	mov qword ptr [rdx + rax + 8], r14
	mov eax, ecx
	mov qword ptr [rbp - 104], rax
	jmp .L483f7
.L484ed:
	mov ebx, dword ptr [rbp - 136]
	add ebx, dword ptr [rbp - 96]
	lea rdi, [rbp - 256]
	call mods_free
	mov eax, ebx
	add rsp, 4904
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L48516:
	call disk_clear
	mov r13d, dword ptr [rbp - 72]
.L4851f:
	lea rdi, [rip + aModsNoMemoryFo]
	mov esi, r13d
	xor eax, eax
	call say
	add dword ptr [rbp - 196], r13d
	jmp .L475e2
.L4853c:
	mov dword ptr [rbp - 200], r13d
	jmp .L475e2
.L48548:
	mov ebx, 2
	jmp .L48273
.L48552:
	test r13d, r13d
	jle .L47ea6
.L4855b:
	mov rcx, r13
	lea eax, [r13 + 2*r13]
	mov dword ptr [rbp - 64], r12d
	mov ebx, ecx
	lea r13d, [8*rax + 16]
	mov r12, rbx
	jmp .L485a9
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L48580:
	mov edi, dword ptr [rbp - 64]
	mov edx, 24
	mov rsi, r14
	call qword ptr [rip + write_ptr]
	cmp rax, 24
	sete al
.L48598:
	add r13d, dword ptr [r14 + 12]
	add r14, 40
	movzx r15d, al
	dec r12
	je .L485b6
.L485a9:
	mov dword ptr [r14 + 8], r13d
	test r15d, r15d
	jne .L48580
	xor eax, eax
	jmp .L48598
.L485b6:
	mov r14, qword ptr [rbp - 120]
	mov r13, qword ptr [rbp - 128]
	mov r12d, dword ptr [rbp - 64]
	add r14, 12
	jmp .L48604
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L485d0:
	mov rsi, qword ptr [r14 + 12]
	mov edx, dword ptr [r14]
	mov edi, r12d
	call qword ptr [rip + write_ptr]
	mov ecx, dword ptr [r14]
	cmp rax, rcx
	sete al
.L485e9:
	mov rdi, qword ptr [r14 + 12]
	movzx r15d, al
	and r15d, 1
	call qword ptr [rip + free_ptr]
	add r14, 40
	dec rbx
	je .L4860d
.L48604:
	test r15d, r15d
	jne .L485d0
	xor eax, eax
	jmp .L485e9
.L4860d:
	test r12d, r12d
	js .L4863a
	mov r14, qword ptr [rbp - 120]
.L48616:
	mov edi, r12d
	call qword ptr [rip + close_ptr]
	test r15d, r15d
	jne .L47ea9
	lea rdi, [rip + aDataLeonidaMod_6]
	call qword ptr [rip + unlink_ptr]
	jmp .L47ea6
.L4863a:
	mov r14, qword ptr [rbp - 120]
	test r15d, r15d
	je .L47ea6
	jmp .L47ea9
.L4864c:
	lea rbx, [rip + aOutOfMemory]
	jmp .L46196
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_mods, . - read_mods
.endif

.ifndef FROM_C_install_lock
	.section .text.install_lock,"ax",@progbits
	.globl install_lock
	.type install_lock,@function
install_lock:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp dword ptr [rip + g_install_lock], 0
	js .L4889d
.L48894:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L4889d:
	mov rbx, qword ptr [rip + mkdir_ptr]
	lea rdi, [rip + path]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaRun]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaRun_0]
	mov esi, 514
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov dword ptr [rip + g_install_lock], eax
	test eax, eax
	js .L48997
	mov edi, eax
	mov esi, 6
	call qword ptr [rip + flock_ptr]
	test eax, eax
	je .L48894
	call qword ptr [rip + __error_ptr]
	xor ebx, ebx
	cmp dword ptr [rax], 35
	jne .L489be
	lea rdi, [rip + aInstallLockLeo]
	xor eax, eax
	call say
	call kernel_rest
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	mov edi, dword ptr [rip + g_install_lock]
	mov esi, 6
	call qword ptr [rip + flock_ptr]
	test eax, eax
	je .L48894
	mov r14, qword ptr [rip + __error_ptr]
	mov r15, qword ptr [rip + usleep_ptr]
	mov r12, qword ptr [rip + flock_ptr]
	mov ebx, 100
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L48960:
	call r14
	cmp dword ptr [rax], 35
	jne .L489be
	cmp ebx, 20000
	jae .L489be
	call kernel_rest
	mov edi, 100000
	call r15
	mov edi, dword ptr [rip + g_install_lock]
	mov esi, 6
	add ebx, 100
	call r12
	test eax, eax
	jne .L48960
	jmp .L48894
.L48997:
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	lea rdi, [rip + aInstallLockNoF]
	xor eax, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp say
.L489be:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 35
	jne .L489d2
	lea rsi, [rip + aStillTaken]
	jmp .L489e3
.L489d2:
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
.L489e3:
	lea rdi, [rip + aInstallLockSAf]
	mov edx, ebx
	xor eax, eax
	call say
	mov edi, dword ptr [rip + g_install_lock]
	test edi, edi
	js .L48a03
	call qword ptr [rip + close_ptr]
.L48a03:
	mov dword ptr [rip + g_install_lock], 4294967295
	jmp .L48894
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
	.size install_lock, . - install_lock
.endif

.ifndef FROM_C_gate_open
	.section .text.gate_open,"ax",@progbits
	.globl gate_open
	.type gate_open,@function
gate_open:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rax, qword ptr [rip + g_game]
	mov rbx, rsi
	lea rdx, [rbp - 40]
	mov ecx, 8
	mov r14d, edi
	mov rsi, qword ptr [rax + 656]
	mov r15, qword ptr [rax + 664]
	mov qword ptr [rbp - 40], 0
	.byte 0x67,0xe8,0xdf,0x80,0x05,0x00
	test eax, eax
	je .L48ba6
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L48bd1
	mov edi, eax
	mov r15d, eax
	.byte 0x67,0xe8,0x11,0x41,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L48bd1
	mov edi, r15d
	.byte 0x67,0xe8,0xec,0x41,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r15d
	.byte 0x67,0xe8,0xbc,0x42,0x05,0x00
	jmp .L48bd1
.L48ba6:
	cmp qword ptr [rbp - 40], r15
	jne .L48bd1
	mov rax, qword ptr [rip + g_game]
	add rbx, 1024
	mov edi, r14d
	mov rdx, rbx
	mov rsi, qword ptr [rax + 656]
	call slot_put
	mov r15d, eax
	jmp .L48c28
.L48bd1:
	mov edi, r14d
	call leonida_page
	mov r15d, 4294967295
	test rax, rax
	je .L48c28
	mov r12, rax
	lea rdi, [rip + aGateLeonidaIsI]
	xor eax, eax
	call say
	lea rsi, [r12 + 80]
	lea rdx, [rbx + 1024]
	mov edi, r14d
	call slot_put
	test eax, eax
	jne .L48c28
	add r12, 72
	add rbx, 16
	mov edi, r14d
	mov rsi, r12
	mov rdx, rbx
	call slot_put
	neg eax
	sbb r15d, r15d
.L48c28:
	mov eax, r15d
	add rsp, 16
	pop rbx
	pop r12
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
	.size gate_open, . - gate_open
.endif

.ifndef FROM_C_slot_holds
	.section .text.slot_holds,"ax",@progbits
	.globl slot_holds
	.type slot_holds,@function
slot_holds:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	lea rdx, [rbp - 32]
	mov ecx, 8
	mov qword ptr [rbp - 32], 0
	.byte 0x67,0xe8,0x6c,0x7f,0x05,0x00
	mov r14d, eax
	test eax, eax
	je .L48d1a
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L48d1a
	mov edi, eax
	mov r15d, eax
	.byte 0x67,0xe8,0x9b,0x3f,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L48d1a
	mov edi, r15d
	.byte 0x67,0xe8,0x76,0x40,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r15d
	.byte 0x67,0xe8,0x46,0x41,0x05,0x00
.L48d1a:
	test r14d, r14d
	sete al
	cmp qword ptr [rbp - 32], rbx
	sete cl
	and cl, al
	movzx eax, cl
	add rsp, 8
	pop rbx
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
	.size slot_holds, . - slot_holds
.endif

.ifndef FROM_C_leonida_page
	.section .text.leonida_page,"ax",@progbits
	.globl leonida_page
	.type leonida_page,@function
leonida_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rax, qword ptr [rip + g_game]
	lea rdx, [rbp - 32]
	mov ecx, 8
	mov ebx, edi
	mov rsi, qword ptr [rax + 656]
	mov qword ptr [rbp - 32], 0
	.byte 0x67,0xe8,0xcc,0x7e,0x05,0x00
	test eax, eax
	je .L48dc1
.L48d78:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L48ed3
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0xfb,0x3e,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L48ed3
	mov edi, ebx
	.byte 0x67,0xe8,0xd3,0x3f,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0xa4,0x40,0x05,0x00
	jmp .L48ed3
.L48dc1:
	mov r15, qword ptr [rbp - 32]
	mov eax, r15d
	and eax, 16383
	cmp eax, 256
	jne .L48ed3
	lea rsi, [rbp - 48]
	mov edi, ebx
	mov qword ptr [rbp - 48], 0
	call mem_map
	mov r14d, 4294967295
	test rax, rax
	je .L48e64
	mov rcx, qword ptr [rbp - 48]
	test rcx, rcx
	je .L48e64
	mov rsi, rax
	mov edx, 7
	mov edi, 1
	mov r9, r15
	add rsi, 16
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L48e20:
	mov r8, qword ptr [rsi - 8]
	cmp r8, r9
	jbe .L48e40
	cmp qword ptr [rsi - 16], r9
	ja .L48e64
	and edx, dword ptr [rsi]
	jmp .L48e43
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L48e40:
	mov r8, r9
.L48e43:
	cmp rdi, rcx
	jae .L48e57
	add rsi, 24
	inc rdi
	mov r9, r8
	cmp r8, r15
	jbe .L48e20
.L48e57:
	cmp r8, r15
	mov r14d, 4294967295
	cmova r14d, edx
.L48e64:
	mov rdi, rax
	call qword ptr [rip + free_ptr]
	xor eax, eax
	test r14d, r14d
	jle .L48ed5
	and r14d, 4
	je .L48ed5
	mov rsi, -256
	add rsi, qword ptr [rbp - 32]
	lea rdx, [rbp - 48]
	mov ecx, 15
	mov edi, ebx
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 41], 0
	mov qword ptr [rbp - 32], rsi
	.byte 0x67,0xe8,0x96,0x7d,0x05,0x00
	test eax, eax
	jne .L48d78
	movabs rax, 6845471434560896855
	movabs rcx, -4395513235338035361
	xor rax, qword ptr [rbp - 48]
	xor rcx, qword ptr [rbp - 41]
	or rcx, rax
	je .L48ee0
.L48ed3:
	xor eax, eax
.L48ed5:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L48ee0:
	mov rax, qword ptr [rip + g_game]
	mov rsi, qword ptr [rbp - 32]
	mov edi, ebx
	mov rdx, qword ptr [rax + 256]
	add rsi, 72
	call slot_holds
	test eax, eax
	je .L48ed3
	mov rax, qword ptr [rip + g_game]
	mov rsi, qword ptr [rbp - 32]
	mov edi, ebx
	mov rdx, qword ptr [rax + 664]
	add rsi, 80
	call slot_holds
	test eax, eax
	je .L48ed3
	mov rax, qword ptr [rbp - 32]
	jmp .L48ed5
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size leonida_page, . - leonida_page
.endif

.ifndef FROM_C_mem_map
	.section .text.mem_map,"ax",@progbits
	.globl mem_map
	.type mem_map,@function
mem_map:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	movabs rax, 60129542145
	mov rbx, rsi
	mov qword ptr [rbp - 64], rax
	mov dword ptr [rbp - 56], 32
	mov dword ptr [rbp - 52], edi
	mov qword ptr [rsi], 0
	mov rax, qword ptr [rip + mem_map_last]
	mov qword ptr [rbp - 40], rax
	test rax, rax
	jne .L48fa4
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 40]
	mov esi, 4
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	xor r14d, r14d
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L49162
	mov rax, qword ptr [rbp - 40]
	test rax, rax
	je .L49162
.L48fa4:
	mov rcx, rax
	shr rcx, 2
	lea r14, [rax + rcx + 8192]
	mov rdi, r14
	mov qword ptr [rbp - 40], r14
	call qword ptr [rip + malloc_ptr]
	mov r15, rax
	test rax, rax
	je .L4901d
	movabs rax, -1085102592571150095
	mov rdx, r14
	mulx rax, rax, rax
	shr rax, 7
	lea rax, [rax + 2*rax]
	lea rdi, [8*rax + 24]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L4901d
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 40]
	mov esi, 4
	mov rdx, r15
	xor r8d, r8d
	xor r9d, r9d
	mov r14, rax
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L49020
	jmp .L490e2
.L4901d:
	xor r14d, r14d
.L49020:
	mov r12, qword ptr [rip + free_ptr]
	mov rdi, r15
	call r12
	mov rdi, r14
	call r12
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 40]
	mov esi, 4
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rbp - 40], 0
	xor r14d, r14d
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L49162
	mov rax, qword ptr [rbp - 40]
	test rax, rax
	je .L49162
	mov rcx, rax
	shr rcx, 2
	lea r14, [rax + rcx + 8192]
	mov rdi, r14
	mov qword ptr [rbp - 40], r14
	call qword ptr [rip + malloc_ptr]
	mov r15, rax
	test rax, rax
	je .L490fa
	movabs rax, -1085102592571150095
	mov rdx, r14
	mulx rax, rax, rax
	shr rax, 7
	lea rax, [rax + 2*rax]
	lea rdi, [8*rax + 24]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L490fa
	lea rdi, [rbp - 64]
	lea rcx, [rbp - 40]
	mov esi, 4
	mov rdx, r15
	xor r8d, r8d
	xor r9d, r9d
	mov r14, rax
	call qword ptr [rip + sysctl_ptr]
	test eax, eax
	jne .L490fd
.L490e2:
	mov rax, qword ptr [rbp - 40]
	mov qword ptr [rip + mem_map_last], rax
	cmp rax, 136
	jae .L4910e
	xor r12d, r12d
	jmp .L49156
.L490fa:
	xor r14d, r14d
.L490fd:
	mov rdi, r15
	call r12
	mov rdi, r14
	call r12
	xor r14d, r14d
	jmp .L49162
.L4910e:
	lea rcx, [r14 + 16]
	xor r12d, r12d
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49120:
	mov esi, dword ptr [r15 + rdx]
	cmp esi, 136
	jl .L49156
	vmovups xmm0, xmmword ptr [r15 + rdx + 8]
	mov edi, dword ptr [r15 + rdx + 56]
	lea r8, [rdx + rsi + 136]
	inc r12
	add rdx, rsi
	vmovups xmmword ptr [rcx - 16], xmm0
	mov dword ptr [rcx], edi
	add rcx, 24
	cmp r8, rax
	jbe .L49120
.L49156:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	mov qword ptr [rbx], r12
.L49162:
	mov rax, r14
	add rsp, 32
	pop rbx
	pop r12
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
	int3
	int3
	int3
	int3
	int3
	.size mem_map, . - mem_map
.endif

.ifndef FROM_C_gate_build
	.section .text.gate_build,"ax",@progbits
	.globl gate_build
	.type gate_build,@function
gate_build:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 328
	mov rax, qword ptr [rip + g_game]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rip + g_gate_count], 0
	vmovdqu ymmword ptr [rip + g_gate_index], ymm0
	vmovdqu ymmword ptr [rip + block_777280], ymm0
	vmovdqu ymmword ptr [rip + block_7772a0], ymm0
	vmovdqu ymmword ptr [rip + block_7772c0], ymm0
	vmovdqu ymmword ptr [rip + block_7772e0], ymm0
	vmovdqu ymmword ptr [rip + block_777300], ymm0
	vmovdqu ymmword ptr [rip + block_777320], ymm0
	vmovdqu ymmword ptr [rip + block_777340], ymm0
	cmp qword ptr [rax + 256], rsi
	jae .L5a2ff
	movabs rcx, -4299145217
	lea rdx, [rsi + rcx]
	sub rdx, qword ptr [rip + g_shift]
	or rcx, 4177920
	cmp rdx, rcx
	jae .L5a317
.L5a2ff:
	lea rdi, [rip + aGateTheNearPag]
	xor eax, eax
	vzeroupper
	call say
	mov eax, 4294967295
	jmp .L5a381
.L5a317:
	vmovdqu ymm0, ymmword ptr [rip + make_gate_code]
	vmovdqu ymm1, ymmword ptr [rip + data_dd351]
	mov rax, qword ptr [rax + 664]
	lea r14, [rsi + 1024]
	mov r15, rsi
	lea rdx, [rbp - 96]
	mov ecx, 64
	mov dword ptr [rbp - 36], 3435973836
	mov dword ptr [rbp - 39], 3435973836
	mov ebx, edi
	mov rsi, r14
	vmovdqu ymmword ptr [rbp - 96], ymm0
	vmovdqu ymmword ptr [rbp - 79], ymm1
	mov dword ptr [rbp - 85], 1009
	mov dword ptr [rbp - 70], 1242
	mov qword ptr [rbp - 47], rax
	vzeroupper
	call mem_write
	test eax, eax
	je .L5a392
.L5a37c:
	mov eax, 1
.L5a381:
	add rsp, 328
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L5a392:
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rbp - 352]
	mov ecx, 64
	mov edi, ebx
	mov rsi, r14
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x80,0x68,0x04,0x00
	test eax, eax
	je .L5a405
.L5a3c4:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5a37c
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0xb3,0x28,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5a37c
	mov edi, ebx
	.byte 0x67,0xe8,0x8f,0x29,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0x60,0x2a,0x04,0x00
	jmp .L5a37c
.L5a405:
	vmovdqu ymm0, ymmword ptr [rbp - 352]
	vmovdqu ymm1, ymmword ptr [rbp - 320]
	mov eax, 1
	vpxor ymm1, ymm1, ymmword ptr [rbp - 64]
	vpxor ymm0, ymm0, ymmword ptr [rbp - 96]
	vpor ymm0, ymm0, ymm1
	vptest ymm0, ymm0
	jne .L5a381
	mov rsi, r15
	lea rdx, [rip + g_gate_index]
	mov ecx, 256
	mov edi, ebx
	add rsi, 2048
	mov r14, rsi
	vzeroupper
	call mem_write
	mov ecx, eax
	mov eax, 1
	test ecx, ecx
	jne .L5a381
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rbp - 352]
	mov ecx, 256
	mov edi, ebx
	mov rsi, r14
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vmovdqu ymmword ptr [rbp - 160], ymm0
	vmovdqu ymmword ptr [rbp - 192], ymm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	vmovdqu ymmword ptr [rbp - 256], ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x80,0x67,0x04,0x00
	test eax, eax
	jne .L5a3c4
	lea rsi, [rip + g_gate_index]
	lea rdi, [rbp - 352]
	mov edx, 256
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	setne al
	jmp .L5a381
	int3
	.size gate_build, . - gate_build
.endif

.ifndef FROM_C_gate_add
	.section .text.gate_add,"ax",@progbits
	.globl gate_add
	.type gate_add,@function
gate_add:
	mov r9d, dword ptr [rip + g_gate_count]
	mov eax, 4294967295
	cmp r9d, 31
	jg .L5a5dc
	mov r10, qword ptr [rip + g_shift]
	lea r11, [r10 + 4194304]
	cmp rcx, r11
	jbe .L5a5dc
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	mov rbx, qword ptr [rip + g_game]
	cmp qword ptr [rbx + 288], rcx
	jbe .L5a5cb
	movsxd r14, edx
	sub ecx, r11d
	lea r15, [rip + g_gate_index]
	shl r14, 5
	mov dword ptr [rbp - 52], ecx
	shr ecx, 4
	lea eax, [r14 + rsi]
	sub eax, r10d
	add eax, 4290773008
	mov dword ptr [rbp - 48], eax
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L5a570:
	movzx r12d, cl
	mov ecx, r12d
	inc ecx
	cmp byte ptr [r12 + r15], 0
	jne .L5a570
	vpbroadcastb ymm0, byte ptr [rip + byte_dc31c]
	add r14, rsi
	inc r9b
	mov r13, rsi
	lea rdx, [rbp - 96]
	mov ecx, 32
	mov ebx, edi
	mov rsi, r14
	mov byte ptr [rbp - 41], r9b
	vmovdqu ymmword ptr [rbp - 96], ymm0
	mov dword ptr [rbp - 80], 9727
	mov word ptr [rbp - 76], 0
	mov qword ptr [rbp - 74], r8
	vzeroupper
	call mem_write
	test eax, eax
	je .L5a5e0
.L5a5c6:
	mov eax, 4294967295
.L5a5cb:
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L5a5dc:
	vzeroupper
	ret
.L5a5e0:
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rbp - 352]
	mov ecx, 32
	mov edi, ebx
	mov rsi, r14
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x3a,0x66,0x04,0x00
	test eax, eax
	je .L5a64b
.L5a60a:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5a5c6
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x6d,0x26,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5a5c6
	mov edi, ebx
	.byte 0x67,0xe8,0x49,0x27,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0x1a,0x28,0x04,0x00
	jmp .L5a5c6
.L5a64b:
	vmovdqu ymm0, ymmword ptr [rbp - 352]
	mov eax, 4294967295
	vpxor ymm0, ymm0, ymmword ptr [rbp - 96]
	vptest ymm0, ymm0
	jne .L5a5cb
	movsxd rax, dword ptr [rip + g_gate_count]
	lea rdx, [rbp - 52]
	mov ecx, 8
	mov edi, ebx
	lea r14, [r13 + 8*rax + 2304]
	mov rsi, r14
	vzeroupper
	call mem_write
	test eax, eax
	jne .L5a5c6
	lea rdx, [rbp - 352]
	mov ecx, 8
	mov edi, ebx
	mov rsi, r14
	mov qword ptr [rbp - 352], 0
	.byte 0x67,0xe8,0x89,0x65,0x04,0x00
	test eax, eax
	jne .L5a60a
	mov rax, qword ptr [rbp - 352]
	cmp rax, qword ptr [rbp - 52]
	jne .L5a5c6
	lea r14, [r13 + r12 + 2048]
	lea rdx, [rbp - 41]
	mov ecx, 1
	mov edi, ebx
	mov rsi, r14
	call mem_write
	test eax, eax
	jne .L5a5c6
	lea rdx, [rbp - 352]
	mov ecx, 1
	mov edi, ebx
	mov rsi, r14
	call mem_read
	test eax, eax
	jne .L5a5c6
	movzx ecx, byte ptr [rbp - 352]
	mov eax, 4294967295
	cmp cl, byte ptr [rbp - 41]
	jne .L5a5cb
	inc dword ptr [rip + g_gate_count]
	xor eax, eax
	mov byte ptr [r12 + r15], cl
	jmp .L5a5cb
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size gate_add, . - gate_add
.endif

.ifndef FROM_C_start_host
	.section .text.start_host,"ax",@progbits
	.globl start_host
	.type start_host,@function
start_host:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2568
	cmp byte ptr [rip + g_only_data], 0
	mov r12, rsi
	lea rax, [rip + aThePadSlot]
	lea rsi, [rip + aDrawHook]
	mov r15d, edi
	lea rdi, [rip + aStepS]
	mov r14, rcx
	mov r13, rdx
	cmovne rsi, rax
	xor eax, eax
	call say
	cmp byte ptr [rip + g_only_data], 1
	jne .L5a868
	mov edi, r15d
	call real_pad_read
	mov qword ptr [rip + g_pad_real], rax
	mov qword ptr [rbp - 2480], rax
	test rax, rax
	je .L5a8cf
	cmp qword ptr [r14 + 400], 0
	je .L5a8cf
	lea rsi, [r12 + 192]
	lea rdx, [rbp - 2480]
	mov ecx, 8
	mov edi, r15d
	call mem_write
	test eax, eax
	jne .L5a8cf
	mov rax, qword ptr [rip + g_game]
	mov rbx, qword ptr [rbp - 2480]
	lea rdx, [rbp - 1456]
	mov ecx, 8
	mov edi, r15d
	mov rsi, qword ptr [rax + 368]
	mov qword ptr [rbp - 1456], 0
	.byte 0x67,0xe8,0x26,0x64,0x04,0x00
	test eax, eax
	je .L5a8e6
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5a8cf
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x51,0x24,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5a8cf
	mov edi, ebx
	.byte 0x67,0xe8,0x29,0x25,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0xfa,0x25,0x04,0x00
	jmp .L5a8cf
.L5a868:
	mov rax, qword ptr [rip + g_game]
	mov ecx, 2147483648
	mov rsi, qword ptr [rax + 264]
	mov rax, qword ptr [rip + g_near]
	sub rax, rsi
	lea rcx, [rax + rcx + 43]
	shr rcx, 32
	jne .L5a8c1
	add eax, 43
	lea rdx, [rbp - 1456]
	mov ecx, 5
	mov edi, r15d
	mov byte ptr [rbp - 1456], -23
	mov dword ptr [rbp - 1455], eax
	call mem_write
	test eax, eax
	je .L5a91a
	lea rdi, [rip + aPatchFailed]
	jmp .L5a8c8
.L5a8c1:
	lea rdi, [rip + aTargetOutOfRea]
.L5a8c8:
	xor eax, eax
	call say
.L5a8cf:
	mov eax, 4294967294
.L5a8d4:
	add rsp, 2568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5a8e6:
	cmp qword ptr [rbp - 1456], rbx
	jne .L5a8cf
	mov rax, qword ptr [rip + g_game]
	mov rdx, qword ptr [r14 + 400]
	mov edi, r15d
	mov rsi, qword ptr [rax + 368]
	add rdx, r12
	call slot_put
	mov ecx, eax
	mov eax, 4294967294
	test ecx, ecx
	jne .L5a8d4
.L5a91a:
	lea rsi, [rip + aLibscesystemse]
	lea rdx, [rbp - 1456]
	mov edi, r15d
	mov dword ptr [rbp - 1456], 0
	.byte 0x67,0xe8,0x75,0x1e,0x04,0x00
	test eax, eax
	jne .L5a96a
	mov esi, dword ptr [rbp - 1456]
	lea rdx, [rip + aScesystemservi]
	mov edi, r15d
	.byte 0x67,0xe8,0x9b,0x11,0x04,0x00
	mov rcx, rax
	xor ebx, ebx
	shr rcx, 47
	cmove rbx, rax
	cmp rax, 2147483647
	ja .L5a96c
.L5a96a:
	xor ebx, ebx
.L5a96c:
	mov rax, qword ptr [rip + g_game]
	mov qword ptr [rip + g_status_real], 0
	lea rdx, [rbp - 1456]
	mov ecx, 8
	mov edi, r15d
	mov rsi, qword ptr [rax + 408]
	mov qword ptr [rbp - 1456], 0
	.byte 0x67,0xe8,0x9b,0x62,0x04,0x00
	mov qword ptr [rbp - 48], r13
	test eax, eax
	je .L5a9f9
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5a9ec
	mov edi, eax
	mov r13d, eax
	.byte 0x67,0xe8,0xc9,0x22,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5a9ec
	mov edi, r13d
	.byte 0x67,0xe8,0xa4,0x23,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r13d
	.byte 0x67,0xe8,0x74,0x24,0x04,0x00
.L5a9ec:
	mov rsi, qword ptr [rbp - 1456]
	mov r13, qword ptr [rbp - 48]
	jmp .L5aa25
.L5a9f9:
	mov rsi, qword ptr [rbp - 1456]
	lea rax, [rsi - 2147483648]
	shr rax, 31
	cmp rax, 65534
	ja .L5aa25
	test rbx, rbx
	je .L5b57d
	cmp rsi, rbx
	je .L5b57d
.L5aa25:
	lea rdi, [rip + aTheQuestionWhe]
	mov rdx, rbx
	xor eax, eax
	call say
.L5aa36:
	mov edi, dword ptr [rip + g_install_lock]
	mov qword ptr [rbp - 80], r14
	test edi, edi
	js .L5aa4a
	call qword ptr [rip + close_ptr]
.L5aa4a:
	lea rsi, [rbp - 1456]
	mov edi, 4
	mov dword ptr [rip + g_install_lock], 4294967295
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1456], 1000
	lea rdi, [rip + aTimeSLluMsAfte]
	lea rsi, [rip + aHookInPlace]
	mulx rdx, rdx, qword ptr [rbp - 1448]
	shr rdx, 18
	add rdx, rax
	sub rdx, qword ptr [rip + g_born]
	xor eax, eax
	call say
	mov qword ptr [rbp - 72], 0
	xor r14d, r14d
	mov rbx, qword ptr [rip + usleep_ptr]
	lea rsi, [r12 + 432]
	lea rcx, [r12 + 192]
	mov qword ptr [rbp - 88], r12
	mov dword ptr [rbp - 64], 0
	mov eax, dword ptr [r13 + 20]
	add eax, dword ptr [r13 + 16]
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 136], rcx
	lea rsi, [r12 + 376]
	lea rcx, [r12 + 256]
	add eax, dword ptr [r13 + 24]
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 144], rcx
	lea rsi, [r12 + 264]
	lea rcx, [r12 + 344]
	mov qword ptr [rip + g_reads], 0
	add eax, dword ptr [rip + data_671c20]
	lea rax, [r12 + 48]
	mov qword ptr [rbp - 104], rsi
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 152], rax
	sete r14b
	xor edx, edx
	xor r13d, r13d
	jmp .L5ab57
.L5ab46:
	mov edx, dword ptr [rbp - 60]
.L5ab49:
	add edx, eax
	cmp edx, 10000
	jae .L5b478
.L5ab57:
	mov rsi, qword ptr [rbp - 152]
	mov dword ptr [rbp - 60], edx
	mov ecx, 8
	mov edi, r15d
	lea rdx, [rbp - 56]
	mov qword ptr [rbp - 56], 0
	.byte 0x67,0xe8,0xc5,0x60,0x04,0x00
	test eax, eax
	jne .L5b3e6
	mov rax, qword ptr [rbp - 56]
	test rax, rax
	je .L5abf0
	cmp dword ptr [rbp - 64], 0
	jne .L5abf0
	mov edi, 4
	lea rsi, [rbp - 1456]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1456], 1000
	lea rdi, [rip + aTimeSLluMsAfte]
	lea rsi, [rip + aFirstDrawingOf]
	mulx rdx, rdx, qword ptr [rbp - 1448]
	shr rdx, 18
	add rdx, rax
	sub rdx, qword ptr [rip + g_born]
	xor eax, eax
	call say
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rbp - 64], 1
.L5abf0:
	cmp rax, 5
	je .L5b478
	test r13d, r13d
	jne .L5ad10
	cmp rax, 6
	jne .L5ad10
	mov rax, qword ptr [rbp - 88]
	mov edi, 4
	lea rsi, [rbp - 1456]
	mov qword ptr [rip + base_glob], rax
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1456], 1000
	lea rdi, [rip + aTheInGamePartI]
	mulx rsi, rsi, qword ptr [rbp - 1448]
	shr rsi, 18
	add rsi, rax
	sub rsi, qword ptr [rip + g_born]
	xor eax, eax
	call say
	mov rax, qword ptr [rbp - 80]
	cmp qword ptr [rax + 104], 0
	je .L5ae13
	test byte ptr [rip + g_only_data], 1
	je .L5ae13
	mov rax, qword ptr [rip + g_game]
	mov r13d, r14d
	mov ecx, 8
	mov edi, r15d
	lea rdx, [rbp - 1456]
	mov rsi, qword ptr [rax + 688]
	mov r14, qword ptr [rax + 696]
	mov qword ptr [rbp - 1456], 0
	.byte 0x67,0xe8,0x88,0x5f,0x04,0x00
	test eax, eax
	je .L5ad4d
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5acff
	mov edi, eax
	mov r12d, eax
	.byte 0x67,0xe8,0xb6,0x1f,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5acff
	mov edi, r12d
	.byte 0x67,0xe8,0x91,0x20,0x04,0x00
	mov edi, r12d
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x61,0x21,0x04,0x00
.L5acff:
	mov r14d, r13d
	jmp .L5adfe
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5ad10:
	test r13d, r13d
	je .L5ad45
	mov edi, r15d
	mov esi, 1
	call watch
	cmp r13d, 1
	je .L5ae20
	cmp r13d, 2
	jne .L5b02f
	mov edi, r15d
	xor esi, esi
	call serve_map
	jmp .L5b029
.L5ad45:
	xor r13d, r13d
	jmp .L5b02f
.L5ad4d:
	cmp qword ptr [rbp - 1456], r14
	mov r14d, r13d
	jne .L5adfe
	mov rsi, qword ptr [rbp - 120]
	mov ecx, 8
	mov edi, r15d
	lea rdx, [rbp - 2480]
	mov qword ptr [rbp - 2480], 0
	.byte 0x67,0xe8,0xbf,0x5e,0x04,0x00
	test eax, eax
	je .L5adc6
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5adfe
	mov edi, eax
	mov r12d, eax
	.byte 0x67,0xe8,0xf1,0x1e,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5adfe
	mov edi, r12d
	.byte 0x67,0xe8,0xcc,0x1f,0x04,0x00
	mov edi, r12d
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x9c,0x20,0x04,0x00
	jmp .L5adfe
.L5adc6:
	mov rdx, qword ptr [rbp - 2480]
	test rdx, rdx
	je .L5adfe
	mov rax, qword ptr [rip + g_game]
	mov edi, r15d
	mov rsi, qword ptr [rax + 688]
	call slot_put
	test eax, eax
	lea rsi, [rip + aNotPossibleNob]
	lea rcx, [rip + aItWillBeKnownW]
	cmove rsi, rcx
	jmp .L5ae05
.L5adfe:
	lea rsi, [rip + aNotPossibleNob]
.L5ae05:
	lea rdi, [rip + aRowsOfTheModsI]
	xor eax, eax
	call say
.L5ae13:
	mov edi, r15d
	mov esi, 1
	call watch
.L5ae20:
	mov edi, 4
	lea rsi, [rbp - 1456]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1456], 1000
	mov r13d, 1
	mulx rcx, rcx, qword ptr [rbp - 1448]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + g_born]
	cmp rcx, 20000
	jb .L5b02f
	cmp dword ptr [rip + g_models_in], 0
	je .L5af5b
	mov edi, r15d
	lea rsi, [rip + aApp0]
	lea rdx, [rbp - 2480]
	lea rcx, [rip + box_folder]
	call box_each
	test eax, eax
	jle .L5aecb
	cmp byte ptr [rbp - 2480], 0
	je .L5aecb
	lea rdi, [rbp - 2480]
	call qword ptr [rip + strlen_ptr]
	mov byte ptr [rbp + rax - 2485], 0
	cmp byte ptr [rbp - 2480], 0
	jne .L5aef1
	jmp .L5af5b
.L5aecb:
	mov edi, r15d
	lea rsi, [rip + data_d2228]
	lea rdx, [rbp - 2480]
	lea rcx, [rip + box_folder]
	call box_each
	cmp byte ptr [rbp - 2480], 0
	je .L5af5b
.L5aef1:
	mov r12d, r14d
	lea r14, [rbp - 1456]
	mov esi, 1300
	lea rdx, [rip + aSS]
	lea rcx, [rbp - 2480]
	lea r8, [rip + aDataLeonidaMod_9]
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	lea rsi, [rbp - 2600]
	mov r14d, r12d
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L5af4d
	movzx eax, word ptr [rbp - 2592]
	and eax, 61440
	movzx eax, ax
	cmp eax, 16384
	je .L5af5b
.L5af4d:
	lea rdi, [rip + aTheModelsWillN]
	xor eax, eax
	call notice
.L5af5b:
	mov edi, r15d
	mov esi, 1
	call serve_map
	cmp byte ptr [rip + g_only_data], 1
	jne .L5af7a
	mov rax, qword ptr [rip + g_pad_real]
	jmp .L5af91
.L5af7a:
	mov rax, qword ptr [rbp - 80]
	cmp qword ptr [rax + 104], 0
	je .L5af8f
	mov edi, r15d
	call real_pad_read
	jmp .L5af91
.L5af8f:
	xor eax, eax
.L5af91:
	mov rsi, qword ptr [rbp - 136]
	mov ecx, 8
	mov edi, r15d
	lea rdx, [rbp - 1456]
	mov qword ptr [rbp - 1456], rax
	mov qword ptr [rbp - 2480], 1
	call mem_write
	test eax, eax
	jne .L5b480
	mov rsi, qword ptr [rbp - 128]
	mov ecx, 8
	mov edi, r15d
	lea rdx, [rbp - 2480]
	call mem_write
	test eax, eax
	jne .L5b480
	mov edi, 4
	lea rsi, [rbp - 1456]
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1456], 1000
	mov edi, r15d
	mulx rdx, rdx, qword ptr [rbp - 1448]
	mov rsi, qword ptr [rbp - 88]
	shr rdx, 18
	add rdx, rax
	call watch_begin
.L5b029:
	mov r13d, 2
.L5b02f:
	cmp qword ptr [rbp - 56], 3
	jne .L5b280
	test r14d, r14d
	jne .L5b280
	mov rsi, qword ptr [rbp - 144]
	mov ecx, 8
	mov edi, r15d
	lea rdx, [rbp - 2480]
	mov qword ptr [rbp - 1456], 1
	mov qword ptr [rbp - 2480], 0
	.byte 0x67,0xe8,0xcb,0x5b,0x04,0x00
	test eax, eax
	je .L5b0cb
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	mov r14d, 4294967295
	je .L5b280
	mov edi, eax
	mov r12d, eax
	.byte 0x67,0xe8,0xf3,0x1b,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5b280
	mov edi, r12d
	.byte 0x67,0xe8,0xca,0x1c,0x04,0x00
	mov edi, r12d
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0x9a,0x1d,0x04,0x00
	jmp .L5b280
.L5b0cb:
	mov rsi, qword ptr [rbp - 2480]
	test rsi, rsi
	je .L5b271
	mov rax, qword ptr [rbp - 48]
	mov ecx, dword ptr [rax + 16]
	test rcx, rcx
	je .L5b104
	mov rax, qword ptr [rbp - 48]
	mov edi, r15d
	mov rdx, qword ptr [rax]
	call mem_write
	mov r14d, 4294967295
	test eax, eax
	jne .L5b280
.L5b104:
	mov rax, qword ptr [rbp - 48]
	mov ecx, dword ptr [rax + 20]
	test rcx, rcx
	je .L5b14c
	mov rax, qword ptr [rbp - 48]
	mov edi, r15d
	lea rdx, [rip + g_index]
	mov esi, dword ptr [rax + 16]
	movabs rax, 8589934576
	add rsi, 15
	and rsi, rax
	add rsi, qword ptr [rbp - 2480]
	call mem_write
	mov r14d, 4294967295
	test eax, eax
	jne .L5b280
.L5b14c:
	mov rax, qword ptr [rbp - 48]
	mov ecx, dword ptr [rax + 24]
	test rcx, rcx
	je .L5b1a6
	mov rdi, qword ptr [rbp - 48]
	movabs rsi, 8589934576
	mov eax, dword ptr [rdi + 16]
	mov edx, dword ptr [rdi + 20]
	add rax, 15
	and rax, rsi
	lea rsi, [rdx + rax + 63]
	movabs rax, 17179869120
	mov rdx, qword ptr [rdi + 8]
	mov edi, r15d
	and rsi, rax
	add rsi, qword ptr [rbp - 2480]
	call mem_write
	mov r14d, 4294967295
	test eax, eax
	jne .L5b280
.L5b1a6:
	mov ecx, dword ptr [rip + data_671c20]
	test rcx, rcx
	je .L5b213
	mov rsi, qword ptr [rbp - 48]
	movabs rdi, 8589934576
	movabs r8, 17179869120
	mov eax, dword ptr [rsi + 16]
	mov edx, dword ptr [rsi + 20]
	mov esi, dword ptr [rsi + 28]
	add rax, 15
	and rax, rdi
	mov edi, r15d
	lea rax, [rdx + rax + 63]
	mov rdx, qword ptr [rip + g_disk]
	and rax, r8
	lea rsi, [rsi + rax + 63]
	movabs rax, 34359738304
	and rsi, rax
	add rsi, qword ptr [rbp - 2480]
	call mem_write
	mov r14d, 4294967295
	test eax, eax
	jne .L5b280
.L5b213:
	mov rsi, qword ptr [rbp - 104]
	mov ecx, 8
	mov edi, r15d
	lea rdx, [rbp - 1456]
	call mem_write
	mov r14d, 4294967295
	test eax, eax
	jne .L5b280
	lea rdi, [rip + aDataDelivered]
	call tell_time
	mov rax, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 2480]
	lea rdi, [rip + aDataUBytesAt0x]
	mov esi, dword ptr [rax + 20]
	add esi, dword ptr [rax + 16]
	add esi, dword ptr [rax + 24]
	xor eax, eax
	add esi, dword ptr [rip + data_671c20]
	call say
	mov r14d, 1
	jmp .L5b280
.L5b271:
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5b280:
	test r14d, r14d
	js .L5b46a
	mov rsi, qword ptr [rbp - 104]
	mov ecx, 8
	mov edi, r15d
	lea rdx, [rbp - 72]
	mov qword ptr [rbp - 72], 0
	.byte 0x67,0xe8,0x99,0x59,0x04,0x00
	test eax, eax
	jne .L5b42e
	mov dword ptr [rbp - 92], r14d
	mov r14d, 4294967293
	jmp .L5b2f9
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L5b2c0:
	mov qword ptr [rip + g_reads], 0
	xor esi, esi
.L5b2cd:
	mov edi, r15d
	call serve_reads
	mov edi, r15d
	xor esi, esi
	call watch
	call kernel_rest
	mov edi, 3000
	call rbx
	add r14d, 3
	cmp r14d, 47
	jae .L5b390
.L5b2f9:
	mov rsi, qword ptr [rip + g_reads]
	test rsi, rsi
	jne .L5b2cd
	cmp qword ptr [rbp - 72], 2
	jne .L5b2cd
	mov rsi, qword ptr [rbp - 112]
	mov ecx, 8
	mov edi, r15d
	lea rdx, [rip + g_reads]
	mov qword ptr [rip + g_reads], 0
	.byte 0x67,0xe8,0x10,0x59,0x04,0x00
	test eax, eax
	je .L5b380
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5b2c0
	mov edi, eax
	mov r12d, eax
	.byte 0x67,0xe8,0x3e,0x19,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5b2c0
	mov edi, r12d
	.byte 0x67,0xe8,0x15,0x1a,0x04,0x00
	mov edi, r12d
	lea rsi, [rip + data_6b2f10]
	.byte 0x67,0xe8,0xe5,0x1a,0x04,0x00
	jmp .L5b2c0
.L5b380:
	mov rsi, qword ptr [rip + g_reads]
	jmp .L5b2cd
	.byte 0x0f,0x1f,0x40,0x00
.L5b390:
	mov r14d, dword ptr [rbp - 92]
	xor eax, eax
	cmp r13d, 2
	je .L5ab46
	mov rcx, qword ptr [rbp - 56]
	test rcx, rcx
	je .L5ab46
	mov edx, dword ptr [rbp - 60]
	cmp rcx, 6
	je .L5ab49
	mov rax, qword ptr [rbp - 72]
	xor rcx, 3
	mov esi, 50
	xor rax, 1
	or rax, rcx
	mov eax, 50
	mov ecx, 0
	cmove eax, ecx
	test r14d, r14d
	cmove eax, esi
	jmp .L5ab49
.L5b3e6:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5b422
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x91,0x18,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5b422
	mov edi, ebx
	.byte 0x67,0xe8,0x6d,0x19,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0x3e,0x1a,0x04,0x00
.L5b422:
	lea rdi, [rip + aTheGameClosedD]
	jmp .L5a8c8
.L5b42e:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5b46a
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x49,0x18,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5b46a
	mov edi, ebx
	.byte 0x67,0xe8,0x25,0x19,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0xf6,0x19,0x04,0x00
.L5b46a:
	lea rdi, [rip + aCouldNotHandTh]
	xor eax, eax
	call say
.L5b478:
	cmp r13d, 2
	je .L5b48e
	jmp .L5b49b
.L5b480:
	lea rdi, [rip + aCouldNotStartT]
	xor eax, eax
	call say
.L5b48e:
	mov edi, r15d
	mov esi, 1
	call watch
.L5b49b:
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rip + aStartStageLluO]
	mov edx, 5
	xor eax, eax
	call say
	cmp qword ptr [rbp - 56], 5
	jne .L5b53f
	cmp qword ptr [rip + g_reads], 0
	jne .L5b53f
	cmp dword ptr [rip + data_671c20], 0
	je .L5b53f
	mov rsi, qword ptr [rbp - 112]
	lea rdx, [rip + g_reads]
	mov ecx, 8
	mov edi, r15d
	mov qword ptr [rip + g_reads], 0
	.byte 0x67,0xe8,0x4c,0x57,0x04,0x00
	test eax, eax
	je .L5b53f
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5b534
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x7f,0x17,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5b534
	mov edi, ebx
	.byte 0x67,0xe8,0x5b,0x18,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0x2c,0x19,0x04,0x00
.L5b534:
	mov qword ptr [rip + g_reads], 0
.L5b53f:
	cmp qword ptr [rbp - 56], 5
	mov eax, 0
	je .L5a8d4
	lea rdi, [rip + aStartNotFinish]
	xor eax, eax
	call say
	mov rsi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 80]
	mov edi, r15d
	mov qword ptr [rip + base_glob], 0
	call unpatch_frame
	jmp .L5a8cf
.L5b57d:
	lea rsi, [r12 + 480]
	lea rdx, [rbp - 1456]
	mov ecx, 8
	mov edi, r15d
	call mem_write
	test eax, eax
	jne .L5b5c1
	mov rax, qword ptr [rip + g_game]
	mov rdx, qword ptr [r14 + 472]
	mov edi, r15d
	mov rsi, qword ptr [rax + 408]
	add rdx, r12
	call slot_put
	test eax, eax
	je .L5b5d4
.L5b5c1:
	lea rdi, [rip + aTheQuestionWhe_0]
.L5b5c8:
	xor eax, eax
	call say
	jmp .L5aa36
.L5b5d4:
	mov rax, qword ptr [rbp - 1456]
	lea rdi, [rip + aTheQuestionWhe_1]
	mov qword ptr [rip + g_status_real], rax
	jmp .L5b5c8
	int3
	int3
	int3
	int3
	int3
	.size start_host, . - start_host
.endif

.ifndef FROM_C_unpatch_frame
	.section .text.unpatch_frame,"ax",@progbits
	.globl unpatch_frame
	.type unpatch_frame,@function
unpatch_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	cmp qword ptr [rip + g_status_real], 0
	mov r15, rdx
	mov r14, rsi
	mov ebx, edi
	je .L5b6bf
	mov rax, qword ptr [rip + g_game]
	mov r12, qword ptr [r15 + 472]
	lea rdx, [rbp - 40]
	mov ecx, 8
	mov edi, ebx
	mov rsi, qword ptr [rax + 408]
	mov qword ptr [rbp - 40], 0
	.byte 0x67,0xe8,0xfd,0x55,0x04,0x00
	test eax, eax
	je .L5b688
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5b6bf
	mov edi, eax
	mov r12d, eax
	.byte 0x67,0xe8,0x2f,0x16,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5b6bf
	mov edi, r12d
	.byte 0x67,0xe8,0x0a,0x17,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r12d
	.byte 0x67,0xe8,0xda,0x17,0x04,0x00
	jmp .L5b6bf
.L5b688:
	add r12, r14
	cmp qword ptr [rbp - 40], r12
	jne .L5b6bf
	mov rax, qword ptr [rip + g_game]
	mov rdx, qword ptr [rip + g_status_real]
	mov edi, ebx
	mov rsi, qword ptr [rax + 408]
	call slot_put
	test eax, eax
	je .L5b6bf
	lea rdi, [rip + aCouldNotGiveTh]
	xor eax, eax
	call say
.L5b6bf:
	cmp byte ptr [rip + g_only_data], 1
	jne .L5b74c
	mov r12, qword ptr [rip + g_pad_real]
	test r12, r12
	je .L5b77f
	mov rax, qword ptr [rip + g_game]
	mov r15, qword ptr [r15 + 400]
	lea rdx, [rbp - 40]
	mov ecx, 8
	mov edi, ebx
	mov rsi, qword ptr [rax + 368]
	mov qword ptr [rbp - 40], 0
	.byte 0x67,0xe8,0x36,0x55,0x04,0x00
	test eax, eax
	je .L5b78c
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5b77f
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x69,0x15,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5b77f
	mov edi, ebx
	.byte 0x67,0xe8,0x45,0x16,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0x16,0x17,0x04,0x00
	jmp .L5b77f
.L5b74c:
	mov rdx, qword ptr [rip + g_game]
	mov ecx, 6
	mov edi, ebx
	mov rsi, qword ptr [rdx + 264]
	add rdx, 272
	call mem_write
	test eax, eax
	je .L5b77f
	lea rdi, [rip + aCouldNotTakeTh]
.L5b778:
	xor eax, eax
	call say
.L5b77f:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L5b78c:
	add r15, r14
	cmp qword ptr [rbp - 40], r15
	jne .L5b77f
	mov rax, qword ptr [rip + g_game]
	mov edi, ebx
	mov rdx, r12
	mov rsi, qword ptr [rax + 368]
	call slot_put
	test eax, eax
	je .L5b77f
	lea rdi, [rip + aCouldNotGiveTh_0]
	jmp .L5b778
	int3
	int3
	int3
	int3
	int3
	int3
	.size unpatch_frame, . - unpatch_frame
.endif

.ifndef FROM_C_mem_make_executable
	.section .text.mem_make_executable,"ax",@progbits
	.globl mem_make_executable
	.type mem_make_executable,@function
mem_make_executable:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	lea rax, [rip + data_664578]
	mov r12, qword ptr [rip + free_ptr]
	mov r13, qword ptr [rip + usleep_ptr]
	add rdx, rsi
	mov r14d, edi
	xor ecx, ecx
	lea r15, [rbp - 72]
	xor ebx, ebx
	mov qword ptr [rbp - 80], rsi
	mov dword ptr [rbp - 44], edi
	mov qword ptr [rbp - 64], rdx
	mov rax, qword ptr [rax]
	add rax, -12
	mov qword ptr [rbp - 136], rax
	nop dword ptr [rax]
.L5c260:
	mov edi, r14d
	mov rsi, r15
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 72], 0
	call mem_map
	test rax, rax
	je .L5c4a0
	mov rdx, qword ptr [rbp - 72]
	test rdx, rdx
	je .L5c400
	mov rcx, qword ptr [rbp - 80]
	mov r15, rax
	mov rsi, rdx
	mov qword ptr [rbp - 56], rbx
	mov bl, 1
	mov r14d, 1
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 112], rdx
	neg rsi
	add r15, 8
	mov qword ptr [rbp - 104], rsi
	jmp .L5c31c
.L5c2bb:
	mov edi, dword ptr [rbp - 44]
	or r13d, 4
	mov edx, 1
	mov rsi, r12
	mov ecx, r13d
	.byte 0x67,0xe8,0xcd,0x13,0x04,0x00
	test eax, eax
	jne .L5c3d0
	mov edx, dword ptr [rbp - 84]
	lea rdi, [rip + aRightsAt0xLlx0]
	mov rsi, r12
	mov ecx, r13d
	xor eax, eax
	call say
	mov rsi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 80]
	.byte 0x66,0x90
.L5c300:
	cmp r14, rdx
	lea rax, [rsi + r14 + 1]
	setb bl
	add r15, 24
	inc r14
	cmp rax, 1
	je .L5c3d0
.L5c31c:
	cmp qword ptr [r15], rcx
	jbe .L5c300
	mov r12, qword ptr [r15 - 8]
	cmp r12, qword ptr [rbp - 64]
	jae .L5c300
	mov edi, dword ptr [rbp - 44]
	cmp r12, rcx
	mov edx, 1
	cmovbe r12, rcx
	mov rsi, r12
	.byte 0x67,0xe8,0x2d,0x12,0x04,0x00
	test eax, eax
	js .L5c3d0
	mov rcx, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 104]
	mov r13d, eax
	test al, 4
	jne .L5c300
	mov edi, dword ptr [rbp - 44]
	mov dword ptr [rbp - 84], eax
	call page_tables
	test rax, rax
	je .L5c3bf
	mov rdi, qword ptr [rip + g_record]
	test rdi, rdi
	je .L5c3bf
	add rdi, qword ptr [rbp - 136]
	mov edx, 16
	lea rsi, [rbp - 128]
	.byte 0x67,0xe8,0x90,0xf9,0x03,0x00
	test eax, eax
	jne .L5c3bf
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [rbp - 116], eax
	jne .L5c3bf
	cmp dword ptr [rip + g_record_odd], 0
	jne .L5c2bb
	cmp dword ptr [rbp - 120], 1
	jne .L5c3bf
	mov eax, dword ptr [rbp - 128]
	mov ecx, 8192
	and eax, ecx
	je .L5c2bb
.L5c3bf:
	mov r14d, dword ptr [rbp - 44]
	cmp dword ptr [rip + game_alive_told], r14d
	jne .L5c4d6
.L5c3d0:
	mov rdi, qword ptr [rbp - 96]
	mov r12, qword ptr [rip + free_ptr]
	call r12
	mov r14d, dword ptr [rbp - 44]
.L5c3e2:
	test bl, 1
	mov r13, qword ptr [rip + usleep_ptr]
	mov rbx, qword ptr [rbp - 56]
	lea r15, [rbp - 72]
	jne .L5c4a0
	jmp .L5c406
	.byte 0x0f,0x1f,0x40,0x00
.L5c400:
	mov rdi, rax
	call r12
.L5c406:
	mov edi, r14d
	mov rsi, r15
	call mem_map
	test rax, rax
	je .L5c4a0
	mov r8, qword ptr [rbp - 80]
	mov rdi, rax
	cmp qword ptr [rbp - 64], r8
	jbe .L5c4c8
	mov rax, qword ptr [rbp - 72]
	test rax, rax
	je .L5c4c8
	mov rcx, rdi
	mov qword ptr [rbp - 56], rbx
	mov ebx, 7
	mov edx, 1
	add rcx, 16
	jmp .L5c468
	nop
.L5c450:
	mov rsi, r8
	cmp rdx, rax
	jae .L5c47e
.L5c458:
	add rcx, 24
	inc rdx
	mov r8, rsi
	cmp rsi, qword ptr [rbp - 64]
	jae .L5c47e
.L5c468:
	mov rsi, qword ptr [rcx - 8]
	cmp rsi, r8
	jbe .L5c450
	cmp qword ptr [rcx - 16], r8
	ja .L5c4d0
	and ebx, dword ptr [rcx]
	cmp rdx, rax
	jb .L5c458
.L5c47e:
	cmp rsi, qword ptr [rbp - 64]
	jb .L5c4d0
	call r12
	cmp ebx, 7
	mov rbx, qword ptr [rbp - 56]
	jne .L5c4a5
	jmp .L5c504
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5c4a0:
	xor edi, edi
.L5c4a2:
	call r12
.L5c4a5:
	call kernel_rest
	mov edi, 5000
	call r13
	cmp ebx, 19
	lea eax, [rbx + 1]
	setae cl
	mov ebx, eax
	cmp eax, 20
	jne .L5c260
	jmp .L5c50b
.L5c4c8:
	cmp qword ptr [rbp - 64], r8
	ja .L5c4a2
	jmp .L5c4fe
.L5c4d0:
	mov rbx, qword ptr [rbp - 56]
	jmp .L5c4a2
.L5c4d6:
	lea rdi, [rip + aTheGameIsClosi]
	xor eax, eax
	mov dword ptr [rip + game_alive_told], r14d
	call say
	mov rdi, qword ptr [rbp - 96]
	mov r12, qword ptr [rip + free_ptr]
	call r12
	jmp .L5c3e2
.L5c4fe:
	call qword ptr [rip + free_ptr]
.L5c504:
	mov rcx, qword ptr [rbp - 144]
.L5c50b:
	movzx eax, cl
	and eax, 1
	neg eax
	add rsp, 104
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
	int3
	int3
	int3
	int3
	int3
	.size mem_make_executable, . - mem_make_executable
.endif

.ifndef FROM_C_page_set_execute
	.section .text.page_set_execute,"ax",@progbits
	.globl page_set_execute
	.type page_set_execute,@function
page_set_execute:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdx
	mov qword ptr [rbp - 72], rsi
	add rbx, rsi
	cmp rbx, rsi
	jbe .L5c82d
	lea rax, [rip + data_664578]
	mov r14, qword ptr [rbp - 72]
	mov r15d, edi
	mov rax, qword ptr [rax]
	mov qword ptr [rbp - 80], rax
	jmp .L5c5b1
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L5c570:
	add r12, 7
	mov edx, 1
	lea rdi, [rbp - 41]
	mov rsi, r12
	.byte 0x67,0xe8,0xaa,0xf5,0x03,0x00
	test eax, eax
	jne .L5c892
.L5c58e:
	mov eax, 1
	shlx rax, rax, r13
	lea rcx, [rax - 1]
	add rax, r14
	and rcx, r14
	sub rax, rcx
	mov r14, rax
	cmp rax, rbx
	jae .L5c82d
.L5c5b1:
	mov edi, r15d
	mov qword ptr [rbp - 64], 0
	mov qword ptr [rip + g_page_marks], 0
	call page_tables
	mov r13d, 12
	test rax, rax
	je .L5c610
	mov ecx, 2343
	mov edx, 8
	lea rsi, [rbp - 64]
	bextr rcx, r14, rcx
	lea r12, [rax + 8*rcx]
	mov rdi, r12
	.byte 0x67,0xe8,0x29,0xf7,0x03,0x00
	test eax, eax
	jne .L5c607
	mov rax, qword ptr [rbp - 64]
	test al, 1
	jne .L5c6b8
.L5c607:
	mov r13d, 39
	jmp .L5c613
	nop
.L5c610:
	xor r12d, r12d
.L5c613:
	xor eax, eax
.L5c615:
	test rax, rax
	je .L5c881
	cmp dword ptr [rip + g_proven], r15d
	jne .L5c881
	mov rcx, rax
	shr rcx, 56
	and cl, 127
	mov byte ptr [rbp - 41], cl
	test rax, rax
	jns .L5c58e
	mov edi, r15d
	call page_tables
	test rax, rax
	je .L5c861
	mov rax, qword ptr [rip + g_record]
	test rax, rax
	je .L5c861
	mov rcx, qword ptr [rbp - 80]
	mov edx, 16
	lea rsi, [rbp - 64]
	lea rdi, [rax + rcx - 12]
	.byte 0x67,0xe8,0xa6,0xf6,0x03,0x00
	test eax, eax
	jne .L5c861
	cmp dword ptr [rbp - 52], r15d
	jne .L5c861
	cmp dword ptr [rip + g_record_odd], 0
	jne .L5c570
	cmp dword ptr [rbp - 56], 1
	jne .L5c861
	mov eax, dword ptr [rbp - 64]
	mov ecx, 8192
	and eax, ecx
	je .L5c570
	jmp .L5c861
.L5c6b8:
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	test al, al
	js .L5c721
	lea rdx, [rip + data_7c7590]
	movabs rcx, 4503599627366400
	lea rsi, [rbp - 64]
	and rax, rcx
	mov ecx, 2334
	bextr rcx, r14, rcx
	add rax, qword ptr [rdx]
	mov edx, 8
	lea r12, [rax + 8*rcx]
	mov rdi, r12
	.byte 0x67,0xe8,0x16,0xf6,0x03,0x00
	test eax, eax
	jne .L5c716
	mov rax, qword ptr [rbp - 64]
	test al, 1
	jne .L5c72c
.L5c716:
	mov r13d, 30
	jmp .L5c613
.L5c721:
	mov r13d, 39
	jmp .L5c615
.L5c72c:
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	test al, al
	js .L5c795
	movabs rcx, 4503599627366400
	mov edx, 8
	lea rsi, [rbp - 64]
	and rax, rcx
	lea rcx, [rip + data_7c7590]
	add rax, qword ptr [rcx]
	mov ecx, 2325
	bextr ecx, r14d, ecx
	lea r12, [rax + 8*rcx]
	mov rdi, r12
	.byte 0x67,0xe8,0xa2,0xf5,0x03,0x00
	test eax, eax
	jne .L5c78a
	mov rax, qword ptr [rbp - 64]
	test al, 1
	jne .L5c7a0
.L5c78a:
	mov r13d, 21
	jmp .L5c613
.L5c795:
	mov r13d, 30
	jmp .L5c615
.L5c7a0:
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	test al, al
	js .L5c822
	movabs rcx, 4503599627366400
	mov edx, 8
	lea rsi, [rbp - 64]
	and rax, rcx
	lea rcx, [rip + data_7c7590]
	add rax, qword ptr [rcx]
	mov ecx, 2316
	bextr ecx, r14d, ecx
	lea r12, [rax + 8*rcx]
	mov rdi, r12
	.byte 0x67,0xe8,0x2e,0xf5,0x03,0x00
	test eax, eax
	jne .L5c613
	mov rax, qword ptr [rbp - 64]
	test al, 1
	je .L5c613
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	jmp .L5c615
.L5c822:
	mov r13d, 21
	jmp .L5c615
.L5c82d:
	movsxd rcx, dword ptr [rip + g_ours_count]
	xor eax, eax
	cmp rcx, 15
	jg .L5c897
	mov rdi, qword ptr [rbp - 72]
	mov rdx, rcx
	inc ecx
	lea rsi, [rip + data_6b5bf0]
	shl rdx, 4
	mov dword ptr [rip + g_ours_count], ecx
	mov qword ptr [rdx + rsi], rdi
	mov qword ptr [rdx + rsi + 8], rbx
	jmp .L5c897
.L5c861:
	cmp dword ptr [rip + game_alive_told], r15d
	je .L5c892
	lea rdi, [rip + aTheGameIsClosi]
	xor eax, eax
	mov dword ptr [rip + game_alive_told], r15d
	call say
	jmp .L5c892
.L5c881:
	lea rdi, [rip + a0xLlxItsPageEn]
	mov rsi, r14
	xor eax, eax
	call say
.L5c892:
	mov eax, 4294967295
.L5c897:
	add rsp, 40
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
	int3
	.size page_set_execute, . - page_set_execute
.endif

.ifndef FROM_C_ask_block
	.section .text.ask_block,"ax",@progbits
	.globl ask_block
	.type ask_block,@function
ask_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	vxorps xmm0, xmm0, xmm0
	lea rax, [rcx + 16384]
	mov r14, rcx
	mov rbx, rdx
	mov r13, r8
	mov qword ptr [rbp - 48], 0
	lea rdx, [rbp - 192]
	lea rcx, [rbp - 112]
	mov r12, r9
	mov r15, rdi
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	mov qword ptr [rbp - 192], rax
	mov qword ptr [r8], 0
	vxorps xmm0, xmm0, xmm0
	lea r8, [rbp - 48]
	mov qword ptr [rbp - 96], 0
	vmovaps xmmword ptr [rbp - 112], xmm0
	vzeroupper
	call borrow_ask
	test eax, eax
	jne .L5cbd8
	mov rax, qword ptr [rbp - 48]
	movabs rdx, 140737488355327
	lea rcx, [rax - 1]
	cmp rcx, rdx
	jae .L5cbc0
	mov qword ptr [r13], rax
	add rax, 16383
	movabs r12, 281474976694272
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 112]
	lea rcx, [rbp - 144]
	lea r8, [rbp - 56]
	mov rdi, r15
	mov rsi, rbx
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 128], 0
	and r12, rax
	vmovaps xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 112], r12
	mov qword ptr [rbp - 104], 0
	mov qword ptr [rbp - 96], r14
	vmovups xmmword ptr [rbp - 88], xmm0
	mov qword ptr [rbp - 72], 0
	call borrow_ask
	xor edx, edx
	cmp qword ptr [rbp - 56], r12
	mov ecx, eax
	mov rax, r12
	cmovne rax, rdx
	test ecx, ecx
	cmovne rax, rdx
	jmp .L5cbda
.L5cbc0:
	shr r14, 10
	lea rdi, [rip + aMemoryTheGameD]
	mov rdx, r12
	xor eax, eax
	mov rsi, r14
	call say
.L5cbd8:
	xor eax, eax
.L5cbda:
	add rsp, 152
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
	.size ask_block, . - ask_block
.endif

.ifndef FROM_C_real_pad_read
	.section .text.real_pad_read,"ax",@progbits
	.globl real_pad_read
	.type real_pad_read,@function
real_pad_read:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rax, qword ptr [rip + g_game]
	lea rdx, [rbp - 48]
	mov ecx, 8
	mov ebx, edi
	mov rsi, qword ptr [rax + 368]
	mov qword ptr [rbp - 48], 0
	.byte 0x67,0xe8,0x28,0x3c,0x04,0x00
	test eax, eax
	je .L5d07f
.L5d01c:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5d058
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x5b,0xfc,0x03,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5d058
	mov edi, ebx
	.byte 0x67,0xe8,0x37,0xfd,0x03,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0x08,0xfe,0x03,0x00
.L5d058:
	mov rsi, qword ptr [rbp - 48]
	lea rdi, [rip + aOddPadSlot0xLl]
	xor eax, eax
	xor r13d, r13d
	call say
.L5d06d:
	mov rax, r13
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5d07f:
	lea r12, [rbp - 128]
	xor r15d, r15d
	jmp .L5d0e2
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5d090:
	mov rsi, qword ptr [rbp - 48]
	lea rdi, [rip + aThePadSlotHold]
	xor eax, eax
	call say
.L5d0a2:
	call kernel_rest
	mov edi, 50000
	call qword ptr [rip + usleep_ptr]
	mov rax, qword ptr [rip + g_game]
	mov ecx, 8
	mov edi, ebx
	lea rdx, [rbp - 48]
	add r15d, 50
	mov rsi, qword ptr [rax + 368]
	mov qword ptr [rbp - 48], 0
	call r14
	test eax, eax
	jne .L5d01c
.L5d0e2:
	mov r13, qword ptr [rbp - 48]
	mov rax, r13
	shr rax, 47
	jne .L5d058
	mov eax, 2147483648
	cmp r13, rax
	jae .L5d06d
	mov edi, ebx
	mov rsi, r12
	mov qword ptr [rbp - 128], 0
	mov r14, r12
	call mem_map
	mov r12d, 4294967295
	test rax, rax
	je .L5d185
	mov rcx, qword ptr [rbp - 128]
	test rcx, rcx
	je .L5d185
	lea rsi, [rax + 16]
	mov edx, 7
	mov edi, 1
	mov r9, r13
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L5d140:
	mov r8, qword ptr [rsi - 8]
	cmp r8, r9
	jbe .L5d160
	cmp qword ptr [rsi - 16], r9
	ja .L5d185
	and edx, dword ptr [rsi]
	cmp rdi, rcx
	jb .L5d168
	jmp .L5d177
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5d160:
	mov r8, r9
	cmp rdi, rcx
	jae .L5d177
.L5d168:
	add rsi, 24
	inc rdi
	mov r9, r8
	cmp r8, r13
	jbe .L5d140
.L5d177:
	cmp r8, r13
	mov ecx, 4294967295
	cmovbe edx, ecx
	mov r12d, edx
.L5d185:
	mov rdi, rax
	call qword ptr [rip + free_ptr]
	test r12d, r12d
	mov r13, qword ptr [rbp - 48]
	setg al
	and r12d, 4
	shr r12d, 2
	and r12b, al
	cmp r12b, 1
	jne .L5d225
	mov eax, 2147483648
	cmp r13, rax
	jae .L5d225
	mov r12, r14
	mov rdx, r14
	lea r14, [rip + mdbg_copyout]
	vxorps xmm0, xmm0, xmm0
	mov ecx, 76
	mov edi, ebx
	mov rsi, r13
	vmovups ymmword ptr [rbp - 84], ymm0
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	vzeroupper
	call r14
	test eax, eax
	jne .L5d230
	movzx edx, word ptr [rbp - 124]
	mov eax, dword ptr [rbp - 128]
	mov ecx, 1213618003
	xor eax, ecx
	xor edx, 7565
	or edx, eax
	jne .L5d26c
	movzx eax, word ptr [rbp - 58]
	cmp eax, 9727
	jne .L5d26c
	test r15d, r15d
	je .L5d090
	cmp r15d, 4999
	jbe .L5d0a2
	jmp .L5d058
.L5d225:
	test r12b, r12b
	je .L5d058
	jmp .L5d270
.L5d230:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5d26c
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x47,0xfa,0x03,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5d26c
	mov edi, ebx
	.byte 0x67,0xe8,0x23,0xfb,0x03,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0xf4,0xfb,0x03,0x00
.L5d26c:
	mov r13, qword ptr [rbp - 48]
.L5d270:
	mov eax, 2147483648
	cmp r13, rax
	jae .L5d06d
	lea rdi, [rip + aAnotherProgram_0]
	xor eax, eax
	call say
	mov r13, qword ptr [rbp - 48]
	jmp .L5d06d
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
	.size real_pad_read, . - real_pad_read
.endif

.ifndef FROM_C_slot_put
	.section .text.slot_put,"ax",@progbits
	.globl slot_put
	.type slot_put,@function
slot_put:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 32], rdx
	lea rdx, [rbp - 32]
	mov ecx, 8
	mov rbx, rsi
	mov r14d, edi
	call mem_write
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L5d869
	mov r15, qword ptr [rbp - 32]
	lea rdx, [rbp - 40]
	mov ecx, 8
	mov edi, r14d
	mov rsi, rbx
	mov qword ptr [rbp - 40], 0
	.byte 0x67,0xe8,0x2f,0x34,0x04,0x00
	mov ebx, eax
	test eax, eax
	je .L5d856
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5d856
	mov edi, eax
	mov r14d, eax
	.byte 0x67,0xe8,0x5f,0xf4,0x03,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5d856
	mov edi, r14d
	.byte 0x67,0xe8,0x3a,0xf5,0x03,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r14d
	.byte 0x67,0xe8,0x0a,0xf6,0x03,0x00
.L5d856:
	test ebx, ebx
	setne al
	cmp qword ptr [rbp - 40], r15
	setne cl
	or cl, al
	movzx eax, cl
	neg eax
.L5d869:
	add rsp, 24
	pop rbx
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
	int3
	int3
	int3
	.size slot_put, . - slot_put
.endif

.ifndef FROM_C_mount
	.section .text.mount,"ax",@progbits
	.globl mount
	.type mount,@function
mount:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movsxd rdx, edx
	xor ebx, ebx
	mov eax, 21
	mov r10, rcx
	xor r8d, r8d
	xor r9d, r9d
	syscall
	setae cl
	mov r14, rax
	neg r14
	test cl, cl
	cmovne r14, rax
	test r14, r14
	jns .L5d971
	neg r14d
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], r14d
	mov ebx, 4294967295
.L5d971:
	mov eax, ebx
	pop rbx
	pop r14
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
	.size mount, . - mount
.endif

.ifndef FROM_C_nmount
	.section .text.nmount,"ax",@progbits
	.globl nmount
	.type nmount,@function
nmount:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov esi, esi
	movsxd rdx, edx
	xor ebx, ebx
	mov eax, 378
	xor r10d, r10d
	xor r8d, r8d
	xor r9d, r9d
	syscall
	setae cl
	mov r14, rax
	neg r14
	test cl, cl
	cmovne r14, rax
	test r14, r14
	jns .L5d9c3
	neg r14d
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], r14d
	mov ebx, 4294967295
.L5d9c3:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size nmount, . - nmount
.endif

.ifndef FROM_C_unmount
	.section .text.unmount,"ax",@progbits
	.globl unmount
	.type unmount,@function
unmount:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movsxd rsi, esi
	xor ebx, ebx
	mov eax, 22
	xor edx, edx
	xor r10d, r10d
	xor r8d, r8d
	xor r9d, r9d
	syscall
	setae cl
	mov r14, rax
	neg r14
	test cl, cl
	cmovne r14, rax
	test r14, r14
	jns .L5da13
	neg r14d
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], r14d
	mov ebx, 4294967295
.L5da13:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size unmount, . - unmount
.endif

.ifndef FROM_C_strcasecmp
	.section .text.strcasecmp,"ax",@progbits
	.globl strcasecmp
	.type strcasecmp,@function
strcasecmp:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	movzx r14d, byte ptr [rdi]
	test r14d, r14d
	je .L5da8a
	mov r15, rdi
	inc r15
	jmp .L5da5f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5da50:
	inc rbx
	movzx r14d, byte ptr [r15]
	inc r15
	test r14d, r14d
	je .L5da8a
.L5da5f:
	movzx r12d, byte ptr [rbx]
	test r12d, r12d
	je .L5da8a
	cmp r14b, r12b
	je .L5da50
	mov edi, r14d
	mov r13, qword ptr [rip + tolower_ptr]
	call r13
	mov rcx, r13
	mov r13d, eax
	mov edi, r12d
	call rcx
	cmp r13d, eax
	je .L5da50
.L5da8a:
	mov r15, qword ptr [rip + tolower_ptr]
	mov edi, r14d
	call r15
	mov r14d, eax
	movzx edi, byte ptr [rbx]
	call r15
	sub r14d, eax
	mov eax, r14d
	add rsp, 8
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
	int3
	int3
	.size strcasecmp, . - strcasecmp
.endif

.ifndef FROM_C_sys_strcasecmp_l
	.section .text.sys_strcasecmp_l,"ax",@progbits
	.globl sys_strcasecmp_l
	.type sys_strcasecmp_l,@function
sys_strcasecmp_l:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	movzx r14d, byte ptr [rdi]
	test r14d, r14d
	je .L5db2a
	mov r15, rdi
	inc r15
	jmp .L5daff
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5daf0:
	inc rbx
	movzx r14d, byte ptr [r15]
	inc r15
	test r14d, r14d
	je .L5db2a
.L5daff:
	movzx r12d, byte ptr [rbx]
	test r12d, r12d
	je .L5db2a
	cmp r14b, r12b
	je .L5daf0
	mov edi, r14d
	mov r13, qword ptr [rip + tolower_ptr]
	call r13
	mov rcx, r13
	mov r13d, eax
	mov edi, r12d
	call rcx
	cmp r13d, eax
	je .L5daf0
.L5db2a:
	mov r15, qword ptr [rip + tolower_ptr]
	mov edi, r14d
	call r15
	mov r14d, eax
	movzx edi, byte ptr [rbx]
	call r15
	sub r14d, eax
	mov eax, r14d
	add rsp, 8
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
	int3
	int3
	.size sys_strcasecmp_l, . - sys_strcasecmp_l
.endif

.ifndef FROM_C__ZN12_GLOBAL__N_15StateD2Ev
	.section .text._ZN12_GLOBAL__N_15StateD2Ev,"ax",@progbits
	.globl _ZN12_GLOBAL__N_15StateD2Ev
	.type _ZN12_GLOBAL__N_15StateD2Ev,@function
_ZN12_GLOBAL__N_15StateD2Ev:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	add rdi, 120
	mov rsi, qword ptr [rbx + 128]
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950
	mov rsi, qword ptr [rbx + 104]
	lea rdi, [rbx + 96]
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950
	mov r14, qword ptr [rbx + 72]
	test r14, r14
	je .L8ada7
	mov r15, qword ptr [rbx + 80]
	mov rdi, r14
	cmp r15, r14
	je .L8ad9d
	lea r12, [rip + _ZdlPv]
	jmp .L8ad89
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L8ad80:
	add r15, -32
	cmp r15, r14
	je .L8ad99
.L8ad89:
	test byte ptr [r15 - 32], 1
	je .L8ad80
	mov rdi, qword ptr [r15 - 16]
	call r12
	jmp .L8ad80
.L8ad99:
	mov rdi, qword ptr [rbx + 72]
.L8ad9d:
	mov qword ptr [rbx + 80], r14
	.byte 0x67,0xe8,0xd9,0x70,0xf7,0xff
.L8ada7:
	test byte ptr [rbx + 24], 1
	jne .L8adb6
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L8adb6:
	mov rdi, qword ptr [rbx + 40]
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp _ZdlPv
	nop
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size _ZN12_GLOBAL__N_15StateD2Ev, . - _ZN12_GLOBAL__N_15StateD2Ev
.endif

.ifndef FROM_C__ZN12_GLOBAL__N_14Show4stepEv
	.section .text._ZN12_GLOBAL__N_14Show4stepEv,"ax",@progbits
	.globl _ZN12_GLOBAL__N_14Show4stepEv
	.type _ZN12_GLOBAL__N_14Show4stepEv,@function
_ZN12_GLOBAL__N_14Show4stepEv:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 160
	mov eax, dword ptr [rdi + 8]
	mov ecx, dword ptr [rdi + 12]
	mov rbx, rdi
	cmp ecx, 1
	lea edx, [rax + 1]
	lea eax, [4*rax + 4]
	mov dword ptr [rdi + 8], edx
	adc ecx, 0
	xor edx, edx
	div ecx
	cmp byte ptr [rdi + 32], 0
	mov r14d, eax
	je .L90207
.L901c7:
	cmp r14d, 4
	je .L9022f
	cmp r14d, dword ptr [rbx + 16]
	jle .L9022f
	mov dword ptr [rbx + 16], r14d
	lea rdx, [rip + aPreparingModsU]
	mov esi, 160
	xor eax, eax
	mov ecx, dword ptr [rbx + 8]
	mov r8d, dword ptr [rbx + 12]
	lea rbx, [rbp - 176]
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	call qword ptr [rip + data_7c73c0]
	jmp .L9022f
.L90207:
	.byte 0x67,0xe8,0xb3,0x95,0xf9,0xff
	sub rax, qword ptr [rbx]
	vmovsd xmm1, qword ptr [rip + long_cfa98]
	vcvtsi2sd xmm0, xmm0, rax
	vdivsd xmm0, xmm0, qword ptr [rip + long_cf9f0]
	vucomisd xmm1, xmm0
	jbe .L9023b
	mov dword ptr [rbx + 16], r14d
.L9022f:
	add rsp, 160
	pop rbx
	pop r14
	pop rbp
	ret
.L9023b:
	cmp byte ptr [rbx + 32], 0
	jne .L901c7
	lea rdi, [rip + aPreparingModsD]
	mov byte ptr [rbx + 32], 1
	call qword ptr [rip + data_7c73c0]
	jmp .L901c7
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size _ZN12_GLOBAL__N_14Show4stepEv, . - _ZN12_GLOBAL__N_14Show4stepEv
.endif

.ifndef FROM_C__GLOBAL__sub_I_prepare_cpp
	.section .text._GLOBAL__sub_I_prepare_cpp,"ax",@progbits
	.globl _GLOBAL__sub_I_prepare_cpp
	.type _GLOBAL__sub_I_prepare_cpp,@function
_GLOBAL__sub_I_prepare_cpp:
	lea rdx, [rip + convert__cost_of]
	vxorps xmm0, xmm0, xmm0
	lea rax, [rip + block_7c7420]
	vxorps xmm1, xmm1, xmm1
	mov qword ptr [rip + long_7c7410], 0
	lea rsi, [rip + data_7c73b8]
	lea rdi, [rip + _ZN12_GLOBAL__N_15StateD2Ev]
	vmovups xmmword ptr [rip + block_7c7400], xmm0
	vmovups xmmword ptr [rip + block_7c7420], xmm0
	vmovups ymmword ptr [rip + data_7c73d8], ymm1
	vmovups ymmword ptr [rip + data_7c73b8], ymm1
	mov dword ptr [rip + data_7c73f7], 0
	mov qword ptr [rip + long_7c7418], rax
	lea rax, [rip + block_7c7438]
	vmovups xmmword ptr [rip + block_7c7438], xmm0
	mov qword ptr [rip + long_7c7430], rax
	vzeroupper
	jmp qword ptr [rip + __cxa_atexit_ptr]
	int3
	.size _GLOBAL__sub_I_prepare_cpp, . - _GLOBAL__sub_I_prepare_cpp
.endif

.ifndef FROM_C___dlopen
	.section .text.__dlopen,"ax",@progbits
	.globl __dlopen
	.type __dlopen,@function
__dlopen:
	test sil, 3
	je .La08ec
	test esi, 512
	jne .La08e0
	test esi, 8192
	jne .La08e0
	mov rax, qword ptr [rip + g_root]
	test rdi, rdi
	je .La08f8
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rsi, rdi
	mov rdi, rax
	.byte 0x67,0xe8,0xe8,0xd6,0xff,0xff
	test rax, rax
	je .La08f9
	mov rbx, rax
	mov rdi, rax
	.byte 0x67,0xe8,0x77,0xd9,0xff,0xff
	mov dword ptr [rip + g_dlerrno], eax
	test eax, eax
	je .La0907
	mov rdi, rbx
	.byte 0x67,0xe8,0x74,0xdd,0xff,0xff
	xor eax, eax
	jmp .La0952
.La08e0:
	mov dword ptr [rip + g_dlerrno], 78
	jmp .La08f6
.La08ec:
	mov dword ptr [rip + g_dlerrno], 22
.La08f6:
	xor eax, eax
.La08f8:
	ret
.La08f9:
	mov dword ptr [rip + g_dlerrno], 12
	xor eax, eax
	jmp .La0952
.La0907:
	test r14d, 256
	je .La0920
	mov rdi, qword ptr [rip + g_root]
	mov rsi, rbx
	.byte 0x67,0xe8,0x50,0xd9,0xff,0xff
.La0920:
	call qword ptr [rip + getargc]
	mov r14d, eax
	call qword ptr [rip + getargv]
	mov rcx, qword ptr [rip + environ]
	mov rdi, rbx
	mov esi, r14d
	mov rdx, rax
	.byte 0x67,0xe8,0x2b,0xda,0xff,0xff
	mov rax, rbx
	mov dword ptr [rip + g_dlerrno], 0
.La0952:
	pop rbx
	pop r14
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
	.size __dlopen, . - __dlopen
.endif

.ifndef FROM_C___dladdr
	.section .text.__dladdr,"ax",@progbits
	.globl __dladdr
	.type __dladdr,@function
__dladdr:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	mov rdi, qword ptr [rip + g_root]
	mov rsi, r14
	.byte 0x67,0xe8,0xf0,0xda,0xff,0xff
	test rax, rax
	je .La09c1
	mov r15, rax
	add rax, 56
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r15 + 1080]
	mov qword ptr [rbx + 8], rax
	mov rdi, r15
	mov rsi, r14
	.byte 0x67,0xe8,0x4a,0xdb,0xff,0xff
	mov qword ptr [rbx + 16], rax
	mov rdi, r15
	mov rsi, rax
	.byte 0x67,0xe8,0x1a,0xdb,0xff,0xff
	mov qword ptr [rbx + 24], rax
	mov eax, 1
	jmp .La09cd
.La09c1:
	mov dword ptr [rip + g_dlerrno], 22
	xor eax, eax
.La09cd:
	add rsp, 8
	pop rbx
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
	.size __dladdr, . - __dladdr
.endif

.ifndef FROM_C___dlsym
	.section .text.__dlsym,"ax",@progbits
	.globl __dlsym
	.type __dlsym,@function
__dlsym:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, 78
	lea rax, [rdi + 1]
	cmp rax, 2
	jb .La0a2f
	cmp rdi, -3
	je .La0a2f
	cmp rdi, -2
	jne .La0a0a
	mov rdi, qword ptr [rip + g_root]
.La0a0a:
	mov rbx, rsi
	.byte 0x67,0xe8,0xfd,0xd9,0xff,0xff
	mov r14d, 22
	test rax, rax
	je .La0a2f
	mov rdi, rax
	mov rsi, rbx
	.byte 0x67,0xe8,0xa6,0xda,0xff,0xff
	test rax, rax
	jne .La0a38
.La0a2f:
	mov dword ptr [rip + g_dlerrno], r14d
	xor eax, eax
.La0a38:
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	.size __dlsym, . - __dlsym
.endif

.ifndef FROM_C___dlclose
	.section .text.__dlclose,"ax",@progbits
	.globl __dlclose
	.type __dlclose,@function
__dlclose:
	test rdi, rdi
	je .La0a82
	cmp qword ptr [rip + g_root], rdi
	je .La0a82
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0xb3,0xda,0xff,0xff
	mov rdi, rbx
	.byte 0x67,0xe8,0xfa,0xda,0xff,0xff
	mov dword ptr [rip + g_dlerrno], eax
	mov rdi, rbx
	.byte 0x67,0xe8,0xdb,0xdb,0xff,0xff
	mov eax, dword ptr [rip + g_dlerrno]
	add rsp, 8
	pop rbx
	pop rbp
	ret
.La0a82:
	mov dword ptr [rip + g_dlerrno], 4294967295
	mov eax, 4294967295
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
	.size __dlclose, . - __dlclose
.endif
