// The exact code of modhost/phone.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Lists the phone's message threads.
.ifndef FROM_C_phoneThreads
	.section .text.phoneThreads,"ax",@progbits
	.globl phoneThreads
	.type phoneThreads,@function
phoneThreads:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14, rdi
	call is_on_script_thread
	test ebx, ebx
	js .L7fa66
	test al, al
	je .L7fa66
	test r14, r14
	jne .L7fa6d
	test ebx, ebx
	je .L7fa6d
.L7fa66:
	mov eax, 4294967295
	jmp .L7fa87
.L7fa6d:
	mov rdi, r14
	mov esi, ebx
	call list_phone_message_threads
	mov ebx, eax
	lea rdi, [rip + aPhonethreads]
	call log_phone_error_once
	mov eax, ebx
.L7fa87:
	pop rbx
	pop r14
	pop rbp
	ret
	.size phoneThreads, . - phoneThreads
.endif

// Logs each distinct phone error once.
.ifndef FROM_C_log_phone_error_once
	.section .text.log_phone_error_once,"ax",@progbits
	.globl log_phone_error_once
	.type log_phone_error_once,@function
log_phone_error_once:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_story_error_text
	cmp byte ptr [rax], 0
	je .L7fac3
	xor ecx, ecx
	lea rdx, [rip + phone_data_383b10]
.L7faa8:
	mov rsi, qword ptr [rcx + rdx]
	cmp rsi, rax
	je .L7fac3
	test rsi, rsi
	je .L7faca
	add rcx, 8
	cmp rcx, 128
	jne .L7faa8
.L7fac3:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L7faca:
	mov qword ptr [rcx + rdx], rax
	lea rdi, [rip + aSS_2]
	mov rsi, rbx
	mov rdx, rax
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp write_log_line_cc1cc
	.size log_phone_error_once, . - log_phone_error_once
.endif

// Lists the messages of a thread.
.ifndef FROM_C_phoneMessages
	.section .text.phoneMessages,"ax",@progbits
	.globl phoneMessages
	.type phoneMessages,@function
phoneMessages:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r14, rsi
	mov r15d, edi
	call is_on_script_thread
	test ebx, ebx
	js .L7fb10
	test al, al
	je .L7fb10
	test r14, r14
	jne .L7fb17
	test ebx, ebx
	je .L7fb17
.L7fb10:
	mov eax, 4294967295
	jmp .L7fb34
.L7fb17:
	mov edi, r15d
	mov rsi, r14
	mov edx, ebx
	call mark_message_thread_read
	mov ebx, eax
	lea rdi, [rip + aPhonemessages]
	call log_phone_error_once
	mov eax, ebx
.L7fb34:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size phoneMessages, . - phoneMessages
.endif

// Returns the state of a message.
.ifndef FROM_C_phoneMessageState
	.section .text.phoneMessageState,"ax",@progbits
	.globl phoneMessageState
	.type phoneMessageState,@function
phoneMessageState:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call is_on_script_thread
	test al, al
	je .L7fb69
	mov edi, ebx
	call get_message_read_state
	mov ebx, eax
	lea rdi, [rip + aPhonemessagest]
	call log_phone_error_once
	mov eax, ebx
	jmp .L7fb6e
.L7fb69:
	mov eax, 4294967295
.L7fb6e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size phoneMessageState, . - phoneMessageState
.endif

// Lists the phone contacts.
.ifndef FROM_C_phoneContacts
	.section .text.phoneContacts,"ax",@progbits
	.globl phoneContacts
	.type phoneContacts,@function
phoneContacts:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14, rdi
	call is_on_script_thread
	test ebx, ebx
	js .L7fb97
	test al, al
	je .L7fb97
	test r14, r14
	jne .L7fb9e
	test ebx, ebx
	je .L7fb9e
.L7fb97:
	mov eax, 4294967295
	jmp .L7fbb8
.L7fb9e:
	mov rdi, r14
	mov esi, ebx
	call list_phone_contacts
	mov ebx, eax
	lea rdi, [rip + aPhonecontacts]
	call log_phone_error_once
	mov eax, ebx
.L7fbb8:
	pop rbx
	pop r14
	pop rbp
	ret
	.size phoneContacts, . - phoneContacts
.endif

// Lists the phone's SIM cards.
.ifndef FROM_C_phoneSims
	.section .text.phoneSims,"ax",@progbits
	.globl phoneSims
	.type phoneSims,@function
phoneSims:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14, rdi
	call is_on_script_thread
	test ebx, ebx
	js .L7fbdf
	test al, al
	je .L7fbdf
	test r14, r14
	jne .L7fbe6
	test ebx, ebx
	je .L7fbe6
.L7fbdf:
	mov eax, 4294967295
	jmp .L7fc00
.L7fbe6:
	mov rdi, r14
	mov esi, ebx
	call list_phone_sims
	mov ebx, eax
	lea rdi, [rip + aPhonesims]
	call log_phone_error_once
	mov eax, ebx
.L7fc00:
	pop rbx
	pop r14
	pop rbp
	ret
	.size phoneSims, . - phoneSims
.endif

// Lists the threads of one SIM.
.ifndef FROM_C_phoneSimThreads
	.section .text.phoneSimThreads,"ax",@progbits
	.globl phoneSimThreads
	.type phoneSimThreads,@function
phoneSimThreads:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r14, rsi
	mov r15d, edi
	call is_on_script_thread
	test ebx, ebx
	js .L7fc2d
	test al, al
	je .L7fc2d
	test r14, r14
	jne .L7fc34
	test ebx, ebx
	je .L7fc34
.L7fc2d:
	mov eax, 4294967295
	jmp .L7fc51
.L7fc34:
	mov edi, r15d
	mov rsi, r14
	mov edx, ebx
	call list_sim_message_threads
	mov ebx, eax
	lea rdi, [rip + aPhonesimthread]
	call log_phone_error_once
	mov eax, ebx
.L7fc51:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size phoneSimThreads, . - phoneSimThreads
.endif

// Calls a contact.
.ifndef FROM_C_phoneCall
	.section .text.phoneCall,"ax",@progbits
	.globl phoneCall
	.type phoneCall,@function
phoneCall:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_on_script_thread
	test al, al
	je .L7fc88
	mov rdi, rbx
	call read_phone_call_manager
	mov ebx, eax
	lea rdi, [rip + aPhonecall]
	call log_phone_error_once
	mov eax, ebx
	jmp .L7fc8d
.L7fc88:
	mov eax, 4294967295
.L7fc8d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size phoneCall, . - phoneCall
.endif
