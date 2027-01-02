// The exact code of menu/helper_requests.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Returns the loader's shared file request block when its magic is present.
.ifndef FROM_C_get_loader_file_channel
	.section .text.get_loader_file_channel,"ax",@progbits
	.globl get_loader_file_channel
	.type get_loader_file_channel,@function
get_loader_file_channel:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	xor eax, eax
	test rcx, rcx
	je .Lfea11
	add rcx, 64592
	je .Lfea11
	mov edx, dword ptr [rcx]
	xor eax, eax
	cmp edx, 826691400
	cmove rax, rcx
.Lfea11:
	ret
	.size get_loader_file_channel, . - get_loader_file_channel
.endif

// Fills the loader request for reading or writing the outfit presets.
.ifndef FROM_C_post_outfit_file_request
	.section .text.post_outfit_file_request,"ax",@progbits
	.globl post_outfit_file_request
	.type post_outfit_file_request,@function
post_outfit_file_request:
	mov dword ptr [rdi + 4], esi
	mov rax, qword ptr [rip + outfit_config_data]
	mov qword ptr [rdi + 16], rax
	mov dword ptr [rdi + 24], 16384
	mov dword ptr [rdi + 28], edx
	mov eax, dword ptr [rdi + 8]
	or eax, 1
	inc eax
	mov dword ptr [rdi + 8], eax
	mov dword ptr [rip + outfit_file_request], esi
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
	mov dword ptr [rip + int_2e2674], eax
	ret
	.size post_outfit_file_request, . - post_outfit_file_request
.endif

// Returns a second loader shared block when its magic is present.
.ifndef FROM_C_get_old_loader_block
	.section .text.get_old_loader_block,"ax",@progbits
	.globl get_old_loader_block
	.type get_old_loader_block,@function
get_old_loader_block:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	xor eax, eax
	test rcx, rcx
	je .Lfea76
	add rcx, 63488
	je .Lfea76
	mov edx, dword ptr [rcx]
	xor eax, eax
	cmp edx, 827345992
	cmove rax, rcx
.Lfea76:
	ret
	.size get_old_loader_block, . - get_old_loader_block
.endif

// Returns the large buffer shared with the loader, allocating it once.
.ifndef FROM_C_get_shared_file_buffer
	.section .text.get_shared_file_buffer,"ax",@progbits
	.globl get_shared_file_buffer
	.type get_shared_file_buffer,@function
get_shared_file_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movabs rax, 627065227008
	mov rbx, qword ptr [rax]
	mov r14, qword ptr [rip + language_file_buffer]
	test r14, r14
	jne .L106fcb
	mov rdi, rbx
	movabs r12, 3553139204607197184
	call is_valid_pointer
	mov r15d, eax
	test eax, eax
	je .L106fa0
	cmp qword ptr [rbx + 24], r12
	jne .L106fa0
	mov r14, qword ptr [rbx + 16]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L106fa0
	mov qword ptr [rip + language_file_buffer], r14
	test r14, r14
	jne .L106fcb
.L106fa0:
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov edi, 2113536
	call rax
	mov r14, rax
	mov qword ptr [rip + language_file_buffer], rax
	test rax, rax
	je .L106fcb
	test r15d, r15d
	je .L106fcb
	mov qword ptr [rbx + 16], r14
	mov qword ptr [rbx + 24], r12
.L106fcb:
	mov rax, r14
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_shared_file_buffer, . - get_shared_file_buffer
.endif

// Posts a new file request to the loader when the channel is idle.
.ifndef FROM_C_send_loader_file_request
	.section .text.send_loader_file_request,"ax",@progbits
	.globl send_loader_file_request
	.type send_loader_file_request,@function
send_loader_file_request:
	xor eax, eax
	cmp dword ptr [rip + outfit_file_request], 0
	je .L106fe3
.L106fe2:
	ret
.L106fe3:
	mov r10d, dword ptr [rsi + 8]
	cmp r10d, dword ptr [rsi + 12]
	jne .L106fe2
	mov dword ptr [rcx], 826753356
	mov dword ptr [rsi + 4], edx
	mov qword ptr [rsi + 16], rcx
	mov dword ptr [rsi + 24], r8d
	mov dword ptr [rsi + 28], r9d
	mov dword ptr [rdi + 8], edx
	mov qword ptr [rdi + 16], rcx
	mov eax, dword ptr [rsi + 8]
	or eax, 1
	inc eax
	mov dword ptr [rdi], eax
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdi + 4], ecx
	mov dword ptr [rsi + 8], eax
	push 1
	pop rax
	ret
	.size send_loader_file_request, . - send_loader_file_request
.endif

// Returns done, pending or failed for a loader request and its result size.
.ifndef FROM_C_poll_loader_file_reply
	.section .text.poll_loader_file_reply,"ax",@progbits
	.globl poll_loader_file_reply
	.type poll_loader_file_reply,@function
poll_loader_file_reply:
	mov eax, dword ptr [rsi + 12]
	cmp eax, dword ptr [rdi]
	mov r8d, dword ptr [rsi + 8]
	jne .L107053
	cmp r8d, eax
	jne .L10705c
	mov eax, dword ptr [rsi + 4]
	cmp eax, dword ptr [rdi + 8]
	jne .L10705c
	mov rax, qword ptr [rsi + 16]
	cmp rax, qword ptr [rdi + 16]
	jne .L10705c
	mov eax, dword ptr [rsi + 32]
	mov dword ptr [rdx], eax
	mov eax, dword ptr [rsi + 28]
	mov dword ptr [rcx], eax
	push 1
	jmp .L10705a
.L107053:
	cmp r8d, eax
	jne .L10705f
	push -1
.L10705a:
	pop rax
	ret
.L10705c:
	mov eax, dword ptr [rsi + 8]
.L10705f:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rdi + 4]
	xor ecx, ecx
	cmp eax, 301
	setb cl
	lea eax, [rcx + rcx - 2]
	ret
	.size poll_loader_file_reply, . - poll_loader_file_reply
.endif

// Unsure: pushes a small code into an eight entry ring in shared memory.
.ifndef FROM_C_post_sound_or_event_code
	.section .text.post_sound_or_event_code,"ax",@progbits
	.globl post_sound_or_event_code
	.type post_sound_or_event_code,@function
post_sound_or_event_code:
	mov rax, qword ptr [rip + shared_helper_state]
	test rax, rax
	je .L107088
	mov ecx, dword ptr [rax + 8]
	jmp .L10708a
.L107088:
	xor ecx, ecx
.L10708a:
	lea edx, [rdi - 1]
	cmp edx, 2
	ja .L107098
	mov dword ptr [rip + int_2e0ccc], edi
.L107098:
	test rax, rax
	je .L1070b1
	test edi, edi
	je .L1070b0
	mov edx, ecx
	inc ecx
	and edx, 7
	mov byte ptr [rax + rdx + 16], dil
	mov dword ptr [rax + 8], ecx
.L1070b0:
	ret
.L1070b1:
	mov dword ptr [rip + int_2e3acc], edi
	ret
	.size post_sound_or_event_code, . - post_sound_or_event_code
.endif

// Maps a page id to a setting group number.
.ifndef FROM_C_get_helper_setting_index
	.section .text.get_helper_setting_index,"ax",@progbits
	.globl get_helper_setting_index
	.type get_helper_setting_index,@function
get_helper_setting_index:
	cmp edi, 147
	jne .L1b550b
	push 8
	pop rax
	ret
.L1b550b:
	mov eax, edi
	lea ecx, [rax - 151]
	cmp ecx, 4
	ja .L1b551e
	add eax, 4294967148
	ret
.L1b551e:
	lea ecx, [rax - 170]
	cmp ecx, 4
	ja .L1b552f
	add eax, 4294967135
	ret
.L1b552f:
	add eax, 4294967152
	cmp eax, 3
	push 14
	pop rcx
	cmovb ecx, eax
	mov eax, ecx
	ret
	.size get_helper_setting_index, . - get_helper_setting_index
.endif

// Fills a row for a setting provided by the loader's helper.
.ifndef FROM_C_build_helper_setting_row
	.section .text.build_helper_setting_row,"ax",@progbits
	.globl build_helper_setting_row
	.type build_helper_setting_row,@function
build_helper_setting_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rcx
	mov rbx, rdx
	mov r12d, esi
	mov r15d, edi
	call get_helper_setting_index
	xor r14d, r14d
	cmp eax, 13
	ja .L1b60e6
	mov r13d, eax
	xor eax, eax
	cmp r15d, 153
	sete al
	cmp r15d, 147
	lea eax, [rax + 2*rax]
	push 1
	pop r14
	cmove eax, r14d
	cmp r12d, eax
	jae .L1b5f3b
	cmp r15d, 153
	lea rax, [rip + helper_requests_data_2309d0]
	lea rcx, [rip + helper_requests_data_230910]
	cmove rcx, rax
	mov eax, r12d
	imul rax, rax, 48
	vmovdqu ymm0, ymmword ptr [rcx + rax]
	vmovups ymm1, ymmword ptr [rcx + rax + 16]
	vmovups ymmword ptr [rbx + 16], ymm1
	vmovdqu ymmword ptr [rbx], ymm0
	jmp .L1b60e6
.L1b5f3b:
	mov rdi, qword ptr [rip + shared_helper_state]
	mov esi, r13d
	mov qword ptr [rbp - 48], rdi
	call get_weather_table_byte
	test eax, eax
	je .L1b5fdb
	xor eax, eax
	cmp r15d, 153
	setne al
	cmp r15d, 147
	lea eax, [rax + 2*rax - 3]
	push -1
	pop rdx
	cmovne edx, eax
	xor r15d, r15d
	mov esi, r13d
	add edx, r12d
	mov r12, qword ptr [rbp - 48]
	cmp edx, 56
	cmovae edx, r15d
	mov rdi, r12
	call get_cycle_entry_address
	vmovups ymm0, ymmword ptr [rax + 8]
	vmovups ymm1, ymmword ptr [rax + 40]
	vmovups ymm2, ymmword ptr [rax + 63]
	mov r9, qword ptr [rbp - 56]
	mov esi, 0
	vmovups ymmword ptr [r9 + 32], ymm1
	vmovups ymmword ptr [r9], ymm0
	vmovups ymmword ptr [r9 + 55], ymm2
	mov byte ptr [r9 + 87], r15b
	mov byte ptr [r9 + 43], r15b
	mov cl, byte ptr [rax]
	cmp cl, 1
	jne .L1b6038
	mov dl, byte ptr [rax + 1]
	cmp dl, 3
	jb .L1b601f
	mov dl, byte ptr [rax + 1]
	cmp dl, 8
	setb r15b
	jmp .L1b6022
.L1b5fdb:
	cmp qword ptr [rbp - 48], 0
	vmovdqa xmm0, xmmword ptr [rip + block_241f20]
	lea rax, [rip + aNeedsLoaderUpd]
	lea rcx, [rip + aWaitingForTheH]
	mov qword ptr [rbx], 5
	cmove rcx, rax
	lea rax, [rip + data_265828]
	mov qword ptr [rbx + 8], rcx
	and qword ptr [rbx + 16], 0
	vmovdqu xmmword ptr [rbx + 24], xmm0
	mov qword ptr [rbx + 40], rax
	jmp .L1b60e6
.L1b601f:
	xor r15d, r15d
.L1b6022:
	mov dl, byte ptr [rax + 1]
	cmp dl, 9
	jb .L1b6036
	mov dl, byte ptr [rax + 1]
	cmp dl, 14
	setb sil
	jmp .L1b6038
.L1b6036:
	xor esi, esi
.L1b6038:
	cmp cl, 6
	movzx edi, cl
	push 5
	pop rdx
	cmove edx, edi
	test cl, cl
	cmove edx, edi
	cmp cl, 3
	cmove edx, edi
	or sil, r15b
	test sil, 1
	cmovne edx, edi
	je .L1b6071
	test r15b, r15b
	mov edi, 148
	mov esi, 161
	cmovne esi, edi
	add sil, byte ptr [rax + 1]
	jmp .L1b6073
.L1b6071:
	xor esi, esi
.L1b6073:
	cmp r13d, 10
	jne .L1b6088
	cmp byte ptr [rax + 3], 0
	je .L1b6088
	mov rdi, rax
	add rdi, 3
	jmp .L1b608e
.L1b6088:
	mov rdi, rax
	inc rdi
.L1b608e:
	vpmovsxbd xmm0, dword ptr [rip + helper_requests_int_240324]
	add r12, 48456
	xor r8d, r8d
	cmp cl, 3
	movzx ecx, byte ptr [rdi]
	mov eax, dword ptr [rax + 4]
	mov byte ptr [rbx], dl
	mov byte ptr [rbx + 1], sil
	mov word ptr [rbx + 2], 80
	cmove r8, r12
	mov dword ptr [rbx + 4], ecx
	mov qword ptr [rbx + 8], r9
	add r9, 44
	mov qword ptr [rbx + 16], r8
	vpinsrd xmm0, xmm0, eax, 3
	vmovdqu xmmword ptr [rbx + 24], xmm0
	mov qword ptr [rbx + 40], r9
	cmp eax, 3049956574
	jne .L1b60e6
	mov dword ptr [rbx + 36], 3625356968
.L1b60e6:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size build_helper_setting_row, . - build_helper_setting_row
.endif

// Returns the shared block at the end of the helper memory if valid.
.ifndef FROM_C_get_helper_status_block
	.section .text.get_helper_status_block,"ax",@progbits
	.globl get_helper_status_block
	.type get_helper_status_block,@function
get_helper_status_block:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	test rcx, rcx
	je .L1b7b64
	mov edx, dword ptr [rcx + 65472]
	add rcx, 65472
	xor eax, eax
	cmp edx, 1161909580
	cmove rax, rcx
	ret
.L1b7b64:
	xor eax, eax
	ret
	.size get_helper_status_block, . - get_helper_status_block
.endif

// Returns the shared media block if its magic matches.
.ifndef FROM_C_get_helper_media_block
	.section .text.get_helper_media_block,"ax",@progbits
	.globl get_helper_media_block
	.type get_helper_media_block,@function
get_helper_media_block:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	xor eax, eax
	test rcx, rcx
	je .L1b890f
	add rcx, 65424
	je .L1b890f
	mov edx, dword ptr [rcx]
	xor eax, eax
	cmp edx, 826429512
	cmove rax, rcx
.L1b890f:
	ret
	.size get_helper_media_block, . - get_helper_media_block
.endif
