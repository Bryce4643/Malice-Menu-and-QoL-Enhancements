// The exact code of modhost/json.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Writes one catalogue item as a JSON object.
.ifndef FROM_C_append_catalog_item_json
	.section .text.append_catalog_item_json,"ax",@progbits
	.globl append_catalog_item_json
	.type append_catalog_item_json,@function
append_catalog_item_json:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rsi
	mov rbx, rdi
	mov dword ptr [rbp - 44], edx
	test edx, edx
	je .L6ea98
	mov r12, qword ptr [r15 + 16]
	jmp .L6eaad
.L6ea98:
	mov edi, dword ptr [r15 + 24]
	test edi, edi
	je .L6eaaa
	call get_label_for_hash
	mov r12, rax
	jmp .L6eaad
.L6eaaa:
	xor r12d, r12d
.L6eaad:
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], 0
	mov ecx, dword ptr [r15 + 24]
	test ecx, ecx
	je .L6eae6
	cmp byte ptr [r15 + 28], 0
	je .L6ec67
.L6eacf:
	lea rdx, [rip + a08x]
	lea rdi, [rbp - 56]
	mov esi, 12
	xor eax, eax
	call measure_text_length_import
.L6eae6:
	movzx eax, byte ptr [rbx]
	test al, 1
	je .L6eaf3
	mov rax, qword ptr [rbx + 8]
	jmp .L6eaf5
.L6eaf3:
	shr eax
.L6eaf5:
	cmp rax, 2
	lea rax, [rip + aKind]
	lea rsi, [rip + aKind_0]
	cmovae rsi, rax
	mov rdi, rbx
	call string_append_cstring
	mov eax, dword ptr [r15]
	lea rcx, [rip + pointer_1eafc0]
	mov rsi, qword ptr [rcx + 8*rax]
	mov rdi, rbx
	call string_append_cstring
	lea rsi, [rip + aKey]
	mov rdi, rbx
	call string_append_cstring
	mov rsi, qword ptr [r15 + 8]
	mov rdi, rbx
	call string_append_cstring
	lea rsi, [rip + aId]
	mov rdi, rbx
	call string_append_cstring
	mov rsi, qword ptr [r15 + 16]
	mov rdi, rbx
	call string_append_cstring
	lea rsi, [rip + aLabel]
	mov rdi, rbx
	call string_append_cstring
	lea rsi, [rbp - 56]
	mov rdi, rbx
	call string_append_cstring
	lea rsi, [rip + aName_0]
	mov rdi, rbx
	call string_append_cstring
	test r12, r12
	je .L6ebfe
	mov al, byte ptr [r12]
	test al, al
	je .L6ebfe
	inc r12
	lea r13, [rip + aU04x]
	lea r14, [rbp - 64]
.L6eba4:
	movzx ecx, al
	cmp al, 31
	ja .L6ebca
	mov esi, 8
	mov rdi, r14
	mov rdx, r13
	xor eax, eax
	call measure_text_length_import
	mov rdi, rbx
	mov rsi, r14
	call string_append_cstring
	jmp .L6ebf3
.L6ebca:
	cmp al, 92
	je .L6ebd3
	cmp ecx, 34
	jne .L6ebe8
.L6ebd3:
	mov rdi, rbx
	mov esi, 92
	call string_push_back
	movsx esi, byte ptr [r12 - 1]
	jmp .L6ebeb
.L6ebe8:
	movsx esi, al
.L6ebeb:
	mov rdi, rbx
	call string_push_back
.L6ebf3:
	mov al, byte ptr [r12]
	inc r12
	test al, al
	jne .L6eba4
.L6ebfe:
	mov rdi, rbx
	mov esi, 34
	call string_push_back
	cmp qword ptr [r15 + 32], 0
	je .L6ec3a
	lea rsi, [rip + aSlot]
	mov rdi, rbx
	call string_append_cstring
	mov rsi, qword ptr [r15 + 32]
	mov rdi, rbx
	call string_append_cstring
	mov rdi, rbx
	mov esi, 34
	call string_push_back
.L6ec3a:
	lea rax, [rip + aAddonTrue]
	lea rsi, [rip + text_157929]
	cmp byte ptr [rbp - 44], 0
	cmovne rsi, rax
	mov rdi, rbx
	call string_append_cstring
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6ec67:
	test r12, r12
	je .L6eae6
	cmp byte ptr [r12], 0
	jne .L6eacf
	jmp .L6eae6
	.size append_catalog_item_json, . - append_catalog_item_json
.endif

// Unsure: reads focused and home fields from a JSON message.
.ifndef FROM_C_parse_app_state_json
	.section .text.parse_app_state_json,"ax",@progbits
	.globl parse_app_state_json
	.type parse_app_state_json,@function
parse_app_state_json:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, rsi
	mov dword ptr [rbp - 20], 0
	lea rsi, [rip + aFocused]
	mov rdi, r14
	call import_thunk_libc_1b8
	test rax, rax
	je .L9c642
	mov rbx, rax
	lea rsi, [rip + aHomeTrue]
	mov rdi, r14
	call import_thunk_libc_1b8
	test rax, rax
	je .L9c642
	add rbx, 10
	lea rsi, [rip + aU_1]
	lea rdx, [rbp - 20]
	mov rdi, rbx
	xor eax, eax
	call import_thunk_libc_178
	cmp eax, 1
	jne .L9c642
	mov eax, 8
	mov edx, dword ptr [rbp - 20]
	lea rcx, [rip + data_3b4610]
.L9c627:
	test edx, edx
	je .L9c631
	cmp dword ptr [rax + rcx - 8], edx
	je .L9c63f
.L9c631:
	add rax, 12
	cmp rax, 176
	jne .L9c627
	jmp .L9c642
.L9c63f:
	inc dword ptr [rax + rcx]
.L9c642:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size parse_app_state_json, . - parse_app_state_json
.endif
