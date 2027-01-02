// The exact code of loader/outfits.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Reads or writes the outfits JSON file for the menu.
.ifndef FROM_C_handle_outfits_file_request
	.section .text.handle_outfits_file_request,"ax",@progbits
	.globl handle_outfits_file_request
	.type handle_outfits_file_request,@function
handle_outfits_file_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1928
	mov ebx, esi
	mov r14, rdi
	lea rdi, [rip + aDataLeonidaCon_18]
	lea rsi, [rbp - 288]
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .L384ee
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .L384dc
	test ebx, ebx
	jne .L38502
	lea rdi, [rip + aDataLeonidaCon_8]
	lea rsi, [rbp - 288]
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .L38bbb
.L384dc:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .L38571
.L384ee:
	test ebx, ebx
	je .L3856f
	cmp word ptr [rbp - 280], 36864
	mov eax, 4294967274
	jge .L38571
.L38502:
	cmp r14, 352
	jb .L38568
	cmp dword ptr [rip + request_payload_buffer], 826691404
	jne .L38568
	movzx r15d, word ptr [rip + request_payload_body]
	mov eax, 32
	mov r13d, 230
	mov ecx, 31
	mov r12d, 21
	mov edi, 30
	cmp r15d, 2
	cmove r13d, eax
	xor eax, eax
	cmp r15d, 4
	cmove r12d, ecx
	cmovne edi, eax
	lea ebx, [8*r13]
	cmp r15d, 1
	cmove ebx, eax
	lea eax, [r15 - 5]
	cmp ax, -4
	jae .L38583
.L38568:
	mov eax, 4294967274
	jmp .L38571
.L3856f:
	xor eax, eax
.L38571:
	add rsp, 1928
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L38583:
	movzx ecx, word ptr [rip + outfits_data_370e1f6]
	cmp r15d, 4
	mov edx, 1664
	mov eax, 1024
	cmove eax, edx
	cmp r12d, ecx
	jne .L38568
	mov r8d, dword ptr [rip + goodloader_status_bits]
	cmp r8d, eax
	ja .L38568
	mov r11d, r12d
	lea eax, [rdi + 2*rdi]
	shl r11d, 4
	lea rcx, [r11 + 16]
	add ebx, ecx
	lea r9d, [rbx + 8*rax]
	lea eax, [r9 + 8*r8]
	cmp r14, rax
	jne .L38568
	mov qword ptr [rbp - 48], rcx
	lea r10d, [r12 - 1]
	mov eax, 16
	mov ecx, 2166136261
	lea rsi, [rip + request_payload_buffer]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L385f0:
	movzx edx, byte ptr [rax + rsi]
	inc rax
	xor edx, ecx
	imul ecx, edx, 16777619
	cmp r14, rax
	jne .L385f0
	cmp ecx, dword ptr [rip + is_goodloader_allowed]
	jne .L38568
	mov qword ptr [rbp - 72], rdi
	lea rdi, [rip + outfit_list_json]
	lea rdx, [rip + aCfgversionUPai]
	mov esi, 131072
	mov ecx, r15d
	xor eax, eax
	mov qword ptr [rbp - 112], r8
	mov r14, r11
	mov dword ptr [rbp - 80], r10d
	mov qword ptr [rbp - 88], r9
	call qword ptr [rip + snprintf_ptr]
	mov ecx, eax
	xor edx, edx
	mov eax, 4294967212
	cmp ecx, 131072
	cmovb edx, ecx
	jae .L38571
	cmp r15d, 1
	jne .L38be1
	lea rcx, [rip + byte_a816a4]
.L3866a:
	mov r15d, 131072
	lea rax, [rip + outfit_list_json]
	mov qword ptr [rbp - 48], rdx
	sub r15, rdx
	lea rdi, [rax + rdx]
	lea rdx, [rip + aSSlots]
	xor eax, eax
	mov rsi, r15
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
	mov ecx, eax
	mov eax, 4294967212
	cmp r15, rcx
	jbe .L38571
	add qword ptr [rbp - 48], rcx
	lea rdi, [rbp - 1952]
	mov edx, 1664
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov ecx, ebx
	lea rdx, [rip + request_payload_buffer]
	mov eax, dword ptr [rbp - 88]
	mov ebx, dword ptr [rbp - 80]
	xor r13d, r13d
	xor edi, edi
	lea rsi, [rdx + rcx]
	mov qword ptr [rbp - 128], rcx
	lea rcx, [rcx + rdx + 1]
	mov qword ptr [rbp - 136], rsi
	mov esi, dword ptr [rbp - 72]
	mov qword ptr [rbp - 104], rcx
	mov rcx, qword ptr [rbp - 112]
	lea r14, [rdx + rax]
	lea rax, [rax + rdx + 12]
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 152], r14
	mov qword ptr [rbp - 168], rsi
	mov esi, r12d
	mov qword ptr [rbp - 144], rsi
.L3871c:
	mov qword ptr [rbp - 56], r13
	shl r13, 4
	mov r8d, 4294967274
	movzx esi, word ptr [r13 + rdx + 26]
	cmp esi, 255
	ja .L38d76
	movzx r15d, word ptr [r13 + rdx + 24]
	lea eax, [rsi + r15]
	cmp eax, ecx
	ja .L38d76
	mov rdx, qword ptr [r13 + rdx + 16]
	test esi, esi
	sete al
	test rdx, rdx
	setne cl
	or cl, al
	cmp cl, 1
	jne .L38d76
	lea eax, [8*r15]
	mov dword ptr [rbp - 92], edi
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 88], rdx
	lea rdi, [r14 + rax]
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 160], rdi
	call validate_outfit_values
	test eax, eax
	je .L38568
	mov rcx, qword ptr [rbp - 48]
	mov r12d, 131072
	lea rax, [rip + outfit_list_json]
	lea rdx, [rip + aIndexUSlot]
	sub r12, rcx
	lea rdi, [rax + rcx]
	xor eax, eax
	mov rcx, qword ptr [rbp - 56]
	mov rsi, r12
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
	mov eax, eax
	mov qword ptr [rbp - 80], r15
	cmp r12, rax
	jbe .L38ceb
	mov rcx, qword ptr [rbp - 48]
	lea rdx, [rip + outfit_list_json]
	mov r12d, 131072
	add rcx, rax
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rdx + rcx]
	mov r15, rcx
	sub r12, rcx
	cmp rax, rbx
	jne .L3881f
	mov rsi, r12
	lea rdx, [rip + aUndo]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	jns .L3883c
	jmp .L38ceb
.L3881f:
	lea ecx, [rax + 1]
	mov rsi, r12
	lea rdx, [rip + aU]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
.L3883c:
	mov r14d, eax
	cmp r12, r14
	jbe .L38ceb
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 168]
	add r14, r15
	cmp rax, rcx
	jae .L3899d
	mov rcx, qword ptr [rbp - 136]
	lea rax, [8*rax]
	mov r15, rbx
	lea rbx, [rax + 2*rax]
	cmp byte ptr [rcx + rbx + 23], 0
	jne .L38568
	mov r12d, 131072
	lea rax, [rip + outfit_list_json]
	lea rdx, [rip + aName]
	sub r12, r14
	lea rdi, [rax + r14]
	xor eax, eax
	mov rsi, r12
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
	mov eax, eax
	lea rcx, [rip + request_payload_buffer]
	cmp r12, rax
	jbe .L38ceb
	add rbx, qword ptr [rbp - 128]
	add r14, rax
	movzx eax, byte ptr [rcx + rbx]
	test al, al
	je .L3895e
	mov rbx, qword ptr [rbp - 104]
.L388d7:
	movzx ecx, al
	cmp cl, 92
	je .L388e4
	cmp ecx, 34
	jne .L38906
.L388e4:
	mov r12d, 131072
	lea rax, [rip + outfit_list_json]
	lea rdx, [rip + aC]
	sub r12, r14
	lea rdi, [rax + r14]
	xor eax, eax
	mov rsi, r12
	jmp .L38934
.L38906:
	mov r12d, 131072
	lea rax, [rip + outfit_list_json]
	sub r12, r14
	lea rdi, [rax + r14]
	mov rsi, r12
	cmp cl, 31
	ja .L3892b
	lea rdx, [rip + aU04x]
	jmp .L38932
.L3892b:
	lea rdx, [rip + aC_0]
.L38932:
	xor eax, eax
.L38934:
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
	mov eax, eax
	cmp r12, rax
	jbe .L38ceb
	add r14, rax
	movzx eax, byte ptr [rbx]
	inc rbx
	test al, al
	jne .L388d7
.L3895e:
	mov r12d, 131072
	lea rax, [rip + outfit_list_json]
	lea rdx, [rip + text_a9ed2a]
	sub r12, r14
	lea rdi, [rax + r14]
	xor eax, eax
	mov rsi, r12
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
	mov eax, eax
	cmp r12, rax
	jbe .L38ceb
	mov rbx, r15
	add r14, rax
.L3899d:
	lea rax, [rip + outfit_list_json]
	mov r15, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 88]
	mov r12d, 131072
	lea rdx, [rip + aModel0x016llxB]
	lea rdi, [rax + r14]
	lea rax, [rip + request_payload_buffer]
	sub r12, r14
	mov r8d, dword ptr [r13 + rax + 28]
	mov rax, qword ptr [rbp - 64]
	mov rsi, r12
	mov r9d, r15d
	mov dword ptr [rsp], eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
	mov eax, eax
	lea r13, [rip + byte_a816a4]
	cmp r12, rax
	jbe .L38ceb
	add r14, rax
	cmp dword ptr [rbp - 64], 0
	je .L38a90
	mov qword ptr [rbp - 48], rbx
	mov ebx, r15d
	movzx eax, byte ptr [rbp + rbx - 1952]
	lea ecx, [rax + 1]
	mov byte ptr [rbp + rbx - 1952], cl
	test al, al
	jne .L38568
	lea rax, [rip + outfit_list_json]
	mov r12d, 131072
	lea rdx, [rip + aSHash0x08xVari]
	mov rcx, r13
	lea rdi, [rax + r14]
	mov rax, qword ptr [rbp - 160]
	sub r12, r14
	mov rsi, r12
	mov r8d, dword ptr [rax]
	mov r9d, dword ptr [rax + 4]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
	mov eax, eax
	cmp r12, rax
	jbe .L38ceb
	add r14, rax
	mov rax, qword ptr [rbp - 64]
	cmp eax, 1
	jne .L38b19
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + outfits_text_a89d78]
	jmp .L38a93
.L38a90:
	mov rcx, r13
.L38a93:
	mov r12d, 131072
	lea rax, [rip + outfit_list_json]
	lea r8, [rip + outfits_text_a87c7d]
	lea rdx, [rip + aSS_4]
	mov qword ptr [rbp - 48], r14
	sub r12, r14
	cmp qword ptr [rbp - 56], rbx
	lea rdi, [rax + r14]
	mov rsi, r12
	cmove r8, r13
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r14, qword ptr [rbp - 152]
	test eax, eax
	js .L38ceb
	mov rcx, qword ptr [rbp - 112]
	mov eax, eax
	lea rdx, [rip + request_payload_buffer]
	cmp r12, rax
	jbe .L38ceb
	mov edi, dword ptr [rbp - 92]
	mov r13, qword ptr [rbp - 56]
	add edi, dword ptr [rbp - 64]
	add qword ptr [rbp - 48], rax
	add qword ptr [rbp - 104], 24
	inc r13
	cmp r13, qword ptr [rbp - 144]
	jne .L3871c
	jmp .L38d0e
.L38b19:
	mov rcx, qword ptr [rbp - 72]
	add rcx, qword ptr [rbp - 120]
	mov r13d, eax
	lea rdx, [rbp - 1951]
	xor r15d, r15d
	dec r13
	add rbx, rdx
	mov qword ptr [rbp - 72], rcx
.L38b38:
	movzx eax, byte ptr [rbx + r15]
	lea ecx, [rax + 1]
	mov byte ptr [rbx + r15], cl
	test al, al
	jne .L38568
	lea rax, [rip + outfit_list_json]
	mov r12d, 131072
	lea rdx, [rip + aSHash0x08xVari]
	lea rcx, [rip + outfits_text_a87c7d]
	lea rdi, [rax + r14]
	mov rax, qword ptr [rbp - 72]
	sub r12, r14
	mov rsi, r12
	mov r8d, dword ptr [rax + 8*r15 - 4]
	mov r9d, dword ptr [rax + 8*r15]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
	mov eax, eax
	cmp r12, rax
	jbe .L38ceb
	add r14, rax
	inc r15
	cmp r13, r15
	jne .L38b38
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + outfits_text_a89d78]
	lea r13, [rip + byte_a816a4]
	jmp .L38a93
.L38bbb:
	cmp word ptr [rbp - 280], 36863
	mov eax, 4294967274
	jg .L38571
	cmp qword ptr [rbp - 216], r14
	je .L38502
	jmp .L38571
.L38be1:
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + request_payload_buffer]
	mov r8, qword ptr [rcx + rax]
	test r8, r8
	je .L38c58
	mov r15d, 131072
	lea rax, [rip + outfit_list_json]
	mov qword ptr [rbp - 48], rdx
	lea rcx, [rip + byte_a816a4]
	sub r15, rdx
	lea rdi, [rax + rdx]
	lea rdx, [rip + aS0x016llx]
	xor eax, eax
	mov rsi, r15
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
	mov ecx, eax
	cmp r15d, eax
	mov eax, 4294967212
	jbe .L38571
	mov rdx, qword ptr [rbp - 48]
	mov eax, ecx
	mov rsi, r14
	mov edi, 1
	add rdx, rax
	lea rax, [rip + request_payload_buffer]
	jmp .L38c5d
.L38c58:
	mov rsi, r14
	xor edi, edi
.L38c5d:
	mov ecx, r13d
	lea rax, [rsi + rax + 24]
	mov r14d, 1
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 56], rax
	jmp .L38c7e
.L38c75:
	inc r14
	cmp qword ptr [rbp - 64], r14
	je .L38cf5
.L38c7e:
	mov rax, qword ptr [rbp - 56]
	mov r8, qword ptr [rax + 8*r14 - 8]
	test r8, r8
	je .L38c75
	mov eax, edi
	cmp r14, rax
	jne .L38568
	mov r13d, 131072
	lea rax, [rip + outfit_list_json]
	mov dword ptr [rbp - 48], edi
	mov r15, rdx
	lea rcx, [rip + outfits_text_a87c7d]
	sub r13, rdx
	lea rdi, [rax + rdx]
	lea rdx, [rip + aS0x016llx]
	xor eax, eax
	mov rsi, r13
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .L38ceb
	mov ecx, eax
	mov eax, 4294967212
	cmp r13, rcx
	jbe .L38571
	mov edi, dword ptr [rbp - 48]
	mov rdx, r15
	add rdx, rcx
	inc edi
	jmp .L38c75
.L38ceb:
	mov eax, 4294967212
	jmp .L38571
.L38cf5:
	test edi, edi
	lea rax, [rip + byte_a816a4]
	lea rcx, [rip + outfits_text_a9edd0]
	cmove rcx, rax
	jmp .L3866a
.L38d0e:
	mov r8d, 4294967274
	cmp edi, ecx
	jne .L38d76
	mov rax, qword ptr [rbp - 48]
	mov ebx, 131072
	lea rdi, [rip + outfit_list_json]
	lea rdx, [rip + outfits_text_a98770]
	sub rbx, rax
	add rdi, rax
	xor eax, eax
	mov rsi, rbx
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	mov edx, eax
	mov eax, eax
	mov r8d, 4294967212
	setns cl
	cmp rbx, rax
	seta al
	test cl, al
	je .L38d76
	add edx, dword ptr [rbp - 48]
	js .L38d7e
	lea rdi, [rip + aDataLeonidaCon_18]
	lea rsi, [rip + outfit_list_json]
	call write_file_atomically
	jmp .L38571
.L38d76:
	mov eax, r8d
	jmp .L38571
.L38d7e:
	mov eax, edx
	jmp .L38571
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
	.size handle_outfits_file_request, . - handle_outfits_file_request
.endif

// Unsure: checks a list of outfit hash and value pairs for allowed entries.
.ifndef FROM_C_validate_outfit_values
	.section .text.validate_outfit_values,"ax",@progbits
	.globl validate_outfit_values
	.type validate_outfit_values,@function
validate_outfit_values:
	mov eax, 1
	test esi, esi
	je .L4343e
	mov ecx, dword ptr [rdi]
	xor eax, eax
	mov edx, ecx
	and edx, 4294966272
	cmp edx, 4042326016
	je .L4343e
	test ecx, ecx
	je .L4343e
	mov eax, 1
	cmp esi, 1
	je .L4343e
	mov eax, esi
	xor ecx, ecx
	xor edx, edx
	xor esi, esi
	dec rax
	jmp .L433c7
.L433a8:
	mov r8d, dword ptr [rdi + 8*rdx + 12]
	mov esi, 1
	xor ecx, ecx
	not r8d
	test r8d, 2139095040
	je .L43430
.L433c0:
	inc rdx
	cmp eax, edx
	je .L43426
.L433c7:
	mov r8d, dword ptr [rdi + 8*rdx + 8]
	test ecx, ecx
	je .L433e0
	cmp r8d, 4042326528
	jne .L4342b
	dec ecx
	jmp .L433c0
	nop dword ptr [rax]
.L433e0:
	mov ecx, r8d
	and ecx, 4294966272
	cmp ecx, 4042326016
	jne .L4340e
	cmp r8d, 4042326529
	je .L433a8
	test r8d, 512
	jne .L4343f
	movzx ecx, r8b
	mov esi, 1
	jmp .L433c0
.L4340e:
	xor ecx, ecx
	test r8d, r8d
	je .L43430
	mov r8d, 0
	test esi, esi
	mov esi, 0
	je .L433c0
	jmp .L43433
.L43426:
	mov r8b, 1
	jmp .L43433
.L4342b:
	mov ecx, 1
.L43430:
	xor r8d, r8d
.L43433:
	test ecx, ecx
	sete al
	and al, r8b
	movzx eax, al
.L4343e:
	ret
.L4343f:
	xor r8d, r8d
	xor ecx, ecx
	jmp .L43433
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
	.size validate_outfit_values, . - validate_outfit_values
.endif

// Reads or writes the outfits JSON file for the menu.
.ifndef FROM_C_handle_outfits_file_request_a5040
	.section .text.handle_outfits_file_request_a5040,"ax",@progbits
	.globl handle_outfits_file_request_a5040
	.type handle_outfits_file_request_a5040,@function
handle_outfits_file_request_a5040:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1928
	mov ebx, esi
	mov r14, rdi
	lea rdi, [rip + aDataLeonidaCon_18]
	lea rsi, [rbp - 288]
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .La50ae
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .La509c
	test ebx, ebx
	jne .La50c2
	lea rdi, [rip + aDataLeonidaCon_8]
	lea rsi, [rbp - 288]
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .La577b
.La509c:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .La5131
.La50ae:
	test ebx, ebx
	je .La512f
	cmp word ptr [rbp - 280], 36864
	mov eax, 4294967274
	jge .La5131
.La50c2:
	cmp r14, 352
	jb .La5128
	cmp dword ptr [rip + request_payload_buffer_v1003], 826691404
	jne .La5128
	movzx r15d, word ptr [rip + request_payload_body_v1003]
	mov eax, 32
	mov r13d, 230
	mov ecx, 31
	mov r12d, 21
	mov edi, 30
	cmp r15d, 2
	cmove r13d, eax
	xor eax, eax
	cmp r15d, 4
	cmove r12d, ecx
	cmovne edi, eax
	lea ebx, [8*r13]
	cmp r15d, 1
	cmove ebx, eax
	lea eax, [r15 - 5]
	cmp ax, -4
	jae .La5143
.La5128:
	mov eax, 4294967274
	jmp .La5131
.La512f:
	xor eax, eax
.La5131:
	add rsp, 1928
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La5143:
	movzx ecx, word ptr [rip + outfits_data_44e4716]
	cmp r15d, 4
	mov edx, 1664
	mov eax, 1024
	cmove eax, edx
	cmp r12d, ecx
	jne .La5128
	mov r8d, dword ptr [rip + goodloader_status_bits_v1003]
	cmp r8d, eax
	ja .La5128
	mov r11d, r12d
	lea eax, [rdi + 2*rdi]
	shl r11d, 4
	lea rcx, [r11 + 16]
	add ebx, ecx
	lea r9d, [rbx + 8*rax]
	lea eax, [r9 + 8*r8]
	cmp r14, rax
	jne .La5128
	mov qword ptr [rbp - 48], rcx
	lea r10d, [r12 - 1]
	mov eax, 16
	mov ecx, 2166136261
	lea rsi, [rip + request_payload_buffer_v1003]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La51b0:
	movzx edx, byte ptr [rax + rsi]
	inc rax
	xor edx, ecx
	imul ecx, edx, 16777619
	cmp r14, rax
	jne .La51b0
	cmp ecx, dword ptr [rip + is_goodloader_allowed_v1003]
	jne .La5128
	mov qword ptr [rbp - 72], rdi
	lea rdi, [rip + outfit_list_json_v1003]
	lea rdx, [rip + aCfgversionUPai]
	mov esi, 131072
	mov ecx, r15d
	xor eax, eax
	mov qword ptr [rbp - 112], r8
	mov r14, r11
	mov dword ptr [rbp - 80], r10d
	mov qword ptr [rbp - 88], r9
	call qword ptr [rip + snprintf_ptr]
	mov ecx, eax
	xor edx, edx
	mov eax, 4294967212
	cmp ecx, 131072
	cmovb edx, ecx
	jae .La5131
	cmp r15d, 1
	jne .La57a1
	lea rcx, [rip + byte_a816a4]
.La522a:
	mov r15d, 131072
	lea rax, [rip + outfit_list_json_v1003]
	mov qword ptr [rbp - 48], rdx
	sub r15, rdx
	lea rdi, [rax + rdx]
	lea rdx, [rip + aSSlots]
	xor eax, eax
	mov rsi, r15
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
	mov ecx, eax
	mov eax, 4294967212
	cmp r15, rcx
	jbe .La5131
	add qword ptr [rbp - 48], rcx
	lea rdi, [rbp - 1952]
	mov edx, 1664
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov ecx, ebx
	lea rdx, [rip + request_payload_buffer_v1003]
	mov eax, dword ptr [rbp - 88]
	mov ebx, dword ptr [rbp - 80]
	xor r13d, r13d
	xor edi, edi
	lea rsi, [rdx + rcx]
	mov qword ptr [rbp - 128], rcx
	lea rcx, [rcx + rdx + 1]
	mov qword ptr [rbp - 136], rsi
	mov esi, dword ptr [rbp - 72]
	mov qword ptr [rbp - 104], rcx
	mov rcx, qword ptr [rbp - 112]
	lea r14, [rdx + rax]
	lea rax, [rax + rdx + 12]
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 152], r14
	mov qword ptr [rbp - 168], rsi
	mov esi, r12d
	mov qword ptr [rbp - 144], rsi
.La52dc:
	mov qword ptr [rbp - 56], r13
	shl r13, 4
	mov r8d, 4294967274
	movzx esi, word ptr [r13 + rdx + 26]
	cmp esi, 255
	ja .La5936
	movzx r15d, word ptr [r13 + rdx + 24]
	lea eax, [rsi + r15]
	cmp eax, ecx
	ja .La5936
	mov rdx, qword ptr [r13 + rdx + 16]
	test esi, esi
	sete al
	test rdx, rdx
	setne cl
	or cl, al
	cmp cl, 1
	jne .La5936
	lea eax, [8*r15]
	mov dword ptr [rbp - 92], edi
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 88], rdx
	lea rdi, [r14 + rax]
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 160], rdi
	call validate_outfit_values_aff20
	test eax, eax
	je .La5128
	mov rcx, qword ptr [rbp - 48]
	mov r12d, 131072
	lea rax, [rip + outfit_list_json_v1003]
	lea rdx, [rip + aIndexUSlot]
	sub r12, rcx
	lea rdi, [rax + rcx]
	xor eax, eax
	mov rcx, qword ptr [rbp - 56]
	mov rsi, r12
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
	mov eax, eax
	mov qword ptr [rbp - 80], r15
	cmp r12, rax
	jbe .La58ab
	mov rcx, qword ptr [rbp - 48]
	lea rdx, [rip + outfit_list_json_v1003]
	mov r12d, 131072
	add rcx, rax
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rdx + rcx]
	mov r15, rcx
	sub r12, rcx
	cmp rax, rbx
	jne .La53df
	mov rsi, r12
	lea rdx, [rip + aUndo]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	jns .La53fc
	jmp .La58ab
.La53df:
	lea ecx, [rax + 1]
	mov rsi, r12
	lea rdx, [rip + aU]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
.La53fc:
	mov r14d, eax
	cmp r12, r14
	jbe .La58ab
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 168]
	add r14, r15
	cmp rax, rcx
	jae .La555d
	mov rcx, qword ptr [rbp - 136]
	lea rax, [8*rax]
	mov r15, rbx
	lea rbx, [rax + 2*rax]
	cmp byte ptr [rcx + rbx + 23], 0
	jne .La5128
	mov r12d, 131072
	lea rax, [rip + outfit_list_json_v1003]
	lea rdx, [rip + aName]
	sub r12, r14
	lea rdi, [rax + r14]
	xor eax, eax
	mov rsi, r12
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
	mov eax, eax
	lea rcx, [rip + request_payload_buffer_v1003]
	cmp r12, rax
	jbe .La58ab
	add rbx, qword ptr [rbp - 128]
	add r14, rax
	movzx eax, byte ptr [rcx + rbx]
	test al, al
	je .La551e
	mov rbx, qword ptr [rbp - 104]
.La5497:
	movzx ecx, al
	cmp cl, 92
	je .La54a4
	cmp ecx, 34
	jne .La54c6
.La54a4:
	mov r12d, 131072
	lea rax, [rip + outfit_list_json_v1003]
	lea rdx, [rip + aC]
	sub r12, r14
	lea rdi, [rax + r14]
	xor eax, eax
	mov rsi, r12
	jmp .La54f4
.La54c6:
	mov r12d, 131072
	lea rax, [rip + outfit_list_json_v1003]
	sub r12, r14
	lea rdi, [rax + r14]
	mov rsi, r12
	cmp cl, 31
	ja .La54eb
	lea rdx, [rip + aU04x]
	jmp .La54f2
.La54eb:
	lea rdx, [rip + aC_0]
.La54f2:
	xor eax, eax
.La54f4:
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
	mov eax, eax
	cmp r12, rax
	jbe .La58ab
	add r14, rax
	movzx eax, byte ptr [rbx]
	inc rbx
	test al, al
	jne .La5497
.La551e:
	mov r12d, 131072
	lea rax, [rip + outfit_list_json_v1003]
	lea rdx, [rip + text_a9ed2a]
	sub r12, r14
	lea rdi, [rax + r14]
	xor eax, eax
	mov rsi, r12
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
	mov eax, eax
	cmp r12, rax
	jbe .La58ab
	mov rbx, r15
	add r14, rax
.La555d:
	lea rax, [rip + outfit_list_json_v1003]
	mov r15, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 88]
	mov r12d, 131072
	lea rdx, [rip + aModel0x016llxB]
	lea rdi, [rax + r14]
	lea rax, [rip + request_payload_buffer_v1003]
	sub r12, r14
	mov r8d, dword ptr [r13 + rax + 28]
	mov rax, qword ptr [rbp - 64]
	mov rsi, r12
	mov r9d, r15d
	mov dword ptr [rsp], eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
	mov eax, eax
	lea r13, [rip + byte_a816a4]
	cmp r12, rax
	jbe .La58ab
	add r14, rax
	cmp dword ptr [rbp - 64], 0
	je .La5650
	mov qword ptr [rbp - 48], rbx
	mov ebx, r15d
	movzx eax, byte ptr [rbp + rbx - 1952]
	lea ecx, [rax + 1]
	mov byte ptr [rbp + rbx - 1952], cl
	test al, al
	jne .La5128
	lea rax, [rip + outfit_list_json_v1003]
	mov r12d, 131072
	lea rdx, [rip + aSHash0x08xVari]
	mov rcx, r13
	lea rdi, [rax + r14]
	mov rax, qword ptr [rbp - 160]
	sub r12, r14
	mov rsi, r12
	mov r8d, dword ptr [rax]
	mov r9d, dword ptr [rax + 4]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
	mov eax, eax
	cmp r12, rax
	jbe .La58ab
	add r14, rax
	mov rax, qword ptr [rbp - 64]
	cmp eax, 1
	jne .La56d9
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + outfits_text_a89d78]
	jmp .La5653
.La5650:
	mov rcx, r13
.La5653:
	mov r12d, 131072
	lea rax, [rip + outfit_list_json_v1003]
	lea r8, [rip + outfits_text_a87c7d]
	lea rdx, [rip + aSS_4]
	mov qword ptr [rbp - 48], r14
	sub r12, r14
	cmp qword ptr [rbp - 56], rbx
	lea rdi, [rax + r14]
	mov rsi, r12
	cmove r8, r13
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r14, qword ptr [rbp - 152]
	test eax, eax
	js .La58ab
	mov rcx, qword ptr [rbp - 112]
	mov eax, eax
	lea rdx, [rip + request_payload_buffer_v1003]
	cmp r12, rax
	jbe .La58ab
	mov edi, dword ptr [rbp - 92]
	mov r13, qword ptr [rbp - 56]
	add edi, dword ptr [rbp - 64]
	add qword ptr [rbp - 48], rax
	add qword ptr [rbp - 104], 24
	inc r13
	cmp r13, qword ptr [rbp - 144]
	jne .La52dc
	jmp .La58ce
.La56d9:
	mov rcx, qword ptr [rbp - 72]
	add rcx, qword ptr [rbp - 120]
	mov r13d, eax
	lea rdx, [rbp - 1951]
	xor r15d, r15d
	dec r13
	add rbx, rdx
	mov qword ptr [rbp - 72], rcx
.La56f8:
	movzx eax, byte ptr [rbx + r15]
	lea ecx, [rax + 1]
	mov byte ptr [rbx + r15], cl
	test al, al
	jne .La5128
	lea rax, [rip + outfit_list_json_v1003]
	mov r12d, 131072
	lea rdx, [rip + aSHash0x08xVari]
	lea rcx, [rip + outfits_text_a87c7d]
	lea rdi, [rax + r14]
	mov rax, qword ptr [rbp - 72]
	sub r12, r14
	mov rsi, r12
	mov r8d, dword ptr [rax + 8*r15 - 4]
	mov r9d, dword ptr [rax + 8*r15]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
	mov eax, eax
	cmp r12, rax
	jbe .La58ab
	add r14, rax
	inc r15
	cmp r13, r15
	jne .La56f8
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rip + outfits_text_a89d78]
	lea r13, [rip + byte_a816a4]
	jmp .La5653
.La577b:
	cmp word ptr [rbp - 280], 36863
	mov eax, 4294967274
	jg .La5131
	cmp qword ptr [rbp - 216], r14
	je .La50c2
	jmp .La5131
.La57a1:
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rip + request_payload_buffer_v1003]
	mov r8, qword ptr [rcx + rax]
	test r8, r8
	je .La5818
	mov r15d, 131072
	lea rax, [rip + outfit_list_json_v1003]
	mov qword ptr [rbp - 48], rdx
	lea rcx, [rip + byte_a816a4]
	sub r15, rdx
	lea rdi, [rax + rdx]
	lea rdx, [rip + aS0x016llx]
	xor eax, eax
	mov rsi, r15
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
	mov ecx, eax
	cmp r15d, eax
	mov eax, 4294967212
	jbe .La5131
	mov rdx, qword ptr [rbp - 48]
	mov eax, ecx
	mov rsi, r14
	mov edi, 1
	add rdx, rax
	lea rax, [rip + request_payload_buffer_v1003]
	jmp .La581d
.La5818:
	mov rsi, r14
	xor edi, edi
.La581d:
	mov ecx, r13d
	lea rax, [rsi + rax + 24]
	mov r14d, 1
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 56], rax
	jmp .La583e
.La5835:
	inc r14
	cmp qword ptr [rbp - 64], r14
	je .La58b5
.La583e:
	mov rax, qword ptr [rbp - 56]
	mov r8, qword ptr [rax + 8*r14 - 8]
	test r8, r8
	je .La5835
	mov eax, edi
	cmp r14, rax
	jne .La5128
	mov r13d, 131072
	lea rax, [rip + outfit_list_json_v1003]
	mov dword ptr [rbp - 48], edi
	mov r15, rdx
	lea rcx, [rip + outfits_text_a87c7d]
	sub r13, rdx
	lea rdi, [rax + rdx]
	lea rdx, [rip + aS0x016llx]
	xor eax, eax
	mov rsi, r13
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	js .La58ab
	mov ecx, eax
	mov eax, 4294967212
	cmp r13, rcx
	jbe .La5131
	mov edi, dword ptr [rbp - 48]
	mov rdx, r15
	add rdx, rcx
	inc edi
	jmp .La5835
.La58ab:
	mov eax, 4294967212
	jmp .La5131
.La58b5:
	test edi, edi
	lea rax, [rip + byte_a816a4]
	lea rcx, [rip + outfits_text_a9edd0]
	cmove rcx, rax
	jmp .La522a
.La58ce:
	mov r8d, 4294967274
	cmp edi, ecx
	jne .La5936
	mov rax, qword ptr [rbp - 48]
	mov ebx, 131072
	lea rdi, [rip + outfit_list_json_v1003]
	lea rdx, [rip + outfits_text_a98770]
	sub rbx, rax
	add rdi, rax
	xor eax, eax
	mov rsi, rbx
	call qword ptr [rip + snprintf_ptr]
	test eax, eax
	mov edx, eax
	mov eax, eax
	mov r8d, 4294967212
	setns cl
	cmp rbx, rax
	seta al
	test cl, al
	je .La5936
	add edx, dword ptr [rbp - 48]
	js .La593e
	lea rdi, [rip + aDataLeonidaCon_18]
	lea rsi, [rip + outfit_list_json_v1003]
	call write_file_atomically_93410
	jmp .La5131
.La5936:
	mov eax, r8d
	jmp .La5131
.La593e:
	mov eax, edx
	jmp .La5131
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
	.size handle_outfits_file_request_a5040, . - handle_outfits_file_request_a5040
.endif

// Unsure: checks a list of outfit hash and value pairs for allowed entries.
.ifndef FROM_C_validate_outfit_values_aff20
	.section .text.validate_outfit_values_aff20,"ax",@progbits
	.globl validate_outfit_values_aff20
	.type validate_outfit_values_aff20,@function
validate_outfit_values_aff20:
	mov eax, 1
	test esi, esi
	je .Lafffe
	mov ecx, dword ptr [rdi]
	xor eax, eax
	mov edx, ecx
	and edx, 4294966272
	cmp edx, 4042326016
	je .Lafffe
	test ecx, ecx
	je .Lafffe
	mov eax, 1
	cmp esi, 1
	je .Lafffe
	mov eax, esi
	xor ecx, ecx
	xor edx, edx
	xor esi, esi
	dec rax
	jmp .Laff87
.Laff68:
	mov r8d, dword ptr [rdi + 8*rdx + 12]
	mov esi, 1
	xor ecx, ecx
	not r8d
	test r8d, 2139095040
	je .Lafff0
.Laff80:
	inc rdx
	cmp eax, edx
	je .Laffe6
.Laff87:
	mov r8d, dword ptr [rdi + 8*rdx + 8]
	test ecx, ecx
	je .Laffa0
	cmp r8d, 4042326528
	jne .Laffeb
	dec ecx
	jmp .Laff80
	nop dword ptr [rax]
.Laffa0:
	mov ecx, r8d
	and ecx, 4294966272
	cmp ecx, 4042326016
	jne .Laffce
	cmp r8d, 4042326529
	je .Laff68
	test r8d, 512
	jne .Laffff
	movzx ecx, r8b
	mov esi, 1
	jmp .Laff80
.Laffce:
	xor ecx, ecx
	test r8d, r8d
	je .Lafff0
	mov r8d, 0
	test esi, esi
	mov esi, 0
	je .Laff80
	jmp .Lafff3
.Laffe6:
	mov r8b, 1
	jmp .Lafff3
.Laffeb:
	mov ecx, 1
.Lafff0:
	xor r8d, r8d
.Lafff3:
	test ecx, ecx
	sete al
	and al, r8b
	movzx eax, al
.Lafffe:
	ret
.Laffff:
	xor r8d, r8d
	xor ecx, ecx
	jmp .Lafff3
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
	.size validate_outfit_values_aff20, . - validate_outfit_values_aff20
.endif
