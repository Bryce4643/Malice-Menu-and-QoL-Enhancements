// The exact code of menu/bank_and_items.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Unsure: calls a game function on an object with the bank box hash.
.ifndef FROM_C_call_bank_box_query
	.section .text.call_bank_box_query,"ax",@progbits
	.globl call_bank_box_query
	.type call_bank_box_query,@function
call_bank_box_query:
	test rdi, rdi
	je .L15d431
	mov edx, esi
	mov eax, GAME_CODE_1EDDB30
	mov esi, 2084597891
	jmp rax
.L15d431:
	xor eax, eax
	ret
	.size call_bank_box_query, . - call_bank_box_query
.endif

// Swaps a limit value in the bank box definition between 2000000000 and -1.
.ifndef FROM_C_toggle_bank_box_limit
	.section .text.toggle_bank_box_limit,"ax",@progbits
	.globl toggle_bank_box_limit
	.type toggle_bank_box_limit,@function
toggle_bank_box_limit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, edi
	mov edi, 2084597891
	call find_box_definition_by_hash
	mov r14, rax
	test rax, rax
	je .L15d459
	mov rbx, qword ptr [r14 + 72]
	jmp .L15d45b
.L15d459:
	xor ebx, ebx
.L15d45b:
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	xor edx, edx
	test r15d, r15d
	sete sil
	setne dil
	test eax, eax
	je .L15d4b6
	mov cl, sil
	mov dl, dil
	mov eax, 2000000000
	xor esi, esi
	neg rdx
	neg rcx
	or rdx, rax
	or rcx, rax
	movzx eax, word ptr [r14 + 80]
	shl eax, 4
.L15d497:
	cmp rax, rsi
	je .L15d4b6
	cmp dword ptr [rbx + rsi + 8], 2360405567
	jne .L15d4b0
	cmp qword ptr [rbx + rsi], rdx
	jne .L15d4b0
	mov qword ptr [rbx + rsi], rcx
.L15d4b0:
	add rsi, 16
	jmp .L15d497
.L15d4b6:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size toggle_bank_box_limit, . - toggle_bank_box_limit
.endif

// Returns the entry of a box list whose id matches.
.ifndef FROM_C_find_box_by_id
	.section .text.find_box_by_id,"ax",@progbits
	.globl find_box_by_id
	.type find_box_by_id,@function
find_box_by_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, esi
	mov r15, rdi
	call is_valid_pointer
	test eax, eax
	je .L15d50f
	mov r14, qword ptr [r15 + 8]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L15d50f
	movzx r12d, word ptr [r15 + 16]
	xor r13d, r13d
.L15d4f5:
	cmp r12, r13
	je .L15d50f
	mov r15, qword ptr [r14 + 8*r13]
	mov rdi, r15
	call get_box_id
	inc r13
	cmp eax, ebx
	jne .L15d4f5
	jmp .L15d512
.L15d50f:
	xor r15d, r15d
.L15d512:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_box_by_id, . - find_box_by_id
.endif

// Runs a bank transaction between two boxes and logs it.
.ifndef FROM_C_move_money_between_boxes
	.section .text.move_money_between_boxes,"ax",@progbits
	.globl move_money_between_boxes
	.type move_money_between_boxes,@function
move_money_between_boxes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov dword ptr [rbp - 60], r9d
	mov qword ptr [rbp - 56], r8
	mov r12d, ecx
	mov r13, rdx
	mov r15, rsi
	mov rbx, rdi
	call get_scratch_record
	mov qword ptr [rbp - 72], rax
	mov eax, GAME_CODE_24D84B0
	mov rdi, rbx
	xor esi, esi
	mov edx, 2650930603
	xor ecx, ecx
	mov qword ptr [rbp - 88], rbx
	call rax
	xor r14d, r14d
	test rax, rax
	mov rbx, rax
	mov dword ptr [rbp - 44], r12d
	mov qword ptr [rbp - 80], r13
	mov qword ptr [rbp - 96], r15
	sete cl
	setne al
	test r15, r15
	sete dl
	or dl, cl
	jne .L15d5f2
	lea rsi, [rbp - 152]
	mov eax, 2650930603
	mov qword ptr [rsi], GAME_A65D680
	and qword ptr [rsi + 8], 0
	mov qword ptr [rsi + 16], rax
	vmovups xmm0, xmmword ptr [r15 + 32]
	mov r15, qword ptr [rbp - 72]
	lea r14, [r15 + 320]
	vmovups xmmword ptr [rsi + 24], xmm0
	mov qword ptr [rsi + 40], r13
	mov dword ptr [rsi + 48], r12d
	and dword ptr [rsi + 52], 0
	push 56
	pop rdx
	mov rdi, r14
	call memcpy
	mov eax, GAME_CODE_5AC4680
	mov rdi, rbx
	mov rsi, r14
	xor edx, edx
	call rax
	movzx r14d, al
	mov rcx, r15
	jmp .L15d5f9
.L15d5f2:
	mov rcx, qword ptr [rbp - 72]
	mov r14b, al
.L15d5f9:
	cmp qword ptr [rbp - 56], 0
	je .L15d687
	test r14d, r14d
	je .L15d687
	mov rdx, qword ptr [rbp - 56]
	lea r13, [rip + money_transfer_result]
	xor r9d, r9d
	mov rdi, r13
	mov rax, qword ptr [rdx + 32]
	mov qword ptr [rcx], rax
	mov rax, qword ptr [rdx + 40]
	mov qword ptr [rcx + 8], rax
	mov rax, qword ptr [GAME_E0ECE20]
	mov rdx, qword ptr [GAME_E0ECE28]
	and qword ptr [rsp + 24], 0
	mov esi, dword ptr [rbp - 44]
	mov r8d, dword ptr [rbp - 60]
	mov dword ptr [rsp + 32], 1
	mov dword ptr [rsp], 2650930603
	mov qword ptr [rsp + 16], rdx
	mov rdx, qword ptr [rbp - 80]
	mov qword ptr [rsp + 8], rax
	mov eax, GAME_CODE_5AC4C30
	call rax
	mov eax, GAME_CODE_5AC4F00
	mov rdi, rbx
	mov rsi, r13
	xor edx, edx
	call rax
	movzx r14d, al
	mov eax, GAME_CODE_24D4BE0
	mov rdi, r13
	call rax
.L15d687:
	mov r13, qword ptr [rbp - 80]
	test r14d, r14d
	je .L15d6a5
	mov rdi, qword ptr [rbp - 88]
	mov rsi, rbx
	call submit_or_discard_transaction
	mov r14d, dword ptr [rbp - 44]
	mov r15d, eax
	jmp .L15d6c5
.L15d6a5:
	mov r14d, dword ptr [rbp - 44]
	xor r15d, r15d
	test rbx, rbx
	je .L15d6c5
	mov eax, GAME_CODE_3E19EA0
	mov rdi, rbx
	call rax
	mov eax, GAME_CODE_24D4FF0
	mov rdi, rbx
	call rax
.L15d6c5:
	mov rax, qword ptr [rbp - 96]
	test rax, rax
	je .L15d6db
	mov rdi, qword ptr [rax + 48]
	call get_box_id
	mov ebx, eax
	jmp .L15d6dd
.L15d6db:
	xor ebx, ebx
.L15d6dd:
	mov rdi, qword ptr [rbp - 56]
	mov r12d, r14d
	call get_box_id
	mov r8d, eax
	lea rdi, [rip + aBankDOfXFromBo]
	mov esi, r13d
	mov rdx, r12
	mov rcx, rbx
	mov r9d, r15d
	xor eax, eax
	call write_log_line
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size move_money_between_boxes, . - move_money_between_boxes
.endif

// Returns the id from a box's definition pointer, or zero.
.ifndef FROM_C_get_box_id
	.section .text.get_box_id,"ax",@progbits
	.globl get_box_id
	.type get_box_id,@function
get_box_id:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .L15d741
	mov r14, qword ptr [r14 + 56]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L15d741
	mov ebx, dword ptr [r14 + 8]
.L15d741:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_box_id, . - get_box_id
.endif

// Times repeated bank transfers, backing off when the balance key stays unchanged.
.ifndef FROM_C_repeat_bank_top_up
	.section .text.repeat_bank_top_up,"ax",@progbits
	.globl repeat_bank_top_up
	.type repeat_bank_top_up,@function
repeat_bank_top_up:
	push rbp
	push rbx
	mov rax, qword ptr [rsi + 24]
	mov r9d, r8d
	mov r8, rcx
	mov rcx, qword ptr [rsi + 40]
	mov r10, qword ptr [rip + bank_and_items_long_2edd60]
	mov ebx, dword ptr [rip + bank_and_items_int_2edd70]
	xor ebp, ebp
	mov r11, rax
	xor rax, qword ptr [rip + bank_and_items_long_2edd68]
	xor r10, rcx
	inc ebx
	mov qword ptr [rip + bank_and_items_long_2edd60], rcx
	mov ecx, 30
	mov qword ptr [rip + bank_and_items_long_2edd68], r11
	or rax, r10
	mov eax, 1800
	cmove ebp, ebx
	mov dword ptr [rip + bank_and_items_int_2edd70], ebp
	sub ebp, 3
	cmovge ecx, eax
	add ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2edb8c], ecx
	cmp ebp, -3
	ja .L15d7bd
	mov ecx, 2084597891
	pop rbx
	pop rbp
	jmp move_money_between_boxes
.L15d7bd:
	pop rbx
	pop rbp
	ret
	.size repeat_bank_top_up, . - repeat_bank_top_up
.endif

// Binary searches the 104 byte definition table for a hash.
.ifndef FROM_C_find_box_definition_by_hash
	.section .text.find_box_definition_by_hash,"ax",@progbits
	.globl find_box_definition_by_hash
	.type find_box_definition_by_hash,@function
find_box_definition_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_E0EDB10
	call read_game_global_pointer
	mov r15, rax
	test rax, rax
	je .L15d7e4
	mov r14, qword ptr [r15 + 88]
	jmp .L15d7e7
.L15d7e4:
	xor r14d, r14d
.L15d7e7:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L15d7fc
	movzx ecx, word ptr [r15 + 96]
	dec ecx
	jmp .L15d7ff
.L15d7fc:
	push -1
	pop rcx
.L15d7ff:
	xor eax, eax
	xor edx, edx
.L15d803:
	cmp edx, ecx
	jg .L15d830
	lea esi, [rdx + rcx]
	sar esi
	movsxd rdi, esi
	imul rdi, rdi, 104
	mov r8d, dword ptr [r14 + rdi]
	cmp r8d, ebx
	je .L15d82a
	ja .L15d824
	inc esi
	mov edx, esi
	jmp .L15d803
.L15d824:
	dec esi
	mov ecx, esi
	jmp .L15d803
.L15d82a:
	add r14, rdi
	mov rax, r14
.L15d830:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_box_definition_by_hash, . - find_box_definition_by_hash
.endif

// Returns a transaction's id if the game accepts it, otherwise releases it.
.ifndef FROM_C_submit_or_discard_transaction
	.section .text.submit_or_discard_transaction,"ax",@progbits
	.globl submit_or_discard_transaction
	.type submit_or_discard_transaction,@function
submit_or_discard_transaction:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rsi, rsi
	je .L15d87d
	cmp dword ptr [rsi + 364], 0
	mov r14, rsi
	jle .L15d869
	mov eax, GAME_CODE_22C3C60
	mov rsi, r14
	call rax
	test al, al
	je .L15d869
	mov ebx, dword ptr [r14 + 8]
	jmp .L15d87d
.L15d869:
	mov eax, GAME_CODE_3E19EA0
	mov rdi, r14
	call rax
	mov eax, GAME_CODE_24D4FF0
	mov rdi, r14
	call rax
.L15d87d:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size submit_or_discard_transaction, . - submit_or_discard_transaction
.endif

// Logs and shows why an item could not be placed in the world.
.ifndef FROM_C_report_item_drop_failure
	.section .text.report_item_drop_failure,"ax",@progbits
	.globl report_item_drop_failure
	.type report_item_drop_failure,@function
report_item_drop_failure:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, edi
	test esi, esi
	lea rcx, [rip + aNoWorldForm]
	lea rdx, [rip + aSpawnerGaveUpS]
	lea rsi, [rip + aTheGameHasNoWo]
	lea rbx, [rip + aCouldNotPlaceI]
	lea rdi, [rip + aConsDropXS]
	cmove rbx, rsi
	cmove rdx, rcx
	mov rsi, rax
	xor eax, eax
	call write_log_line
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	add rsp, 8
	pop rbx
	pop rbp
	jmp show_refusal_message
	.size report_item_drop_failure, . - report_item_drop_failure
.endif
