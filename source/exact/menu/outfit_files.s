// The exact code of menu/outfit_files.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Follows the loading of the outfit pack blocks and takes them over.
.ifndef FROM_C_poll_outfit_packs_load
	.section .text.poll_outfit_packs_load,"ax",@progbits
	.globl poll_outfit_packs_load
	.type poll_outfit_packs_load,@function
poll_outfit_packs_load:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	call get_outfit_packs_block
	mov rbx, rax
	mov eax, dword ptr [rip + outfit_pack_checksum_value]
	test eax, eax
	setne cl
	test rbx, rbx
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L4a052
	mov ecx, dword ptr [rbx + 8]
	cmp ecx, eax
	jne .L4a052
	mov eax, dword ptr [rbx + 12]
	cmp eax, dword ptr [rip + outfit_pack_checksum_value]
	jne .L49eb2
	mov rax, qword ptr [rip + outfit_pack_buffer]
	mov edi, dword ptr [rbx + 32]
	test edi, edi
	jne .L49dfa
	mov ecx, dword ptr [rbx + 28]
	xor edx, edx
	cmp ecx, dword ptr [rip + outfit_files_int_2c9a08]
	sete dl
	lea edi, [rdx + 4*rdx - 5]
.L49dfa:
	and dword ptr [rip + outfit_pack_error_code], 0
	test edi, edi
	setne cl
	test rax, rax
	setne dl
	or dl, cl
	je .L49ef7
	test edi, edi
	jne .L49fa0
	cmp qword ptr [rip + outfit_pack_data], 0
	jne .L49fa0
	push -8
	pop rdi
	cmp dword ptr [rax], 827019340
	jne .L4a04d
	mov ecx, dword ptr [rax + 4]
	cmp rcx, 128
	ja .L4a04d
	mov edx, dword ptr [rip + outfit_pack_total_size]
	cmp dword ptr [rax + 8], edx
	jne .L4a04d
	mov esi, ecx
	shl rcx, 4
	xor r8d, r8d
	shl esi, 4
	add rcx, 16
	add esi, 16
.L49e6b:
	lea r9, [r8 + 16]
	cmp rcx, r9
	je .L4a220
	mov r11d, dword ptr [rax + r8 + 20]
	mov r10d, edx
	sub r10d, r11d
	jb .L4a04d
	cmp esi, r11d
	ja .L4a04d
	and r11d, 63
	jne .L4a04d
	mov r11d, dword ptr [rax + r8 + 24]
	mov r8, r9
	dec r11d
	cmp r11d, r10d
	jae .L4a04d
	jmp .L49e6b
.L49eb2:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + outfit_pack_request_frame]
	cmp eax, 601
	jb .L4a212
	and dword ptr [rip + outfit_pack_checksum_value], 0
	mov eax, dword ptr [rip + outfit_pack_error_code]
	inc eax
	mov dword ptr [rip + outfit_pack_error_code], eax
	cmp eax, 3
	jb .L4a212
	push -60
	pop rdi
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp report_missing_packs_file
.L49ef7:
	cmp dword ptr [rip + outfit_pack_magic], 827019340
	mov eax, dword ptr [rip + outfit_pack_block_count]
	setne cl
	cmp eax, 129
	setae dl
	or dl, cl
	push -8
	pop rdi
	jne .L4a04d
	mov r14d, dword ptr [rip + outfit_pack_total_size]
	cmp r14, 268435455
	ja .L4a04d
	mov ecx, dword ptr [rip + outfit_files_int_2c9a08]
	mov eax, eax
	shl rax, 4
	add rax, rcx
	cmp rax, r14
	ja .L4a04d
	movabs r15, 627065227048
	movabs r12, 3553416295682883920
	mov rax, qword ptr [r15]
	cmp rax, r12
	jne .L4a007
	mov rax, qword ptr [r15 + 16]
	cmp rax, r14
	jb .L4a007
	mov rdi, qword ptr [r15 + 8]
	call is_valid_pointer
	test eax, eax
	je .L4a007
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rip + outfit_pack_buffer], rax
	test rax, rax
	je .L4a04a
	jmp .L4a052
.L49fa0:
	test edi, edi
	jne .L4a04d
	mov edx, dword ptr [rip + outfit_pack_next_offset]
	add edx, dword ptr [rip + outfit_files_int_2c9a08]
	mov dword ptr [rip + outfit_pack_next_offset], edx
	movsxd rsi, dword ptr [rip + outfit_pack_block_index]
	mov rcx, rsi
	shl rcx, 4
	cmp edx, dword ptr [rax + rcx + 24]
	jne .L4a052
	lea rdi, [rip + aPacksBlockDInU]
	xor eax, eax
	call write_log_line
	movsxd rax, dword ptr [rip + outfit_pack_block_index]
	lea rcx, [rip + outfit_pack_block_states]
	mov byte ptr [rax + rcx], 2
	or dword ptr [rip + outfit_pack_block_index], -1
	inc dword ptr [rip + game_native_call_count]
	inc dword ptr [rip + int_2d3a90]
	jmp .L4a052
.L4a007:
	add r14d, 262143
	and r14d, 536608768
	push 64
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov rdi, r14
	call rax
	test rax, rax
	je .L4a042
	mov qword ptr [r15], 0
	mov qword ptr [r15 + 8], rax
	mov qword ptr [r15 + 16], r14
	mov qword ptr [r15], r12
	mov qword ptr [rip + outfit_pack_buffer], rax
	jmp .L4a052
.L4a042:
	and qword ptr [rip + outfit_pack_buffer], 0
.L4a04a:
	push -12
	pop rdi
.L4a04d:
	call report_missing_packs_file
.L4a052:
	mov eax, dword ptr [rip + data_file_error_code]
	and dword ptr [rip + outfit_pack_checksum_value], 0
	lea ecx, [rax + 22]
	cmp ecx, 22
	ja .L4a155
	mov edx, 4210689
	bt edx, ecx
	jae .L4a155
.L4a079:
	test rbx, rbx
	setne cl
	test eax, eax
	sete al
	and al, cl
	cmp al, 1
	jne .L4a212
	mov eax, dword ptr [rip + has_data_file_been_requested]
	test eax, eax
	je .L4a212
	cmp dword ptr [rip + int_2c9aac], 0
	jne .L4a212
	cmp dword ptr [rip + data_2c9a1c], 0
	jne .L4a212
	cmp dword ptr [rip + data_2c9a50], 0
	jne .L4a212
	cmp dword ptr [rip + data_2d3aa0], 0
	jne .L4a212
	mov rdi, qword ptr [rip + outfit_pack_buffer]
	mov rcx, qword ptr [rip + outfit_pack_data]
	lea rsi, [rip + outfit_pack_magic]
	mov dword ptr [rip + outfit_files_int_2c9a08], 16
	test rdi, rdi
	mov rax, rdi
	cmove rax, rsi
	test rcx, rcx
	je .L4a17c
	mov edx, dword ptr [rip + outfit_pack_block_index]
	test edx, edx
	jns .L4a1a9
	xor edi, edi
	xchg dword ptr [rip + has_data_file_been_requested], edi
	xor esi, esi
	lea rdi, [rip + outfit_pack_block_states]
.L4a11d:
	mov r8d, dword ptr [rcx + 4]
	cmp rsi, r8
	jae .L4a19b
	test edx, edx
	jns .L4a19b
	mov cl, byte ptr [rsi + rdi]
	cmp cl, 1
	jne .L4a143
	mov dword ptr [rip + outfit_pack_block_index], esi
	and dword ptr [rip + outfit_pack_next_offset], 0
	mov edx, esi
	jmp .L4a149
.L4a143:
	mov edx, dword ptr [rip + outfit_pack_block_index]
.L4a149:
	mov rcx, qword ptr [rip + outfit_pack_data]
	inc rsi
	jmp .L4a11d
.L4a155:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + outfit_pack_request_frame]
	cmp eax, 901
	jb .L4a212
	call clear_packs_error
	mov eax, dword ptr [rip + data_file_error_code]
	jmp .L4a079
.L4a17c:
	mov edx, 1342177280
	test rdi, rdi
	je .L4a21b
	mov ecx, dword ptr [rip + outfit_pack_block_count]
	mov rsi, rdi
	shl ecx, 4
	add ecx, 16
	jmp .L4a1d7
.L4a19b:
	test edx, edx
	js .L4a212
	mov dword ptr [rip + has_data_file_been_requested], 1
.L4a1a9:
	mov esi, edx
	mov edi, dword ptr [rip + outfit_pack_next_offset]
	shl rsi, 4
	mov edx, dword ptr [rcx + rsi + 20]
	mov ecx, dword ptr [rcx + rsi + 24]
	mov esi, 262144
	add edx, edi
	sub ecx, edi
	add rax, rdx
	cmp ecx, esi
	cmovae ecx, esi
	or edx, 1342177280
	mov rsi, rax
.L4a1d7:
	mov dword ptr [rip + outfit_files_int_2c9a08], ecx
.L4a1dd:
	mov dword ptr [rbx + 4], 3
	mov qword ptr [rbx + 16], rsi
	mov dword ptr [rbx + 24], ecx
	mov dword ptr [rbx + 36], edx
	mov dword ptr [rbx + 28], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + outfit_pack_request_frame], eax
	mov eax, dword ptr [rbx + 8]
	or eax, 1
	inc eax
	mov dword ptr [rip + outfit_pack_checksum_value], eax
	mov dword ptr [rbx + 8], eax
.L4a212:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L4a21b:
	push 16
	pop rcx
	jmp .L4a1dd
.L4a220:
	mov qword ptr [rip + outfit_pack_data], rax
	jmp .L4a052
	.size poll_outfit_packs_load, . - poll_outfit_packs_load
.endif

// Returns the shared pack loading block if its mark is right.
.ifndef FROM_C_get_outfit_packs_block
	.section .text.get_outfit_packs_block,"ax",@progbits
	.globl get_outfit_packs_block
	.type get_outfit_packs_block,@function
get_outfit_packs_block:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	xor eax, eax
	test rcx, rcx
	je .Ldfeee
	add rcx, 64632
	je .Ldfeee
	mov edx, dword ptr [rcx]
	xor eax, eax
	cmp edx, 827212104
	cmove rax, rcx
.Ldfeee:
	ret
	.size get_outfit_packs_block, . - get_outfit_packs_block
.endif

// Stores the error and logs that packs.bin could not be read.
.ifndef FROM_C_report_missing_packs_file
	.section .text.report_missing_packs_file,"ax",@progbits
	.globl report_missing_packs_file
	.type report_missing_packs_file,@function
report_missing_packs_file:
	mov dword ptr [rip + data_file_error_code], edi
	mov esi, edi
	lea rdi, [rip + aPacksNoPacksBi]
	mov eax, dword ptr [rip + menu_frame_counter]
	neg esi
	mov dword ptr [rip + outfit_pack_request_frame], eax
	xor eax, eax
	inc dword ptr [rip + game_native_call_count]
	jmp write_log_line
	.size report_missing_packs_file, . - report_missing_packs_file
.endif

// Resets the pack loading error and retry count.
.ifndef FROM_C_clear_packs_error
	.section .text.clear_packs_error,"ax",@progbits
	.globl clear_packs_error
	.type clear_packs_error,@function
clear_packs_error:
	and dword ptr [rip + data_file_error_code], 0
	and dword ptr [rip + outfit_pack_error_code], 0
	ret
	.size clear_packs_error, . - clear_packs_error
.endif

// Asks the game to load one asset when the flag says so.
.ifndef FROM_C_request_model_asset
	.section .text.request_model_asset,"ax",@progbits
	.globl request_model_asset
	.type request_model_asset,@function
request_model_asset:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 16], rdi
	mov eax, 4278387716
	lea rdi, [rbp - 16]
	mov qword ptr [rbp - 8], rax
	test esi, esi
	je .Le9e00
	call start_asset_request
	jmp .Le9e0a
.Le9e00:
	mov eax, GAME_CODE_2EEE7D0
	call rax
	push 1
	pop rax
.Le9e0a:
	add rsp, 16
	pop rbp
	ret
	.size request_model_asset, . - request_model_asset
.endif

// Releases one asset request and clears its record.
.ifndef FROM_C_release_asset_request
	.section .text.release_asset_request,"ax",@progbits
	.globl release_asset_request
	.type release_asset_request,@function
release_asset_request:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	cmp dword ptr [rdi + 20], 0
	mov rbx, rdi
	je .Le9fbf
	mov eax, dword ptr [rbx + 16]
	lea rsi, [rbp - 16]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 48]
	vmovups ymmword ptr [rcx], ymm0
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	vzeroupper
	call call_native_guarded
	jmp .Le9fcf
.Le9fbf:
	cmp qword ptr [rbx], 0
	je .Le9fcf
	mov eax, GAME_CODE_2EEE7D0
	mov rdi, rbx
	call rax
.Le9fcf:
	and qword ptr [rbx + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size release_asset_request, . - release_asset_request
.endif

// Calls the game's loader for one asset request.
.ifndef FROM_C_start_asset_request
	.section .text.start_asset_request,"ax",@progbits
	.globl start_asset_request
	.type start_asset_request,@function
start_asset_request:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rip + outfit_files_data_2de9e0]
	mov eax, GAME_CODE_1D07E80
	xor esi, esi
	vmovups ymmword ptr [rbp - 32], ymm0
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call rax
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	add rsp, 96
	pop rbp
	ret
	.size start_asset_request, . - start_asset_request
.endif

// Reads an outfit's record and name from the data file.
.ifndef FROM_C_get_outfit_data_record
	.section .text.get_outfit_data_record,"ax",@progbits
	.globl get_outfit_data_record
	.type get_outfit_data_record,@function
get_outfit_data_record:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, rsi
	mov rbx, rdx
	mov esi, edi
	push 10
	pop rdi
	lea rdx, [rbp - 20]
	call get_data_table_record
	test rax, rax
	je .Ledc01
	mov esi, dword ptr [rax + 4]
	test rbx, rbx
	je .Ledbdd
	mov dword ptr [rbx], esi
.Ledbdd:
	push 1
	pop rbx
	test r14, r14
	je .Ledc0c
	shr esi, 16
	push 11
	pop rdi
	lea rdx, [rbp - 20]
	call get_data_table_record
	test rax, rax
	je .Ledc01
	mov rax, qword ptr [rax]
	mov qword ptr [r14], rax
	jmp .Ledc0c
.Ledc01:
	xor ebx, ebx
	cmp dword ptr [rbp - 20], 1
	sete bl
	neg ebx
.Ledc0c:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_outfit_data_record, . - get_outfit_data_record
.endif

// Keeps the assets of a ped slot loaded, up to twelve.
.ifndef FROM_C_hold_outfit_assets
	.section .text.hold_outfit_assets,"ax",@progbits
	.globl hold_outfit_assets
	.type hold_outfit_assets,@function
hold_outfit_assets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov eax, edi
	lea r13, [rip + data_2dfc20]
	mov rbx, rsi
	mov r14d, edx
	xor r15d, r15d
	mov dword ptr [rbp - 48], ecx
	mov qword ptr [rbp - 56], rdx
	imul rax, rax, 96
	add r13, rax
	push 1
	pop r12
.Ledc6d:
	cmp r15, r14
	je .Ledc98
	mov rdi, qword ptr [rbx + 8*r15]
	xor eax, eax
.Ledc78:
	cmp rax, 12
	je .Ledc8b
	cmp qword ptr [r13 + 8*rax], rdi
	lea rax, [rax + 1]
	jne .Ledc78
	jmp .Ledc93
.Ledc8b:
	mov esi, r12d
	call request_model_asset
.Ledc93:
	inc r15
	jmp .Ledc6d
.Ledc98:
	xor esi, esi
	xor r12d, r12d
.Ledc9d:
	movsxd r8, esi
	cmp r12, 12
	je .Ledd07
	mov rdi, qword ptr [r13 + 8*r12]
	xor ecx, ecx
	xor eax, eax
.Ledcaf:
	cmp rcx, r14
	jae .Ledcc4
	test al, 1
	jne .Ledcc4
	cmp rdi, qword ptr [rbx + 8*rcx]
	sete al
	inc rcx
	jmp .Ledcaf
.Ledcc4:
	cmp dword ptr [rbp - 48], 0
	sete cl
	test rdi, rdi
	sete dl
	or dl, cl
	or dl, al
	test dl, 1
	je .Ledcf6
	test rdi, rdi
	sete cl
	or cl, al
	test cl, 1
	jne .Ledd02
	mov r15, rsi
	xor esi, esi
	call request_model_asset
	mov rsi, r15
	jmp .Ledd02
.Ledcf6:
	lea esi, [r8 + 1]
	mov qword ptr [rbp + 8*r8 - 176], rdi
.Ledd02:
	inc r12
	jmp .Ledc9d
.Ledd07:
	mov rax, qword ptr [rbp - 56]
	add eax, esi
	cmp eax, 13
	push 12
	pop rcx
	cmovge ecx, eax
	mov eax, esi
	xor r12d, r12d
	mov qword ptr [rbp - 80], rsi
	sar eax, 31
	lea r15d, [rcx - 12]
	mov qword ptr [rbp - 64], rcx
	andn edx, eax, esi
	lea rax, [8*r15]
	neg rax
	mov qword ptr [rbp - 48], rdx
	lea rax, [rbp + rax - 176]
	mov qword ptr [rbp - 72], rax
.Ledd4a:
	cmp rdx, r12
	je .Ledd80
	mov rdi, qword ptr [rbp + 8*r12 - 176]
	cmp r12, r15
	jae .Ledd73
	xor esi, esi
	mov r14, r8
	call request_model_asset
	mov rdx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 80]
	mov r8, r14
	jmp .Ledd7b
.Ledd73:
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rax + 8*r12], rdi
.Ledd7b:
	inc r12
	jmp .Ledd4a
.Ledd80:
	mov edx, dword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	sub esi, r15d
	shl r8, 3
	movsxd rax, esi
	lea rdx, [rbx + 8*rdx]
	add ecx, esi
	xor esi, esi
	sub rdx, r8
	movsxd rcx, ecx
	add rdx, -96
.Ledda3:
	cmp rsi, 12
	je .Leddcf
	cmp rsi, rax
	jge .Leddb8
	mov rdi, qword ptr [rbp + 8*rsi - 176]
	jmp .Leddc5
.Leddb8:
	cmp rsi, rcx
	jge .Leddc3
	mov rdi, qword ptr [rdx + 8*rsi]
	jmp .Leddc5
.Leddc3:
	xor edi, edi
.Leddc5:
	mov qword ptr [r13 + 8*rsi], rdi
	inc rsi
	jmp .Ledda3
.Leddcf:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hold_outfit_assets, . - hold_outfit_assets
.endif

// Keeps one appearance pack per category loaded.
.ifndef FROM_C_pin_appearance_pack
	.section .text.pin_appearance_pack,"ax",@progbits
	.globl pin_appearance_pack
	.type pin_appearance_pack,@function
pin_appearance_pack:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14d, edi
	push -1
	pop rdx
	mov rax, qword ptr [rip + appearance_pack_table]
	xor ecx, ecx
	mov rsi, rax
.Lede00:
	cmp rcx, 16
	je .Lede25
	mov edi, dword ptr [rsi]
	cmp edi, r14d
	je .Lede2f
	test edi, edi
	mov r8d, edx
	cmove r8d, ecx
	test edx, edx
	cmovs edx, r8d
	inc rcx
	add rsi, 16
	jmp .Lede00
.Lede25:
	mov ecx, edx
	sar ecx, 31
	andn ecx, ecx, edx
.Lede2f:
	mov r15d, ecx
	shl r15, 4
	cmp dword ptr [rax + r15], r14d
	mov rdi, qword ptr [rax + r15 + 8]
	sete cl
	cmp rdi, rbx
	sete al
	test cl, al
	je .Lede57
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lede57:
	test rdi, rdi
	je .Lede63
	xor esi, esi
	call request_model_asset
.Lede63:
	push 1
	pop rsi
	mov rdi, rbx
	call request_model_asset
	mov rax, qword ptr [rip + appearance_pack_table]
	mov esi, r14d
	lea rdi, [rip + aItemLoadAppear]
	mov rdx, rbx
	mov dword ptr [rax + r15], r14d
	mov qword ptr [rax + r15 + 8], rbx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size pin_appearance_pack, . - pin_appearance_pack
.endif

// Asks by native whether one asset is loaded.
.ifndef FROM_C_is_asset_loaded
	.section .text.is_asset_loaded,"ax",@progbits
	.globl is_asset_loaded
	.type is_asset_loaded,@function
is_asset_loaded:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	lea rsi, [rbp - 32]
	mov eax, 4278387716
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 64]
	mov qword ptr [rsi], rdi
	mov qword ptr [rsi + 8], rax
	vmovups ymmword ptr [rbx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbx]
	and eax, 1
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size is_asset_loaded, . - is_asset_loaded
.endif

// Gathers the assets that a list of items needs.
.ifndef FROM_C_collect_item_asset_needs
	.section .text.collect_item_asset_needs,"ax",@progbits
	.globl collect_item_asset_needs
	.type collect_item_asset_needs,@function
collect_item_asset_needs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1368
	mov qword ptr [rbp - 72], rdi
	mov edi, GAME_E95FB70
	mov qword ptr [rbp - 80], rcx
	mov qword ptr [rbp - 64], rdx
	mov r15d, esi
	call read_game_global_pointer
	xor ebx, ebx
	test rax, rax
	je .Ledf24
	mov r12, qword ptr [rax + 16]
	mov r14, qword ptr [rax + 32]
	mov eax, dword ptr [rax + 24]
	mov dword ptr [rbp - 44], eax
	jmp .Ledf31
.Ledf24:
	xor r14d, r14d
	xor r12d, r12d
	mov dword ptr [rbp - 44], 0
.Ledf31:
	lea rdi, [rbp - 1408]
	mov ecx, 256
	xor eax, eax
	rep stosd dword ptr es:[rdi], eax
	mov eax, r15d
	sar eax, 31
	andn eax, eax, r15d
	mov qword ptr [rbp - 88], rax
	push 1
	pop rax
	mov rdx, qword ptr [rbp - 72]
	mov ecx, 2053
	xor esi, esi
.Ledf5e:
	cmp rsi, qword ptr [rbp - 88]
	je .Ledf97
	xor edi, edi
.Ledf66:
	cmp rdi, 4
	je .Ledf8e
	mov r8d, dword ptr [rdx + 4*rdi]
	test r8, r8
	je .Ledf8e
	shlx r9d, eax, r8d
	bextr r8d, r8d, ecx
	inc rdi
	mov ebx, eax
	or dword ptr [rbp + 4*r8 - 1408], r9d
	jmp .Ledf66
.Ledf8e:
	inc rsi
	add rdx, 16
	jmp .Ledf5e
.Ledf97:
	mov rdi, qword ptr [rbp - 64]
	movsxd rdx, r15d
	xor esi, esi
	shl rdx, 4
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x56,0x20,0xf1,0xff
.else
	.byte 0x67,0xe8,0x31,0x1e,0xf1,0xff
.endif
	test ebx, ebx
	je .Lee19d
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Lee19d
	cmp dword ptr [rbp - 44], 65536
	ja .Lee19d
	mov qword ptr [rbp - 56], 0
.Ledfd7:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lee19d
	mov rax, qword ptr [rbp - 56]
	cmp eax, dword ptr [rbp - 44]
	jae .Lee19d
	xor ecx, ecx
	mov qword ptr [rbp - 104], r14
.Ledffa:
	cmp rcx, 16
	je .Lee187
	imul rax, rcx, 12
	mov qword ptr [rbp - 112], rcx
	mov eax, dword ptr [r14 + rax + 20]
	imul r15, rax, 80
	cmp byte ptr [r14 + rcx], 0
	js .Lee02d
	mov r13, qword ptr [r12 + r15 + 64]
	test r13, r13
	je .Lee02d
	mov ebx, dword ptr [r12 + r15 + 60]
	jmp .Lee032
.Lee02d:
	xor r13d, r13d
	xor ebx, ebx
.Lee032:
	mov rdi, r13
	and rdi, -5
	call is_valid_pointer
	cmp ebx, 256
	mov edx, ebx
	setb cl
	xor esi, esi
	xor r8d, r8d
	and cl, al
.Lee050:
	cmp rsi, rdx
	mov edi, r8d
	setb al
	mov qword ptr [rbp - 96], rdi
	test cl, al
	je .Lee090
	mov eax, dword ptr [r13 + 8*rsi]
	mov edi, 2053
	bextr edi, eax, edi
	mov edi, dword ptr [rbp + 4*rdi - 1408]
	bt edi, eax
	jae .Lee08b
	mov rax, qword ptr [rbp - 96]
	inc r8d
	mov byte ptr [rbp + rax - 384], sil
.Lee08b:
	inc rsi
	jmp .Lee050
.Lee090:
	test r8d, r8d
	je .Lee177
	mov rcx, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 64]
	xor edi, edi
.Lee0a3:
	cmp rdi, qword ptr [rbp - 88]
	je .Lee177
	mov rax, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 80]
	mov qword ptr [rbp - 120], rdi
	shl rdi, 4
	xor esi, esi
	xor r10d, r10d
	lea r8, [rax + rdi]
	add r9, rdi
	add rdi, qword ptr [rbp - 64]
.Lee0cd:
	test esi, esi
	jne .Lee163
	cmp dword ptr [r8], 0
	je .Lee163
	cmp r10, qword ptr [rbp - 96]
	jae .Lee163
	xor esi, esi
	xor r11d, r11d
.Lee0ea:
	cmp r11, 4
	je .Lee15b
	test esi, esi
	jne .Lee15b
	mov eax, dword ptr [r8 + 4*r11]
	test eax, eax
	je .Lee15b
	movzx r14d, byte ptr [rbp + r10 - 384]
	xor esi, esi
	cmp dword ptr [r13 + 8*r14], eax
	jne .Lee151
	cmp dword ptr [rdi + 12], 0
	je .Lee11a
	cmp dword ptr [r9 + 12], ebx
	jbe .Lee156
.Lee11a:
	push 3
	pop rsi
.Lee11d:
	mov rax, rsi
	sub rsi, 1
	jb .Lee142
	mov r14d, dword ptr [rdx + 4*rsi]
	test r14d, r14d
	je .Lee11d
	cmp dword ptr [rcx + 4*rsi], ebx
	jbe .Lee142
	mov dword ptr [rdx + 4*rax], r14d
	mov r14d, dword ptr [rcx + 4*rsi]
	mov dword ptr [rcx + 4*rax], r14d
	jmp .Lee11d
.Lee142:
	mov esi, dword ptr [r12 + r15]
	mov dword ptr [rdx + 4*rax], esi
	mov dword ptr [rcx + 4*rax], ebx
	push 1
	pop rax
	mov esi, eax
.Lee151:
	inc r11
	jmp .Lee0ea
.Lee156:
	push 1
	pop rax
	mov esi, eax
.Lee15b:
	inc r10
	jmp .Lee0cd
.Lee163:
	mov rdi, qword ptr [rbp - 120]
	add rdx, 16
	add rcx, 16
	inc rdi
	jmp .Lee0a3
.Lee177:
	mov rcx, qword ptr [rbp - 112]
	mov r14, qword ptr [rbp - 104]
	inc rcx
	jmp .Ledffa
.Lee187:
	mov rax, qword ptr [rbp - 56]
	add r14, 208
	inc eax
	mov qword ptr [rbp - 56], rax
	jmp .Ledfd7
.Lee19d:
	add rsp, 1368
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_item_asset_needs, . - collect_item_asset_needs
.endif

// Asks by native whether an asset with its variant is loaded.
.ifndef FROM_C_is_appearance_asset_ready
	.section .text.is_appearance_asset_ready,"ax",@progbits
	.globl is_appearance_asset_ready
	.type is_appearance_asset_ready,@function
is_appearance_asset_ready:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov rax, qword ptr [rdi]
	lea rsi, [rbp - 32]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 64]
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rdi + 8]
	vmovups ymmword ptr [rbx], ymm0
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbx]
	and eax, 1
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size is_appearance_asset_ready, . - is_appearance_asset_ready
.endif

// Retires queued asset requests whose loading is done.
.ifndef FROM_C_release_finished_asset_requests
	.section .text.release_finished_asset_requests,"ax",@progbits
	.globl release_finished_asset_requests
	.type release_finished_asset_requests,@function
release_finished_asset_requests:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, dword ptr [rip + outfit_files_int_2e21c0]
	xor ebx, ebx
	lea ecx, [rax + 1]
	and eax, 63
	imul r13, rax, 56
	mov dword ptr [rip + outfit_files_int_2e21c0], ecx
	push 48
	pop r15
.Lf83d1:
	cmp rbx, 3584
	je .Lf8497
	mov rax, qword ptr [rip + cached_entry_queue]
	mov r12, qword ptr [rax + rbx]
	test r12d, r12d
	je .Lf848e
	mov r14, r12
	shr r14, 32
	jne .Lf846e
.Lf83fb:
	movabs rax, -4294967296
	lea rdi, [rbp - 48]
	mov esi, r12d
	mov qword ptr [rbp - 48], rax
	mov eax, GAME_CODE_3D1DC90
	vzeroupper
	call rax
	lea rdi, [rbp - 96]
	mov esi, r15d
	mov rdx, rax
	call copy_text_escaping_markup
	test r14, r14
	je .Lf8434
	cmp byte ptr [rbp - 96], 0
	je .Lf848e
.Lf8434:
	vmovups ymm0, ymmword ptr [rbp - 96]
	vmovups ymm1, ymmword ptr [rbp - 80]
	mov rax, qword ptr [rip + cached_entry_queue]
	lea rcx, [rax + rbx]
	vmovups ymmword ptr [rax + rbx + 24], ymm1
	vmovups ymmword ptr [rax + rbx + 8], ymm0
	test r14, r14
	jne .Lf847c
	mov rdx, r12
	mov rax, r12
	bts rdx, 32
	lock
	cmpxchg qword ptr [rcx], rdx
	je .Lf8484
	jmp .Lf848e
.Lf846e:
	cmp r13, rbx
	jne .Lf848e
	cmp byte ptr [rax + rbx + 8], 0
	je .Lf83fb
	jmp .Lf848e
.Lf847c:
	mov rax, qword ptr [rcx]
	cmp rax, r12
	jne .Lf848e
.Lf8484:
	mov dword ptr [rip + have_assets_finished], 1
.Lf848e:
	add rbx, 56
	jmp .Lf83d1
.Lf8497:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size release_finished_asset_requests, . - release_finished_asset_requests
.endif

// Reads an item row from the data file and requests its asset.
.ifndef FROM_C_resolve_item_from_data
	.section .text.resolve_item_from_data,"ax",@progbits
	.globl resolve_item_from_data
	.type resolve_item_from_data,@function
resolve_item_from_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rsi
	lea esi, [rdi - 1]
	xor r15d, r15d
	cmp esi, 1393
	ja .Lf9d8f
	mov ecx, dword ptr [rip + outfit_changer_model_group]
	xor eax, eax
	cmp esi, 545
	setae al
	cmp ecx, eax
	jne .Lf9d8f
	mov rbx, rdx
	mov r12, rdi
	push 17
	pop rdi
	lea rdx, [rbp - 48]
	call get_data_table_record
	test rax, rax
	je .Lf9cc3
	mov edi, dword ptr [rax]
	mov r10d, dword ptr [rax + 4]
	and dword ptr [rbp - 44], 0
	xor ecx, ecx
	movzx r14d, word ptr [rax + 20]
.Lf9c3c:
	cmp rcx, 3
	je .Lf9c50
	mov edx, dword ptr [rax + 4*rcx + 8]
	mov dword ptr [r13 + 4*rcx], edx
	inc rcx
	jmp .Lf9c3c
.Lf9c50:
	mov rax, r12
	shr rax, 32
	cmp eax, 4
	jne .Lf9ce1
	mov ecx, dword ptr [rip + outfit_changer_model_group]
	mov eax, dword ptr [r13 + 4]
	cmp rcx, 2
	setae dl
	test eax, eax
	sete sil
	xor r15d, r15d
	or sil, dl
	jne .Lf9d8f
	imul rdx, rcx, 96
	lea rsi, [rip + data_26bca0]
	add rcx, 8
	xor r15d, r15d
	lea r9, [rdx + rsi + 4]
	push 1
	pop rdx
.Lf9c9d:
	dec rcx
	je .Lf9d8f
	movzx r8d, word ptr [r9 - 4]
	mov rsi, r9
	cmp r12d, r8d
	je .Lf9cd6
	movzx r8d, word ptr [rsi - 2]
	lea r9, [rsi + 12]
	cmp r12d, r8d
	jne .Lf9c9d
	jmp .Lf9cd8
.Lf9cc3:
	xor r15d, r15d
	cmp dword ptr [rbp - 48], 1
	sete r15b
	neg r15d
	jmp .Lf9d8f
.Lf9cd6:
	xor edx, edx
.Lf9cd8:
	cmp dword ptr [rsi + 4*rdx], eax
	jne .Lf9d8f
.Lf9ce1:
	lea eax, [r14 - 2]
	xor r15d, r15d
	cmp eax, 2489
	ja .Lf9d8f
	test r10d, r10d
	je .Lf9d8f
	mov r13, r10
	mov r12, rdi
	call is_model_allowed
	test eax, eax
	jne .Lf9d8f
	mov rax, qword ptr [rip + local_player_slot_table]
	imul rcx, r14, 12
	cmp dword ptr [rax + rcx + 8], r12d
	jne .Lf9d8f
	mov rdi, r12
	lea rsi, [rbp - 44]
	mov r14, r12
	call get_ready_outfit_list
	mov rdi, rax
	mov r12, rax
	call is_valid_pointer
	test eax, eax
	lea rax, [rbp - 44]
	mov eax, dword ptr [rax]
	sete cl
	cmp eax, 321
	setae dl
	or dl, cl
	jne .Lf9d8f
	mov eax, eax
	mov rdi, r14
	xor r15d, r15d
	xor ecx, ecx
	shl rax, 5
	add rax, 32
.Lf9d64:
	lea rdx, [rcx + 32]
	cmp rax, rdx
	je .Lf9d8f
	and ecx, -32
	cmp dword ptr [r12 + rcx], r13d
	mov rcx, rdx
	jne .Lf9d64
	shl rdi, 32
	or rdi, r13
	mov qword ptr [rbx], rdi
	push 1
	pop r15
	mov esi, r15d
	call request_model_asset
.Lf9d8f:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_item_from_data, . - resolve_item_from_data
.endif

// Stores a request and clears it if the load cannot start.
.ifndef FROM_C_request_asset_into_record
	.section .text.request_asset_into_record,"ax",@progbits
	.globl request_asset_into_record
	.type request_asset_into_record,@function
request_asset_into_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov qword ptr [rdi], rsi
	mov rbx, rdi
	mov dword ptr [rdi + 8], edx
	call start_asset_request
	test eax, eax
	je .Lf9dbe
	push 1
	pop rax
	jmp .Lf9dc4
.Lf9dbe:
	and qword ptr [rbx], 0
	xor eax, eax
.Lf9dc4:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size request_asset_into_record, . - request_asset_into_record
.endif

// Waits for an asset and falls back to another variant.
.ifndef FROM_C_wait_for_asset_variant
	.section .text.wait_for_asset_variant,"ax",@progbits
	.globl wait_for_asset_variant
	.type wait_for_asset_variant,@function
wait_for_asset_variant:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r14, rsi
	mov rbx, rdi
	call is_appearance_asset_ready
	test eax, eax
	je .Lf9df0
	and dword ptr [r14], 0
.Lf9deb:
	push 1
	pop rax
	jmp .Lf9e6c
.Lf9df0:
	movzx ecx, byte ptr [rbx + 10]
	xor eax, eax
	shl ecx, 16
	cmp ecx, 983040
	jne .Lf9e6c
	vmovups xmm0, xmmword ptr [rbx]
	lea rdi, [rbp - 48]
	mov r15d, 4294180863
	vmovaps xmmword ptr [rdi], xmm0
	and r15d, dword ptr [rdi + 8]
	mov dword ptr [rdi + 8], r15d
	call is_appearance_asset_ready
	test eax, eax
	je .Lf9e66
	mov ecx, dword ptr [r14]
	lea eax, [rcx + 1]
	mov dword ptr [r14], eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 15
	pop rax
	push 30
	pop rdx
	cmove edx, eax
	xor eax, eax
	cmp ecx, edx
	jb .Lf9e6c
	mov r14d, r15d
	lea rdi, [rbp - 48]
	or r14d, 262144
	mov dword ptr [rdi + 8], r14d
	call is_appearance_asset_ready
	test eax, eax
	cmove r14d, r15d
	mov dword ptr [rbx + 8], r14d
	jmp .Lf9deb
.Lf9e66:
	and dword ptr [r14], 0
	xor eax, eax
.Lf9e6c:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size wait_for_asset_variant, . - wait_for_asset_variant
.endif

// Asks by native whether every component of a model group is loaded.
.ifndef FROM_C_are_model_components_ready
	.section .text.are_model_components_ready,"ax",@progbits
	.globl are_model_components_ready
	.type are_model_components_ready,@function
are_model_components_ready:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15d, edi
	lea rdi, [rbp - 56]
	lea r13, [rbp - 52]
	mov rbx, rdx
	mov dword ptr [rdi], esi
	mov rsi, r13
	call get_look_item_list
	mov r14, rax
	mov eax, r15d
	lea rcx, [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	shl rbx, 32
	mov qword ptr [rcx], rax
	movsxd rcx, dword ptr [r13]
	lea rax, [rbp - 112]
	vmovups ymmword ptr [rax], ymm0
	mov eax, ecx
	mov qword ptr [rbp - 48], rcx
	sar eax, 31
	andn r15d, eax, ecx
	xor eax, eax
	push 2
	pop r13
.Lfb0bc:
	mov r12, rax
	cmp r15, rax
	je .Lfb0f7
	mov eax, dword ptr [r14 + 4*r12]
	and qword ptr [rbp - 112], 0
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	lea rsi, [rbp - 80]
	mov edx, r13d
	lea rcx, [rbp - 112]
	or rax, rbx
	mov qword ptr [rbp - 72], rax
	vzeroupper
	call call_native_guarded
	test byte ptr [rbp - 112], 1
	lea rax, [r12 + 1]
	jne .Lfb0bc
.Lfb0f7:
	xor eax, eax
	cmp r12, qword ptr [rbp - 48]
	setge al
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size are_model_components_ready, . - are_model_components_ready
.endif

// Reads a ped's worn items and tags and stores them in one preset slot.
.ifndef FROM_C_store_outfit_preset_slot
	.section .text.store_outfit_preset_slot,"ax",@progbits
	.globl store_outfit_preset_slot
	.type store_outfit_preset_slot,@function
store_outfit_preset_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vxorps xmm0, xmm0, xmm0
	mov ebx, esi
	mov r14, rdi
	vmovups ymmword ptr [rbp - 96], ymm0
	vzeroupper
	call capture_ped_appearance
	test eax, eax
	js .Lfb713
	mov r12d, eax
	mov rax, qword ptr [rip + ped_appearance_data]
	mov r15b, 1
	cmp dword ptr [rax + 108], 0
	je .Lfb6c5
	mov r13, qword ptr [rax + 112]
	test r13, r13
	je .Lfb6c5
	mov eax, dword ptr [r13]
	xor r15d, r15d
	mov dword ptr [rbp - 44], eax
	jmp .Lfb6cf
.Lfb6c5:
	xor r13d, r13d
	mov dword ptr [rbp - 44], 0
.Lfb6cf:
	mov rdi, r14
	call get_ped_model_key
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov esi, r12d
	mov qword ptr [rbp - 56], rax
	call save_outfit_tag_maps
	mov rdx, qword ptr [rip + ped_appearance_data]
	mov ecx, eax
	mov r14d, eax
	sub ecx, r12d
	movzx r8d, word ptr [rdx + 40]
	movzx r9d, word ptr [rdx + 64]
	test r15b, r15b
	je .Lfb71b
	xor r10d, r10d
	xor r11d, r11d
	xor r15d, r15d
	jmp .Lfb727
.Lfb713:
	xor r13d, r13d
	jmp .Lfb7ed
.Lfb71b:
	mov r11d, dword ptr [r13]
	mov r10d, dword ptr [r13 + 4]
	mov r15d, dword ptr [r13 + 8]
.Lfb727:
	mov edx, r12d
	mov r12, qword ptr [rbp - 56]
	xor r13d, r13d
	lea rdi, [rip + aOutfitsSlotDDI]
	mov esi, ebx
	xor eax, eax
	push r12
	push r15
	push r10
	push r11
	call write_log_line
	add rsp, 32
	mov eax, dword ptr [rip + captured_outfit_header]
	lea rsi, [rbp - 64]
	mov qword ptr [rsi], rax
	push 1
	pop r15
	lea rcx, [rbp - 96]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	mov edx, r15d
	call call_native_guarded
	cmp ebx, 30
	jle .Lfb782
	cmp ebx, 31
	jne .Lfb7a8
	mov rbx, qword ptr [rip + captured_outfit_buffer]
	jmp .Lfb7c0
.Lfb782:
	mov edi, ebx
	mov rsi, r12
	mov edx, r14d
	call write_preset_slot_pairs
	test eax, eax
	je .Lfb7ed
	mov rax, qword ptr [rip + outfit_config_data]
	movsxd rcx, ebx
	shl rcx, 4
	lea rbx, [rax + rcx + 16]
	jmp .Lfb7e4
.Lfb7a8:
	mov eax, ebx
	mov rcx, qword ptr [rip + outfit_preset_records]
	imul rax, rax, 2056
	lea rbx, [rcx + rax - 65792]
.Lfb7c0:
	mov rsi, qword ptr [rip + outfit_work_buffer]
	mov r12, qword ptr [rbp - 56]
	movsxd rdx, r14d
	lea rdi, [rbx + 16]
	shl rdx, 3
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x5b,0x48,0xf0,0xff
.else
	.byte 0x67,0xe8,0x36,0x46,0xf0,0xff
.endif
	mov qword ptr [rbx], r12
	mov word ptr [rbx + 10], r14w
.Lfb7e4:
	mov eax, dword ptr [rbp - 44]
	mov r13d, r15d
	mov dword ptr [rbx + 12], eax
.Lfb7ed:
	mov eax, r13d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size store_outfit_preset_slot, . - store_outfit_preset_slot
.endif

// Compacts the preset pool and writes a slot's item pairs, logging when the file is full.
.ifndef FROM_C_write_preset_slot_pairs
	.section .text.write_preset_slot_pairs,"ax",@progbits
	.globl write_preset_slot_pairs
	.type write_preset_slot_pairs,@function
write_preset_slot_pairs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, edi
	mov rdi, qword ptr [rip + outfit_config_data]
	mov r10d, edx
	movsxd r8, eax
	shl r8, 4
	movzx r9d, word ptr [rdi + r8 + 26]
	mov ecx, dword ptr [rdi + 8]
	sub r10d, r9d
	add r10d, ecx
	cmp r10d, 1665
	jb .Lfb860
	mov esi, eax
	lea rdi, [rip + aOutfitsPresets]
	mov r8d, 1664
	xor eax, eax
	xor ebx, ebx
	call write_log_line
	mov byte ptr [rip + has_preset_slot_pairs], 1
.Lfb853:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lfb860:
	lea rax, [rdi + r8 + 16]
	movzx r10d, word ptr [rax + 8]
	lea r11d, [r9 + r10]
	mov ebx, r10d
.Lfb871:
	cmp r11, rcx
	jae .Lfb890
	mov r15, qword ptr [rdi + 8*r11 + 3072]
	mov r14d, ebx
	inc r11
	inc ebx
	mov qword ptr [rdi + 8*r14 + 3072], r15
	jmp .Lfb871
.Lfb890:
	sub ecx, r9d
	xor r11d, r11d
	mov dword ptr [rdi + 8], ecx
.Lfb899:
	cmp r11, 496
	je .Lfb8bd
	movzx ebx, word ptr [rdi + r11 + 24]
	cmp bx, r10w
	jbe .Lfb8b7
	sub ebx, r9d
	mov word ptr [rdi + r11 + 24], bx
.Lfb8b7:
	add r11, 16
	jmp .Lfb899
.Lfb8bd:
	xor r9d, r9d
	test edx, edx
	cmove rsi, r9
	mov qword ptr [rax], rsi
	mov eax, 0
	mov word ptr [rdi + r8 + 24], cx
	mov word ptr [rdi + r8 + 26], dx
	cmovg eax, edx
	and dword ptr [rdi + r8 + 28], 0
	mov rdx, qword ptr [rip + outfit_work_buffer]
	push 1
	pop rbx
.Lfb8ed:
	cmp rax, r9
	je .Lfb853
	mov esi, dword ptr [rdx + 8*r9]
	mov r8d, ecx
	inc ecx
	mov dword ptr [rdi + 8*r8 + 3072], esi
	mov esi, dword ptr [rdx + 8*r9 + 4]
	inc r9
	mov dword ptr [rdi + 8*r8 + 3076], esi
	mov dword ptr [rdi + 8], ecx
	jmp .Lfb8ed
	.size write_preset_slot_pairs, . - write_preset_slot_pairs
.endif

// Stores the player's current look in a preset slot when it is empty or for another model.
.ifndef FROM_C_save_default_player_outfit
	.section .text.save_default_player_outfit,"ax",@progbits
	.globl save_default_player_outfit
	.type save_default_player_outfit,@function
save_default_player_outfit:
	cmp dword ptr [rip + outfit_request_countdown], 0
	je .Lfbf90
	ret
.Lfbf90:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	lea rdi, [rbp - 32]
	lea rsi, [rbp - 44]
	call get_player_position
	test eax, eax
	je .Lfbfed
	lea rdi, [rbp - 32]
	call get_protagonist_index_fccd6
	mov ebx, eax
	mov rax, qword ptr [rip + outfit_preset_records]
	mov ecx, ebx
	imul rcx, rcx, 2056
	cmp word ptr [rax + rcx + 10], 0
	je .Lfbfe3
	add rax, rcx
	lea rdi, [rbp - 32]
	mov r14, qword ptr [rax]
	call get_ped_model_key
	cmp r14, rax
	je .Lfbfed
.Lfbfe3:
	or ebx, 32
	mov edi, ebx
	call save_player_outfit_slot
.Lfbfed:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size save_default_player_outfit, . - save_default_player_outfit
.endif

// Stores the player's current outfit in the given preset slot.
.ifndef FROM_C_save_player_outfit_slot
	.section .text.save_player_outfit_slot,"ax",@progbits
	.globl save_player_outfit_slot
	.type save_player_outfit_slot,@function
save_player_outfit_slot:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	lea rdi, [rbp - 32]
	lea rsi, [rbp - 44]
	call get_player_position
	test eax, eax
	je .Lfcd32
	lea rdi, [rbp - 32]
	mov esi, ebx
	call store_outfit_preset_slot
	jmp .Lfcd34
.Lfcd32:
	xor eax, eax
.Lfcd34:
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size save_player_outfit_slot, . - save_player_outfit_slot
.endif

// Writes the outfit presets file, or hands it to the loader, and shows the result.
.ifndef FROM_C_save_outfits_config
	.section .text.save_outfits_config,"ax",@progbits
	.globl save_outfits_config
	.type save_outfits_config,@function
save_outfits_config:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rip + outfit_config_data]
	movabs rax, 8725742284590924
	mov qword ptr [r14], rax
	lea rdi, [r14 + 16]
	mov eax, dword ptr [r14 + 8]
	lea esi, [8*rax + 3056]
	lea ebx, [8*rax + 3072]
	call compute_fnv1a_checksum
	mov dword ptr [r14 + 12], eax
	call get_loader_file_channel
	test rax, rax
	je .Lfe2b8
	push 2
	pop rsi
	mov rdi, rax
	mov edx, ebx
	call post_outfit_file_request
	lea rdi, [rip + aSaving]
	jmp .Lfe2f0
.Lfe2b8:
	call get_old_loader_block
	test rax, rax
	je .Lfe2cb
	lea rdi, [rip + aLoaderUpdateNe_2]
	jmp .Lfe2f0
.Lfe2cb:
	lea rdi, [rip + aDataLeonidaCon]
	mov rsi, r14
	mov edx, ebx
	call write_file_atomically
	test eax, eax
	lea rax, [rip + aWriteError]
	lea rdi, [rip + data_259566]
	cmovs rdi, rax
.Lfe2f0:
	call translate_text
	mov rdi, rax
	pop rbx
	pop r14
	pop rbp
	jmp set_outfit_status_text
	.size save_outfits_config, . - save_outfits_config
.endif

// Validates and upgrades loaded preset data and shows the status.
.ifndef FROM_C_load_outfit_presets_data
	.section .text.load_outfit_presets_data,"ax",@progbits
	.globl load_outfit_presets_data
	.type load_outfit_presets_data,@function
load_outfit_presets_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, qword ptr [rip + outfit_config_data]
	movzx r12d, word ptr [rbx + 4]
	mov r14d, edi
	cmp r12w, 2
	push 32
	pop rax
	mov ecx, 230
	cmove ecx, eax
	xor r13d, r13d
	cmp r12w, 1
	mov eax, 3072
	cmovne r13d, ecx
	cmp r12w, 4
	lea r15d, [8*r13 + 352]
	cmovne eax, r15d
	cmp edi, eax
	jge .Lfeaf0
.Lfeaca:
	xor eax, eax
	mov ecx, 768
	mov rdi, rbx
	test r14d, r14d
	rep stosd dword ptr es:[rdi], eax
	lea rax, [rip + aDamagedFileNot]
	lea rdi, [rip + aNoPresetsSaved]
	cmovg rdi, rax
	jmp .Lfec62
.Lfeaf0:
	lea ecx, [r12 - 5]
	cmp cx, -4
	jb .Lfec4f
	cmp dword ptr [rbx], 826691404
	jne .Lfec4f
	movzx ecx, word ptr [rbx + 6]
	cmp r12w, 4
	push 31
	pop rdx
	push 21
	pop rsi
	cmove esi, edx
	cmp esi, ecx
	jne .Lfec4f
	mov r8d, dword ptr [rbx + 8]
	cmp r12w, 4
	mov ecx, 1664
	mov edx, 1024
	cmove edx, ecx
	cmp r8d, edx
	ja .Lfec4f
	lea eax, [rax + 8*r8]
	cmp r14d, eax
	jne .Lfec4f
	lea rdi, [rbx + 16]
	lea esi, [r14 - 16]
	mov qword ptr [rbp - 48], r8
	call compute_fnv1a_checksum
	mov rdx, qword ptr [rbp - 48]
	cmp eax, dword ptr [rbx + 12]
	jne .Lfec4f
	cmp r12w, 4
	je .Lfec15
	mov edi, 3072
	mov esi, r15d
	shl edx, 3
	lea r12d, [8*r13]
	call move_preset_bytes_up
	mov edi, 512
	mov esi, 352
	mov edx, r12d
	call move_preset_bytes_up
	vmovups xmm0, xmmword ptr [rbx + 336]
	mov edx, 1840
	mov eax, r13d
	xor esi, esi
	lea rdi, [rbx + 8*rax + 512]
	sub edx, r12d
	vmovups xmmword ptr [rbx + 496], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 368], ymm0
	vmovups ymmword ptr [rbx + 400], ymm0
	vmovups ymmword ptr [rbx + 432], ymm0
	vmovups ymmword ptr [rbx + 464], ymm0
	vmovups ymmword ptr [rbx + 336], ymm0
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x02,0x14,0xf0,0xff
.else
	.byte 0x67,0xe8,0xdd,0x11,0xf0,0xff
.endif
	lea rdi, [rbx + 2352]
	mov ecx, 720
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	mov dword ptr [rbx + 4], 2031620
.Lfec15:
	xor eax, eax
.Lfec17:
	cmp rax, 230
	je .Lfec7d
	cmp qword ptr [rbx + 8*rax + 512], 0
	je .Lfec2f
.Lfec2a:
	inc rax
	jmp .Lfec17
.Lfec2f:
	mov rcx, rax
.Lfec32:
	cmp rcx, 229
	je .Lfec2a
	cmp qword ptr [rbx + 8*rcx + 520], 0
	lea rcx, [rcx + 1]
	je .Lfec32
	jmp .Lfeaca
.Lfec4f:
	mov ecx, 768
	xor eax, eax
	mov rdi, rbx
	rep stosd dword ptr es:[rdi], eax
	lea rdi, [rip + aDamagedFileNot]
.Lfec62:
	call translate_text
	mov rdi, rax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_outfit_status_text
.Lfec7d:
	mov eax, dword ptr [rbx + 8]
	xor ecx, ecx
.Lfec82:
	lea rdx, [rcx + 16]
	cmp rdx, 512
	je .Lfecb3
	movzx esi, word ptr [rbx + rcx + 26]
	cmp esi, 255
	ja .Lfeaca
	movzx ecx, word ptr [rbx + rcx + 24]
	add esi, ecx
	mov rcx, rdx
	cmp esi, eax
	jbe .Lfec82
	jmp .Lfeaca
.Lfecb3:
	xor eax, eax
	lea rdi, [rip + data_25a6bf]
.Lfecbc:
	cmp rax, 720
	je .Lfec62
	mov byte ptr [rbx + rax + 2375], 0
	add rax, 24
	jmp .Lfecbc
	.size load_outfit_presets_data, . - load_outfit_presets_data
.endif

// Stores the outfit file status text and redraws.
.ifndef FROM_C_set_outfit_status_text
	.section .text.set_outfit_status_text,"ax",@progbits
	.globl set_outfit_status_text
	.type set_outfit_status_text,@function
set_outfit_status_text:
	push rbp
	mov rbp, rsp
	mov rdx, rdi
	lea rdi, [rip + outfit_files_data_2e2680]
	lea rsi, [rip + outfit_status_text_size]
	call copy_utf8_string
	inc dword ptr [rip + game_native_call_count]
	pop rbp
	ret
	.size set_outfit_status_text, . - set_outfit_status_text
.endif

// Copies a block within the preset buffer from high to low address order.
.ifndef FROM_C_move_preset_bytes_up
	.section .text.move_preset_bytes_up,"ax",@progbits
	.globl move_preset_bytes_up
	.type move_preset_bytes_up,@function
move_preset_bytes_up:
	mov r8, qword ptr [rip + outfit_config_data]
	mov ecx, edi
	movsxd rax, edx
	mov edx, esi
	lea rcx, [rcx + r8 - 1]
	lea rdx, [rdx + r8 - 1]
.Lfed96:
	test rax, rax
	jle .Lfeda8
	mov sil, byte ptr [rdx + rax]
	mov byte ptr [rcx + rax], sil
	dec rax
	jmp .Lfed96
.Lfeda8:
	ret
	.size move_preset_bytes_up, . - move_preset_bytes_up
.endif
