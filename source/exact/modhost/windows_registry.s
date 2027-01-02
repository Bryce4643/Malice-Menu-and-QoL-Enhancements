// The exact code of modhost/windows_registry.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Denies a narrow registry write and logs the name.
.ifndef FROM_C_refuse_registry_write_ansi
	.section .text.refuse_registry_write_ansi,"ax",@progbits
	.globl refuse_registry_write_ansi
	.type refuse_registry_write_ansi,@function
refuse_registry_write_ansi:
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
	jb .Ldc4e1
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldc4e1:
	lea rdx, [rip + aRegistryWriteS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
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
	test r8, r8
	.byte 0x74,0x07
	mov qword ptr [r8], 0
	.size refuse_registry_write_ansi, . - refuse_registry_write_ansi
.endif

// Denies a wide registry write and logs the name.
.ifndef FROM_C_refuse_registry_write_wide
	.section .text.refuse_registry_write_wide,"ax",@progbits
	.globl refuse_registry_write_wide
	.type refuse_registry_write_wide,@function
refuse_registry_write_wide:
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
	mov rsi, rdx
	call convert_wide_name_for_log
	lea rdx, [rip + aRegistryWriteS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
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
	.size refuse_registry_write_wide, . - refuse_registry_write_wide
.endif

// Denies creating a registry key.
.ifndef FROM_C_RegCreateKeyExA
	.section .text.RegCreateKeyExA,"ax",@progbits
	.globl RegCreateKeyExA
	.type RegCreateKeyExA,@function
RegCreateKeyExA:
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
	mov rcx, rdx
	mov rax, qword ptr [rbp + 72]
	test rax, rax
	je .Ldc6a0
	mov qword ptr [rax], 0
.Ldc6a0:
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
	jb .Ldc702
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldc702:
	lea rdx, [rip + aRegistryWriteS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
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
	.size RegCreateKeyExA, . - RegCreateKeyExA
.endif

// Denies creating a registry key.
.ifndef FROM_C_RegCreateKeyExW
	.section .text.RegCreateKeyExW,"ax",@progbits
	.globl RegCreateKeyExW
	.type RegCreateKeyExW,@function
RegCreateKeyExW:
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
	mov rax, qword ptr [rbp + 72]
	test rax, rax
	je .Ldc7db
	mov qword ptr [rax], 0
.Ldc7db:
	lea rbx, [rbp - 312]
	mov rdi, rbx
	mov rsi, rdx
	call convert_wide_name_for_log
	lea rdx, [rip + aRegistryWriteS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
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
	.size RegCreateKeyExW, . - RegCreateKeyExW
.endif

// Opens no key: not found for reading, denied for writing.
.ifndef FROM_C_RegOpenKeyExA
	.section .text.RegOpenKeyExA,"ax",@progbits
	.globl RegOpenKeyExA
	.type RegOpenKeyExA,@function
RegOpenKeyExA:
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
	mov rcx, rdx
	mov rax, qword ptr [rbp + 48]
	test rax, rax
	je .Ldc8c5
	mov qword ptr [rax], 0
.Ldc8c5:
	test r9d, 1342177318
	je .Ldc96b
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
	jb .Ldc934
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldc934:
	lea rdx, [rip + aRegistryWriteS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
	mov eax, 5
	jmp .Ldc970
.Ldc96b:
	mov eax, 2
.Ldc970:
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
	.size RegOpenKeyExA, . - RegOpenKeyExA
.endif

// Opens no key: not found for reading, denied for writing.
.ifndef FROM_C_RegOpenKeyExW
	.section .text.RegOpenKeyExW,"ax",@progbits
	.globl RegOpenKeyExW
	.type RegOpenKeyExW,@function
RegOpenKeyExW:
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
	mov rax, qword ptr [rbp + 48]
	test rax, rax
	je .Ldca14
	mov qword ptr [rax], 0
.Ldca14:
	test r9d, 1342177318
	je .Ldca62
	lea rbx, [rbp - 312]
	mov rdi, rbx
	mov rsi, rdx
	call convert_wide_name_for_log
	lea rdx, [rip + aRegistryWriteS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
	mov eax, 5
	jmp .Ldca67
.Ldca62:
	mov eax, 2
.Ldca67:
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
	int3
	lea rax, [rip + fail_registry_open]
	jmp inside_434d7
	.size RegOpenKeyExW, . - RegOpenKeyExW
.endif

// Denies writing a registry value.
.ifndef FROM_C_RegSetValueA
	.section .text.RegSetValueA,"ax",@progbits
	.globl RegSetValueA
	.type RegSetValueA,@function
RegSetValueA:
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
	cmp rdx, 65536
	jb .Ldcb6d
	mov rcx, rdx
	lea rdx, [rip + a110s]
	lea rdi, [rbp - 320]
	mov esi, 120
	xor eax, eax
	call measure_text_length_import
.Ldcb6d:
	lea rdx, [rip + aRegistryWriteS]
	lea rbx, [rbp - 520]
	lea rcx, [rbp - 320]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, rbx
	call log_refused_action_once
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
	.size RegSetValueA, . - RegSetValueA
.endif

// Denies writing a registry value.
.ifndef FROM_C_RegSetValueW
	.section .text.RegSetValueW,"ax",@progbits
	.globl RegSetValueW
	.type RegSetValueW,@function
RegSetValueW:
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
	mov rsi, rdx
	call convert_wide_name_for_log
	lea rdx, [rip + aRegistryWriteS]
	lea r14, [rbp - 512]
	mov esi, 200
	mov rdi, r14
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rsi, qword ptr [rbp + 8]
	mov rdi, r14
	call log_refused_action_once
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
	int3
	lea rax, [rip + report_registry_not_found]
	jmp inside_434d7
	lea rax, [rip + report_registry_no_more_items]
	jmp inside_434d7
	lea rax, [rip + close_registry_key]
	jmp inside_434d7
	lea rax, [rip + open_internet_session]
	jmp inside_434d7
	.size RegSetValueW, . - RegSetValueW
.endif

// Clears the key handle and returns not found.
.ifndef FROM_C_fail_registry_open
	.section .text.fail_registry_open,"ax",@progbits
	.globl fail_registry_open
	.type fail_registry_open,@function
fail_registry_open:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .Lddc8a
	mov qword ptr [rdx], 0
.Lddc8a:
	mov eax, 2
	pop rbp
	ret
	.size fail_registry_open, . - fail_registry_open
.endif

// Returns the not found error.
.ifndef FROM_C_report_registry_not_found
	.section .text.report_registry_not_found,"ax",@progbits
	.globl report_registry_not_found
	.type report_registry_not_found,@function
report_registry_not_found:
	push rbp
	mov rbp, rsp
	mov eax, 2
	pop rbp
	ret
	.size report_registry_not_found, . - report_registry_not_found
.endif

// Returns the no more items error.
.ifndef FROM_C_report_registry_no_more_items
	.section .text.report_registry_no_more_items,"ax",@progbits
	.globl report_registry_no_more_items
	.type report_registry_no_more_items,@function
report_registry_no_more_items:
	push rbp
	mov rbp, rsp
	mov eax, 259
	pop rbp
	ret
	.size report_registry_no_more_items, . - report_registry_no_more_items
.endif

// Returns success without doing anything.
.ifndef FROM_C_close_registry_key
	.section .text.close_registry_key,"ax",@progbits
	.globl close_registry_key
	.type close_registry_key,@function
close_registry_key:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size close_registry_key, . - close_registry_key
.endif
