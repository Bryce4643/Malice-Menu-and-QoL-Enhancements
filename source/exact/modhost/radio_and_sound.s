// The exact code of modhost/radio_and_sound.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Unsure: forwards to a routine next to the sound setting.
.ifndef FROM_C_forward_to_sound_query
	.section .text.forward_to_sound_query,"ax",@progbits
	.globl forward_to_sound_query
	.type forward_to_sound_query,@function
forward_to_sound_query:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp report_sound_statistics
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_sound_query, . - forward_to_sound_query
.endif

// Unsure: sets up the next of eight 696-byte voice objects with their method tables.
.ifndef FROM_C_create_audio_voice_object
	.section .text.create_audio_voice_object,"ax",@progbits
	.globl create_audio_voice_object
	.type create_audio_voice_object,@function
create_audio_voice_object:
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
	mov ebx, edx
	mov eax, dword ptr [rip + radio_and_sound_int_2aa200]
	lea ecx, [rax + 1]
	lea edx, [rax + 7]
	test eax, eax
	cmovns edx, eax
	mov dword ptr [rip + radio_and_sound_int_2aa200], ecx
	and edx, -8
	sub eax, edx
	cdqe
	imul rax, rax, 696
	lea rcx, [rip + radio_and_sound_data_2a8c40]
	lea r14, [rcx + rax]
	lea r15, [rax + rcx]
	add r15, 8
	mov edx, 688
	mov rdi, r15
	xor esi, esi
	call memset
	lea rax, [rip + radio_and_sound_data_1ea130]
	mov qword ptr [r15 - 8], rax
	lea rax, [rip + radio_and_sound_pointer_1ea150]
	mov qword ptr [r15 + 360], rax
	mov byte ptr [r15 + 381], 1
	mov dword ptr [r15 + 388], ebx
	mov rax, r14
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
	.size create_audio_voice_object, . - create_audio_voice_object
.endif

// Unsure: calls a query and writes a count limited to the caller's maximum.
.ifndef FROM_C_call_guarded_size_query
	.section .text.call_guarded_size_query,"ax",@progbits
	.globl call_guarded_size_query
	.type call_guarded_size_query,@function
call_guarded_size_query:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 400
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
	mov rbx, r9
	mov rax, qword ptr [rbp + 48]
	test r9, r9
	je .L580f8
	cmp edx, 2084597891
	je .L580f8
	test rax, rax
	jne .L580f8
	cmp qword ptr [rbx + 8], 0
	je .L5815f
	cmp dword ptr [rbx], 0
	je .L5815f
	lea rax, [rbp - 424]
	mov edi, edx
	mov rsi, r8
	mov rdx, rax
	call describe_inventory_item
	mov r14d, eax
	test eax, eax
	jne .L580f0
	lea rsi, [rbp - 424]
	mov eax, dword ptr [rsi + 224]
	mov ecx, dword ptr [rbx]
	cmp eax, ecx
	cmovb ecx, eax
	mov dword ptr [rbx + 4], ecx
	mov rdi, qword ptr [rbx + 8]
	imul rdx, rcx, 56
	call memcpy_import
.L580f0:
	test r14d, r14d
	sete al
	jmp .L58161
.L580f8:
	cmp edx, 2084597891
	jne .L5815f
	test r8, r8
	jle .L5815f
	test rbx, rbx
	je .L5815f
	cmp qword ptr [rbx + 8], 0
	je .L5815f
	cmp dword ptr [rbx], 0
	je .L5815f
	lea rcx, [rip + radio_and_sound_data_189e8c]
	cmp rax, rcx
	je .L5813b
	lea rcx, [rip + radio_and_sound_data_189e90]
	mov qword ptr [rbp - 424], 0
	cmp rax, rcx
	jne .L5815f
	jmp .L58146
.L5813b:
	mov qword ptr [rbp - 424], 0
.L58146:
	mov r14d, dword ptr [rcx]
	lea rdx, [rbp - 424]
	mov edi, r14d
	mov rsi, r8
	call list_money_item_amounts
	test eax, eax
	je .L581ab
.L5815f:
	xor eax, eax
.L58161:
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
	add rsp, 400
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.L581ab:
	mov rax, qword ptr [rbp - 424]
	mov rcx, r14
	add rcx, 1470889984
	lea edx, [r14 + 1355218944]
	mov r8, qword ptr [rbx + 8]
	mov r9d, 1
	mov qword ptr [r8], r9
	mov qword ptr [r8 + 8], r9
	mov qword ptr [r8 + 16], rcx
	mov qword ptr [r8 + 24], r9
	mov qword ptr [r8 + 32], rax
	mov qword ptr [r8 + 40], 0
	mov dword ptr [r8 + 48], edx
	mov dword ptr [r8 + 52], 0
	mov dword ptr [rbx + 4], 1
	mov al, 1
	jmp .L58161
	test rcx, rcx
	je inside_5829f
	.size call_guarded_size_query, . - call_guarded_size_query
.endif

// Unsure: fills a structure for one of two known ids, else copies given data.
.ifndef FROM_C_fill_audio_format_query
	.section .text.fill_audio_format_query,"ax",@progbits
	.globl fill_audio_format_query
	.type fill_audio_format_query,@function
fill_audio_format_query:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 24
	mov eax, dword ptr [rbp + 48]
	cmp edx, 2084597891
	jne .L58266
	lea rdx, [rcx + 24]
	xor r9d, r9d
	lea r10, [rip + radio_and_sound_data_189e8c]
	xorps xmm0, xmm0
	xor r11d, r11d
.L58234:
	mov esi, dword ptr [r11 + r10]
	lea edi, [rsi + 1355218944]
	cmp edi, eax
	jne .L5825a
	mov dword ptr [rcx], 3299270657
	mov dword ptr [rcx + 4], esi
	mov qword ptr [rcx + 8], r8
	mov dword ptr [rcx + 16], r9d
	mov dword ptr [rdx + 16], r9d
	movups xmmword ptr [rdx], xmm0
.L5825a:
	add r11, 4
	cmp r11, 8
	jne .L58234
	jmp .L58298
.L58266:
	test edx, edx
	je .L58298
	test r9, r9
	je .L58298
	movups xmm0, xmmword ptr [r9]
	movups xmmword ptr [rbp - 32], xmm0
	mov r9d, 3299270657
	mov qword ptr [rcx], r9
	mov qword ptr [rcx + 8], r8
	mov dword ptr [rcx + 16], edx
	movups xmm0, xmmword ptr [rbp - 36]
	movups xmmword ptr [rcx + 20], xmm0
	mov edx, dword ptr [rbp - 20]
	mov dword ptr [rcx + 36], edx
	mov dword ptr [rcx + 40], eax
.L58298:
	add rsp, 24
	pop rdi
	pop rsi
	pop rbp
	.globl inside_5829f
inside_5829f:
	ret
	test rdx, rdx
	je inside_58346
	cmp dword ptr [rdx], 3299270657
	jne inside_58346
	.size fill_audio_format_query, . - fill_audio_format_query
.endif

// Unsure: adds a buffer or byte count to a voice object's queue.
.ifndef FROM_C_submit_voice_buffer
	.section .text.submit_voice_buffer,"ax",@progbits
	.globl submit_voice_buffer
	.type submit_voice_buffer,@function
submit_voice_buffer:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 224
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
	mov esi, dword ptr [rdx + 16]
	test esi, esi
	je .L58349
	movups xmm0, xmmword ptr [rdx + 24]
	lea rax, [rbp - 240]
	movaps xmmword ptr [rax], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rax + 16], xmm0
	mov r8, qword ptr [rdx + 8]
	mov qword ptr [rax + 32], r8
	mov qword ptr [rax + 40], 0
	mov edx, dword ptr [rdx + 40]
	mov dword ptr [rax + 48], edx
	mov dword ptr [rax + 52], 0
	mov rdi, rcx
	mov edx, 1
	mov rcx, rax
	call queue_voice_buffer
	jmp .L58360
	.globl inside_58346
inside_58346:
	xor eax, eax
	ret
.L58349:
	mov esi, dword ptr [rdx + 4]
	mov rax, qword ptr [rdx + 8]
	mov rdi, rcx
	mov edx, 1
	mov rcx, rax
	call add_voice_stream_bytes
.L58360:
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
	add rsp, 224
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + standin_do_nothing_e]
	jmp inside_434d7
	lea rax, [rip + start_voice_if_given]
	jmp inside_434d7
	lea rax, [rip + standin_do_nothing_f]
	jmp inside_434d7
	.size submit_voice_buffer, . - submit_voice_buffer
.endif

// Unsure: answers a property query for known ids by filling a description.
.ifndef FROM_C_get_audio_property_info
	.section .text.get_audio_property_info,"ax",@progbits
	.globl get_audio_property_info
	.type get_audio_property_info,@function
get_audio_property_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 400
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
	mov rbx, r9
	mov r14, r8
	mov rax, qword ptr [rbp + 48]
	test r9, r9
	je .L58490
	cmp edx, 2084597891
	je .L58490
	test rax, rax
	jne .L58490
	cmp qword ptr [rbx + 8], 0
	je .L58566
	cmp dword ptr [rbx], 0
	je .L58566
	lea rax, [rbp - 440]
	mov edi, edx
	mov rsi, r14
	mov rdx, rax
	call forward_item_description
	test eax, eax
	jne .L58566
	lea rsi, [rbp - 440]
	mov eax, dword ptr [rsi + 224]
	mov ecx, dword ptr [rbx]
	cmp eax, ecx
	cmovb ecx, eax
	mov dword ptr [rbx + 4], ecx
	mov rdi, qword ptr [rbx + 8]
	imul rdx, rcx, 56
	call memcpy_import
	jmp .L58561
.L58490:
	xor r15d, r15d
	cmp edx, 2084597891
	jne .L58569
	test r14, r14
	jle .L58569
	test rbx, rbx
	je .L58569
	cmp qword ptr [rbx + 8], 0
	je .L58566
	cmp dword ptr [rbx], 0
	je .L58566
	lea rcx, [rip + radio_and_sound_data_189e8c]
	cmp rax, rcx
	je .L584e1
	lea rcx, [rip + radio_and_sound_data_189e90]
	cmp rax, rcx
	jne .L58566
.L584e1:
	mov r12d, dword ptr [rcx]
	test r12, r12
	je .L58566
	xor r15d, r15d
	lea rsi, [rbp - 440]
	mov qword ptr [rsi], r15
	mov edi, r12d
	call get_player_money_value
	mov ecx, 0
	test eax, eax
	jne .L5850e
	mov rcx, qword ptr [rbp - 440]
.L5850e:
	test rcx, rcx
	jle .L58569
	cmp rcx, r14
	cmovl r14, rcx
	mov rax, r12
	add rax, 1470889984
	lea ecx, [r12 + 1355218944]
	mov rdx, qword ptr [rbx + 8]
	mov r8d, 1
	mov qword ptr [rdx], r8
	mov qword ptr [rdx + 8], r8
	mov qword ptr [rdx + 16], rax
	mov qword ptr [rdx + 24], r8
	mov qword ptr [rdx + 32], r14
	mov qword ptr [rdx + 40], 0
	mov dword ptr [rdx + 48], ecx
	mov dword ptr [rdx + 52], 0
	mov dword ptr [rbx + 4], 1
.L58561:
	mov r15b, 1
	jmp .L58569
.L58566:
	xor r15d, r15d
.L58569:
	mov eax, r15d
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
	add rsp, 400
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	test rdx, rdx
	.byte 0x74,0x77
	.size get_audio_property_info, . - get_audio_property_info
.endif

// Unsure: adds a buffer to a voice object's queue with the end flag off.
.ifndef FROM_C_submit_voice_buffer_without_flag
	.section .text.submit_voice_buffer_without_flag,"ax",@progbits
	.globl submit_voice_buffer_without_flag
	.type submit_voice_buffer_without_flag,@function
submit_voice_buffer_without_flag:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 224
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
	mov esi, dword ptr [rdx + 48]
	test esi, esi
	je .L5863d
	cmp esi, 2084597891
	jne .L58641
	cmp qword ptr [rdx + 24], 1470889985
	jne .L5863d
	mov rax, qword ptr [rdx + 40]
	mov rdi, rcx
	mov esi, 1
	xor edx, edx
	mov rcx, rax
	call add_voice_stream_bytes
	jmp .L5866f
	.globl inside_5863a
inside_5863a:
	xor eax, eax
	ret
.L5863d:
	xor eax, eax
	jmp .L5866f
.L58641:
	xorps xmm0, xmm0
	lea rax, [rbp - 240]
	movaps xmmword ptr [rax], xmm0
	movups xmm1, xmmword ptr [rdx + 24]
	movaps xmmword ptr [rax + 16], xmm1
	mov rdx, qword ptr [rdx + 40]
	mov qword ptr [rax + 32], rdx
	movups xmmword ptr [rax + 40], xmm0
	mov rdi, rcx
	xor edx, edx
	mov rcx, rax
	call queue_voice_buffer
.L5866f:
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
	add rsp, 224
	pop rdi
	pop rsi
	pop rbp
	ret
	.size submit_voice_buffer_without_flag, . - submit_voice_buffer_without_flag
.endif

// Unsure: returns the device count of the first kind.
.ifndef FROM_C_count_audio_devices_type_one
	.section .text.count_audio_devices_type_one,"ax",@progbits
	.globl count_audio_devices_type_one
	.type count_audio_devices_type_one,@function
count_audio_devices_type_one:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	lea rsi, [rbp - 16]
	mov qword ptr [rsi], rbx
	mov edi, 1
	call get_player_money_value
	test eax, eax
	jne .L586da
	mov rbx, qword ptr [rbp - 16]
.L586da:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size count_audio_devices_type_one, . - count_audio_devices_type_one
.endif

// Unsure: returns the device count of the second kind.
.ifndef FROM_C_count_audio_devices_type_zero
	.section .text.count_audio_devices_type_zero,"ax",@progbits
	.globl count_audio_devices_type_zero
	.type count_audio_devices_type_zero,@function
count_audio_devices_type_zero:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	lea rsi, [rbp - 16]
	mov qword ptr [rsi], rbx
	xor edi, edi
	call get_player_money_value
	test eax, eax
	jne .L5870a
	mov rbx, qword ptr [rbp - 16]
.L5870a:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size count_audio_devices_type_zero, . - count_audio_devices_type_zero
.endif

// Unsure: adds the device counts of both kinds.
.ifndef FROM_C_count_all_audio_devices
	.section .text.count_all_audio_devices,"ax",@progbits
	.globl count_all_audio_devices
	.type count_all_audio_devices,@function
count_all_audio_devices:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	xor ebx, ebx
	lea rsi, [rbp - 24]
	mov qword ptr [rsi], rbx
	mov edi, 1
	call get_player_money_value
	mov r14d, 0
	test eax, eax
	jne .L58740
	mov r14, qword ptr [rbp - 24]
.L58740:
	lea rsi, [rbp - 24]
	mov qword ptr [rsi], rbx
	xor edi, edi
	call get_player_money_value
	test eax, eax
	jne .L58756
	mov rbx, qword ptr [rbp - 24]
.L58756:
	add rbx, r14
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size count_all_audio_devices, . - count_all_audio_devices
.endif

// Unsure: tells whether the device count query succeeds.
.ifndef FROM_C_has_audio_device_query
	.section .text.has_audio_device_query,"ax",@progbits
	.globl has_audio_device_query
	.type has_audio_device_query,@function
has_audio_device_query:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rsi, [rbp - 8]
	mov edi, 1
	call get_player_money_value
	xor ecx, ecx
	test eax, eax
	sete cl
	mov eax, ecx
	add rsp, 16
	pop rbp
	ret
	.size has_audio_device_query, . - has_audio_device_query
.endif

// Unsure: returns a static object for one of two known ids.
.ifndef FROM_C_get_interface_by_id
	.section .text.get_interface_by_id,"ax",@progbits
	.globl get_interface_by_id
	.type get_interface_by_id,@function
get_interface_by_id:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
	cmp edi, 1415227194
	lea rax, [rip + radio_and_sound_data_189e90]
	cmove rcx, rax
	cmp edi, 2532499041
	lea rax, [rip + radio_and_sound_data_189e8c]
	cmovne rax, rcx
	pop rbp
	ret
	.size get_interface_by_id, . - get_interface_by_id
.endif

// Unsure: returns the static device record when the id matches.
.ifndef FROM_C_find_audio_device_by_id
	.section .text.find_audio_device_by_id,"ax",@progbits
	.globl find_audio_device_by_id
	.type find_audio_device_by_id,@function
find_audio_device_by_id:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, edi
	lea r14, [rbp - 20]
	mov rdi, r14
	call get_player_index_and_object
	mov ecx, dword ptr [r14]
	mov dword ptr [rip + radio_and_sound_int_2a89f4], ecx
	lea rax, [rip + radio_and_sound_data_2a8bf0]
	mov qword ptr [rip + radio_and_sound_long_2a8b80], rax
	mov qword ptr [rip + radio_and_sound_long_2a89f8], rax
	xor eax, eax
	test ebx, ebx
	je .L5881a
	cmp ecx, ebx
	jne .L5881a
	lea rsi, [rbp - 32]
	mov edi, 1
	call get_player_money_value
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	lea rcx, [rip + radio_and_sound_data_2a89e8]
	cmove rax, rcx
.L5881a:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_audio_device_by_id, . - find_audio_device_by_id
.endif

// Unsure: passes a given record on, else returns zero.
.ifndef FROM_C_read_device_record_if_set
	.section .text.read_device_record_if_set,"ax",@progbits
	.globl read_device_record_if_set
	.type read_device_record_if_set,@function
read_device_record_if_set:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L58832
	pop rbp
	jmp get_person_object_of_handle
.L58832:
	xor eax, eax
	pop rbp
	ret
	.size read_device_record_if_set, . - read_device_record_if_set
.endif

// Unsure: returns a value for the static device record.
.ifndef FROM_C_get_device_record_value
	.section .text.get_device_record_value,"ax",@progbits
	.globl get_device_record_value
	.type get_device_record_value,@function
get_device_record_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + radio_and_sound_data_2a89e8]
	xor ebx, ebx
	cmp rdi, rax
	jne .L58860
	lea rsi, [rbp - 16]
	mov qword ptr [rsi], rbx
	xor edi, edi
	call get_player_money_value
	test eax, eax
	jne .L58860
	mov rbx, qword ptr [rbp - 16]
.L58860:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_device_record_value, . - get_device_record_value
.endif

// Unsure: starts a playback for an id and returns a new handle number.
.ifndef FROM_C_start_sound_by_id
	.section .text.start_sound_by_id,"ax",@progbits
	.globl start_sound_by_id
	.type start_sound_by_id,@function
start_sound_by_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 248
	mov rbx, rsi
	mov qword ptr [rbp - 32], 0
	cmp edx, 2084597891
	jne .L588a2
	test rcx, rcx
	jle .L588ee
	lea rdx, [rbp - 32]
	xor edi, edi
	mov rsi, rcx
	call give_player_money
	jmp .L588d0
.L588a2:
	mov r14d, r8d
	mov r15d, edx
	lea rdx, [rbp - 264]
	mov edi, r15d
	mov rsi, rcx
	call describe_inventory_item
	test eax, eax
	jne .L588ee
	lea rdx, [rbp - 264]
	mov edi, r15d
	mov esi, r14d
	call give_item_and_report
.L588d0:
	test rbx, rbx
	je .L588ee
	test eax, eax
	jne .L588ee
	mov eax, dword ptr [rip + radio_and_sound_int_2a8c30]
	inc eax
	mov dword ptr [rip + radio_and_sound_int_2a8c30], eax
	and eax, 2147483647
	mov dword ptr [rbx], eax
.L588ee:
	add rsp, 248
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	lea rax, [rip + standin_do_nothing_d]
	jmp inside_434d7
	lea rax, [rip + free_audio_voice_object]
	jmp inside_434d7
	.size start_sound_by_id, . - start_sound_by_id
.endif

// Marks the matching voice object as unused.
.ifndef FROM_C_free_audio_voice_object
	.section .text.free_audio_voice_object,"ax",@progbits
	.globl free_audio_voice_object
	.type free_audio_voice_object,@function
free_audio_voice_object:
	push rbp
	mov rbp, rsp
	lea rax, [rip + radio_and_sound_data_2a8c40]
	sub rdi, rax
	xor ecx, ecx
.L5892a:
	cmp rdi, rcx
	jne .L58939
	cmp byte ptr [rcx + rax + 389], 0
	jne .L5894b
.L58939:
	add rcx, 696
	cmp rcx, 5568
	jne .L5892a
	jmp .L58953
.L5894b:
	mov byte ptr [rcx + rax + 389], 0
.L58953:
	pop rbp
	ret
	.size free_audio_voice_object, . - free_audio_voice_object
.endif

// Stores a buffer in a live voice object's ring and counts it.
.ifndef FROM_C_queue_voice_buffer
	.section .text.queue_voice_buffer,"ax",@progbits
	.globl queue_voice_buffer
	.type queue_voice_buffer,@function
queue_voice_buffer:
	push rbp
	mov rbp, rsp
	lea rax, [rip + radio_and_sound_data_2a8c40]
	sub rdi, rax
	xor r8d, r8d
.L58966:
	cmp rdi, r8
	jne .L58976
	cmp byte ptr [r8 + rax + 389], 0
	jne .L5898d
.L58976:
	add r8, 696
	cmp r8, 5568
	jne .L58966
.L58986:
	xor eax, eax
	jmp .L58a2f
.L5898d:
	cmp qword ptr [rcx + 32], 0
	jle .L58986
	mov edi, dword ptr [r8 + rax + 364]
	mov r9d, dword ptr [r8 + rax + 624]
	cmp r9, 4
	je .L58a0a
	test edi, edi
	je .L589c2
	cmp dword ptr [r8 + rax + 392], esi
	jne .L58a0a
	cmp byte ptr [r8 + rax + 388], dl
	jne .L58a0a
.L589c2:
	lea r10d, [r9 + 1]
	lea r11, [rax + r8]
	mov dword ptr [r8 + rax + 624], r10d
	imul r9, r9, 56
	mov r10, qword ptr [rcx + 48]
	mov qword ptr [r9 + r11 + 448], r10
	movups xmm0, xmmword ptr [rcx]
	movups xmm1, xmmword ptr [rcx + 16]
	movups xmm2, xmmword ptr [rcx + 32]
	movups xmmword ptr [r9 + r11 + 432], xmm2
	movups xmmword ptr [r9 + r11 + 416], xmm1
	movups xmmword ptr [r9 + r11 + 400], xmm0
	jmp .L58a13
.L58a0a:
	mov byte ptr [r8 + rax + 390], 1
.L58a13:
	mov dword ptr [r8 + rax + 392], esi
	mov byte ptr [r8 + rax + 388], dl
	inc edi
	mov dword ptr [r8 + rax + 364], edi
	mov al, 1
.L58a2f:
	pop rbp
	ret
	.size queue_voice_buffer, . - queue_voice_buffer
.endif

// Unsure: adds a streamed length to a live voice object.
.ifndef FROM_C_add_voice_stream_bytes
	.section .text.add_voice_stream_bytes,"ax",@progbits
	.globl add_voice_stream_bytes
	.type add_voice_stream_bytes,@function
add_voice_stream_bytes:
	push rbp
	mov rbp, rsp
	lea rax, [rip + radio_and_sound_data_2a8c40]
	sub rdi, rax
	xor r8d, r8d
.L58a42:
	cmp rdi, r8
	jne .L58a52
	cmp byte ptr [r8 + rax + 389], 0
	jne .L58a66
.L58a52:
	add r8, 696
	cmp r8, 5568
	jne .L58a42
.L58a62:
	xor eax, eax
	jmp .L58ac3
.L58a66:
	test rcx, rcx
	jle .L58a62
	mov edi, dword ptr [r8 + rax + 364]
	test edi, edi
	je .L58a9f
	cmp dword ptr [r8 + rax + 392], 0
	jne .L58a96
	cmp dword ptr [r8 + rax + 384], esi
	jne .L58a96
	cmp byte ptr [r8 + rax + 388], dl
	je .L58a9f
.L58a96:
	mov byte ptr [r8 + rax + 390], 1
.L58a9f:
	mov dword ptr [r8 + rax + 384], esi
	mov byte ptr [r8 + rax + 388], dl
	add qword ptr [r8 + rax + 376], rcx
	inc edi
	mov dword ptr [r8 + rax + 364], edi
	mov al, 1
.L58ac3:
	pop rbp
	ret
	.size add_voice_stream_bytes, . - add_voice_stream_bytes
.endif

// Unsure: continues only when a voice pointer is given.
.ifndef FROM_C_start_voice_if_given
	.section .text.start_voice_if_given,"ax",@progbits
	.globl start_voice_if_given
	.type start_voice_if_given,@function
start_voice_if_given:
	test rdx, rdx
	.byte 0x74,0x47
	.size start_voice_if_given, . - start_voice_if_given
.endif

// Unsure: starts playback for a live voice object and returns a handle number.
.ifndef FROM_C_start_voice_playback
	.section .text.start_voice_playback,"ax",@progbits
	.globl start_voice_playback
	.type start_voice_playback,@function
start_voice_playback:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rdx
	mov rbx, rsi
	lea rcx, [rip + radio_and_sound_data_2a8c40]
	sub rcx, qword ptr [rdx]
	lea rdx, [rip + radio_and_sound_data_2a8dd0]
	xor esi, esi
.L58aef:
	cmp rcx, rsi
	jne .L58afa
	cmp byte ptr [rdx - 11], 0
	jne .L58b18
.L58afa:
	add rdx, 696
	add rsi, -696
	cmp rsi, -5568
	jne .L58aef
.L58b11:
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_58b17
inside_58b17:
	ret
.L58b18:
	mov byte ptr [rdx - 11], 0
	xor ecx, ecx
	mov qword ptr [rax], rcx
	mov qword ptr [rbp - 16], rcx
	cmp byte ptr [rdx - 10], 0
	jne .L58b11
	cmp dword ptr [rdx - 36], 0
	je .L58b11
	mov edi, dword ptr [rdx - 8]
	mov al, byte ptr [rdx - 12]
	test edi, edi
	je .L58b49
	mov esi, dword ptr [rdx - 4]
	test al, al
	je .L58b5f
	call give_item_and_report
	jmp .L58b6b
.L58b49:
	mov edi, dword ptr [rdx - 16]
	mov rsi, qword ptr [rdx - 24]
	test al, al
	je .L58b66
	lea rdx, [rbp - 16]
	call give_player_money
	jmp .L58b6b
.L58b5f:
	call remove_item_and_report
	jmp .L58b6b
.L58b66:
	call take_player_money
.L58b6b:
	test rbx, rbx
	je .L58b11
	test eax, eax
	jne .L58b11
	mov eax, dword ptr [rip + radio_and_sound_int_2a8c30]
	inc eax
	mov dword ptr [rip + radio_and_sound_int_2a8c30], eax
	and eax, 2147483647
	mov dword ptr [rbx], eax
	jmp .L58b11
	.size start_voice_playback, . - start_voice_playback
.endif

// Watches the vehicle radio and starts or stops tracks of a script's station.
.ifndef FROM_C_update_script_radio_station
	.section .text.update_script_radio_station,"ax",@progbits
	.globl update_script_radio_station
	.type update_script_radio_station,@function
update_script_radio_station:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 832
	call get_game_tick_time
	sub eax, dword ptr [rip + radio_and_sound_int_384f48]
	cmp eax, 1000
	jb .L83f65
	call get_game_tick_time
	mov dword ptr [rip + radio_and_sound_int_384f48], eax
	call restore_added_stations
.L83f65:
	lea rsi, [rbp - 864]
	mov qword ptr [rsi], 1
	mov qword ptr [rsi + 8], 0
	movabs rdi, 5995452557088229000
	mov edx, 1
	call call_game_native
	xor r15d, r15d
	cmp byte ptr [rax], 0
	je .L83fcb
	call get_current_radio_station
	mov ebx, eax
	xor r14d, r14d
	test eax, eax
	sete al
	je .L83fd6
	mov ecx, dword ptr [rip + int_383c70]
	test ecx, ecx
	jle .L83fd6
	lea r14, [rip + radio_and_sound_data_383c80]
.L83fb9:
	cmp dword ptr [r14], ebx
	je .L83fd4
	add r14, 100
	dec rcx
	jne .L83fb9
	xor eax, eax
	jmp .L83fcf
.L83fcb:
	mov al, 1
	xor ebx, ebx
.L83fcf:
	xor r14d, r14d
	jmp .L83fd6
.L83fd4:
	xor eax, eax
.L83fd6:
	mov esi, dword ptr [rip + radio_and_sound_int_384f40]
	test r14, r14
	cmovne r15d, ebx
	cmp esi, r15d
	jne .L83ff4
	cmp byte ptr [rip + radio_and_sound_byte_384f50], 0
	sete al
	jmp .L84051
.L83ff4:
	cmp dword ptr [rip + radio_and_sound_int_384f44], 0
	je .L8402e
	lea rcx, [rip + aTheRadioIsOff]
	lea rdx, [rip + aAnotherStation]
	test al, al
	cmovne rdx, rcx
	lea rdi, [rip + aRadio0x08xStop]
	xor eax, eax
	call write_log_line_cc1cc
	mov edi, dword ptr [rip + radio_and_sound_int_384f44]
	test edi, edi
	je .L8402e
	call stop_sound
.L8402e:
	xor eax, eax
	mov dword ptr [rip + radio_and_sound_int_384f44], eax
	mov dword ptr [rip + radio_and_sound_int_384f40], r15d
	mov dword ptr [rip + radio_and_sound_int_384f4c], eax
	mov byte ptr [rip + radio_and_sound_byte_384f50], al
	mov byte ptr [rip + radio_and_sound_byte_384f60], al
	mov al, 1
.L84051:
	test r14, r14
	je .L84198
	test al, al
	je .L84198
	mov edi, dword ptr [rip + radio_and_sound_int_384f44]
	test edi, edi
	je .L840b4
	call is_sound_playing
	test al, al
	jne .L84198
	cmp dword ptr [rip + radio_and_sound_int_384f44], 0
	je .L840b4
	call get_game_tick_time
	sub eax, dword ptr [rip + radio_and_sound_int_384fc0]
	mov ecx, dword ptr [rip + radio_and_sound_int_384f4c]
	inc ecx
	xor edx, edx
	cmp eax, 1000
	cmovb edx, ecx
	mov dword ptr [rip + radio_and_sound_int_384f4c], edx
	mov edi, dword ptr [rip + radio_and_sound_int_384f44]
	test edi, edi
	je .L840b4
	call stop_sound
.L840b4:
	mov dword ptr [rip + radio_and_sound_int_384f44], 0
	mov r15d, dword ptr [rip + radio_and_sound_int_384f4c]
	add r14, 4
	lea rsi, [rip + radio_and_sound_byte_384f60]
	lea rdx, [rbp - 128]
	mov rdi, r14
	xor ecx, ecx
	call load_radio_station_tracks
	cmp r15d, eax
	setge byte ptr [rip + radio_and_sound_byte_384f50]
	jge .L84198
	lea rdi, [rip + radio_and_sound_byte_384f60]
	lea r15, [rbp - 128]
	mov rsi, r15
	call copy_string_bounded_import
	lea rdx, [rip + aSSS]
	lea rcx, [rip + aCGoodloader_0]
	lea r12, [rbp - 336]
	mov esi, 207
	mov rdi, r12
	mov r8, r14
	mov r9, r15
	xor eax, eax
	call measure_text_length_import
	lea r14, [rbp - 864]
	mov edi, 65001
	xor esi, esi
	mov rdx, r12
	mov ecx, 4294967295
	mov r8, r14
	mov r9d, 260
	call convert_utf8_to_utf16
	call get_game_tick_time
	mov dword ptr [rip + radio_and_sound_int_384fc0], eax
	mov rdi, r14
	xor esi, esi
	call play_sound_file
	mov dword ptr [rip + radio_and_sound_int_384f44], eax
	test eax, eax
	je .L84177
	lea rdx, [rip + aPlays]
	jmp .L84184
.L84177:
	inc dword ptr [rip + radio_and_sound_int_384f4c]
	lea rdx, [rip + aCanTBePlayed]
.L84184:
	lea rdi, [rip + aRadioSSOn0x08x]
	lea rsi, [rbp - 128]
	mov ecx, ebx
	xor eax, eax
	call write_log_line_cc1cc
.L84198:
	add rsp, 832
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	.globl inside_841a7
inside_841a7:
	ret
	lea rax, [rip + add_script_radio_station]
	jmp inside_434d7
	lea rax, [rip + remove_script_radio_station]
	jmp inside_434d7
	lea rax, [rip + apply_station_value_by_hash]
	jmp inside_434d7
	lea rax, [rip + tune_radio_station]
	jmp inside_434d7
	lea rax, [rip + get_current_radio_station]
	jmp inside_434d7
	.size update_script_radio_station, . - update_script_radio_station
.endif

// Registers a new radio station with id, name and track folder.
.ifndef FROM_C_add_script_radio_station
	.section .text.add_script_radio_station,"ax",@progbits
	.globl add_script_radio_station
	.type add_script_radio_station,@function
add_script_radio_station:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	test rdi, rdi
	je .L84238
	mov r15, rsi
	mov rbx, rdi
	test rsi, rsi
	je .L8423f
	cmp byte ptr [rbx], 0
	je .L8423f
	cmp byte ptr [r15], 0
	je .L8423f
	mov r12, rdx
	call is_on_script_thread
	test al, al
	je .L8426f
	cmp dword ptr [rip + int_383c70], 48
	jne .L8427f
	lea rdi, [rip + aRadiostationad]
	lea rdx, [rip + aNoRoomForAnoth_0]
	jmp .L8424d
.L84238:
	lea rbx, [rip + data_15b0c2]
.L8423f:
	lea rdi, [rip + aRadiostationad]
	lea rdx, [rip + aItTakesAnIdAnd]
.L8424d:
	xor r14d, r14d
	mov rsi, rbx
.L84253:
	xor eax, eax
	call write_log_line_cc1cc
.L8425a:
	mov eax, r14d
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8426f:
	lea rdi, [rip + aRadiostationad]
	lea rdx, [rip + aFromAScriptOnl]
	jmp .L8424d
.L8427f:
	mov rdi, rbx
	call hash_name_if_present
	mov r14d, eax
	test eax, eax
	je .L842b8
	mov eax, dword ptr [rip + int_383c70]
	test eax, eax
	jle .L842b8
	imul rax, rax, 100
	xor ecx, ecx
	lea rdx, [rip + radio_and_sound_data_383c80]
.L842a5:
	cmp dword ptr [rcx + rdx], r14d
	je .L84407
	add rcx, 100
	cmp rax, rcx
	jne .L842a5
.L842b8:
	lea rdi, [rip + aTextlabelset]
	call find_script_api_function
	test rax, rax
	je .L842f6
	mov ecx, r14d
	mov rdx, r15
	call rax
	test eax, eax
	mov eax, 1213500454
	mov esi, r14d
	cmove esi, eax
	lea rax, [rip + aTheWheelShowsI]
	lea rcx, [rip + data_15b0c2]
	cmove rcx, rax
	mov qword ptr [rbp - 48], rcx
	jmp .L84306
.L842f6:
	mov esi, 1213500454
	lea rax, [rip + aTheWheelShowsI]
	mov qword ptr [rbp - 48], rax
.L84306:
	mov edi, r14d
	call add_radio_station
	test rax, rax
	je .L84341
	mov r13, rax
	lea rdi, [rip + aTextlabelclear]
	call find_script_api_function
	test rax, rax
	je .L8432c
	mov ecx, r14d
	call rax
.L8432c:
	lea rdi, [rip + aRadiostationad]
	xor r14d, r14d
	mov rsi, rbx
	mov rdx, r13
	jmp .L84253
.L84341:
	movsxd rax, dword ptr [rip + int_383c70]
	lea ecx, [rax + 1]
	mov dword ptr [rip + int_383c70], ecx
	imul rax, rax, 100
	lea rcx, [rip + radio_and_sound_data_383c80]
	lea r13, [rax + rcx]
	add r13, 4
	mov dword ptr [r13 - 4], r14d
	xorps xmm0, xmm0
	movups xmmword ptr [r13], xmm0
	movups xmmword ptr [r13 + 16], xmm0
	movups xmmword ptr [r13 + 32], xmm0
	movups xmmword ptr [r13 + 48], xmm0
	movups xmmword ptr [r13 + 64], xmm0
	movups xmmword ptr [r13 + 80], xmm0
	test r12, r12
	je .L843a2
	mov rdi, r12
	mov rsi, r13
	call resolve_windows_path
	test al, al
	jne .L843a2
	mov byte ptr [r13], 0
.L843a2:
	lea r12, [rbp - 52]
	mov dword ptr [r12], 0
	lea rsi, [rip + data_15b0c2]
	lea rdx, [rbp - 160]
	mov rdi, r13
	mov rcx, r12
	call load_radio_station_tracks
	lea rdi, [rip + aRadiostationad_0]
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	mov r8d, eax
	mov r9, qword ptr [rbp - 48]
	xor eax, eax
	call write_log_line_cc1cc
	mov edx, dword ptr [r12]
	test edx, edx
	je .L8425a
	lea rdi, [rip + aRadiostationad_1]
	mov rsi, rbx
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L8425a
.L84407:
	lea rdi, [rip + aRadiostationad]
	lea rdx, [rip + aThereIsAStatio]
	jmp .L8424d
	.size add_script_radio_station, . - add_script_radio_station
.endif

// Lists the MP3 and WAV files of a station in name order.
.ifndef FROM_C_load_radio_station_tracks
	.section .text.load_radio_station_tracks,"ax",@progbits
	.globl load_radio_station_tracks
	.type load_radio_station_tracks,@function
load_radio_station_tracks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	movaps xmmword ptr [rbp - 176], xmm0
	mov byte ptr [rdx], 0
	mov dword ptr [rbp - 44], 0
	cmp byte ptr [rdi], 0
	je .L8457d
	mov r15, rcx
	mov r13, rdi
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 56], rdx
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	lea r12, [rbp - 44]
	lea rbx, [rbp - 296]
	lea r14, [rip + radio_and_sound_pointer_1ec438]
.L8448b:
	mov rdi, r13
	mov rsi, r12
	mov rdx, rbx
	call find_next_directory_entry
	test al, al
	je .L8456e
	cmp byte ptr [rbp - 184], 0
	jne .L844f9
	xor r12d, r12d
.L844ad:
	test r15, r15
	je .L844c5
	mov rsi, qword ptr [r12 + r14]
	mov rdi, rbx
	call has_audio_extension
	test al, al
	je .L844c5
	inc dword ptr [r15]
.L844c5:
	add r12, 8
	cmp r12, 32
	jne .L844ad
	mov rdi, rbx
	lea rsi, [rip + aMp3]
	call has_audio_extension
	test al, al
	lea r12, [rbp - 44]
	jne .L84502
	mov rdi, rbx
	lea rsi, [rip + aWav]
	call has_audio_extension
	test al, al
	jne .L84502
.L844f9:
	cmp byte ptr [r13], 0
	jne .L8448b
	jmp .L8456e
.L84502:
	cmp byte ptr [rbp - 176], 0
	je .L8451e
	mov rdi, rbx
	lea rsi, [rbp - 176]
	call strstr
	test eax, eax
	jns .L8452d
.L8451e:
	lea rdi, [rbp - 176]
	mov rsi, rbx
	call copy_string_bounded_import
.L8452d:
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 72]
	call strstr
	test eax, eax
	jle .L84562
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax], 0
	je .L84556
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 56]
	call strstr
	test eax, eax
	jns .L84562
.L84556:
	mov rdi, qword ptr [rbp - 56]
	mov rsi, rbx
	call copy_string_bounded_import
.L84562:
	mov rax, qword ptr [rbp - 64]
	inc eax
	mov qword ptr [rbp - 64], rax
	jmp .L844f9
.L8456e:
	mov rdx, qword ptr [rbp - 56]
	cmp byte ptr [rdx], 0
	mov rbx, qword ptr [rbp - 64]
	jne .L8458e
	jmp .L8457f
.L8457d:
	xor ebx, ebx
.L8457f:
	lea rsi, [rbp - 176]
	mov rdi, rdx
	call copy_string_bounded_import
.L8458e:
	mov eax, ebx
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_radio_station_tracks, . - load_radio_station_tracks
.endif

// Tests whether a file name ends with a given extension.
.ifndef FROM_C_has_audio_extension
	.section .text.has_audio_extension,"ax",@progbits
	.globl has_audio_extension
	.type has_audio_extension,@function
has_audio_extension:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	call strlen
	mov r15, rax
	mov rdi, rbx
	call strlen
	cmp r15, rax
	jbe .L845df
	add r14, r15
	sub r14, rax
	mov rdi, r14
	mov rsi, rbx
	call strstr
	test eax, eax
	sete al
	jmp .L845e1
.L845df:
	xor eax, eax
.L845e1:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size has_audio_extension, . - has_audio_extension
.endif

// Removes a script station by its hash and clears its text label.
.ifndef FROM_C_remove_script_radio_station
	.section .text.remove_script_radio_station,"ax",@progbits
	.globl remove_script_radio_station
	.type remove_script_radio_station,@function
remove_script_radio_station:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test edi, edi
	je .L84628
	mov eax, dword ptr [rip + int_383c70]
	test eax, eax
	jle .L84628
	mov r14d, edi
	imul rax, rax, 100
	xor ebx, ebx
	lea r15, [rip + radio_and_sound_data_383c80]
.L84619:
	cmp dword ptr [rbx + r15], r14d
	je .L84640
	add rbx, 100
	cmp rax, rbx
	jne .L84619
.L84628:
	call is_on_script_thread
	xor r12d, r12d
.L84630:
	mov eax, r12d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L84640:
	call is_on_script_thread
	xor r12d, r12d
	test al, al
	je .L84630
	mov edi, r14d
	call clear_text_label
	test al, al
	je .L84630
	cmp dword ptr [rip + radio_and_sound_int_384f40], r14d
	jne .L8467e
	mov edi, dword ptr [rip + radio_and_sound_int_384f44]
	test edi, edi
	je .L84670
	call stop_sound
.L84670:
	xor eax, eax
	mov dword ptr [rip + radio_and_sound_int_384f44], eax
	mov dword ptr [rip + radio_and_sound_int_384f40], eax
.L8467e:
	add rbx, r15
	lea rdi, [rip + aTextlabelclear]
	call find_script_api_function
	test rax, rax
	je .L84697
	mov ecx, r14d
	call rax
.L84697:
	movsxd rax, dword ptr [rip + int_383c70]
	dec rax
	mov dword ptr [rip + int_383c70], eax
	imul rax, rax, 100
	add r15, rax
	mov ecx, 25
	mov rdi, rbx
	mov rsi, r15
	rep movsd dword ptr es:[rdi], dword ptr [rsi]
	mov r12d, 1
	jmp .L84630
	.size remove_script_radio_station, . - remove_script_radio_station
.endif

// Unsure: finds a script station by hash and passes it a second value.
.ifndef FROM_C_apply_station_value_by_hash
	.section .text.apply_station_value_by_hash,"ax",@progbits
	.globl apply_station_value_by_hash
	.type apply_station_value_by_hash,@function
apply_station_value_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14d, edi
	xor r15d, r15d
	call is_on_script_thread
	test al, al
	je .L84721
	test r14d, r14d
	je .L84721
	mov eax, dword ptr [rip + int_383c70]
	test eax, eax
	jle .L84721
	imul rax, rax, 100
	xor ecx, ecx
	lea rdx, [rip + radio_and_sound_data_383c80]
.L846fe:
	cmp dword ptr [rcx + rdx], r14d
	je .L84712
	add rcx, 100
	cmp rax, rcx
	jne .L846fe
	xor r15d, r15d
	jmp .L84721
.L84712:
	mov edi, r14d
	mov rsi, rbx
	call set_text_label_100440
	movzx r15d, al
.L84721:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_station_value_by_hash, . - apply_station_value_by_hash
.endif

// Tunes the radio to a station and logs why it failed.
.ifndef FROM_C_tune_radio_station
	.section .text.tune_radio_station,"ax",@progbits
	.globl tune_radio_station
	.type tune_radio_station,@function
tune_radio_station:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	xor r15d, r15d
	call is_on_script_thread
	test al, al
	je .L8479d
	cmp dword ptr [rip + long_203d40], 0
	je .L8476f
	mov r14, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	cmp r14, rax
	jne .L8476f
	mov eax, dword ptr [rip + long_203d40]
	movzx eax, al
	sub eax, 1
	jae .L847ab
.L8476f:
	xor esi, esi
.L84771:
	mov edi, ebx
	call play_radio_station
	mov r14, rax
	test rax, rax
	je .L84793
	lea rdi, [rip + aRadiostationtu]
	mov esi, ebx
	mov rdx, r14
	xor eax, eax
	call write_log_line_cc1cc
.L84793:
	xor r15d, r15d
	test r14, r14
	sete r15b
.L8479d:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L847ab:
	lea rax, [rax + 2*rax]
	shl rax, 6
	lea rcx, [rip + long_203d40]
	lea rsi, [rax + rcx]
	add rsi, 352
	jmp .L84771
	.size tune_radio_station, . - tune_radio_station
.endif

// Calls a native and returns the current radio station hash.
.ifndef FROM_C_get_current_radio_station
	.section .text.get_current_radio_station,"ax",@progbits
	.globl get_current_radio_station
	.type get_current_radio_station,@function
get_current_radio_station:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	call is_on_script_thread
	test al, al
	je .L847f6
	lea rsi, [rbp - 16]
	mov qword ptr [rsi], 0
	movabs rdi, 227947294023271125
	xor edx, edx
	call call_game_native
	mov ebx, dword ptr [rax]
.L847f6:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_current_radio_station, . - get_current_radio_station
.endif

// Starts a sound file through the common start routine.
.ifndef FROM_C_play_sound_file
	.section .text.play_sound_file,"ax",@progbits
	.globl play_sound_file
	.type play_sound_file,@function
play_sound_file:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rip + int_16c594]
	xorps xmm1, xmm1
	xor edx, edx
	pop rbp
	jmp play_sound_default
	.size play_sound_file, . - play_sound_file
.endif

// Returns whether a sound id exists and is not paused.
.ifndef FROM_C_is_sound_playing
	.section .text.is_sound_playing,"ax",@progbits
	.globl is_sound_playing
	.type is_sound_playing,@function
is_sound_playing:
	push rbp
	mov rbp, rsp
	test edi, edi
	jle .L88e9a
	xor eax, eax
	lea rcx, [rip + radio_and_sound_data_386d90]
.L88e89:
	cmp dword ptr [rax + rcx], edi
	je .L88e9e
	add rax, 72
	cmp rax, 18432
	jne .L88e89
.L88e9a:
	xor eax, eax
	jmp .L88ea6
.L88e9e:
	cmp byte ptr [rax + rcx + 50], 0
	sete al
.L88ea6:
	pop rbp
	ret
	.size is_sound_playing, . - is_sound_playing
.endif

// Returns minus one for unknown sounds, else whether it plays.
.ifndef FROM_C_get_sound_play_state
	.section .text.get_sound_play_state,"ax",@progbits
	.globl get_sound_play_state
	.type get_sound_play_state,@function
get_sound_play_state:
	push rbp
	mov rbp, rsp
	mov eax, 4294967295
	test edi, edi
	jle .L88eda
	xor ecx, ecx
	lea rdx, [rip + radio_and_sound_data_386d90]
.L88ebe:
	cmp dword ptr [rcx + rdx], edi
	je .L88ed2
	add rcx, 72
	cmp rcx, 18432
	jne .L88ebe
	jmp .L88eda
.L88ed2:
	movzx eax, byte ptr [rcx + rdx + 50]
	xor eax, 1
.L88eda:
	pop rbp
	ret
	.size get_sound_play_state, . - get_sound_play_state
.endif

// Finds a sound by id and releases its slot.
.ifndef FROM_C_stop_sound
	.section .text.stop_sound,"ax",@progbits
	.globl stop_sound
	.type stop_sound,@function
stop_sound:
	push rbp
	mov rbp, rsp
	test edi, edi
	jle .L88eff
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_386d90]
.L88eed:
	cmp dword ptr [rcx + rax], edi
	je .L88f01
	add rcx, 72
	cmp rcx, 18432
	jne .L88eed
.L88eff:
	pop rbp
	ret
.L88f01:
	add rax, rcx
	mov rdi, rax
	pop rbp
	jmp release_sound_slot
	.size stop_sound, . - stop_sound
.endif

// Finds a sound by id and stops it, returning success.
.ifndef FROM_C_stop_sound_by_id
	.section .text.stop_sound_by_id,"ax",@progbits
	.globl stop_sound_by_id
	.type stop_sound_by_id,@function
stop_sound_by_id:
	test edi, edi
	jle .L88f2c
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_386d90]
.L88f1a:
	cmp dword ptr [rcx + rax], edi
	.byte 0x74,0x10
	add rcx, 72
	cmp rcx, 18432
	jne .L88f1a
.L88f2c:
	xor eax, eax
	ret
	.size stop_sound_by_id, . - stop_sound_by_id
.endif

// Releases a sound slot and returns one.
.ifndef FROM_C_release_sound_and_succeed
	.section .text.release_sound_and_succeed,"ax",@progbits
	.globl release_sound_and_succeed
	.type release_sound_and_succeed,@function
release_sound_and_succeed:
	push rbp
	mov rbp, rsp
	add rax, rcx
	mov rdi, rax
	call release_sound_slot
	mov eax, 1
	pop rbp
	ret
	.size release_sound_and_succeed, . - release_sound_and_succeed
.endif

// Unsure: only calls one helper and returns its byte.
.ifndef FROM_C_forward_sound_helper
	.section .text.forward_sound_helper,"ax",@progbits
	.globl forward_sound_helper
	.type forward_sound_helper,@function
forward_sound_helper:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp is_sound_note_enabled
	.size forward_sound_helper, . - forward_sound_helper
.endif

// Recomputes each sound's volume from distance to the listener.
.ifndef FROM_C_update_sound_volumes
	.section .text.update_sound_volumes,"ax",@progbits
	.globl update_sound_volumes
	.type update_sound_volumes,@function
update_sound_volumes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	call forward_to_sound_query
	xorps xmm0, xmm0
	movss dword ptr [rbp - 52], xmm0
	xor ebx, ebx
	lea r12, [rip + radio_and_sound_data_386d90]
	lea r14, [rbp - 64]
	lea r15, [rbp - 88]
	movss dword ptr [rbp - 48], xmm0
	movss dword ptr [rbp - 44], xmm0
	xor r13d, r13d
.L88f8b:
	cmp dword ptr [r13 + r12], 0
	je .L890a7
	mov edi, dword ptr [r13 + r12 + 4]
	test edi, edi
	je .L88fd2
	mov rsi, r15
	call get_mixer_channel_state
	test al, al
	je .L88fd2
	cmp dword ptr [rbp - 88], 0
	jne .L88fd2
	mov rax, qword ptr [r13 + r12 + 16]
	test rax, rax
	je .L88fc5
	cmp byte ptr [rax + 6712], 0
	je .L88fd2
.L88fc5:
	lea rdi, [r12 + r13]
	mov rsi, qword ptr [rbp - 80]
	call end_sound_voice
.L88fd2:
	cmp byte ptr [r13 + r12 + 48], 0
	je .L890a7
	cmp byte ptr [r13 + r12 + 50], 0
	jne .L890a7
	test bl, 1
	jne .L8902a
	mov qword ptr [rbp - 64], 0
	movabs rdi, -835516061357121569
	mov rsi, r14
	xor edx, edx
	call call_game_native
	movss xmm0, dword ptr [rax]
	movss dword ptr [rbp - 52], xmm0
	movss xmm0, dword ptr [rax + 4]
	movss dword ptr [rbp - 48], xmm0
	movss xmm0, dword ptr [rax + 8]
	movss dword ptr [rbp - 44], xmm0
	mov bl, 1
.L8902a:
	movss xmm0, dword ptr [rbp - 52]
	subss xmm0, dword ptr [r13 + r12 + 52]
	movss xmm1, dword ptr [rbp - 48]
	subss xmm1, dword ptr [r13 + r12 + 56]
	movss xmm2, dword ptr [rbp - 44]
	subss xmm2, dword ptr [r13 + r12 + 60]
	mulss xmm1, xmm1
	mulss xmm0, xmm0
	addss xmm0, xmm1
	mulss xmm2, xmm2
	addss xmm2, xmm0
	xorps xmm1, xmm1
	sqrtss xmm1, xmm2
	movss xmm2, dword ptr [r13 + r12 + 32]
	xorps xmm0, xmm0
	ucomiss xmm2, xmm1
	jbe .L8908f
	divss xmm1, xmm2
	movss xmm0, dword ptr [rip + int_16c594]
	subss xmm0, xmm1
	mulss xmm0, dword ptr [r13 + r12 + 24]
.L8908f:
	movss dword ptr [r13 + r12 + 28], xmm0
	mov edi, dword ptr [r13 + r12 + 4]
	test edi, edi
	je .L890a7
	movaps xmm1, xmm0
	call set_mixer_channel_volume
.L890a7:
	add r13, 72
	cmp r13, 18432
	jne .L88f8b
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_sound_volumes, . - update_sound_volumes
.endif

// Clears the last error and starts a sound with default options.
.ifndef FROM_C_play_sound_default
	.section .text.play_sound_default,"ax",@progbits
	.globl play_sound_default
	.type play_sound_default,@function
play_sound_default:
	lea rax, [rip + data_15b0c2]
	mov qword ptr [rip + radio_and_sound_pointer_1ec8b8], rax
	test rdi, rdi
	.byte 0x74,0x6c
	cmp word ptr [rdi], 0
	.byte 0x74,0x66
	.size play_sound_default, . - play_sound_default
.endif

// Checks the file and range and fills a free sound slot.
.ifndef FROM_C_start_sound
	.section .text.start_sound,"ax",@progbits
	.globl start_sound
	.type start_sound,@function
start_sound:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 128
	mov rbx, rdx
	mov r14d, esi
	movss dword ptr [rbp - 36], xmm0
	movss dword ptr [rbp - 40], xmm1
	lea rsi, [rbp - 160]
	mov edx, 96
	call translate_windows_path
	test al, al
	je .L89157
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 64]
	call find_file_info
	test al, al
	je .L89157
	test rbx, rbx
	je .L89177
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp - 40]
	ucomiss xmm1, xmm0
	ja .L89177
	lea rax, [rip + aTheRangeMustBe]
	jmp .L8915e
	.globl inside_89146
inside_89146:
	lea rax, [rip + aNoFileNamed]
	mov qword ptr [rip + radio_and_sound_pointer_1ec8b8], rax
	xor eax, eax
	ret
.L89157:
	lea rax, [rip + aNoSuchFile]
.L8915e:
	mov qword ptr [rip + radio_and_sound_pointer_1ec8b8], rax
	xor eax, eax
.L89167:
	add rsp, 128
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L89177:
	call is_sound_note_enabled
	test al, al
	je .L8929e
	xor r15d, r15d
	lea rax, [rip + radio_and_sound_data_386d90]
	xor ecx, ecx
.L89190:
	mov rdx, r15
	lea r15, [rax + rcx]
	test rdx, rdx
	cmovne r15, rdx
	cmp dword ptr [rcx + rax], 0
	cmovne r15, rdx
	add rcx, 72
	cmp rcx, 18432
	jne .L89190
	xor ecx, ecx
.L891b5:
	lea rdx, [rax + rcx]
	test r15, r15
	je .L891d9
	mov esi, dword ptr [r15]
	test esi, esi
	je .L891e5
	cmp byte ptr [rcx + rax + 50], 0
	je .L891e5
	cmp byte ptr [r15 + 50], 0
	je .L891e2
	cmp dword ptr [rdx], esi
	jl .L891e2
	jmp .L891e5
.L891d9:
	cmp byte ptr [rcx + rax + 50], 0
	jne .L891e2
	xor edx, edx
.L891e2:
	mov r15, rdx
.L891e5:
	add rcx, 72
	cmp rcx, 18432
	jne .L891b5
	test r15, r15
	je .L892aa
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 64]
	call acquire_sound_buffer
	movss xmm3, dword ptr [rbp - 36]
	test rax, rax
	je .L892aa
	mov r12, rax
	cmp byte ptr [rip + radio_and_sound_byte_38b590], 0
	jne .L89249
	lea rdi, [rip + run_sound_decode_thread]
	mov esi, 1
	call forward_two_argument_call
	movss xmm3, dword ptr [rbp - 36]
	mov byte ptr [rip + radio_and_sound_byte_38b590], al
	test al, al
	je .L89303
.L89249:
	inc dword ptr [r12 + 204]
	cmp dword ptr [r15], 0
	je .L89264
	mov rdi, r15
	call release_sound_slot
	movss xmm3, dword ptr [rbp - 36]
.L89264:
	mov eax, dword ptr [rip + radio_and_sound_int_38b594]
	inc eax
	mov dword ptr [rip + radio_and_sound_int_38b594], eax
	movaps xmm2, xmm3
	minss xmm2, dword ptr [rip + int_16c594]
	xorps xmm0, xmm0
	xorps xmm1, xmm1
	cmpltss xmm1, xmm3
	andps xmm1, xmm2
	test r14d, r14d
	setne cl
	test rbx, rbx
	setne dl
	je .L892b6
	movups xmm2, xmmword ptr [rbx]
	jmp .L892bc
.L8929e:
	lea rax, [rip + aNoSoundDevice]
	jmp .L8915e
.L892aa:
	lea rax, [rip + aTooManySounds]
	jmp .L8915e
.L892b6:
	xorps xmm2, xmm2
	movaps xmm0, xmm1
.L892bc:
	mov dword ptr [r15], eax
	mov dword ptr [r15 + 4], 0
	mov qword ptr [r15 + 8], r12
	xor esi, esi
	mov qword ptr [r15 + 16], rsi
	movss dword ptr [r15 + 24], xmm1
	movss xmm1, dword ptr [rbp - 40]
	movss dword ptr [r15 + 32], xmm1
	mov qword ptr [r15 + 40], rsi
	mov byte ptr [r15 + 48], dl
	mov byte ptr [r15 + 49], cl
	mov byte ptr [r15 + 50], 0
	movups xmmword ptr [r15 + 52], xmm2
	movss dword ptr [r15 + 28], xmm0
	jmp .L89167
.L89303:
	lea rax, [rip + aNoThreadToDeco]
	jmp .L8915e
	.size start_sound, . - start_sound
.endif

// Finds a cached decoded sound or takes a free cache slot.
.ifndef FROM_C_acquire_sound_buffer
	.section .text.acquire_sound_buffer,"ax",@progbits
	.globl acquire_sound_buffer
	.type acquire_sound_buffer,@function
acquire_sound_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 48], rdi
	mov rdx, qword ptr [rsi]
	mov qword ptr [rbp - 56], rsi
	mov rsi, qword ptr [rsi + 8]
	xor ebx, ebx
	lea r14, [rip + radio_and_sound_data_38b5a0]
	xor r15d, r15d
	xor ecx, ecx
	mov qword ptr [rbp - 64], rsi
.L89341:
	lea r13, [r14 + r15]
	mov r12d, dword ptr [r15 + r14 + 208]
	test r12d, r12d
	je .L893b9
	cmp qword ptr [r15 + r14 + 96], rdx
	jne .L8938e
	cmp qword ptr [r15 + r14 + 104], rsi
	jne .L8938e
	mov qword ptr [rbp - 80], rbx
	mov qword ptr [rbp - 72], rcx
	mov rdi, r13
	mov rsi, qword ptr [rbp - 48]
	mov rbx, rdx
	call strcmp
	mov rsi, qword ptr [rbp - 64]
	mov rdx, rbx
	mov rcx, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 80]
	test eax, eax
	je .L89459
.L8938e:
	cmp r12d, 1
	je .L893c0
	cmp dword ptr [r15 + r14 + 204], 0
	jne .L893c0
	test rcx, rcx
	je .L893b4
	mov eax, dword ptr [r15 + r14 + 148]
	cmp eax, dword ptr [rcx + 148]
	jae .L893c0
.L893b4:
	mov rcx, r13
	jmp .L893c0
.L893b9:
	test rbx, rbx
	cmove rbx, r13
.L893c0:
	add r15, 216
	cmp r15, 13824
	jne .L89341
	test rbx, rbx
	jne .L893fb
	test rcx, rcx
	je .L893fb
	mov rbx, rcx
	mov rdi, qword ptr [rcx + 112]
	call free
	mov edx, 216
	mov rdi, rbx
	xor esi, esi
	call memset
	jmp .L89400
.L893fb:
	test rbx, rbx
	je .L89455
.L89400:
	lea rdx, [rip + aS_5]
	mov esi, 96
	mov rdi, rbx
	mov rcx, qword ptr [rbp - 48]
	xor eax, eax
	call measure_text_length_import
	mov rax, qword ptr [rbp - 56]
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rbx + 96], xmm0
	mov eax, dword ptr [rip + radio_and_sound_int_38eba0]
	inc eax
	mov dword ptr [rip + radio_and_sound_int_38eba0], eax
	mov dword ptr [rbx + 148], eax
	mov dword ptr [rbx + 208], 1
.L89443:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L89455:
	xor ebx, ebx
	jmp .L89443
.L89459:
	mov eax, dword ptr [rip + radio_and_sound_int_38eba0]
	inc eax
	mov dword ptr [rip + radio_and_sound_int_38eba0], eax
	lea rbx, [r14 + r15]
	mov dword ptr [r15 + r14 + 148], eax
	jmp .L89443
	.size acquire_sound_buffer, . - acquire_sound_buffer
.endif

// Thread that reads and decodes WAV or MP3 files.
.ifndef FROM_C_run_sound_decode_thread
	.section .text.run_sound_decode_thread,"ax",@progbits
	.globl run_sound_decode_thread
	.type run_sound_decode_thread,@function
run_sound_decode_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	lea r13, [rip + radio_and_sound_data_38b5a0]
	lea rax, [rbp - 160]
	lea rbx, [rip + radio_and_sound_data_386d90]
	mov r15, r13
	xor r14d, r14d
.L894a1:
	cmp dword ptr [r15 + 208], 1
	jne .L8962a
	mov ecx, 12
	mov rdi, rax
	mov rsi, r15
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov qword ptr [rbp - 48], 0
	cmp qword ptr [r15 + 96], 33554433
	jae .L895e7
	mov rdi, rax
	lea rsi, [rbp - 48]
	call load_whole_file
	mov r12, rax
	mov rax, qword ptr [r15 + 96]
	mov qword ptr [r15 + 112], r12
	lea rdx, [rip + aIsOver32Mb]
	cmp rax, 33554432
	ja .L895f6
	lea rdx, [rip + aCouldNotBeRead]
	test r12, r12
	je .L895f6
	mov r13, qword ptr [rbp - 48]
	lea rdx, [r15 + 120]
	lea rcx, [r15 + 136]
	lea r8, [r15 + 144]
	mov rdi, r12
	mov rsi, r13
	mov qword ptr [rbp - 56], rdx
	call parse_wav_file
	test al, al
	jne .L895d3
	lea rdx, [r15 + 152]
	mov rdi, r12
	mov rsi, r13
	call mp3dec_iterate_start_info
	lea rdx, [rip + aIsNoWavOrMp3Th]
	test al, al
	lea r13, [rip + radio_and_sound_data_38b5a0]
	je .L895f6
	mov eax, dword ptr [r15 + 176]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rcx + 8], eax
	mov rax, qword ptr [r15 + 168]
	mov qword ptr [rcx], rax
	mov eax, dword ptr [r15 + 188]
	mov edx, dword ptr [r15 + 192]
	mov dword ptr [r15 + 144], eax
	test edx, edx
	je .L895a4
	lea rdi, [rip + aSoundSBrokenMp]
	mov rsi, r15
	xor eax, eax
	call write_log_line_cc1cc
.L895a4:
	mov eax, dword ptr [r15 + 196]
	test rax, rax
	je .L895d3
	imul rax, rax, 1000
	mov ecx, dword ptr [r15 + 120]
	xor edx, edx
	div rcx
	lea rdi, [rip + aSoundSMp3CutOf]
	mov rsi, r15
	mov edx, eax
	xor eax, eax
	call write_log_line_cc1cc
.L895d3:
	mov dword ptr [r15 + 208], 2
	lea r13, [rip + radio_and_sound_data_38b5a0]
	jmp .L89623
.L895e7:
	mov qword ptr [r15 + 112], 0
	lea rdx, [rip + aIsOver32Mb]
.L895f6:
	mov dword ptr [r15 + 208], 3
	lea rdi, [rip + aSoundSS]
	mov rsi, r15
	xor eax, eax
	call write_log_line_cc1cc
	mov rdi, qword ptr [r15 + 112]
	call free
	mov qword ptr [r15 + 112], 0
.L89623:
	lea rax, [rbp - 160]
.L8962a:
	lea r15, [r14 + r13]
	add r15, 216
	add r14, 216
	cmp r14, 13824
	jne .L894a1
	xor r13d, r13d
.L8964c:
	lea r15, [rbx + r13]
	cmp qword ptr [r13 + rbx + 16], 0
	je .L89672
	mov rdi, r15
	call stream_mp3_to_voice
.L89660:
	add r13, 72
	cmp r13, 18432
	jne .L8964c
	jmp .L897f7
.L89672:
	cmp dword ptr [r15], 0
	je .L89660
	cmp dword ptr [r13 + rbx + 4], 0
	jne .L89660
	cmp byte ptr [r13 + rbx + 50], 0
	jne .L89660
	mov r12, qword ptr [r13 + rbx + 8]
	cmp dword ptr [r12 + 208], 2
	jl .L89660
	jne .L89721
	lea rdi, [r12 + 120]
	call open_mixer_channel
	mov dword ptr [r13 + rbx + 4], eax
	test eax, eax
	je .L8972a
	movss xmm0, dword ptr [r13 + rbx + 28]
	mov edi, eax
	movaps xmm1, xmm0
	call set_mixer_channel_volume
	mov rax, qword ptr [r12 + 136]
	test rax, rax
	je .L89739
	lea rcx, [rbp - 152]
	xorps xmm0, xmm0
	movups xmmword ptr [rcx + 16], xmm0
	movups xmmword ptr [rcx], xmm0
	mov qword ptr [rcx + 32], 0
	mov qword ptr [rbp - 160], rax
	mov eax, dword ptr [r12 + 144]
	mov dword ptr [rbp - 148], eax
	movsx eax, byte ptr [r13 + rbx + 49]
	neg eax
	mov dword ptr [rbp - 136], eax
	mov edi, dword ptr [r13 + rbx + 4]
	lea rsi, [rbp - 160]
	call queue_mixer_buffer
	jmp .L897c4
.L89721:
	mov dword ptr [r13 + rbx + 4], 0
.L8972a:
	mov rdi, r15
	xor esi, esi
	call end_sound_voice
	jmp .L89660
.L89739:
	mov eax, dword ptr [r12 + 144]
	imul r14, rax, 954437177
	shr r14, 41
	add r14d, 2
	cmp rax, 108288
	mov eax, 48
	cmovae r14d, eax
	cmp byte ptr [r13 + rbx + 49], 0
	cmovne r14d, eax
	movzx eax, word ptr [r12 + 124]
	imul rax, r14
	lea rdi, [rax + 8*rax]
	shl rdi, 9
	add rdi, 6728
	call malloc
	test rax, rax
	je .L897d8
	mov edx, 6720
	mov rdi, rax
	xor esi, esi
	mov r12, rax
	call memset
	mov dword ptr [r12 + 6696], r14d
	mov rax, r12
	add rax, 6728
	mov qword ptr [r12 + 6720], rax
	mov qword ptr [r13 + rbx + 16], r12
	mov rdi, r15
	call stream_mp3_to_voice
.L897c4:
	mov edi, dword ptr [r13 + rbx + 4]
	mov esi, 1
	call set_mixer_channel_playing
	jmp .L89660
.L897d8:
	mov qword ptr [r13 + rbx + 16], 0
	lea rdi, [rip + aSoundSNoMemory]
	mov rsi, r12
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L8972a
.L897f7:
	mov edi, 15
	call sleep_or_keep_waiting
	lea r13, [rip + radio_and_sound_data_38b5a0]
	mov r15, r13
	xor r14d, r14d
	lea rax, [rbp - 160]
	jmp .L894a1
	.size run_sound_decode_thread, . - run_sound_decode_thread
.endif

// Closes the voice, drops the buffer and clears a sound slot.
.ifndef FROM_C_release_sound_slot
	.section .text.release_sound_slot,"ax",@progbits
	.globl release_sound_slot
	.type release_sound_slot,@function
release_sound_slot:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, dword ptr [rdi + 4]
	test edi, edi
	je .L8982f
	call close_mixer_channel
.L8982f:
	mov rdi, qword ptr [rbx + 16]
	call free
	mov rdi, qword ptr [rbx + 8]
	test rdi, rdi
	je .L89846
	call release_sound_buffer
.L89846:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 48], xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 64], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size release_sound_slot, . - release_sound_slot
.endif

// Closes a sound's voice and buffer and marks it finished.
.ifndef FROM_C_end_sound_voice
	.section .text.end_sound_voice,"ax",@progbits
	.globl end_sound_voice
	.type end_sound_voice,@function
end_sound_voice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	mov edi, dword ptr [rdi + 4]
	test edi, edi
	je .L89ae2
	call close_mixer_channel
.L89ae2:
	lea r15, [r14 + 4]
	mov rdi, qword ptr [r14 + 16]
	call free
	mov rdi, qword ptr [r14 + 8]
	test rdi, rdi
	je .L89afd
	call release_sound_buffer
.L89afd:
	xorps xmm0, xmm0
	movups xmmword ptr [r15], xmm0
	mov dword ptr [r15 + 16], 0
	mov byte ptr [r14 + 50], 1
	mov qword ptr [r14 + 40], rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size end_sound_voice, . - end_sound_voice
.endif

// Lowers a buffer's use count and frees large ones at zero.
.ifndef FROM_C_release_sound_buffer
	.section .text.release_sound_buffer,"ax",@progbits
	.globl release_sound_buffer
	.type release_sound_buffer,@function
release_sound_buffer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, dword ptr [rdi + 204]
	lea ecx, [rax - 1]
	mov dword ptr [rdi + 204], ecx
	cmp eax, 1
	jg .L89b75
	mov rbx, rdi
	mov eax, dword ptr [rdi + 208]
	cmp eax, 3
	je .L89b57
	cmp eax, 2
	jne .L89b75
	cmp qword ptr [rbx + 96], 1048577
	jb .L89b75
.L89b57:
	mov rdi, qword ptr [rbx + 112]
	call free
	mov edx, 216
	mov rdi, rbx
	xor esi, esi
	add rsp, 8
	pop rbx
	pop rbp
	jmp memset
.L89b75:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size release_sound_buffer, . - release_sound_buffer
.endif

// Script function that plays a sound file.
.ifndef FROM_C_audioPlay
	.section .text.audioPlay,"ax",@progbits
	.globl audioPlay
	.type audioPlay,@function
audioPlay:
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
	mov esi, r8d
	movaps xmm0, xmm1
	xorps xmm1, xmm1
	mov rdi, rcx
	xor edx, edx
	call play_sound_default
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
	int3
	.size audioPlay, . - audioPlay
.endif

// Script function that plays a sound at a position.
.ifndef FROM_C_audioPlayAt
	.section .text.audioPlayAt,"ax",@progbits
	.globl audioPlayAt
	.type audioPlayAt,@function
audioPlayAt:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 176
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
	movaps xmm0, xmm3
	movaps xmm1, xmm2
	mov esi, dword ptr [rbp + 48]
	movups xmm2, xmmword ptr [rdx]
	lea rdx, [rbp - 192]
	movups xmmword ptr [rdx], xmm2
	mov rdi, rcx
	call play_sound_default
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
	add rsp, 176
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + stop_sound_by_id]
	jmp inside_434d7
	.size audioPlayAt, . - audioPlayAt
.endif

// Script function that moves a positioned sound.
.ifndef FROM_C_audioMove
	.section .text.audioMove,"ax",@progbits
	.globl audioMove
	.type audioMove,@function
audioMove:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test ecx, ecx
	jle .L89d19
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	mov edx, 60
	lea r8, [rip + radio_and_sound_data_386d90]
.L89ced:
	cmp dword ptr [rdx + r8 - 60], ecx
	je .L89d03
	add rdx, 72
	cmp rdx, 18492
	jne .L89ced
	jmp .L89d19
.L89d03:
	cmp byte ptr [rdx + r8 - 12], 0
	je .L89d19
	movlhps xmm0, xmm1
	movups xmmword ptr [rdx + r8 - 8], xmm0
	mov eax, 1
.L89d19:
	pop rbp
	ret
	int3
	.size audioMove, . - audioMove
.endif

// Script function that sets a sound's volume.
.ifndef FROM_C_audioVolume
	.section .text.audioVolume,"ax",@progbits
	.globl audioVolume
	.type audioVolume,@function
audioVolume:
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
	test ecx, ecx
	jle .L89d84
	xor eax, eax
	lea rdx, [rip + radio_and_sound_data_386d90]
.L89d73:
	cmp dword ptr [rax + rdx], ecx
	je .L89d88
	add rax, 72
	cmp rax, 18432
	jne .L89d73
.L89d84:
	xor ebx, ebx
	jmp .L89dc2
.L89d88:
	movaps xmm2, xmm1
	minss xmm2, dword ptr [rip + int_16c594]
	xorps xmm0, xmm0
	cmpltss xmm0, xmm1
	andps xmm0, xmm2
	movss dword ptr [rax + rdx + 24], xmm0
	mov ebx, 1
	cmp byte ptr [rax + rdx + 48], 0
	jne .L89dc2
	movss dword ptr [rax + rdx + 28], xmm0
	mov edi, dword ptr [rax + rdx + 4]
	movaps xmm1, xmm0
	call set_mixer_channel_volume
.L89dc2:
	mov eax, ebx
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
	ret
	lea rax, [rip + get_sound_play_state]
	jmp inside_434d7
	lea rax, [rip + inside_89e30]
	jmp inside_434d7
	lea rax, [rip + get_sound_error_text]
	jmp inside_434d7
	.globl inside_89e30
inside_89e30:
	test edi, edi
	.byte 0x7e,0x36
	.size audioVolume, . - audioVolume
.endif

// Returns a sound's position, length and volume.
.ifndef FROM_C_get_sound_info
	.section .text.get_sound_info,"ax",@progbits
	.globl get_sound_info
	.type get_sound_info,@function
get_sound_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, rdx
	mov r14, rsi
	xor r15d, r15d
	lea r12, [rip + radio_and_sound_data_386d90]
.L89e53:
	cmp dword ptr [r15 + r12], edi
	je .L89e6d
	add r15, 72
	cmp r15, 18432
	jne .L89e53
	xor eax, eax
	jmp .L89eb8
	.globl inside_89e6a
inside_89e6a:
	xor eax, eax
	ret
.L89e6d:
	mov dword ptr [rbp - 56], 0
	mov rax, qword ptr [r15 + r12 + 40]
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 40], 0
	mov edi, dword ptr [r15 + r12 + 4]
	test edi, edi
	je .L89e97
	lea rsi, [rbp - 56]
	call get_mixer_channel_state
.L89e97:
	test r14, r14
	je .L89ea3
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r14], rax
.L89ea3:
	test rbx, rbx
	je .L89eb3
	movss xmm0, dword ptr [r15 + r12 + 28]
	movss dword ptr [rbx], xmm0
.L89eb3:
	mov eax, 1
.L89eb8:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_sound_info, . - get_sound_info
.endif

// Copies the last sound error into a caller's buffer.
.ifndef FROM_C_get_sound_error_text
	.section .text.get_sound_error_text,"ax",@progbits
	.globl get_sound_error_text
	.type get_sound_error_text,@function
get_sound_error_text:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	mov rdi, qword ptr [rip + radio_and_sound_pointer_1ec8b8]
	pop rbp
	jmp copy_text_to_buffer
	.size get_sound_error_text, . - get_sound_error_text
.endif

// Reads a wave format description into a sound format record.
.ifndef FROM_C_parse_wave_format
	.section .text.parse_wave_format,"ax",@progbits
	.globl parse_wave_format
	.type parse_wave_format,@function
parse_wave_format:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Le22ab
	movzx eax, word ptr [rdi]
	cmp ax, -2
	jne .Le227a
	cmp word ptr [rdi + 16], 22
	lea rax, [rdi + 24]
	cmovb rax, rdi
	movzx eax, word ptr [rax]
.Le227a:
	mov ecx, dword ptr [rdi + 4]
	movzx edx, word ptr [rdi + 2]
	movzx edi, word ptr [rdi + 14]
	cmp ax, 3
	mov dword ptr [rsi], ecx
	mov word ptr [rsi + 4], dx
	mov word ptr [rsi + 6], di
	sete byte ptr [rsi + 8]
	movzx eax, ax
	or eax, 2
	cmp eax, 3
	jne .Le22ab
	mov rdi, rsi
	pop rbp
	jmp is_wave_format_supported
.Le22ab:
	xor eax, eax
	pop rbp
	ret
	.size parse_wave_format, . - parse_wave_format
.endif

// Starts once per object a thread that tells the mod about sound.
.ifndef FROM_C_start_sound_notify_thread
	.section .text.start_sound_notify_thread,"ax",@progbits
	.globl start_sound_notify_thread
	.type start_sound_notify_thread,@function
start_sound_notify_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xor r14d, r14d
	lea r15, [rip + radio_and_sound_data_3e25d0]
.Le22c6:
	mov rax, qword ptr [r14 + r15]
	cmp rax, rbx
	je .Le22fa
	test rax, rax
	je .Le22e0
	add r14, 8
	cmp r14, 32
	jne .Le22c6
	jmp .Le22fa
.Le22e0:
	lea rdi, [rip + run_sound_notify_loop]
	mov rsi, rbx
	xor edx, edx
	call create_mod_thread
	test rax, rax
	je .Le2305
	mov qword ptr [r14 + r15], rbx
.Le22fa:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Le2305:
	lea rdi, [rip + aSoundNoThreadT]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp write_log_line_cc1cc
	.size start_sound_notify_thread, . - start_sound_notify_thread
.endif

// Waits forever and calls the sound notify routine of an object.
.ifndef FROM_C_run_sound_notify_loop
	.section .text.run_sound_notify_loop,"ax",@progbits
	.globl run_sound_notify_loop
	.type run_sound_notify_loop,@function
run_sound_notify_loop:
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
	mov rbx, rcx
.Le236a:
	mov rdi, qword ptr [rbx]
	xor esi, esi
	mov edx, 4294967295
	call wait_until_condition_true
	test al, al
	je .Le236a
	call qword ptr [rbx + 8]
	jmp .Le236a
	.size run_sound_notify_loop, . - run_sound_notify_loop
.endif

// Returns the table of sound functions.
.ifndef FROM_C_get_sound_export_table
	.section .text.get_sound_export_table,"ax",@progbits
	.globl get_sound_export_table
	.type get_sound_export_table,@function
get_sound_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + radio_and_sound_pointer_1f7938]
	pop rbp
	ret
	int3
	lea rax, [rip + waveOutOpen]
	jmp inside_434d7
	lea rax, [rip + waveOutPrepareHeader]
	jmp inside_434d7
	lea rax, [rip + waveOutUnprepareHeader]
	jmp inside_434d7
	lea rax, [rip + waveOutWrite]
	jmp inside_434d7
	lea rax, [rip + waveOutReset]
	jmp inside_434d7
	lea rax, [rip + waveOutClose]
	jmp inside_434d7
	lea rax, [rip + waveOutPause]
	jmp inside_434d7
	lea rax, [rip + waveOutRestart]
	jmp inside_434d7
	lea rax, [rip + waveOutSetVolume]
	jmp inside_434d7
	lea rax, [rip + waveOutGetVolume]
	jmp inside_434d7
	lea rax, [rip + waveOutGetNumDevs]
	jmp inside_434d7
	lea rax, [rip + play_sound_source]
	jmp inside_434d7
	lea rax, [rip + play_sound_from_narrow_name]
	jmp inside_434d7
	lea rax, [rip + PlaySoundW]
	jmp inside_434d7
	lea rax, [rip + PlaySoundA]
	jmp inside_434d7
	.size get_sound_export_table, . - get_sound_export_table
.endif

// Opens a wave output device for a given format.
.ifndef FROM_C_waveOutOpen
	.section .text.waveOutOpen,"ax",@progbits
	.globl waveOutOpen
	.type waveOutOpen,@function
waveOutOpen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	dec esi
	mov r13d, 2
	cmp esi, -2
	jb .Le257f
	mov r15d, r9d
	mov r14, r8
	mov r12, rcx
	mov rbx, rdi
	lea rsi, [rbp - 52]
	mov rdi, rdx
	call parse_wave_format
	mov r13d, 32
	test al, al
	je .Le257f
	call is_sound_note_enabled
	test al, al
	je .Le24cb
	xor r13d, r13d
	test r15b, 1
	jne .Le257f
	test rbx, rbx
	je .Le24e6
	xor r13d, r13d
	lea rax, [rip + radio_and_sound_data_3e25f0]
.Le24b1:
	cmp dword ptr [r13 + rax], 0
	je .Le24f1
	add r13, 40
	cmp r13, 640
	jne .Le24b1
	jmp .Le2572
.Le24cb:
	mov r13d, 6
	test rbx, rbx
	je .Le257f
	mov qword ptr [rbx], 0
	jmp .Le257f
.Le24e6:
	mov r13d, 11
	jmp .Le257f
.Le24f1:
	lea rdi, [rbp - 52]
	call open_mixer_channel
	lea rsi, [rip + radio_and_sound_data_3e25f0]
	test eax, eax
	je .Le2572
	lea rdi, [rsi + r13]
	movzx ecx, word ptr [rbp - 48]
	movzx edx, word ptr [rbp - 46]
	shr edx, 3
	imul edx, ecx
	and r15d, 458752
	mov dword ptr [r13 + rsi], eax
	mov dword ptr [r13 + rsi + 4], edx
	mov dword ptr [r13 + rsi + 8], r15d
	mov qword ptr [r13 + rsi + 16], r12
	mov qword ptr [r13 + rsi + 24], r14
	mov dword ptr [r13 + rsi + 32], 4294967295
	mov r14, rdi
	mov qword ptr [rbx], rdi
	mov edi, eax
	mov esi, 1
	call set_mixer_channel_playing
	lea rdi, [rip + radio_and_sound_data_1f7a40]
	call start_sound_notify_thread
	xor r13d, r13d
	mov rdi, r14
	mov esi, 955
	xor edx, edx
	call notify_wave_out_client
	jmp .Le257f
.Le2572:
	mov qword ptr [rbx], 0
	mov r13d, 7
.Le257f:
	mov eax, r13d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size waveOutOpen, . - waveOutOpen
.endif

// Tells the mod of a wave event by callback, event or window message.
.ifndef FROM_C_notify_wave_out_client
	.section .text.notify_wave_out_client,"ax",@progbits
	.globl notify_wave_out_client
	.type notify_wave_out_client,@function
notify_wave_out_client:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rbx, rdx
	mov r15d, esi
	mov r14, rdi
	mov rdi, qword ptr [rdi + 16]
	call find_current_caller_mod
	lea rdi, [rbp - 36]
	mov esi, eax
	mov edx, 8
	call enter_mod_context
	mov eax, dword ptr [r14 + 8]
	cmp eax, 196608
	jne .Le25eb
	mov r8, qword ptr [r14 + 24]
	mov qword ptr [rsp + 32], 0
	mov rcx, r14
	mov edx, r15d
	mov r9, rbx
	call qword ptr [r14 + 16]
	mov eax, dword ptr [r14 + 8]
.Le25eb:
	mov r12, qword ptr [r14 + 16]
	cmp eax, 327680
	jne .Le260b
	lea rdi, [rip + aSetevent]
	call find_builtin_windows_function
	mov rcx, r12
	call rax
	mov eax, dword ptr [r14 + 8]
.Le260b:
	cmp eax, 65536
	jne .Le262c
	lea rdi, [rip + aPostmessagew]
	call find_builtin_windows_function
	mov rcx, r12
	mov edx, r15d
	mov r8, r14
	mov r9, rbx
	call rax
.Le262c:
	lea rdi, [rbp - 36]
	call leave_mod_context
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size notify_wave_out_client, . - notify_wave_out_client
.endif

// Reports whether any open wave device still plays.
.ifndef FROM_C_is_any_wave_out_busy
	.section .text.is_any_wave_out_busy,"ax",@progbits
	.globl is_any_wave_out_busy
	.type is_any_wave_out_busy,@function
is_any_wave_out_busy:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	lea r14, [rip + radio_and_sound_data_3e25f0]
.Le2652:
	mov edi, dword ptr [rbx + r14]
	test edi, edi
	je .Le2663
	call has_finished_mixer_buffers
	test al, al
	jne .Le2674
.Le2663:
	add rbx, 40
	cmp rbx, 640
	jne .Le2652
	xor eax, eax
	jmp .Le2676
.Le2674:
	mov al, 1
.Le2676:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_any_wave_out_busy, . - is_any_wave_out_busy
.endif

// Reports finished buffers for every open wave device.
.ifndef FROM_C_deliver_all_finished_wave_buffers
	.section .text.deliver_all_finished_wave_buffers,"ax",@progbits
	.globl deliver_all_finished_wave_buffers
	.type deliver_all_finished_wave_buffers,@function
deliver_all_finished_wave_buffers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea r14, [rip + radio_and_sound_data_3e25f0]
	xor r15d, r15d
	mov rbx, r14
.Le2692:
	cmp dword ptr [r15 + r14], 0
	je .Le26a5
	mov rdi, rbx
	call deliver_finished_wave_buffer
	test al, al
	jne .Le2692
.Le26a5:
	lea rbx, [r15 + r14]
	add rbx, 40
	add r15, 40
	cmp r15, 640
	jne .Le2692
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size deliver_all_finished_wave_buffers, . - deliver_all_finished_wave_buffers
.endif

// Takes one finished buffer, marks it done and notifies the mod.
.ifndef FROM_C_deliver_finished_wave_buffer
	.section .text.deliver_finished_wave_buffer,"ax",@progbits
	.globl deliver_finished_wave_buffer
	.type deliver_finished_wave_buffer,@function
deliver_finished_wave_buffer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov edi, dword ptr [rdi]
	lea rsi, [rbp - 24]
	call pop_finished_mixer_buffer
	mov r14d, eax
	test al, al
	je .Le2702
	mov rdx, qword ptr [rbp - 24]
	mov eax, dword ptr [rdx + 24]
	and eax, -18
	or eax, 1
	mov dword ptr [rdx + 24], eax
	mov rdi, rbx
	mov esi, 957
	call notify_wave_out_client
.Le2702:
	mov eax, r14d
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size deliver_finished_wave_buffer, . - deliver_finished_wave_buffer
.endif

// Marks a wave buffer header as prepared.
.ifndef FROM_C_waveOutPrepareHeader
	.section .text.waveOutPrepareHeader,"ax",@progbits
	.globl waveOutPrepareHeader
	.type waveOutPrepareHeader,@function
waveOutPrepareHeader:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + radio_and_sound_data_3e25f0]
.Le271b:
	lea r8, [rcx + rax]
	cmp r8, rdi
	jne .Le2729
	cmp dword ptr [rdi], 0
	jne .Le273c
.Le2729:
	add rax, 40
	cmp rax, 640
	jne .Le271b
	mov eax, 5
.Le273a:
	pop rbp
	ret
.Le273c:
	mov eax, 11
	test rsi, rsi
	je .Le273a
	cmp edx, 40
	jb .Le273a
	mov eax, dword ptr [rsi + 24]
	and eax, -20
	or eax, 2
	mov dword ptr [rsi + 24], eax
	xor eax, eax
	jmp .Le273a
	.size waveOutPrepareHeader, . - waveOutPrepareHeader
.endif

// Clears the prepared mark unless the buffer still plays.
.ifndef FROM_C_waveOutUnprepareHeader
	.section .text.waveOutUnprepareHeader,"ax",@progbits
	.globl waveOutUnprepareHeader
	.type waveOutUnprepareHeader,@function
waveOutUnprepareHeader:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + radio_and_sound_data_3e25f0]
.Le2768:
	lea rdx, [rcx + rax]
	cmp rdx, rdi
	jne .Le2776
	cmp dword ptr [rdi], 0
	jne .Le2789
.Le2776:
	add rax, 40
	cmp rax, 640
	jne .Le2768
	mov eax, 5
.Le2787:
	pop rbp
	ret
.Le2789:
	test rsi, rsi
	je .Le27a5
	mov ecx, dword ptr [rsi + 24]
	mov eax, 33
	test cl, 16
	jne .Le2787
	and ecx, -19
	mov dword ptr [rsi + 24], ecx
	xor eax, eax
	jmp .Le2787
.Le27a5:
	mov eax, 11
	jmp .Le2787
	.size waveOutUnprepareHeader, . - waveOutUnprepareHeader
.endif

// Queues a prepared wave buffer for playing.
.ifndef FROM_C_waveOutWrite
	.section .text.waveOutWrite,"ax",@progbits
	.globl waveOutWrite
	.type waveOutWrite,@function
waveOutWrite:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov rbx, rsi
	xor eax, eax
	lea rdx, [rip + radio_and_sound_data_3e25f0]
.Le27c1:
	lea rcx, [rdx + rax]
	cmp rcx, rdi
	jne .Le27d0
	mov ecx, dword ptr [rdi]
	test ecx, ecx
	jne .Le27e8
.Le27d0:
	add rax, 40
	cmp rax, 640
	jne .Le27c1
	mov eax, 5
.Le27e1:
	add rsp, 56
	pop rbx
	pop rbp
	ret
.Le27e8:
	test rbx, rbx
	je .Le2876
	mov r8d, dword ptr [rbx + 24]
	mov eax, 34
	test r8b, 2
	je .Le27e1
	mov eax, 33
	test r8b, 16
	jne .Le27e1
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 32], xmm0
	movups xmmword ptr [rbp - 48], xmm0
	mov qword ptr [rbp - 16], 0
	mov r9, qword ptr [rbx]
	mov qword ptr [rbp - 56], r9
	mov esi, dword ptr [rbx + 8]
	mov r10d, dword ptr [rdi + 4]
	mov eax, esi
	xor edx, edx
	div r10d
	mov dword ptr [rbp - 44], eax
	mov qword ptr [rbp - 24], rbx
	mov eax, r8d
	not eax
	test al, 12
	jne .Le2850
	mov eax, dword ptr [rbx + 28]
	cmp eax, 2
	jb .Le2850
	dec eax
	mov dword ptr [rbp - 32], eax
.Le2850:
	test r9, r9
	je .Le2876
	cmp r10d, esi
	jbe .Le2880
	or r8d, 1
	mov dword ptr [rbx + 24], r8d
	mov esi, 957
	mov rdx, rbx
	call notify_wave_out_client
	xor eax, eax
	jmp .Le27e1
.Le2876:
	mov eax, 11
	jmp .Le27e1
.Le2880:
	and r8d, -18
	or r8d, 16
	mov dword ptr [rbx + 24], r8d
	lea rsi, [rbp - 56]
	mov edi, ecx
	call queue_mixer_buffer
	mov ecx, eax
	xor eax, eax
	test cl, cl
	jne .Le27e1
	and byte ptr [rbx + 24], -17
	mov eax, 7
	jmp .Le27e1
	.size waveOutWrite, . - waveOutWrite
.endif

// Stops a wave device and returns all its buffers.
.ifndef FROM_C_waveOutReset
	.section .text.waveOutReset,"ax",@progbits
	.globl waveOutReset
	.type waveOutReset,@function
waveOutReset:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	xor eax, eax
	lea rcx, [rip + radio_and_sound_data_3e25f0]
.Le28c4:
	lea rdx, [rcx + rax]
	cmp rdx, rbx
	jne .Le28d3
	mov edi, dword ptr [rbx]
	test edi, edi
	jne .Le28e6
.Le28d3:
	add rax, 40
	cmp rax, 640
	jne .Le28c4
	mov eax, 5
	jmp .Le291a
.Le28e6:
	xor r14d, r14d
	xor esi, esi
	call set_mixer_channel_playing
	mov edi, dword ptr [rbx]
	call flush_mixer_channel
.Le28f7:
	cmp dword ptr [rbx], 0
	je .Le290b
	mov rdi, rbx
	call deliver_finished_wave_buffer
	test al, al
	jne .Le28f7
	mov r14d, dword ptr [rbx]
.Le290b:
	mov edi, r14d
	mov esi, 1
	call set_mixer_channel_playing
	xor eax, eax
.Le291a:
	pop rbx
	pop r14
	pop rbp
	ret
	.size waveOutReset, . - waveOutReset
.endif

// Closes a wave device when nothing is playing.
.ifndef FROM_C_waveOutClose
	.section .text.waveOutClose,"ax",@progbits
	.globl waveOutClose
	.type waveOutClose,@function
waveOutClose:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rdi
	xor eax, eax
	lea rcx, [rip + radio_and_sound_data_3e25f0]
.Le2936:
	lea rdx, [rcx + rax]
	cmp rdx, rbx
	jne .Le2945
	mov edi, dword ptr [rbx]
	test edi, edi
	jne .Le2963
.Le2945:
	add rax, 40
	cmp rax, 640
	jne .Le2936
	mov r14d, 5
.Le2957:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.Le2963:
	lea rsi, [rbp - 40]
	call get_mixer_channel_state
	test al, al
	je .Le298a
	mov r14d, 33
	cmp dword ptr [rbp - 40], 0
	jne .Le2957
	jmp .Le298a
.Le297e:
	mov rdi, rbx
	call deliver_finished_wave_buffer
	test al, al
	je .Le2996
.Le298a:
	xor r14d, r14d
	cmp dword ptr [rbx], 0
	jne .Le297e
	xor edi, edi
	jmp .Le2998
.Le2996:
	mov edi, dword ptr [rbx]
.Le2998:
	call close_mixer_channel
	mov rdi, rbx
	mov esi, 956
	xor edx, edx
	call notify_wave_out_client
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 32], 0
	jmp .Le2957
	.size waveOutClose, . - waveOutClose
.endif

// Pauses the voice of a wave device.
.ifndef FROM_C_waveOutPause
	.section .text.waveOutPause,"ax",@progbits
	.globl waveOutPause
	.type waveOutPause,@function
waveOutPause:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ecx, ecx
	lea rdx, [rip + radio_and_sound_data_3e25f0]
.Le29cf:
	lea rax, [rdx + rcx]
	cmp rax, rdi
	jne .Le29de
	mov eax, dword ptr [rdi]
	test eax, eax
	jne .Le29f2
.Le29de:
	add rcx, 40
	cmp rcx, 640
	jne .Le29cf
	mov ebx, 5
	jmp .Le29fd
.Le29f2:
	xor ebx, ebx
	mov edi, eax
	xor esi, esi
	call set_mixer_channel_playing
.Le29fd:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size waveOutPause, . - waveOutPause
.endif

// Checks the device and resumes it.
.ifndef FROM_C_waveOutRestart
	.section .text.waveOutRestart,"ax",@progbits
	.globl waveOutRestart
	.type waveOutRestart,@function
waveOutRestart:
	xor ecx, ecx
	lea rdx, [rip + radio_and_sound_data_3e25f0]
.Le2a0f:
	lea rax, [rdx + rcx]
	cmp rax, rdi
	jne .Le2a1e
	mov eax, dword ptr [rdi]
	test eax, eax
	.byte 0x75,0x13
.Le2a1e:
	add rcx, 40
	cmp rcx, 640
	jne .Le2a0f
	mov eax, 5
	ret
	.size waveOutRestart, . - waveOutRestart
.endif

// Resumes a paused voice.
.ifndef FROM_C_resume_wave_out_voice
	.section .text.resume_wave_out_voice,"ax",@progbits
	.globl resume_wave_out_voice
	.type resume_wave_out_voice,@function
resume_wave_out_voice:
	push rbp
	mov rbp, rsp
	mov edi, eax
	mov esi, 1
	call set_mixer_channel_playing
	xor eax, eax
	pop rbp
	ret
	.size resume_wave_out_voice, . - resume_wave_out_voice
.endif

// Checks the device and sets its volume.
.ifndef FROM_C_waveOutSetVolume
	.section .text.waveOutSetVolume,"ax",@progbits
	.globl waveOutSetVolume
	.type waveOutSetVolume,@function
waveOutSetVolume:
	xor ecx, ecx
	lea rdx, [rip + radio_and_sound_data_3e25f0]
.Le2a4e:
	lea rax, [rdx + rcx]
	cmp rax, rdi
	jne .Le2a5d
	mov eax, dword ptr [rdi]
	test eax, eax
	.byte 0x75,0x13
.Le2a5d:
	add rcx, 40
	cmp rcx, 640
	jne .Le2a4e
	mov eax, 5
	ret
	.size waveOutSetVolume, . - waveOutSetVolume
.endif

// Stores the volume and applies left and right levels to the voice.
.ifndef FROM_C_apply_wave_out_volume
	.section .text.apply_wave_out_volume,"ax",@progbits
	.globl apply_wave_out_volume
	.type apply_wave_out_volume,@function
apply_wave_out_volume:
	push rbp
	mov rbp, rsp
	movzx ecx, si
	cvtsi2ss xmm0, ecx
	mov dword ptr [rdi + 32], esi
	movss xmm2, dword ptr [rip + radio_and_sound_int_16ca74]
	divss xmm0, xmm2
	shr esi, 16
	cvtsi2ss xmm1, esi
	divss xmm1, xmm2
	mov edi, eax
	call set_mixer_channel_volume
	xor eax, eax
	pop rbp
	ret
	.size apply_wave_out_volume, . - apply_wave_out_volume
.endif

// Returns the stored volume of a wave device.
.ifndef FROM_C_waveOutGetVolume
	.section .text.waveOutGetVolume,"ax",@progbits
	.globl waveOutGetVolume
	.type waveOutGetVolume,@function
waveOutGetVolume:
	push rbp
	mov rbp, rsp
	xor eax, eax
	lea rcx, [rip + radio_and_sound_data_3e25f0]
.Le2aad:
	lea rdx, [rcx + rax]
	cmp rdx, rdi
	jne .Le2abb
	cmp dword ptr [rdi], 0
	jne .Le2ace
.Le2abb:
	add rax, 40
	cmp rax, 640
	jne .Le2aad
	mov eax, 5
.Le2acc:
	pop rbp
	ret
.Le2ace:
	test rsi, rsi
	je .Le2adc
	mov eax, dword ptr [rdi + 32]
	mov dword ptr [rsi], eax
	xor eax, eax
	jmp .Le2acc
.Le2adc:
	mov eax, 11
	jmp .Le2acc
	.size waveOutGetVolume, . - waveOutGetVolume
.endif

// Returns whether sound output is available.
.ifndef FROM_C_waveOutGetNumDevs
	.section .text.waveOutGetNumDevs,"ax",@progbits
	.globl waveOutGetNumDevs
	.type waveOutGetNumDevs,@function
waveOutGetNumDevs:
	push rbp
	mov rbp, rsp
	call is_sound_note_enabled
	movzx eax, al
	pop rbp
	ret
	.size waveOutGetNumDevs, . - waveOutGetNumDevs
.endif

// Plays a sound from memory or file, stopping the previous one.
.ifndef FROM_C_play_sound_source
	.section .text.play_sound_source,"ax",@progbits
	.globl play_sound_source
	.type play_sound_source,@function
play_sound_source:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov ebx, edx
	mov r15, rdi
	test bl, 16
	je .Le2b1a
	xor r14d, r14d
	call is_sound_still_playing
	test al, al
	jne .Le2c70
.Le2b1a:
	mov edi, dword ptr [rip + radio_and_sound_int_3e2874]
	call stop_sound
	mov dword ptr [rip + radio_and_sound_int_3e2874], 0
	mov edi, dword ptr [rip + radio_and_sound_int_3e2878]
	test edi, edi
	je .Le2b48
	call close_mixer_channel
	mov dword ptr [rip + radio_and_sound_int_3e2878], 0
.Le2b48:
	test r15, r15
	je .Le2c6a
	mov eax, ebx
	and eax, 64
	jne .Le2c6a
	xor r14d, r14d
	call is_sound_note_enabled
	test al, al
	je .Le2c70
	bt ebx, 16
	jb .Le2bac
	mov eax, ebx
	and eax, 262148
	cmp eax, 262148
	je .Le2bac
	mov r12d, ebx
	and r12d, 9
	test bl, 4
	jne .Le2bd6
	xor esi, esi
	cmp r12d, 9
	sete sil
	mov rdi, r15
	call play_sound_file
	mov r15d, eax
	mov dword ptr [rip + radio_and_sound_int_3e2874], eax
	jmp .Le2c4d
.Le2bac:
	cmp byte ptr [rip + radio_and_sound_byte_3e2870], 0
	jne .Le2c70
	mov byte ptr [rip + radio_and_sound_byte_3e2870], 1
	lea rdi, [rip + aPlaysoundAsksF]
	xor r14d, r14d
	xor eax, eax
	call write_log_line_cc1cc
	jmp .Le2c70
.Le2bd6:
	xorps xmm0, xmm0
	lea r8, [rbp - 84]
	movaps xmmword ptr [r8 + 20], xmm0
	movaps xmmword ptr [r8 + 4], xmm0
	movaps xmmword ptr [r8 - 12], xmm0
	mov esi, dword ptr [r15 + 4]
	add rsi, 8
	lea rdx, [rbp - 44]
	lea rcx, [rbp - 96]
	mov rdi, r15
	call parse_wav_file
	xor r15d, r15d
	test al, al
	je .Le2c4d
	lea rdi, [rbp - 44]
	call open_mixer_channel
	mov dword ptr [rip + radio_and_sound_int_3e2878], eax
	test eax, eax
	je .Le2c4d
	xor ecx, ecx
	cmp r12d, 9
	sete cl
	neg ecx
	lea rsi, [rbp - 96]
	mov dword ptr [rsi + 24], ecx
	mov edi, eax
	call queue_mixer_buffer
	mov edi, dword ptr [rip + radio_and_sound_int_3e2878]
	mov r15d, 1
	mov esi, 1
	call set_mixer_channel_playing
.Le2c4d:
	test r15d, r15d
	je .Le2c70
	test bl, 1
	jne .Le2c6a
	lea rdi, [rip + has_sound_finished]
	xor esi, esi
	mov edx, 4294967295
	call wait_until_condition_true
.Le2c6a:
	mov r14d, 1
.Le2c70:
	mov eax, r14d
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size play_sound_source, . - play_sound_source
.endif

// Reports whether the current PlaySound sound still runs.
.ifndef FROM_C_is_sound_still_playing
	.section .text.is_sound_still_playing,"ax",@progbits
	.globl is_sound_still_playing
	.type is_sound_still_playing,@function
is_sound_still_playing:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov edi, dword ptr [rip + radio_and_sound_int_3e2874]
	call is_sound_playing
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .Le2cbd
	mov edi, dword ptr [rip + radio_and_sound_int_3e2878]
	test edi, edi
	je .Le2cbb
	lea rsi, [rbp - 24]
	call get_mixer_channel_state
	test al, al
	je .Le2cbb
	cmp dword ptr [rbp - 24], 0
	setne al
	jmp .Le2cbd
.Le2cbb:
	xor eax, eax
.Le2cbd:
	add rsp, 32
	pop rbp
	ret
	int3
	.size is_sound_still_playing, . - is_sound_still_playing
.endif

// Returns true when the current sound has ended.
.ifndef FROM_C_has_sound_finished
	.section .text.has_sound_finished,"ax",@progbits
	.globl has_sound_finished
	.type has_sound_finished,@function
has_sound_finished:
	push rbp
	mov rbp, rsp
	call is_sound_still_playing
	xor al, 1
	pop rbp
	ret
	.size has_sound_finished, . - has_sound_finished
.endif

// Converts a narrow sound name and plays it.
.ifndef FROM_C_play_sound_from_narrow_name
	.section .text.play_sound_from_narrow_name,"ax",@progbits
	.globl play_sound_from_narrow_name
	.type play_sound_from_narrow_name,@function
play_sound_from_narrow_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 528
	mov ebx, edx
	mov rdx, rdi
	test rdi, rdi
	je .Le2d35
	mov eax, ebx
	and eax, 4
	jne .Le2d35
	xor r14d, r14d
	lea r8, [rbp - 544]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r9d, 260
	call convert_utf8_to_utf16
	test eax, eax
	jle .Le2d26
	lea rdi, [rbp - 544]
	mov edx, ebx
	call play_sound_source
	mov r14d, eax
.Le2d26:
	mov eax, r14d
	add rsp, 528
	pop rbx
	pop r14
	pop rbp
	ret
.Le2d35:
	mov rdi, rdx
	mov edx, ebx
	add rsp, 528
	pop rbx
	pop r14
	pop rbp
	jmp play_sound_source
	.size play_sound_from_narrow_name, . - play_sound_from_narrow_name
.endif

// Forwards a wide sound request to the player.
.ifndef FROM_C_PlaySoundW
	.section .text.PlaySoundW,"ax",@progbits
	.globl PlaySoundW
	.type PlaySoundW,@function
PlaySoundW:
	push rbp
	mov rbp, rsp
	mov edx, esi
	pop rbp
	jmp play_sound_source
	.size PlaySoundW, . - PlaySoundW
.endif

// Forwards a narrow sound request to the converter and player.
.ifndef FROM_C_PlaySoundA
	.section .text.PlaySoundA,"ax",@progbits
	.globl PlaySoundA
	.type PlaySoundA,@function
PlaySoundA:
	push rbp
	mov rbp, rsp
	mov edx, esi
	pop rbp
	jmp play_sound_from_narrow_name
	.size PlaySoundA, . - PlaySoundA
.endif

// Allocates the emulated XAudio2 engine object with its method table.
.ifndef FROM_C_XAudio2Create
	.section .text.XAudio2Create,"ax",@progbits
	.globl XAudio2Create
	.type XAudio2Create,@function
XAudio2Create:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, 16
	call malloc
	test rax, rax
	je .Lf876b
	lea rcx, [rip + radio_and_sound_data_1f9ef0]
	mov qword ptr [rax], rcx
	mov dword ptr [rax + 8], 1
	mov byte ptr [rax + 12], 1
	xor ecx, ecx
	jmp .Lf8770
	.globl inside_f8764
inside_f8764:
	mov ecx, 2147500035
	jmp .Lf8779
.Lf876b:
	mov ecx, 2147942414
.Lf8770:
	mov qword ptr [rbx], rax
	add rsp, 8
	pop rbx
	pop rbp
.Lf8779:
	mov eax, ecx
	ret
	lea rax, [rip + xaudio2_query_interface]
	jmp inside_434d7
	lea rax, [rip + xaudio2_add_reference]
	jmp inside_434d7
	lea rax, [rip + xaudio2_release_engine]
	jmp inside_434d7
	lea rax, [rip + xaudio2_register_callbacks]
	jmp inside_434d7
	lea rax, [rip + xaudio2_unregister_callbacks]
	jmp inside_434d7
	mov eax, 2291531777
	test rdx, rdx
	je inside_f8990
	.size XAudio2Create, . - XAudio2Create
.endif

// Creates a source voice for a wave format, refusing unsupported formats and effects.
.ifndef FROM_C_xaudio2_create_source_voice
	.section .text.xaudio2_create_source_voice,"ax",@progbits
	.globl xaudio2_create_source_voice
	.type xaudio2_create_source_voice,@function
xaudio2_create_source_voice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 192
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
	mov r12, r8
	test r8, r8
	je .Lf8940
	mov r14d, r9d
	mov rbx, rdx
	mov r15, rcx
	lea rsi, [rbp - 220]
	mov rdi, r12
	call parse_wave_format
	test al, al
	je .Lf891c
	mov rax, qword ptr [rbp + 64]
	lea r10, [rbp - 232]
	mov qword ptr [r10], 0
	movzx ecx, word ptr [rbp - 216]
	mov r8d, dword ptr [rbp - 220]
	lea rdx, [rip + radio_and_sound_data_1f9f60]
	mov rdi, r15
	xor esi, esi
	mov r9d, r14d
	push r10
	push rax
	call allocate_xaudio2_voice
	add rsp, 16
	test eax, eax
	jne .Lf8940
	mov r15, qword ptr [rbp + 56]
	lea rdi, [rbp - 220]
	movzx eax, word ptr [rdi + 4]
	movzx ecx, word ptr [rdi + 6]
	shr ecx, 3
	imul ecx, eax
	mov r14, qword ptr [rbp - 232]
	mov dword ptr [r14 + 212], ecx
	mov qword ptr [r14 + 216], r15
	call open_mixer_channel
	mov dword ptr [r14 + 204], eax
	test eax, eax
	je .Lf8991
	mov r12, qword ptr [rbp + 72]
	test r15, r15
	je .Lf88df
	lea rdi, [rip + radio_and_sound_data_1fa048]
	call start_sound_notify_thread
.Lf88df:
	test r12, r12
	je .Lf8910
	cmp dword ptr [r12], 0
	je .Lf8910
	test byte ptr [rip + radio_and_sound_byte_3e9916], 1
	jne .Lf8910
	mov byte ptr [rip + radio_and_sound_byte_3e9916], 1
	lea rdi, [rip + aXaudio2TheModA]
	lea rsi, [rip + aEffects]
	xor eax, eax
	call write_log_line_cc1cc
.Lf8910:
	call apply_all_voice_volumes
	mov qword ptr [rbx], r14
	xor eax, eax
	jmp .Lf8940
.Lf891c:
	movzx esi, word ptr [r12]
	movzx edx, word ptr [r12 + 14]
	movzx ecx, word ptr [r12 + 2]
	lea rdi, [rip + aXaudio2FormatU]
	xor eax, eax
	call write_log_line_cc1cc
	mov eax, 2290679816
.Lf8940:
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
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	.globl inside_f8990
inside_f8990:
	ret
.Lf8991:
	mov rdi, r14
	call xaudio2_destroy_voice
	lea rdi, [rip + aXaudio2NoRoomF]
	xor eax, eax
	call write_log_line_cc1cc
	mov eax, 2147942414
	jmp .Lf8940
	.size xaudio2_create_source_voice, . - xaudio2_create_source_voice
.endif

// Unsure: passes four reordered arguments to the Windows-convention call helper.
.ifndef FROM_C_call_audio_callback_first
	.section .text.call_audio_callback_first,"ax",@progbits
	.globl call_audio_callback_first
	.type call_audio_callback_first,@function
call_audio_callback_first:
	lea rax, [rip + xaudio2_create_submix_voice]
	jmp call_function_with_windows_args
	.size call_audio_callback_first, . - call_audio_callback_first
.endif

// Unsure: second identical thunk into the Windows-convention call helper.
.ifndef FROM_C_call_audio_callback_second
	.section .text.call_audio_callback_second,"ax",@progbits
	.globl call_audio_callback_second
	.type call_audio_callback_second,@function
call_audio_callback_second:
	lea rax, [rip + xaudio2_create_mastering_voice]
	jmp call_function_with_windows_args
	lea rax, [rip + xaudio2_start_engine]
	jmp inside_434d7
	lea rax, [rip + xaudio2_stop_engine]
	jmp inside_434d7
	lea rax, [rip + xaudio2_commit_changes]
	jmp inside_434d7
	lea rax, [rip + xaudio2_get_performance_data]
	jmp inside_434d7
	lea rax, [rip + xaudio2_set_debug_configuration]
	jmp inside_434d7
	.size call_audio_callback_second, . - call_audio_callback_second
.endif

// Returns the engine object for the known interface ids and refuses others.
.ifndef FROM_C_xaudio2_query_interface
	.section .text.xaudio2_query_interface,"ax",@progbits
	.globl xaudio2_query_interface
	.type xaudio2_query_interface,@function
xaudio2_query_interface:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .Lf8a54
	test rsi, rsi
	je .Lf8a46
	mov eax, dword ptr [rsi]
	cmp eax, 1624824520
	je .Lf8a3c
	cmp eax, 721609679
	je .Lf8a3c
	test eax, eax
	jne .Lf8a46
	cmp dword ptr [rsi + 4], 0
	jne .Lf8a46
	cmp dword ptr [rsi + 8], 192
	jne .Lf8a46
	cmp dword ptr [rsi + 12], 1174405120
	jne .Lf8a46
.Lf8a3c:
	mov qword ptr [rdx], rdi
	inc dword ptr [rdi + 8]
	xor eax, eax
	jmp .Lf8a59
.Lf8a46:
	mov qword ptr [rdx], 0
	mov eax, 2147500034
	jmp .Lf8a59
.Lf8a54:
	mov eax, 2147500035
.Lf8a59:
	pop rbp
	ret
	.size xaudio2_query_interface, . - xaudio2_query_interface
.endif

// Increments the engine reference count.
.ifndef FROM_C_xaudio2_add_reference
	.section .text.xaudio2_add_reference,"ax",@progbits
	.globl xaudio2_add_reference
	.type xaudio2_add_reference,@function
xaudio2_add_reference:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rdi + 8]
	inc eax
	mov dword ptr [rdi + 8], eax
	pop rbp
	ret
	.size xaudio2_add_reference, . - xaudio2_add_reference
.endif

// Decrements the engine reference count and destroys the engine at zero.
.ifndef FROM_C_xaudio2_release_engine
	.section .text.xaudio2_release_engine,"ax",@progbits
	.globl xaudio2_release_engine
	.type xaudio2_release_engine,@function
xaudio2_release_engine:
	mov eax, dword ptr [rdi + 8]
	dec eax
	mov dword ptr [rdi + 8], eax
	.byte 0x74,0x01
	ret
	.size xaudio2_release_engine, . - xaudio2_release_engine
.endif

// Destroys every voice that belongs to the engine.
.ifndef FROM_C_xaudio2_destroy_engine
	.section .text.xaudio2_destroy_engine,"ax",@progbits
	.globl xaudio2_destroy_engine
	.type xaudio2_destroy_engine,@function
xaudio2_destroy_engine:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xor r14d, r14d
	lea r15, [rip + radio_and_sound_data_3e9310]
.Lf8a8b:
	mov rdi, qword ptr [r14 + r15]
	test rdi, rdi
	je .Lf8a9f
	cmp qword ptr [rdi + 16], rbx
	jne .Lf8a9f
	call xaudio2_destroy_voice
.Lf8a9f:
	add r14, 8
	cmp r14, 1536
	jne .Lf8a8b
	mov rdi, rbx
	call free
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size xaudio2_destroy_engine, . - xaudio2_destroy_engine
.endif

// Removes a voice from the voice table and closes its mixer channel.
.ifndef FROM_C_xaudio2_destroy_voice
	.section .text.xaudio2_destroy_voice,"ax",@progbits
	.globl xaudio2_destroy_voice
	.type xaudio2_destroy_voice,@function
xaudio2_destroy_voice:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	xor eax, eax
	lea rcx, [rip + radio_and_sound_data_3e9310]
.Lf8ad3:
	test rbx, rbx
	je .Lf8ade
	cmp qword ptr [rax + rcx], rbx
	je .Lf8af1
.Lf8ade:
	add rax, 8
	cmp rax, 1536
	jne .Lf8ad3
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lf8af1:
	mov qword ptr [rax + rcx], 0
	mov edi, dword ptr [rbx + 204]
	test edi, edi
	je .Lf8b08
	call close_mixer_channel
.Lf8b08:
	mov rdi, rbx
	call free
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size xaudio2_destroy_voice, . - xaudio2_destroy_voice
.endif

// Recomputes output volumes of every voice and sends them to the mixer.
.ifndef FROM_C_apply_all_voice_volumes
	.section .text.apply_all_voice_volumes,"ax",@progbits
	.globl apply_all_voice_volumes
	.type apply_all_voice_volumes,@function
apply_all_voice_volumes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	xor r15d, r15d
	lea r12, [rip + radio_and_sound_data_3e9310]
	lea rbx, [rbp - 48]
.Lf8b38:
	mov rdi, qword ptr [r15 + r12]
	test rdi, rdi
	je .Lf8b66
	mov r14d, dword ptr [rdi + 204]
	test r14d, r14d
	je .Lf8b66
	xor esi, esi
	call compute_voice_output_gains
	movlhps xmm0, xmm1
	movups xmmword ptr [rbp - 48], xmm0
	mov edi, r14d
	mov rsi, rbx
	call set_mixer_channel_gains
.Lf8b66:
	add r15, 8
	cmp r15, 1536
	jne .Lf8b38
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_all_voice_volumes, . - apply_all_voice_volumes
.endif

// Multiplies a voice's volumes and matrices through its sends into left and right gains.
.ifndef FROM_C_compute_voice_output_gains
	.section .text.compute_voice_output_gains,"ax",@progbits
	.globl compute_voice_output_gains
	.type compute_voice_output_gains,@function
compute_voice_output_gains:
.Lf8b80:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	movss xmm0, dword ptr [rdi + 40]
	movss xmm1, dword ptr [rdi + 48]
	mulss xmm1, xmm0
	movss dword ptr [rbp - 96], xmm1
	mov qword ptr [rbp - 92], 0
	mulss xmm0, dword ptr [rdi + 52]
	movss dword ptr [rbp - 84], xmm0
	cmp dword ptr [rdi + 8], 2
	jne .Lf8bd5
	mov eax, dword ptr [rbp - 96]
	mov dword ptr [rbp - 64], eax
	mov rax, qword ptr [rbp - 92]
	mov qword ptr [rbp - 60], rax
	mov eax, dword ptr [rbp - 84]
	mov dword ptr [rbp - 52], eax
	jmp .Lf8d49
.Lf8bd5:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	cmp esi, 7
	jg .Lf8d49
	mov rbx, rdi
	mov r8d, dword ptr [rdi + 200]
	test r8d, r8d
	jle .Lf8d49
	inc esi
	xor r12d, r12d
	lea r13, [rip + radio_and_sound_data_3e9310]
	mov qword ptr [rbp - 104], r8
.Lf8c08:
	lea r14, [r12 + 2*r12]
	mov rdi, qword ptr [rbx + 8*r14 + 104]
	xor eax, eax
.Lf8c13:
	mov rcx, qword ptr [rax + r13]
	test rcx, rcx
	setne dl
	cmp rcx, rdi
	sete cl
	and cl, dl
	jne .Lf8c36
	lea rdx, [rax + 8]
	cmp rax, 1528
	mov rax, rdx
	jne .Lf8c13
.Lf8c36:
	test cl, cl
	je .Lf8d3d
	mov r15d, esi
	call .Lf8b80
	lea rax, [rbx + 8*r14]
	add rax, 112
	movshdup xmm2, xmm0
	movshdup xmm3, xmm1
	mov cl, 1
	xor edx, edx
.Lf8c5a:
	movss xmm4, dword ptr [rax + 4*rdx]
	movss xmm5, dword ptr [rax + 4*rdx + 8]
	movaps xmm6, xmm2
	mulss xmm6, xmm5
	movaps xmm7, xmm0
	mulss xmm7, xmm4
	addss xmm7, xmm6
	movss dword ptr [rbp + 4*rdx - 80], xmm7
	mulss xmm5, xmm3
	mulss xmm4, xmm1
	addss xmm4, xmm5
	movss dword ptr [rbp + 4*rdx - 72], xmm4
	mov edx, 1
	test cl, 1
	mov ecx, 0
	jne .Lf8c5a
	movsd xmm0, qword ptr [rbp - 80]
	movsd xmm1, qword ptr [rbp - 72]
	movshdup xmm2, xmm0
	movshdup xmm3, xmm1
	mov al, 1
	xor ecx, ecx
.Lf8cb4:
	movss xmm4, dword ptr [rbp + 4*rcx - 96]
	movss xmm5, dword ptr [rbp + 4*rcx - 88]
	movaps xmm6, xmm2
	mulss xmm6, xmm5
	movaps xmm7, xmm0
	mulss xmm7, xmm4
	addss xmm7, xmm6
	movss dword ptr [rbp + 4*rcx - 80], xmm7
	mulss xmm5, xmm3
	mulss xmm4, xmm1
	addss xmm4, xmm5
	movss dword ptr [rbp + 4*rcx - 72], xmm4
	mov ecx, 1
	test al, 1
	mov eax, 0
	jne .Lf8cb4
	movups xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rbp - 80], xmm0
	mov al, 1
	xor ecx, ecx
	mov esi, r15d
	mov r8, qword ptr [rbp - 104]
.Lf8d0b:
	movss xmm0, dword ptr [rbp + 4*rcx - 80]
	addss xmm0, dword ptr [rbp + 4*rcx - 64]
	movss xmm1, dword ptr [rbp + 4*rcx - 72]
	movss dword ptr [rbp + 4*rcx - 64], xmm0
	addss xmm1, dword ptr [rbp + 4*rcx - 56]
	movss dword ptr [rbp + 4*rcx - 56], xmm1
	mov ecx, 1
	test al, 1
	mov eax, 0
	jne .Lf8d0b
.Lf8d3d:
	inc r12
	cmp r12, r8
	jb .Lf8c08
.Lf8d49:
	movsd xmm0, qword ptr [rbp - 64]
	movsd xmm1, qword ptr [rbp - 56]
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size compute_voice_output_gains, . - compute_voice_output_gains
.endif

// Engine method stub that reports success without registering anything.
.ifndef FROM_C_xaudio2_register_callbacks
	.section .text.xaudio2_register_callbacks,"ax",@progbits
	.globl xaudio2_register_callbacks
	.type xaudio2_register_callbacks,@function
xaudio2_register_callbacks:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size xaudio2_register_callbacks, . - xaudio2_register_callbacks
.endif

// Engine method stub that does nothing.
.ifndef FROM_C_xaudio2_unregister_callbacks
	.section .text.xaudio2_unregister_callbacks,"ax",@progbits
	.globl xaudio2_unregister_callbacks
	.type xaudio2_unregister_callbacks,@function
xaudio2_unregister_callbacks:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size xaudio2_unregister_callbacks, . - xaudio2_unregister_callbacks
.endif

// Finds a free table slot, allocates a voice and sets its outputs.
.ifndef FROM_C_allocate_xaudio2_voice
	.section .text.allocate_xaudio2_voice,"ax",@progbits
	.globl allocate_xaudio2_voice
	.type allocate_xaudio2_voice,@function
allocate_xaudio2_voice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13d, esi
	mov r12, rdi
	xor r14d, r14d
	lea r15, [rip + radio_and_sound_data_3e9310]
.Lf8d91:
	cmp qword ptr [r14 + r15], 0
	je .Lf8daa
	add r14, 8
	cmp r14, 1536
	jne .Lf8d91
	jmp .Lf8e66
.Lf8daa:
	mov qword ptr [rbp - 64], rdx
	mov dword ptr [rbp - 48], ecx
	mov dword ptr [rbp - 52], r9d
	mov dword ptr [rbp - 56], r8d
	mov edi, 1256
	call malloc
	test rax, rax
	je .Lf8e66
	mov rbx, rax
	mov rdi, rax
	add rdi, 12
	mov dword ptr [rbp - 44], r13d
	xor r13d, r13d
	mov edx, 1244
	xor esi, esi
	call memset
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbx], rax
	mov ecx, dword ptr [rbp - 44]
	mov dword ptr [rbx + 8], ecx
	mov qword ptr [rbx + 16], r12
	mov eax, dword ptr [rip + radio_and_sound_int_3e9910]
	inc eax
	mov dword ptr [rip + radio_and_sound_int_3e9910], eax
	mov dword ptr [rbx + 24], eax
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [rbx + 28], eax
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbx + 32], eax
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rbx + 36], eax
	movaps xmm0, xmmword ptr [rip + block_16c3c0]
	movups xmmword ptr [rbx + 40], xmm0
	movsd xmm1, qword ptr [rip + block_16b8d0]
	movsd qword ptr [rbx + 92], xmm1
	movups xmmword ptr [rbx + 56], xmm0
	movups xmmword ptr [rbx + 72], xmm0
	mov qword ptr [r14 + r15], rbx
	cmp ecx, 2
	je .Lf8e6e
	mov rdi, rbx
	mov rsi, qword ptr [rbp + 16]
	call set_outputs_unless_master
	test eax, eax
	je .Lf8e6e
	mov r14d, eax
	mov rdi, rbx
	call xaudio2_destroy_voice
	mov r13d, r14d
	jmp .Lf8e75
.Lf8e66:
	mov r13d, 2147942414
	jmp .Lf8e75
.Lf8e6e:
	mov rax, qword ptr [rbp + 24]
	mov qword ptr [rax], rbx
.Lf8e75:
	mov eax, r13d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size allocate_xaudio2_voice, . - allocate_xaudio2_voice
.endif

// Accepts an empty effect chain and reports a requested effect as unsupported once.
.ifndef FROM_C_voice_set_effect_chain
	.section .text.voice_set_effect_chain,"ax",@progbits
	.globl voice_set_effect_chain
	.type voice_set_effect_chain,@function
voice_set_effect_chain:
	test rsi, rsi
	.byte 0x74,0x2f
	cmp dword ptr [rsi], 0
	.byte 0x74,0x2a
	test byte ptr [rip + radio_and_sound_byte_3e9916], 1
	.byte 0x75,0x21
	.size voice_set_effect_chain, . - voice_set_effect_chain
.endif

// Logs once that the mod asks for audio effects.
.ifndef FROM_C_report_unsupported_effects
	.section .text.report_unsupported_effects,"ax",@progbits
	.globl report_unsupported_effects
	.type report_unsupported_effects,@function
report_unsupported_effects:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + radio_and_sound_byte_3e9916], 1
	lea rdi, [rip + aXaudio2TheModA]
	lea rsi, [rip + aEffects]
	xor eax, eax
	call write_log_line_cc1cc
	pop rbp
	.globl inside_f8ebb
inside_f8ebb:
	xor eax, eax
	ret
	.size report_unsupported_effects, . - report_unsupported_effects
.endif

// Calls the output setup only for one kind of voice.
.ifndef FROM_C_set_outputs_unless_master
	.section .text.set_outputs_unless_master,"ax",@progbits
	.globl set_outputs_unless_master
	.type set_outputs_unless_master,@function
set_outputs_unless_master:
	mov eax, 2291531777
	cmp dword ptr [rdi + 8], 2
	je inside_f90a7
	.size set_outputs_unless_master, . - set_outputs_unless_master
.endif

// Builds a voice's list of send targets and default output matrices.
.ifndef FROM_C_voice_set_output_voices
	.section .text.voice_set_output_voices,"ax",@progbits
	.globl voice_set_output_voices
	.type voice_set_output_voices,@function
voice_set_output_voices:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	mov rdx, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	test rsi, rsi
	je .Lf8fc0
	mov r8d, dword ptr [rsi]
	mov eax, 2291531777
	cmp r8, 4
	ja .Lf909f
	test r8d, r8d
	je .Lf907e
	mov rcx, qword ptr [rsi + 4]
	xor esi, esi
	lea rdi, [rip + radio_and_sound_data_3e9310]
	movaps xmm0, xmmword ptr [rip + block_16c210]
	movss xmm1, dword ptr [rip + int_16c594]
	movaps xmm2, xmmword ptr [rip + block_16c170]
.Lf8f3d:
	lea r9, [rsi + 2*rsi]
	mov r10, qword ptr [rcx + 4*r9 + 4]
	xor r11d, r11d
.Lf8f49:
	mov rbx, qword ptr [r11 + rdi]
	test rbx, rbx
	setne r14b
	cmp rbx, r10
	sete bl
	and bl, r14b
	jne .Lf8f6f
	lea r14, [r11 + 8]
	cmp r11, 1528
	mov r11, r14
	jne .Lf8f49
.Lf8f6f:
	test bl, bl
	je .Lf909f
	cmp dword ptr [r10 + 8], 0
	je .Lf909f
	cmp dword ptr [r10 + 32], 1
	sete r11b
	cmp dword ptr [rdx + 32], 2
	setae bl
	movaps xmm3, xmm0
	test bl, r11b
	jne .Lf8f9d
	movaps xmm3, xmm1
.Lf8f9d:
	movaps xmm4, xmm0
	jne .Lf8fa5
	movaps xmm4, xmm2
.Lf8fa5:
	movlhps xmm3, xmm4
	mov qword ptr [rbp + 8*r9 - 112], r10
	movups xmmword ptr [rbp + 8*r9 - 104], xmm3
	inc rsi
	cmp rsi, r8
	jne .Lf8f3d
	jmp .Lf9081
.Lf8fc0:
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3e9310]
	movaps xmm1, xmmword ptr [rip + block_16c210]
	movss xmm2, dword ptr [rip + int_16c594]
	movaps xmm3, xmmword ptr [rip + block_16c170]
	xorps xmm4, xmm4
	xor r9d, r9d
	xor edi, edi
.Lf8fe7:
	mov r8, rdi
	mov rsi, r9
.Lf8fed:
	mov rdi, qword ptr [rsi + rax]
	test rdi, rdi
	je .Lf900c
	test ecx, ecx
	jne .Lf900c
	xor ecx, ecx
	cmp dword ptr [rdi + 8], 2
	jne .Lf900c
	mov r9, qword ptr [rdi + 16]
	cmp r9, qword ptr [rdx + 16]
	je .Lf901b
.Lf900c:
	add rsi, 8
	cmp rsi, 1536
	jne .Lf8fed
	jmp .Lf9062
.Lf901b:
	cmp dword ptr [rdi + 32], 1
	sete cl
	cmp dword ptr [rdx + 32], 2
	setae r8b
	movaps xmm4, xmm1
	test r8b, cl
	jne .Lf9035
	movaps xmm4, xmm2
.Lf9035:
	movaps xmm0, xmm1
	jne .Lf903d
	movaps xmm0, xmm3
.Lf903d:
	lea r9, [rsi + 8]
	mov ecx, 1
	cmp rsi, 1528
	jne .Lf8fe7
	movlhps xmm4, xmm0
	movups xmmword ptr [rbp - 104], xmm4
	mov qword ptr [rbp - 112], rdi
	mov r8d, 1
	jmp .Lf9081
.Lf9062:
	movlhps xmm4, xmm0
	movups xmmword ptr [rbp - 104], xmm4
	mov qword ptr [rbp - 112], r8
	mov r8d, 1
	test ecx, ecx
	jne .Lf9081
	mov eax, 2291531777
	jmp .Lf909f
.Lf907e:
	xor r8d, r8d
.Lf9081:
	lea rdi, [rdx + 104]
	lea rsi, [rbp - 112]
	mov ecx, 12
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov dword ptr [rdx + 200], r8d
	call apply_all_voice_volumes
	xor eax, eax
.Lf909f:
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	.globl inside_f90a7
inside_f90a7:
	ret
	lea rax, [rip + voice_get_details]
	jmp inside_434d7
	lea rax, [rip + set_outputs_unless_master]
	jmp inside_434d7
	lea rax, [rip + voice_set_effect_chain]
	jmp inside_434d7
	lea rax, [rip + voice_toggle_effect]
	jmp inside_434d7
	lea rax, [rip + voice_get_effect_state]
	jmp inside_434d7
	lea rax, [rip + voice_set_effect_parameters]
	jmp inside_434d7
	lea rax, [rip + voice_get_effect_parameters]
	jmp inside_434d7
	lea rax, [rip + voice_set_filter_parameters]
	jmp inside_434d7
	lea rax, [rip + voice_get_filter_parameters]
	jmp inside_434d7
	lea rax, [rip + voice_set_output_filter]
	jmp inside_434d7
	lea rax, [rip + voice_get_output_filter]
	jmp inside_434d7
	ucomiss xmm1, dword ptr [rip + radio_and_sound_int_16c714]
	mov eax, 2291531777
	jbe inside_f91e4
	movss xmm0, dword ptr [rip + radio_and_sound_int_16c674]
	ucomiss xmm0, xmm1
	jbe inside_f91e4
	.size voice_set_output_voices, . - voice_set_output_voices
.endif

// Stores the voice volume and updates the gains.
.ifndef FROM_C_voice_set_volume
	.section .text.voice_set_volume,"ax",@progbits
	.globl voice_set_volume
	.type voice_set_volume,@function
voice_set_volume:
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
	movss dword ptr [rcx + 40], xmm1
	call apply_all_voice_volumes
	xor eax, eax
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
	.globl inside_f91e4
inside_f91e4:
	ret
	int3
	lea rax, [rip + voice_get_volume]
	jmp inside_434d7
	lea rax, [rip + voice_set_channel_volumes]
	jmp inside_434d7
	lea rax, [rip + voice_get_channel_volumes]
	jmp inside_434d7
	lea rax, [rip + voice_set_output_matrix]
	jmp inside_434d7
	lea rax, [rip + voice_get_output_matrix]
	jmp inside_434d7
	lea rax, [rip + xaudio2_destroy_voice]
	jmp inside_434d7
	lea rax, [rip + source_voice_start]
	jmp inside_434d7
	lea rax, [rip + source_voice_stop]
	jmp inside_434d7
	lea rax, [rip + source_voice_submit_buffer]
	jmp inside_434d7
	lea rax, [rip + source_voice_flush_buffers]
	jmp inside_434d7
	lea rax, [rip + source_voice_discontinuity]
	jmp inside_434d7
	lea rax, [rip + source_voice_exit_loop]
	jmp inside_434d7
	lea rax, [rip + source_voice_get_state]
	jmp inside_434d7
	ucomiss xmm1, dword ptr [rip + radio_and_sound_int_16c714]
	mov eax, 2291531777
	jbe inside_f9343
	movss xmm0, dword ptr [rip + radio_and_sound_int_16c674]
	ucomiss xmm0, xmm1
	jbe inside_f9343
	.size voice_set_volume, . - voice_set_volume
.endif

// Stores the frequency ratio and passes it to the mixer channel.
.ifndef FROM_C_voice_set_frequency_ratio
	.section .text.voice_set_frequency_ratio,"ax",@progbits
	.globl voice_set_frequency_ratio
	.type voice_set_frequency_ratio,@function
voice_set_frequency_ratio:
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
	movss dword ptr [rcx + 44], xmm1
	mov edi, dword ptr [rcx + 204]
	movaps xmm0, xmm1
	call set_mixer_channel_pitch
	xor eax, eax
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
	.globl inside_f9343
inside_f9343:
	ret
	lea rax, [rip + voice_get_frequency_ratio]
	jmp inside_434d7
	lea rax, [rip + voice_set_source_rate]
	jmp inside_434d7
	.size voice_set_frequency_ratio, . - voice_set_frequency_ratio
.endif

// Returns the voice's flags, channel count and sample rate.
.ifndef FROM_C_voice_get_details
	.section .text.voice_get_details,"ax",@progbits
	.globl voice_get_details
	.type voice_get_details,@function
voice_get_details:
	push rbp
	mov rbp, rsp
	movsd xmm0, qword ptr [rdi + 32]
	movss xmm1, dword ptr [rdi + 28]
	shufps xmm1, xmm0, 64
	movups xmmword ptr [rsi], xmm1
	pop rbp
	ret
	.size voice_get_details, . - voice_get_details
.endif

// Effect enable or disable stub that returns success.
.ifndef FROM_C_voice_toggle_effect
	.section .text.voice_toggle_effect,"ax",@progbits
	.globl voice_toggle_effect
	.type voice_toggle_effect,@function
voice_toggle_effect:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size voice_toggle_effect, . - voice_toggle_effect
.endif

// Reports the effect as not enabled.
.ifndef FROM_C_voice_get_effect_state
	.section .text.voice_get_effect_state,"ax",@progbits
	.globl voice_get_effect_state
	.type voice_get_effect_state,@function
voice_get_effect_state:
	push rbp
	mov rbp, rsp
	mov dword ptr [rdx], 0
	pop rbp
	ret
	.size voice_get_effect_state, . - voice_get_effect_state
.endif

// Stub that accepts effect parameters and returns success.
.ifndef FROM_C_voice_set_effect_parameters
	.section .text.voice_set_effect_parameters,"ax",@progbits
	.globl voice_set_effect_parameters
	.type voice_set_effect_parameters,@function
voice_set_effect_parameters:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size voice_set_effect_parameters, . - voice_set_effect_parameters
.endif

// Stub that returns success without filling parameters.
.ifndef FROM_C_voice_get_effect_parameters
	.section .text.voice_get_effect_parameters,"ax",@progbits
	.globl voice_get_effect_parameters
	.type voice_get_effect_parameters,@function
voice_get_effect_parameters:
	push rbp
	mov rbp, rsp
	mov rdi, rdx
	mov edx, ecx
	xor esi, esi
	call memset
	xor eax, eax
	pop rbp
	ret
	.size voice_get_effect_parameters, . - voice_get_effect_parameters
.endif

// Stores filter settings, applies them to the channel, reporting filters on a mix as unsupported.
.ifndef FROM_C_voice_set_filter_parameters
	.section .text.voice_set_filter_parameters,"ax",@progbits
	.globl voice_set_filter_parameters
	.type voice_set_filter_parameters,@function
voice_set_filter_parameters:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	test rsi, rsi
	je .Lf93ec
	xor ebx, ebx
	test byte ptr [rdi + 28], 8
	je .Lf93f1
	mov eax, dword ptr [rsi + 8]
	mov dword ptr [rdi + 96], eax
	mov rax, qword ptr [rsi]
	mov qword ptr [rdi + 88], rax
	mov edi, dword ptr [rdi + 204]
	test edi, edi
	je .Lf93fa
	mov ecx, dword ptr [rsi]
	lea rax, [rbp - 20]
	mov dword ptr [rax], ecx
	movsd xmm0, qword ptr [rsi + 4]
	movsd qword ptr [rax + 4], xmm0
	mov rsi, rax
	call set_mixer_channel_filter
	jmp .Lf93f1
.Lf93ec:
	mov ebx, 2291531777
.Lf93f1:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop rbp
	ret
.Lf93fa:
	cmp dword ptr [rsi], 0
	je .Lf940a
	cmp byte ptr [rip + radio_and_sound_byte_3e9914], 0
	jne .Lf93f1
	jmp .Lf9421
.Lf940a:
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, dword ptr [rsi + 4]
	jbe .Lf93f1
	test byte ptr [rip + radio_and_sound_byte_3e9914], 1
	jne .Lf93f1
.Lf9421:
	mov byte ptr [rip + radio_and_sound_byte_3e9914], 1
	lea rdi, [rip + aXaudio2TheModA]
	lea rsi, [rip + aAFilterOnAMix]
	xor ebx, ebx
	xor eax, eax
	call write_log_line_cc1cc
	jmp .Lf93f1
	.size voice_set_filter_parameters, . - voice_set_filter_parameters
.endif

// Returns the stored filter settings.
.ifndef FROM_C_voice_get_filter_parameters
	.section .text.voice_get_filter_parameters,"ax",@progbits
	.globl voice_get_filter_parameters
	.type voice_get_filter_parameters,@function
voice_get_filter_parameters:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rdi + 96]
	mov dword ptr [rsi + 8], eax
	mov rax, qword ptr [rdi + 88]
	mov qword ptr [rsi], rax
	pop rbp
	ret
	.size voice_get_filter_parameters, . - voice_get_filter_parameters
.endif

// Accepts a neutral output filter and reports any other as unsupported.
.ifndef FROM_C_voice_set_output_filter
	.section .text.voice_set_output_filter,"ax",@progbits
	.globl voice_set_output_filter
	.type voice_set_output_filter,@function
voice_set_output_filter:
	test rdx, rdx
	.byte 0x74,0x48
	cmp dword ptr [rdx], 0
	je .Lf9469
	cmp byte ptr [rip + radio_and_sound_byte_3e9915], 0
	.byte 0x74,0x19
	.byte 0xeb,0x38
.Lf9469:
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, dword ptr [rdx + 4]
	.byte 0x76,0x2a
	test byte ptr [rip + radio_and_sound_byte_3e9915], 1
	.byte 0x75,0x21
	.size voice_set_output_filter, . - voice_set_output_filter
.endif

// Logs once that the mod asks for a filter on an output.
.ifndef FROM_C_report_unsupported_output_filter
	.section .text.report_unsupported_output_filter,"ax",@progbits
	.globl report_unsupported_output_filter
	.type report_unsupported_output_filter,@function
report_unsupported_output_filter:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + radio_and_sound_byte_3e9915], 1
	lea rdi, [rip + aXaudio2TheModA]
	lea rsi, [rip + aAFilterOnAnOut]
	xor eax, eax
	call write_log_line_cc1cc
	pop rbp
	.globl inside_f94a1
inside_f94a1:
	xor eax, eax
	ret
	.size report_unsupported_output_filter, . - report_unsupported_output_filter
.endif

// Returns default output filter settings.
.ifndef FROM_C_voice_get_output_filter
	.section .text.voice_get_output_filter,"ax",@progbits
	.globl voice_get_output_filter
	.type voice_get_output_filter,@function
voice_get_output_filter:
	push rbp
	mov rbp, rsp
	mov dword ptr [rdx], 0
	movsd xmm0, qword ptr [rip + block_16b8d0]
	movsd qword ptr [rdx + 4], xmm0
	pop rbp
	ret
	.size voice_get_output_filter, . - voice_get_output_filter
.endif

// Returns the stored voice volume.
.ifndef FROM_C_voice_get_volume
	.section .text.voice_get_volume,"ax",@progbits
	.globl voice_get_volume
	.type voice_get_volume,@function
voice_get_volume:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rdi + 40]
	movss dword ptr [rsi], xmm0
	pop rbp
	ret
	.size voice_get_volume, . - voice_get_volume
.endif

// Checks the pointer and forwards to the channel volume setter.
.ifndef FROM_C_voice_set_channel_volumes
	.section .text.voice_set_channel_volumes,"ax",@progbits
	.globl voice_set_channel_volumes
	.type voice_set_channel_volumes,@function
voice_set_channel_volumes:
	mov eax, 2291531777
	test rdx, rdx
	.byte 0x74,0x60
	.size voice_set_channel_volumes, . - voice_set_channel_volumes
.endif

// Stores up to two channel volumes and updates the gains.
.ifndef FROM_C_store_voice_channel_volumes
	.section .text.store_voice_channel_volumes,"ax",@progbits
	.globl store_voice_channel_volumes
	.type store_voice_channel_volumes,@function
store_voice_channel_volumes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, esi
	cmp esi, 8
	ja .Lf952c
	mov r14, rdi
	cmp dword ptr [rdi + 32], r15d
	jne .Lf952c
	mov rbx, rdx
	lea rdi, [r14 + 56]
	mov edx, r15d
	shl rdx, 2
	mov rsi, rbx
	call memcpy_import
	movss xmm0, dword ptr [rbx]
	movss dword ptr [r14 + 48], xmm0
	xor eax, eax
	cmp r15d, 2
	setae al
	movss xmm0, dword ptr [rbx + 4*rax]
	movss dword ptr [r14 + 52], xmm0
	call apply_all_voice_volumes
	xor eax, eax
.Lf952c:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_f9536
inside_f9536:
	ret
	.size store_voice_channel_volumes, . - store_voice_channel_volumes
.endif

// Copies the channel volumes to the caller.
.ifndef FROM_C_voice_get_channel_volumes
	.section .text.voice_get_channel_volumes,"ax",@progbits
	.globl voice_get_channel_volumes
	.type voice_get_channel_volumes,@function
voice_get_channel_volumes:
	push rbp
	mov rbp, rsp
	mov rcx, rdx
	lea rax, [rdi + 56]
	cmp esi, 8
	mov edx, 8
	cmovb edx, esi
	shl edx, 2
	mov rdi, rcx
	mov rsi, rax
	pop rbp
	jmp memcpy_import
	.size voice_get_channel_volumes, . - voice_get_channel_volumes
.endif

// Stores the volume matrix for one send of a voice.
.ifndef FROM_C_voice_set_output_matrix
	.section .text.voice_set_output_matrix,"ax",@progbits
	.globl voice_set_output_matrix
	.type voice_set_output_matrix,@function
voice_set_output_matrix:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, dword ptr [rdi + 200]
	mov ebx, 2291531777
	test eax, eax
	jle .Lf960f
	mov r9, rax
	xor r9, 1
	or r9, rsi
	sete r9b
	shl rax, 3
	lea r10, [rax + 2*rax]
	xor eax, eax
	not r9b
.Lf9591:
	mov r11, qword ptr [rdi + rax + 104]
	cmp r11, rsi
	setne r14b
	test r9b, r14b
	je .Lf95ad
	add rax, 24
	cmp r10, rax
	jne .Lf9591
	jmp .Lf960f
.Lf95ad:
	test r8, r8
	je .Lf960f
	cmp dword ptr [rdi + 32], edx
	jne .Lf960f
	cmp dword ptr [r11 + 32], ecx
	jne .Lf960f
	xor ebx, ebx
	cmp ecx, 2
	mov ecx, 0
	cmovae ecx, edx
	lea rcx, [r8 + 4*rcx]
	xorps xmm0, xmm0
	cmp edx, 1
	jne .Lf95db
	xorps xmm1, xmm1
	jmp .Lf95e9
.Lf95db:
	movss xmm0, dword ptr [r8 + 4]
	movss xmm1, dword ptr [rcx]
	add rcx, 4
.Lf95e9:
	movss xmm2, dword ptr [rcx]
	movss xmm3, dword ptr [r8]
	movss dword ptr [rdi + rax + 112], xmm3
	movss dword ptr [rdi + rax + 116], xmm0
	movss dword ptr [rdi + rax + 120], xmm1
	movss dword ptr [rdi + rax + 124], xmm2
	call apply_all_voice_volumes
.Lf960f:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size voice_set_output_matrix, . - voice_set_output_matrix
.endif

// Copies the volume matrix of one send back to the caller.
.ifndef FROM_C_voice_get_output_matrix
	.section .text.voice_get_output_matrix,"ax",@progbits
	.globl voice_get_output_matrix
	.type voice_get_output_matrix,@function
voice_get_output_matrix:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, edx
	mov edx, dword ptr [rdi + 200]
	test edx, edx
	jle .Lf96f5
	mov rbx, r8
	mov r15, rdi
	mov rax, rdx
	xor rax, 1
	or rax, rsi
	sete al
	shl rdx, 3
	lea r8, [rdx + 2*rdx]
	lea rdx, [rdi + 104]
	xor r12d, r12d
	not al
.Lf9659:
	cmp qword ptr [rdx], rsi
	setne dil
	test al, dil
	je .Lf9677
	add r12, -24
	add rdx, 24
	mov rdi, r8
	add rdi, r12
	jne .Lf9659
	jmp .Lf96f5
.Lf9677:
	test rbx, rbx
	je .Lf96f5
	mov r13d, r14d
	mov edx, ecx
	imul rdx, r13
	shl rdx, 2
	mov rdi, rbx
	xor esi, esi
	mov dword ptr [rbp - 44], ecx
	call memset
	mov ecx, dword ptr [rbp - 44]
	test ecx, ecx
	je .Lf96f5
	cmp ecx, 2
	mov eax, 2
	cmovb eax, ecx
	sub r15, r12
	lea rcx, [r15 + 112]
	add r15, 120
	xor edx, edx
.Lf96b5:
	test rdx, rdx
	mov rsi, r15
	cmove rsi, rcx
	cmp r14d, 1
	jne .Lf96ce
	lea rsi, [rsi + 4*rdx]
	mov rdi, rdx
	jmp .Lf96e4
.Lf96ce:
	movss xmm0, dword ptr [rsi]
	mov rdi, rdx
	imul rdi, r13
	movss dword ptr [rbx + 4*rdi], xmm0
	add rsi, 4
	inc edi
.Lf96e4:
	movss xmm0, dword ptr [rsi]
	movss dword ptr [rbx + 4*rdi], xmm0
	inc rdx
	cmp rdx, rax
	jne .Lf96b5
.Lf96f5:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size voice_get_output_matrix, . - voice_get_output_matrix
.endif

// Marks a source voice as playing.
.ifndef FROM_C_source_voice_start
	.section .text.source_voice_start,"ax",@progbits
	.globl source_voice_start
	.type source_voice_start,@function
source_voice_start:
	push rbp
	mov rbp, rsp
	mov byte ptr [rdi + 208], 1
	call update_voice_play_states
	xor eax, eax
	pop rbp
	ret
	.size source_voice_start, . - source_voice_start
.endif

// Sets every mixer channel playing or paused from voice and engine flags.
.ifndef FROM_C_update_voice_play_states
	.section .text.update_voice_play_states,"ax",@progbits
	.globl update_voice_play_states
	.type update_voice_play_states,@function
update_voice_play_states:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	lea r14, [rip + radio_and_sound_data_3e9310]
.Lf9728:
	mov rax, qword ptr [rbx + r14]
	test rax, rax
	je .Lf975b
	mov edi, dword ptr [rax + 204]
	test edi, edi
	je .Lf975b
	cmp byte ptr [rax + 208], 0
	je .Lf9751
	mov rax, qword ptr [rax + 16]
	cmp byte ptr [rax + 12], 0
	setne al
	jmp .Lf9753
.Lf9751:
	xor eax, eax
.Lf9753:
	movzx esi, al
	call set_mixer_channel_playing
.Lf975b:
	add rbx, 8
	cmp rbx, 1536
	jne .Lf9728
	pop rbx
	pop r14
	pop rbp
	ret
	.size update_voice_play_states, . - update_voice_play_states
.endif

// Marks a source voice as stopped.
.ifndef FROM_C_source_voice_stop
	.section .text.source_voice_stop,"ax",@progbits
	.globl source_voice_stop
	.type source_voice_stop,@function
source_voice_stop:
	push rbp
	mov rbp, rsp
	mov byte ptr [rdi + 208], 0
	call update_voice_play_states
	xor eax, eax
	pop rbp
	ret
	.size source_voice_stop, . - source_voice_stop
.endif

// Checks the buffer pointer and forwards to buffer submission.
.ifndef FROM_C_source_voice_submit_buffer
	.section .text.source_voice_submit_buffer,"ax",@progbits
	.globl source_voice_submit_buffer
	.type source_voice_submit_buffer,@function
source_voice_submit_buffer:
	mov ecx, 2291531777
	test rsi, rsi
	je inside_f98a6
	.size source_voice_submit_buffer, . - source_voice_submit_buffer
.endif

// Validates a sound buffer's ranges and queues it on the mixer channel.
.ifndef FROM_C_queue_source_buffer
	.section .text.queue_source_buffer,"ax",@progbits
	.globl queue_source_buffer
	.type queue_source_buffer,@function
queue_source_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r14, rsi
	cmp qword ptr [rsi + 8], 0
	je .Lf989c
	mov rbx, rdi
	mov eax, dword ptr [r14 + 4]
	mov esi, dword ptr [r14 + 16]
	xor edx, edx
	div dword ptr [rdi + 212]
	mov r15d, eax
	sub eax, esi
	jbe .Lf989c
	cmp dword ptr [r14 + 20], eax
	ja .Lf989c
	mov rdi, rbx
	call drain_buffers_without_callbacks
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 40], xmm0
	movups xmmword ptr [rbp - 56], xmm0
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbp - 72], rax
	mov ecx, dword ptr [r14 + 16]
	mov dword ptr [rbp - 64], ecx
	mov eax, dword ptr [r14 + 20]
	sub r15d, ecx
	test eax, eax
	cmovne r15d, eax
	mov dword ptr [rbp - 60], r15d
	mov al, byte ptr [r14]
	shr al, 6
	and al, 1
	mov byte ptr [rbp - 32], al
	mov edx, dword ptr [rbx + 1248]
	mov qword ptr [rbp - 40], rdx
	mov edi, dword ptr [r14 + 32]
	test edi, edi
	je .Lf985b
	mov r8d, dword ptr [r14 + 24]
	xor esi, esi
	sub r8d, ecx
	cmovb r8d, esi
	cmp edi, 255
	mov ecx, 4294967295
	cmovb ecx, edi
	mov dword ptr [rbp - 48], ecx
	mov dword ptr [rbp - 56], r8d
	mov ecx, 2291531777
	sub r15d, r8d
	jbe .Lf989c
	mov ecx, dword ptr [r14 + 28]
	cmp ecx, r15d
	cmovb esi, ecx
	mov dword ptr [rbp - 52], esi
.Lf985b:
	mov rcx, qword ptr [r14 + 36]
	and edx, 63
	shl edx, 4
	mov qword ptr [rbx + rdx + 224], rcx
	mov byte ptr [rbx + rdx + 232], al
	mov byte ptr [rbx + rdx + 233], 0
	mov edi, dword ptr [rbx + 204]
	lea rsi, [rbp - 72]
	call queue_mixer_buffer
	mov ecx, 2291531777
	test al, al
	je .Lf989c
	inc dword ptr [rbx + 1248]
	xor ecx, ecx
.Lf989c:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_f98a6
inside_f98a6:
	mov eax, ecx
	ret
	.size queue_source_buffer, . - queue_source_buffer
.endif

// Removes finished buffers only when the voice has no callback object.
.ifndef FROM_C_drain_buffers_without_callbacks
	.section .text.drain_buffers_without_callbacks,"ax",@progbits
	.globl drain_buffers_without_callbacks
	.type drain_buffers_without_callbacks,@function
drain_buffers_without_callbacks:
	cmp qword ptr [rdi + 216], 0
	.byte 0x74,0x01
	ret
	.size drain_buffers_without_callbacks, . - drain_buffers_without_callbacks
.endif

// Pops finished buffers from the channel until none are left.
.ifndef FROM_C_discard_finished_buffers
	.section .text.discard_finished_buffers,"ax",@progbits
	.globl discard_finished_buffers
	.type discard_finished_buffers,@function
discard_finished_buffers:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	lea r14, [rbp - 24]
.Lf98c6:
	mov edi, dword ptr [rbx + 204]
	mov rsi, r14
	call pop_finished_mixer_buffer
	test al, al
	je .Lf98e2
	cmp qword ptr [rbx + 216], 0
	je .Lf98c6
.Lf98e2:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size discard_finished_buffers, . - discard_finished_buffers
.endif

// Flushes the queued buffers of the voice's channel.
.ifndef FROM_C_source_voice_flush_buffers
	.section .text.source_voice_flush_buffers,"ax",@progbits
	.globl source_voice_flush_buffers
	.type source_voice_flush_buffers,@function
source_voice_flush_buffers:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, dword ptr [rdi + 204]
	call flush_mixer_channel
	mov rdi, rbx
	call drain_buffers_without_callbacks
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size source_voice_flush_buffers, . - source_voice_flush_buffers
.endif

// Stub that returns success.
.ifndef FROM_C_source_voice_discontinuity
	.section .text.source_voice_discontinuity,"ax",@progbits
	.globl source_voice_discontinuity
	.type source_voice_discontinuity,@function
source_voice_discontinuity:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size source_voice_discontinuity, . - source_voice_discontinuity
.endif

// Ends the loop of the current buffer on the voice's channel.
.ifndef FROM_C_source_voice_exit_loop
	.section .text.source_voice_exit_loop,"ax",@progbits
	.globl source_voice_exit_loop
	.type source_voice_exit_loop,@function
source_voice_exit_loop:
	push rbp
	mov rbp, rsp
	mov edi, dword ptr [rdi + 204]
	call exit_mixer_channel_loop
	xor eax, eax
	pop rbp
	ret
	.size source_voice_exit_loop, . - source_voice_exit_loop
.endif

// Reports current buffer context, queued count and samples played.
.ifndef FROM_C_source_voice_get_state
	.section .text.source_voice_get_state,"ax",@progbits
	.globl source_voice_get_state
	.type source_voice_get_state,@function
source_voice_get_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r14d, edx
	mov rbx, rsi
	mov r15, rdi
	xorps xmm0, xmm0
	lea r12, [rbp - 64]
	movaps xmmword ptr [r12], xmm0
	mov qword ptr [r12 + 16], 0
	call drain_buffers_without_callbacks
	mov edi, dword ptr [r15 + 204]
	mov rsi, r12
	call get_mixer_channel_state
	mov eax, dword ptr [r12]
	test eax, eax
	je .Lf9987
	mov ecx, dword ptr [rbp - 48]
	and ecx, 63
	shl ecx, 4
	mov rcx, qword ptr [r15 + rcx + 224]
	jmp .Lf9989
.Lf9987:
	xor ecx, ecx
.Lf9989:
	bt r14d, 8
	jb .Lf9996
	mov rdx, qword ptr [rbp - 56]
	jmp .Lf9998
.Lf9996:
	xor edx, edx
.Lf9998:
	mov qword ptr [rbx], rcx
	mov dword ptr [rbx + 8], eax
	mov qword ptr [rbx + 12], rdx
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size source_voice_get_state, . - source_voice_get_state
.endif

// Returns the stored frequency ratio.
.ifndef FROM_C_voice_get_frequency_ratio
	.section .text.voice_get_frequency_ratio,"ax",@progbits
	.globl voice_get_frequency_ratio
	.type voice_get_frequency_ratio,@function
voice_get_frequency_ratio:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rdi + 44]
	movss dword ptr [rsi], xmm0
	pop rbp
	ret
	.size voice_get_frequency_ratio, . - voice_get_frequency_ratio
.endif

// Sets the channel pitch from a new source sample rate.
.ifndef FROM_C_voice_set_source_rate
	.section .text.voice_set_source_rate,"ax",@progbits
	.globl voice_set_source_rate
	.type voice_set_source_rate,@function
voice_set_source_rate:
	push rbp
	mov rbp, rsp
	mov eax, esi
	cvtsi2ss xmm0, rax
	mov ecx, dword ptr [rdi + 36]
	mov eax, dword ptr [rdi + 204]
	mulss xmm0, dword ptr [rdi + 44]
	cvtsi2ss xmm1, rcx
	divss xmm0, xmm1
	mov edi, eax
	call set_mixer_channel_pitch
	xor eax, eax
	pop rbp
	ret
	.size voice_set_source_rate, . - voice_set_source_rate
.endif

// Tells whether any voice has a callback waiting to be delivered.
.ifndef FROM_C_has_pending_voice_events
	.section .text.has_pending_voice_events,"ax",@progbits
	.globl has_pending_voice_events
	.type has_pending_voice_events,@function
has_pending_voice_events:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	lea r14, [rip + radio_and_sound_data_3e9310]
.Lf99fb:
	mov rdi, qword ptr [rbx + r14]
	test rdi, rdi
	je .Lf9a0d
	call check_voice_callback_pending
	test al, al
	jne .Lf9a1e
.Lf9a0d:
	add rbx, 8
	cmp rbx, 1536
	jne .Lf99fb
	xor eax, eax
	jmp .Lf9a20
.Lf9a1e:
	mov al, 1
.Lf9a20:
	pop rbx
	pop r14
	pop rbp
	ret
	.size has_pending_voice_events, . - has_pending_voice_events
.endif

// Delivers buffer start, end and stream end callbacks of all voices to the mod.
.ifndef FROM_C_run_voice_callbacks
	.section .text.run_voice_callbacks,"ax",@progbits
	.globl run_voice_callbacks
	.type run_voice_callbacks,@function
run_voice_callbacks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	xor r13d, r13d
	lea r14, [rip + radio_and_sound_data_3e9310]
.Lf9a40:
	mov rdi, qword ptr [r14 + 8*r13]
	test rdi, rdi
	mov qword ptr [rbp - 56], r13
	je .Lf9ba8
.Lf9a51:
	call check_voice_callback_pending
	test al, al
	je .Lf9ba8
	mov rbx, qword ptr [r14 + 8*r13]
	mov rax, qword ptr [rbx + 216]
	mov qword ptr [rbp - 48], rax
	mov r15d, dword ptr [rbx + 24]
	mov edi, dword ptr [rbx + 204]
	lea rsi, [rbp - 64]
	call pop_finished_mixer_buffer
	test al, al
	je .Lf9b5b
	mov eax, dword ptr [rbp - 64]
	and eax, 63
	shl eax, 4
	mov r12, qword ptr [rbx + rax + 224]
	mov r13b, byte ptr [rbx + rax + 232]
	test byte ptr [rbx + rax + 233], 1
	jne .Lf9abc
	mov rdi, qword ptr [rbp - 48]
	mov esi, 3
	mov rdx, r12
	call call_voice_callback
.Lf9abc:
	xor eax, eax
.Lf9abe:
	mov rcx, qword ptr [rax + r14]
	cmp rcx, rbx
	je .Lf9ad6
	lea rdx, [rax + 8]
	cmp rax, 1528
	mov rax, rdx
	jne .Lf9abe
.Lf9ad6:
	cmp rcx, rbx
	jne .Lf9af2
	cmp dword ptr [rbx + 24], r15d
	jne .Lf9af2
	mov rdi, qword ptr [rbp - 48]
	mov esi, 4
	mov rdx, r12
	call call_voice_callback
.Lf9af2:
	test r13b, 1
	mov r13, qword ptr [rbp - 56]
	je .Lf9b9b
	xor eax, eax
.Lf9b02:
	mov rcx, qword ptr [rax + r14]
	cmp rcx, rbx
	je .Lf9b1a
	lea rdx, [rax + 8]
	cmp rax, 1528
	mov rax, rdx
	jne .Lf9b02
.Lf9b1a:
	cmp rcx, rbx
	jne .Lf9b9b
	cmp dword ptr [rbx + 24], r15d
	jne .Lf9b9b
	mov r15, qword ptr [rbp - 48]
	mov rax, qword ptr [r15]
	mov r12, qword ptr [rax + 16]
	mov rdi, r12
	call find_current_caller_mod
	lea rbx, [rbp - 88]
	mov rdi, rbx
	mov esi, eax
	mov edx, 8
	call enter_mod_context
	mov rcx, r15
	call r12
	mov rdi, rbx
	call leave_mod_context
	jmp .Lf9b9b
.Lf9b5b:
	mov edi, dword ptr [rbx + 204]
	lea rsi, [rbp - 88]
	call get_mixer_channel_state
	test al, al
	je .Lf9b9b
	cmp dword ptr [rbp - 88], 0
	je .Lf9b9b
	mov eax, dword ptr [rbp - 72]
	and eax, 63
	shl eax, 4
	mov byte ptr [rbx + rax + 233], 1
	mov rdx, qword ptr [rbx + rax + 224]
	mov rdi, qword ptr [rbp - 48]
	mov esi, 3
	call call_voice_callback
.Lf9b9b:
	mov rdi, qword ptr [r14 + 8*r13]
	test rdi, rdi
	jne .Lf9a51
.Lf9ba8:
	inc r13
	cmp r13, 192
	jne .Lf9a40
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size run_voice_callbacks, . - run_voice_callbacks
.endif

// Checks for pending events only when the voice has a callback object.
.ifndef FROM_C_check_voice_callback_pending
	.section .text.check_voice_callback_pending,"ax",@progbits
	.globl check_voice_callback_pending
	.type check_voice_callback_pending,@function
check_voice_callback_pending:
	cmp qword ptr [rdi + 216], 0
	.byte 0x74,0x69
	.size check_voice_callback_pending, . - check_voice_callback_pending
.endif

// Tells whether a voice has a finished or newly started buffer to report.
.ifndef FROM_C_voice_has_pending_event
	.section .text.voice_has_pending_event,"ax",@progbits
	.globl voice_has_pending_event
	.type voice_has_pending_event,@function
voice_has_pending_event:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov edi, dword ptr [rdi + 204]
	test edi, edi
	je .Lf9c3d
	call has_finished_mixer_buffers
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .Lf9c3f
	cmp byte ptr [rbx + 208], 0
	je .Lf9c3d
	mov rax, qword ptr [rbx + 16]
	cmp byte ptr [rax + 12], 0
	je .Lf9c3d
	mov edi, dword ptr [rbx + 204]
	lea rsi, [rbp - 32]
	call get_mixer_channel_state
	mov ecx, eax
	xor eax, eax
	test cl, cl
	je .Lf9c3f
	cmp dword ptr [rbp - 32], 0
	je .Lf9c3f
	mov eax, dword ptr [rbp - 16]
	and eax, 63
	shl eax, 4
	cmp byte ptr [rbx + rax + 233], 0
	sete al
	jmp .Lf9c3f
	.globl inside_f9c3a
inside_f9c3a:
	xor eax, eax
	ret
.Lf9c3d:
	xor eax, eax
.Lf9c3f:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size voice_has_pending_event, . - voice_has_pending_event
.endif

// Calls one method of the mod's voice callback object inside the mod's context.
.ifndef FROM_C_call_voice_callback
	.section .text.call_voice_callback,"ax",@progbits
	.globl call_voice_callback
	.type call_voice_callback,@function
call_voice_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rbx, rdx
	mov r14, rdi
	mov rax, qword ptr [rdi]
	mov ecx, esi
	mov r15, qword ptr [rax + 8*rcx]
	mov rdi, r15
	call find_current_caller_mod
	lea r12, [rbp - 36]
	mov rdi, r12
	mov esi, eax
	mov edx, 8
	call enter_mod_context
	mov rcx, r14
	mov rdx, rbx
	call r15
	mov rdi, r12
	call leave_mod_context
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size call_voice_callback, . - call_voice_callback
.endif

// Creates a submix voice with one to eight channels, reporting effects as unsupported.
.ifndef FROM_C_xaudio2_create_submix_voice
	.section .text.xaudio2_create_submix_voice,"ax",@progbits
	.globl xaudio2_create_submix_voice
	.type xaudio2_create_submix_voice,@function
xaudio2_create_submix_voice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rsi, rsi
	je .Lf9d2b
	mov r12d, edx
	lea eax, [r12 - 9]
	cmp eax, -8
	jb .Lf9d2b
	mov ebx, r8d
	mov r15d, ecx
	mov r14, rsi
	mov r13, rdi
	mov rax, qword ptr [rbp + 24]
	mov r10, qword ptr [rbp + 16]
	test rax, rax
	je .Lf9d04
	cmp dword ptr [rax], 0
	je .Lf9d04
	test byte ptr [rip + radio_and_sound_byte_3e9916], 1
	jne .Lf9d04
	mov byte ptr [rip + radio_and_sound_byte_3e9916], 1
	lea rdi, [rip + aXaudio2TheModA]
	lea rsi, [rip + aEffects]
	xor eax, eax
	call write_log_line_cc1cc
	mov r10, qword ptr [rbp + 16]
.Lf9d04:
	lea rdx, [rip + radio_and_sound_data_1fa060]
	mov rdi, r13
	mov esi, 1
	mov ecx, r12d
	mov r8d, r15d
	mov r9d, ebx
	push r14
	push r10
	call allocate_xaudio2_voice
	add rsp, 24
	jmp .Lf9d34
.Lf9d2b:
	mov eax, 2291531777
	add rsp, 8
.Lf9d34:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size xaudio2_create_submix_voice, . - xaudio2_create_submix_voice
.endif

// Creates the stereo mastering voice at the given or 48000 sample rate.
.ifndef FROM_C_xaudio2_create_mastering_voice
	.section .text.xaudio2_create_mastering_voice,"ax",@progbits
	.globl xaudio2_create_mastering_voice
	.type xaudio2_create_mastering_voice,@function
xaudio2_create_mastering_voice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rsi, rsi
	je .Lf9dd7
	mov ebx, r8d
	mov r12d, ecx
	mov r14, rsi
	mov r15, rdi
	mov r13d, 2147943568
	call is_sound_note_enabled
	test al, al
	je .Lf9ddd
	mov rax, qword ptr [rbp + 16]
	test rax, rax
	je .Lf9da4
	cmp dword ptr [rax], 0
	je .Lf9da4
	test byte ptr [rip + radio_and_sound_byte_3e9916], 1
	jne .Lf9da4
	mov byte ptr [rip + radio_and_sound_byte_3e9916], 1
	lea rdi, [rip + aXaudio2TheModA]
	lea rsi, [rip + aEffects]
	xor eax, eax
	call write_log_line_cc1cc
.Lf9da4:
	test r12d, r12d
	mov r8d, 48000
	cmovne r8d, r12d
	lea rdx, [rip + radio_and_sound_data_1fa100]
	mov rdi, r15
	mov esi, 2
	mov ecx, 2
	mov r9d, ebx
	push r14
	push 0
	call allocate_xaudio2_voice
	add rsp, 24
	jmp .Lf9de4
.Lf9dd7:
	mov r13d, 2291531777
.Lf9ddd:
	mov eax, r13d
	add rsp, 8
.Lf9de4:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + mastering_voice_get_channel_mask]
	jmp inside_434d7
	.size xaudio2_create_mastering_voice, . - xaudio2_create_mastering_voice
.endif

// Returns the stereo channel mask.
.ifndef FROM_C_mastering_voice_get_channel_mask
	.section .text.mastering_voice_get_channel_mask,"ax",@progbits
	.globl mastering_voice_get_channel_mask
	.type mastering_voice_get_channel_mask,@function
mastering_voice_get_channel_mask:
	push rbp
	mov rbp, rsp
	mov dword ptr [rsi], 3
	xor eax, eax
	pop rbp
	ret
	.size mastering_voice_get_channel_mask, . - mastering_voice_get_channel_mask
.endif

// Sets the engine running flag.
.ifndef FROM_C_xaudio2_start_engine
	.section .text.xaudio2_start_engine,"ax",@progbits
	.globl xaudio2_start_engine
	.type xaudio2_start_engine,@function
xaudio2_start_engine:
	push rbp
	mov rbp, rsp
	mov byte ptr [rdi + 12], 1
	call update_voice_play_states
	xor eax, eax
	pop rbp
	ret
	.size xaudio2_start_engine, . - xaudio2_start_engine
.endif

// Clears the engine running flag and pauses the voices.
.ifndef FROM_C_xaudio2_stop_engine
	.section .text.xaudio2_stop_engine,"ax",@progbits
	.globl xaudio2_stop_engine
	.type xaudio2_stop_engine,@function
xaudio2_stop_engine:
	push rbp
	mov rbp, rsp
	mov byte ptr [rdi + 12], 0
	pop rbp
	jmp update_voice_play_states
	.size xaudio2_stop_engine, . - xaudio2_stop_engine
.endif

// Stub that returns success.
.ifndef FROM_C_xaudio2_commit_changes
	.section .text.xaudio2_commit_changes,"ax",@progbits
	.globl xaudio2_commit_changes
	.type xaudio2_commit_changes,@function
xaudio2_commit_changes:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size xaudio2_commit_changes, . - xaudio2_commit_changes
.endif

// Fills the performance data structure with zeros.
.ifndef FROM_C_xaudio2_get_performance_data
	.section .text.xaudio2_get_performance_data,"ax",@progbits
	.globl xaudio2_get_performance_data
	.type xaudio2_get_performance_data,@function
xaudio2_get_performance_data:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 32], xmm0
	movups xmmword ptr [rsi + 16], xmm0
	movups xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 48], 0
	pop rbp
	ret
	.size xaudio2_get_performance_data, . - xaudio2_get_performance_data
.endif

// Engine method stub that does nothing.
.ifndef FROM_C_xaudio2_set_debug_configuration
	.section .text.xaudio2_set_debug_configuration,"ax",@progbits
	.globl xaudio2_set_debug_configuration
	.type xaudio2_set_debug_configuration,@function
xaudio2_set_debug_configuration:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size xaudio2_set_debug_configuration, . - xaudio2_set_debug_configuration
.endif

// Checks the output pointer and forwards to engine creation.
.ifndef FROM_C_create_xaudio2_engine_checked
	.section .text.create_xaudio2_engine_checked,"ax",@progbits
	.globl create_xaudio2_engine_checked
	.type create_xaudio2_engine_checked,@function
create_xaudio2_engine_checked:
	test rdi, rdi
	.byte 0x74,0x31
	.size create_xaudio2_engine_checked, . - create_xaudio2_engine_checked
.endif

// Allocates a second-path engine object with reference count one.
.ifndef FROM_C_allocate_xaudio2_engine
	.section .text.allocate_xaudio2_engine,"ax",@progbits
	.globl allocate_xaudio2_engine
	.type allocate_xaudio2_engine,@function
allocate_xaudio2_engine:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, 16
	call malloc
	test rax, rax
	je .Lf9e90
	lea rcx, [rip + radio_and_sound_data_1f9ef0]
	mov qword ptr [rax], rcx
	mov dword ptr [rax + 8], 1
	mov byte ptr [rax + 12], 1
	xor ecx, ecx
	jmp .Lf9e95
	.globl inside_f9e89
inside_f9e89:
	mov ecx, 2147500035
	jmp .Lf9e9e
.Lf9e90:
	mov ecx, 2147942414
.Lf9e95:
	mov qword ptr [rbx], rax
	add rsp, 8
	pop rbx
	pop rbp
.Lf9e9e:
	mov eax, ecx
	ret
	.size allocate_xaudio2_engine, . - allocate_xaudio2_engine
.endif

// Stores the game functions used for radio stations.
.ifndef FROM_C_set_radio_functions
	.section .text.set_radio_functions,"ax",@progbits
	.globl set_radio_functions
	.type set_radio_functions,@function
set_radio_functions:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 32]
	mov qword ptr [rip + radio_and_sound_long_3ef210], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmmword ptr [rip + radio_and_sound_block_3ef200], xmm1
	movups xmmword ptr [rip + radio_and_sound_block_3ef1f0], xmm0
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_radio_functions, . - set_radio_functions
.endif

// Adds a new radio station based on an existing one, with error texts.
.ifndef FROM_C_add_radio_station
	.section .text.add_radio_station,"ax",@progbits
	.globl add_radio_station
	.type add_radio_station,@function
add_radio_station:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, esi
	mov rsi, qword ptr [rip + radio_and_sound_block_3ef1f0]
	lea r12, [rip + aTheRadioIsnTMa]
	test rsi, rsi
	je .Lfff8c
	mov r14d, edi
	mov dword ptr [rbp - 52], eax
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
	test rbx, rbx
	je .Lfff8c
	lea rsi, [rbx + 2112]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	cmp dword ptr [rbp - 48], 0
	jle .Lfff8c
	lea rax, [rip + radio_and_sound_data_3ef220]
	xor ecx, ecx
	lea r12, [rip + aThereIsAStatio]
	mov r15, rax
	jmp .Lffda5
	nop
.Lffd90:
	add rcx, 48
	cmp rcx, 2304
	je .Lfff8c
.Lffda1:
	lea r15, [rax + rcx]
.Lffda5:
	test r14d, r14d
	je .Lffd90
	cmp dword ptr [rcx + rax], r14d
	je .Lffdd6
	add rcx, 48
	cmp rcx, 2304
	jne .Lffda1
	mov rdi, rbx
	mov esi, r14d
	call find_station_by_hash
	test rax, rax
	jne .Lfff8c
	xor r15d, r15d
	jmp .Lffde1
.Lffdd6:
	cmp byte ptr [r15 + 40], 0
	jne .Lfff8c
.Lffde1:
	mov rdi, rbx
	mov esi, 1389740740
	call find_station_by_hash
	mov qword ptr [rbp - 64], rax
	lea rsi, [rbx + 8]
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r13, qword ptr [rbp - 48]
	lea rsi, [rbx + 16]
	lea rdi, [rbp - 48]
	mov edx, 2
	call memcpy_import
	lea r12, [rip + aSymphonyFmSSta]
	test r13, r13
	je .Lfff8c
	movzx eax, word ptr [rbp - 48]
	test ax, ax
	je .Lfff8c
	movzx eax, ax
	shl eax, 3
	lea rcx, [rax + 2*rax]
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lffe50:
	cmp dword ptr [r13 + rax], 1389740740
	je .Lffe69
	add rax, 24
	cmp rcx, rax
	jne .Lffe50
	jmp .Lfff8c
.Lffe69:
	cmp qword ptr [rbp - 64], 0
	je .Lfff8c
	lea rdx, [rip + radio_and_sound_data_3ef280]
	mov esi, 2304
	mov ecx, dword ptr [rbp - 52]
	jmp .Lffea8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lffe90:
	cmp dword ptr [rdx + 48], 0
	cmovne r15, rdi
	add rdx, 192
	add rsi, -192
	je .Lffef0
.Lffea8:
	mov rdi, r15
	test r15, r15
	jne .Lffeb4
	lea rdi, [rdx - 96]
.Lffeb4:
	cmp dword ptr [rdx - 96], 0
	cmovne rdi, r15
	mov r8, rdi
	test rdi, rdi
	jne .Lffec8
	lea r8, [rdx - 48]
.Lffec8:
	cmp dword ptr [rdx - 48], 0
	cmovne r8, rdi
	mov rdi, r8
	test r8, r8
	jne .Lffedb
	mov rdi, rdx
.Lffedb:
	cmp dword ptr [rdx], 0
	cmovne rdi, r8
	mov r15, rdi
	test rdi, rdi
	jne .Lffe90
	lea r15, [rdx + 48]
	jmp .Lffe90
.Lffef0:
	test r15, r15
	je .Lfff85
	mov dword ptr [r15], r14d
	mov dword ptr [r15 + 4], ecx
	mov rax, qword ptr [r13 + rax + 8]
	mov qword ptr [r15 + 16], rax
	mov rsi, qword ptr [rbp - 64]
	add rsi, 872
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	add rsi, 12
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	lea rcx, [rip + radio_and_sound_data_3ef220]
	mov rdx, r15
	sub rdx, rcx
	shr rdx, 4
	imul ecx, edx, 2863311531
	add eax, ecx
	inc eax
	mov dword ptr [r15 + 8], eax
	mov rdi, rbx
	mov rsi, r15
	call append_station_to_game
	mov r12, rax
	test rax, rax
	je .Lfff7b
	cmp qword ptr [r15 + 24], 0
	jne .Lfff7b
	mov dword ptr [r15], 0
.Lfff7b:
	test r12, r12
	sete byte ptr [r15 + 40]
	jmp .Lfff8c
.Lfff85:
	lea r12, [rip + aNoRoomForAnoth_0]
.Lfff8c:
	mov rax, r12
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size add_radio_station, . - add_radio_station
.endif

// Searches the game's station list for a name hash.
.ifndef FROM_C_find_station_by_hash
	.section .text.find_station_by_hash,"ax",@progbits
	.globl find_station_by_hash
	.type find_station_by_hash,@function
find_station_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, esi
	mov r14, rdi
	lea rsi, [rdi + 2112]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	xor r12d, r12d
	mov dword ptr [rbp - 52], ebx
	test ebx, ebx
	je .L100069
	mov eax, dword ptr [rbp - 48]
	test eax, eax
	jle .L100069
	cmp eax, 256
	mov r13d, 256
	cmovl r13d, eax
	add r14, 64
	lea r15, [rbp - 48]
	xor ebx, ebx
	nop dword ptr [rax]
.L100000:
	mov edx, 8
	mov rdi, r15
	mov rsi, r14
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	mov eax, 0
	test r12, r12
	je .L100055
	lea rsi, [r12 + 872]
	mov edx, 8
	mov rdi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	mov eax, 0
	test rsi, rsi
	je .L100055
	add rsi, 8
	mov edx, 4
	mov rdi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
.L100055:
	cmp eax, dword ptr [rbp - 52]
	je .L100069
	inc rbx
	add r14, 8
	cmp rbx, r13
	jb .L100000
	xor r12d, r12d
.L100069:
	mov rax, r12
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size find_station_by_hash, . - find_station_by_hash
.endif

// Puts a made station into the game's station list and radio wheel.
.ifndef FROM_C_append_station_to_game
	.section .text.append_station_to_game,"ax",@progbits
	.globl append_station_to_game
	.type append_station_to_game,@function
append_station_to_game:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r14, rsi
	mov rbx, rdi
	cmp qword ptr [rsi + 24], 0
	je .L1000b1
	mov esi, dword ptr [r14]
	mov rdi, rbx
	call find_station_by_hash
	cmp rax, qword ptr [r14 + 24]
	je .L10019e
.L1000b1:
	lea rsi, [rbx + 2112]
	lea rdi, [rbp - 36]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 36]
	cmp eax, 256
	mov ecx, 256
	cmovl ecx, eax
	xor r15d, r15d
	test ecx, ecx
	cmovg r15d, ecx
	cmp eax, 255
	jle .L1000f2
	lea rax, [rip + aNoRoomForAnoth_0]
	jmp .L1001d3
.L1000f2:
	mov rdi, qword ptr [r14 + 32]
	test rdi, rdi
	jne .L100116
	mov edi, 128
	call qword ptr [rip + radio_and_sound_data_3ef1f8]
	mov rdi, rax
	mov qword ptr [r14 + 32], rax
	test rax, rax
	je .L1001cc
.L100116:
	mov edx, 128
	xor esi, esi
	call memset
	mov rax, qword ptr [r14 + 32]
	mov byte ptr [rax], 16
	mov dword ptr [rax + 1], 2863308818
	mov ecx, dword ptr [r14]
	mov dword ptr [rax + 8], ecx
	mov ecx, dword ptr [r14 + 8]
	mov dword ptr [rax + 12], ecx
	pcmpeqd xmm0, xmm0
	movdqu xmmword ptr [rax + 20], xmm0
	movdqu xmmword ptr [rax + 36], xmm0
	mov edi, 1648
	call qword ptr [rip + radio_and_sound_data_3ef1f8]
	test rax, rax
	je .L1001cc
	mov rsi, qword ptr [r14 + 32]
	mov rdi, rax
	mov r12, rax
	call qword ptr [rip + radio_and_sound_block_3ef200]
	mov qword ptr [r12], r12
	mov eax, 2147450879
	and eax, dword ptr [r14]
	mov dword ptr [r12 + 1568], eax
	mov byte ptr [r12 + 1625], 1
	mov eax, r15d
	mov qword ptr [rbx + 8*rax + 64], r12
	inc r15d
	mov dword ptr [rbx + 2112], r15d
	mov qword ptr [r14 + 24], r12
.L10019e:
	mov rdi, rbx
	mov rsi, r14
	call insert_label_into_game_table
	test al, al
	je .L1001c3
	mov rax, qword ptr [r14 + 32]
	mov dword ptr [rax + 1], 2863308802
	mov byte ptr [rbx + 2424], 1
	xor eax, eax
	jmp .L1001d3
.L1001c3:
	lea rax, [rip + aNoRoomForAnoth_1]
	jmp .L1001d3
.L1001cc:
	lea rax, [rip + aTheGameGaveNoM]
.L1001d3:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size append_station_to_game, . - append_station_to_game
.endif

// Removes a text label a mod set and restores the game's text.
.ifndef FROM_C_clear_text_label
	.section .text.clear_text_label,"ax",@progbits
	.globl clear_text_label
	.type clear_text_label,@function
clear_text_label:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r14d, edi
	mov rsi, qword ptr [rip + radio_and_sound_block_3ef1f0]
	test rsi, rsi
	je .L100238
	lea rdi, [rbp - 104]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 104]
	test r15, r15
	je .L100238
	lea rsi, [r15 + 2112]
	lea rdi, [rbp - 104]
	mov edx, 4
	call memcpy_import
	xor ebx, ebx
	cmp dword ptr [rbp - 104], 0
	cmovg rbx, r15
	jmp .L10023a
.L100238:
	xor ebx, ebx
.L10023a:
	xor eax, eax
	lea r12, [rip + radio_and_sound_data_3ef220]
	jmp .L100262
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100250:
	add rax, 192
	cmp rax, 2304
	je .L100386
.L100262:
	test r14d, r14d
	je .L100250
	cmp dword ptr [rax + r12], r14d
	je .L1002a8
	test r14d, r14d
	je .L100250
	cmp dword ptr [rax + r12 + 48], r14d
	je .L1002b5
	test r14d, r14d
	je .L100250
	cmp dword ptr [rax + r12 + 96], r14d
	je .L1002c6
	test r14d, r14d
	je .L100250
	cmp dword ptr [rax + r12 + 144], r14d
	jne .L100250
	add r12, rax
	add r12, 144
	test rbx, rbx
	jne .L1002d6
	jmp .L100386
.L1002a8:
	add r12, rax
	test rbx, rbx
	jne .L1002d6
	jmp .L100386
.L1002b5:
	add r12, rax
	add r12, 48
	test rbx, rbx
	jne .L1002d6
	jmp .L100386
.L1002c6:
	add r12, rax
	add r12, 96
	test rbx, rbx
	je .L100386
.L1002d6:
	cmp byte ptr [r12 + 40], 0
	je .L100386
	mov byte ptr [r12 + 40], 0
	mov rax, qword ptr [r12 + 32]
	mov dword ptr [rax + 1], 2863308818
	mov byte ptr [rbx + 2424], 1
	mov r13, qword ptr [rip + radio_and_sound_data_3efb28]
	cmp r13, qword ptr [r12 + 24]
	je .L10039b
.L10030d:
	mov rdi, rbx
	xor esi, esi
	call qword ptr [rip + radio_and_sound_data_3ef208]
	mov r14b, 1
	test rax, rax
	je .L100389
	mov r15, rax
	lea rsi, [rax + 448]
	lea rdi, [rbp - 104]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 104]
	cmp rax, qword ptr [r12 + 24]
	jne .L100389
	mov rdi, rbx
	mov esi, 1389740740
	call find_station_by_hash
	test rax, rax
	je .L100389
	mov qword ptr [rbp - 104], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 96], xmm0
	movups xmmword ptr [rbp - 80], xmm0
	movaps xmm0, xmmword ptr [rip + radio_and_sound_block_16bc30]
	movups xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 48], 89
	lea rsi, [rbp - 104]
	mov rdi, r15
	call qword ptr [rip + radio_and_sound_long_3ef210]
	jmp .L100389
.L100386:
	xor r14d, r14d
.L100389:
	mov eax, r14d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L10039b:
	mov r14, qword ptr [rip + radio_and_sound_block_3efb20]
	mov r15, qword ptr [rip + radio_and_sound_block_3efb30]
	xorps xmm0, xmm0
	movups xmmword ptr [rip + radio_and_sound_block_3efb20], xmm0
	movups xmmword ptr [rip + radio_and_sound_block_3efb30], xmm0
	test r14, r14
	je .L10030d
	test r15, r15
	je .L10030d
	mov rdi, rbx
	xor esi, esi
	call qword ptr [rip + radio_and_sound_data_3ef208]
	cmp rax, r14
	jne .L10030d
	lea rsi, [r14 + 448]
	lea rdi, [rbp - 104]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 104]
	cmp rax, r13
	je .L100407
	cmp rax, r15
	jne .L10030d
.L100407:
	mov qword ptr [rbp - 104], r15
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 96], xmm0
	movups xmmword ptr [rbp - 80], xmm0
	movaps xmm0, xmmword ptr [rip + radio_and_sound_block_16bc30]
	movups xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 48], 89
	lea rsi, [rbp - 104]
	mov rdi, r14
	call qword ptr [rip + radio_and_sound_long_3ef210]
	mov r14b, 1
	jmp .L100389
	.byte 0x66,0x90
	.size clear_text_label, . - clear_text_label
.endif

// Stores a mod's text for a label hash and adds it to the game's table.
.ifndef FROM_C_set_text_label_100440
	.section .text.set_text_label_100440,"ax",@progbits
	.globl set_text_label_100440
	.type set_text_label_100440,@function
set_text_label_100440:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14d, edi
	mov rsi, qword ptr [rip + radio_and_sound_block_3ef1f0]
	test rsi, rsi
	je .L100497
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	mov r15, qword ptr [rbp - 40]
	test r15, r15
	je .L100497
	lea rsi, [r15 + 2112]
	lea rdi, [rbp - 28]
	mov edx, 4
	call memcpy_import
	xor edi, edi
	cmp dword ptr [rbp - 28], 0
	cmovg rdi, r15
	jmp .L100499
.L100497:
	xor edi, edi
.L100499:
	xor eax, eax
	lea rsi, [rip + radio_and_sound_data_3ef220]
	jmp .L1004be
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1004b0:
	add rax, 192
	cmp rax, 2304
	je .L100536
.L1004be:
	test r14d, r14d
	je .L1004b0
	cmp dword ptr [rax + rsi], r14d
	je .L100501
	test r14d, r14d
	je .L1004b0
	cmp dword ptr [rax + rsi + 48], r14d
	je .L10050b
	test r14d, r14d
	je .L1004b0
	cmp dword ptr [rax + rsi + 96], r14d
	je .L100519
	test r14d, r14d
	je .L1004b0
	cmp dword ptr [rax + rsi + 144], r14d
	jne .L1004b0
	add rsi, rax
	add rsi, 144
	test rdi, rdi
	jne .L100525
	jmp .L100536
.L100501:
	add rsi, rax
	test rdi, rdi
	jne .L100525
	jmp .L100536
.L10050b:
	add rsi, rax
	add rsi, 48
	test rdi, rdi
	jne .L100525
	jmp .L100536
.L100519:
	add rsi, rax
	add rsi, 96
	test rdi, rdi
	je .L100536
.L100525:
	cmp byte ptr [rsi + 40], 0
	je .L100536
	mov qword ptr [rsi + 16], rbx
	call insert_label_into_game_table
	jmp .L100538
.L100536:
	xor eax, eax
.L100538:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_text_label_100440, . - set_text_label_100440
.endif

// Appends an entry for a label to the game's text table if absent.
.ifndef FROM_C_insert_label_into_game_table
	.section .text.insert_label_into_game_table,"ax",@progbits
	.globl insert_label_into_game_table
	.type insert_label_into_game_table,@function
insert_label_into_game_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15, rsi
	mov r14, rdi
	lea rbx, [rdi + 16]
	lea rdi, [rbp - 48]
	mov edx, 2
	mov rsi, rbx
	call memcpy_import
	movzx eax, word ptr [rbp - 48]
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 72], r14
	lea r12, [r14 + 8]
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 2
	mov rsi, rbx
	call memcpy_import
	xor r13d, r13d
	test r14, r14
	je .L1005e7
	movzx eax, word ptr [rbp - 48]
	test ax, ax
	je .L1005e7
	movzx eax, ax
	xor r13d, r13d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1005d0:
	cmp dword ptr [r14], 1389740740
	je .L1005e4
	add r14, 24
	dec rax
	jne .L1005d0
	jmp .L1005e7
.L1005e4:
	mov r13, r14
.L1005e7:
	mov qword ptr [rbp - 64], r15
	mov r14d, dword ptr [r15]
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rdi, [rbp - 48]
	mov edx, 2
	mov rsi, rbx
	call memcpy_import
	test r15, r15
	je .L100643
	movzx eax, word ptr [rbp - 48]
	test ax, ax
	je .L100643
	movzx eax, ax
	shl eax, 3
	lea rcx, [rax + 2*rax]
	xor eax, eax
	.byte 0x66,0x90
.L100630:
	cmp dword ptr [r15 + rax], r14d
	je .L1006df
	add rax, 24
	cmp rcx, rax
	jne .L100630
.L100643:
	xor eax, eax
	cmp word ptr [rbp - 56], 95
	ja .L10071a
	test r13, r13
	je .L10071a
	cmp qword ptr [rip + radio_and_sound_long_3efb40], 0
	jne .L10067e
	mov edi, 2304
	call qword ptr [rip + radio_and_sound_data_3ef1f8]
	mov qword ptr [rip + radio_and_sound_long_3efb40], rax
	test rax, rax
	je .L100729
.L10067e:
	mov rax, qword ptr [rbp - 64]
	movsd xmm0, qword ptr [rax]
	movaps xmmword ptr [rbp - 96], xmm0
	mov r14, qword ptr [rax + 16]
	mov r15, qword ptr [r13 + 16]
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	mov rdi, qword ptr [rip + radio_and_sound_long_3efb40]
	cmp rsi, rdi
	je .L1006f6
	mov r12, qword ptr [rbp - 56]
	lea eax, [8*r12]
	lea rdx, [rax + 2*rax]
	call memcpy_import
	mov rsi, qword ptr [rip + radio_and_sound_long_3efb40]
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rax + 8], rsi
	mov word ptr [rax + 18], 96
	jmp .L1006fa
.L1006df:
	mov rdx, qword ptr [rbp - 64]
	mov ecx, dword ptr [rdx + 4]
	mov dword ptr [r15 + rax + 4], ecx
	mov rcx, qword ptr [rdx + 16]
	mov qword ptr [r15 + rax + 8], rcx
	jmp .L100718
.L1006f6:
	mov r12, qword ptr [rbp - 56]
.L1006fa:
	lea rax, [r12 + 2*r12]
	movaps xmm0, xmmword ptr [rbp - 96]
	movlps qword ptr [rsi + 8*rax], xmm0
	mov qword ptr [rsi + 8*rax + 8], r14
	mov qword ptr [rsi + 8*rax + 16], r15
	lea eax, [r12 + 1]
	mov word ptr [rbx], ax
.L100718:
	mov al, 1
.L10071a:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L100729:
	xor eax, eax
	jmp .L10071a
	nop dword ptr [rax]
	.size insert_label_into_game_table, . - insert_label_into_game_table
.endif

// Switches the player's radio to a given station.
.ifndef FROM_C_play_radio_station
	.section .text.play_radio_station,"ax",@progbits
	.globl play_radio_station
	.type play_radio_station,@function
play_radio_station:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, rsi
	mov rsi, qword ptr [rip + radio_and_sound_block_3ef1f0]
	lea r12, [rip + aTheRadioIsnTMa]
	test rsi, rsi
	je .L100a87
	mov r15d, edi
	lea rdi, [rbp - 112]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 112]
	test r14, r14
	je .L100a87
	lea rsi, [r14 + 2112]
	lea rdi, [rbp - 112]
	mov edx, 4
	call memcpy_import
	cmp dword ptr [rbp - 112], 0
	jle .L100a87
	mov rax, qword ptr [rip + radio_and_sound_data_3efb38]
	test rax, rax
	je .L1007a9
	cmp rax, rbx
	jne .L10081c
.L1007a9:
	mov r12, qword ptr [rip + radio_and_sound_block_3efb20]
	mov rax, qword ptr [rip + radio_and_sound_data_3efb28]
	mov r13, qword ptr [rip + radio_and_sound_block_3efb30]
	xorps xmm0, xmm0
	movups xmmword ptr [rip + radio_and_sound_block_3efb20], xmm0
	movups xmmword ptr [rip + radio_and_sound_block_3efb30], xmm0
	xor edx, edx
	test r12, r12
	je .L10081e
	test r13, r13
	je .L10081e
	mov qword ptr [rbp - 48], rax
	mov rdi, r14
	xor esi, esi
	call qword ptr [rip + radio_and_sound_data_3ef208]
	cmp rax, r12
	jne .L10081c
	lea rsi, [r12 + 448]
	lea rdi, [rbp - 112]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [rbp - 48]
	je .L10099d
	cmp rax, r13
	je .L10099d
.L10081c:
	xor edx, edx
.L10081e:
	test r15d, r15d
	je .L100a84
.L100827:
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3ef220]
.L100830:
	cmp dword ptr [rcx + rax], r15d
	je .L100874
	cmp dword ptr [rcx + rax + 48], r15d
	je .L100879
	cmp dword ptr [rcx + rax + 96], r15d
	je .L100882
	cmp dword ptr [rcx + rax + 144], r15d
	je .L10088b
	cmp dword ptr [rcx + rax + 192], r15d
	je .L100896
	cmp dword ptr [rcx + rax + 240], r15d
	je .L1008a1
	add rcx, 288
	cmp rcx, 2304
	jne .L100830
	jmp .L1008b4
.L100874:
	add rax, rcx
	jmp .L1008aa
.L100879:
	add rax, rcx
	add rax, 48
	jmp .L1008aa
.L100882:
	add rax, rcx
	add rax, 96
	jmp .L1008aa
.L10088b:
	add rax, rcx
	add rax, 144
	jmp .L1008aa
.L100896:
	add rax, rcx
	add rax, 192
	jmp .L1008aa
.L1008a1:
	add rax, rcx
	add rax, 240
.L1008aa:
	cmp byte ptr [rax + 40], 0
	je .L100985
.L1008b4:
	mov qword ptr [rbp - 48], rdx
	mov rdi, r14
	mov esi, r15d
	call find_station_by_hash
	test rax, rax
	je .L100985
	mov r15, rax
	mov rdi, r14
	mov esi, 1
	call qword ptr [rip + radio_and_sound_data_3ef208]
	test rax, rax
	je .L100991
	mov r12, rax
	mov rdx, qword ptr [rip + radio_and_sound_block_3efb20]
	mov rsi, qword ptr [rip + radio_and_sound_data_3efb28]
	mov rcx, qword ptr [rip + radio_and_sound_block_3efb30]
	xorps xmm0, xmm0
	movups xmmword ptr [rip + radio_and_sound_block_3efb20], xmm0
	movups xmmword ptr [rip + radio_and_sound_block_3efb30], xmm0
	xor r13d, r13d
	test rdx, rdx
	je .L100a0d
	test rcx, rcx
	mov rax, qword ptr [rbp - 48]
	je .L100a11
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 136], rcx
	xor r13d, r13d
	mov qword ptr [rbp - 120], rdx
	mov rdi, r14
	xor esi, esi
	call qword ptr [rip + radio_and_sound_data_3ef208]
	mov rcx, qword ptr [rbp - 120]
	cmp rax, rcx
	jne .L100a0d
	lea rsi, [rcx + 448]
	lea rdi, [rbp - 112]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [rbp - 128]
	mov r13, qword ptr [rbp - 136]
	je .L1009dd
	cmp rax, r13
	je .L1009dd
	xor r13d, r13d
	jmp .L100a0d
.L100985:
	lea r12, [rip + aNoSuchStation]
	jmp .L100a87
.L100991:
	lea r12, [rip + aNoRadioPlaying]
	jmp .L100a87
.L10099d:
	mov qword ptr [rbp - 112], r13
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 104], xmm0
	movups xmmword ptr [rbp - 88], xmm0
	movaps xmm0, xmmword ptr [rip + radio_and_sound_block_16bc30]
	movups xmmword ptr [rbp - 72], xmm0
	mov qword ptr [rbp - 56], 89
	lea rsi, [rbp - 112]
	mov rdi, r12
	call qword ptr [rip + radio_and_sound_long_3ef210]
	mov rdx, r13
	test r15d, r15d
	jne .L100827
	jmp .L100a84
.L1009dd:
	mov qword ptr [rbp - 112], r13
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 104], xmm0
	movups xmmword ptr [rbp - 88], xmm0
	movaps xmm0, xmmword ptr [rip + radio_and_sound_block_16bc30]
	movups xmmword ptr [rbp - 72], xmm0
	mov qword ptr [rbp - 56], 89
	lea rsi, [rbp - 112]
	mov rdi, qword ptr [rbp - 120]
	call qword ptr [rip + radio_and_sound_long_3ef210]
.L100a0d:
	mov rax, qword ptr [rbp - 48]
.L100a11:
	test r13, r13
	cmovne rax, r13
	test rax, rax
	jne .L100a39
	mov rsi, r12
	add rsi, 448
	lea rdi, [rbp - 112]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 112]
.L100a39:
	mov qword ptr [rip + radio_and_sound_block_3efb20], r12
	mov qword ptr [rip + radio_and_sound_data_3efb28], r15
	mov qword ptr [rip + radio_and_sound_block_3efb30], rax
	mov qword ptr [rip + radio_and_sound_data_3efb38], rbx
	mov qword ptr [rbp - 112], r15
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 104], xmm0
	movups xmmword ptr [rbp - 88], xmm0
	movaps xmm0, xmmword ptr [rip + radio_and_sound_block_16bc30]
	movups xmmword ptr [rbp - 72], xmm0
	mov qword ptr [rbp - 56], 89
	lea rsi, [rbp - 112]
	mov rdi, r12
	call qword ptr [rip + radio_and_sound_long_3ef210]
.L100a84:
	xor r12d, r12d
.L100a87:
	mov rax, r12
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size play_radio_station, . - play_radio_station
.endif

// Re-adds made radio stations and labels after the game dropped them.
.ifndef FROM_C_restore_added_stations
	.section .text.restore_added_stations,"ax",@progbits
	.globl restore_added_stations
	.type restore_added_stations,@function
restore_added_stations:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rsi, qword ptr [rip + radio_and_sound_block_3ef1f0]
	test rsi, rsi
	je .L100af5
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 48]
	test r14, r14
	je .L100af5
	lea rsi, [r14 + 2112]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	xor ebx, ebx
	cmp dword ptr [rbp - 48], 0
	cmovg rbx, r14
	jmp .L100af7
.L100af5:
	xor ebx, ebx
.L100af7:
	lea rax, [rbx + 8]
	mov qword ptr [rbp - 64], rax
	lea rax, [rbx + 16]
	mov qword ptr [rbp - 56], rax
	lea r13, [rip + radio_and_sound_data_3ef220]
	xor r14d, r14d
	jmp .L100b4b
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100b20:
	mov rdi, rbx
	mov rsi, r13
	call append_station_to_game
.L100b2b:
	lea rax, [rip + radio_and_sound_data_3ef220]
	lea r13, [r14 + rax]
	add r13, 48
	add r14, 48
	cmp r14, 2304
	je .L100be8
.L100b4b:
	test rbx, rbx
	je .L100b2b
	cmp byte ptr [r13 + 40], 0
	je .L100b2b
	lea rax, [rip + radio_and_sound_data_3ef220]
	mov esi, dword ptr [r14 + rax]
	mov rdi, rbx
	call find_station_by_hash
	cmp rax, qword ptr [r13 + 24]
	jne .L100b20
	lea rax, [rip + radio_and_sound_data_3ef220]
	mov r15d, dword ptr [r14 + rax]
	mov edx, 8
	lea rdi, [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	call memcpy_import
	mov r12, qword ptr [rbp - 48]
	mov edx, 2
	lea rdi, [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	call memcpy_import
	test r12, r12
	je .L100b20
	movzx eax, word ptr [rbp - 48]
	test ax, ax
	je .L100b20
	movzx eax, ax
	shl eax, 3
	lea rax, [rax + 2*rax]
	xor ecx, ecx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100bd0:
	cmp dword ptr [r12 + rcx], r15d
	je .L100b2b
	add rcx, 24
	cmp rax, rcx
	jne .L100bd0
	jmp .L100b20
.L100be8:
	add rsp, 24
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
	.size restore_added_stations, . - restore_added_stations
.endif

// Checks sample rate, channel count and bit depth of a wave format.
.ifndef FROM_C_is_wave_format_supported
	.section .text.is_wave_format_supported,"ax",@progbits
	.globl is_wave_format_supported
	.type is_wave_format_supported,@function
is_wave_format_supported:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rdi]
	add eax, -100
	cmp eax, 383900
	ja .L10b06b
	mov eax, dword ptr [rdi + 4]
	dec eax
	cmp ax, 7
	ja .L10b06b
	cmp byte ptr [rdi + 8], 0
	movzx eax, word ptr [rdi + 6]
	je .L10b06f
	cmp ax, 32
	jmp .L10b077
.L10b06b:
	xor eax, eax
	pop rbp
	ret
.L10b06f:
	add eax, -8
	test eax, 65511
.L10b077:
	sete al
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size is_wave_format_supported, . - is_wave_format_supported
.endif

// Claims a mixer channel for a wave format and returns its id.
.ifndef FROM_C_open_mixer_channel
	.section .text.open_mixer_channel,"ax",@progbits
	.globl open_mixer_channel
	.type open_mixer_channel,@function
open_mixer_channel:
	mov ecx, dword ptr [rdi]
	add ecx, -100
	xor eax, eax
	cmp ecx, 383900
	ja .L10b518
	mov ecx, dword ptr [rdi + 4]
	dec ecx
	cmp cx, 7
	ja .L10b518
	cmp byte ptr [rdi + 8], 0
	movzx ecx, word ptr [rdi + 6]
	je .L10b509
	cmp cx, 32
	jne .L10b518
.L10b0ba:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b0d0:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10b0e0
	pause
	jmp .L10b0d0
.L10b0e0:
	movss xmm0, dword ptr [rip + radio_and_sound_int_3f4cfc]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .L10b4c1
	jp .L10b4c1
	xor eax, eax
	movsd xmm8, qword ptr [rip + radio_and_sound_long_16d128]
	movsd xmm2, qword ptr [rip + long_16d1c8]
	lea rcx, [rip + data_16b370]
	movsd xmm9, qword ptr [rip + long_16d138]
	movsd xmm13, qword ptr [rip + long_16d040]
	movsd xmm10, qword ptr [rip + radio_and_sound_long_16d208]
	lea rdx, [rip + radio_and_sound_data_3f4ce0]
	movsd xmm11, qword ptr [rip + radio_and_sound_long_16d0f8]
	movsd xmm4, qword ptr [rip + radio_and_sound_long_16d180]
	jmp .L10b208
	.byte 0x0f,0x1f,0x40,0x00
.L10b150:
	mov rsi, rax
	shl rsi, 6
	unpcklpd xmm15, xmm15
	movapd xmm0, xmmword ptr [rbp - 160]
	movapd xmm1, xmmword ptr [rbp - 144]
	movapd xmm3, xmmword ptr [rbp - 128]
	movapd xmm6, xmmword ptr [rbp - 112]
	divpd xmm0, xmm15
	divpd xmm1, xmm15
	cvtpd2ps xmm1, xmm1
	cvtpd2ps xmm0, xmm0
	unpcklpd xmm0, xmm1
	movapd xmmword ptr [rsi + rdx], xmm0
	divpd xmm3, xmm15
	divpd xmm6, xmm15
	cvtpd2ps xmm0, xmm6
	cvtpd2ps xmm1, xmm3
	unpcklpd xmm1, xmm0
	movapd xmmword ptr [rsi + rdx + 16], xmm1
	movapd xmm0, xmmword ptr [rbp - 80]
	movapd xmm1, xmmword ptr [rbp - 96]
	divpd xmm1, xmm15
	divpd xmm0, xmm15
	cvtpd2ps xmm0, xmm0
	cvtpd2ps xmm1, xmm1
	unpcklpd xmm1, xmm0
	movapd xmmword ptr [rsi + rdx + 32], xmm1
	movapd xmm0, xmmword ptr [rbp - 48]
	movapd xmm1, xmmword ptr [rbp - 64]
	divpd xmm1, xmm15
	divpd xmm0, xmm15
	cvtpd2ps xmm0, xmm0
	cvtpd2ps xmm1, xmm1
	unpcklpd xmm1, xmm0
	movapd xmmword ptr [rsi + rdx + 48], xmm1
	inc rax
	cmp rax, 257
	je .L10b4c1
.L10b208:
	xorps xmm1, xmm1
	cvtsi2sd xmm1, eax
	mulsd xmm1, qword ptr [rip + radio_and_sound_long_16d2f8]
	xor esi, esi
	xorpd xmm15, xmm15
	movsd qword ptr [rbp - 24], xmm1
	jmp .L10b2ad
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b230:
	mulsd xmm7, qword ptr [rip + long_16d380]
	divsd xmm5, xmm7
	movapd xmm8, xmm10
	movapd xmm10, xmm11
	movapd xmm11, xmm2
	movapd xmm2, xmm4
	movapd xmm4, xmm13
	movapd xmm13, xmm1
	movsd xmm1, qword ptr [rbp - 24]
.L10b25e:
	mulsd xmm12, xmm2
	addsd xmm12, xmm11
	mulsd xmm3, xmm4
	addsd xmm3, xmm12
	movapd xmm0, xmm13
	cmpltsd xmm0, xmm14
	cmpltsd xmm14, xmm9
	andpd xmm14, xmm3
	andpd xmm14, xmm0
	mulsd xmm14, xmm5
	movsd qword ptr [rbp + 8*rsi - 160], xmm14
	addsd xmm15, xmm14
	inc rsi
	cmp rsi, 16
	je .L10b150
.L10b2ad:
	lea r8d, [rsi - 7]
	xorps xmm7, xmm7
	cvtsi2sd xmm7, r8d
	subsd xmm7, xmm1
	movapd xmm14, xmm7
	mulsd xmm14, xmm8
	movapd xmm3, xmm14
	addsd xmm3, xmm2
	xor r8d, r8d
	xorps xmm0, xmm0
	ucomisd xmm0, xmm3
	seta r8b
	movsd xmm0, qword ptr [rcx + 8*r8]
	addsd xmm0, xmm3
	cvttsd2si r8d, xmm0
	cvttpd2dq xmm0, xmm0
	cvtdq2pd xmm0, xmm0
	subsd xmm3, xmm0
	mulsd xmm3, qword ptr [rip + long_16d380]
	movapd xmm12, xmm3
	mulsd xmm12, xmm3
	movapd xmm0, xmm12
	divsd xmm0, qword ptr [rip + radio_and_sound_long_16d020]
	addsd xmm0, xmm9
	movapd xmm6, xmm12
	divsd xmm6, qword ptr [rip + radio_and_sound_long_16d330]
	mulsd xmm6, xmm0
	addsd xmm6, xmm9
	movapd xmm0, xmm12
	divsd xmm0, qword ptr [rip + radio_and_sound_long_16d008]
	mulsd xmm0, xmm6
	addsd xmm0, xmm9
	movapd xmm6, xmm12
	divsd xmm6, qword ptr [rip + radio_and_sound_long_16d028]
	mulsd xmm6, xmm0
	addsd xmm6, xmm9
	movapd xmm0, xmm12
	divsd xmm0, qword ptr [rip + long_16d238]
	mulsd xmm0, xmm6
	addsd xmm0, xmm9
	divsd xmm12, qword ptr [rip + radio_and_sound_long_16d0a0]
	mulsd xmm12, xmm0
	addsd xmm12, xmm9
	mulsd xmm12, xmm3
	test r8b, 1
	je .L10b39c
	xorpd xmm12, xmmword ptr [rip + block_16c180]
.L10b39c:
	movapd xmm3, xmm12
	addsd xmm3, xmm12
	mulsd xmm3, xmm12
	addsd xmm3, xmm13
	ucomisd xmm10, xmm7
	jbe .L10b3ca
	ucomisd xmm7, qword ptr [rip + radio_and_sound_long_16d2d8]
	movapd xmm5, xmm9
	ja .L10b25e
.L10b3ca:
	movapd xmm1, xmm13
	movapd xmm13, xmm4
	movapd xmm4, xmm2
	movapd xmm2, xmm11
	movapd xmm11, xmm10
	movapd xmm10, xmm8
	xor r8d, r8d
	xorpd xmm0, xmm0
	ucomisd xmm0, xmm7
	seta r8b
	movsd xmm0, qword ptr [rcx + 8*r8]
	addsd xmm0, xmm7
	cvttsd2si r8d, xmm0
	cvttpd2dq xmm0, xmm0
	cvtdq2pd xmm6, xmm0
	movapd xmm0, xmm7
	subsd xmm0, xmm6
	mulsd xmm0, qword ptr [rip + long_16d380]
	movapd xmm5, xmm0
	mulsd xmm5, xmm0
	movapd xmm8, xmm5
	divsd xmm8, qword ptr [rip + radio_and_sound_long_16d020]
	addsd xmm8, xmm9
	movapd xmm6, xmm5
	divsd xmm6, qword ptr [rip + radio_and_sound_long_16d330]
	mulsd xmm6, xmm8
	addsd xmm6, xmm9
	movapd xmm8, xmm5
	divsd xmm8, qword ptr [rip + radio_and_sound_long_16d008]
	mulsd xmm8, xmm6
	addsd xmm8, xmm9
	movapd xmm6, xmm5
	divsd xmm6, qword ptr [rip + radio_and_sound_long_16d028]
	mulsd xmm6, xmm8
	addsd xmm6, xmm9
	movapd xmm8, xmm5
	divsd xmm8, qword ptr [rip + long_16d238]
	mulsd xmm8, xmm6
	addsd xmm8, xmm9
	divsd xmm5, qword ptr [rip + radio_and_sound_long_16d0a0]
	mulsd xmm5, xmm8
	addsd xmm5, xmm9
	mulsd xmm5, xmm0
	test r8b, 1
	je .L10b230
	xorpd xmm5, xmmword ptr [rip + block_16c180]
	jmp .L10b230
.L10b4c1:
	xor eax, eax
	lea rbx, [rip + radio_and_sound_data_3f8d20]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L10b4d0:
	cmp dword ptr [rax + rbx], 0
	je .L10b519
	cmp dword ptr [rax + rbx + 3984], 0
	je .L10b521
	cmp dword ptr [rax + rbx + 7968], 0
	je .L10b530
	cmp dword ptr [rax + rbx + 11952], 0
	je .L10b53f
	add rax, 15936
	cmp rax, 509952
	jne .L10b4d0
	xor eax, eax
	jmp .L10b5a1
.L10b509:
	add ecx, -8
	test ecx, 65511
	je .L10b0ba
.L10b518:
	ret
.L10b519:
	mov r14, rdi
	add rbx, rax
	jmp .L10b54c
.L10b521:
	mov r14, rdi
	add rbx, rax
	add rbx, 3984
	jmp .L10b54c
.L10b530:
	mov r14, rdi
	add rbx, rax
	add rbx, 7968
	jmp .L10b54c
.L10b53f:
	mov r14, rdi
	add rbx, rax
	add rbx, 11952
.L10b54c:
	mov edx, 3984
	mov rdi, rbx
	xor esi, esi
	call memset
	mov eax, dword ptr [rip + radio_and_sound_int_475520]
	lea ecx, [rax + 1]
	cmp eax, 2147483647
	mov eax, 1
	cmovne eax, ecx
	mov dword ptr [rip + radio_and_sound_int_475520], eax
	mov ecx, dword ptr [r14 + 8]
	mov dword ptr [rbx + 12], ecx
	mov rcx, qword ptr [r14]
	mov qword ptr [rbx + 4], rcx
	mov dword ptr [rbx + 20], 1065353216
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movups xmmword ptr [rbx + 40], xmm0
	movups xmm0, xmmword ptr [rbx + 40]
	movups xmmword ptr [rbx + 24], xmm0
	mov dword ptr [rbx], eax
.L10b5a1:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size open_mixer_channel, . - open_mixer_channel
.endif

// Frees the mixer channel with the given id.
.ifndef FROM_C_close_mixer_channel
	.section .text.close_mixer_channel,"ax",@progbits
	.globl close_mixer_channel
	.type close_mixer_channel,@function
close_mixer_channel:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b5d0:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10b5e0
	pause
	jmp .L10b5d0
.L10b5e0:
	test edi, edi
	jle .L10b64c
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	nop dword ptr [rax]
.L10b5f0:
	cmp dword ptr [rcx + rax], edi
	je .L10b622
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10b627
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10b632
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10b63d
	add rcx, 15936
	cmp rcx, 509952
	jne .L10b5f0
	jmp .L10b64c
.L10b622:
	add rax, rcx
	jmp .L10b646
.L10b627:
	add rax, rcx
	add rax, 3984
	jmp .L10b646
.L10b632:
	add rax, rcx
	add rax, 7968
	jmp .L10b646
.L10b63d:
	add rax, rcx
	add rax, 11952
.L10b646:
	mov dword ptr [rax], 0
.L10b64c:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size close_mixer_channel, . - close_mixer_channel
.endif

// Appends a sound buffer to a channel's queue.
.ifndef FROM_C_queue_mixer_buffer
	.section .text.queue_mixer_buffer,"ax",@progbits
	.globl queue_mixer_buffer
	.type queue_mixer_buffer,@function
queue_mixer_buffer:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b670:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10b680
	pause
	jmp .L10b670
.L10b680:
	test edi, edi
	jle .L10b732
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b6a0:
	cmp dword ptr [rcx + rax], edi
	je .L10b6d2
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10b6dd
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10b6ee
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10b6ff
	add rcx, 15936
	cmp rcx, 509952
	jne .L10b6a0
	jmp .L10b732
.L10b6d2:
	add rax, rcx
	cmp qword ptr [rsi], 0
	jne .L10b70e
	jmp .L10b732
.L10b6dd:
	add rax, rcx
	add rax, 3984
	cmp qword ptr [rsi], 0
	jne .L10b70e
	jmp .L10b732
.L10b6ee:
	add rax, rcx
	add rax, 7968
	cmp qword ptr [rsi], 0
	jne .L10b70e
	jmp .L10b732
.L10b6ff:
	add rax, rcx
	add rax, 11952
	cmp qword ptr [rsi], 0
	je .L10b732
.L10b70e:
	mov edx, dword ptr [rsi + 12]
	test edx, edx
	je .L10b732
	mov ecx, dword ptr [rax + 3132]
	mov edi, dword ptr [rax + 3668]
	add edi, ecx
	cmp edi, 63
	jg .L10b732
	sub edx, dword ptr [rsi + 16]
	jbe .L10b732
	cmp dword ptr [rsi + 20], edx
	jbe .L10b73d
.L10b732:
	xor eax, eax
.L10b734:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
.L10b73d:
	mov edx, dword ptr [rax + 3128]
	lea edi, [rcx + 1]
	mov dword ptr [rax + 3132], edi
	lea edi, [rdx + rcx]
	add edi, 63
	add edx, ecx
	cmovns edi, edx
	and edi, -64
	sub edx, edi
	movsxd rcx, edx
	lea rcx, [rcx + 2*rcx]
	shl rcx, 4
	movups xmm0, xmmword ptr [rsi]
	movups xmm1, xmmword ptr [rsi + 16]
	movups xmm2, xmmword ptr [rsi + 32]
	movups xmmword ptr [rax + rcx + 88], xmm2
	movups xmmword ptr [rax + rcx + 72], xmm1
	movups xmmword ptr [rax + rcx + 56], xmm0
	mov al, 1
	jmp .L10b734
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_mixer_buffer, . - queue_mixer_buffer
.endif

// Sets a channel's playing flag.
.ifndef FROM_C_set_mixer_channel_playing
	.section .text.set_mixer_channel_playing,"ax",@progbits
	.globl set_mixer_channel_playing
	.type set_mixer_channel_playing,@function
set_mixer_channel_playing:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b7a0:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10b7b0
	pause
	jmp .L10b7a0
.L10b7b0:
	test edi, edi
	jle .L10b81a
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	nop dword ptr [rax]
.L10b7c0:
	cmp dword ptr [rcx + rax], edi
	je .L10b7f2
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10b7f7
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10b802
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10b80d
	add rcx, 15936
	cmp rcx, 509952
	jne .L10b7c0
	jmp .L10b81a
.L10b7f2:
	add rax, rcx
	jmp .L10b816
.L10b7f7:
	add rax, rcx
	add rax, 3984
	jmp .L10b816
.L10b802:
	add rax, rcx
	add rax, 7968
	jmp .L10b816
.L10b80d:
	add rax, rcx
	add rax, 11952
.L10b816:
	mov byte ptr [rax + 16], sil
.L10b81a:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_mixer_channel_playing, . - set_mixer_channel_playing
.endif

// Sets left and right volume of a channel.
.ifndef FROM_C_set_mixer_channel_volume
	.section .text.set_mixer_channel_volume,"ax",@progbits
	.globl set_mixer_channel_volume
	.type set_mixer_channel_volume,@function
set_mixer_channel_volume:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b840:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10b850
	pause
	jmp .L10b840
.L10b850:
	test edi, edi
	jle .L10b917
	xorps xmm2, xmm2
	maxss xmm0, xmm2
	maxss xmm1, xmm2
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	.byte 0x0f,0x1f,0x40,0x00
.L10b870:
	cmp dword ptr [rcx + rax], edi
	je .L10b8a2
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10b8a7
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10b8b2
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10b8bd
	add rcx, 15936
	cmp rcx, 509952
	jne .L10b870
	jmp .L10b917
.L10b8a2:
	add rax, rcx
	jmp .L10b8c6
.L10b8a7:
	add rax, rcx
	add rax, 3984
	jmp .L10b8c6
.L10b8b2:
	add rax, rcx
	add rax, 7968
	jmp .L10b8c6
.L10b8bd:
	add rax, rcx
	add rax, 11952
.L10b8c6:
	movss xmm2, dword ptr [rip + int_16c6d0]
	movss xmm3, dword ptr [rip + int_16c800]
	movaps xmm4, xmm3
	cmpltss xmm4, xmm0
	minss xmm0, xmm2
	andps xmm0, xmm4
	cmpltss xmm3, xmm1
	minss xmm1, xmm2
	andps xmm1, xmm3
	movss dword ptr [rax + 24], xmm0
	mov qword ptr [rax + 28], 0
	movss dword ptr [rax + 36], xmm1
	cmp byte ptr [rax + 3940], 0
	jne .L10b917
	lea rcx, [rax + 24]
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [rax + 40], xmm0
.L10b917:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
	.size set_mixer_channel_volume, . - set_mixer_channel_volume
.endif

// Sets a channel's gains from an array of values.
.ifndef FROM_C_set_mixer_channel_gains
	.section .text.set_mixer_channel_gains,"ax",@progbits
	.globl set_mixer_channel_gains
	.type set_mixer_channel_gains,@function
set_mixer_channel_gains:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b930:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10b940
	pause
	jmp .L10b930
.L10b940:
	test edi, edi
	jle .L10ba80
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b960:
	cmp dword ptr [rcx + rax], edi
	je .L10b995
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10b99a
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10b9a5
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10b9b0
	add rcx, 15936
	cmp rcx, 509952
	jne .L10b960
	jmp .L10ba80
.L10b995:
	add rax, rcx
	jmp .L10b9b9
.L10b99a:
	add rax, rcx
	add rax, 3984
	jmp .L10b9b9
.L10b9a5:
	add rax, rcx
	add rax, 7968
	jmp .L10b9b9
.L10b9b0:
	add rax, rcx
	add rax, 11952
.L10b9b9:
	movss xmm0, dword ptr [rsi]
	ucomiss xmm0, dword ptr [rip + int_16c800]
	jbe .L10b9d0
	minss xmm0, dword ptr [rip + int_16c6d0]
	jmp .L10b9e0
.L10b9d0:
	movss xmm1, dword ptr [rip + int_16c800]
	cmpless xmm0, xmm1
	andps xmm0, xmm1
.L10b9e0:
	movss xmm1, dword ptr [rsi + 4]
	ucomiss xmm1, dword ptr [rip + int_16c800]
	jbe .L10b9f8
	minss xmm1, dword ptr [rip + int_16c6d0]
	jmp .L10ba08
.L10b9f8:
	movss xmm2, dword ptr [rip + int_16c800]
	cmpless xmm1, xmm2
	andps xmm1, xmm2
.L10ba08:
	movss xmm2, dword ptr [rsi + 8]
	ucomiss xmm2, dword ptr [rip + int_16c800]
	jbe .L10ba20
	minss xmm2, dword ptr [rip + int_16c6d0]
	jmp .L10ba30
.L10ba20:
	movss xmm3, dword ptr [rip + int_16c800]
	cmpless xmm2, xmm3
	andps xmm2, xmm3
.L10ba30:
	movss xmm3, dword ptr [rsi + 12]
	ucomiss xmm3, dword ptr [rip + int_16c800]
	jbe .L10ba48
	minss xmm3, dword ptr [rip + int_16c6d0]
	jmp .L10ba58
.L10ba48:
	movss xmm4, dword ptr [rip + int_16c800]
	cmpless xmm3, xmm4
	andps xmm3, xmm4
.L10ba58:
	movss dword ptr [rax + 24], xmm0
	movss dword ptr [rax + 28], xmm1
	movss dword ptr [rax + 32], xmm2
	movss dword ptr [rax + 36], xmm3
	cmp byte ptr [rax + 3940], 0
	jne .L10ba80
	lea rcx, [rax + 24]
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [rax + 40], xmm0
.L10ba80:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size set_mixer_channel_gains, . - set_mixer_channel_gains
.endif

// Sets or clears a channel's filter coefficients.
.ifndef FROM_C_set_mixer_channel_filter
	.section .text.set_mixer_channel_filter,"ax",@progbits
	.globl set_mixer_channel_filter
	.type set_mixer_channel_filter,@function
set_mixer_channel_filter:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10baa0:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10bab0
	pause
	jmp .L10baa0
.L10bab0:
	test edi, edi
	jle .L10bb96
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10bad0:
	cmp dword ptr [rcx + rax], edi
	je .L10bb05
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10bb0a
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10bb15
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10bb20
	add rcx, 15936
	cmp rcx, 509952
	jne .L10bad0
	jmp .L10bb96
.L10bb05:
	add rax, rcx
	jmp .L10bb29
.L10bb0a:
	add rax, rcx
	add rax, 3984
	jmp .L10bb29
.L10bb15:
	add rax, rcx
	add rax, 7968
	jmp .L10bb29
.L10bb20:
	add rax, rcx
	add rax, 11952
.L10bb29:
	movss xmm1, dword ptr [rsi + 4]
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jb .L10bb96
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, xmm1
	jb .L10bb96
	movss xmm1, dword ptr [rsi + 8]
	xorps xmm2, xmm2
	ucomiss xmm1, xmm2
	jbe .L10bb96
	movss xmm2, dword ptr [rip + int_16c648]
	ucomiss xmm2, xmm1
	jb .L10bb96
	cmp dword ptr [rsi], 3
	ja .L10bb96
	mov ecx, dword ptr [rsi + 8]
	mov dword ptr [rax + 3960], ecx
	mov rcx, qword ptr [rsi]
	mov qword ptr [rax + 3952], rcx
	cmp dword ptr [rsi], 0
	setne cl
	ucomiss xmm0, dword ptr [rsi + 4]
	seta dl
	or dl, cl
	mov byte ptr [rax + 3964], dl
	jne .L10bb96
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 3968], xmm0
.L10bb96:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
	nop
	.size set_mixer_channel_filter, . - set_mixer_channel_filter
.endif

// Sets a channel's playback speed within limits.
.ifndef FROM_C_set_mixer_channel_pitch
	.section .text.set_mixer_channel_pitch,"ax",@progbits
	.globl set_mixer_channel_pitch
	.type set_mixer_channel_pitch,@function
set_mixer_channel_pitch:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10bbb0:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10bbc0
	pause
	jmp .L10bbb0
.L10bbc0:
	test edi, edi
	jle .L10bc5f
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10bbe0:
	cmp dword ptr [rcx + rax], edi
	je .L10bc12
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10bc17
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10bc22
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10bc2d
	add rcx, 15936
	cmp rcx, 509952
	jne .L10bbe0
	jmp .L10bc5f
.L10bc12:
	add rax, rcx
	jmp .L10bc36
.L10bc17:
	add rax, rcx
	add rax, 3984
	jmp .L10bc36
.L10bc22:
	add rax, rcx
	add rax, 7968
	jmp .L10bc36
.L10bc2d:
	add rax, rcx
	add rax, 11952
.L10bc36:
	movaps xmm1, xmm0
	minss xmm1, dword ptr [rip + int_16c9ec]
	movss xmm2, dword ptr [rip + int_16ca18]
	movaps xmm3, xmm2
	cmpltss xmm3, xmm0
	andps xmm1, xmm3
	andnps xmm3, xmm2
	orps xmm3, xmm1
	movss dword ptr [rax + 20], xmm3
.L10bc5f:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_mixer_channel_pitch, . - set_mixer_channel_pitch
.endif

// Returns current context, queued count and played samples of a channel.
.ifndef FROM_C_get_mixer_channel_state
	.section .text.get_mixer_channel_state,"ax",@progbits
	.globl get_mixer_channel_state
	.type get_mixer_channel_state,@function
get_mixer_channel_state:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10bc80:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10bc90
	pause
	jmp .L10bc80
.L10bc90:
	test edi, edi
	jle .L10bcd0
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	nop dword ptr [rax]
.L10bca0:
	cmp dword ptr [rcx + rax], edi
	je .L10bcd4
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10bcd9
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10bce4
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10bcef
	add rcx, 15936
	cmp rcx, 509952
	jne .L10bca0
.L10bcd0:
	xor eax, eax
	jmp .L10bd2d
.L10bcd4:
	add rax, rcx
	jmp .L10bcf8
.L10bcd9:
	add rax, rcx
	add rax, 3984
	jmp .L10bcf8
.L10bce4:
	add rax, rcx
	add rax, 7968
	jmp .L10bcf8
.L10bcef:
	add rax, rcx
	add rax, 11952
.L10bcf8:
	mov ecx, dword ptr [rax + 3132]
	mov rdx, qword ptr [rax + 3672]
	test ecx, ecx
	je .L10bd1f
	movsxd rdi, dword ptr [rax + 3128]
	lea rdi, [rdi + 2*rdi]
	shl rdi, 4
	mov rax, qword ptr [rax + rdi + 88]
	jmp .L10bd21
.L10bd1f:
	xor eax, eax
.L10bd21:
	mov dword ptr [rsi], ecx
	mov qword ptr [rsi + 8], rdx
	mov qword ptr [rsi + 16], rax
	mov al, 1
.L10bd2d:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_mixer_channel_state, . - get_mixer_channel_state
.endif

// Takes the next finished buffer notice from a channel.
.ifndef FROM_C_pop_finished_mixer_buffer
	.section .text.pop_finished_mixer_buffer,"ax",@progbits
	.globl pop_finished_mixer_buffer
	.type pop_finished_mixer_buffer,@function
pop_finished_mixer_buffer:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10bd50:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10bd60
	pause
	jmp .L10bd50
.L10bd60:
	test edi, edi
	jle .L10be1d
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10bd80:
	cmp dword ptr [rcx + rax], edi
	je .L10bdb2
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10bdb7
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10bdc2
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10bdcd
	add rcx, 15936
	cmp rcx, 509952
	jne .L10bd80
	jmp .L10be1d
.L10bdb2:
	add rax, rcx
	jmp .L10bdd6
.L10bdb7:
	add rax, rcx
	add rax, 3984
	jmp .L10bdd6
.L10bdc2:
	add rax, rcx
	add rax, 7968
	jmp .L10bdd6
.L10bdcd:
	add rax, rcx
	add rax, 11952
.L10bdd6:
	mov ecx, dword ptr [rax + 3668]
	test ecx, ecx
	je .L10be1d
	movsxd rdx, dword ptr [rax + 3664]
	lea edi, [rdx + 1]
	lea r8d, [rdx + 64]
	test edi, edi
	cmovns r8d, edi
	mov rdi, qword ptr [rax + 8*rdx + 3152]
	mov qword ptr [rsi], rdi
	and r8d, -64
	neg r8d
	add edx, r8d
	inc edx
	mov dword ptr [rax + 3664], edx
	dec ecx
	mov dword ptr [rax + 3668], ecx
	mov al, 1
	jmp .L10be1f
.L10be1d:
	xor eax, eax
.L10be1f:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size pop_finished_mixer_buffer, . - pop_finished_mixer_buffer
.endif

// Tells whether a channel has finished buffers waiting.
.ifndef FROM_C_has_finished_mixer_buffers
	.section .text.has_finished_mixer_buffers,"ax",@progbits
	.globl has_finished_mixer_buffers
	.type has_finished_mixer_buffers,@function
has_finished_mixer_buffers:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10be40:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10be50
	pause
	jmp .L10be40
.L10be50:
	test edi, edi
	jle .L10be90
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	nop dword ptr [rax]
.L10be60:
	cmp dword ptr [rcx + rax], edi
	je .L10be94
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10be99
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10bea4
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10beaf
	add rcx, 15936
	cmp rcx, 509952
	jne .L10be60
.L10be90:
	xor eax, eax
	jmp .L10bec2
.L10be94:
	add rax, rcx
	jmp .L10beb8
.L10be99:
	add rax, rcx
	add rax, 3984
	jmp .L10beb8
.L10bea4:
	add rax, rcx
	add rax, 7968
	jmp .L10beb8
.L10beaf:
	add rax, rcx
	add rax, 11952
.L10beb8:
	cmp dword ptr [rax + 3668], 0
	setne al
.L10bec2:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size has_finished_mixer_buffers, . - has_finished_mixer_buffers
.endif

// Drops the queued buffers of a channel and records them as finished.
.ifndef FROM_C_flush_mixer_channel
	.section .text.flush_mixer_channel,"ax",@progbits
	.globl flush_mixer_channel
	.type flush_mixer_channel,@function
flush_mixer_channel:
	push rbp
	mov rbp, rsp
	push rbx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10bee0:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10bef0
	pause
	jmp .L10bee0
.L10bef0:
	test edi, edi
	jle .L10c108
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10bf10:
	cmp dword ptr [rcx + rax], edi
	je .L10bf45
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10bf50
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10bf61
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10bf7c
	add rcx, 15936
	cmp rcx, 509952
	jne .L10bf10
	jmp .L10c108
.L10bf45:
	add rax, rcx
	cmp byte ptr [rax + 16], 0
	jne .L10bf70
	jmp .L10bf8b
.L10bf50:
	add rax, rcx
	add rax, 3984
	cmp byte ptr [rax + 16], 0
	jne .L10bf70
	jmp .L10bf8b
.L10bf61:
	add rax, rcx
	add rax, 7968
	cmp byte ptr [rax + 16], 0
	je .L10bf8b
.L10bf70:
	cmp byte ptr [rax + 3144], 0
	setne cl
	jmp .L10bf8d
.L10bf7c:
	add rax, rcx
	add rax, 11952
	cmp byte ptr [rax + 16], 0
	jne .L10bf70
.L10bf8b:
	xor ecx, ecx
.L10bf8d:
	movsxd rdx, dword ptr [rax + 3128]
	lea rsi, [rdx + 2*rdx]
	shl rsi, 4
	movups xmm0, xmmword ptr [rax + rsi + 56]
	movups xmm1, xmmword ptr [rax + rsi + 72]
	movups xmm2, xmmword ptr [rax + rsi + 88]
	movaps xmmword ptr [rbp - 32], xmm2
	movaps xmmword ptr [rbp - 48], xmm1
	movaps xmmword ptr [rbp - 64], xmm0
	test cl, cl
	je .L10bfe5
	lea esi, [rdx + 1]
	lea edi, [rdx + 64]
	test esi, esi
	cmovns edi, esi
	and edi, -64
	neg edi
	add edx, edi
	inc edx
	mov dword ptr [rax + 3128], edx
	mov esi, dword ptr [rax + 3132]
	dec esi
	mov dword ptr [rax + 3132], esi
	jmp .L10bfeb
.L10bfe5:
	mov esi, dword ptr [rax + 3132]
.L10bfeb:
	movsd xmm0, qword ptr [rax + 3136]
	mov rdi, qword ptr [rax + 3672]
	test esi, esi
	je .L10c0ac
	mov r8d, dword ptr [rax + 3668]
	jmp .L10c02f
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L10c010:
	lea r9d, [rdx + 1]
	lea r10d, [rdx + 64]
	test r9d, r9d
	cmovns r10d, r9d
	and r10d, -64
	neg r10d
	add edx, r10d
	inc edx
	dec esi
	je .L10c095
.L10c02f:
	movsxd r9, edx
	lea r9, [r9 + 2*r9]
	cmp r8d, 63
	jg .L10c079
	mov r10, r9
	shl r10, 4
	mov r10, qword ptr [rax + r10 + 88]
	mov r11d, dword ptr [rax + 3664]
	lea ebx, [r11 + r8]
	add ebx, 63
	add r11d, r8d
	lea r8d, [r8 + 1]
	mov dword ptr [rax + 3668], r8d
	cmovns ebx, r11d
	and ebx, -64
	sub r11d, ebx
	movsxd r11, r11d
	mov qword ptr [rax + 8*r11 + 3152], r10
.L10c079:
	shl r9, 4
	cmp byte ptr [rax + r9 + 96], 0
	je .L10c010
	mov qword ptr [rax + 3672], 0
	jmp .L10c010
.L10c095:
	mov dword ptr [rax + 3128], edx
	mov dword ptr [rax + 3132], 0
	mov byte ptr [rax + 3144], 0
.L10c0ac:
	mov qword ptr [rax + 3672], rdi
	test cl, cl
	je .L10c0f7
	movsxd rcx, edx
	lea rcx, [rcx + 2*rcx]
	shl rcx, 4
	movaps xmm1, xmmword ptr [rbp - 64]
	movaps xmm2, xmmword ptr [rbp - 48]
	movaps xmm3, xmmword ptr [rbp - 32]
	movups xmmword ptr [rax + rcx + 88], xmm3
	movups xmmword ptr [rax + rcx + 72], xmm2
	movups xmmword ptr [rax + rcx + 56], xmm1
	mov dword ptr [rax + 3132], 1
	mov byte ptr [rax + 3144], 1
	movlps qword ptr [rax + 3136], xmm0
	jmp .L10c108
.L10c0f7:
	mov byte ptr [rax + 3940], 0
	mov dword ptr [rax + 3944], 0
.L10c108:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size flush_mixer_channel, . - flush_mixer_channel
.endif

// Clears the loop count of the current buffer.
.ifndef FROM_C_exit_mixer_channel_loop
	.section .text.exit_mixer_channel_loop,"ax",@progbits
	.globl exit_mixer_channel_loop
	.type exit_mixer_channel_loop,@function
exit_mixer_channel_loop:
	push rbp
	mov rbp, rsp
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10c130:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10c140
	pause
	jmp .L10c130
.L10c140:
	test edi, edi
	jle .L10c1b0
	xor ecx, ecx
	lea rax, [rip + radio_and_sound_data_3f8d20]
	nop dword ptr [rax]
.L10c150:
	cmp dword ptr [rcx + rax], edi
	je .L10c182
	cmp dword ptr [rcx + rax + 3984], edi
	je .L10c187
	cmp dword ptr [rcx + rax + 7968], edi
	je .L10c192
	cmp dword ptr [rcx + rax + 11952], edi
	je .L10c19d
	add rcx, 15936
	cmp rcx, 509952
	jne .L10c150
	jmp .L10c1b0
.L10c182:
	add rax, rcx
	jmp .L10c1a6
.L10c187:
	add rax, rcx
	add rax, 3984
	jmp .L10c1a6
.L10c192:
	add rax, rcx
	add rax, 7968
	jmp .L10c1a6
.L10c19d:
	add rax, rcx
	add rax, 11952
.L10c1a6:
	mov dword ptr [rax + 3140], 0
.L10c1b0:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size exit_mixer_channel_loop, . - exit_mixer_channel_loop
.endif

// Mixes all playing channels into a block of 16-bit stereo samples.
.ifndef FROM_C_mix_sound_block
	.section .text.mix_sound_block,"ax",@progbits
	.globl mix_sound_block
	.type mix_sound_block,@function
mix_sound_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov r15d, esi
	movsxd r14, esi
	lea rdx, [4*r14]
	xor ebx, ebx
	mov qword ptr [rbp - 184], rdi
	xor esi, esi
	call memset
	lea eax, [r14 - 1025]
	cmp eax, 4294966272
	jae .L10c217
.L10c200:
	and bl, 1
	mov eax, ebx
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L10c217:
	mov al, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], al
	test al, al
	je .L10c27f
	mov eax, 20000
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10c230:
	pause
	mov cl, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], cl
	test cl, cl
	je .L10c27f
	pause
	mov cl, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], cl
	test cl, cl
	je .L10c27f
	pause
	mov cl, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], cl
	test cl, cl
	je .L10c27f
	pause
	mov cl, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], cl
	test cl, cl
	je .L10c27f
	add eax, -5
	je .L10cb99
	pause
	mov cl, 1
	xchg byte ptr [rip + radio_and_sound_byte_477530], cl
	test cl, cl
	jne .L10c230
.L10c27f:
	cvtsi2ss xmm0, r14d
	lea rax, [8*r14]
	mov qword ptr [rbp - 216], rax
	movss xmm14, dword ptr [rip + int_16c594]
	movaps xmm1, xmm14
	divss xmm1, xmm0
	mov eax, r14d
	mov qword ptr [rbp - 248], rax
	shufps xmm1, xmm1, 0
	movaps xmmword ptr [rbp - 272], xmm1
	lea rcx, [rip + radio_and_sound_data_3f8d20]
	xor edx, edx
	lea r12, [rip + radio_and_sound_data_475530]
	mov rbx, rcx
	xor eax, eax
	mov qword ptr [rbp - 224], r15
	jmp .L10c328
.L10c2d7:
	mov byte ptr [rbx + 3940], 0
.L10c2de:
	mov rax, qword ptr [rbp - 232]
	movups xmm0, xmmword ptr [rax]
	mov rax, qword ptr [rbp - 240]
	movups xmmword ptr [rax], xmm0
	mov al, 1
	mov r15, qword ptr [rbp - 224]
.L10c2fb:
	lea rcx, [rip + radio_and_sound_data_3f8d20]
	mov rdx, qword ptr [rbp - 192]
.L10c309:
	lea rbx, [rdx + rcx]
	add rbx, 3984
	add rdx, 3984
	cmp rdx, 509952
	je .L10c888
.L10c328:
	cmp dword ptr [rdx + rcx], 0
	je .L10c309
	cmp byte ptr [rbx + 16], 0
	je .L10c309
	mov qword ptr [rbp - 192], rdx
	test al, 1
	jne .L10c350
	mov rdi, r12
	xor esi, esi
	mov rdx, qword ptr [rbp - 216]
	call memset
.L10c350:
	cmp byte ptr [rbx + 3940], 0
	jne .L10c3d2
	cmp dword ptr [rbx + 3132], 0
	je .L10c878
	lea rdi, [rbx + 3680]
	mov edx, 256
	xor esi, esi
	call memset
	mov dword ptr [rbx + 3948], 0
	mov byte ptr [rbx + 3940], 1
	mov rdi, rbx
	call mix_one_channel_frame
	mov rdi, rbx
	call mix_one_channel_frame
	mov rdi, rbx
	call mix_one_channel_frame
	mov rdi, rbx
	call mix_one_channel_frame
	mov rdi, rbx
	call mix_one_channel_frame
	mov rdi, rbx
	call mix_one_channel_frame
	mov rdi, rbx
	call mix_one_channel_frame
	mov rdi, rbx
	call mix_one_channel_frame
	mov rdi, rbx
	call mix_one_channel_frame
.L10c3d2:
	mov eax, dword ptr [rbx + 4]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	mulss xmm0, dword ptr [rbx + 20]
	movss dword ptr [rbp - 44], xmm0
	lea rsi, [rbx + 40]
	mov edx, 16
	lea rdi, [rbp - 176]
	mov qword ptr [rbp - 240], rsi
	call memcpy_import
	lea rsi, [rbx + 24]
	mov edx, 16
	lea rdi, [rbp - 128]
	mov qword ptr [rbp - 232], rsi
	call memcpy_import
	movaps xmm0, xmmword ptr [rbp - 128]
	subps xmm0, xmmword ptr [rbp - 176]
	mulps xmm0, xmmword ptr [rbp - 272]
	movaps xmmword ptr [rbp - 128], xmm0
	movss xmm0, dword ptr [rbp - 44]
	divss xmm0, dword ptr [rip + radio_and_sound_int_16c8e4]
	movss dword ptr [rbp - 44], xmm0
	test r15d, r15d
	movss xmm14, dword ptr [rip + int_16c594]
	jle .L10c2de
	lea rax, [rbx + 3680]
	mov qword ptr [rbp - 256], rax
	xor r15d, r15d
	jmp .L10c480
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L10c470:
	inc r15
	cmp r15, qword ptr [rbp - 248]
	je .L10c2de
.L10c480:
	mov eax, dword ptr [rbx + 3944]
	or eax, dword ptr [rbx + 3132]
	je .L10c2d7
	movss xmm1, dword ptr [rbx + 3948]
	mulss xmm1, dword ptr [rip + int_16c54c]
	cvttss2si eax, xmm1
	cmp eax, 255
	mov ecx, 255
	cmovge eax, ecx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	subss xmm1, xmm0
	movsxd r13, eax
	shufps xmm1, xmm1, 0
	movaps xmmword ptr [rbp - 208], xmm1
	shl r13, 6
	lea r12, [rip + radio_and_sound_data_3f4ce0]
	lea rsi, [r12 + r13]
	mov edx, 16
	lea rdi, [rbp - 112]
	call memcpy_import
	lea rsi, [r12 + r13]
	add rsi, 64
	mov edx, 16
	lea rdi, [rbp - 96]
	call memcpy_import
	movsxd rax, dword ptr [rbx + 3936]
	mov r14, qword ptr [rbp - 256]
	lea rsi, [r14 + 4*rax]
	mov edx, 16
	lea rdi, [rbp - 80]
	call memcpy_import
	movsxd rax, dword ptr [rbx + 3936]
	lea rsi, [rbx + 4*rax]
	add rsi, 3808
	mov edx, 16
	lea rdi, [rbp - 64]
	call memcpy_import
	movaps xmm0, xmmword ptr [rbp - 112]
	movaps xmm1, xmmword ptr [rbp - 96]
	subps xmm1, xmm0
	mulps xmm1, xmmword ptr [rbp - 208]
	addps xmm1, xmm0
	movaps xmm2, xmmword ptr [rbp - 80]
	mulps xmm2, xmm1
	xorps xmm0, xmm0
	addps xmm2, xmm0
	movaps xmmword ptr [rbp - 144], xmm2
	mulps xmm1, xmmword ptr [rbp - 64]
	addps xmm1, xmm0
	movaps xmmword ptr [rbp - 160], xmm1
	lea rsi, [r12 + r13]
	add rsi, 16
	mov edx, 16
	lea rdi, [rbp - 112]
	call memcpy_import
	lea rsi, [r12 + r13]
	add rsi, 80
	mov edx, 16
	lea rdi, [rbp - 96]
	call memcpy_import
	movsxd rax, dword ptr [rbx + 3936]
	lea rsi, [r14 + 4*rax]
	add rsi, 16
	mov edx, 16
	lea rdi, [rbp - 80]
	call memcpy_import
	movsxd rax, dword ptr [rbx + 3936]
	lea rsi, [rbx + 4*rax]
	add rsi, 3824
	mov edx, 16
	lea rdi, [rbp - 64]
	call memcpy_import
	movaps xmm0, xmmword ptr [rbp - 112]
	movaps xmm1, xmmword ptr [rbp - 96]
	subps xmm1, xmm0
	mulps xmm1, xmmword ptr [rbp - 208]
	addps xmm1, xmm0
	movaps xmm0, xmmword ptr [rbp - 80]
	mulps xmm0, xmm1
	addps xmm0, xmmword ptr [rbp - 144]
	movaps xmmword ptr [rbp - 144], xmm0
	mulps xmm1, xmmword ptr [rbp - 64]
	addps xmm1, xmmword ptr [rbp - 160]
	movaps xmmword ptr [rbp - 160], xmm1
	lea rsi, [r12 + r13]
	add rsi, 32
	mov edx, 16
	lea rdi, [rbp - 112]
	call memcpy_import
	lea rsi, [r12 + r13]
	add rsi, 96
	mov edx, 16
	lea rdi, [rbp - 96]
	call memcpy_import
	movsxd rax, dword ptr [rbx + 3936]
	lea rsi, [r14 + 4*rax]
	add rsi, 32
	mov edx, 16
	lea rdi, [rbp - 80]
	call memcpy_import
	movsxd rax, dword ptr [rbx + 3936]
	lea rsi, [rbx + 4*rax]
	add rsi, 3840
	mov edx, 16
	lea rdi, [rbp - 64]
	call memcpy_import
	movaps xmm0, xmmword ptr [rbp - 112]
	movaps xmm1, xmmword ptr [rbp - 96]
	subps xmm1, xmm0
	mulps xmm1, xmmword ptr [rbp - 208]
	addps xmm1, xmm0
	movaps xmm0, xmmword ptr [rbp - 80]
	mulps xmm0, xmm1
	addps xmm0, xmmword ptr [rbp - 144]
	movaps xmmword ptr [rbp - 144], xmm0
	mulps xmm1, xmmword ptr [rbp - 64]
	addps xmm1, xmmword ptr [rbp - 160]
	movaps xmmword ptr [rbp - 160], xmm1
	lea rsi, [r12 + r13]
	add rsi, 48
	mov edx, 16
	lea rdi, [rbp - 112]
	call memcpy_import
	lea rsi, [r12 + r13]
	add rsi, 112
	lea r12, [rip + radio_and_sound_data_475530]
	mov edx, 16
	lea rdi, [rbp - 96]
	call memcpy_import
	movsxd rax, dword ptr [rbx + 3936]
	lea rsi, [r14 + 4*rax]
	add rsi, 48
	mov edx, 16
	lea rdi, [rbp - 80]
	call memcpy_import
	movsxd rax, dword ptr [rbx + 3936]
	lea rsi, [rbx + 4*rax]
	add rsi, 3856
	mov edx, 16
	lea rdi, [rbp - 64]
	call memcpy_import
	movss xmm14, dword ptr [rip + int_16c594]
	movaps xmm1, xmmword ptr [rbp - 112]
	movaps xmm0, xmmword ptr [rbp - 96]
	subps xmm0, xmm1
	mulps xmm0, xmmword ptr [rbp - 208]
	addps xmm0, xmm1
	movaps xmm1, xmmword ptr [rbp - 80]
	mulps xmm1, xmm0
	mulps xmm0, xmmword ptr [rbp - 64]
	addps xmm1, xmmword ptr [rbp - 144]
	cvtsi2ss xmm3, r15d
	addps xmm0, xmmword ptr [rbp - 160]
	movaps xmm4, xmmword ptr [rbp - 176]
	movaps xmm5, xmmword ptr [rbp - 128]
	movss xmm2, dword ptr [rbp - 120]
	movlhps xmm2, xmm5
	shufps xmm2, xmm5, 226
	shufps xmm3, xmm3, 0
	movss xmm5, dword ptr [rbp - 168]
	unpcklps xmm4, xmm5
	mulps xmm2, xmm3
	addps xmm2, xmm4
	movss xmm4, dword ptr [rbp - 116]
	movss xmm5, dword ptr [rbp - 124]
	unpcklps xmm5, xmm4
	movss xmm4, dword ptr [rbp - 164]
	movss xmm6, dword ptr [rbp - 172]
	unpcklps xmm6, xmm4
	mulps xmm5, xmm3
	addps xmm5, xmm6
	movaps xmm3, xmm0
	shufps xmm3, xmm0, 85
	addss xmm3, xmm0
	movaps xmm4, xmm0
	unpckhpd xmm4, xmm0
	addss xmm4, xmm3
	shufps xmm0, xmm0, 255
	addss xmm0, xmm4
	unpcklps xmm0, xmm0
	mulps xmm0, xmm5
	movaps xmm3, xmm1
	shufps xmm3, xmm1, 85
	addss xmm3, xmm1
	movaps xmm4, xmm1
	unpckhpd xmm4, xmm1
	addss xmm4, xmm3
	shufps xmm1, xmm1, 255
	addss xmm1, xmm4
	unpcklps xmm1, xmm1
	mulps xmm1, xmm2
	addps xmm1, xmm0
	movsd xmm0, qword ptr [r12 + 8*r15]
	addps xmm0, xmm1
	movlps qword ptr [r12 + 8*r15], xmm0
	movss xmm0, dword ptr [rbx + 3948]
	addss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbx + 3948], xmm0
	ucomiss xmm0, xmm14
	movss xmm1, dword ptr [rip + int_16c684]
	jb .L10c470
	.byte 0x66,0x90
.L10c840:
	addss xmm0, xmm1
	movss dword ptr [rbx + 3948], xmm0
	mov rdi, rbx
	call mix_one_channel_frame
	movss xmm1, dword ptr [rip + int_16c684]
	movss xmm14, dword ptr [rip + int_16c594]
	movss xmm0, dword ptr [rbx + 3948]
	ucomiss xmm0, xmm14
	jae .L10c840
	jmp .L10c470
.L10c878:
	mov al, 1
	movss xmm14, dword ptr [rip + int_16c594]
	jmp .L10c2fb
.L10c888:
	mov byte ptr [rip + radio_and_sound_byte_477530], 0
	xor ebx, ebx
	test al, 1
	je .L10c200
	test r15d, r15d
	je .L10c200
	lea eax, [r15 + r15]
	cmp eax, 1
	adc eax, 0
	cmp r15d, 4
	jae .L10c8bb
	xor ecx, ecx
	xor ebx, ebx
	jmp .L10ca6d
.L10c8bb:
	mov ecx, eax
	and ecx, 4088
	xor edx, edx
	movaps xmm3, xmmword ptr [rip + block_16c1e0]
	movaps xmm0, xmmword ptr [rip + radio_and_sound_block_16b690]
	movaps xmm12, xmmword ptr [rip + radio_and_sound_block_16b490]
	xorps xmm11, xmm11
	xorps xmm8, xmm8
	mov rsi, qword ptr [rbp - 184]
	movaps xmm9, xmmword ptr [rip + radio_and_sound_block_16bc50]
	movaps xmm10, xmmword ptr [rip + block_16c3c0]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L10c900:
	movaps xmm14, xmmword ptr [r12 + 4*rdx]
	movaps xmm7, xmmword ptr [r12 + 4*rdx + 16]
	movaps xmm2, xmmword ptr [rip + radio_and_sound_block_16c080]
	movaps xmm1, xmm2
	cmpltps xmm1, xmm14
	cmpltps xmm2, xmm7
	movaps xmm4, xmm14
	movaps xmm5, xmmword ptr [rip + radio_and_sound_block_16b480]
	cmpltps xmm4, xmm5
	orps xmm4, xmm1
	orps xmm11, xmm4
	movaps xmm1, xmm7
	cmpltps xmm1, xmm5
	orps xmm1, xmm2
	orps xmm8, xmm1
	movaps xmm6, xmm14
	xorps xmm6, xmm3
	movaps xmm1, xmm14
	cmpltps xmm1, xmm6
	movaps xmm13, xmm7
	xorps xmm13, xmm3
	movaps xmm2, xmm7
	cmpltps xmm2, xmm13
	maxps xmm6, xmm14
	maxps xmm13, xmm7
	movaps xmm15, xmm0
	cmpnltps xmm15, xmm6
	movaps xmm4, xmm0
	cmpnltps xmm4, xmm13
	movaps xmm5, xmmword ptr [rip + radio_and_sound_block_16b3d0]
	addps xmm6, xmm5
	addps xmm13, xmm5
	movaps xmm5, xmm6
	mulps xmm5, xmm9
	addps xmm6, xmm10
	divps xmm5, xmm6
	movaps xmm6, xmm13
	mulps xmm6, xmm9
	addps xmm13, xmm10
	divps xmm6, xmm13
	addps xmm5, xmm0
	movaps xmm13, xmm1
	andnps xmm13, xmm5
	xorps xmm5, xmm3
	andps xmm5, xmm1
	addps xmm6, xmm0
	orps xmm5, xmm13
	movaps xmm1, xmm2
	andnps xmm1, xmm6
	xorps xmm6, xmm3
	andps xmm6, xmm2
	orps xmm6, xmm1
	andps xmm14, xmm15
	andnps xmm15, xmm5
	orps xmm15, xmm14
	andps xmm7, xmm4
	andnps xmm4, xmm6
	orps xmm4, xmm7
	movaps xmm1, xmmword ptr [rip + radio_and_sound_block_16bda0]
	mulps xmm15, xmm1
	mulps xmm4, xmm1
	movaps xmm1, xmm15
	xorps xmm5, xmm5
	cmpltps xmm1, xmm5
	movaps xmm2, xmm4
	cmpltps xmm2, xmm5
	movaps xmm5, xmm12
	andps xmm5, xmm1
	movaps xmm6, xmmword ptr [rip + block_16c150]
	andnps xmm1, xmm6
	orps xmm1, xmm5
	movaps xmm5, xmm12
	andps xmm5, xmm2
	andnps xmm2, xmm6
	orps xmm2, xmm5
	addps xmm1, xmm15
	addps xmm2, xmm4
	cvttps2dq xmm1, xmm1
	cvttps2dq xmm2, xmm2
	packssdw xmm1, xmm2
	movdqu xmmword ptr [rsi + 2*rdx], xmm1
	add rdx, 8
	cmp rcx, rdx
	jne .L10c900
	orps xmm8, xmm11
	pslld xmm8, 31
	movmskps edx, xmm8
	test edx, edx
	setne bl
	cmp rcx, rax
	movss xmm14, dword ptr [rip + int_16c594]
	je .L10c200
.L10ca6d:
	mov rdx, qword ptr [rbp - 184]
	lea rdx, [rdx + 2*rcx]
	lea esi, [4*rcx]
	sub rax, rcx
	xor ecx, ecx
	movss xmm0, dword ptr [rip + radio_and_sound_int_16c7b4]
	movss xmm1, dword ptr [rip + int_16c570]
	movaps xmm2, xmmword ptr [rip + block_16c1e0]
	movss xmm3, dword ptr [rip + int_16c6e8]
	movss xmm4, dword ptr [rip + radio_and_sound_int_16c6a4]
	movss xmm5, dword ptr [rip + radio_and_sound_int_16c9d4]
	xorps xmm6, xmm6
	movss xmm7, dword ptr [rip + radio_and_sound_int_16ca0c]
	lea rdi, [rip + data_16d108]
	movss xmm8, dword ptr [rip + radio_and_sound_int_16c9b8]
	movss xmm9, dword ptr [rip + int_16c638]
	jmp .L10cb38
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L10cae0:
	movaps xmm12, xmm1
	cmpltps xmm12, xmm11
	cmpltps xmm11, xmm0
	orps xmm11, xmm12
	movd r8d, xmm11
	or bl, r8b
	mulss xmm10, xmm7
	xor r8d, r8d
	ucomiss xmm6, xmm10
	seta r8b
	addss xmm10, dword ptr [rdi + 4*r8]
	movaps xmm11, xmm8
	maxss xmm11, xmm10
	movaps xmm10, xmm9
	minss xmm10, xmm11
	cvttss2si r8d, xmm10
	mov word ptr [rdx + 2*rcx], r8w
	inc rcx
	cmp rax, rcx
	je .L10c200
.L10cb38:
	lea r8, [rsi + 4*rcx]
	movss xmm11, dword ptr [r12 + r8]
	movaps xmm12, xmm11
	xorps xmm12, xmm2
	maxss xmm12, xmm11
	ucomiss xmm12, xmm3
	movaps xmm10, xmm11
	jbe .L10cae0
	addss xmm12, xmm4
	movaps xmm10, xmm12
	mulss xmm10, xmm5
	addss xmm12, xmm14
	divss xmm10, xmm12
	addss xmm10, xmm3
	movaps xmm12, xmm11
	cmpltss xmm12, xmm6
	movaps xmm13, xmm12
	andnps xmm13, xmm10
	xorps xmm10, xmm2
	andps xmm10, xmm12
	orps xmm10, xmm13
	jmp .L10cae0
.L10cb99:
	xor ebx, ebx
	jmp .L10c200
	.size mix_sound_block, . - mix_sound_block
.endif

// Finds the format and data chunks of a RIFF WAVE file in memory.
.ifndef FROM_C_parse_wav_file
	.section .text.parse_wav_file,"ax",@progbits
	.globl parse_wav_file
	.type parse_wav_file,@function
parse_wav_file:
	xor r9d, r9d
	test rdi, rdi
	je .L10cbf8
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 96], rdx
	mov qword ptr [rbp - 104], rcx
	mov qword ptr [rbp - 112], r8
	mov qword ptr [rbp - 56], rsi
	cmp rsi, 12
	jb .L10cbea
	lea rsi, [rip + aRiff]
	mov edx, 4
	mov rbx, rdi
	call memcmp
	test eax, eax
	je .L10cbfc
.L10cbe7:
	xor r9d, r9d
.L10cbea:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L10cbf8:
	mov eax, r9d
	ret
.L10cbfc:
	mov qword ptr [rbp - 80], rbx
	lea rdi, [rbx + 8]
	lea rsi, [rip + aWave]
	mov edx, 4
	call memcmp
	xor r9d, r9d
	test eax, eax
	jne .L10cbea
	cmp qword ptr [rbp - 56], 20
	mov rdx, qword ptr [rbp - 80]
	jb .L10cbea
	mov r13, qword ptr [rbp - 56]
	lea rax, [r13 - 8]
	mov qword ptr [rbp - 120], rax
	mov dword ptr [rbp - 48], 0
	mov r12d, 12
	xor r9d, r9d
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	mov qword ptr [rbp - 72], rax
	xor eax, eax
	mov qword ptr [rbp - 88], rax
	jmp .L10cc9e
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10cc60:
	lea eax, [rcx - 8]
	xor r9d, r9d
	test eax, 65511
	jne .L10cbea
	mov qword ptr [rbp - 64], rcx
.L10cc75:
	mov al, 1
	mov dword ptr [rbp - 48], eax
	mov r13, qword ptr [rbp - 56]
.L10cc7e:
	mov eax, ebx
	and eax, 1
	add r12, rbx
	lea rcx, [rax + r12]
	add rcx, 16
	add r12, rax
	add r12, 8
	cmp rcx, r13
	ja .L10cbe7
.L10cc9e:
	mov r15d, r9d
	lea r14, [rdx + r12]
	mov rbx, qword ptr [rbp - 120]
	sub rbx, r12
	lea rsi, [rdx + r12]
	add rsi, 4
	mov edx, 4
	lea rdi, [rbp - 44]
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	cmp rbx, rax
	cmovae rbx, rax
	mov edx, 4
	mov rdi, r14
	lea rsi, [rip + aFmt]
	call memcmp
	test eax, eax
	jne .L10cde0
	cmp rbx, 16
	jb .L10cde0
	lea rsi, [r14 + 8]
	mov edx, 2
	lea rdi, [rbp - 44]
	call memcpy_import
	movzx r13d, word ptr [rbp - 44]
	cmp rbx, 26
	jb .L10cd2d
	cmp r13w, -2
	jne .L10cd2d
	lea rsi, [r14 + 32]
	mov edx, 2
	lea rdi, [rbp - 44]
	call memcpy_import
	movzx r13d, word ptr [rbp - 44]
.L10cd2d:
	lea rsi, [r14 + 12]
	mov edx, 4
	lea rdi, [rbp - 44]
	call memcpy_import
	mov r15d, dword ptr [rbp - 44]
	lea rsi, [r14 + 10]
	mov edx, 2
	lea rdi, [rbp - 44]
	call memcpy_import
	movzx eax, word ptr [rbp - 44]
	mov qword ptr [rbp - 72], rax
	add r14, 22
	mov edx, 2
	lea rdi, [rbp - 44]
	mov rsi, r14
	call memcpy_import
	movzx eax, r13w
	or eax, 2
	cmp eax, 3
	jne .L10cbe7
	lea eax, [r15 - 100]
	xor r9d, r9d
	cmp eax, 383900
	ja .L10cbea
	mov rax, qword ptr [rbp - 72]
	dec eax
	cmp ax, 7
	mov rdx, qword ptr [rbp - 80]
	ja .L10cbea
	movzx ecx, word ptr [rbp - 44]
	cmp r13w, 3
	mov qword ptr [rbp - 88], r15
	jne .L10cc60
	cmp cx, 32
	jne .L10cbe7
	mov r9b, 1
	mov ax, 32
	mov qword ptr [rbp - 64], rax
	jmp .L10cc75
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10cde0:
	mov edx, 4
	mov rdi, r14
	lea rsi, [rip + aData]
	call memcmp
	test eax, eax
	je .L10ce04
	mov rdx, qword ptr [rbp - 80]
	mov r9d, r15d
	jmp .L10cc7e
.L10ce04:
	test byte ptr [rbp - 48], 1
	je .L10cbe7
	movzx ecx, word ptr [rbp - 64]
	mov eax, ecx
	shr eax, 3
	movzx esi, word ptr [rbp - 72]
	mov rdi, rsi
	imul rdi, rax
	mov eax, ebx
	xor edx, edx
	div edi
	mov rdx, qword ptr [rbp - 96]
	mov r8, qword ptr [rbp - 88]
	mov dword ptr [rdx], r8d
	mov word ptr [rdx + 4], si
	mov word ptr [rdx + 6], cx
	mov byte ptr [rdx + 8], r15b
	mov word ptr [rdx + 9], 0
	mov byte ptr [rdx + 11], 0
	add r14, 8
	mov rcx, qword ptr [rbp - 104]
	mov qword ptr [rcx], r14
	mov rcx, qword ptr [rbp - 112]
	mov dword ptr [rcx], eax
	cmp rdi, rbx
	setbe r9b
	jmp .L10cbea
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size parse_wav_file, . - parse_wav_file
.endif

// Resamples one channel, handles loops and buffer ends and applies the filter.
.ifndef FROM_C_mix_one_channel_frame
	.section .text.mix_one_channel_frame,"ax",@progbits
	.globl mix_one_channel_frame
	.type mix_one_channel_frame,@function
mix_one_channel_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov eax, dword ptr [rdi + 3132]
	test eax, eax
	je .L10d15c
	movsxd rcx, dword ptr [rbx + 3128]
	cmp byte ptr [rbx + 3144], 0
	lea rdi, [rcx + 2*rcx]
	je .L10ceb5
	mov r13d, dword ptr [rbx + 3136]
	mov edx, dword ptr [rbx + 3140]
	jmp .L10ceda
.L10ceb5:
	mov byte ptr [rbx + 3144], 1
	mov dword ptr [rbx + 3136], 0
	mov rdx, rdi
	shl rdx, 4
	mov edx, dword ptr [rbx + rdx + 80]
	mov dword ptr [rbx + 3140], edx
	xor r13d, r13d
.L10ceda:
	shl rdi, 4
	mov esi, dword ptr [rbx + rdi + 72]
	mov r8d, dword ptr [rbx + rdi + 76]
	test r8d, r8d
	jne .L10cef4
	mov r8d, dword ptr [rbx + rdi + 68]
	sub r8d, esi
.L10cef4:
	test edx, edx
	je .L10cf1b
	add r8d, esi
	cmp r8d, esi
	jbe .L10cf1b
	cmp r13d, r8d
	jb .L10cf1b
	mov dword ptr [rbx + 3136], esi
	cmp edx, -1
	je .L10cf18
	dec edx
	mov dword ptr [rbx + 3140], edx
.L10cf18:
	mov r13d, esi
.L10cf1b:
	cmp r13d, dword ptr [rbx + rdi + 68]
	jb .L10d071
	mov esi, dword ptr [rbx + 3668]
	mov edx, dword ptr [rbx + 3664]
	cmp esi, 63
	jg .L10cf66
	mov r8, qword ptr [rbx + rdi + 88]
	mov r9d, edx
	add r9d, esi
	lea r10d, [rdx + rsi + 63]
	lea esi, [rsi + 1]
	mov dword ptr [rbx + 3668], esi
	cmovns r10d, r9d
	and r10d, -64
	sub r9d, r10d
	movsxd r9, r9d
	mov qword ptr [rbx + 8*r9 + 3152], r8
.L10cf66:
	cmp byte ptr [rbx + rdi + 96], 0
	je .L10cf78
	mov qword ptr [rbx + 3672], 0
.L10cf78:
	lea edi, [rcx + 1]
	lea r8d, [rcx + 64]
	test edi, edi
	cmovns r8d, edi
	and r8d, -64
	neg r8d
	lea edi, [rcx + r8]
	inc edi
	mov dword ptr [rbx + 3128], edi
	mov ecx, eax
	dec ecx
	mov dword ptr [rbx + 3132], ecx
	mov byte ptr [rbx + 3144], 0
	je .L10d15c
	add eax, -2
	jmp .L10cfee
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10cfc0:
	lea ecx, [rdi + 1]
	lea r9d, [rdi + 64]
	test ecx, ecx
	cmovns r9d, ecx
	and r9d, -64
	neg r9d
	add edi, r9d
	inc edi
	mov dword ptr [rbx + 3128], edi
	mov dword ptr [rbx + 3132], eax
	add eax, -1
	jae .L10d144
.L10cfee:
	movsxd rcx, edi
	lea r9, [rcx + 2*rcx]
	shl r9, 4
	mov r8d, dword ptr [rbx + r9 + 80]
	cmp dword ptr [rbx + r9 + 68], 0
	jne .L10d056
	cmp esi, 63
	jg .L10d03a
	mov rcx, qword ptr [rbx + r9 + 88]
	mov r10d, edx
	add r10d, esi
	lea r11d, [rdx + rsi + 63]
	lea esi, [rsi + 1]
	mov dword ptr [rbx + 3668], esi
	cmovns r11d, r10d
	and r11d, -64
	sub r10d, r11d
	movsxd r10, r10d
	mov qword ptr [rbx + 8*r10 + 3152], rcx
.L10d03a:
	cmp byte ptr [rbx + r9 + 96], 0
	je .L10cfc0
	mov qword ptr [rbx + 3672], 0
	jmp .L10cfc0
.L10d056:
	mov byte ptr [rbx + 3144], 1
	mov dword ptr [rbx + 3136], 0
	mov dword ptr [rbx + 3140], r8d
	xor r13d, r13d
.L10d071:
	lea rsi, [rbx + 4]
	lea rax, [rcx + 2*rcx]
	shl rax, 4
	lea ecx, [r13 + 1]
	add r13d, dword ptr [rbx + rax + 64]
	mov dword ptr [rbx + 3136], ecx
	movzx r14d, word ptr [rbx + 10]
	shr r14d, 3
	movzx ecx, word ptr [rbx + 8]
	mov r15, qword ptr [rbx + rax + 56]
	imul r13, rcx
	mov r12, r13
	imul r12, r14
	add r12, r15
	mov rdi, r12
	mov qword ptr [rbp - 56], rsi
	call read_sample_as_float
	cmp word ptr [rbx + 8], 1
	jne .L10d0cb
	shufps xmm0, xmm0, 0
	movaps xmm6, xmm0
	jmp .L10d24c
.L10d0cb:
	lea rdi, [r12 + r14]
	mov rsi, qword ptr [rbp - 56]
	movaps xmmword ptr [rbp - 96], xmm0
	call read_sample_as_float
	movaps xmm1, xmmword ptr [rbp - 96]
	movaps xmm6, xmm0
	movlhps xmm6, xmm1
	shufps xmm6, xmm1, 226
	movzx eax, word ptr [rbx + 8]
	cmp ax, 3
	jb .L10d24c
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 80], xmm6
	lea rdi, [r12 + 2*r14]
	mov rsi, qword ptr [rbp - 56]
	mov word ptr [rbp - 42], ax
	call read_sample_as_float
	movaps xmm1, xmmword ptr [rbp - 96]
	mulss xmm0, dword ptr [rip + radio_and_sound_int_16c718]
	addss xmm1, xmm0
	cmp word ptr [rbp - 42], 4
	je .L10d17a
	movaps xmm6, xmmword ptr [rbp - 112]
	addss xmm6, xmm0
	movlhps xmm6, xmm1
	shufps xmm6, xmmword ptr [rbp - 80], 226
	cmp word ptr [rbx + 8], 4
	jae .L10d18d
	jmp .L10d24c
.L10d144:
	mov byte ptr [rbx + 3144], 0
	mov dword ptr [rbx + 3136], 0
	mov dword ptr [rbx + 3140], r8d
.L10d15c:
	mov eax, dword ptr [rbx + 3944]
	xorps xmm6, xmm6
	test eax, eax
	je .L10d403
	dec eax
	mov dword ptr [rbx + 3944], eax
	jmp .L10d403
.L10d17a:
	movaps xmm6, xmmword ptr [rbp - 80]
	movss xmm6, xmm1
	cmp word ptr [rbx + 8], 4
	jb .L10d24c
.L10d18d:
	jne .L10d1ce
	lea rax, [r14 + 2*r14]
	add r12, rax
	mov rdi, r12
	mov rsi, qword ptr [rbp - 56]
	movaps xmmword ptr [rbp - 80], xmm6
	call read_sample_as_float
	mulss xmm0, dword ptr [rip + radio_and_sound_int_16c718]
	movaps xmm2, xmmword ptr [rbp - 80]
	movaps xmm1, xmm2
	shufps xmm1, xmm2, 85
	addss xmm1, xmm0
	movlhps xmm1, xmm2
	shufps xmm1, xmm2, 226
	cmp word ptr [rbx + 8], 5
	movaps xmm6, xmm1
	jb .L10d24c
.L10d1ce:
	add r13, 4
	imul r13, r14
	add r15, r13
	mov r12d, 4
	movaps xmm0, xmm6
	jmp .L10d202
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10d1f0:
	movzx eax, word ptr [rbx + 8]
	inc r12
	add r15, r14
	movaps xmm0, xmm6
	cmp r12, rax
	jae .L10d24c
.L10d202:
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 80], xmm6
	mov rdi, r15
	mov rsi, qword ptr [rbp - 56]
	call read_sample_as_float
	movaps xmm6, xmmword ptr [rbp - 80]
	mulss xmm0, dword ptr [rip + radio_and_sound_int_16c718]
	addss xmm6, xmm0
	movaps xmm1, xmm6
	test r12b, 1
	je .L10d233
	movaps xmm1, xmmword ptr [rbp - 96]
.L10d233:
	je .L10d1f0
	movaps xmm2, xmm1
	shufps xmm2, xmm1, 85
	addss xmm0, xmm2
	movlhps xmm0, xmm1
	shufps xmm0, xmm1, 226
	movaps xmm6, xmm0
	jmp .L10d1f0
.L10d24c:
	inc qword ptr [rbx + 3672]
	cmp byte ptr [rbx + 3964], 0
	je .L10d3f9
	movss xmm1, dword ptr [rbx + 3956]
	movss xmm5, dword ptr [rbx + 3976]
	movaps xmm2, xmm1
	mulss xmm2, xmm5
	addss xmm2, dword ptr [rbx + 3968]
	movss dword ptr [rbx + 3968], xmm2
	movaps xmm4, xmm6
	subss xmm4, xmm2
	movss xmm3, dword ptr [rbx + 3960]
	movaps xmm0, xmmword ptr [rip + block_16c1e0]
	xorps xmm0, xmm3
	mulss xmm3, xmm5
	subss xmm4, xmm3
	movaps xmm3, xmm1
	mulss xmm3, xmm4
	addss xmm3, xmm5
	movss dword ptr [rbx + 3976], xmm3
	mov eax, dword ptr [rbx + 3952]
	test eax, eax
	je .L10d362
	cmp eax, 2
	je .L10d31b
	cmp eax, 1
	jne .L10d3a9
	movss xmm2, dword ptr [rbx + 3980]
	movaps xmm4, xmm1
	mulss xmm4, xmm2
	addss xmm4, dword ptr [rbx + 3972]
	shufps xmm6, xmm6, 85
	movss dword ptr [rbx + 3972], xmm4
	subss xmm6, xmm4
	mulss xmm0, xmm2
	addss xmm0, xmm6
	mulss xmm0, xmm1
	addss xmm0, xmm2
	movss dword ptr [rbx + 3980], xmm0
	jmp .L10d3f3
.L10d31b:
	shufps xmm6, xmm6, 85
	movss xmm2, dword ptr [rbx + 3980]
	movaps xmm3, xmm1
	mulss xmm3, xmm2
	addss xmm3, dword ptr [rbx + 3972]
	movss dword ptr [rbx + 3972], xmm3
	subss xmm6, xmm3
	mulss xmm0, xmm2
	addss xmm0, xmm6
	mulss xmm1, xmm0
	addss xmm1, xmm2
	movss dword ptr [rbx + 3980], xmm1
	movaps xmm3, xmm4
	jmp .L10d3f3
.L10d362:
	shufps xmm6, xmm6, 85
	movss xmm3, dword ptr [rbx + 3980]
	movaps xmm4, xmm1
	mulss xmm4, xmm3
	addss xmm4, dword ptr [rbx + 3972]
	movss dword ptr [rbx + 3972], xmm4
	subss xmm6, xmm4
	mulss xmm0, xmm3
	addss xmm0, xmm6
	mulss xmm0, xmm1
	addss xmm0, xmm3
	movss dword ptr [rbx + 3980], xmm0
	movaps xmm3, xmm2
	movaps xmm0, xmm4
	jmp .L10d3f3
.L10d3a9:
	addss xmm2, xmm4
	shufps xmm6, xmm6, 85
	movss xmm3, dword ptr [rbx + 3980]
	movaps xmm4, xmm1
	mulss xmm4, xmm3
	addss xmm4, dword ptr [rbx + 3972]
	movss dword ptr [rbx + 3972], xmm4
	subss xmm6, xmm4
	mulss xmm0, xmm3
	addss xmm0, xmm6
	mulss xmm1, xmm0
	addss xmm1, xmm3
	movss dword ptr [rbx + 3980], xmm1
	addss xmm0, xmm4
	movaps xmm3, xmm2
.L10d3f3:
	unpcklps xmm3, xmm0
	movaps xmm6, xmm3
.L10d3f9:
	mov dword ptr [rbx + 3944], 15
.L10d403:
	movsxd rax, dword ptr [rbx + 3936]
	movss dword ptr [rbx + 4*rax + 3744], xmm6
	movss dword ptr [rbx + 4*rax + 3680], xmm6
	shufps xmm6, xmm6, 85
	movss dword ptr [rbx + 4*rax + 3872], xmm6
	movss dword ptr [rbx + 4*rax + 3808], xmm6
	lea ecx, [rax + 1]
	lea edx, [rax + 16]
	test ecx, ecx
	cmovns edx, ecx
	and edx, -16
	neg edx
	add eax, edx
	inc eax
	mov dword ptr [rbx + 3936], eax
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size mix_one_channel_frame, . - mix_one_channel_frame
.endif

// Converts one 8, 16, 24 or 32-bit sample to a float.
.ifndef FROM_C_read_sample_as_float
	.section .text.read_sample_as_float,"ax",@progbits
	.globl read_sample_as_float
	.type read_sample_as_float,@function
read_sample_as_float:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rdi
	cmp byte ptr [rsi + 8], 0
	je .L10d4ac
	lea rdi, [rbp - 8]
	mov edx, 4
	mov rsi, rax
	call memcpy_import
	movss xmm1, dword ptr [rbp - 8]
	movss xmm2, dword ptr [rip + radio_and_sound_int_16c7b8]
	cmpltss xmm2, xmm1
	movaps xmm0, xmm1
	cmpltss xmm0, dword ptr [rip + int_16c5f8]
	andps xmm0, xmm1
	andps xmm0, xmm2
.L10d4a6:
	add rsp, 16
	pop rbp
	ret
.L10d4ac:
	movzx ecx, word ptr [rsi + 6]
	cmp ecx, 24
	je .L10d4f6
	cmp ecx, 16
	je .L10d4d3
	cmp ecx, 8
	jne .L10d516
	movzx eax, byte ptr [rax]
	add eax, -128
	cvtsi2ss xmm0, eax
	mulss xmm0, dword ptr [rip + radio_and_sound_int_16c5c0]
	jmp .L10d4a6
.L10d4d3:
	lea rdi, [rbp - 2]
	mov edx, 2
	mov rsi, rax
	call memcpy_import
	movsx eax, word ptr [rbp - 2]
	cvtsi2ss xmm0, eax
	mulss xmm0, dword ptr [rip + radio_and_sound_int_16c6a8]
	jmp .L10d4a6
.L10d4f6:
	movzx ecx, word ptr [rax]
	shl ecx, 8
	movzx eax, byte ptr [rax + 2]
	shl eax, 24
	or eax, ecx
	sar eax, 8
	cvtsi2ss xmm0, eax
	mulss xmm0, dword ptr [rip + radio_and_sound_int_16c71c]
	jmp .L10d4a6
.L10d516:
	lea rdi, [rbp - 12]
	mov edx, 4
	mov rsi, rax
	call memcpy_import
	cvtsi2ss xmm0, dword ptr [rbp - 12]
	mulss xmm0, dword ptr [rip + radio_and_sound_int_16c8c8]
	jmp .L10d4a6
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_sample_as_float, . - read_sample_as_float
.endif

// Opens the console's audio output and starts the mixing thread unless switched off.
.ifndef FROM_C_open_sound_output
	.section .text.open_sound_output,"ax",@progbits
	.globl open_sound_output
	.type open_sound_output,@function
open_sound_output:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	mov eax, dword ptr [rip + radio_and_sound_int_477540]
	test eax, eax
	je .L10d563
	cmp eax, 1
	sete bl
	jmp .L10d6c7
.L10d563:
	cmp edi, 2
	jne .L10d585
	lea rdi, [rip + aSoundSwitchedO]
	call write_log_line
	mov dword ptr [rip + radio_and_sound_int_477540], 2
	xor ebx, ebx
	jmp .L10d6c7
.L10d585:
	mov rax, qword ptr [GAME_A7EA508]
	lea rcx, [rax - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .L10d68c
	movabs rcx, 140737488289792
	mov rdx, -65536
	mov rsi, qword ptr [GAME_A7EA510]
	add rsi, rdx
	cmp rsi, rcx
	jae .L10d68c
	add rdx, qword ptr [GAME_A7EA958]
	cmp rdx, rcx
	jae .L10d68c
	mov rdx, -65536
	mov rsi, qword ptr [GAME_A7EA980]
	add rsi, rdx
	cmp rsi, rcx
	jae .L10d68c
	add rdx, qword ptr [GAME_A7EA628]
	cmp rdx, rcx
	jae .L10d68c
	mov dword ptr [rip + radio_and_sound_int_477544], edi
	mov r14d, edi
	test edi, edi
	jne .L10d63e
	mov edi, 255
	xor esi, esi
	xor edx, edx
	mov ecx, 256
	mov r8d, 48000
	mov r9d, 1
	call rax
	mov dword ptr [rip + radio_and_sound_int_477548], eax
	test eax, eax
	js .L10d73f
.L10d63e:
	mov qword ptr [rbp - 24], 0
	lea rdx, [rip + run_sound_mixer_thread]
	lea r8, [rip + aModSound]
	lea rdi, [rbp - 24]
	xor esi, esi
	xor ecx, ecx
	call qword ptr [GAME_A7EA958]
	test eax, eax
	sete bl
	je .L10d6d5
	lea rdx, [rip + aSoundS08xTheMo]
	lea rcx, [rip + aNoThread]
	lea r14, [rbp - 144]
	mov esi, 120
	mov rdi, r14
	mov r8d, eax
	jmp .L10d6ae
.L10d68c:
	lea rdx, [rip + aSoundS08xTheMo]
	lea rcx, [rip + aAFunctionOfThe]
	xor ebx, ebx
	lea r14, [rbp - 144]
	mov esi, 120
	mov rdi, r14
	xor r8d, r8d
.L10d6ae:
	xor eax, eax
	call measure_text_length_import
	mov rdi, r14
	call write_log_line
	mov dword ptr [rip + radio_and_sound_int_477540], 2
.L10d6c7:
	mov eax, ebx
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	ret
.L10d6d5:
	mov rdi, qword ptr [rbp - 24]
	mov esi, 500
	call qword ptr [GAME_A7EA980]
	test r14d, r14d
	mov dword ptr [rip + radio_and_sound_int_477540], 1
	lea rax, [rip + aOpen]
	lea rcx, [rip + aOnlyCountedNot]
	cmove rcx, rax
	mov r8d, dword ptr [rip + radio_and_sound_int_477548]
	mov dword ptr [rsp], 256
	lea rdx, [rip + aSoundSOutputXD]
	lea r14, [rbp - 144]
	mov esi, 120
	mov rdi, r14
	mov r9d, 48000
	xor eax, eax
	call measure_text_length_import
	mov rdi, r14
	call write_log_line
	jmp .L10d6c7
.L10d73f:
	lea rdi, [rip + aTheConsoleGive_0]
	mov esi, eax
	call disable_sound_output
	xor ebx, ebx
	jmp .L10d6c7
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size open_sound_output, . - open_sound_output
.endif

// Logs a sound error and marks the sound as off.
.ifndef FROM_C_disable_sound_output
	.section .text.disable_sound_output,"ax",@progbits
	.globl disable_sound_output
	.type disable_sound_output,@function
disable_sound_output:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 120
	mov r8d, esi
	mov rcx, rdi
	lea rdx, [rip + aSoundS08xTheMo]
	lea rbx, [rbp - 128]
	mov esi, 120
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rdi, rbx
	call write_log_line
	mov dword ptr [rip + radio_and_sound_int_477540], 2
	add rsp, 120
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size disable_sound_output, . - disable_sound_output
.endif

// Endlessly mixes blocks and sends them to the console's audio output.
.ifndef FROM_C_run_sound_mixer_thread
	.section .text.run_sound_mixer_thread,"ax",@progbits
	.globl run_sound_mixer_thread
	.type run_sound_mixer_thread,@function
run_sound_mixer_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor r15d, r15d
	lea r12, [rip + radio_and_sound_data_477580]
	xor r13d, r13d
	jmp .L10d7e6
	nop dword ptr [rax]
.L10d7d0:
	mov edi, 5333
	call qword ptr [GAME_A7EA628]
	mov eax, r13d
.L10d7df:
	xor r15d, 1
	mov r13d, eax
.L10d7e6:
	mov r14d, r15d
	shl r14, 10
	add r14, r12
	mov rdi, r14
	mov esi, 256
	call mix_sound_block
	test al, al
	je .L10d808
	lock
	inc dword ptr [rip + radio_and_sound_int_477558]
.L10d808:
	xor ebx, ebx
	cmp dword ptr [rip + radio_and_sound_int_477544], 0
	jne .L10d82e
	mov edi, dword ptr [rip + radio_and_sound_int_477548]
	mov rsi, r14
	call qword ptr [GAME_A7EA510]
	mov ebx, eax
	cmp dword ptr [rip + radio_and_sound_int_477544], 0
	je .L10d83a
.L10d82e:
	mov edi, 5333
	call qword ptr [GAME_A7EA628]
.L10d83a:
	lock
	inc dword ptr [rip + radio_and_sound_int_47755c]
	xor eax, eax
	test ebx, ebx
	jns .L10d7df
	mov dword ptr [rip + radio_and_sound_int_477554], ebx
	lock
	inc dword ptr [rip + radio_and_sound_int_47754c]
	inc r13d
	cmp r13d, 50
	jne .L10d7d0
	mov dword ptr [rip + radio_and_sound_int_477544], 1
	jmp .L10d7d0
	.size run_sound_mixer_thread, . - run_sound_mixer_thread
.endif

// Calls the statistics report only when sound is running.
.ifndef FROM_C_report_sound_statistics
	.section .text.report_sound_statistics,"ax",@progbits
	.globl report_sound_statistics
	.type report_sound_statistics,@function
report_sound_statistics:
	cmp dword ptr [rip + radio_and_sound_int_477540], 1
	jne inside_10d92f
	.size report_sound_statistics, . - report_sound_statistics
.endif

// Logs once a refused block and once the block counters.
.ifndef FROM_C_log_sound_statistics_once
	.section .text.log_sound_statistics_once,"ax",@progbits
	.globl log_sound_statistics_once
	.type log_sound_statistics_once,@function
log_sound_statistics_once:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 128
	mov ebx, dword ptr [rip + radio_and_sound_int_47754c]
	mov eax, dword ptr [rip + radio_and_sound_int_477550]
	test ebx, ebx
	je .L10d8dc
	mov ecx, eax
	and ecx, 1
	jne .L10d8dc
	or eax, 1
	mov dword ptr [rip + radio_and_sound_int_477550], eax
	mov ecx, dword ptr [rip + radio_and_sound_int_477554]
	lea rdx, [rip + aSoundTheConsol]
	lea r14, [rbp - 144]
	mov esi, 120
	mov rdi, r14
	xor eax, eax
	call measure_text_length_import
	mov rdi, r14
	call write_log_line
	mov eax, dword ptr [rip + radio_and_sound_int_477550]
.L10d8dc:
	test al, 2
	jne .L10d924
	mov r8d, dword ptr [rip + radio_and_sound_int_477558]
	cmp r8d, 100
	jb .L10d924
	or eax, 2
	mov dword ptr [rip + radio_and_sound_int_477550], eax
	mov ecx, dword ptr [rip + radio_and_sound_int_47755c]
	lea rdx, [rip + aSoundUBlocksUW]
	lea r14, [rbp - 144]
	mov esi, 120
	mov rdi, r14
	mov r9d, ebx
	xor eax, eax
	call measure_text_length_import
	mov rdi, r14
	call write_log_line
.L10d924:
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	.globl inside_10d92f
inside_10d92f:
	ret
	.size log_sound_statistics_once, . - log_sound_statistics_once
.endif
