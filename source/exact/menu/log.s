// The exact code of menu/log.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Records a failed pointer check in the shared guard ring and logs it.
.ifndef FROM_C_log_bad_pointer_guard
	.section .text.log_bad_pointer_guard,"ax",@progbits
	.globl log_bad_pointer_guard
	.type log_bad_pointer_guard,@function
log_bad_pointer_guard:
	mov r8, rsi
	movabs rsi, 627065227520
	mov rcx, rdx
	mov eax, dword ptr [rsi]
	cmp eax, 1196379207
	je .L499c3
	mov dword ptr [rsi + 4], 0
	mov dword ptr [rsi], 1196379207
.L499c3:
	movabs rdx, 627065227524
	push 1
	pop r9
	mov eax, r9d
	lock
	xadd dword ptr [rdx], eax
	push 48
	pop r10
	xor edx, edx
	div r10d
	imul rax, rdx, 24
	mov edx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rsi + rax + 16], edx
	mov dword ptr [rsi + rax + 20], edi
	mov qword ptr [rsi + rax + 24], r8
	mov qword ptr [rsi + rax + 32], rcx
	lea rsi, [rip + aBoot]
.L49a04:
	mov al, byte ptr [rsi]
	cmp r9d, edi
	jae .L49a24
	test al, al
	je .L49a24
	inc rsi
	mov al, 1
.L49a14:
	test al, al
	je .L49a1f
	mov al, byte ptr [rsi]
	inc rsi
	jmp .L49a14
.L49a1f:
	inc r9d
	jmp .L49a04
.L49a24:
	test al, al
	lea rax, [rip + data_25e0d0]
	lea rdi, [rip + aGuardSXX]
	mov rdx, r8
	cmove rsi, rax
	xor eax, eax
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size log_bad_pointer_guard, . - log_bad_pointer_guard
.endif

// Formats a line, folds repeats and queues it for the menu log.
.ifndef FROM_C_write_log_line
	.section .text.write_log_line,"ax",@progbits
	.globl write_log_line
	.type write_log_line,@function
write_log_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 432
	mov rbx, rdi
	mov qword ptr [rbp - 328], rsi
	mov qword ptr [rbp - 320], rdx
	mov qword ptr [rbp - 312], rcx
	mov qword ptr [rbp - 304], r8
	mov qword ptr [rbp - 296], r9
	test al, al
	je .L49abe
	vmovaps xmmword ptr [rbp - 288], xmm0
	vmovaps xmmword ptr [rbp - 272], xmm1
	vmovaps xmmword ptr [rbp - 256], xmm2
	vmovaps xmmword ptr [rbp - 240], xmm3
	vmovaps xmmword ptr [rbp - 224], xmm4
	vmovaps xmmword ptr [rbp - 208], xmm5
	vmovaps xmmword ptr [rbp - 192], xmm6
	vmovaps xmmword ptr [rbp - 176], xmm7
.L49abe:
	mov r12b, 63
	mov edx, 1048576
	lea rax, [rip + long_2ce9a0]
	xor ecx, ecx
	lea rsi, [rbp - 33]
	lea rdi, [rip + aPsa_0]
.L49ada:
	cmp rcx, 3
	je .L49b11
	mov r9, qword ptr [rax]
	mov r8, qword ptr [rax]
	mov r10, rsi
	sub r10, r8
	sub r8, rsi
	cmp r9, rsi
	cmovbe r8, r10
	cmp qword ptr [rax], 0
	je .L49b08
	cmp r8, rdx
	jae .L49b08
	mov r12b, byte ptr [rcx + rdi]
	mov rdx, r8
.L49b08:
	inc rcx
	add rax, 8
	jmp .L49ada
.L49b11:
	lea rax, [rip + clock_gettime_function]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	cmp qword ptr [rax], 0
	je .L49b9f
	mov rax, qword ptr [rax]
	lea r14, [rbp - 80]
	mov rdi, r14
	call rax
	mov rax, qword ptr [r14]
	test rax, rax
	setle cl
	or cl, byte ptr [rip + log_byte_2d199c]
	test cl, 1
	jne .L49ba1
	lea rcx, [rip + log_guard_function]
	cmp qword ptr [rcx], 0
	je .L49ba1
	lea r14, [rbp - 112]
	lea rdx, [rbp - 160]
	mov rdi, rax
	and qword ptr [r14], 0
	mov rsi, r14
	mov r8, qword ptr [rcx]
	lea rcx, [rbp - 64]
	call r8
	mov rcx, qword ptr [r14]
	test eax, eax
	sete al
	test rcx, rcx
	setg dl
	and dl, al
	mov rax, qword ptr [rbp - 80]
	cmp dl, 1
	jne .L49b96
	sub rcx, rax
	mov qword ptr [rip + log_long_2d19a0], rcx
.L49b96:
	mov byte ptr [rip + log_byte_2d199c], 1
	jmp .L49ba1
.L49b9f:
	xor eax, eax
.L49ba1:
	add rax, qword ptr [rip + log_long_2d19a0]
	mov ecx, 86400
	mov esi, 3600
	cqo
	idiv rcx
	mov rcx, rdx
	xor edx, edx
	mov eax, ecx
	div esi
	mov dword ptr [rbp - 64], eax
	push 60
	pop rsi
	mov eax, ecx
	xor edx, edx
	mov edi, 100000
	lea r14, [rbp - 338]
	div esi
	mov ecx, edx
	xor edx, edx
	div esi
	mov esi, 1000
	mov dword ptr [rbp - 60], edx
	mov dword ptr [rbp - 56], ecx
	mov ecx, dword ptr [rbp - 72]
	xor edx, edx
	mov eax, ecx
	div esi
	xor esi, esi
	xor edx, edx
	mov dword ptr [rbp - 52], eax
	mov eax, ecx
	mov cx, 10
	div edi
	lea rdi, [rbp - 464]
	xor edx, edx
	div cx
	mov ecx, edx
	or cl, 48
	push 10
	pop r8
	push 2
	pop r9
	lea r10, [rip + log_text_25fead]
.L49c21:
	cmp rsi, 4
	je .L49c79
	cmp rsi, 3
	jne .L49c32
	mov byte ptr [rdi], cl
	inc rdi
.L49c32:
	mov eax, dword ptr [rbp + 4*rsi - 64]
	xor edx, edx
	div r8d
	xor edx, edx
	div r8d
	mov eax, dword ptr [rbp + 4*rsi - 64]
	or dl, 48
	mov byte ptr [rdi], dl
	xor edx, edx
	div r8d
	or dl, 48
	mov byte ptr [rdi + 1], dl
	xor eax, eax
	cmp rsi, 2
	sete al
	cmp rsi, 3
	lea rax, [rax + 2*rax]
	cmove rax, r9
	inc rsi
	mov al, byte ptr [rax + r10]
	mov byte ptr [rdi + 2], al
	add rdi, 3
	jmp .L49c21
.L49c79:
	mov ecx, dword ptr [rip + menu_frame_counter]
	lea r8, [rbp - 35]
	lea rdx, [rip + aFUS]
	mov rsi, r14
	xor eax, eax
	mov byte ptr [r8], r12b
	mov byte ptr [r8 + 1], 0
	call format_string
	mov r15, rax
	lea rcx, [rbp - 112]
	lea rsi, [rbp + 16]
	movabs rdx, 206158430216
	lea rax, [rbp - 336]
	mov qword ptr [rcx + 8], rsi
	mov qword ptr [rcx], rdx
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	mov qword ptr [rcx + 16], rax
	call format_string_args
	mov word ptr [rax], 10
	inc rax
	mov r14d, 2166136261
.L49cdf:
	cmp r15, rax
	jae .L49cf7
	movzx ecx, byte ptr [r15]
	inc r15
	xor r14d, ecx
	imul r14d, r14d, 16777619
	jmp .L49cdf
.L49cf7:
	call lock_log_queue
	cmp r14d, dword ptr [rip + log_int_2d19a8]
	mov eax, dword ptr [rip + log_line_count]
	jne .L49d15
	inc eax
	mov dword ptr [rip + log_line_count], eax
	jmp .L49d63
.L49d15:
	test eax, eax
	je .L49d46
	mov ecx, dword ptr [rip + log_line_count]
	lea rbx, [rbp - 160]
	lea rsi, [rbp - 122]
	lea rdx, [rip + aPreviousLineXU]
	xor eax, eax
	mov rdi, rbx
	call format_string
	mov rdi, rbx
	mov byte ptr [rax], 0
	call queue_log_line
.L49d46:
	lea rdi, [rbp - 464]
	mov dword ptr [rip + log_line_count], 0
	mov dword ptr [rip + log_int_2d19a8], r14d
	call queue_log_line
.L49d63:
	mov dword ptr [rip + log_queue_lock], 0
	cmp r12b, 83
	je .L49d7c
	movzx eax, r12b
	cmp eax, 80
	jne .L49d81
.L49d7c:
	call flush_log_to_file
.L49d81:
	add rsp, 432
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size write_log_line, . - write_log_line
.endif

// Writes queued log lines to menu.log and rotates the file.
.ifndef FROM_C_flush_log_to_file
	.section .text.flush_log_to_file,"ax",@progbits
	.globl flush_log_to_file
	.type flush_log_to_file,@function
flush_log_to_file:
	mov eax, dword ptr [rip + log_queue_read_index]
	cmp eax, dword ptr [rip + log_queue_write_index]
	je .Ladd3a
	push 1
	pop rax
	xchg dword ptr [rip + log_flush_requested], eax
	test eax, eax
	je .Ladd3b
.Ladd3a:
	ret
.Ladd3b:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	cmp byte ptr [rip + has_log_been_flushed], 0
	jne .Ladde8
	call get_old_loader_block
	test rax, rax
	je .Ladd86
	movabs rax, 627065227312
	mov byte ptr [rip + has_log_been_flushed], 1
	mov dword ptr [rax], 2
	cmp byte ptr [rip + has_log_been_flushed], 0
	jne .Ladde8
.Ladd86:
	lea rbx, [rip + file_open_function]
	cmp qword ptr [rbx], 0
	je .Ladde8
	cmp qword ptr [rbx + 8], 0
	je .Ladde8
	cmp qword ptr [rbx + 16], 0
	je .Ladde8
	cmp qword ptr [rbx + 24], 0
	je .Ladde8
	cmp qword ptr [rbx + 32], 0
	je .Ladde8
	cmp qword ptr [rbx + 40], 0
	je .Ladde8
	mov byte ptr [rip + has_log_been_flushed], 1
	lea rdi, [rip + aDataLeonida]
	mov esi, 511
	mov rax, qword ptr [rbx + 24]
	call rax
	mov rax, qword ptr [rbx + 24]
	lea rdi, [rip + aDataLeonidaLog]
	mov esi, 511
	call rax
	xor edi, edi
	call open_menu_log
.Ladde8:
	lea r12, [rip + file_open_function]
	xor r14d, r14d
	lea r15, [rip + log_queue_lines]
.Laddf9:
	mov eax, dword ptr [rip + log_queue_read_index]
	cmp eax, dword ptr [rip + log_queue_write_index]
	je .Ladefd
	cmp r14d, 6
	jb .Lade1e
	cmp dword ptr [rip + log_file_handle], 0
	jns .Ladefd
.Lade1e:
	call lock_log_queue
	mov eax, dword ptr [rip + log_queue_read_index]
	xor ecx, ecx
	and eax, 63
	shl eax, 7
	add rax, r15
.Lade34:
	mov dl, byte ptr [rax + rcx]
	mov byte ptr [rbp + rcx - 176], dl
	inc rcx
	test dl, dl
	jne .Lade34
	inc dword ptr [rip + log_queue_read_index]
	mov dword ptr [rip + log_queue_lock], 0
	mov edi, dword ptr [rip + log_file_handle]
	test edi, edi
	js .Ladef5
	push -1
	pop r13
.Lade67:
	cmp byte ptr [rbp + r13 - 175], 0
	lea r13, [r13 + 1]
	jne .Lade67
	mov eax, dword ptr [rip + log_bytes_written]
	add eax, r13d
	cmp eax, 262145
	jl .Ladeb4
	mov rax, qword ptr [r12 + 16]
	call rax
	mov rax, qword ptr [r12 + 32]
	lea rdi, [rip + aDataLeonidaLog_0]
	lea rsi, [rip + aDataLeonidaLog_1]
	call rax
	push 1
	pop rdi
	call open_menu_log
	mov edi, dword ptr [rip + log_file_handle]
	test edi, edi
	js .Ladef5
.Ladeb4:
	mov rax, qword ptr [r12 + 8]
	lea rsi, [rbp - 176]
	mov rdx, r13
	call rax
	mov rbx, rax
	test ebx, ebx
	js .Laded5
	add dword ptr [rip + log_bytes_written], r13d
	jmp .Ladef5
.Laded5:
	mov rax, qword ptr [r12 + 16]
	mov edi, dword ptr [rip + log_file_handle]
	call rax
	or dword ptr [rip + log_file_handle], -1
	movabs rax, 627065227312
	mov dword ptr [rax], ebx
.Ladef5:
	inc r14d
	jmp .Laddf9
.Ladefd:
	mov dword ptr [rip + log_flush_requested], 0
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size flush_log_to_file, . - flush_log_to_file
.endif

// Waits for and takes the log lock.
.ifndef FROM_C_lock_log_queue
	.section .text.lock_log_queue,"ax",@progbits
	.globl lock_log_queue
	.type lock_log_queue,@function
lock_log_queue:
	push 1
	pop rax
.Ldfd11:
	mov ecx, eax
	xchg dword ptr [rip + log_queue_lock], ecx
	test ecx, ecx
	je .Ldfd21
	pause
	jmp .Ldfd11
.Ldfd21:
	ret
	.size lock_log_queue, . - lock_log_queue
.endif

// Copies a line into the 64-slot log queue or counts it as dropped.
.ifndef FROM_C_queue_log_line
	.section .text.queue_log_line,"ax",@progbits
	.globl queue_log_line
	.type queue_log_line,@function
queue_log_line:
	mov eax, dword ptr [rip + log_queue_write_index]
	sub eax, dword ptr [rip + log_queue_read_index]
	cmp eax, 64
	jb .Ldfd3a
	inc dword ptr [rip + int_2d19bc]
	ret
.Ldfd3a:
	mov ecx, dword ptr [rip + log_queue_write_index]
	lea rax, [rip + log_queue_lines]
	xor edx, edx
	and ecx, 63
	shl ecx, 7
	add rcx, rax
.Ldfd52:
	cmp edx, 127
	je .Ldfd69
	mov sil, byte ptr [rdi + rdx]
	mov byte ptr [rcx + rdx], sil
	test sil, sil
	je .Ldfd69
	inc rdx
	jmp .Ldfd52
.Ldfd69:
	mov ecx, dword ptr [rip + log_queue_write_index]
	and ecx, 63
	shl ecx, 7
	mov byte ptr [rcx + rax + 127], 0
	mov eax, dword ptr [rip + log_queue_write_index]
	inc eax
	mov dword ptr [rip + log_queue_write_index], eax
	ret
	.size queue_log_line, . - queue_log_line
.endif

// Appends a line made of a marker, label and value to a text buffer.
.ifndef FROM_C_append_info_line
	.section .text.append_info_line,"ax",@progbits
	.globl append_info_line
	.type append_info_line,@function
append_info_line:
	mov rax, rdi
	lea r9, [rsi - 4]
	cmp rax, r9
	jae .L173ad4
	add rsi, -2
	mov byte ptr [rax], dl
.L173a99:
	inc rax
	test rcx, rcx
	je .L173ac7
	mov dl, byte ptr [rcx]
	test dl, dl
	je .L173ac7
	cmp rax, rsi
	jae .L173ac7
	mov byte ptr [rax], dl
	inc rcx
	jmp .L173a99
.L173ab3:
	mov cl, byte ptr [r8]
	test cl, cl
	je .L173acc
	cmp rax, rsi
	jae .L173acc
	mov byte ptr [rax], cl
	inc rax
	inc r8
.L173ac7:
	test r8, r8
	jne .L173ab3
.L173acc:
	mov word ptr [rax], 10
	inc rax
.L173ad4:
	ret
	.size append_info_line, . - append_info_line
.endif

// Opens the menu log file, truncating or appending, and records its size.
.ifndef FROM_C_open_menu_log
	.section .text.open_menu_log,"ax",@progbits
	.globl open_menu_log
	.type open_menu_log,@function
open_menu_log:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rip + file_open_function]
	xor esi, esi
	test edi, edi
	lea rdi, [rip + aDataLeonidaLog_0]
	mov edx, 438
	setne sil
	shl esi, 10
	or esi, 521
	mov rax, qword ptr [rbx]
	call rax
	mov dword ptr [rip + log_file_handle], eax
	test eax, eax
	push 1
	pop rcx
	cmovs ecx, eax
	movabs rdx, 627065227312
	mov dword ptr [rdx], ecx
	mov edi, dword ptr [rip + log_file_handle]
	test edi, edi
	js .L1a9b33
	mov rax, qword ptr [rbx + 40]
	push 2
	pop rdx
	xor esi, esi
	call rax
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	jmp .L1a9b35
.L1a9b33:
	xor eax, eax
.L1a9b35:
	mov dword ptr [rip + log_bytes_written], eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size open_menu_log, . - open_menu_log
.endif

// Logs eight values of a wheel list entry.
.ifndef FROM_C_log_wheel_list_entry
	.section .text.log_wheel_list_entry,"ax",@progbits
	.globl log_wheel_list_entry
	.type log_wheel_list_entry,@function
log_wheel_list_entry:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rax, rsi
	mov ecx, edx
	mov rsi, rdi
	lea rdi, [rip + aRwheelListSXXX]
	vmovups ymm0, ymmword ptr [rax + rcx + 16]
	mov r8, qword ptr [rax + rcx]
	mov r9, qword ptr [rax + rcx + 8]
	mov rdx, rax
	xor eax, eax
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call write_log_line
	add rsp, 32
	pop rbp
	ret
	.size log_wheel_list_entry, . - log_wheel_list_entry
.endif
