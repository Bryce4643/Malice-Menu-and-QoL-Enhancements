// The exact code of loader/language.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Reads and parses language.json and writes the translations for the menu.
.ifndef FROM_C_load_language_file
	.section .text.load_language_file,"ax",@progbits
	.globl load_language_file
	.type load_language_file,@function
load_language_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 856
	mov rbx, rdx
	mov r12, rsi
	mov r13d, edi
	call create_data_folders
	lea rdi, [rip + aDataLeonidaLan_0]
	lea rsi, [rip + aDataLeonidaLan_1]
	lea rdx, [rbp - 896]
	call move_file_to_folder
	cmp byte ptr [rbp - 896], 0
	je .L34f51
	lea rdi, [rbp - 896]
	call log_line
.L34f51:
	lea rdi, [rip + aDataLeonidaLan_1]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L34fba
	mov edi, 2097153
	mov r15, rax
	call qword ptr [rip + malloc_ptr]
	mov r14, rax
	test rax, rax
	je .L34fc8
	mov esi, 1
	mov edx, 2097153
	mov rdi, r14
	mov rcx, r15
	mov qword ptr [rbp - 192], rbx
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov qword ptr [rbp - 112], rax
	cmp dword ptr [rcx], 0
	je .L34fd9
	mov rdi, r15
	call qword ptr [rip + ferror_ptr]
	mov ebx, eax
	jmp .L34fe4
.L34fba:
	call qword ptr [rip + __error_ptr]
	xor r15d, r15d
	sub r15d, dword ptr [rax]
	jmp .L35000
.L34fc8:
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	mov r15d, 4294967284
	jmp .L34ff7
.L34fd9:
	mov eax, 262
	bextr ebx, dword ptr [r15 + 16], eax
.L34fe4:
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	mov r15d, 4294967291
	test ebx, ebx
	je .L35015
.L34ff7:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.L35000:
	mov eax, r15d
	add rsp, 856
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L35015:
	mov rbx, qword ptr [rbp - 112]
	cmp rbx, 2097153
	jb .L35046
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	lea rdi, [rip + aHelperDataLeon]
	mov esi, 2097152
	xor eax, eax
	call log_printf
	mov r15d, 4294967269
	jmp .L35000
.L35046:
	lea rdi, [rbx + rbx + 196610]
	cmp r13d, 1048576
	mov r15d, 1048576
	cmovb r15d, r13d
	call qword ptr [rip + malloc_ptr]
	mov rdi, rax
	test rax, rax
	je .L35170
	mov rax, rbx
	add rbx, r14
	mov rcx, r14
	mov qword ptr [rip + json_parse_cursor], r14
	mov dword ptr [rip + language_text_count], 0
	mov qword ptr [rip + json_parse_end], rbx
	cmp rax, 3
	jb .L350bf
	movzx eax, word ptr [r14]
	movzx ecx, byte ptr [r14 + 2]
	xor eax, 48111
	xor ecx, 191
	or cx, ax
	mov rcx, r14
	jne .L350bf
	lea rcx, [r14 + 3]
	mov qword ptr [rip + json_parse_cursor], rcx
.L350bf:
	mov qword ptr [rbp - 168], r12
	cmp rcx, rbx
	jae .L35106
	movabs rax, 4294977024
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L350e0:
	movzx edx, byte ptr [rcx]
	cmp rdx, 32
	ja .L35106
	bt rax, rdx
	jae .L35106
	inc rcx
	mov qword ptr [rip + json_parse_cursor], rcx
	cmp rcx, rbx
	jne .L350e0
	mov rcx, rbx
	jmp .L3576a
.L35106:
	cmp rcx, rbx
	jae .L3576a
	cmp byte ptr [rcx], 123
	lea rax, [rcx + 1]
	mov qword ptr [rip + json_parse_cursor], rax
	jne .L35767
	mov rcx, qword ptr [rbp - 112]
	mov dword ptr [rbp - 76], r15d
	movabs r15, 4294977024
	mov qword ptr [rbp - 56], rdi
	lea rcx, [rdi + rcx + 196609]
	mov qword ptr [rbp - 152], rcx
	cmp rax, rbx
	jae .L35189
.L3514d:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .L35189
	bt r15, rcx
	jae .L35189
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, rbx
	jne .L3514d
	mov rax, rbx
	jmp .L35199
.L35170:
	mov r15d, 4294967284
.L35176:
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, r14
	call rbx
	jmp .L357ed
.L35189:
	cmp rax, rbx
	jae .L35199
	xor edx, edx
	cmp byte ptr [rax], 125
	je .L35729
.L35199:
	lea r9, [rdi + 196608]
	lea rcx, [rdi + 196609]
	xor r12d, r12d
	mov qword ptr [rbp - 96], 0
	mov dword ptr [rbp - 124], 0
	mov dword ptr [rbp - 120], 0
	mov qword ptr [rbp - 176], rcx
	mov qword ptr [rbp - 64], r9
	cmp rax, rbx
	jae .L351ee
.L351d0:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .L351ee
	bt r15, rcx
	jae .L351ee
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, rbx
	jne .L351d0
.L351ee:
	mov rdi, r9
	call json_parse_string
	mov rcx, qword ptr [rip + json_parse_cursor]
	test eax, eax
	js .L35926
	mov rdi, qword ptr [rbp - 56]
	cmp rcx, rbx
	jae .L3522e
	.byte 0x66,0x90
.L35210:
	movzx eax, byte ptr [rcx]
	cmp rax, 32
	ja .L3522e
	bt r15, rax
	jae .L3522e
	inc rcx
	mov qword ptr [rip + json_parse_cursor], rcx
	cmp rcx, rbx
	jne .L35210
.L3522e:
	cmp rcx, rbx
	jae .L3576a
	cmp byte ptr [rcx], 58
	jne .L3576a
	inc rcx
	mov qword ptr [rip + json_parse_cursor], rcx
	cmp rcx, rbx
	jae .L3526e
	nop
.L35250:
	movzx eax, byte ptr [rcx]
	cmp rax, 32
	ja .L3526e
	bt r15, rax
	jae .L3526e
	inc rcx
	mov qword ptr [rip + json_parse_cursor], rcx
	cmp rcx, rbx
	jne .L35250
.L3526e:
	mov edi, r12d
	add rdi, qword ptr [rbp - 152]
	mov qword ptr [rbp - 88], rdi
	call json_parse_string
	test eax, eax
	js .L3592f
	mov r9, qword ptr [rbp - 64]
	mov r11d, eax
	mov rdi, qword ptr [rbp - 56]
	mov qword ptr [rbp - 104], r12
	mov r12d, 2166136261
	movzx eax, byte ptr [r9]
	test al, al
	je .L352d9
	mov rcx, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 88]
	lea r10, [rip + language_pointer_a35d10]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L352c0:
	movzx eax, al
	xor eax, r12d
	imul r12d, eax, 16777619
	movzx eax, byte ptr [rcx]
	inc rcx
	test al, al
	jne .L352c0
	jmp .L352e4
.L352d9:
	mov rdx, qword ptr [rbp - 88]
	lea r10, [rip + language_pointer_a35d10]
.L352e4:
	mov rax, rdx
	jmp .L352f7
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L352f0:
	mov cl, 41
.L352f2:
	mov byte ptr [rax], cl
	inc rax
.L352f7:
	movzx ecx, byte ptr [rax]
	cmp ecx, 60
	je .L35310
	cmp ecx, 62
	je .L352f0
	test ecx, ecx
	jne .L352f2
	jmp .L35314
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L35310:
	mov cl, 40
	jmp .L352f2
.L35314:
	cmp byte ptr [rdx], 0
	movzx esi, byte ptr [r9]
	je .L354d3
	mov eax, 2166136261
	mov byte ptr [rbp - 41], sil
	test sil, sil
	je .L35355
	mov rcx, qword ptr [rbp - 176]
	mov edx, esi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35340:
	movzx edx, dl
	xor edx, eax
	imul eax, edx, 16777619
	movzx edx, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .L35340
.L35355:
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35360:
	mov rdx, qword ptr [r10 + 8*rcx]
	movzx r8d, byte ptr [rdx]
	test r8b, r8b
	je .L353a3
	inc rdx
	mov esi, 2166136261
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L35380:
	movzx r8d, r8b
	xor r8d, esi
	imul esi, r8d, 16777619
	movzx r8d, byte ptr [rdx]
	inc rdx
	test r8b, r8b
	jne .L35380
	cmp eax, esi
	jne .L353b0
	jmp .L354b4
.L353a3:
	mov esi, 2166136261
	cmp eax, esi
	je .L354b4
.L353b0:
	inc rcx
	cmp rcx, 32
	jne .L35360
	mov rdi, r9
	lea rsi, [rip + aGamers]
	mov qword ptr [rbp - 72], r11
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .L354b4
	mov rdi, r9
	lea rsi, [rip + aGoodfeelings]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .L354b4
	mov rdi, r9
	lea rsi, [rip + aGoodfeelings_0]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .L354b4
	mov rdi, r9
	lea rsi, [rip + aHttp]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .L354b4
	mov rdi, r9
	lea rsi, [rip + aHttps]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .L354b4
	mov rdi, r9
	lea rsi, [rip + aDiscordGg]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .L354b4
	mov rdi, r9
	lea rsi, [rip + aWww]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	je .L35570
.L354b4:
	mov eax, dword ptr [rbp - 124]
	mov rdx, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 96]
	inc eax
	mov byte ptr [rdx], 0
	mov dword ptr [rbp - 124], eax
	mov dword ptr [rip + language_text_count], eax
.L354cd:
	movzx esi, byte ptr [rbp - 41]
	jmp .L354d7
.L354d3:
	mov rcx, qword ptr [rbp - 96]
.L354d7:
	cmp sil, 95
	jne .L354e0
	mov byte ptr [rdx], 0
.L354e0:
	cmp ecx, 16383
	ja .L3550b
	mov eax, ecx
	mov edx, dword ptr [rbp - 120]
	inc ecx
	lea rax, [rax + 2*rax]
	mov dword ptr [rdi + 4*rax], r12d
	mov r12, qword ptr [rbp - 104]
	mov dword ptr [rdi + 4*rax + 4], edx
	inc edx
	mov dword ptr [rbp - 120], edx
	mov dword ptr [rdi + 4*rax + 8], r12d
	jmp .L3550f
.L3550b:
	mov r12, qword ptr [rbp - 104]
.L3550f:
	mov rax, qword ptr [rip + json_parse_cursor]
	mov qword ptr [rbp - 96], rcx
	cmp rax, rbx
	jae .L3553e
	nop
.L35520:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .L3553e
	bt r15, rcx
	jae .L3553e
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, rbx
	jne .L35520
.L3553e:
	cmp rax, rbx
	jae .L35767
	movzx ecx, byte ptr [rax]
	cmp ecx, 44
	jne .L35720
	inc rax
	lea r12d, [r12 + r11 + 1]
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, rbx
	jb .L351d0
	jmp .L351ee
.L35570:
	xor ecx, ecx
	jmp .L3559e
.L35574:
	mov rdi, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 64]
	mov r11, qword ptr [rbp - 72]
	cmp dword ptr [rbp - 116], r8d
	jne .L354b4
.L3558a:
	mov rcx, qword ptr [rbp - 184]
	inc rcx
	cmp rcx, 15
	je .L3570b
.L3559e:
	lea rax, [rip + language_pointer_a35e10]
	mov rdi, r9
	mov qword ptr [rbp - 184], rcx
	mov rsi, qword ptr [rax + 8*rcx]
	mov qword ptr [rbp - 136], rsi
	call qword ptr [rip + strstr_ptr]
	mov r9, qword ptr [rbp - 64]
	mov qword ptr [rbp - 160], rax
	test rax, rax
	je .L3558a
	mov rdi, qword ptr [rbp - 136]
	call qword ptr [rip + strlen_ptr]
	mov rdi, qword ptr [rbp - 160]
	mov qword ptr [rbp - 144], rax
	mov dword ptr [rbp - 116], 0
	jmp .L3563a
.L355f4:
	mov rax, qword ptr [rbp - 144]
	movzx eax, byte ptr [rdi + rax]
	mov ecx, eax
	lea edx, [rax - 58]
	and cl, -33
	add cl, -91
	cmp cl, -26
	setb cl
	cmp dl, -10
	setb dl
	cmp al, 95
	setne al
	and al, dl
	and al, cl
	movzx eax, al
.L35622:
	add rdi, qword ptr [rbp - 144]
	add dword ptr [rbp - 116], eax
	call qword ptr [rip + strstr_ptr]
	mov rdi, rax
	test rax, rax
	je .L35667
.L3563a:
	mov rsi, qword ptr [rbp - 136]
	cmp rdi, qword ptr [rbp - 64]
	je .L355f4
	movzx ecx, byte ptr [rdi - 1]
	xor eax, eax
	cmp cl, 95
	je .L35622
	lea edx, [rcx - 58]
	cmp dl, -11
	ja .L35622
	and cl, -33
	add cl, -91
	cmp cl, -27
	jbe .L355f4
	jmp .L35622
.L35667:
	mov rdi, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 136]
	call qword ptr [rip + strstr_ptr]
	xor r8d, r8d
	jmp .L356d0
.L3567d:
	mov rcx, qword ptr [rbp - 144]
	movzx ecx, byte ptr [rax + rcx]
	mov edx, ecx
	lea edi, [rcx - 58]
	and dl, -33
	add dl, -91
	cmp dl, -26
	setb dl
	cmp dil, -10
	setb dil
	cmp cl, 95
	setne cl
	and cl, dil
	and cl, dl
	movzx ecx, cl
.L356af:
	add rax, qword ptr [rbp - 144]
	add r8d, ecx
	mov dword ptr [rbp - 160], r8d
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	mov r8d, dword ptr [rbp - 160]
.L356d0:
	test rax, rax
	je .L35574
	mov rsi, qword ptr [rbp - 136]
	cmp rax, qword ptr [rbp - 88]
	je .L3567d
	movzx edx, byte ptr [rax - 1]
	xor ecx, ecx
	cmp dl, 95
	je .L356af
	lea edi, [rdx - 58]
	cmp dil, -11
	ja .L356af
	and dl, -33
	add dl, -91
	cmp dl, -27
	jbe .L3567d
	jmp .L356af
.L3570b:
	mov rdi, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 96]
	mov r11, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 88]
	jmp .L354cd
.L35720:
	cmp ecx, 125
	jne .L35767
	mov rdx, qword ptr [rbp - 96]
.L35729:
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, rbx
	jae .L35815
.L3573c:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .L35815
	bt r15, rcx
	jae .L35815
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, rbx
	jne .L3573c
	jmp .L35821
.L35767:
	mov rcx, rax
.L3576a:
	cmp qword ptr [rbp - 112], 0
	mov r15d, 1
	je .L357b8
	mov r12d, 1
	cmp r14, rcx
	jae .L357be
	mov rax, r14
	mov edx, 1
	inc rax
	nop dword ptr [rax]
.L35790:
	mov esi, r15d
	inc r12d
	xor r15d, r15d
	cmp byte ptr [rax - 1], 10
	sete r15b
	cmove r12d, edx
	add r15d, esi
	cmp rax, rcx
	jae .L357be
	cmp rax, rbx
	lea rax, [rax + 1]
	jb .L35790
	jmp .L357be
.L357b8:
	mov r12d, 1
.L357be:
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, r14
	call rbx
	lea rdi, [rip + aHelperDataLeon_0]
	mov esi, r15d
	mov edx, r12d
	xor eax, eax
	call log_printf
	mov r15d, 4294967210
.L357e6:
	mov r12, qword ptr [rbp - 168]
.L357ed:
	mov esi, dword ptr [rip + language_text_count]
	test esi, esi
	je .L35805
	lea rdi, [rip + aHelperDataLeon_1]
	xor eax, eax
	call log_printf
.L35805:
	lea rax, [rip + language_text_buffer]
	mov qword ptr [r12], rax
	jmp .L35000
.L35815:
	mov rcx, rax
	cmp rax, rbx
	jb .L3576a
.L35821:
	mov r12, rdx
	lea rcx, [rip + compare_int_pairs]
	mov edx, 12
	mov rbx, rdi
	mov r15d, r12d
	mov rsi, r15
	call qword ptr [rip + qsort_ptr]
	mov rcx, r12
	test ecx, ecx
	je .L3593f
	mov eax, dword ptr [rbx + 8]
	mov rsi, qword ptr [rbp - 152]
	xor r10d, r10d
	mov rdx, rcx
	cmp byte ptr [rsi + rax], 0
	setne r10b
	cmp edx, 1
	jne .L35977
	mov r9d, dword ptr [rbp - 76]
.L3586f:
	lea ebx, [8*r10 + 8]
	mov qword ptr [rbp - 104], r10
	cmp ebx, r9d
	ja .L35949
	mov rax, qword ptr [rbp - 104]
	test eax, eax
	je .L359db
	mov edx, dword ptr [rbp - 76]
	mov eax, eax
	xor r12d, r12d
	shl rax, 3
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 88], rdx
	mov rdx, qword ptr [rbp - 56]
	add rdx, 8
.L358ac:
	mov r13d, dword ptr [rdx]
	add r13, qword ptr [rbp - 152]
	mov qword ptr [rbp - 112], rdx
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	mov edi, ebx
	lea rax, [rax + rdi + 1]
	cmp rax, qword ptr [rbp - 88]
	ja .L35949
	inc r15
	lea rax, [rip + language_text_buffer]
	mov rsi, r13
	add rdi, rax
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov rdx, qword ptr [rbp - 112]
	mov eax, r12d
	lea rsi, [rip + language_text_buffer]
	add r12, 8
	and eax, -8
	mov ecx, dword ptr [rdx - 8]
	add rdx, 12
	mov dword ptr [rax + rsi + 8], ecx
	mov dword ptr [rax + rsi + 12], ebx
	add ebx, r15d
	cmp qword ptr [rbp - 96], r12
	jne .L358ac
	mov rdi, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 104]
	jmp .L359e1
.L35926:
	mov rdi, qword ptr [rbp - 56]
	jmp .L3576a
.L3592f:
	mov rcx, qword ptr [rip + json_parse_cursor]
	mov rdi, qword ptr [rbp - 56]
	jmp .L3576a
.L3593f:
	cmp r13d, 8
	jae .L359d6
.L35949:
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rbp - 56]
	call rbx
	mov rdi, r14
	call rbx
	mov esi, dword ptr [rbp - 76]
	lea rdi, [rip + aHelperDataLeon_2]
	xor eax, eax
	call log_printf
	mov r15d, 4294967269
	jmp .L357e6
.L35977:
	mov r9d, dword ptr [rbp - 76]
	shl r15, 2
	mov r8, rbx
	mov ecx, 12
	lea rax, [r15 + 2*r15]
	jmp .L3599a
.L3598d:
	add rcx, 12
	cmp rax, rcx
	je .L3586f
.L3599a:
	mov edx, dword ptr [r8 + rcx]
	cmp edx, dword ptr [r8 + rcx - 12]
	je .L3598d
	mov edx, dword ptr [r8 + rcx + 8]
	mov rsi, qword ptr [rbp - 152]
	cmp byte ptr [rsi + rdx], 0
	je .L3598d
	lea rdx, [r8 + rcx]
	mov esi, r10d
	inc r10d
	mov edi, dword ptr [rdx + 8]
	lea rsi, [rsi + 2*rsi]
	mov dword ptr [r8 + 4*rsi + 8], edi
	mov rdx, qword ptr [rdx]
	mov qword ptr [r8 + 4*rsi], rdx
	jmp .L3598d
.L359d6:
	mov ebx, 8
.L359db:
	mov rdi, qword ptr [rbp - 56]
	xor eax, eax
.L359e1:
	mov rcx, qword ptr [rbp - 192]
	mov r12, qword ptr [rbp - 168]
	xor r15d, r15d
	mov dword ptr [rip + language_text_buffer], eax
	mov dword ptr [rip + language_int_37121f4], ebx
	mov dword ptr [rcx], ebx
	jmp .L35176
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
	.size load_language_file, . - load_language_file
.endif

// Reads and parses language.json and writes the translations for the menu.
.ifndef FROM_C_load_language_file_a1ac0
	.section .text.load_language_file_a1ac0,"ax",@progbits
	.globl load_language_file_a1ac0
	.type load_language_file_a1ac0,@function
load_language_file_a1ac0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 856
	mov rbx, rdx
	mov r12, rsi
	mov r13d, edi
	call create_data_folders_92cf0
	lea rdi, [rip + aDataLeonidaLan_0]
	lea rsi, [rip + aDataLeonidaLan_1]
	lea rdx, [rbp - 896]
	call move_file_to_folder_92a00
	cmp byte ptr [rbp - 896], 0
	je .La1b11
	lea rdi, [rbp - 896]
	call log_line_7ede0
.La1b11:
	lea rdi, [rip + aDataLeonidaLan_1]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .La1b7a
	mov edi, 2097153
	mov r15, rax
	call qword ptr [rip + malloc_ptr]
	mov r14, rax
	test rax, rax
	je .La1b88
	mov esi, 1
	mov edx, 2097153
	mov rdi, r14
	mov rcx, r15
	mov qword ptr [rbp - 192], rbx
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov qword ptr [rbp - 112], rax
	cmp dword ptr [rcx], 0
	je .La1b99
	mov rdi, r15
	call qword ptr [rip + ferror_ptr]
	mov ebx, eax
	jmp .La1ba4
.La1b7a:
	call qword ptr [rip + __error_ptr]
	xor r15d, r15d
	sub r15d, dword ptr [rax]
	jmp .La1bc0
.La1b88:
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	mov r15d, 4294967284
	jmp .La1bb7
.La1b99:
	mov eax, 262
	bextr ebx, dword ptr [r15 + 16], eax
.La1ba4:
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	mov r15d, 4294967291
	test ebx, ebx
	je .La1bd5
.La1bb7:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.La1bc0:
	mov eax, r15d
	add rsp, 856
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La1bd5:
	mov rbx, qword ptr [rbp - 112]
	cmp rbx, 2097153
	jb .La1c06
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	lea rdi, [rip + aHelperDataLeon]
	mov esi, 2097152
	xor eax, eax
	call log_printf_7eef0
	mov r15d, 4294967269
	jmp .La1bc0
.La1c06:
	lea rdi, [rbx + rbx + 196610]
	cmp r13d, 1048576
	mov r15d, 1048576
	cmovb r15d, r13d
	call qword ptr [rip + malloc_ptr]
	mov rdi, rax
	test rax, rax
	je .La1d30
	mov rax, rbx
	add rbx, r14
	mov rcx, r14
	mov qword ptr [rip + json_parse_cursor_v1003], r14
	mov dword ptr [rip + language_text_count_v1003], 0
	mov qword ptr [rip + json_parse_end_v1003], rbx
	cmp rax, 3
	jb .La1c7f
	movzx eax, word ptr [r14]
	movzx ecx, byte ptr [r14 + 2]
	xor eax, 48111
	xor ecx, 191
	or cx, ax
	mov rcx, r14
	jne .La1c7f
	lea rcx, [r14 + 3]
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
.La1c7f:
	mov qword ptr [rbp - 168], r12
	cmp rcx, rbx
	jae .La1cc6
	movabs rax, 4294977024
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1ca0:
	movzx edx, byte ptr [rcx]
	cmp rdx, 32
	ja .La1cc6
	bt rax, rdx
	jae .La1cc6
	inc rcx
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
	cmp rcx, rbx
	jne .La1ca0
	mov rcx, rbx
	jmp .La232a
.La1cc6:
	cmp rcx, rbx
	jae .La232a
	cmp byte ptr [rcx], 123
	lea rax, [rcx + 1]
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	jne .La2327
	mov rcx, qword ptr [rbp - 112]
	mov dword ptr [rbp - 76], r15d
	movabs r15, 4294977024
	mov qword ptr [rbp - 56], rdi
	lea rcx, [rdi + rcx + 196609]
	mov qword ptr [rbp - 152], rcx
	cmp rax, rbx
	jae .La1d49
.La1d0d:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .La1d49
	bt r15, rcx
	jae .La1d49
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, rbx
	jne .La1d0d
	mov rax, rbx
	jmp .La1d59
.La1d30:
	mov r15d, 4294967284
.La1d36:
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, r14
	call rbx
	jmp .La23ad
.La1d49:
	cmp rax, rbx
	jae .La1d59
	xor edx, edx
	cmp byte ptr [rax], 125
	je .La22e9
.La1d59:
	lea r9, [rdi + 196608]
	lea rcx, [rdi + 196609]
	xor r12d, r12d
	mov qword ptr [rbp - 96], 0
	mov dword ptr [rbp - 124], 0
	mov dword ptr [rbp - 120], 0
	mov qword ptr [rbp - 176], rcx
	mov qword ptr [rbp - 64], r9
	cmp rax, rbx
	jae .La1dae
.La1d90:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .La1dae
	bt r15, rcx
	jae .La1dae
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, rbx
	jne .La1d90
.La1dae:
	mov rdi, r9
	call json_parse_string_a5950
	mov rcx, qword ptr [rip + json_parse_cursor_v1003]
	test eax, eax
	js .La24e6
	mov rdi, qword ptr [rbp - 56]
	cmp rcx, rbx
	jae .La1dee
	.byte 0x66,0x90
.La1dd0:
	movzx eax, byte ptr [rcx]
	cmp rax, 32
	ja .La1dee
	bt r15, rax
	jae .La1dee
	inc rcx
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
	cmp rcx, rbx
	jne .La1dd0
.La1dee:
	cmp rcx, rbx
	jae .La232a
	cmp byte ptr [rcx], 58
	jne .La232a
	inc rcx
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
	cmp rcx, rbx
	jae .La1e2e
	nop
.La1e10:
	movzx eax, byte ptr [rcx]
	cmp rax, 32
	ja .La1e2e
	bt r15, rax
	jae .La1e2e
	inc rcx
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
	cmp rcx, rbx
	jne .La1e10
.La1e2e:
	mov edi, r12d
	add rdi, qword ptr [rbp - 152]
	mov qword ptr [rbp - 88], rdi
	call json_parse_string_a5950
	test eax, eax
	js .La24ef
	mov r9, qword ptr [rbp - 64]
	mov r11d, eax
	mov rdi, qword ptr [rbp - 56]
	mov qword ptr [rbp - 104], r12
	mov r12d, 2166136261
	movzx eax, byte ptr [r9]
	test al, al
	je .La1e99
	mov rcx, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 88]
	lea r10, [rip + language_pointer_a391e0]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1e80:
	movzx eax, al
	xor eax, r12d
	imul r12d, eax, 16777619
	movzx eax, byte ptr [rcx]
	inc rcx
	test al, al
	jne .La1e80
	jmp .La1ea4
.La1e99:
	mov rdx, qword ptr [rbp - 88]
	lea r10, [rip + language_pointer_a391e0]
.La1ea4:
	mov rax, rdx
	jmp .La1eb7
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.La1eb0:
	mov cl, 41
.La1eb2:
	mov byte ptr [rax], cl
	inc rax
.La1eb7:
	movzx ecx, byte ptr [rax]
	cmp ecx, 60
	je .La1ed0
	cmp ecx, 62
	je .La1eb0
	test ecx, ecx
	jne .La1eb2
	jmp .La1ed4
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.La1ed0:
	mov cl, 40
	jmp .La1eb2
.La1ed4:
	cmp byte ptr [rdx], 0
	movzx esi, byte ptr [r9]
	je .La2093
	mov eax, 2166136261
	mov byte ptr [rbp - 41], sil
	test sil, sil
	je .La1f15
	mov rcx, qword ptr [rbp - 176]
	mov edx, esi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1f00:
	movzx edx, dl
	xor edx, eax
	imul eax, edx, 16777619
	movzx edx, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .La1f00
.La1f15:
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1f20:
	mov rdx, qword ptr [r10 + 8*rcx]
	movzx r8d, byte ptr [rdx]
	test r8b, r8b
	je .La1f63
	inc rdx
	mov esi, 2166136261
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La1f40:
	movzx r8d, r8b
	xor r8d, esi
	imul esi, r8d, 16777619
	movzx r8d, byte ptr [rdx]
	inc rdx
	test r8b, r8b
	jne .La1f40
	cmp eax, esi
	jne .La1f70
	jmp .La2074
.La1f63:
	mov esi, 2166136261
	cmp eax, esi
	je .La2074
.La1f70:
	inc rcx
	cmp rcx, 32
	jne .La1f20
	mov rdi, r9
	lea rsi, [rip + aGamers]
	mov qword ptr [rbp - 72], r11
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .La2074
	mov rdi, r9
	lea rsi, [rip + aGoodfeelings]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .La2074
	mov rdi, r9
	lea rsi, [rip + aGoodfeelings_0]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .La2074
	mov rdi, r9
	lea rsi, [rip + aHttp]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .La2074
	mov rdi, r9
	lea rsi, [rip + aHttps]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .La2074
	mov rdi, r9
	lea rsi, [rip + aDiscordGg]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	jne .La2074
	mov rdi, r9
	lea rsi, [rip + aWww]
	call qword ptr [rip + strstr_ptr]
	mov r11, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	test rax, rax
	je .La2130
.La2074:
	mov eax, dword ptr [rbp - 124]
	mov rdx, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 96]
	inc eax
	mov byte ptr [rdx], 0
	mov dword ptr [rbp - 124], eax
	mov dword ptr [rip + language_text_count_v1003], eax
.La208d:
	movzx esi, byte ptr [rbp - 41]
	jmp .La2097
.La2093:
	mov rcx, qword ptr [rbp - 96]
.La2097:
	cmp sil, 95
	jne .La20a0
	mov byte ptr [rdx], 0
.La20a0:
	cmp ecx, 16383
	ja .La20cb
	mov eax, ecx
	mov edx, dword ptr [rbp - 120]
	inc ecx
	lea rax, [rax + 2*rax]
	mov dword ptr [rdi + 4*rax], r12d
	mov r12, qword ptr [rbp - 104]
	mov dword ptr [rdi + 4*rax + 4], edx
	inc edx
	mov dword ptr [rbp - 120], edx
	mov dword ptr [rdi + 4*rax + 8], r12d
	jmp .La20cf
.La20cb:
	mov r12, qword ptr [rbp - 104]
.La20cf:
	mov rax, qword ptr [rip + json_parse_cursor_v1003]
	mov qword ptr [rbp - 96], rcx
	cmp rax, rbx
	jae .La20fe
	nop
.La20e0:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .La20fe
	bt r15, rcx
	jae .La20fe
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, rbx
	jne .La20e0
.La20fe:
	cmp rax, rbx
	jae .La2327
	movzx ecx, byte ptr [rax]
	cmp ecx, 44
	jne .La22e0
	inc rax
	lea r12d, [r12 + r11 + 1]
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, rbx
	jb .La1d90
	jmp .La1dae
.La2130:
	xor ecx, ecx
	jmp .La215e
.La2134:
	mov rdi, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 64]
	mov r11, qword ptr [rbp - 72]
	cmp dword ptr [rbp - 116], r8d
	jne .La2074
.La214a:
	mov rcx, qword ptr [rbp - 184]
	inc rcx
	cmp rcx, 15
	je .La22cb
.La215e:
	lea rax, [rip + language_pointer_a392e0]
	mov rdi, r9
	mov qword ptr [rbp - 184], rcx
	mov rsi, qword ptr [rax + 8*rcx]
	mov qword ptr [rbp - 136], rsi
	call qword ptr [rip + strstr_ptr]
	mov r9, qword ptr [rbp - 64]
	mov qword ptr [rbp - 160], rax
	test rax, rax
	je .La214a
	mov rdi, qword ptr [rbp - 136]
	call qword ptr [rip + strlen_ptr]
	mov rdi, qword ptr [rbp - 160]
	mov qword ptr [rbp - 144], rax
	mov dword ptr [rbp - 116], 0
	jmp .La21fa
.La21b4:
	mov rax, qword ptr [rbp - 144]
	movzx eax, byte ptr [rdi + rax]
	mov ecx, eax
	lea edx, [rax - 58]
	and cl, -33
	add cl, -91
	cmp cl, -26
	setb cl
	cmp dl, -10
	setb dl
	cmp al, 95
	setne al
	and al, dl
	and al, cl
	movzx eax, al
.La21e2:
	add rdi, qword ptr [rbp - 144]
	add dword ptr [rbp - 116], eax
	call qword ptr [rip + strstr_ptr]
	mov rdi, rax
	test rax, rax
	je .La2227
.La21fa:
	mov rsi, qword ptr [rbp - 136]
	cmp rdi, qword ptr [rbp - 64]
	je .La21b4
	movzx ecx, byte ptr [rdi - 1]
	xor eax, eax
	cmp cl, 95
	je .La21e2
	lea edx, [rcx - 58]
	cmp dl, -11
	ja .La21e2
	and cl, -33
	add cl, -91
	cmp cl, -27
	jbe .La21b4
	jmp .La21e2
.La2227:
	mov rdi, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 136]
	call qword ptr [rip + strstr_ptr]
	xor r8d, r8d
	jmp .La2290
.La223d:
	mov rcx, qword ptr [rbp - 144]
	movzx ecx, byte ptr [rax + rcx]
	mov edx, ecx
	lea edi, [rcx - 58]
	and dl, -33
	add dl, -91
	cmp dl, -26
	setb dl
	cmp dil, -10
	setb dil
	cmp cl, 95
	setne cl
	and cl, dil
	and cl, dl
	movzx ecx, cl
.La226f:
	add rax, qword ptr [rbp - 144]
	add r8d, ecx
	mov dword ptr [rbp - 160], r8d
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	mov r8d, dword ptr [rbp - 160]
.La2290:
	test rax, rax
	je .La2134
	mov rsi, qword ptr [rbp - 136]
	cmp rax, qword ptr [rbp - 88]
	je .La223d
	movzx edx, byte ptr [rax - 1]
	xor ecx, ecx
	cmp dl, 95
	je .La226f
	lea edi, [rdx - 58]
	cmp dil, -11
	ja .La226f
	and dl, -33
	add dl, -91
	cmp dl, -27
	jbe .La223d
	jmp .La226f
.La22cb:
	mov rdi, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 96]
	mov r11, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 88]
	jmp .La208d
.La22e0:
	cmp ecx, 125
	jne .La2327
	mov rdx, qword ptr [rbp - 96]
.La22e9:
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, rbx
	jae .La23d5
.La22fc:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .La23d5
	bt r15, rcx
	jae .La23d5
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, rbx
	jne .La22fc
	jmp .La23e1
.La2327:
	mov rcx, rax
.La232a:
	cmp qword ptr [rbp - 112], 0
	mov r15d, 1
	je .La2378
	mov r12d, 1
	cmp r14, rcx
	jae .La237e
	mov rax, r14
	mov edx, 1
	inc rax
	nop dword ptr [rax]
.La2350:
	mov esi, r15d
	inc r12d
	xor r15d, r15d
	cmp byte ptr [rax - 1], 10
	sete r15b
	cmove r12d, edx
	add r15d, esi
	cmp rax, rcx
	jae .La237e
	cmp rax, rbx
	lea rax, [rax + 1]
	jb .La2350
	jmp .La237e
.La2378:
	mov r12d, 1
.La237e:
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, r14
	call rbx
	lea rdi, [rip + aHelperDataLeon_0]
	mov esi, r15d
	mov edx, r12d
	xor eax, eax
	call log_printf_7eef0
	mov r15d, 4294967210
.La23a6:
	mov r12, qword ptr [rbp - 168]
.La23ad:
	mov esi, dword ptr [rip + language_text_count_v1003]
	test esi, esi
	je .La23c5
	lea rdi, [rip + aHelperDataLeon_1]
	xor eax, eax
	call log_printf_7eef0
.La23c5:
	lea rax, [rip + language_text_buffer_v1003]
	mov qword ptr [r12], rax
	jmp .La1bc0
.La23d5:
	mov rcx, rax
	cmp rax, rbx
	jb .La232a
.La23e1:
	mov r12, rdx
	lea rcx, [rip + compare_int_pairs_a5bc0]
	mov edx, 12
	mov rbx, rdi
	mov r15d, r12d
	mov rsi, r15
	call qword ptr [rip + qsort_ptr]
	mov rcx, r12
	test ecx, ecx
	je .La24ff
	mov eax, dword ptr [rbx + 8]
	mov rsi, qword ptr [rbp - 152]
	xor r10d, r10d
	mov rdx, rcx
	cmp byte ptr [rsi + rax], 0
	setne r10b
	cmp edx, 1
	jne .La2537
	mov r9d, dword ptr [rbp - 76]
.La242f:
	lea ebx, [8*r10 + 8]
	mov qword ptr [rbp - 104], r10
	cmp ebx, r9d
	ja .La2509
	mov rax, qword ptr [rbp - 104]
	test eax, eax
	je .La259b
	mov edx, dword ptr [rbp - 76]
	mov eax, eax
	xor r12d, r12d
	shl rax, 3
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 88], rdx
	mov rdx, qword ptr [rbp - 56]
	add rdx, 8
.La246c:
	mov r13d, dword ptr [rdx]
	add r13, qword ptr [rbp - 152]
	mov qword ptr [rbp - 112], rdx
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	mov edi, ebx
	lea rax, [rax + rdi + 1]
	cmp rax, qword ptr [rbp - 88]
	ja .La2509
	inc r15
	lea rax, [rip + language_text_buffer_v1003]
	mov rsi, r13
	add rdi, rax
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov rdx, qword ptr [rbp - 112]
	mov eax, r12d
	lea rsi, [rip + language_text_buffer_v1003]
	add r12, 8
	and eax, -8
	mov ecx, dword ptr [rdx - 8]
	add rdx, 12
	mov dword ptr [rax + rsi + 8], ecx
	mov dword ptr [rax + rsi + 12], ebx
	add ebx, r15d
	cmp qword ptr [rbp - 96], r12
	jne .La246c
	mov rdi, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 104]
	jmp .La25a1
.La24e6:
	mov rdi, qword ptr [rbp - 56]
	jmp .La232a
.La24ef:
	mov rcx, qword ptr [rip + json_parse_cursor_v1003]
	mov rdi, qword ptr [rbp - 56]
	jmp .La232a
.La24ff:
	cmp r13d, 8
	jae .La2596
.La2509:
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rbp - 56]
	call rbx
	mov rdi, r14
	call rbx
	mov esi, dword ptr [rbp - 76]
	lea rdi, [rip + aHelperDataLeon_2]
	xor eax, eax
	call log_printf_7eef0
	mov r15d, 4294967269
	jmp .La23a6
.La2537:
	mov r9d, dword ptr [rbp - 76]
	shl r15, 2
	mov r8, rbx
	mov ecx, 12
	lea rax, [r15 + 2*r15]
	jmp .La255a
.La254d:
	add rcx, 12
	cmp rax, rcx
	je .La242f
.La255a:
	mov edx, dword ptr [r8 + rcx]
	cmp edx, dword ptr [r8 + rcx - 12]
	je .La254d
	mov edx, dword ptr [r8 + rcx + 8]
	mov rsi, qword ptr [rbp - 152]
	cmp byte ptr [rsi + rdx], 0
	je .La254d
	lea rdx, [r8 + rcx]
	mov esi, r10d
	inc r10d
	mov edi, dword ptr [rdx + 8]
	lea rsi, [rsi + 2*rsi]
	mov dword ptr [r8 + 4*rsi + 8], edi
	mov rdx, qword ptr [rdx]
	mov qword ptr [r8 + 4*rsi], rdx
	jmp .La254d
.La2596:
	mov ebx, 8
.La259b:
	mov rdi, qword ptr [rbp - 56]
	xor eax, eax
.La25a1:
	mov rcx, qword ptr [rbp - 192]
	mov r12, qword ptr [rbp - 168]
	xor r15d, r15d
	mov dword ptr [rip + language_text_buffer_v1003], eax
	mov dword ptr [rip + language_int_44e8714], ebx
	mov dword ptr [rcx], ebx
	jmp .La1d36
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
	.size load_language_file_a1ac0, . - load_language_file_a1ac0
.endif
