// The exact code of modhost/saves.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Refuses quietly if already reported, else reports.
.ifndef FROM_C_hold_game_saves_start
	.section .text.hold_game_saves_start,"ax",@progbits
	.globl hold_game_saves_start
	.type hold_game_saves_start,@function
hold_game_saves_start:
	test edi, edi
	.byte 0x74,0x23
	cmp byte ptr [rip + saves_byte_366470], 0
	.byte 0x75,0x1a
	.size hold_game_saves_start, . - hold_game_saves_start
.endif

// Logs that the game's saves cannot be held back.
.ifndef FROM_C_refuse_hold_game_saves
	.section .text.refuse_hold_game_saves,"ax",@progbits
	.globl refuse_hold_game_saves
	.type refuse_hold_game_saves,@function
refuse_hold_game_saves:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + saves_byte_366470], 1
	lea rdi, [rip + aHoldgamesavesR]
	xor eax, eax
	call write_log_line_cc1cc
	pop rbp
	.globl inside_6bb94
inside_6bb94:
	mov eax, 4294967295
	ret
	.size refuse_hold_game_saves, . - refuse_hold_game_saves
.endif

// Returns the message that saves cannot be copied on PS5.
.ifndef FROM_C_report_saves_not_supported
	.section .text.report_saves_not_supported,"ax",@progbits
	.globl report_saves_not_supported
	.type report_saves_not_supported,@function
report_saves_not_supported:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	lea rdi, [rip + aTheSavesCanTBe]
	pop rbp
	jmp copy_text_to_buffer
	.size report_saves_not_supported, . - report_saves_not_supported
.endif

// Copies an empty string into the caller's buffer.
.ifndef FROM_C_get_empty_save_text
	.section .text.get_empty_save_text,"ax",@progbits
	.globl get_empty_save_text
	.type get_empty_save_text,@function
get_empty_save_text:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	lea rdi, [rip + data_15b0c2]
	pop rbp
	jmp copy_text_to_buffer
	.size get_empty_save_text, . - get_empty_save_text
.endif

// Unsure: returns zero, placed among the save functions.
.ifndef FROM_C_return_no_save_stub
	.section .text.return_no_save_stub,"ax",@progbits
	.globl return_no_save_stub
	.type return_no_save_stub,@function
return_no_save_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_no_save_stub, . - return_no_save_stub
.endif

// Unsure: returns zero, placed among the save functions.
.ifndef FROM_C_return_no_save_copy_stub
	.section .text.return_no_save_copy_stub,"ax",@progbits
	.globl return_no_save_copy_stub
	.type return_no_save_copy_stub,@function
return_no_save_copy_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_no_save_copy_stub, . - return_no_save_copy_stub
.endif

// Unsure: returns zero, placed among the save functions.
.ifndef FROM_C_return_no_save_restore_stub
	.section .text.return_no_save_restore_stub,"ax",@progbits
	.globl return_no_save_restore_stub
	.type return_no_save_restore_stub,@function
return_no_save_restore_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_no_save_restore_stub, . - return_no_save_restore_stub
.endif

// Empties the output text and returns zero.
.ifndef FROM_C_clear_save_text_and_fail
	.section .text.clear_save_text_and_fail,"ax",@progbits
	.globl clear_save_text_and_fail
	.type clear_save_text_and_fail,@function
clear_save_text_and_fail:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + data_15b0c2]
	call copy_text_to_buffer
	xor eax, eax
	pop rbp
	ret
	int3
	.size clear_save_text_and_fail, . - clear_save_text_and_fail
.endif

// Refuses to keep script data in story saves and logs once.
.ifndef FROM_C_refuse_vise_save_data
	.section .text.refuse_vise_save_data,"ax",@progbits
	.globl refuse_vise_save_data
	.type refuse_vise_save_data,@function
refuse_vise_save_data:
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
	mov rax, qword ptr [rbp + 56]
	test r8, r8
	je .L9b8d8
	mov qword ptr [r8], 0
.L9b8d8:
	mov rcx, qword ptr [rbp + 64]
	test rax, rax
	je .L9b8e7
	mov dword ptr [rax], 0
.L9b8e7:
	test rcx, rcx
	je .L9b8f2
	mov dword ptr [rcx], 0
.L9b8f2:
	cmp byte ptr [rip + saves_byte_3b5f10], 0
	jne .L9b910
	mov byte ptr [rip + saves_byte_3b5f10], 1
	lea rdi, [rip + aRefusedDataOfA]
	xor eax, eax
	call write_log_line_cc1cc
.L9b910:
	mov eax, 7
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
	.size refuse_vise_save_data, . - refuse_vise_save_data
.endif

// Returns the refusal only if it was already logged.
.ifndef FROM_C_refuse_vise_save_again
	.section .text.refuse_vise_save_again,"ax",@progbits
	.globl refuse_vise_save_again
	.type refuse_vise_save_again,@function
refuse_vise_save_again:
	cmp byte ptr [rip + saves_byte_3b5f10], 0
	jne inside_9ba04
	.size refuse_vise_save_again, . - refuse_vise_save_again
.endif

// Marks the refusal and returns error 7.
.ifndef FROM_C_refuse_vise_save_write
	.section .text.refuse_vise_save_write,"ax",@progbits
	.globl refuse_vise_save_write
	.type refuse_vise_save_write,@function
refuse_vise_save_write:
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
	mov byte ptr [rip + saves_byte_3b5f10], 1
	lea rdi, [rip + aRefusedDataOfA]
	xor eax, eax
	call write_log_line_cc1cc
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
	.globl inside_9ba04
inside_9ba04:
	mov eax, 7
	ret
	.size refuse_vise_save_write, . - refuse_vise_save_write
.endif

// Clears the output and refuses if already refused.
.ifndef FROM_C_refuse_vise_save_read
	.section .text.refuse_vise_save_read,"ax",@progbits
	.globl refuse_vise_save_read
	.type refuse_vise_save_read,@function
refuse_vise_save_read:
	test rdx, rdx
	je .L9ba16
	mov qword ptr [rdx], 0
.L9ba16:
	cmp byte ptr [rip + saves_byte_3b5f10], 0
	jne inside_9bac1
	.size refuse_vise_save_read, . - refuse_vise_save_read
.endif

// Marks the refusal and returns error 7.
.ifndef FROM_C_return_save_refused_error
	.section .text.return_save_refused_error,"ax",@progbits
	.globl return_save_refused_error
	.type return_save_refused_error,@function
return_save_refused_error:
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
	mov byte ptr [rip + saves_byte_3b5f10], 1
	lea rdi, [rip + aRefusedDataOfA]
	xor eax, eax
	call write_log_line_cc1cc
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
	.globl inside_9bac1
inside_9bac1:
	mov eax, 7
	ret
	.size return_save_refused_error, . - return_save_refused_error
.endif
