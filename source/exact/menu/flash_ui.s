// The exact code of menu/flash_ui.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Unsure: reads a value from a looked up interface object, or -1.
.ifndef FROM_C_get_hud_component_value
	.section .text.get_hud_component_value,"ax",@progbits
	.globl get_hud_component_value
	.type get_hud_component_value,@function
get_hud_component_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdi, [rip + flash_ui_data_2f4700]
	mov esi, 3490532447
	call find_interface_movie
	test rax, rax
	je .L1855b9
	add rax, -8
	mov ecx, GAME_CODE_90288E0
	mov rdi, rax
	call rcx
	mov rbx, rax
	jmp .L1855bb
.L1855b9:
	xor ebx, ebx
.L1855bb:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1855cc
	mov eax, dword ptr [rbx + 28]
	jmp .L1855cf
.L1855cc:
	push -1
	pop rax
.L1855cf:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_hud_component_value, . - get_hud_component_value
.endif

// Finds and caches an interface object by hash.
.ifndef FROM_C_find_interface_movie
	.section .text.find_interface_movie,"ax",@progbits
	.globl find_interface_movie
	.type find_interface_movie,@function
find_interface_movie:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 64], rdi
	mov rdi, qword ptr [rdi]
	mov r14d, esi
	mov qword ptr [rbp - 48], rdi
	call is_valid_pointer
	test eax, eax
	je .L18561c
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rax], GAME_A7C1550
	jne .L18561c
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 1192], r14d
	je .L1856bf
.L18561c:
	mov rax, qword ptr [rbp - 64]
	mov ecx, 256
	and qword ptr [rax], 0
	mov eax, dword ptr [GAME_C71F960]
	mov r12, qword ptr [GAME_C71F968]
	mov qword ptr [rbp - 48], 0
	cmp eax, ecx
	lea r15, [r12 + 24]
	cmovb ecx, eax
	xor ebx, ebx
	mov dword ptr [rbp - 52], ecx
.L18564f:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1856bf
	cmp ebx, dword ptr [rbp - 52]
	jae .L1856bf
	mov dword ptr [rbp - 56], ebx
	xor ebx, ebx
	mov qword ptr [rbp - 72], r15
.L185669:
	cmp rbx, 16
	je .L18569e
	cmp byte ptr [r12 + rbx], 0
	js .L185695
	cmp dword ptr [r15 - 8], r14d
	jne .L185695
	mov r13, qword ptr [r15]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L185695
	cmp qword ptr [r13], GAME_A7C1550
	je .L1856b4
.L185695:
	inc rbx
	add r15, 24
	jmp .L185669
.L18569e:
	mov ebx, dword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 72]
	mov eax, 400
	add r12, rax
	inc ebx
	add r15, rax
	jmp .L18564f
.L1856b4:
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 48], r13
	mov qword ptr [rax], r13
.L1856bf:
	mov rax, qword ptr [rbp - 48]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_interface_movie, . - find_interface_movie
.endif

// Sets or releases a flag on the game interface and logs it.
.ifndef FROM_C_hold_hud_flag
	.section .text.hold_hud_flag,"ax",@progbits
	.globl hold_hud_flag
	.type hold_hud_flag,@function
hold_hud_flag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ebx, edx
	mov r15d, edi
	mov r14d, edi
	lea rax, [rip + hud_flag_hold_values]
	mov dword ptr [rbp - 48], esi
	test edx, edx
	jne .L1858f4
	cmp dword ptr [rax + 4*r14], 0
	je .L185ac1
.L1858f4:
	mov dword ptr [rax + 4*r14], ebx
	mov r12, qword ptr [GAME_D036080]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L185ac1
	lea rdi, [r12 + 64]
	mov eax, GAME_CODE_401050
	mov qword ptr [rbp - 104], r14
	mov dword ptr [rbp - 52], ebx
	add r15d, 1279610673
	mov qword ptr [rbp - 96], rdi
	call rax
	mov rdi, qword ptr [r12 + 8]
	movzx ebx, word ptr [r12 + 16]
	mov r14, qword ptr [r12 + 48]
	mov qword ptr [rbp - 72], r12
	mov r12d, dword ptr [r12 + 44]
	mov qword ptr [rbp - 64], rdi
	call is_valid_pointer
	lea ecx, [rbx - 1]
	mov dword ptr [rbp - 44], r12d
	mov r13d, 0
	cmp cx, 4096
	setb cl
	cmp r12d, 4097
	mov r12d, 0
	setb dl
	and cl, al
	xor eax, eax
	and cl, dl
	cmp cl, 1
	jne .L185a7f
	cmp dword ptr [rbp - 44], 0
	je .L18599a
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L185a77
.L18599a:
	mov eax, dword ptr [rbp - 44]
	mov edi, dword ptr [rbp - 52]
	mov r8d, dword ptr [rbp - 48]
	movzx r9d, bx
	xor ecx, ecx
	xor r12d, r12d
	imul rax, rax, 12
.L1859b1:
	cmp rax, rcx
	je .L1859ce
	mov edx, ecx
	xor esi, esi
	and edx, -4
	cmp dword ptr [r14 + rdx], r15d
	sete sil
	add rcx, 12
	add r12d, esi
	jmp .L1859b1
.L1859ce:
	mov rcx, qword ptr [rbp - 64]
	xor eax, eax
.L1859d4:
	cmp r9, rax
	setne r13b
	je .L1859e7
	cmp dword ptr [rcx + 8*rax], r8d
	lea rax, [rax + 1]
	jne .L1859d4
.L1859e7:
	test r12d, r12d
	setne al
	test edi, edi
	jne .L185a7f
	test r12d, r12d
	je .L185a7f
	mov eax, dword ptr [rbp - 44]
	mov ebx, eax
	mov edx, eax
.L185a05:
	mov eax, ebx
	neg ebx
	imul rax, rax, 12
	add rax, -12
.L185a11:
	cmp rax, -12
	je .L185a6c
	mov edi, eax
	inc ebx
	add rax, -12
	and edi, -4
	cmp dword ptr [r14 + rdi], r15d
	jne .L185a11
	movzx eax, word ptr [r14 + rdi + 8]
	cmp r9w, ax
	jbe .L185a39
	lock
	dec dword ptr [rcx + 8*rax + 4]
.L185a39:
	lea eax, [rdx + rbx]
	add rdi, r14
	neg ebx
	dec edx
	cmp eax, 1
	je .L185a05
	imul esi, edx, 12
	mov qword ptr [rbp - 80], rdx
	add rsi, r14
	push 12
	pop rdx
	mov qword ptr [rbp - 88], r9
	call memcpy
	mov rdx, qword ptr [rbp - 80]
	mov r9, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 64]
	jmp .L185a05
.L185a6c:
	mov rax, qword ptr [rbp - 72]
	mov dword ptr [rax + 44], edx
	mov al, 1
	jmp .L185a7f
.L185a77:
	xor eax, eax
	xor r13d, r13d
	xor r12d, r12d
.L185a7f:
	mov rdi, qword ptr [rbp - 96]
	mov r14d, eax
	mov eax, GAME_CODE_401000
	call rax
	mov ebx, dword ptr [rbp - 52]
	test r13b, r13b
	je .L185ab1
	test ebx, ebx
	je .L185ab1
	test r14b, r14b
	jne .L185ab1
	mov rdi, qword ptr [rbp - 72]
	mov edx, dword ptr [rbp - 48]
	mov eax, GAME_CODE_33A89C0
	mov esi, r15d
	xor ecx, ecx
	call rax
.L185ab1:
	mov rcx, qword ptr [rbp - 104]
	lea rax, [rip + held_hud_flags]
	cmp ebx, dword ptr [rax + 4*rcx]
	jne .L185ad0
.L185ac1:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L185ad0:
	mov esi, dword ptr [rbp - 48]
	mov r9d, dword ptr [rbp - 44]
	mov dword ptr [rax + 4*rcx], ebx
	movzx r8d, r13b
	lea rdi, [rip + aHudFlagXDHeldD]
	mov edx, ebx
	mov ecx, r12d
	xor eax, eax
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size hold_hud_flag, . - hold_hud_flag
.endif

// Looks up one fixed hash in the UI object table.
.ifndef FROM_C_find_ui_movie_object
	.section .text.find_ui_movie_object,"ax",@progbits
	.globl find_ui_movie_object
	.type find_ui_movie_object,@function
find_ui_movie_object:
	lea rdi, [rip + flash_ui_data_2f97f8]
	mov esi, 2867422108
	jmp find_interface_movie
	.size find_ui_movie_object, . - find_ui_movie_object
.endif

// Returns the non empty string held by a UI object.
.ifndef FROM_C_get_object_text
	.section .text.get_object_text,"ax",@progbits
	.globl get_object_text
	.type get_object_text,@function
get_object_text:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 168]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1ba8f5
	cmp qword ptr [rbx], GAME_EAB69A0
	jne .L1ba8f5
	mov rbx, qword ptr [rbx + 24]
	jmp .L1ba8f7
.L1ba8f5:
	xor ebx, ebx
.L1ba8f7:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1ba90f
	test byte ptr [rbx + 47], 16
	jne .L1ba90f
	mov rcx, qword ptr [rbx + 16]
	jmp .L1ba911
.L1ba90f:
	xor ecx, ecx
.L1ba911:
	lea rax, [rcx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L1ba92f
	xor eax, eax
	cmp byte ptr [rcx], 0
	cmovne rax, rcx
	jmp .L1ba931
.L1ba92f:
	xor eax, eax
.L1ba931:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_object_text, . - get_object_text
.endif

// Copies new bytes and notifies the UI only if they changed.
.ifndef FROM_C_push_changed_ui_value
	.section .text.push_changed_ui_value,"ax",@progbits
	.globl push_changed_ui_value
	.type push_changed_ui_value,@function
push_changed_ui_value:
	mov rax, rdi
	mov ecx, edx
	push 1
	pop rdx
	xor edi, edi
	xor r8d, r8d
.L1ba945:
	cmp rcx, r8
	je .L1ba95e
	mov r9b, byte ptr [rsi + r8]
	cmp byte ptr [rax + r8], r9b
	mov byte ptr [rax + r8], r9b
	cmovne edx, edi
	inc r8
	jmp .L1ba945
.L1ba95e:
	test edx, edx
	je .L1ba963
	ret
.L1ba963:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	push 1
	pop rsi
	mov edi, NATIVE_EVENTS_UI_NOTIFY_FIELD_CHANGED
	mov rdx, rax
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbp
	ret
	.size push_changed_ui_value, . - push_changed_ui_value
.endif

// Checks a pointer lies aligned inside the UI memory pool.
.ifndef FROM_C_is_valid_heap_pointer_1ba98e
	.section .text.is_valid_heap_pointer_1ba98e,"ax",@progbits
	.globl is_valid_heap_pointer_1ba98e
	.type is_valid_heap_pointer_1ba98e,@function
is_valid_heap_pointer_1ba98e:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov edi, GAME_EBC5210
	call read_game_global_pointer
	mov edi, GAME_EBC5248
	mov r14, rax
	call read_game_global_pointer
	mov rcx, rax
	xor eax, eax
	test r14, r14
	je .L1ba9e2
	cmp rcx, 257
	jb .L1ba9e2
	cmp rcx, 134217727
	ja .L1ba9e2
	mov rdx, rbx
	add rcx, -128
	sub rdx, r14
	cmp rdx, rcx
	jae .L1ba9e2
	xor eax, eax
	test bl, 7
	sete al
.L1ba9e2:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_valid_heap_pointer_1ba98e, . - is_valid_heap_pointer_1ba98e
.endif

// Finds a member by hash and returns its type byte.
.ifndef FROM_C_find_member_type
	.section .text.find_member_type,"ax",@progbits
	.globl find_member_type
	.type find_member_type,@function
find_member_type:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, esi
	mov r12, rdi
	call is_valid_pointer
	push -1
	pop r13
	test eax, eax
	je .L1baad2
	mov r15, qword ptr [r12 + 32]
	movzx ebx, word ptr [r12 + 40]
	mov rdi, r15
	call is_valid_pointer
	cmp bx, 129
	setb cl
	and cl, al
	cmp cl, 1
	jne .L1baad2
	movzx r13d, bx
	xor ebx, ebx
	shl r13d, 4
.L1baaa4:
	cmp r13d, ebx
	je .L1baac6
	cmp dword ptr [r15 + rbx], r14d
	jne .L1baac0
	mov r12, qword ptr [r15 + rbx + 8]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	jne .L1baacc
.L1baac0:
	add rbx, 16
	jmp .L1baaa4
.L1baac6:
	push -1
	pop r13
	jmp .L1baad2
.L1baacc:
	movzx r13d, byte ptr [r12 + 58]
.L1baad2:
	mov eax, r13d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_member_type, . - find_member_type
.endif

// Looks up a UI object and checks its type tag.
.ifndef FROM_C_get_ui_movie
	.section .text.get_ui_movie,"ax",@progbits
	.globl get_ui_movie
	.type get_ui_movie,@function
get_ui_movie:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 16]
	mov esi, edi
	and qword ptr [rbx], 0
	mov rdi, rbx
	call find_interface_movie
	mov rcx, qword ptr [rbx]
	xor eax, eax
	test rcx, rcx
	je .L1bab14
	cmp dword ptr [rcx + 1224], 252480046
	cmove rax, rcx
.L1bab14:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ui_movie, . - get_ui_movie
.endif

// Gets the UI movie and calls a game function on it.
.ifndef FROM_C_call_ui_movie_method
	.section .text.call_ui_movie_method,"ax",@progbits
	.globl call_ui_movie_method
	.type call_ui_movie_method,@function
call_ui_movie_method:
	push rbp
	mov rbp, rsp
	call get_ui_movie
	test rax, rax
	je .L1bab38
	add rax, -8
	mov ecx, GAME_CODE_90288E0
	mov rdi, rax
	pop rbp
	jmp rcx
.L1bab38:
	xor eax, eax
	pop rbp
	ret
	.size call_ui_movie_method, . - call_ui_movie_method
.endif

// Calls a UI native with two integers.
.ifndef FROM_C_call_ui_two_int_native
	.section .text.call_ui_two_int_native,"ax",@progbits
	.globl call_ui_two_int_native
	.type call_ui_two_int_native,@function
call_ui_two_int_native:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	mov rcx, rsi
	mov edx, edi
	push 2
	pop rsi
	mov edi, NATIVE_REGISTER_OBJECT
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbp
	ret
	.size call_ui_two_int_native, . - call_ui_two_int_native
.endif

// Writes the menu's rows and title into the game's Flash list.
.ifndef FROM_C_update_flash_menu_rows
	.section .text.update_flash_menu_rows,"ax",@progbits
	.globl update_flash_menu_rows
	.type update_flash_menu_rows,@function
update_flash_menu_rows:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 472
	mov dword ptr [rbp - 68], esi
	mov rbx, rdi
	mov r15d, dword ptr [rip + menu_page_number]
	mov r12d, dword ptr [rip + selected_menu_row]
	mov edi, r15d
	call get_page_row_count
	mov r13d, eax
	xor eax, eax
	test r12d, r12d
	js .L1bb198
	cmp r12d, r13d
	jge .L1bb198
	cmp qword ptr [rip + flash_row_handles], 0
	je .L1bb198
	mov qword ptr [rbp - 96], rbx
	lea rbx, [rbp - 224]
	lea rcx, [rbp - 512]
	mov edi, r15d
	mov esi, r12d
	mov rdx, rbx
	call get_menu_row
	mov rcx, qword ptr [rbx + 16]
	test rcx, rcx
	setne dl
	xor ebx, ebx
	and dl, al
	cmp dl, 1
	jne .L1babf1
	mov ebx, dword ptr [rcx]
.L1babf1:
	cmp dword ptr [rbp - 68], 0
	jne .L1bac4e
	cmp dword ptr [rip + flash_ui_int_2fe564], r15d
	jne .L1bac4e
	cmp dword ptr [rip + flash_ui_int_2fe570], r13d
	jne .L1bac4e
	mov ecx, dword ptr [rip + flash_ui_int_2fe568]
	mov eax, r12d
	sub eax, ecx
	setge dl
	add ecx, 64
	cmp r12d, ecx
	setl cl
	and cl, dl
	cmp cl, 1
	jne .L1bac4e
	cmp dword ptr [rip + flash_shown_selected_row], r12d
	jne .L1bb10d
	cmp dword ptr [rip + flash_ui_int_2fe574], ebx
	jne .L1bac4e
	mov eax, dword ptr [rip + flash_menu_movie_stamp]
	cmp eax, dword ptr [rip + game_native_call_count]
	je .L1bb17c
.L1bac4e:
	mov r9d, r12d
	mov dword ptr [rbp - 120], r13d
	mov dword ptr [rbp - 116], ebx
	and r9d, 2147483584
	sub r13d, r9d
	cmp r13d, 64
	push 64
	pop rsi
	cmovl esi, r13d
	mov eax, dword ptr [rip + flash_counter_cycle]
	mov r13, qword ptr [rip + flash_counter_handle]
	inc eax
	push 3
	pop rcx
	cdq
	mov r8, r12
	xor ebx, ebx
	lea r14, [r13 + 1128]
	idiv ecx
	mov ecx, 42576
	movsxd rax, edx
	mov dword ptr [rip + flash_counter_cycle], edx
	imul r12, rax, 42600
	lea rax, [r13 + r12]
	lea rdx, [r13 + r12 + 24]
	mov qword ptr [rbp - 144], rax
	xor eax, eax
	mov rdi, rdx
	rep stosb byte ptr es:[rdi], al
	movsxd rcx, esi
	mov qword ptr [rbp - 104], r9
	sub r9, r8
	mov qword ptr [rbp - 152], r8
	mov dword ptr [rbp - 48], r15d
	mov rax, qword ptr [rip + flash_row_handles]
	mov esi, ecx
	mov qword ptr [rbp - 160], r9
	sar esi, 31
	andn esi, esi, ecx
	mov qword ptr [rbp - 168], rsi
	mov qword ptr [rdx - 24], rax
	lea edx, [rcx + 1]
	lea rax, [r13 + r12 + 32]
	shl rdx, 32
	mov qword ptr [rax - 24], rax
	or rdx, rcx
	mov qword ptr [rax - 16], rdx
	movabs rdx, 4294967297
	mov qword ptr [rax], GAME_EB6C690
	imul rcx, rdx
	add rdx, 7
	mov qword ptr [rax + 8], rcx
	mov qword ptr [rax + 16], rdx
	mov qword ptr [rax + 24], 10
	mov rcx, qword ptr [rip + long_2fe530]
	mov qword ptr [rax + 32], rcx
	lea rax, [r13 + 1152]
	lea rcx, [r13 + 72]
	mov qword ptr [rbp - 136], rax
.L1bad50:
	cmp qword ptr [rbp - 168], rbx
	je .L1bafb5
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbp - 88], rcx
	mov edi, r15d
	lea rdx, [rbp - 224]
	lea rcx, [rbp - 512]
	lea esi, [rax + rbx]
	call get_menu_row
	test eax, eax
	je .L1baffa
	mov rax, qword ptr [rbp - 160]
	mov qword ptr [rbp - 80], r14
	add rax, rbx
	movzx eax, byte ptr [rbp - 224]
	sete cl
	xor r14d, r14d
	mov byte ptr [rbp - 41], cl
	cmp eax, 2
	je .L1badc7
	cmp eax, 3
	je .L1badbe
	cmp eax, 4
	jne .L1badd4
	mov dword ptr [rbp - 52], 0
	push 3
	jmp .L1badd0
.L1badbe:
	mov cl, 1
	mov dword ptr [rbp - 52], ecx
	push 2
	jmp .L1badd0
.L1badc7:
	mov dword ptr [rbp - 52], 0
	push 1
.L1badd0:
	pop r15
	jmp .L1badde
.L1badd4:
	mov dword ptr [rbp - 52], 0
	xor r15d, r15d
.L1badde:
	mov rcx, qword ptr [rbp - 208]
	mov qword ptr [rbp - 64], rbx
	test rcx, rcx
	je .L1badf1
	mov r14d, dword ptr [rcx]
.L1badf1:
	mov rcx, qword ptr [rip + long_2fe530]
	lea rbx, [r13 + r12 + 1232]
	lea rdx, [rip + flash_ui_data_241d90]
	lea rsi, [rip + flash_row_handles]
	add al, -7
	cmp al, -2
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbx - 104], rcx
	mov rcx, qword ptr [rbp - 136]
	lea rcx, [r12 + rcx]
	mov qword ptr [rbx - 96], rcx
	mov ecx, r15d
	mov edx, dword ptr [rdx + 4*rcx]
	mov qword ptr [rbx - 88], rdx
	mov rcx, qword ptr [rsi + 8*rcx + 16]
	mov qword ptr [rbx - 80], rcx
	mov rcx, qword ptr [rbp - 64]
	setb byte ptr [rbx - 68]
	lea eax, [rax + rcx + 1]
	mov dword ptr [rbx - 60], eax
	mov rdi, qword ptr [rbp - 216]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call make_ui_string_value
	mov qword ptr [rbx - 48], rax
	lea rbx, [r13 + r12 + 1504]
	cmp r15d, 3
	je .L1bae9e
	cmp r15d, 1
	jne .L1baf0c
	mov r15d, dword ptr [rbp - 48]
	test r14d, r14d
	setne byte ptr [r13 + r12 + 1192]
	mov word ptr [r13 + r12 + 1193], 257
	jmp .L1baf83
.L1bae9e:
	mov r15d, dword ptr [rbp - 48]
	lea rsi, [rip + data_265828]
	cmp r14d, dword ptr [rbp - 196]
	ja .L1baed4
	mov rax, qword ptr [rbp - 184]
	movsxd rcx, r14d
	lea rsi, [rip + data_265828]
	mov rdi, qword ptr [rax + 8*rcx]
	test rdi, rdi
	je .L1baed4
	call translate_text
	mov rsi, rax
.L1baed4:
	mov rdi, rbx
	call make_ui_string_value
	inc r14d
	mov qword ptr [r13 + r12 + 1192], rax
	mov dword ptr [r13 + r12 + 1208], r14d
	mov eax, dword ptr [rbp - 196]
	inc eax
	mov dword ptr [r13 + r12 + 1212], eax
	mov word ptr [r13 + r12 + 1216], 257
	jmp .L1baf83
.L1baf0c:
	mov al, byte ptr [rbp - 41]
	lea r15, [rbp - 320]
	xor esi, esi
	lea rdi, [rbp - 224]
	mov rdx, r15
	mov sil, al
	call format_row_value_text
	mov rdi, rbx
	mov rsi, r15
	call make_ui_string_value
	cmp byte ptr [rbp - 52], 0
	mov r15d, dword ptr [rbp - 48]
	mov qword ptr [r13 + r12 + 1200], rax
	je .L1baf78
	mov eax, dword ptr [rbp - 200]
	mov dword ptr [r13 + r12 + 1208], eax
	mov eax, dword ptr [rbp - 196]
	mov dword ptr [r13 + r12 + 1212], eax
	mov dword ptr [r13 + r12 + 1216], r14d
	mov word ptr [r13 + r12 + 1220], 257
	jmp .L1baf83
.L1baf78:
	mov word ptr [r13 + r12 + 1172], 257
.L1baf83:
	mov r14, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 88]
	mov rbx, qword ptr [rbp - 64]
	lea rax, [r12 + r14]
	inc rbx
	mov qword ptr [rcx + r12], rax
	mov eax, 648
	add rcx, 8
	add qword ptr [rbp - 136], rax
	add r13, rax
	add r14, rax
	jmp .L1bad50
.L1bafb5:
	mov r13, qword ptr [rbp - 144]
	mov r14, qword ptr [rbp - 152]
	mov r12d, dword ptr [rbp - 120]
	mov eax, dword ptr [rip + flash_counter_cycle]
	mov rdi, r13
	mov esi, r14d
	mov edx, r12d
	mov dword ptr [rip + flash_row_cycle], eax
	call set_page_counter_text
	lea rbx, [r13 + 584]
	test r15d, r15d
	je .L1bb001
	mov edi, r15d
	call get_page_title
	mov rsi, rax
	jmp .L1bb008
.L1baffa:
	xor eax, eax
	jmp .L1bb198
.L1bb001:
	lea rsi, [rip + data_25d459]
.L1bb008:
	mov r15, qword ptr [rbp - 96]
	mov rdi, rbx
	call make_ui_string_value
	mov edx, r14d
	lea rcx, [r13 + 856]
	mov qword ptr [rbp - 320], rax
	mov qword ptr [rbp - 112], r13
	and edx, 63
	cmp dword ptr [rbp - 68], 0
	mov qword ptr [rbp - 176], rcx
	mov dword ptr [rbp - 124], edx
	je .L1bb089
	mov sil, 1
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [r15 + 52], sil
	mov byte ptr [r15 + 32], sil
	xor esi, esi
	mov word ptr [r15 + 8], 257
	mov byte ptr [r15 + 144], sil
	mov byte ptr [r15 + 72], sil
	and dword ptr [r15 + 120], 0
	and dword ptr [r15 + 104], 0
	and dword ptr [r15 + 88], 0
	vmovups xmmword ptr [r15 + 152], xmm0
	mov qword ptr [r15 + 16], rax
	mov qword ptr [r15 + 40], r13
	mov dword ptr [r15 + 48], edx
	mov qword ptr [r15 + 64], rcx
	jmp .L1bb0d2
.L1bb089:
	lea rdi, [r15 + 16]
	lea rsi, [rbp - 320]
	push 8
	pop rbx
	mov edx, ebx
	call push_changed_ui_value
	lea rdi, [r15 + 40]
	lea rsi, [rbp - 112]
	mov edx, ebx
	call push_changed_ui_value
	lea rdi, [r15 + 64]
	lea rsi, [rbp - 176]
	mov edx, ebx
	call push_changed_ui_value
	add r15, 48
	lea rsi, [rbp - 124]
	push 4
	pop rdx
	mov rdi, r15
	call push_changed_ui_value
.L1bb0d2:
	mov eax, dword ptr [rip + game_native_call_count]
	mov edx, dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 116]
	mov dword ptr [rip + flash_menu_movie_stamp], eax
	mov rax, qword ptr [rbp - 104]
	mov dword ptr [rip + flash_ui_int_2fe564], edx
	mov dword ptr [rip + flash_shown_selected_row], r14d
	mov dword ptr [rip + flash_ui_int_2fe568], eax
	mov dword ptr [rip + flash_ui_int_2fe570], r12d
	mov dword ptr [rip + flash_ui_int_2fe574], ecx
	jmp .L1bb195
.L1bb10d:
	lea rcx, [rbp - 112]
	mov r14, qword ptr [rip + flash_counter_handle]
	mov dword ptr [rcx], eax
	mov eax, dword ptr [rip + flash_row_cycle]
	inc eax
	push 3
	pop rcx
	cdq
	mov esi, r12d
	idiv ecx
	movsxd rax, edx
	mov dword ptr [rip + flash_row_cycle], edx
	mov edx, r13d
	imul r15, rax, 42600
	lea rdi, [r14 + r15]
	call set_page_counter_text
	lea rax, [r14 + r15 + 856]
	mov r14, qword ptr [rbp - 96]
	lea rsi, [rbp - 320]
	mov qword ptr [rsi], rax
	lea rdi, [r14 + 64]
	push 8
	pop rdx
	call push_changed_ui_value
	add r14, 48
	push 4
	pop rdx
	mov rdi, r14
	lea rsi, [rbp - 112]
	call push_changed_ui_value
.L1bb17c:
	mov dword ptr [rip + flash_shown_selected_row], r12d
	mov dword ptr [rip + flash_ui_int_2fe574], ebx
	mov eax, dword ptr [rip + game_native_call_count]
	mov dword ptr [rip + flash_menu_movie_stamp], eax
.L1bb195:
	push 1
	pop rax
.L1bb198:
	add rsp, 472
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_flash_menu_rows, . - update_flash_menu_rows
.endif

// Calls a UI native with one integer.
.ifndef FROM_C_call_ui_int_native
	.section .text.call_ui_int_native,"ax",@progbits
	.globl call_ui_int_native
	.type call_ui_int_native,@function
call_ui_int_native:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	mov edx, edi
	push 1
	pop rsi
	mov edi, NATIVE_DATABINDING_UNREGISTER_OBJECT_BY_ID
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbp
	ret
	.size call_ui_int_native, . - call_ui_int_native
.endif

// Returns a list item after validating its owner and index.
.ifndef FROM_C_get_ui_list_item
	.section .text.get_ui_list_item,"ax",@progbits
	.globl get_ui_list_item
	.type get_ui_list_item,@function
get_ui_list_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, ecx
	mov r14d, edx
	mov r12d, esi
	mov rbx, rdi
	call is_valid_pointer
	test eax, eax
	je .L1bb238
	cmp dword ptr [rbx + 16], r12d
	jne .L1bb238
	cmp r14d, dword ptr [rbx + 40]
	jae .L1bb238
	mov r12, qword ptr [rbx + 48]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1bb238
	mov eax, r14d
	imul rax, rax, 136
	cmp dword ptr [r12 + rax + 24], r15d
	jne .L1bb238
	add r12, rax
	cmp dword ptr [r12 + 28], r14d
	jne .L1bb238
	xor eax, eax
	cmp qword ptr [r12 + 80], rbx
	cmove rax, r12
	jmp .L1bb23a
.L1bb238:
	xor eax, eax
.L1bb23a:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_ui_list_item, . - get_ui_list_item
.endif

// Builds the position counter text and assigns it.
.ifndef FROM_C_set_page_counter_text
	.section .text.set_page_counter_text,"ax",@progbits
	.globl set_page_counter_text
	.type set_page_counter_text,@function
set_page_counter_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	lea r15, [rbp - 64]
	mov r14, rdi
	inc esi
	mov ebx, edx
	mov rdi, r15
	call append_number
	lea rsi, [rip + text_2655f9]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, ebx
	call append_number
	add r14, 856
	mov rsi, r15
	mov rdi, r14
	call make_ui_string_value
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_page_counter_text, . - set_page_counter_text
.endif

// Builds a UI string object in place from text.
.ifndef FROM_C_make_ui_string_value
	.section .text.make_ui_string_value,"ax",@progbits
	.globl make_ui_string_value
	.type make_ui_string_value,@function
make_ui_string_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rsi, rsi
	je .L1bb2f8
	cmp byte ptr [rsi], 0
	mov rdx, rsi
	je .L1bb2f8
	lea r14, [rdi + 80]
	mov rbx, rdi
	lea rsi, [rdi + 272]
	mov rdi, r14
	call copy_utf8_string
	lea rax, [rbx + 32]
	mov qword ptr [rbx + 32], GAME_A7B7E50
	mov qword ptr [rbx + 40], 268435456
	mov qword ptr [rbx + 48], r14
	mov qword ptr [rbx], GAME_EAB69A0
	mov qword ptr [rbx + 8], GAME_A6B85D0
	mov qword ptr [rbx + 16], GAME_A6C3050
	mov qword ptr [rbx + 24], rax
	jmp .L1bb2fa
.L1bb2f8:
	xor ebx, ebx
.L1bb2fa:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size make_ui_string_value, . - make_ui_string_value
.endif

// Unsure: copies a game object into a ring of 128 buffers and changes its flag bits.
.ifndef FROM_C_clone_text_format_object
	.section .text.clone_text_format_object,"ax",@progbits
	.globl clone_text_format_object
	.type clone_text_format_object,@function
clone_text_format_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, esi
	mov rbx, rdi
	call read_pointer_checked
	xor r15d, r15d
	test rax, rax
	je .L1cf9c6
	cmp qword ptr [rax], GAME_A798C50
	mov r12, rax
	jne .L1cf9c6
	mov rdi, r12
	add rdi, 40
	call read_pointer_checked
	test rax, rax
	je .L1cf9c6
	lea rdi, [rax + 24]
	mov r13, rax
	call read_pointer_checked
	cmp r14d, 6
	ja .L1cf9c6
	test rax, rax
	je .L1cf9c6
	mov ecx, dword ptr [rip + flash_ui_int_30396c]
	lea rdi, [rip + cloned_text_format_data]
	lea edx, [rcx + 1]
	movzx esi, cl
	mov dword ptr [rip + flash_ui_int_30396c], edx
	shl esi, 7
	vmovups ymm0, ymmword ptr [r12]
	vmovups ymm1, ymmword ptr [r12 + 32]
	vmovups ymmword ptr [rsi + rdi + 32], ymm1
	vmovups ymmword ptr [rsi + rdi], ymm0
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymmword ptr [rsi + rdi + 64], ymm0
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymmword ptr [rsi + rdi + 96], ymm0
	mov eax, dword ptr [rsi + rdi + 108]
	mov ecx, eax
	and ecx, 4026531840
	cmp ecx, 2415919104
	jne .L1cf9c6
	mov r8d, dword ptr [rsi + rdi + 100]
	mov r9d, r8d
	shr r9d, 20
	mov edx, r9d
	and edx, 511
	cmp edx, 1
	setne cl
	cmp edx, 169
	setb r10b
	and r10b, cl
	cmp edx, 183
	setae cl
	or cl, r10b
	jne .L1cf9c6
	mov r10d, r8d
	lea rcx, [rdi + rsi]
	and r10d, 531628032
	cmp r10d, 178257920
	je .L1cf93b
	cmp r9b, -74
	je .L1cf93b
	movzx r9d, r9b
	cmp r9d, 172
	jne .L1cf946
.L1cf93b:
	add r8d, 4293918720
	mov dword ptr [rcx + 100], r8d
.L1cf946:
	lea r8, [rsi + rdi + 96]
	lea rsi, [rsi + rdi + 64]
	cmp r14d, 4
	je .L1cf9b7
	mov edi, r14d
	lea r9, [rip + flash_ui_data_2c41e8]
	dec r14d
	movzx r9d, word ptr [r9 + 2*rdi]
	mov edi, eax
	and edi, 2684350464
	or edi, r9d
	mov dword ptr [rcx + 108], edi
	cmp r14d, 2
	ja .L1cf9b7
	cmp edx, 181
	setae r9b
	add edx, 4294967125
	cmp edx, 4
	setb dl
	or dl, r9b
	cmp dl, 1
	jne .L1cf9b7
	test di, 61440
	setne dl
	test eax, 983040
	sete al
	or al, dl
	jne .L1cf9b7
	or edi, 4096
	mov dword ptr [rcx + 108], edi
.L1cf9b7:
	mov qword ptr [rcx + 40], rsi
	mov qword ptr [rcx + 88], r8
	mov qword ptr [rbx], rcx
	push 1
	pop r15
.L1cf9c6:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size clone_text_format_object, . - clone_text_format_object
.endif

// Turns the game's colour tags in a text into HTML font colour markup.
.ifndef FROM_C_expand_color_tags_to_html
	.section .text.expand_color_tags_to_html,"ax",@progbits
	.globl expand_color_tags_to_html
	.type expand_color_tags_to_html,@function
expand_color_tags_to_html:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 44], r8d
	mov dword ptr [rbp - 52], ecx
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	call has_gender_tag
	test eax, eax
	je .L1cfdb0
	mov eax, ebx
	lea r13, [rip + a0123456789abcd_1]
	mov rbx, r15
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 64], r15
	lea rax, [r14 + rax - 34]
	mov qword ptr [rbp - 80], rax
.L1cfca4:
	cmp byte ptr [rbx], 0
	mov r15, r14
	je .L1cfdb5
	cmp r15, qword ptr [rbp - 80]
	ja .L1cfdbf
	mov rdi, rbx
	lea rsi, [rbp - 48]
	call parse_gender_tag
	cmp dword ptr [rbp - 44], 0
	mov cl, byte ptr [rbx]
	mov r12d, eax
	lea rdx, [rbx + 1]
	mov byte ptr [r15], cl
	jns .L1cfd0c
	test r12d, r12d
	je .L1cfd0c
	cmp r12d, 77
	lea rax, [rip + aColorThemeAcce]
	lea rcx, [rip + flash_ui_data_246b0d]
	cmove rax, rcx
	add r15, 5
	mov r14, r15
.L1cfcfa:
	mov cl, byte ptr [rax]
	test cl, cl
	je .L1cfd6a
	mov byte ptr [r14 - 4], cl
	inc rax
	inc r14
	jmp .L1cfcfa
.L1cfd0c:
	lea r14, [r15 + 1]
	mov rbx, rdx
	test r12d, r12d
	je .L1cfca4
	mov rbx, rdx
	mov esi, dword ptr [rbp - 52]
	mov edx, dword ptr [rbp - 44]
	mov edi, r12d
	call pick_text_shade_color
	movabs rcx, 8026294645345445436
	movabs rdx, 2531653502240583523
	add r15, 25
	mov qword ptr [r14], rcx
	mov qword ptr [r14 + 6], rdx
	mov r14, r15
	push 20
	pop rcx
.L1cfd4e:
	test ecx, ecx
	js .L1cfd89
	shrx edx, eax, ecx
	add ecx, -4
	and edx, 15
	mov dl, byte ptr [rdx + r13]
	mov byte ptr [r14 - 10], dl
	inc r14
	jmp .L1cfd4e
.L1cfd6a:
	mov byte ptr [r14 - 4], r12b
	mov word ptr [r14 - 3], 29566
	mov byte ptr [r14 - 1], 126
	movsxd rax, dword ptr [rbp - 48]
	add rdx, rax
	mov rbx, rdx
	jmp .L1cfca4
.L1cfd89:
	mov word ptr [r14 - 10], 15906
	mov byte ptr [r14 - 8], r12b
	mov dword ptr [r14 - 7], 1868967740
	mov dword ptr [r14 - 4], 1047817839
	movsxd rax, dword ptr [rbp - 48]
	add rbx, rax
	jmp .L1cfca4
.L1cfdb0:
	mov rax, r15
	jmp .L1cfdc3
.L1cfdb5:
	mov rax, qword ptr [rbp - 72]
	mov byte ptr [r15], 0
	jmp .L1cfdc3
.L1cfdbf:
	mov rax, qword ptr [rbp - 64]
.L1cfdc3:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size expand_color_tags_to_html, . - expand_color_tags_to_html
.endif

// Resets a Flash value structure to its empty state.
.ifndef FROM_C_clear_flash_value
	.section .text.clear_flash_value,"ax",@progbits
	.globl clear_flash_value
	.type clear_flash_value,@function
clear_flash_value:
	vmovaps ymm0, ymmword ptr [rip + block_245140]
	vmovups ymmword ptr [rdi], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rdi + 32], xmm0
	vzeroupper
	ret
	.size clear_flash_value, . - clear_flash_value
.endif

// Unsure: passes a value to a Flash helper with the two shared root values.
.ifndef FROM_C_call_flash_on_stage
	.section .text.call_flash_on_stage,"ax",@progbits
	.globl call_flash_on_stage
	.type call_flash_on_stage,@function
call_flash_on_stage:
	mov rdx, rsi
	movabs rsi, 627065229336
	lea rcx, [rsi + 144]
	jmp create_flash_text_field
	.size call_flash_on_stage, . - call_flash_on_stage
.endif

// Creates the menu's root sprite, loaders and buffers in the game's Flash movie.
.ifndef FROM_C_create_flash_menu_root
	.section .text.create_flash_menu_root,"ax",@progbits
	.globl create_flash_menu_root
	.type create_flash_menu_root,@function
create_flash_menu_root:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	cmp dword ptr [rip + is_flash_menu_ready], 0
	mov qword ptr [rbp - 48], rcx
	setne al
	test rcx, rcx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1d005c
	mov rax, qword ptr [rbp - 48]
	mov r14, rdi
	movabs rcx, 3552864306453825095
	cmp qword ptr [rax], rcx
	jne .L1cfe76
	mov rax, qword ptr [rbp - 48]
	movabs rcx, 627065227264
	mov rax, qword ptr [rax + 8]
	cmp rax, qword ptr [rcx + 2056]
	je .L1d005c
.L1cfe76:
	mov rbx, qword ptr [rbp - 48]
	mov edx, 7016
	xor esi, esi
	mov rdi, rbx
	call memset
	lea rax, [rbx + 352]
	movabs rcx, 627065227264
	mov r15d, 352
	lea r13, [rip + aAddchild]
	mov qword ptr [rbp - 56], rax
	lea rax, [rcx + 2072]
	mov qword ptr [rbp - 64], rax
	push 1
	pop rbx
.L1cfeb9:
	cmp r15, 640
	je .L1cff11
	mov rax, qword ptr [rbp - 48]
	lea r12, [rax + r15]
	mov rdi, r12
	call clear_flash_value
	mov rdi, r14
	mov rsi, r12
	lea rdx, [rip + aFlashDisplaySp]
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov eax, GAME_CODE_214F9B0
	call rax
	test al, al
	je .L1d005c
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r14
	mov rdx, r13
	mov rcx, r12
	mov r8d, ebx
	call invoke_flash_method
	add r15, 48
	jmp .L1cfeb9
.L1cff11:
	mov rbx, qword ptr [rbp - 48]
	lea rdx, [rip + aAlpha]
	lea rsi, [rbx + 496]
	push 5
	pop rcx
	movabs r8, 4605380978949069210
	mov rdi, r14
	call set_flash_property
	add rbx, 16
	xor r15d, r15d
	lea r12, [rip + flash_ui_data_2c41f8]
.L1cff46:
	cmp r15, 28
	je .L1cff68
	movsxd rdx, dword ptr [r15 + r12]
	mov rdi, r14
	mov rsi, rbx
	add rdx, r12
	call create_url_request
	add r15, 4
	add rbx, 48
	jmp .L1cff46
.L1cff68:
	mov r15, qword ptr [rbp - 48]
	xor ebx, ebx
	lea r12, [rip + aFlashDisplayLo]
	add r15, 1216
	push 1
	pop r13
.L1cff80:
	cmp rbx, 74
	je .L1d000e
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	call create_flash_object
	test eax, eax
	je .L1d0002
	mov rdi, r14
	mov rsi, r15
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	xor r8d, r8d
	call set_flash_property
	mov eax, 0
	cmp rbx, 19
	jb .L1cffe5
	push 1
	pop rax
	cmp rbx, 38
	jb .L1cffe5
	push 2
	pop rax
	cmp rbx, 58
	jb .L1cffe5
	push 3
	pop rax
	cmp rbx, 70
	jb .L1cffe5
	cmp rbx, 72
	push 5
	pop rax
	sbb rax, 0
.L1cffe5:
	imul rsi, rax, 48
	add rsi, qword ptr [rbp - 56]
	mov rdi, r14
	lea rdx, [rip + aAddchild]
	mov rcx, r15
	mov r8d, r13d
	call invoke_flash_method
.L1d0002:
	inc rbx
	add r15, 48
	jmp .L1cff80
.L1d000e:
	movabs rbx, 627065227264
	cmp qword ptr [rbx], 0
	je .L1d0028
	mov edi, 8192
	add rdi, qword ptr [rbx]
	jmp .L1d002a
.L1d0028:
	xor edi, edi
.L1d002a:
	mov edx, 6568
	xor esi, esi
	call memset
	mov rax, qword ptr [rbx + 2056]
	mov rcx, qword ptr [rbp - 48]
	movabs rdx, 3552864306453825095
	mov qword ptr [rcx + 8], rax
	mov dword ptr [rcx + 4920], 12
	mov qword ptr [rcx], rdx
.L1d005c:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_flash_menu_root, . - create_flash_menu_root
.endif

// Calls a named method on a Flash object, with a cached direct path for common names.
.ifndef FROM_C_invoke_flash_method
	.section .text.invoke_flash_method,"ax",@progbits
	.globl invoke_flash_method
	.type invoke_flash_method,@function
invoke_flash_method:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, rdi
	mov rdi, rsi
	mov r12d, r8d
	mov r13, rcx
	mov r15, rdx
	mov rbx, rsi
	call is_flash_object_valid
	test eax, eax
	je .L1d00dd
	mov qword ptr [rbp - 64], rbx
	mov ebx, r12d
	mov qword ptr [rbp - 88], r14
	cmp r14, qword ptr [rip + draw_cache_owner]
	jne .L1d0283
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 80], r12
	xor r14d, r14d
	mov r12, qword ptr [rax + 32]
	lea rax, [rip + flash_ui_pointer_23f6d0]
.L1d00c5:
	cmp r14, 10
	je .L1d00e4
	cmp qword ptr [rax], r15
	je .L1d015b
	inc r14
	add rax, 8
	jmp .L1d00c5
.L1d00dd:
	xor eax, eax
	jmp .L1d02a4
.L1d00e4:
	mov qword ptr [rbp - 48], rbx
	mov bl, byte ptr [r15]
	mov qword ptr [rbp - 56], r13
	lea r13, [rip + flash_ui_pointer_23f6d0]
	xor r14d, r14d
.L1d00f9:
	cmp r14, 10
	je .L1d011c
	mov rdi, qword ptr [r13]
	cmp byte ptr [rdi], bl
	jne .L1d0113
	mov rsi, r15
	call are_strings_equal
	test eax, eax
	jne .L1d0153
.L1d0113:
	inc r14
	add r13, 8
	jmp .L1d00f9
.L1d011c:
	mov r13, qword ptr [rbp - 56]
	cmp bl, 114
	mov rbx, qword ptr [rbp - 48]
	jne .L1d0283
	lea rsi, [rip + aRemovechild]
	mov rdi, r15
	call are_strings_equal
	test eax, eax
	je .L1d0283
	call clear_unused_cached_shapes
	call clear_draw_cache
	jmp .L1d0283
.L1d0153:
	mov r13, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
.L1d015b:
	mov ecx, dword ptr [rip + draw_cache_current_index]
	movsxd rax, dword ptr [rip + draw_cache_entry_count]
	cmp ecx, eax
	jge .L1d0180
	movsxd rdx, ecx
	lea rsi, [rip + draw_cache_entries]
	shl rdx, 5
	cmp qword ptr [rdx + rsi], r12
	je .L1d01ae
.L1d0180:
	mov ecx, eax
	lea rdx, [rip + draw_cache_entries]
	xor esi, esi
	sar ecx, 31
	andn ecx, ecx, eax
.L1d0193:
	cmp rcx, rsi
	je .L1d01a8
	cmp qword ptr [rdx], r12
	je .L1d01a6
	inc rsi
	add rdx, 32
	jmp .L1d0193
.L1d01a6:
	mov ecx, esi
.L1d01a8:
	mov dword ptr [rip + draw_cache_current_index], ecx
.L1d01ae:
	cmp ecx, eax
	jne .L1d0202
	cmp eax, 64
	je .L1d0283
	test r14d, r14d
	jne .L1d0283
	test byte ptr [rip + is_draw_cache_enabled], 1
	je .L1d0283
	lea ecx, [rax + 1]
	shl rax, 5
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + draw_cache_entry_count], ecx
	lea rcx, [rip + draw_cache_entries]
	mov qword ptr [rax + rcx], r12
	and qword ptr [rax + rcx + 24], 0
	lea rdx, [rcx + rax]
	vmovups xmmword ptr [rax + rcx + 8], xmm0
	mov r12, rdx
	jmp .L1d0239
.L1d0202:
	movsxd rax, ecx
	lea r12, [rip + draw_cache_entries]
	shl rax, 5
	add r12, rax
	cmp byte ptr [rip + is_draw_cache_enabled], 0
	je .L1d025a
	test r14d, r14d
	je .L1d0239
	cmp byte ptr [r12 + 28], 0
	mov qword ptr [rbp - 48], rbx
	je .L1d02b3
	push 16
	pop rbx
	jmp .L1d02c3
.L1d0239:
	mov eax, dword ptr [rip + draw_cache_used_count]
	mov word ptr [r12 + 28], 1
	mov dword ptr [r12 + 24], eax
	mov qword ptr [r12 + 16], 1
	push 1
	pop rax
	jmp .L1d02a4
.L1d025a:
	cmp byte ptr [r12 + 28], 0
	je .L1d026d
	call begin_draw_cache_frame
	mov byte ptr [r12 + 28], 0
.L1d026d:
	test r14d, r14d
	je .L1d0277
	call clear_unused_cached_shapes
.L1d0277:
	mov byte ptr [r12 + 31], 0
	and qword ptr [r12 + 8], 0
.L1d0283:
	mov rax, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 88]
	xor edx, edx
	mov rcx, r15
	mov r8, r13
	mov r9, rbx
	mov rsi, qword ptr [rax + 32]
	mov eax, GAME_CODE_21516D0
	call rax
	movzx eax, al
.L1d02a4:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1d02b3:
	push 8
	pop rbx
	cmp byte ptr [r12 + 31], 0
	je .L1d02c3
	call clear_unused_cached_shapes
.L1d02c3:
	mov rdi, qword ptr [r12 + rbx]
	mov rbx, qword ptr [rbp - 48]
	mov r14d, r14d
	mov qword ptr [rbp - 56], r12
	shl r14, 8
	mov rsi, r14
	or rsi, rbx
	mov qword ptr [rbp - 72], rdi
	call hash_draw_command
	imul rbx, rbx, 48
	xor r12d, r12d
.L1d02ec:
	cmp rbx, r12
	je .L1d0304
	mov rsi, qword ptr [r13 + r12 + 32]
	mov rdi, rax
	call hash_draw_command
	add r12, 48
	jmp .L1d02ec
.L1d0304:
	mov rcx, qword ptr [rbp - 72]
	or rax, 2
	test rcx, rcx
	cmove rax, rcx
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rcx + 16], rax
	cmp byte ptr [rcx + 28], 0
	je .L1d0350
	cmp byte ptr [rcx + 29], 0
	mov rbx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 80]
	jne .L1d0283
	movsxd rax, dword ptr [rip + draw_cache_used_count]
	lea ecx, [rax + rcx + 1]
	cmp ecx, 32769
	jl .L1d035d
	call begin_draw_cache_frame
	jmp .L1d0283
.L1d0350:
	mov rbx, qword ptr [rbp - 48]
	mov qword ptr [rcx + 8], rax
	jmp .L1d0283
.L1d035d:
	movsxd rdx, dword ptr [rip + draw_cache_current_index]
	mov rdi, qword ptr [rip + draw_cache_call_list]
	mov rsi, rbx
	lea ecx, [rax + 1]
	add r13, 32
	shl rsi, 16
	mov dword ptr [rip + draw_cache_used_count], ecx
	or rsi, r14
	or rsi, rdx
	lea rcx, [rdi + 8*rax + 8]
	lea edx, [rax + 2]
	mov qword ptr [rcx - 8], rsi
	xor esi, esi
	push 1
	pop rax
.L1d0396:
	cmp rbx, rsi
	je .L1d02a4
	mov rdi, qword ptr [r13]
	lea r8d, [rdx + rsi]
	add r13, 48
	mov dword ptr [rip + draw_cache_used_count], r8d
	mov qword ptr [rcx + 8*rsi], rdi
	inc rsi
	jmp .L1d0396
	.size invoke_flash_method, . - invoke_flash_method
.endif

// Creates colour transform objects that tint the menu's pictures.
.ifndef FROM_C_create_tint_transforms
	.section .text.create_tint_transforms,"ax",@progbits
	.globl create_tint_transforms
	.type create_tint_transforms,@function
create_tint_transforms:
	movabs rax, 627065227264
	mov rcx, qword ptr [rax]
	test rcx, rcx
	je .L1d0877
	movabs rax, 3552864306453825095
	cmp qword ptr [rcx], rax
	jne .L1d0877
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 872
	mov r15, rdi
	lea rbx, [rbp - 520]
	xor r12d, r12d
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 64], rdi
.L1d040d:
	cmp r12, 5
	je .L1d04e2
	mov r14d, 16777215
	cmp r12, 2
	ja .L1d0437
	lea rax, [rip + flash_ui_data_2c4219]
	movzx edi, byte ptr [r12 + rax]
	call get_shifted_accent_color
	mov r14d, eax
.L1d0437:
	lea rax, [rip + flash_ui_data_2c4214]
	imul rcx, r12, 72
	mov al, byte ptr [r12 + rax]
	mov byte ptr [rbp + rcx - 528], al
	lea ecx, [r12 - 3]
	mov dword ptr [rbp - 48], ecx
	push 16
	pop r13
	xor r15d, r15d
.L1d045c:
	cmp r15, 8
	je .L1d04d2
	cmp r15, 2
	ja .L1d047e
	shrx eax, r14d, r13d
	movzx eax, al
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_2445f8]
	jmp .L1d04c3
.L1d047e:
	cmp r12, 3
	vxorpd xmm0, xmm0, xmm0
	setb al
	cmp r15, 3
	setne cl
	jne .L1d049a
	vmovsd xmm0, qword ptr [rip + long_243370]
.L1d049a:
	or al, cl
	jne .L1d04c3
	mov edi, dword ptr [rbp - 48]
	call is_theme_effect_enabled
	vmovsd xmm0, qword ptr [rip + long_243370]
	test eax, eax
	jne .L1d04c3
	lea rax, [rip + flash_ui_data_2c4219]
	movzx edi, byte ptr [r12 + rax]
	call get_theme_opacity
.L1d04c3:
	vmovsd qword ptr [rbx + 8*r15], xmm0
	inc r15
	add r13d, -8
	jmp .L1d045c
.L1d04d2:
	mov r15, qword ptr [rbp - 64]
	inc r12
	add rbx, 72
	jmp .L1d040d
.L1d04e2:
	mov rax, qword ptr [rbp - 56]
	lea rbx, [rbp - 520]
	lea rdx, [rax + 928]
	lea rcx, [rax + 352]
	add rax, 640
	mov qword ptr [rbp - 88], rdx
	xor edx, edx
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 72], rcx
.L1d050f:
	cmp rdx, 5
	je .L1d0632
	imul rax, rdx, 72
	movzx eax, byte ptr [rbp + rax - 528]
	imul r12, rax, 48
	cmp dword ptr [rcx + r12 + 24], 0
	je .L1d0626
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 48], rdx
	cmp dword ptr [rax + r12 + 24], 0
	lea r14, [rax + r12]
	je .L1d057a
	xor r13d, r13d
.L1d054c:
	cmp r13, 64
	je .L1d0605
	lea rax, [rip + flash_ui_pointer_23f720]
	mov r8, qword ptr [rbx + r13]
	mov rdi, r15
	mov rsi, r14
	mov rdx, qword ptr [r13 + rax]
	push 5
	pop rcx
	call set_flash_property
	add r13, 8
	jmp .L1d054c
.L1d057a:
	lea rax, [rcx + r12]
	lea r13, [rbp - 912]
	xor r15d, r15d
	mov qword ptr [rbp - 80], rax
.L1d058c:
	cmp r15, 8
	je .L1d05a9
	vmovsd xmm0, qword ptr [rbx + 8*r15]
	mov rdi, r13
	call set_flash_number
	inc r15
	add r13, 48
	jmp .L1d058c
.L1d05a9:
	mov rdi, r14
	call clear_flash_value
	mov rax, qword ptr [rbp - 56]
	lea r13, [rax + r12]
	mov rdi, r13
	call clear_flash_value
	mov r15, qword ptr [rbp - 64]
	mov rsi, r14
	lea rdx, [rip + aFlashGeomColor]
	lea rcx, [rbp - 912]
	mov rdi, r15
	push 8
	pop r8
	xor r9d, r9d
	mov eax, GAME_CODE_214F9B0
	call rax
	test al, al
	je .L1d061e
	mov rsi, qword ptr [rbp - 80]
	mov rdi, r15
	lea rdx, [rip + aTransform]
	mov rcx, r13
	call get_flash_member
	test eax, eax
	je .L1d061e
.L1d0605:
	add r12, qword ptr [rbp - 56]
	mov rdi, r15
	lea rdx, [rip + aColortransform]
	mov rcx, r14
	mov rsi, r12
	call set_flash_member
.L1d061e:
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 48]
.L1d0626:
	inc rdx
	add rbx, 72
	jmp .L1d050f
.L1d0632:
	movabs rax, 627065227264
	cmp qword ptr [rax], 0
	je .L1d064d
	mov r12d, 8192
	add r12, qword ptr [rax]
	jmp .L1d0650
.L1d064d:
	xor r12d, r12d
.L1d0650:
	mov rcx, qword ptr [rax]
	test r12, r12
	setne al
	test rcx, rcx
	mov qword ptr [rbp - 72], rcx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1d0866
	mov rax, qword ptr [rbp - 72]
	lea rdx, [r12 + 6184]
	lea rcx, [r12 + 6280]
	xor r15d, r15d
	mov qword ptr [rbp - 96], r12
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 80], rcx
	add rax, 1216
	mov qword ptr [rbp - 56], rax
.L1d069b:
	mov rcx, qword ptr [rbp - 72]
	movabs rax, 3552864306453825095
	cmp qword ptr [rcx], rax
	jne .L1d0866
	cmp r15, 3
	ja .L1d0866
	imul rax, r15, 48
	cmp r15, 1
	push 17
	pop rcx
	mov rsi, qword ptr [rbp - 80]
	mov edi, r15d
	sbb ecx, 0
	lea rdx, [r12 + rax + 6376]
	lea r13, [r12 + rax + 6280]
	or edi, 14
	cmp r15, 2
	cmovb edi, ecx
	cmp r15, 2
	lea rcx, [rsi + rax]
	cmovb rdx, rcx
	cmp r15, 2
	mov qword ptr [rbp - 48], rdx
	mov rdx, qword ptr [rbp - 88]
	lea rcx, [rdx + rax]
	mov rax, r15
	cmovb r13, rcx
	or rax, 68
	push 73
	pop rcx
	sub rcx, r15
	cmp r15, 2
	cmovae rcx, rax
	imul r14, rcx, 48
	vzeroupper
	call get_shifted_accent_color
	vmovaps ymm0, ymmword ptr [rip + flash_ui_block_2453a0]
	mov rcx, qword ptr [rbp - 56]
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovd xmm0, eax
	movzx eax, al
	vpbroadcastd xmm0, xmm0
	vpshufb xmm0, xmm0, xmmword ptr [rip + flash_ui_block_241350]
	vcvtdq2pd xmm0, xmm0
	vmovapd xmmword ptr [rbp - 128], xmm0
	vcvtsi2sd xmm0, xmm15, eax
	vmovsd qword ptr [rbp - 112], xmm0
	and qword ptr [rbp - 104], 0
	cmp dword ptr [rcx + r14 + 24], 0
	je .L1d085e
	add r14, qword ptr [rbp - 56]
	lea r12, [rbp - 912]
	xor ebx, ebx
.L1d0785:
	cmp rbx, 8
	je .L1d07a8
	vmovsd xmm0, qword ptr [rbp + 8*rbx - 160]
	mov rdi, r12
	vzeroupper
	call set_flash_number
	inc rbx
	add r12, 48
	jmp .L1d0785
.L1d07a8:
	cmp dword ptr [r13 + 24], 0
	je .L1d07ea
	mov r12, qword ptr [rbp - 96]
	xor ebx, ebx
.L1d07b5:
	cmp rbx, 64
	je .L1d0844
	lea rax, [rip + flash_ui_pointer_23f720]
	mov r8, qword ptr [rbp + rbx - 160]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r13
	mov rdx, qword ptr [rbx + rax]
	push 5
	pop rcx
	vzeroupper
	call set_flash_property
	add rbx, 8
	jmp .L1d07b5
.L1d07ea:
	mov rdi, r13
	vzeroupper
	call clear_flash_value
	mov rdi, qword ptr [rbp - 48]
	call clear_flash_value
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r13
	lea rdx, [rip + aFlashGeomColor]
	lea rcx, [rbp - 912]
	push 8
	pop r8
	xor r9d, r9d
	mov eax, GAME_CODE_214F9B0
	call rax
	mov r12, qword ptr [rbp - 96]
	test al, al
	je .L1d085e
	mov rdi, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 48]
	mov rsi, r14
	lea rdx, [rip + aTransform]
	call get_flash_member
	test eax, eax
	je .L1d085e
.L1d0844:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rip + aColortransform]
	mov rcx, r13
	vzeroupper
	call set_flash_member
.L1d085e:
	inc r15
	jmp .L1d069b
.L1d0866:
	add rsp, 872
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1d0877:
	vzeroupper
	ret
	.size create_tint_transforms, . - create_tint_transforms
.endif

// Reads a named member of a Flash object.
.ifndef FROM_C_get_flash_member
	.section .text.get_flash_member,"ax",@progbits
	.globl get_flash_member
	.type get_flash_member,@function
get_flash_member:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdi
	mov rdi, rsi
	mov rbx, rcx
	mov r14, rdx
	mov r12, rsi
	call is_flash_object_valid
	mov rdi, rbx
	mov r13d, eax
	call clear_flash_value
	test r13d, r13d
	je .L1d0b60
	mov rsi, qword ptr [r12 + 32]
	mov eax, GAME_CODE_2149810
	mov rdi, r15
	mov rdx, r14
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	movzx eax, al
	jmp .L1d0b62
.L1d0b60:
	xor eax, eax
.L1d0b62:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_flash_member, . - get_flash_member
.endif

// Sets a named member of a Flash object.
.ifndef FROM_C_set_flash_member
	.section .text.set_flash_member,"ax",@progbits
	.globl set_flash_member
	.type set_flash_member,@function
set_flash_member:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, rdi
	mov rdi, rsi
	mov rbx, rcx
	mov r14, rdx
	mov r12, rsi
	call is_flash_object_valid
	test eax, eax
	je .L1d0bb4
	mov rsi, qword ptr [r12 + 32]
	mov eax, GAME_CODE_214C170
	mov rdi, r15
	mov rdx, r14
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	movzx eax, al
	jmp .L1d0bb6
.L1d0bb4:
	xor eax, eax
.L1d0bb6:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size set_flash_member, . - set_flash_member
.endif

// Creates a sprite with a shape child and fetches its graphics object.
.ifndef FROM_C_ensure_flash_shape
	.section .text.ensure_flash_shape,"ax",@progbits
	.globl ensure_flash_shape
	.type ensure_flash_shape,@function
ensure_flash_shape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdx
	lea rdx, [rip + aFlashDisplaySp]
	mov r12, rsi
	mov r14, rdi
	call create_flash_object
	test eax, eax
	je .L1d0c46
	mov rdi, rbx
	movabs r15, 627065233600
	call clear_flash_value
	lea rdx, [rip + aFlashDisplaySh]
	mov rdi, r14
	mov rsi, r15
	call create_flash_object
	test eax, eax
	je .L1d0c39
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r14
	mov rsi, r12
	mov rcx, r15
	call invoke_flash_method
	lea rdx, [rip + data_24ec6d]
	mov rdi, r14
	mov rsi, r15
	mov rcx, rbx
	call get_flash_member
.L1d0c39:
	push 1
	pop rbx
	mov rdi, r15
	call release_flash_value
	jmp .L1d0c4e
.L1d0c46:
	and dword ptr [r12 + 24], 0
	xor ebx, ebx
.L1d0c4e:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size ensure_flash_shape, . - ensure_flash_shape
.endif

// Returns a Flash value as a number.
.ifndef FROM_C_get_flash_number
	.section .text.get_flash_number,"ax",@progbits
	.globl get_flash_number
	.type get_flash_number,@function
get_flash_number:
	mov eax, dword ptr [rdi + 24]
	lea ecx, [rax - 3]
	cmp ecx, 2
	jae .L1d0c6a
	vcvtsi2sd xmm0, xmm15, dword ptr [rdi + 32]
.L1d0c69:
	ret
.L1d0c6a:
	vxorpd xmm0, xmm0, xmm0
	cmp eax, 5
	jne .L1d0c69
	vmovsd xmm0, qword ptr [rdi + 32]
	ret
	.size get_flash_number, . - get_flash_number
.endif

// Stores a number in a Flash value.
.ifndef FROM_C_set_flash_number
	.section .text.set_flash_number,"ax",@progbits
	.globl set_flash_number
	.type set_flash_number,@function
set_flash_number:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	vmovsd qword ptr [rbp - 16], xmm0
	mov rbx, rdi
	call clear_flash_value
	vmovsd xmm0, qword ptr [rbp - 16]
	mov dword ptr [rbx + 24], 5
	mov rax, rbx
	vmovsd qword ptr [rbx + 32], xmm0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_flash_number, . - set_flash_number
.endif

// Sets a property of a Flash object, using cached property ids where possible.
.ifndef FROM_C_set_flash_property
	.section .text.set_flash_property,"ax",@progbits
	.globl set_flash_property
	.type set_flash_property,@function
set_flash_property:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 64], rdi
	mov rdi, rsi
	mov r14, r8
	mov r15d, ecx
	mov r12, rdx
	mov rbx, rsi
	call is_flash_object_valid
	mov dword ptr [rbp - 56], r15d
	test eax, eax
	je .L1e785b
	movabs rax, -7046029254386353131
	lea rcx, [rip + flash_ui_data_31cb60]
	mov qword ptr [rbp - 48], r14
	imul rax, r12
	shr rax, 58
	shl eax, 4
	lea r13, [rcx + rax]
	cmp qword ptr [rax + rcx], r12
	je .L1e786d
	push -11
	pop r15
	lea r14, [rip + flash_ui_data_2c5b80]
.L1e783e:
	test r15, r15
	je .L1e7873
	mov rdi, r14
	mov rsi, r12
	call are_strings_equal
	test eax, eax
	jne .L1e7878
	inc r15
	add r14, 16
	jmp .L1e783e
.L1e785b:
	xor r13d, r13d
	mov r8, r14
	xor r15d, r15d
	mov dword ptr [rbp - 52], 0
	jmp .L1e78cc
.L1e786d:
	mov r15d, dword ptr [r13 + 8]
	jmp .L1e7888
.L1e7873:
	xor r15d, r15d
	jmp .L1e787c
.L1e7878:
	add r15d, 12
.L1e787c:
	mov r14, qword ptr [rbp - 48]
	mov dword ptr [r13 + 8], r15d
	mov qword ptr [r13], r12
.L1e7888:
	cmp r15d, 11
	sete al
	mov dword ptr [rbp - 52], eax
	jne .L1e78a0
	mov rdi, qword ptr [rbp - 48]
	call hash_string
	mov r14, rax
.L1e78a0:
	test r15d, r15d
	setne r13b
	je .L1e78c8
	test byte ptr [rip + is_draw_cache_enabled], 1
	je .L1e78c8
	mov rdi, qword ptr [rbx + 32]
	mov esi, r15d
	mov rdx, r14
	call is_property_already_set
	test eax, eax
	jne .L1e7922
	mov r13b, 1
.L1e78c8:
	mov r8, qword ptr [rbp - 48]
.L1e78cc:
	mov rdi, qword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 56]
	movabs r9, 627065229480
	mov rsi, rbx
	mov rdx, r12
	call set_flash_member_typed
	test r13b, r13b
	je .L1e7922
	test eax, eax
	je .L1e7922
	mov rdi, qword ptr [rbx + 32]
	mov esi, r15d
	mov rdx, r14
	call store_cached_property
	cmp byte ptr [rbp - 52], 0
	je .L1e7922
	mov rdi, qword ptr [rbx + 32]
	push 13
	pop rsi
	xor edx, edx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp store_cached_property
.L1e7922:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_flash_property, . - set_flash_property
.endif

// Empties the cached draw call table and its per object hashes.
.ifndef FROM_C_clear_draw_cache
	.section .text.clear_draw_cache,"ax",@progbits
	.globl clear_draw_cache
	.type clear_draw_cache,@function
clear_draw_cache:
	mov rdi, qword ptr [rip + draw_cache_hash_table]
	mov ecx, 16384
	xor eax, eax
	xor edx, edx
	xor esi, esi
	rep stosd dword ptr es:[rdi], eax
	mov eax, dword ptr [rip + draw_cache_entry_count]
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	lea rcx, [rip + draw_cache_entries]
	shl rax, 5
.L1f59c6:
	cmp rax, rsi
	je .L1f59de
	and qword ptr [rsi + rcx + 8], 0
	movzx edi, byte ptr [rsi + rcx + 28]
	add rsi, 32
	or edx, edi
	jmp .L1f59c6
.L1f59de:
	test edx, edx
	je .L1f59e3
	ret
.L1f59e3:
	and dword ptr [rip + draw_cache_entry_count], 0
	ret
	.size clear_draw_cache, . - clear_draw_cache
.endif

// Creates a hidden text field with embedded fonts and adds it to a parent.
.ifndef FROM_C_create_flash_text_field
	.section .text.create_flash_text_field,"ax",@progbits
	.globl create_flash_text_field
	.type create_flash_text_field,@function
create_flash_text_field:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov rdi, rdx
	mov r12, rcx
	mov rbx, rdx
	mov r15, rsi
	call clear_flash_value
	lea rdx, [rip + aFlashTextTextf]
	mov eax, GAME_CODE_214F9B0
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor r13d, r13d
	call rax
	test al, al
	je .L1f5a8d
	lea rdx, [rip + aEmbedfonts]
	push 2
	pop r13
	push 1
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r13d
	mov r9, r12
	call set_flash_member_typed
	lea rdx, [rip + data_25812e]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r13d
	xor r8d, r8d
	mov r9, r12
	call set_flash_member_typed
	mov rsi, qword ptr [r15 + 32]
	lea rcx, [rip + aAddchild]
	mov eax, GAME_CODE_21516D0
	mov rdi, r14
	xor edx, edx
	mov r8, rbx
	push 1
	pop r9
	call rax
	movzx r13d, al
.L1f5a8d:
	mov eax, r13d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_flash_text_field, . - create_flash_text_field
.endif

// Fills a Flash value with a type and data and sets it as a member.
.ifndef FROM_C_set_flash_member_typed
	.section .text.set_flash_member_typed,"ax",@progbits
	.globl set_flash_member_typed
	.type set_flash_member_typed,@function
set_flash_member_typed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdi
	mov rdi, rsi
	mov rbx, r9
	mov r12, r8
	mov r14d, ecx
	mov qword ptr [rbp - 48], rdx
	mov r13, rsi
	call is_flash_object_valid
	test eax, eax
	je .L1f5afc
	mov rdi, rbx
	call clear_flash_value
	mov dword ptr [rbx + 24], r14d
	mov qword ptr [rbx + 32], r12
	mov rdx, qword ptr [rbp - 48]
	mov eax, GAME_CODE_214C170
	mov rdi, r15
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	mov rsi, qword ptr [r13 + 32]
	call rax
	movzx eax, al
	jmp .L1f5afe
.L1f5afc:
	xor eax, eax
.L1f5afe:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_flash_member_typed, . - set_flash_member_typed
.endif

// Says whether a Flash value holds a live object.
.ifndef FROM_C_is_flash_object_valid
	.section .text.is_flash_object_valid,"ax",@progbits
	.globl is_flash_object_valid
	.type is_flash_object_valid,@function
is_flash_object_valid:
	xor eax, eax
	test rdi, rdi
	je .L1f5b24
	test byte ptr [rdi + 24], 64
	je .L1f5b24
	xor eax, eax
	cmp qword ptr [rdi + 32], 0
	setne al
.L1f5b24:
	ret
	.size is_flash_object_valid, . - is_flash_object_valid
.endif

// Creates a Flash URLRequest for an image address.
.ifndef FROM_C_create_url_request
	.section .text.create_url_request,"ax",@progbits
	.globl create_url_request
	.type create_url_request,@function
create_url_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	vmovaps ymm0, ymmword ptr [rip + block_2450c0]
	lea r15, [rbp - 72]
	mov r14, rdi
	mov rdi, rsi
	mov rbx, rsi
	vmovups ymmword ptr [r15], ymm0
	and qword ptr [r15 + 40], 0
	mov qword ptr [r15 + 32], rdx
	vzeroupper
	call clear_flash_value
	lea rdx, [rip + aFlashNetUrlreq]
	push 1
	pop r8
	mov eax, GAME_CODE_214F9B0
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	xor r9d, r9d
	call rax
	movzx eax, al
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size create_url_request, . - create_url_request
.endif

// Creates a Flash object of the named class without arguments.
.ifndef FROM_C_create_flash_object
	.section .text.create_flash_object,"ax",@progbits
	.globl create_flash_object
	.type create_flash_object,@function
create_flash_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rdi
	mov rdi, rsi
	mov rbx, rdx
	mov r14, rsi
	call clear_flash_value
	mov eax, GAME_CODE_214F9B0
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	movzx eax, al
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size create_flash_object, . - create_flash_object
.endif

// Sends clear to cached shapes that were not drawn.
.ifndef FROM_C_clear_unused_cached_shapes
	.section .text.clear_unused_cached_shapes,"ax",@progbits
	.globl clear_unused_cached_shapes
	.type clear_unused_cached_shapes,@function
clear_unused_cached_shapes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov eax, dword ptr [rip + draw_cache_entry_count]
	lea r14, [rip + flash_ui_data_30d5bf]
	xor r15d, r15d
	lea rbx, [rip + data_250b2d]
	mov r12d, GAME_CODE_21516D0
.L1f5c0f:
	movsxd rcx, eax
	cmp r15, rcx
	jge .L1f5c51
	cmp byte ptr [r14], 0
	je .L1f5c48
	mov byte ptr [r14], 0
	mov qword ptr [r14 - 23], 1
	mov rdi, qword ptr [rip + draw_cache_owner]
	xor edx, edx
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	mov rsi, qword ptr [r14 - 31]
	call r12
	mov eax, dword ptr [rip + draw_cache_entry_count]
.L1f5c48:
	inc r15
	add r14, 32
	jmp .L1f5c0f
.L1f5c51:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size clear_unused_cached_shapes, . - clear_unused_cached_shapes
.endif

// Resets per frame hashes and remembers which shapes were used last.
.ifndef FROM_C_begin_draw_cache_frame
	.section .text.begin_draw_cache_frame,"ax",@progbits
	.globl begin_draw_cache_frame
	.type begin_draw_cache_frame,@function
begin_draw_cache_frame:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, dword ptr [rip + draw_cache_entry_count]
	lea rbx, [rip + draw_cache_entries]
	mov byte ptr [rip + is_draw_cache_frame_open], 0
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
	shl rax, 5
.L1f5c84:
	cmp rax, rcx
	je .L1f5ca4
	cmp byte ptr [rcx + rbx + 28], 0
	je .L1f5c94
	xor edx, edx
	jmp .L1f5c99
.L1f5c94:
	mov rdx, qword ptr [rcx + rbx + 8]
.L1f5c99:
	mov qword ptr [rcx + rbx + 8], rdx
	add rcx, 32
	jmp .L1f5c84
.L1f5ca4:
	call flush_cached_draw_calls
	mov eax, dword ptr [rip + draw_cache_entry_count]
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
	shl rax, 5
.L1f5cbf:
	cmp rax, rcx
	je .L1f5cd2
	mov dl, byte ptr [rcx + rbx + 28]
	mov byte ptr [rcx + rbx + 29], dl
	add rcx, 32
	jmp .L1f5cbf
.L1f5cd2:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size begin_draw_cache_frame, . - begin_draw_cache_frame
.endif

// Mixes two values into a hash.
.ifndef FROM_C_hash_draw_command
	.section .text.hash_draw_command,"ax",@progbits
	.globl hash_draw_command
	.type hash_draw_command,@function
hash_draw_command:
	xor rdi, rsi
	movabs rcx, -7046029254386353131
	imul rcx, rdi
	mov rax, rcx
	shr rax, 29
	xor rax, rcx
	ret
	.size hash_draw_command, . - hash_draw_command
.endif

// Replays the stored drawing commands of changed shapes to Flash.
.ifndef FROM_C_flush_cached_draw_calls
	.section .text.flush_cached_draw_calls,"ax",@progbits
	.globl flush_cached_draw_calls
	.type flush_cached_draw_calls,@function
flush_cached_draw_calls:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	mov eax, dword ptr [rip + draw_cache_entry_count]
	lea r14, [rip + flash_ui_data_30d5bf]
	xor r15d, r15d
	lea rbx, [rip + data_250b2d]
	mov r12d, GAME_CODE_21516D0
.L1f5d26:
	movsxd rcx, eax
	cmp r15, rcx
	jge .L1f5db2
	cmp byte ptr [r14 - 3], 0
	je .L1f5d76
	mov cl, byte ptr [r14 - 2]
	test cl, cl
	jne .L1f5d5b
	test byte ptr [rip + is_draw_cache_frame_open], 1
	je .L1f5d5b
	cmp qword ptr [r14 - 15], 1
	jne .L1f5d67
	cmp qword ptr [r14 - 23], 1
	setne cl
	jmp .L1f5d69
.L1f5d5b:
	mov byte ptr [r14], 0
	test cl, cl
	jne .L1f5d76
	xor ecx, ecx
	jmp .L1f5d6c
.L1f5d67:
	xor ecx, ecx
.L1f5d69:
	mov byte ptr [r14], cl
.L1f5d6c:
	mov rdx, qword ptr [r14 - 15]
	cmp rdx, qword ptr [r14 - 23]
	jne .L1f5d84
.L1f5d76:
	mov byte ptr [r14 - 1], 0
.L1f5d7b:
	inc r15
	add r14, 32
	jmp .L1f5d26
.L1f5d84:
	mov edx, ecx
	xor dl, 1
	mov byte ptr [r14 - 1], dl
	test cl, cl
	jne .L1f5d7b
	mov rdi, qword ptr [rip + draw_cache_owner]
	mov rsi, qword ptr [r14 - 31]
	xor edx, edx
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call r12
	mov eax, dword ptr [rip + draw_cache_entry_count]
	jmp .L1f5d7b
.L1f5db2:
	mov eax, dword ptr [rip + draw_cache_used_count]
	xor esi, esi
	mov edi, 1040
	lea r8, [rip + draw_cache_entries]
	lea r15, [rbp - 448]
.L1f5dcd:
	cmp esi, eax
	jge .L1f5e9c
	mov rcx, qword ptr [rip + draw_cache_call_list]
	mov edx, esi
	mov r9, qword ptr [rcx + 8*rdx]
	movzx r13d, r9b
	bextr edx, r9d, edi
	shl r13d, 5
	cmp byte ptr [r13 + r8 + 30], 0
	je .L1f5e93
	add r13, r8
	cmp esi, dword ptr [r13 + 24]
	jl .L1f5e93
	lea eax, [rsi + 1]
	mov r14d, edx
	xor ebx, ebx
	mov qword ptr [rbp - 48], r9
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdx
	lea r12, [rcx + 8*rax]
.L1f5e20:
	cmp r14, rbx
	je .L1f5e46
	mov rdi, r15
	call clear_flash_value
	mov dword ptr [r15 + 24], 5
	mov rax, qword ptr [r12 + 8*rbx]
	inc rbx
	mov qword ptr [r15 + 32], rax
	add r15, 48
	jmp .L1f5e20
.L1f5e46:
	mov rax, qword ptr [rbp - 48]
	lea rcx, [rip + flash_ui_pointer_23f6d0]
	mov rdi, qword ptr [rip + draw_cache_owner]
	mov rsi, qword ptr [r13]
	lea r15, [rbp - 448]
	xor edx, edx
	mov r9, r14
	mov r8, r15
	movzx eax, ah
	mov rcx, qword ptr [rcx + 8*rax]
	mov eax, GAME_CODE_21516D0
	call rax
	mov eax, dword ptr [rip + draw_cache_used_count]
	mov rsi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	mov edi, 1040
	lea r8, [rip + draw_cache_entries]
.L1f5e93:
	lea esi, [rsi + rdx + 1]
	jmp .L1f5dcd
.L1f5e9c:
	and dword ptr [rip + draw_cache_used_count], 0
	cmp byte ptr [rip + is_draw_cache_frame_open], 0
	jne .L1f5eb1
	call clear_unused_cached_shapes
.L1f5eb1:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size flush_cached_draw_calls, . - flush_cached_draw_calls
.endif

// Sets position, size, background colour and alpha of a text field and empties it.
.ifndef FROM_C_style_flash_text_box
	.section .text.style_flash_text_box,"ax",@progbits
	.globl style_flash_text_box
	.type style_flash_text_box,@function
style_flash_text_box:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	vmovsd qword ptr [rbp - 64], xmm4
	mov r12d, edx
	vmovsd qword ptr [rbp - 56], xmm3
	vmovsd qword ptr [rbp - 48], xmm2
	vmovsd qword ptr [rbp - 40], xmm1
	mov rbx, rsi
	mov r14, rdi
	vmovq r8, xmm0
	lea rdx, [rip + data_248a8d]
	push 5
	pop r15
	mov ecx, r15d
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 40]
	lea rdx, [rip + data_2476bd]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	vmovq r8, xmm0
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 48]
	lea rdx, [rip + data_25497f]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	vmovq r8, xmm0
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 56]
	lea rdx, [rip + data_24b5b3]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	vmovq r8, xmm0
	call set_flash_property
	lea rdx, [rip + aBackground]
	push 2
	pop rcx
	push 1
	pop r8
	mov rdi, r14
	mov rsi, rbx
	call set_flash_property
	mov eax, r12d
	lea rdx, [rip + aBackgroundcolo]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	vcvtsi2sd xmm0, xmm15, rax
	vmovq r8, xmm0
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 64]
	lea rdx, [rip + aAlpha]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	vmovq r8, xmm0
	call set_flash_property
	lea rdx, [rip + aHtmltext]
	lea r8, [rip + data_265828]
	push 6
	pop rcx
	mov rdi, r14
	mov rsi, rbx
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_flash_property
	.size style_flash_text_box, . - style_flash_text_box
.endif

// Creates a URL request and a Loader for a picture.
.ifndef FROM_C_create_picture_loader
	.section .text.create_picture_loader,"ax",@progbits
	.globl create_picture_loader
	.type create_picture_loader,@function
create_picture_loader:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	mov rdi, rdx
	mov r15, rcx
	mov rbx, rdx
	mov r12, rsi
	call clear_flash_value
	mov rdi, r14
	mov rsi, r12
	mov rdx, r15
	call create_url_request
	test eax, eax
	je .L1f609c
	lea rdx, [rip + aFlashDisplayLo]
	mov eax, GAME_CODE_214F9B0
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	mov rcx, rax
	xor eax, eax
	test cl, cl
	setne al
	jmp .L1f609e
.L1f609c:
	xor eax, eax
.L1f609e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size create_picture_loader, . - create_picture_loader
.endif

// Releases a managed Flash value if it holds one.
.ifndef FROM_C_release_flash_value
	.section .text.release_flash_value,"ax",@progbits
	.globl release_flash_value
	.type release_flash_value,@function
release_flash_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test byte ptr [rdi + 24], 64
	mov rbx, rdi
	je .L1f60cf
	mov rsi, qword ptr [rbx + 32]
	test rsi, rsi
	je .L1f60cf
	cmp qword ptr [rbx], -1
	je .L1f60cf
	mov eax, GAME_CODE_21513D0
	mov rdi, rbx
	call rax
.L1f60cf:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp clear_flash_value
	.size release_flash_value, . - release_flash_value
.endif

// Returns a cleared drawing layer shape, creating it at the right depth if needed.
.ifndef FROM_C_get_effect_shape_layer
	.section .text.get_effect_shape_layer,"ax",@progbits
	.globl get_effect_shape_layer
	.type get_effect_shape_layer,@function
get_effect_shape_layer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov qword ptr [rbp - 48], rdi
	movabs r13, 627065227264
	cmp qword ptr [r13], 0
	je .L1f7018
	mov ebx, 31744
	add rbx, qword ptr [r13]
	je .L1f7018
	movabs rax, 5932731931963049800
	cmp qword ptr [rbx], rax
	jne .L1f7018
	mov r12d, esi
	call get_selected_theme_id
	mov edi, eax
	call does_page_kind_need_layer
	mov ecx, r12d
	mov r12, qword ptr [rbp - 48]
	mov rsi, rbx
	lea rdx, [rbx + 704]
	lea rdi, [r13 + 3320]
	xor r15d, r15d
	lea r14, [rbp - 144]
	imul rcx, rcx, 48
	add rsi, 800
	mov qword ptr [rbp - 88], rdi
	mov qword ptr [rbp - 96], rdx
	mov qword ptr [rbp - 56], rsi
	lea rsi, [r13 + 2072]
	mov r13, rdx
	mov qword ptr [rbp - 72], rsi
	lea rbx, [rbx + rcx + 704]
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 80], rbx
.L1f6ea5:
	cmp r15, 96
	je .L1f6fe0
	cmp dword ptr [rbx + 24], 0
	jne .L1f6fe0
	test eax, eax
	je .L1f6fe0
	cmp dword ptr [r13 + 24], 0
	jne .L1f6fd3
	mov rdi, r13
	mov ebx, eax
	call clear_flash_value
	mov rax, qword ptr [rbp - 96]
	mov rdi, r12
	lea rdx, [rip + aFlashDisplaySh]
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	lea rsi, [rax + r15]
	mov eax, GAME_CODE_214F9B0
	call rax
	test al, al
	je .L1f7018
	vmovaps ymm0, ymmword ptr [rip + block_245140]
	movabs rax, 627065227264
	mov r8, qword ptr [rbp - 88]
	mov rdi, r12
	mov r12, r14
	mov rdx, r14
	lea rcx, [rip + aGetchildindex]
	vmovups ymmword ptr [rbp - 144], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbp - 112], xmm0
	mov rsi, qword ptr [rax + 2104]
	push 1
	pop r9
	mov eax, GAME_CODE_21516D0
	vzeroupper
	call rax
	test al, al
	je .L1f6f59
	mov rdi, r12
	call get_flash_number
	jmp .L1f6f5d
.L1f6f59:
	vxorps xmm0, xmm0, xmm0
.L1f6f5d:
	vmovups ymm1, ymmword ptr [r13]
	vmovups ymm2, ymmword ptr [r13 + 16]
	lea rdi, [rbp - 192]
	vmovups ymmword ptr [rbp - 224], ymm2
	vmovups ymmword ptr [rbp - 240], ymm1
	vzeroupper
	call set_flash_number
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 72]
	lea rdx, [rip + aAddchildat]
	lea rcx, [rbp - 240]
	push 2
	pop r8
	call invoke_flash_method
	lea r12, [r13 + 96]
	mov rdi, r12
	call clear_flash_value
	mov rdi, qword ptr [rbp - 48]
	mov rcx, r12
	mov r12, qword ptr [rbp - 48]
	mov rsi, r13
	lea rdx, [rip + data_24ec6d]
	call get_flash_member
	mov eax, ebx
	mov rbx, qword ptr [rbp - 80]
.L1f6fd3:
	add r13, 48
	add r15, 48
	jmp .L1f6ea5
.L1f6fe0:
	mov rcx, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 56]
	cmp dword ptr [rbx + rcx + 24], 0
	je .L1f7018
	add rbx, rcx
	lea rdx, [rip + data_250b2d]
	mov rdi, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r15d, r15d
	mov r14d, eax
	mov rsi, rbx
	call invoke_flash_method
	test r14d, r14d
	cmove rbx, r15
	jmp .L1f701a
.L1f7018:
	xor ebx, ebx
.L1f701a:
	mov rax, rbx
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_effect_shape_layer, . - get_effect_shape_layer
.endif

// Calls beginFill with a colour and alpha.
.ifndef FROM_C_begin_shape_fill
	.section .text.begin_shape_fill,"ax",@progbits
	.globl begin_shape_fill
	.type begin_shape_fill,@function
begin_shape_fill:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	mov eax, edx
	vmovsd qword ptr [rbp - 32], xmm0
	lea r15, [rbp - 128]
	mov r14, rdi
	mov rbx, rsi
	vcvtsi2sd xmm0, xmm15, rax
	mov rdi, r15
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 32]
	lea rdi, [rbp - 80]
	call set_flash_number
	lea rdx, [rip + aBeginfill]
	push 2
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	call invoke_flash_method
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size begin_shape_fill, . - begin_shape_fill
.endif

// Calls drawRect on a shape.
.ifndef FROM_C_add_rect_to_shape
	.section .text.add_rect_to_shape,"ax",@progbits
	.globl add_rect_to_shape
	.type add_rect_to_shape,@function
add_rect_to_shape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 216
	lea r14, [rbp - 240]
	mov r15, rdi
	vmovsd qword ptr [rbp - 48], xmm3
	vmovsd qword ptr [rbp - 40], xmm2
	vmovsd qword ptr [rbp - 32], xmm1
	mov rbx, rsi
	mov rdi, r14
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 32]
	lea rdi, [rbp - 192]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 40]
	lea rdi, [rbp - 144]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 48]
	lea rdi, [rbp - 96]
	call set_flash_number
	lea rdx, [rip + aDrawrect]
	push 4
	pop r8
	mov rdi, r15
	mov rsi, rbx
	mov rcx, r14
	call invoke_flash_method
	add rsp, 216
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size add_rect_to_shape, . - add_rect_to_shape
.endif

// Draws a circle and ends the fill.
.ifndef FROM_C_draw_filled_circle
	.section .text.draw_filled_circle,"ax",@progbits
	.globl draw_filled_circle
	.type draw_filled_circle,@function
draw_filled_circle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	vmovsd qword ptr [rbp - 40], xmm3
	vmovsd qword ptr [rbp - 32], xmm2
	vmovsd qword ptr [rbp - 24], xmm1
	mov rbx, rsi
	mov r14, rdi
	call begin_shape_fill
	vmovsd xmm0, qword ptr [rbp - 24]
	vmovsd xmm1, qword ptr [rbp - 32]
	vmovsd xmm2, qword ptr [rbp - 40]
	mov rdi, r14
	mov rsi, rbx
	call add_circle_to_shape
	lea rdx, [rip + aEndfill]
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	jmp invoke_flash_method
	.size draw_filled_circle, . - draw_filled_circle
.endif

// Calls drawCircle on a shape.
.ifndef FROM_C_add_circle_to_shape
	.section .text.add_circle_to_shape,"ax",@progbits
	.globl add_circle_to_shape
	.type add_circle_to_shape,@function
add_circle_to_shape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 168
	lea r15, [rbp - 192]
	mov r14, rdi
	vmovsd qword ptr [rbp - 40], xmm2
	vmovsd qword ptr [rbp - 32], xmm1
	mov rbx, rsi
	mov rdi, r15
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 32]
	lea rdi, [rbp - 144]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 40]
	lea rdi, [rbp - 96]
	call set_flash_number
	lea rdx, [rip + aDrawcircle]
	push 3
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	call invoke_flash_method
	add rsp, 168
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size add_circle_to_shape, . - add_circle_to_shape
.endif

// Draws an ellipse centred on a point and ends the fill.
.ifndef FROM_C_draw_filled_ellipse
	.section .text.draw_filled_ellipse,"ax",@progbits
	.globl draw_filled_ellipse
	.type draw_filled_ellipse,@function
draw_filled_ellipse:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 232
	vmovsd qword ptr [rbp - 40], xmm4
	vmovsd qword ptr [rbp - 32], xmm3
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 48], xmm1
	mov rbx, rsi
	mov r14, rdi
	call begin_shape_fill
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rbp - 48]
	lea r15, [rbp - 256]
	vmulsd xmm0, xmm0, qword ptr [rbp - 32]
	mov rdi, r15
	vsubsd xmm0, xmm1, xmm0
	call set_flash_number
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rbp - 56]
	lea rdi, [rbp - 208]
	vmulsd xmm0, xmm0, qword ptr [rbp - 40]
	vsubsd xmm0, xmm1, xmm0
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 32]
	lea rdi, [rbp - 160]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 40]
	lea rdi, [rbp - 112]
	call set_flash_number
	lea rdx, [rip + aDrawellipse]
	push 4
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	call invoke_flash_method
	lea rdx, [rip + aEndfill]
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	add rsp, 232
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_filled_ellipse, . - draw_filled_ellipse
.endif

// Calls lineStyle with thickness, colour and alpha, or clears it.
.ifndef FROM_C_set_line_style
	.section .text.set_line_style,"ax",@progbits
	.globl set_line_style
	.type set_line_style,@function
set_line_style:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 160
	lea r14, [rbp - 192]
	mov r15, rdi
	vmovsd qword ptr [rbp - 48], xmm1
	mov r12d, edx
	vmovsd qword ptr [rbp - 40], xmm0
	mov rbx, rsi
	mov rdi, r14
	call set_flash_number
	mov eax, r12d
	lea rdi, [rbp - 144]
	vcvtsi2sd xmm0, xmm15, rax
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 48]
	lea rdi, [rbp - 96]
	call set_flash_number
	vmovsd xmm1, qword ptr [rbp - 40]
	vxorpd xmm0, xmm0, xmm0
	xor eax, eax
	lea rdx, [rip + aLinestyle]
	mov rdi, r15
	mov rsi, rbx
	mov rcx, r14
	vucomisd xmm1, xmm0
	seta al
	lea r8d, [rax + 2*rax]
	call invoke_flash_method
	add rsp, 160
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size set_line_style, . - set_line_style
.endif

// Draws a line from one point to another.
.ifndef FROM_C_draw_line
	.section .text.draw_line,"ax",@progbits
	.globl draw_line
	.type draw_line,@function
draw_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	lea r14, [rbp - 160]
	mov r15, rdi
	vmovsd qword ptr [rbp - 64], xmm3
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 48], xmm1
	mov rbx, rsi
	mov rdi, r14
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 48]
	lea r12, [rbp - 112]
	mov rdi, r12
	call set_flash_number
	lea rdx, [rip + aMoveto]
	push 2
	pop r13
	mov rdi, r15
	mov rsi, rbx
	mov rcx, r14
	mov r8d, r13d
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rbp - 56]
	mov rdi, r14
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 64]
	mov rdi, r12
	call set_flash_number
	lea rdx, [rip + aLineto]
	mov rdi, r15
	mov rsi, rbx
	mov rcx, r14
	mov r8d, r13d
	call invoke_flash_method
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_line, . - draw_line
.endif

// Fills a rectangle in a colour.
.ifndef FROM_C_draw_filled_rect
	.section .text.draw_filled_rect,"ax",@progbits
	.globl draw_filled_rect
	.type draw_filled_rect,@function
draw_filled_rect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 240
	mov eax, edx
	vmovsd qword ptr [rbp - 40], xmm0
	lea r15, [rbp - 272]
	mov r14, rdi
	vmovsd qword ptr [rbp - 72], xmm4
	vmovsd qword ptr [rbp - 64], xmm3
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 48], xmm1
	mov rbx, rsi
	vcvtsi2sd xmm0, xmm15, rax
	mov rdi, r15
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 40]
	lea r12, [rbp - 224]
	mov rdi, r12
	call set_flash_number
	lea rdx, [rip + aBeginfill]
	push 2
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rbp - 48]
	mov rdi, r15
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 56]
	mov rdi, r12
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 64]
	lea rdi, [rbp - 176]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 72]
	lea rdi, [rbp - 128]
	call set_flash_number
	lea rdx, [rip + aDrawrect]
	push 4
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	call invoke_flash_method
	lea rdx, [rip + aEndfill]
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	add rsp, 240
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_filled_rect, . - draw_filled_rect
.endif

// Creates a shape above a given child if it does not exist and gets its graphics.
.ifndef FROM_C_ensure_shape_layer
	.section .text.ensure_shape_layer,"ax",@progbits
	.globl ensure_shape_layer
	.type ensure_shape_layer,@function
ensure_shape_layer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov r15, rdi
	mov rdi, rdx
	mov r13, rcx
	mov rbx, rdx
	mov r14, rsi
	call is_flash_object_valid
	test eax, eax
	je .L1f8e47
	push 1
	pop r13
.L1f8e32:
	mov eax, r13d
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1f8e47:
	vmovapd ymm0, ymmword ptr [rip + block_245140]
	lea rdx, [rbp - 88]
	movabs r12, 627065229336
	lea rcx, [rip + aGetchildindex]
	vmovupd ymmword ptr [rdx], ymm0
	vxorpd xmm0, xmm0, xmm0
	vmovupd xmmword ptr [rdx + 32], xmm0
	mov rsi, qword ptr [r12 + 32]
	push 1
	pop r9
	mov eax, GAME_CODE_21516D0
	mov rdi, r15
	mov r8, r13
	vzeroupper
	call rax
	xor r13d, r13d
	test al, al
	je .L1f8e32
	lea rdx, [rip + aFlashDisplaySh]
	mov rdi, r15
	mov rsi, r14
	call create_flash_object
	test eax, eax
	je .L1f8e32
	vmovupd ymm0, ymmword ptr [r14]
	vmovups ymm1, ymmword ptr [r14 + 16]
	lea r13, [rbp - 144]
	lea rdi, [rbp - 88]
	vmovups ymmword ptr [r13 - 32], ymm1
	vmovupd ymmword ptr [r13 - 48], ymm0
	vzeroupper
	call get_flash_number
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	mov rdi, r13
	call set_flash_number
	lea rdx, [rip + aAddchildat]
	lea rcx, [rbp - 192]
	push 2
	pop r8
	mov rdi, r15
	mov rsi, r12
	call invoke_flash_method
	lea rdx, [rip + data_24ec6d]
	mov rdi, r15
	mov rsi, r14
	mov rcx, rbx
	call get_flash_member
	mov r13d, eax
	jmp .L1f8e32
	.size ensure_shape_layer, . - ensure_shape_layer
.endif

// Draws a rectangle with fully rounded ends.
.ifndef FROM_C_draw_pill
	.section .text.draw_pill,"ax",@progbits
	.globl draw_pill
	.type draw_pill,@function
draw_pill:
	vminsd xmm5, xmm3, xmm4
	vmulsd xmm5, xmm5, qword ptr [rip + long_2436a0]
	jmp draw_filled_round_rect
	.size draw_pill, . - draw_pill
.endif

// Builds the eight corner points of a box and fills them.
.ifndef FROM_C_fill_rounded_shape
	.section .text.fill_rounded_shape,"ax",@progbits
	.globl fill_rounded_shape
	.type fill_rounded_shape,@function
fill_rounded_shape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 160
	lea r12, [rbp - 192]
	vmovsd qword ptr [rbp - 40], xmm0
	mov r15, rdi
	vmovaps xmm0, xmm1
	vmovaps xmm1, xmm2
	vmovaps xmm2, xmm3
	vmovaps xmm3, xmm4
	vmovaps xmm4, xmm5
	vmovaps xmm5, xmm6
	mov ebx, edx
	mov r14, rsi
	mov rdi, r12
	call build_cut_corner_points
	push 8
	pop r8
	vmovsd xmm0, qword ptr [rbp - 40]
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	mov rcx, r12
	call fill_polygon
	add rsp, 160
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_rounded_shape, . - fill_rounded_shape
.endif

// Computes the eight corner points of a box with cut corners.
.ifndef FROM_C_build_cut_corner_points
	.section .text.build_cut_corner_points,"ax",@progbits
	.globl build_cut_corner_points
	.type build_cut_corner_points,@function
build_cut_corner_points:
	sub rsp, 24
	vaddsd xmm2, xmm0, xmm2
	vaddsd xmm6, xmm0, xmm4
	vaddsd xmm3, xmm1, xmm3
	xor eax, eax
	vsubsd xmm7, xmm2, xmm4
	vaddsd xmm4, xmm1, xmm4
	vmovsd qword ptr [rsp - 128], xmm6
	vmovsd qword ptr [rsp - 120], xmm1
	vmovsd qword ptr [rsp - 112], xmm7
	vmovsd qword ptr [rsp - 104], xmm1
	vmovsd qword ptr [rsp - 96], xmm2
	vmovsd qword ptr [rsp - 88], xmm4
	vmovsd qword ptr [rsp - 80], xmm2
	vsubsd xmm7, xmm3, xmm5
	vsubsd xmm2, xmm2, xmm5
	vaddsd xmm5, xmm0, xmm5
	vmovsd qword ptr [rsp - 72], xmm7
	vmovsd qword ptr [rsp - 64], xmm2
	vmovsd qword ptr [rsp - 56], xmm3
	vmovsd qword ptr [rsp - 48], xmm5
	vmovsd qword ptr [rsp - 40], xmm3
	vmovsd qword ptr [rsp - 32], xmm0
	vmovsd qword ptr [rsp - 24], xmm7
	vmovsd qword ptr [rsp - 16], xmm0
	vmovsd qword ptr [rsp - 8], xmm4
	vmovsd qword ptr [rsp], xmm6
	vmovsd qword ptr [rsp + 8], xmm1
.L1f948b:
	cmp rax, 18
	je .L1f94a1
	vmovsd xmm0, qword ptr [rsp + 8*rax - 128]
	vmovsd qword ptr [rdi + 8*rax], xmm0
	inc rax
	jmp .L1f948b
.L1f94a1:
	add rsp, 24
	ret
	.size build_cut_corner_points, . - build_cut_corner_points
.endif

// Fills a polygon in a colour.
.ifndef FROM_C_fill_polygon
	.section .text.fill_polygon,"ax",@progbits
	.globl fill_polygon
	.type fill_polygon,@function
fill_polygon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov eax, edx
	vmovsd qword ptr [rbp - 48], xmm0
	lea r13, [rbp - 144]
	mov r14, rdi
	mov r15d, r8d
	mov r12, rcx
	mov rbx, rsi
	vcvtsi2sd xmm0, xmm15, rax
	mov rdi, r13
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 48]
	lea rdi, [rbp - 96]
	call set_flash_number
	lea rdx, [rip + aBeginfill]
	push 2
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r13
	call invoke_flash_method
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	mov ecx, r15d
	call trace_polygon
	lea rdx, [rip + aEndfill]
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_polygon, . - fill_polygon
.endif

// Moves to the first point and draws lines to the others.
.ifndef FROM_C_trace_polygon
	.section .text.trace_polygon,"ax",@progbits
	.globl trace_polygon
	.type trace_polygon,@function
trace_polygon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov eax, ecx
	mov rbx, rdx
	mov r15, rdi
	xor r14d, r14d
	lea r13, [rbp - 144]
	mov qword ptr [rbp - 48], rsi
	sar eax, 31
	andn r12d, eax, ecx
	shl r12, 4
.L1f956f:
	cmp r12, r14
	je .L1f95c0
	vmovsd xmm0, qword ptr [rbx + r14]
	mov rdi, r13
	call set_flash_number
	vmovsd xmm0, qword ptr [rbx + r14 + 8]
	lea rdi, [rbp - 96]
	call set_flash_number
	mov rsi, qword ptr [rbp - 48]
	test r14, r14
	lea rdx, [rip + aLineto]
	lea rax, [rip + aMoveto]
	mov rdi, r15
	mov rcx, r13
	cmove rdx, rax
	push 2
	pop r8
	call invoke_flash_method
	add r14, 16
	jmp .L1f956f
.L1f95c0:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size trace_polygon, . - trace_polygon
.endif

// Fills a rounded rectangle in a colour.
.ifndef FROM_C_draw_filled_round_rect
	.section .text.draw_filled_round_rect,"ax",@progbits
	.globl draw_filled_round_rect
	.type draw_filled_round_rect,@function
draw_filled_round_rect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 152
	mov eax, edx
	vmovsd qword ptr [rbp - 32], xmm0
	lea r15, [rbp - 176]
	mov r14, rdi
	vmovsd qword ptr [rbp - 40], xmm5
	vmovsd qword ptr [rbp - 72], xmm4
	vmovsd qword ptr [rbp - 64], xmm3
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 48], xmm1
	mov rbx, rsi
	vcvtsi2sd xmm0, xmm15, rax
	mov rdi, r15
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 32]
	lea rdi, [rbp - 128]
	call set_flash_number
	lea rdx, [rip + aBeginfill]
	push 2
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rbp - 40]
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rbp - 64]
	vmovsd xmm3, qword ptr [rbp - 72]
	mov rdi, r14
	mov rsi, rbx
	vaddsd xmm4, xmm0, xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	call add_round_rect_to_shape
	lea rdx, [rip + aEndfill]
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	add rsp, 152
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_filled_round_rect, . - draw_filled_round_rect
.endif

// Calls drawRoundRect on a shape.
.ifndef FROM_C_add_round_rect_to_shape
	.section .text.add_round_rect_to_shape,"ax",@progbits
	.globl add_round_rect_to_shape
	.type add_round_rect_to_shape,@function
add_round_rect_to_shape:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 328
	lea r14, [rbp - 352]
	mov r15, rdi
	vmovsd qword ptr [rbp - 32], xmm4
	vmovsd qword ptr [rbp - 56], xmm3
	vmovsd qword ptr [rbp - 48], xmm2
	vmovsd qword ptr [rbp - 40], xmm1
	mov rbx, rsi
	mov rdi, r14
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 40]
	lea rdi, [rbp - 304]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 48]
	lea rdi, [rbp - 256]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 56]
	lea rdi, [rbp - 208]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 32]
	lea rdi, [rbp - 160]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 32]
	lea rdi, [rbp - 112]
	call set_flash_number
	lea rdx, [rip + aDrawroundrect]
	push 6
	pop r8
	mov rdi, r15
	mov rsi, rbx
	mov rcx, r14
	call invoke_flash_method
	add rsp, 328
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size add_round_rect_to_shape, . - add_round_rect_to_shape
.endif

// Reads a numeric property, caching text widths.
.ifndef FROM_C_get_flash_number_member
	.section .text.get_flash_number_member,"ax",@progbits
	.globl get_flash_number_member
	.type get_flash_number_member,@function
get_flash_number_member:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdi
	mov rdi, rsi
	mov rbx, rdx
	mov r14, rsi
	call is_flash_object_valid
	test eax, eax
	je .L1fa1aa
	lea rsi, [rip + aTextwidth]
	mov rdi, rbx
	call are_strings_equal
	test eax, eax
	je .L1fa1aa
	mov r12, qword ptr [r14 + 32]
	shl r12, 4
	or r12, 13
	mov rdi, r12
	call find_flash_cache_slot
	cmp qword ptr [rax], r12
	jne .L1fa1d0
	mov r13, qword ptr [rax + 8]
	test r13, r13
	je .L1fa1d0
	mov rdi, r13
	call get_cache_record
	cmp qword ptr [rax], r13
	jne .L1fa1d0
	vmovsd xmm0, qword ptr [rax + 16]
	vxorpd xmm1, xmm1, xmm1
	mov r12, rax
	mov r13b, 1
	vucomisd xmm0, xmm1
	jb .L1fa1d6
	jmp .L1fa204
.L1fa1aa:
	movabs rcx, 627065229480
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x43,0x00,0x00,0x00
.L1fa1d0:
	xor r13d, r13d
	xor r12d, r12d
.L1fa1d6:
	movabs rcx, 627065229480
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	call read_flash_number_member
	test r13b, r13b
	je .L1fa204
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jbe .L1fa204
	vmovsd qword ptr [r12 + 16], xmm0
.L1fa204:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_flash_number_member, . - get_flash_number_member
.endif

// Reads a property and converts it to a number.
.ifndef FROM_C_read_flash_number_member
	.section .text.read_flash_number_member,"ax",@progbits
	.globl read_flash_number_member
	.type read_flash_number_member,@function
read_flash_number_member:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rcx
	call get_flash_member
	vxorpd xmm0, xmm0, xmm0
	test eax, eax
	je .L1fa251
	mov eax, dword ptr [rbx + 24]
	cmp eax, 3
	je .L1fa24c
	cmp eax, 4
	je .L1fa242
	cmp eax, 5
	jne .L1fa251
	vmovsd xmm0, qword ptr [rbx + 32]
	jmp .L1fa251
.L1fa242:
	mov eax, dword ptr [rbx + 32]
	vcvtsi2sd xmm0, xmm15, rax
	jmp .L1fa251
.L1fa24c:
	vcvtsi2sd xmm0, xmm15, dword ptr [rbx + 32]
.L1fa251:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size read_flash_number_member, . - read_flash_number_member
.endif

// Returns one record of the text measurement cache.
.ifndef FROM_C_get_cache_record
	.section .text.get_cache_record,"ax",@progbits
	.globl get_cache_record
	.type get_cache_record,@function
get_cache_record:
	and edi, 1023
	imul rax, rdi, 24
	add rax, qword ptr [rip + long_30d588]
	ret
	.size get_cache_record, . - get_cache_record
.endif

// Finds or picks the hash table slot for a cache key.
.ifndef FROM_C_find_flash_cache_slot
	.section .text.find_flash_cache_slot,"ax",@progbits
	.globl find_flash_cache_slot
	.type find_flash_cache_slot,@function
find_flash_cache_slot:
	movabs rcx, -7046029254386353131
	mov rdx, qword ptr [rip + draw_cache_hash_table]
	imul rcx, rdi
	shr rcx, 52
	mov esi, ecx
	shl esi, 4
	lea rax, [rdx + rsi]
	cmp qword ptr [rdx + rsi], rdi
	je .L1fa2ae
	xor ecx, 1
	shl ecx, 4
	lea rsi, [rdx + rcx]
	mov rcx, qword ptr [rdx + rcx]
	test rcx, rcx
	cmove rax, rsi
	cmp rcx, rdi
	cmove rax, rsi
.L1fa2ae:
	ret
	.size find_flash_cache_slot, . - find_flash_cache_slot
.endif

// Creates the controller button icon objects from the game's input icon classes.
.ifndef FROM_C_create_button_glyphs
	.section .text.create_button_glyphs,"ax",@progbits
	.globl create_button_glyphs
	.type create_button_glyphs,@function
create_button_glyphs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15, qword ptr [rip + button_glyph_objects]
	mov rbx, rdi
	movabs r14, 627065229320
	cmp r15, qword ptr [r14]
	jne .L1fa3be
	cmp byte ptr [rip + button_glyph_load_state], 0
	jle .L1fa4aa
	push 1
	pop rax
	jmp .L1fa634
.L1fa3be:
	lea rdi, [rip + button_glyph_objects]
	mov ecx, 4208
	xor eax, eax
	vpcmpeqd ymm0, ymm0, ymm0
	rep stosb byte ptr es:[rdi], al
	lea rdi, [rip + flash_ui_data_30c1a8]
	or dword ptr [rip + flash_ui_int_30c165], -1
	or qword ptr [rip + long_30c169], -1
	or word ptr [rip + flash_ui_short_30c171], -1
	vmovdqu ymmword ptr [rip + button_glyph_used_slots], ymm0
	vmovdqu ymmword ptr [rip + flash_ui_block_30d158], ymm0
	vmovaps ymm0, ymmword ptr [rip + block_2450c0]
	mov rax, qword ptr [r14]
	mov qword ptr [rip + button_glyph_objects], rax
	lea rax, [rip + aLnhkglyphs]
	vmovups ymmword ptr [rbp - 88], ymm0
	and qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], rax
	vzeroupper
	call clear_flash_value
	test r15, r15
	je .L1fa4bd
.L1fa438:
	lea r15, [rip + button_glyph_container]
	mov rdi, r15
	call clear_flash_value
	lea rdx, [rip + aFlashDisplaySp]
	mov eax, GAME_CODE_214F9B0
	mov rdi, rbx
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	test al, al
	je .L1fa51e
	lea r15, [rip + button_glyph_container]
	lea rdx, [rip + data_257559]
	lea r8, [rip + aLnhkglyphs]
	push 6
	pop rcx
	mov rdi, rbx
	mov rsi, r15
	call set_flash_property
	lea rsi, [r14 + 16]
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, rbx
	mov rcx, r15
	call invoke_flash_method
	jmp .L1fa525
.L1fa4aa:
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + button_glyph_retry_at]
	jns .L1fa525
	jmp .L1fa632
.L1fa4bd:
	mov rsi, qword ptr [r14 + 48]
	lea rdx, [rip + flash_ui_data_30c1a8]
	lea rcx, [rip + aGetchildbyname]
	lea r8, [rbp - 88]
	push 1
	pop r9
	mov eax, GAME_CODE_21516D0
	mov rdi, rbx
	call rax
	test al, al
	je .L1fa438
	mov eax, dword ptr [rip + flash_ui_int_30c1c0]
	and eax, 63
	cmp eax, 10
	jne .L1fa438
	lea rsi, [r14 + 16]
	lea rdx, [rip + aRemovechild]
	lea rcx, [rip + flash_ui_data_30c1a8]
	push 1
	pop r8
	mov rdi, rbx
	call invoke_flash_method
	jmp .L1fa438
.L1fa51e:
	and dword ptr [rip + int_30c190], 0
.L1fa525:
	cmp dword ptr [rip + int_30c190], 0
	je .L1fa61a
	lea r15, [rip + flash_ui_data_30c478]
	mov byte ptr [rip + button_glyph_load_state], 1
	push 4
	pop r13
	push 25
	pop r12
	add r14, 160
.L1fa54f:
	sub r13, 1
	jb .L1fa5a0
	cmp dword ptr [r15 - 648], 0
	jne .L1fa575
	lea rsi, [r15 - 672]
	mov rdi, rbx
	mov edx, r12d
	call create_button_icon
	test eax, eax
	je .L1fa593
.L1fa575:
	cmp dword ptr [r15 + 24], 0
	jne .L1fa59a
	mov rdi, rbx
	lea rsi, [rip + button_glyph_container]
	mov rdx, r15
	mov rcx, r14
	call create_flash_text_field
	jmp .L1fa59a
.L1fa593:
	mov byte ptr [rip + button_glyph_load_state], -1
.L1fa59a:
	add r15, 48
	jmp .L1fa54f
.L1fa5a0:
	lea r14, [rip + flash_ui_data_30c298]
	xor r15d, r15d
	lea r12, [rip + flash_ui_data_2c43d2]
.L1fa5b1:
	cmp r15, 10
	je .L1fa5e2
	cmp dword ptr [r14 + 24], 0
	jne .L1fa5d9
	movzx edx, byte ptr [r15 + r12]
	mov rdi, rbx
	mov rsi, r14
	call create_button_icon
	test eax, eax
	jne .L1fa5d9
	mov byte ptr [rip + button_glyph_load_state], -1
.L1fa5d9:
	inc r15
	add r14, 48
	jmp .L1fa5b1
.L1fa5e2:
	mov cl, byte ptr [rip + button_glyph_load_state]
	test cl, cl
	jns .L1fa611
	mov eax, 300
	add eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + aHotkeyGlyphsIn]
	mov dword ptr [rip + button_glyph_retry_at], eax
	xor eax, eax
	call write_log_line
	mov cl, byte ptr [rip + button_glyph_load_state]
.L1fa611:
	xor eax, eax
	test cl, cl
	setg al
	jmp .L1fa634
.L1fa61a:
	mov byte ptr [rip + button_glyph_load_state], -1
	mov eax, 300
	add eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + button_glyph_retry_at], eax
.L1fa632:
	xor eax, eax
.L1fa634:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_button_glyphs, . - create_button_glyphs
.endif

// Wraps a text in HTML with font, alignment, size and colour.
.ifndef FROM_C_build_html_text
	.section .text.build_html_text,"ax",@progbits
	.globl build_html_text
	.type build_html_text,@function
build_html_text:
	cmp dword ptr [rip + protected_block_state], 0
	je .L1fbd92
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov rbx, rsi
	lea rsi, [rip + flash_ui_data_2ebe29]
	mov r14, r9
	mov r12d, r8d
	mov r13d, ecx
	mov r15, rdx
	call append_string
	mov rdi, rax
	mov rsi, r15
	call append_string
	lea rsi, [rip + flash_ui_data_2ebe34]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, r13d
	call append_number
	lea rsi, [rip + flash_ui_data_2ebe48]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, r12d
	call append_number
	lea rsi, [rip + flash_ui_data_2ebe51]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov rsi, r14
	call append_string
	lea rsi, [rip + flash_ui_data_2ebe5b]
	mov rdi, rax
	call append_string
	mov r12, rax
	xor ecx, ecx
	push 1
	pop rax
.L1fbd1a:
	cmp rax, 7
	je .L1fbd47
	movsx edx, byte ptr [r14 + rax]
	test edx, edx
	je .L1fbd47
	mov esi, edx
	lea edi, [rdx - 48]
	or edx, 32
	shl ecx, 4
	add edx, -87
	cmp sil, 58
	cmovl edx, edi
	inc rax
	or edx, ecx
	mov ecx, edx
	jmp .L1fbd1a
.L1fbd47:
	mov r8d, dword ptr [rip + is_color_tag_text_enabled]
	mov rdi, qword ptr [rbp + 16]
	lea rsi, [rbp - 336]
	mov edx, 288
	call expand_color_tags_to_html
	mov rdi, r12
	mov rsi, rbx
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + flash_ui_data_2ebe5e]
	mov rdi, rax
	call append_string
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1fbd92:
	mov byte ptr [rdi], 0
	ret
	.size build_html_text, . - build_html_text
.endif

// Sets position, width and HTML text of a field, only when changed.
.ifndef FROM_C_set_text_field
	.section .text.set_text_field,"ax",@progbits
	.globl set_text_field
	.type set_text_field,@function
set_text_field:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r11, rdi
	mov r13, rsi
	movabs rdi, -3750763034362895579
	xor r8d, r8d
	movabs rax, 1099511628211
	mov rcx, rdx
	vmovsd qword ptr [rbp - 48], xmm0
	mov qword ptr [rbp - 72], rdx
.L1fbdd0:
	movzx edx, byte ptr [rcx]
	mov bl, 1
	cmp edx, 60
	je .L1fbdeb
	test edx, edx
	je .L1fbe39
	cmp edx, 62
	setne r9b
	and r8b, r9b
	mov ebx, r8d
.L1fbdeb:
	cmp rdx, 35
	mov r9d, ebx
	setne r8b
	xor r9b, 1
	or r9b, r8b
	jne .L1fbe2a
	lea r8, [rcx + 6]
	xor r9d, r9d
.L1fbe06:
	cmp r9d, 6
	je .L1fbe27
	movzx r10d, byte ptr [rcx + r9 + 1]
	test r10d, r10d
	je .L1fbe22
	cmp r10d, 34
	je .L1fbe22
	inc r9
	jmp .L1fbe06
.L1fbe22:
	add rcx, r9
	jmp .L1fbe2a
.L1fbe27:
	mov rcx, r8
.L1fbe2a:
	xor rdi, rdx
	inc rcx
	mov r8d, ebx
	imul rdi, rax
	jmp .L1fbdd0
.L1fbe39:
	vmovq r14, xmm1
	vmovsd qword ptr [rbp - 56], xmm3
	vmovsd qword ptr [rbp - 64], xmm2
	mov rbx, r11
	mov rsi, r14
	call hash_draw_command
	mov rdi, rax
	mov r15, rax
	call get_cache_record
	vmovq xmm0, qword ptr [rbp - 48]
	mov r12, rax
	lea rdx, [rip + data_248a8d]
	vmovq r8, xmm0
	push 5
	pop rcx
	mov rdi, rbx
	mov rsi, r13
	call set_flash_property
	mov qword ptr [rbp - 96], rbx
	mov rdi, rbx
	mov rbx, r13
	lea rdx, [rip + data_25497f]
	mov rsi, r13
	push 5
	pop rcx
	mov r8, r14
	call set_flash_property
	mov rax, qword ptr [r12]
	mov r14, r15
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rbp - 112], rax
	cmp rax, r15
	je .L1fbf23
	movabs r15, 627065229480
	lea rdx, [rip + aHtmltext]
	push 6
	pop rcx
	mov rbx, qword ptr [rbp - 96]
	mov r8, qword ptr [rbp - 72]
	mov rsi, r13
	mov rdi, rbx
	call set_flash_property
	mov rdi, rbx
	lea rdx, [rip + aTextheight]
	mov rsi, r13
	mov rcx, r15
	mov rbx, r13
	call get_flash_member
	test eax, eax
	je .L1fbf23
	cmp dword ptr [r15 + 24], 5
	jne .L1fbf23
	vmovsd xmm0, qword ptr [r15 + 32]
	vpxor xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jbe .L1fbf23
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0d,0x05,0xf9,0x50,0x04,0x00,0x02
.else
	.byte 0xc4,0xe3,0x79,0x0d,0x05,0xe2,0x50,0x04,0x00,0x02
.endif
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rax], r14
	vmovupd xmmword ptr [rax + 8], xmm0
.L1fbf23:
	vmovsd xmm2, qword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 80]
	vpxor xmm0, xmm0, xmm0
	mov r13, r14
	vaddsd xmm3, xmm2, qword ptr [rip + long_242e80]
	vmovq qword ptr [rbp - 88], xmm0
	cmp qword ptr [r12], r14
	jne .L1fbf6b
	vmovsd xmm0, qword ptr [r12 + 8]
	vmovsd qword ptr [rbp - 48], xmm3
	vmovsd qword ptr [rbp - 104], xmm0
	call get_active_theme_id
	vmovsd xmm2, qword ptr [rbp - 56]
	test eax, eax
	je .L1fbf72
.L1fbf65:
	vaddsd xmm0, xmm2, xmm2
	jmp .L1fbf92
.L1fbf6b:
	vmovsd xmm1, qword ptr [rbp - 64]
	jmp .L1fbfaf
.L1fbf72:
	call get_selected_theme_id
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovapd xmm0, xmm2
	cmp eax, 55
	jne .L1fbf92
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	vmovapd xmm0, xmm2
	je .L1fbf65
.L1fbf92:
	vucomisd xmm0, qword ptr [rbp - 104]
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm3, qword ptr [rbp - 48]
	jbe .L1fbfaf
	vmovsd xmm3, qword ptr [r12 + 8]
	vmovsd qword ptr [rbp - 88], xmm3
.L1fbfaf:
	vsubsd xmm0, xmm2, xmm3
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmovsd qword ptr [rbp - 48], xmm3
	lea rdx, [rip + data_2476bd]
	vaddsd xmm0, xmm1, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + long_243380]
	vmovq r8, xmm0
	push 5
	pop r14
	mov r15, qword ptr [rbp - 96]
	mov rsi, rbx
	mov ecx, r14d
	mov rdi, r15
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 48]
	lea rdx, [rip + data_24b5b3]
	mov rdi, r15
	mov rsi, rbx
	mov ecx, r14d
	vaddsd xmm0, xmm0, qword ptr [rip + long_2429a0]
	vmovq r8, xmm0
	call set_flash_property
	cmp qword ptr [rbp - 112], r13
	jne .L1fc034
	lea rdx, [rip + aHtmltext]
	push 6
	pop rcx
	mov r8, qword ptr [rbp - 72]
	mov rdi, r15
	mov rsi, rbx
	call set_flash_property
.L1fc034:
	cmp qword ptr [r12], r13
	jne .L1fc055
	mov rdi, rbx
	call is_flash_object_valid
	test eax, eax
	je .L1fc055
	mov rdi, qword ptr [rbx + 32]
	push 13
	pop rsi
	mov rdx, r13
	call store_cached_property
.L1fc055:
	vmovsd xmm0, qword ptr [rbp - 88]
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_text_field, . - set_text_field
.endif

// Creates one controller button icon of the game and adds it to a parent.
.ifndef FROM_C_create_button_icon
	.section .text.create_button_icon,"ax",@progbits
	.globl create_button_icon
	.type create_button_icon,@function
create_button_icon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	lea r12, [rbp - 80]
	mov rbx, rsi
	mov r14, rdi
	lea rsi, [rip + aPlatformPs5Inp]
	mov r15d, edx
	mov rdi, r12
	call append_string
	mov rdi, rax
	mov esi, r15d
	call append_number
	mov rdi, rbx
	call clear_flash_value
	mov eax, GAME_CODE_214F9B0
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor r15d, r15d
	call rax
	test al, al
	je .L1fc322
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, r14
	mov rsi, rbx
	xor r8d, r8d
	call set_flash_property
	lea rsi, [rip + button_glyph_container]
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r14
	mov rcx, rbx
	call invoke_flash_method
	mov r15d, eax
.L1fc322:
	mov eax, r15d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size create_button_icon, . - create_button_icon
.endif

// Gives an object a cached glow or shadow filter list.
.ifndef FROM_C_apply_text_filter
	.section .text.apply_text_filter,"ax",@progbits
	.globl apply_text_filter
	.type apply_text_filter,@function
apply_text_filter:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov dword ptr [rbp - 44], edx
	mov rbx, rsi
	mov r12, rdi
	call get_effects_shared_block
	xor r14d, r14d
	test rax, rax
	je .L1fc452
	cmp dword ptr [rbx + 24], 0
	je .L1fc452
	mov esi, dword ptr [rbp - 44]
	mov r15, rax
	movsxd rdi, esi
	cmp esi, 3
	je .L1fc38d
	cmp esi, 5
	jne .L1fc39d
	lea r13, [r15 + 624]
	add r15, 672
	jmp .L1fc3c7
.L1fc38d:
	lea r13, [r15 + 312]
	add r15, 360
	jmp .L1fc3c7
.L1fc39d:
	imul rcx, rdi, 48
	lea rax, [r15 + 416]
	lea rdx, [r15 + 464]
	cmp esi, 4
	lea r13, [r15 + rcx + 16]
	lea r15, [r15 + rcx + 160]
	cmove r13, rax
	cmove r15, rdx
.L1fc3c7:
	cmp dword ptr [r13 + 24], 0
	je .L1fc405
.L1fc3ce:
	cmp esi, 4
	jne .L1fc43a
	cmp dword ptr [r15 + 24], 0
	je .L1fc43a
	push 8
	pop rdi
	call get_shifted_accent_color
	mov eax, eax
	lea rdx, [rip + flash_ui_data_24fcb1]
	vcvtsi2sd xmm0, xmm15, rax
	vmovq r8, xmm0
	push 5
	pop rcx
	mov rdi, r12
	mov rsi, r15
	call set_flash_property
	jmp .L1fc43a
.L1fc405:
	mov qword ptr [rbp - 56], rdi
	mov rdi, r13
	call clear_flash_value
	lea rdx, [rip + aArray]
	mov eax, GAME_CODE_214F9B0
	mov rdi, r12
	mov rsi, r13
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor r14d, r14d
	call rax
	test al, al
	je .L1fc452
	cmp dword ptr [rbp - 44], 2
	jne .L1fc467
.L1fc43a:
	lea rdx, [rip + aFilters]
	mov rdi, r12
	mov rsi, rbx
	mov rcx, r13
	call set_flash_member
	mov r14d, eax
.L1fc452:
	mov eax, r14d
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1fc467:
	imul rax, qword ptr [rbp - 56], 104
	lea rcx, [rip + flash_ui_pointer_23f760]
	mov qword ptr [rbp - 80], rbx
	mov qword ptr [rbp - 64], r13
	mov qword ptr [rbp - 72], r12
	lea r14, [rbp - 608]
	xor r13d, r13d
	lea rbx, [rcx + rax]
	mov ecx, dword ptr [rax + rcx + 96]
	mov eax, ecx
	mov qword ptr [rbp - 56], rcx
	sar eax, 31
	andn r12d, eax, ecx
.L1fc49f:
	cmp r12, r13
	je .L1fc4bc
	vmovsd xmm0, qword ptr [rbx + 8*r13 + 8]
	mov rdi, r14
	call set_flash_number
	inc r13
	add r14, 48
	jmp .L1fc49f
.L1fc4bc:
	mov rdi, r15
	call clear_flash_value
	mov r12, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbx]
	mov r8, qword ptr [rbp - 56]
	lea rcx, [rbp - 608]
	mov eax, GAME_CODE_214F9B0
	mov rsi, r15
	xor r9d, r9d
	mov rdi, r12
	call rax
	mov r13, qword ptr [rbp - 64]
	test al, al
	je .L1fc507
	lea rdx, [rip + aPush]
	push 1
	pop r8
	mov rdi, r12
	mov rsi, r13
	mov rcx, r15
	call invoke_flash_method
.L1fc507:
	mov rbx, qword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 44]
	jmp .L1fc3ce
	.size apply_text_filter, . - apply_text_filter
.endif

// Sets a text in a field and returns its width, cached by hash.
.ifndef FROM_C_measure_text_width_1fcc18
	.section .text.measure_text_width_1fcc18,"ax",@progbits
	.globl measure_text_width_1fcc18
	.type measure_text_width_1fcc18,@function
measure_text_width_1fcc18:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 424
	mov r12, rcx
	test rsi, rsi
	je .L1fcca2
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	lea r13, [rbp - 60]
	call get_theme_settings_block
	mov ecx, dword ptr [rax + 16]
	mov qword ptr [rsp], r12
	lea r12, [rbp - 448]
	lea rdx, [rip + data_24b75c]
	lea r9, [rip + aFfffff]
	mov rsi, r13
	mov r8d, r15d
	mov rdi, r12
	call build_html_text
	mov rdi, r12
	call hash_string
	push 1
	pop rsi
	mov rdi, rax
	call hash_draw_command
	mov rdi, rax
	mov r15, rax
	call get_cache_record
	mov r12, rax
	cmp qword ptr [rax], r15
	jne .L1fccbb
	vmovsd xmm0, qword ptr [r12 + 16]
	jmp .L1fcd2c
.L1fcca2:
	mov rdi, r12
	add rsp, 424
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp measure_text_from_font
.L1fccbb:
	movabs r13, 627065229480
	lea rdx, [rip + aHtmltext]
	push 6
	pop rcx
	lea r8, [rbp - 448]
	mov rdi, r14
	mov rsi, rbx
	call set_flash_property
	lea rdx, [rip + aTextwidth]
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r13
	call get_flash_member
	vmovsd xmm0, qword ptr [rip + long_242880]
	test eax, eax
	je .L1fcd2c
	cmp dword ptr [r13 + 24], 5
	jne .L1fcd2c
	vmovsd xmm0, qword ptr [r13 + 32]
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jbe .L1fcd2c
	vxorpd xmm1, xmm1, xmm1
	mov qword ptr [r12], r15
	vunpcklpd xmm1, xmm1, xmm0
	vmovupd xmmword ptr [r12 + 8], xmm1
.L1fcd2c:
	add rsp, 424
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size measure_text_width_1fcc18, . - measure_text_width_1fcc18
.endif

// Unsure: computes a text's width from the font's glyph widths.
.ifndef FROM_C_measure_text_from_font
	.section .text.measure_text_from_font,"ax",@progbits
	.globl measure_text_from_font
	.type measure_text_from_font,@function
measure_text_from_font:
	vmovsd xmm0, qword ptr [rip + long_242880]
	cmp qword ptr [rip + menu_bitmap_target], 0
	je .L1fcdc0
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 984
	mov rbx, rdi
	push 2
	pop rdi
	call get_theme_font_index
	cmp eax, 3
	jne .L1fcdaf
	lea rdi, [rbp - 984]
	push 3
	pop rsi
	mov rdx, rbx
	xor ecx, ecx
	call shape_text_with_font
	vmovsd xmm0, qword ptr [rip + long_242880]
	test eax, eax
	je .L1fcdb7
	vmovsd xmm0, qword ptr [rip + menu_pixel_scale]
	vmulsd xmm0, xmm0, qword ptr [rip + long_242a50]
	vcvtsi2sd xmm1, xmm15, dword ptr [rbp - 24]
	vmulsd xmm0, xmm0, xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + long_243050]
	jmp .L1fcdb7
.L1fcdaf:
	vmovsd xmm0, qword ptr [rip + long_242880]
.L1fcdb7:
	add rsp, 984
	pop rbx
	pop rbp
.L1fcdc0:
	ret
	.size measure_text_from_font, . - measure_text_from_font
.endif

// Turns text with colour tags into glyph numbers, colours and total width.
.ifndef FROM_C_shape_text_with_font
	.section .text.shape_text_with_font,"ax",@progbits
	.globl shape_text_with_font
	.type shape_text_with_font,@function
shape_text_with_font:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov r8d, dword ptr [rip + is_color_tag_text_enabled]
	mov r15d, esi
	mov r14, rdi
	mov rdi, rdx
	lea rsi, [rbp - 320]
	mov edx, 256
	mov ebx, ecx
	call expand_color_tags_to_html
	and qword ptr [r14 + 960], 0
	mov qword ptr [rbp - 56], r14
	and dword ptr [r14 + 968], 0
	mov r14, rax
	mov eax, r15d
	mov r12d, ebx
	mov qword ptr [rbp - 48], 0
	imul r15, rax, 3724
	add r15, qword ptr [rip + font_glyph_tables]
.L1fcede:
	mov r13, r14
.L1fcee1:
	movzx ecx, byte ptr [r13]
	test ecx, ecx
	je .L1fd13c
	lea r14, [r13 + 1]
	cmp ecx, 60
	jne .L1fcf91
	cmp byte ptr [r14], 47
	jne .L1fcf21
	mov rdi, r14
	lea rsi, [rip + flash_ui_data_25e1b3]
	call starts_with
	test eax, eax
	je .L1fd128
	add r13, 7
	mov r12d, ebx
	jmp .L1fcee1
.L1fcf21:
	mov rdi, r14
	lea rsi, [rip + flash_ui_data_265143]
	call starts_with
	test eax, eax
	je .L1fd128
	xor r12d, r12d
	xor eax, eax
.L1fcf3d:
	cmp eax, 6
	je .L1fcf70
	movzx ecx, byte ptr [r13 + rax + 14]
	lea edx, [rcx - 48]
	cmp edx, 10
	jb .L1fcf64
	or ecx, 32
	lea edx, [rcx - 97]
	cmp edx, 5
	ja .L1fd128
	add ecx, -87
	mov edx, ecx
.L1fcf64:
	shl r12d, 4
	inc rax
	or r12d, edx
	jmp .L1fcf3d
.L1fcf70:
	xor eax, eax
	cmp byte ptr [r13 + 20], 34
	jne .L1fd12a
	cmp byte ptr [r13 + 21], 62
	lea r13, [r13 + 22]
	je .L1fcee1
	jmp .L1fd12a
.L1fcf91:
	cmp ecx, 38
	jne .L1fcfbb
	mov rdi, r14
	lea rsi, [rip + flash_ui_data_25e404]
	call starts_with
	test eax, eax
	je .L1fd02f
	add r13, 5
	mov r14, r13
	push 6
	jmp .L1fd04b
.L1fcfbb:
	cmp cl, -64
	jb .L1fd013
	xor eax, eax
	cmp cl, -17
	ja .L1fd12a
	xor edi, edi
	cmp cl, -32
	setb dil
	push 2
	pop rdx
	sub edx, edi
	shl edi, 4
	xor esi, esi
	or edi, 15
	add r14, rdx
	and edi, ecx
.L1fcfe6:
	mov ecx, edi
	cmp edx, esi
	je .L1fd013
	movzx edi, byte ptr [r13 + rsi + 1]
	mov r8d, edi
	and r8d, -64
	cmp r8d, 128
	jne .L1fd12a
	shl ecx, 6
	and edi, 63
	inc rsi
	or edi, ecx
	jmp .L1fcfe6
.L1fd013:
	cmp ecx, 160
	jne .L1fd072
	xor eax, eax
	cmp dword ptr [rbp - 48], 160
	jne .L1fd0e9
	jmp .L1fd12a
.L1fd02f:
	mov rdi, r14
	lea rsi, [rip + flash_ui_data_25e3f9]
	call starts_with
	test eax, eax
	je .L1fd04e
	add r13, 4
	mov r14, r13
	push 28
.L1fd04b:
	pop rax
	jmp .L1fd0c9
.L1fd04e:
	mov rdi, r14
	lea rsi, [rip + flash_ui_data_25e3ff]
	call starts_with
	add r13, 4
	test eax, eax
	cmovne r14, r13
	push 62
	pop rax
	mov ecx, eax
	push 38
	pop rax
	cmove ecx, eax
.L1fd072:
	lea eax, [rcx - 32]
	cmp eax, 95
	jb .L1fd0c9
	mov eax, 171
	xor edx, edx
	lea r9, [rip + flash_ui_data_2c4440]
.L1fd088:
	cmp edx, eax
	jge .L1fd0af
	lea esi, [rax + rdx]
	mov edi, esi
	and esi, -2
	movzx esi, word ptr [rsi + r9]
	shr edi
	lea r8d, [rdi + 1]
	cmp ecx, esi
	cmova edi, eax
	cmovbe r8d, edx
	mov edx, r8d
	mov eax, edi
	jmp .L1fd088
.L1fd0af:
	xor eax, eax
	cmp edx, 170
	jg .L1fd12a
	mov esi, edx
	movzx esi, word ptr [r9 + 2*rsi]
	cmp ecx, esi
	jne .L1fd12a
	add edx, 95
	mov eax, edx
.L1fd0c9:
	cmp dword ptr [rbp - 48], 160
	je .L1fd128
	test eax, eax
	je .L1fd0e7
	mov ecx, eax
	imul rcx, rcx, 14
	cmp word ptr [r15 + rcx + 2], 0
	jne .L1fd0e9
	jmp .L1fd128
.L1fd0e7:
	xor eax, eax
.L1fd0e9:
	mov ecx, eax
	mov rdx, qword ptr [rbp - 56]
	imul rcx, rcx, 14
	movzx ecx, word ptr [r15 + rcx + 4]
	add dword ptr [rdx + 960], ecx
	movsxd rcx, dword ptr [rbp - 48]
	mov dword ptr [rdx + 4*rcx + 320], r12d
	movsxd rcx, dword ptr [rdx + 964]
	lea esi, [rcx + 1]
	mov dword ptr [rdx + 964], esi
	mov qword ptr [rbp - 48], rsi
	mov word ptr [rdx + 2*rcx], ax
	jmp .L1fcede
.L1fd128:
	xor eax, eax
.L1fd12a:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1fd13c:
	push 1
	pop rax
	jmp .L1fd12a
	.size shape_text_with_font, . - shape_text_with_font
.endif

// Records a property value in the cache table.
.ifndef FROM_C_store_cached_property
	.section .text.store_cached_property,"ax",@progbits
	.globl store_cached_property
	.type store_cached_property,@function
store_cached_property:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	shl rdi, 4
	movsxd r14, esi
	mov rbx, rdx
	or r14, rdi
	mov rdi, r14
	call find_flash_cache_slot
	mov qword ptr [rax], r14
	mov qword ptr [rax + 8], rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size store_cached_property, . - store_cached_property
.endif

// Unsure: scans the game's display list children and records visible items' rectangles.
.ifndef FROM_C_track_game_menu_widgets
	.section .text.track_game_menu_widgets,"ax",@progbits
	.globl track_game_menu_widgets
	.type track_game_menu_widgets,@function
track_game_menu_widgets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov eax, dword ptr [rip + single_session_check_state]
	vmovsd qword ptr [rbp - 152], xmm1
	vmovsd qword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 136], rcx
	mov qword ptr [rbp - 128], rdx
	mov dword ptr [rbp - 60], eax
	test eax, eax
	jne .L1feb85
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + flash_ui_int_30f174]
	cmp eax, 4
	jb .L1feb85
	mov qword ptr [rbp - 232], rsi
	mov r12, rdi
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + flash_ui_int_30f174], eax
	push 60
	pop rdi
	call scale_by_frame_rate
	xor r14d, r14d
	mov dword ptr [rip + tracked_rect_max_age], eax
	push -1
	pop rbx
	movabs r13, 627065229336
	lea r15, [rip + game_menu_item_child]
.L1fe857:
	cmp r14d, 23
	ja .L1feb57
	cmp ebx, 4
	jg .L1feb57
	mov rdi, r12
	mov rsi, r13
	mov edx, r14d
	lea rcx, [rip + game_menu_root_child]
	call get_flash_child_at
	test eax, eax
	je .L1feb57
	mov rdi, r12
	lea rsi, [rip + game_menu_root_child]
	call get_child_pointer_from_name
	test rax, rax
	je .L1feb43
	lea eax, [rbx + 1]
	test ebx, ebx
	js .L1feb41
	mov rdi, r12
	lea rsi, [rip + game_menu_root_child]
	mov dword ptr [rbp - 44], eax
	call is_child_visible_enough
	test eax, eax
	je .L1feb3e
	imul edx, ebx, 10
	lea rcx, [rip + tracked_widget_rects]
	mov qword ptr [rbp - 120], r14
	xor r14d, r14d
	lea rax, [rcx + 4*rdx + 1300]
	mov qword ptr [rbp - 56], rdx
	mov rdx, rdx
	shl rdx, 4
	mov qword ptr [rbp - 240], rax
	lea r13, [rdx + rcx + 8]
.L1fe8f4:
	cmp r14, 10
	je .L1feb2b
	mov rdi, r12
	lea rsi, [rip + game_menu_root_child]
	mov edx, r14d
	mov rcx, r15
	call get_flash_child_at
	test eax, eax
	je .L1feb2b
	mov rdi, r12
	mov rsi, r15
	call is_child_visible_enough
	test eax, eax
	je .L1feb17
	mov rdi, r12
	mov rsi, r15
	call get_child_pointer_from_name
	mov rbx, rax
	test rax, rax
	jne .L1fe96e
	lea rbx, [rip + game_menu_leaf_child]
	mov rdi, r12
	mov rsi, r15
	xor edx, edx
	mov rcx, rbx
	call get_flash_child_at
	test eax, eax
	je .L1fe96c
	mov rdi, r12
	mov rsi, rbx
	call get_child_pointer_from_name
	mov rbx, rax
	jmp .L1fe96e
.L1fe96c:
	xor ebx, ebx
.L1fe96e:
	lea rdi, [rip + game_menu_leaf_child]
	call release_flash_value
	test rbx, rbx
	je .L1feb17
	vmovsd xmm2, qword ptr [rbx + 288]
	mov rax, qword ptr [rbp - 56]
	lea rax, [rax + r14 - 23]
	test rax, rax
	jne .L1fe9a6
	vbroadcastss xmm0, dword ptr [rip + int_2400c4]
	vaddps xmm2, xmm2, xmm0
.L1fe9a6:
	vmovsd xmm3, qword ptr [rbx + 280]
	jne .L1fe9bd
	vbroadcastss xmm0, dword ptr [rip + int_24057c]
	vaddps xmm3, xmm3, xmm0
.L1fe9bd:
	vmovaps xmm0, xmmword ptr [rip + flash_ui_block_240cd0]
	vmovlhps xmm1, xmm3, xmm2
	vcmpnltps xmm0, xmm0, xmm1
	vtestps xmm0, xmm0
	jne .L1feb17
	vmovss xmm0, dword ptr [rip + flash_ui_int_2401bc]
	vaddps xmm4, xmm2, xmm3
	vucomiss xmm0, xmm4
	jbe .L1feb17
	vmovss xmm0, dword ptr [rip + flash_ui_int_24012c]
	vmovshdup xmm5, xmm4
	vucomiss xmm0, xmm5
	jbe .L1feb17
	vmovsd xmm0, qword ptr [r13]
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmovss xmm1, dword ptr [r13 - 8]
	mov rax, qword ptr [rbp - 56]
	vmovaps xmmword ptr [rbp - 176], xmm5
	vmovaps xmmword ptr [rbp - 224], xmm4
	vmovaps xmmword ptr [rbp - 96], xmm2
	vmovaps xmmword ptr [rbp - 192], xmm3
	lea edi, [rax + r14]
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovshdup xmm0, xmm0
	vaddss xmm0, xmm0, dword ptr [r13 - 4]
	vmovss dword ptr [rbp - 68], xmm1
	vmovss dword ptr [rbp - 64], xmm0
	call is_tracked_rect_fresh
	vmovaps xmm4, xmmword ptr [rbp - 192]
	mov rcx, qword ptr [rbp - 240]
	test eax, eax
	je .L1feadc
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm2, xmmword ptr [rbp - 208]
	vmovaps xmm3, xmmword ptr [rbp - 224]
	vmovaps xmm1, xmmword ptr [rbp - 176]
	vmaxss xmm1, xmm1, dword ptr [rbp - 64]
	vminps xmm0, xmm0, xmm2
	vaddss xmm2, xmm2, dword ptr [rbp - 68]
	vmaxss xmm2, xmm3, xmm2
	vaddss xmm3, xmm4, dword ptr [rip + int_23fd10]
	vsubss xmm2, xmm2, xmm0
	vucomiss xmm3, xmm2
	vmovshdup xmm3, xmm0
	jb .L1feaca
	vmovshdup xmm4, xmm4
	vaddss xmm4, xmm4, dword ptr [rip + int_23fd10]
	vsubss xmm5, xmm1, xmm3
	vucomiss xmm4, xmm5
	jae .L1feadc
.L1feaca:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rcx + 4*r14]
	cmp eax, dword ptr [rip + tracked_rect_max_age]
	jbe .L1feaf3
.L1feadc:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovups xmmword ptr [r13 - 8], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rcx + 4*r14], eax
	jmp .L1feb09
.L1feaf3:
	vsubss xmm1, xmm1, xmm3
	vmovss dword ptr [r13 - 8], xmm2
	vmovss dword ptr [r13 - 4], xmm1
	vmovlps qword ptr [r13], xmm0
.L1feb09:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rcx + 4*r14 - 260], eax
.L1feb17:
	mov rdi, r15
	inc r14
	call release_flash_value
	add r13, 16
	jmp .L1fe8f4
.L1feb2b:
	mov eax, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 120]
	movabs r13, 627065229336
	jmp .L1feb41
.L1feb3e:
	mov eax, dword ptr [rbp - 44]
.L1feb41:
	mov ebx, eax
.L1feb43:
	lea rdi, [rip + game_menu_root_child]
	inc r14d
	call release_flash_value
	jmp .L1fe857
.L1feb57:
	lea rdi, [rip + game_menu_root_child]
	call release_flash_value
	vmovsd xmm1, qword ptr [rbp - 152]
	vmovsd xmm0, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 232]
	mov rdx, qword ptr [rbp - 128]
.L1feb85:
	vcvtsd2ss xmm3, xmm0, xmm0
	vcvtsd2ss xmm1, xmm1, xmm1
	vcvtsd2ss xmm4, xmm15, qword ptr [rcx]
	vcvtsd2ss xmm5, xmm15, qword ptr [rdx]
	vmovss xmm0, dword ptr [rip + int_240138]
	xor eax, eax
	cmp esi, 4
	setne al
	neg eax
	vmovss dword ptr [rbp - 96], xmm1
	or eax, 30
	vmovss dword ptr [rbp - 112], xmm3
	cmp esi, 5
	vmulss xmm1, xmm1, xmm0
	vmulss xmm0, xmm3, xmm0
	vaddss xmm1, xmm1, xmm4
	vaddss xmm0, xmm0, xmm5
	vmovss dword ptr [rbp - 224], xmm1
	vmovss dword ptr [rbp - 208], xmm0
	push 23
	pop r12
	cmovne r12d, eax
	mov r14, rsi
	lea r15d, [rsi + 50]
	xor ebx, ebx
	lea r13, [rip + tracked_widget_rects]
	vmovss dword ptr [rbp - 176], xmm4
.L1febf7:
	cmp ebx, r15d
	jge .L1fed1e
	cmp ebx, r12d
	jne .L1fec0d
	mov eax, r12d
	jmp .L1fecab
.L1fec0d:
	mov edi, ebx
	vmovss dword ptr [rbp - 192], xmm4
	vmovss dword ptr [rbp - 56], xmm5
	call is_tracked_rect_fresh
	test eax, eax
	je .L1fec9c
	movsxd rax, ebx
	vmovss xmm5, dword ptr [rbp - 56]
	vmovss xmm4, dword ptr [rbp - 192]
	shl rax, 4
	vaddss xmm1, xmm5, dword ptr [rbp - 112]
	add rax, r13
	vmovss xmm0, dword ptr [rax + 8]
	vucomiss xmm0, xmm1
	jae .L1feca9
	vaddss xmm1, xmm0, dword ptr [rax]
	vucomiss xmm5, xmm1
	jae .L1feca9
	vaddss xmm3, xmm4, dword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rax + 12]
	vucomiss xmm2, xmm3
	jae .L1feca9
	vaddss xmm3, xmm2, dword ptr [rax + 4]
	vucomiss xmm4, xmm3
	jae .L1feca9
	vmovss xmm4, dword ptr [rbp - 224]
	vucomiss xmm4, dword ptr [rip + int_240268]
	jbe .L1fecb4
	vaddss xmm2, xmm2, dword ptr [rip + int_23fc7c]
	vsubss xmm4, xmm2, dword ptr [rbp - 96]
	vucomiss xmm4, dword ptr [rip + flash_ui_int_23fe70]
	jb .L1feccf
	jmp .L1fed00
.L1fec9c:
	vmovss xmm5, dword ptr [rbp - 56]
	vmovss xmm4, dword ptr [rbp - 192]
.L1feca9:
	mov eax, ebx
.L1fecab:
	inc eax
	mov ebx, eax
	jmp .L1febf7
.L1fecb4:
	vaddss xmm4, xmm3, dword ptr [rip + int_240058]
	vmovss xmm3, dword ptr [rip + flash_ui_int_2401c0]
	vaddss xmm2, xmm4, dword ptr [rbp - 96]
	vucomiss xmm3, xmm2
	jae .L1fed00
.L1feccf:
	vmovss xmm2, dword ptr [rbp - 208]
	vucomiss xmm2, dword ptr [rip + int_2407a0]
	jbe .L1fecf0
	vaddss xmm0, xmm0, dword ptr [rip + int_23fc7c]
	vsubss xmm5, xmm0, dword ptr [rbp - 112]
	jmp .L1fecf8
.L1fecf0:
	vaddss xmm5, xmm1, dword ptr [rip + int_240058]
.L1fecf8:
	vmovss xmm4, dword ptr [rbp - 176]
.L1fed00:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm5
	ja .L1fed51
	vaddss xmm0, xmm5, dword ptr [rbp - 112]
	vucomiss xmm0, dword ptr [rip + int_23ff14]
	push -1
	pop rax
	ja .L1fed51
	jmp .L1fecab
.L1fed1e:
	vmovsd xmm2, qword ptr [rbp - 144]
	vmovsd xmm3, qword ptr [rbp - 152]
	vcvtss2sd xmm0, xmm5, xmm5
	mov rax, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 136]
	mov edi, r14d
	vcvtss2sd xmm1, xmm4, xmm4
	vmovsd qword ptr [rax], xmm0
	vmovsd qword ptr [rcx], xmm1
	call store_tracked_rect
.L1fed51:
	cmp ebx, r15d
	setge al
	cmp dword ptr [rbp - 60], 0
	sete cl
	and cl, al
	movzx eax, cl
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size track_game_menu_widgets, . - track_game_menu_widgets
.endif

// Gets a child of a display object by index.
.ifndef FROM_C_get_flash_child_at
	.section .text.get_flash_child_at,"ax",@progbits
	.globl get_flash_child_at
	.type get_flash_child_at,@function
get_flash_child_at:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14d, edx
	lea rdx, [rip + aNumchildren]
	mov rbx, rcx
	mov r12, rsi
	mov r15, rdi
	call get_flash_number_member
	vcvtsi2sd xmm1, xmm15, r14d
	xor r14d, r14d
	vucomisd xmm1, xmm0
	jae .L1fedfc
	mov rdi, rbx
	vmovsd qword ptr [rbp - 48], xmm1
	call clear_flash_value
	vmovsd xmm0, qword ptr [rbp - 48]
	mov r12, qword ptr [r12 + 32]
	lea r13, [rbp - 96]
	mov rdi, r13
	call set_flash_number
	lea rcx, [rip + aGetchildat]
	push 1
	pop r9
	mov eax, GAME_CODE_21516D0
	mov rdi, r15
	mov rsi, r12
	mov rdx, rbx
	mov r8, r13
	call rax
	test al, al
	je .L1fedfc
	mov rdi, rbx
	call is_flash_object_valid
	mov r14d, eax
.L1fedfc:
	mov eax, r14d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_flash_child_at, . - get_flash_child_at
.endif

// Reads a child's name and turns a numeric name into a pointer.
.ifndef FROM_C_get_child_pointer_from_name
	.section .text.get_child_pointer_from_name,"ax",@progbits
	.globl get_child_pointer_from_name
	.type get_child_pointer_from_name,@function
get_child_pointer_from_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	lea rdx, [rip + data_257559]
	lea rcx, [rbp - 64]
	call get_flash_member
	test eax, eax
	je .L1feeba
	mov eax, dword ptr [rbp - 40]
	mov ecx, eax
	and ecx, -65
	cmp ecx, 6
	jne .L1feeba
	mov r14, qword ptr [rbp - 32]
	cmp eax, 63
	jbe .L1fee56
	mov rdi, r14
	call is_valid_game_pointer
	test eax, eax
	je .L1feeba
	mov r14, qword ptr [r14]
.L1fee56:
	mov rax, r14
	mov rcx, r14
	shr rax, 36
	sete al
	shr rcx, 37
	setne cl
	or cl, al
	jne .L1feeba
	xor ebx, ebx
	xor ecx, ecx
	xor eax, eax
.L1fee74:
	cmp rcx, 10
	je .L1feea8
	movsx edx, byte ptr [r14 + rcx]
	lea esi, [rdx - 48]
	cmp esi, 10
	jb .L1fee97
	or edx, 32
	lea esi, [rdx - 97]
	cmp esi, 5
	ja .L1feebc
	add edx, -87
	mov esi, edx
.L1fee97:
	mov rdx, rax
	mov eax, esi
	inc rcx
	shl rdx, 4
	or rax, rdx
	jmp .L1fee74
.L1feea8:
	test rax, rax
	je .L1feeba
	xor ebx, ebx
	cmp byte ptr [r14 + 10], 0
	cmove rbx, rax
	jmp .L1feebc
.L1feeba:
	xor ebx, ebx
.L1feebc:
	lea rdi, [rbp - 64]
	call release_flash_value
	mov rdi, rbx
	call is_valid_game_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_child_pointer_from_name, . - get_child_pointer_from_name
.endif

// Says whether an object is visible and its alpha above 0.02.
.ifndef FROM_C_is_child_visible_enough
	.section .text.is_child_visible_enough,"ax",@progbits
	.globl is_child_visible_enough
	.type is_child_visible_enough,@function
is_child_visible_enough:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call get_flash_visible
	test eax, eax
	je .L1fef18
	lea rdx, [rip + aAlpha]
	mov rdi, r14
	mov rsi, rbx
	call get_flash_number_member
	xor eax, eax
	vucomisd xmm0, qword ptr [rip + long_2426e0]
	seta al
	jmp .L1fef1a
.L1fef18:
	xor eax, eax
.L1fef1a:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_child_visible_enough, . - is_child_visible_enough
.endif

// Returns an object's visible property, true if unreadable.
.ifndef FROM_C_get_flash_visible
	.section .text.get_flash_visible,"ax",@progbits
	.globl get_flash_visible
	.type get_flash_visible,@function
get_flash_visible:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rbx, 627065229480
	lea rdx, [rip + data_25812e]
	mov rcx, rbx
	call get_flash_member
	mov ecx, eax
	push 1
	pop rax
	test ecx, ecx
	je .L1fef77
	cmp dword ptr [rbx + 24], 2
	jne .L1fef77
	mov eax, dword ptr [rbx + 32]
	and eax, 1
.L1fef77:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_flash_visible, . - get_flash_visible
.endif

// Says whether a recorded rectangle was updated in the last frames.
.ifndef FROM_C_is_tracked_rect_fresh
	.section .text.is_tracked_rect_fresh,"ax",@progbits
	.globl is_tracked_rect_fresh
	.type is_tracked_rect_fresh,@function
is_tracked_rect_fresh:
	movsxd rcx, edi
	lea rsi, [rip + tracked_widget_rects]
	vxorps xmm1, xmm1, xmm1
	mov rax, rcx
	shl rax, 4
	vmovss xmm0, dword ptr [rax + rsi]
	xor eax, eax
	vucomiss xmm0, xmm1
	jbe .L1fefc4
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, dword ptr [rsi + 4*rcx + 1040]
	cmp ecx, 50
	jge .L1fefba
	mov ecx, dword ptr [rip + tracked_rect_max_age]
	jmp .L1fefbd
.L1fefba:
	push 2
	pop rcx
.L1fefbd:
	xor eax, eax
	cmp edx, ecx
	setbe al
.L1fefc4:
	ret
	.size is_tracked_rect_fresh, . - is_tracked_rect_fresh
.endif

// Stores a rectangle and the current frame for a tracked item.
.ifndef FROM_C_store_tracked_rect
	.section .text.store_tracked_rect,"ax",@progbits
	.globl store_tracked_rect
	.type store_tracked_rect,@function
store_tracked_rect:
	vunpcklpd xmm0, xmm0, xmm1
	vunpcklpd xmm1, xmm2, xmm3
	mov eax, edi
	lea rdx, [rip + tracked_widget_rects]
	vinsertf128 ymm0, ymm1, xmm0, 1
	lea rcx, [rax + 50]
	shl rcx, 4
	vcvtpd2ps xmm0, ymm0
	vmovupd xmmword ptr [rcx + rdx], xmm0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdx + 4*rax + 1240], ecx
	vzeroupper
	ret
	.size store_tracked_rect, . - store_tracked_rect
.endif

// Sets a numeric property of a Flash object.
.ifndef FROM_C_set_flash_number_property
	.section .text.set_flash_number_property,"ax",@progbits
	.globl set_flash_number_property
	.type set_flash_number_property,@function
set_flash_number_property:
	vmovq r8, xmm0
	push 5
	pop rcx
	jmp set_flash_property
	.size set_flash_number_property, . - set_flash_number_property
.endif

// Calls a drawing method with up to three numbers.
.ifndef FROM_C_call_shape_method
	.section .text.call_shape_method,"ax",@progbits
	.globl call_shape_method
	.type call_shape_method,@function
call_shape_method:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	lea r13, [rbp - 208]
	mov r12, rdi
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 48], xmm1
	mov ebx, ecx
	mov r14, rdx
	mov r15, rsi
	mov rdi, r13
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 48]
	lea rdi, [rbp - 160]
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 56]
	lea rdi, [rbp - 112]
	call set_flash_number
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	mov rcx, r13
	mov r8d, ebx
	call invoke_flash_method
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size call_shape_method, . - call_shape_method
.endif

// Creates a Flash object and adds it to a parent.
.ifndef FROM_C_create_child_object
	.section .text.create_child_object,"ax",@progbits
	.globl create_child_object
	.type create_child_object,@function
create_child_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rsi
	mov rbx, rdx
	mov rsi, rdx
	mov rdx, rcx
	mov r15, rdi
	call create_flash_object
	test eax, eax
	je .L1ffefb
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r15
	mov rsi, r14
	mov rcx, rbx
	call invoke_flash_method
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	setne al
	jmp .L1ffefd
.L1ffefb:
	xor eax, eax
.L1ffefd:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size create_child_object, . - create_child_object
.endif

// Creates a child shape and fetches its graphics.
.ifndef FROM_C_create_child_shape
	.section .text.create_child_shape,"ax",@progbits
	.globl create_child_shape
	.type create_child_shape,@function
create_child_shape:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rcx, [rip + aFlashDisplaySh]
	mov rbx, rdx
	mov r14, rdi
	call create_child_object
	test eax, eax
	je .L1fff46
	lea rcx, [rbx + 48]
	lea rdx, [rip + data_24ec6d]
	mov rdi, r14
	mov rsi, rbx
	call get_flash_member
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	setne al
	jmp .L1fff48
.L1fff46:
	xor eax, eax
.L1fff48:
	pop rbx
	pop r14
	pop rbp
	ret
	.size create_child_shape, . - create_child_shape
.endif

// Adds a scaled Loader child and loads an image into it.
.ifndef FROM_C_create_child_picture
	.section .text.create_child_picture,"ax",@progbits
	.globl create_child_picture
	.type create_child_picture,@function
create_child_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r15d, ecx
	lea rcx, [rip + aFlashDisplayLo]
	vmovsd qword ptr [rbp - 48], xmm3
	vmovsd qword ptr [rbp - 40], xmm2
	vmovsd qword ptr [rbp - 64], xmm1
	vmovsd qword ptr [rbp - 56], xmm0
	mov rbx, rdx
	mov r14, rdi
	call create_child_object
	test eax, eax
	je .L20003f
	mov eax, r15d
	lea rcx, [rip + data_2c0c50]
	vmovsd xmm1, qword ptr [rbp - 40]
	mov rdi, r14
	mov rsi, rbx
	movzx edx, word ptr [rcx + 4*rax]
	movzx eax, word ptr [rcx + 4*rax + 2]
	vcvtsi2sd xmm0, xmm15, edx
	vdivsd xmm2, xmm1, xmm0
	vmovsd xmm1, qword ptr [rbp - 48]
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm3, xmm1, xmm0
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 64]
	call set_position_and_scale
	lea r12, [rip + flash_ui_data_30fee0]
	lea rsi, [rip + aImg0]
	mov rdi, r12
	call append_string
	mov ecx, dword ptr [rip + overlay_picture_set]
	mov rdi, rax
	lea esi, [r15 + 8*rcx + 1936800000]
	call append_number
	lea r15, [rip + picture_flash_values]
	lea rdx, [rip + aUrl]
	push 6
	pop rcx
	mov rdi, r14
	mov rsi, r15
	mov r8, r12
	call set_flash_property
	lea rdx, [rip + data_25a855]
	push 1
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp invoke_flash_method
.L20003f:
	xor eax, eax
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size create_child_picture, . - create_child_picture
.endif

// Sets x, y and both scales of an object.
.ifndef FROM_C_set_position_and_scale
	.section .text.set_position_and_scale,"ax",@progbits
	.globl set_position_and_scale
	.type set_position_and_scale,@function
set_position_and_scale:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	lea rdx, [rip + data_248a8d]
	vmovsd qword ptr [rbp - 40], xmm3
	vmovsd qword ptr [rbp - 32], xmm2
	vmovsd qword ptr [rbp - 24], xmm1
	mov rbx, rsi
	mov r14, rdi
	call set_flash_number_property
	vmovsd xmm0, qword ptr [rbp - 24]
	lea rdx, [rip + data_2476bd]
	mov rdi, r14
	mov rsi, rbx
	call set_flash_number_property
	vmovsd xmm0, qword ptr [rbp - 32]
	lea rdx, [rip + aScalex]
	mov rdi, r14
	mov rsi, rbx
	call set_flash_number_property
	vmovsd xmm0, qword ptr [rbp - 40]
	lea rdx, [rip + aScaley]
	mov rdi, r14
	mov rsi, rbx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	jmp set_flash_number_property
	.size set_position_and_scale, . - set_position_and_scale
.endif

// Sets a text field's HTML only when changed and keeps its position and height current.
.ifndef FROM_C_update_cached_text_field
	.section .text.update_cached_text_field,"ax",@progbits
	.globl update_cached_text_field
	.type update_cached_text_field,@function
update_cached_text_field:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	vmovsd xmm4, qword ptr [rip + flash_ui_long_243df0]
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	movabs rax, 1099511628211
	mov rdx, rcx
	vfmadd213sd xmm4, xmm3, xmm1
	vmovq r13, xmm4
	xor r13, qword ptr [rsi + 32]
.L201ecd:
	movzx esi, byte ptr [rdx]
	test rsi, rsi
	je .L201ee1
	xor r13, rsi
	inc rdx
	imul r13, rax
	jmp .L201ecd
.L201ee1:
	cmp qword ptr [rbx], r13
	setne al
	test r13, r13
	sete r12b
	or r12b, al
	je .L201f34
	mov rdi, r15
	mov rsi, r14
	mov rdx, rcx
	vmovsd qword ptr [rbp - 48], xmm2
	vmovsd qword ptr [rbp - 56], xmm0
	call set_text_field
	vcvtsd2ss xmm1, xmm0, xmm0
	xor eax, eax
	vucomisd xmm0, qword ptr [rip + flash_ui_long_242f68]
	vcvtsd2ss xmm0, xmm15, qword ptr [rbp - 56]
	vmovss dword ptr [rbx + 16], xmm1
	vcvtsd2ss xmm1, xmm15, qword ptr [rbp - 48]
	cmova rax, r13
	mov qword ptr [rbx], rax
	jmp .L201fcf
.L201f34:
	vmovss xmm1, dword ptr [rbx + 8]
	vcvtsd2ss xmm4, xmm0, xmm0
	vmovss dword ptr [rbp - 56], xmm4
	vucomiss xmm1, xmm4
	jne .L201f4a
	jnp .L201f78
.L201f4a:
	vmovq r8, xmm0
	lea rdx, [rip + data_248a8d]
	push 5
	pop rcx
	mov rdi, r15
	mov rsi, r14
	vmovsd qword ptr [rbp - 48], xmm2
	vmovsd qword ptr [rbp - 64], xmm3
	call set_flash_property
	vmovsd xmm3, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbp - 48]
.L201f78:
	vmovss xmm0, dword ptr [rbx + 12]
	vcvtsd2ss xmm1, xmm2, xmm2
	vucomiss xmm0, xmm1
	jne .L201f89
	jnp .L201fca
.L201f89:
	vcvtss2sd xmm0, xmm15, dword ptr [rbx + 16]
	lea rdx, [rip + data_2476bd]
	vsubsd xmm0, xmm3, xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vaddsd xmm0, xmm2, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + long_243380]
	vmovq r8, xmm0
	push 5
	pop rcx
	mov rdi, r15
	mov rsi, r14
	vmovss dword ptr [rbp - 48], xmm1
	call set_flash_property
	vmovss xmm1, dword ptr [rbp - 48]
.L201fca:
	vmovss xmm0, dword ptr [rbp - 56]
.L201fcf:
	vmovss dword ptr [rbx + 8], xmm0
	vmovss dword ptr [rbx + 12], xmm1
	movzx eax, r12b
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_cached_text_field, . - update_cached_text_field
.endif

// Fills a list of circles with one colour and alpha.
.ifndef FROM_C_draw_dot_batch
	.section .text.draw_dot_batch,"ax",@progbits
	.globl draw_dot_batch
	.type draw_dot_batch,@function
draw_dot_batch:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, rdx
	mov r13d, r8d
	mov eax, r9d
	vmovsd qword ptr [rbp - 56], xmm0
	mov qword ptr [rbp - 48], rcx
	lea rdx, [rip + aBeginfill]
	vcvtsi2sd xmm0, xmm15, rax
	push 2
	pop rcx
	vxorps xmm2, xmm2, xmm2
	mov r15, rdi
	mov r14, rsi
	call call_shape_method
	mov r13d, r13d
	xor ebx, ebx
.L202032:
	cmp r13, rbx
	je .L202065
	mov rax, qword ptr [rbp - 48]
	vmovsd xmm0, qword ptr [r12 + 8*rbx]
	mov rdi, r15
	mov rsi, r14
	lea rdx, [rip + aDrawcircle]
	vmovsd xmm1, qword ptr [rax + 8*rbx]
	push 3
	pop rcx
	vmovsd xmm2, qword ptr [rbp - 56]
	call call_shape_method
	inc rbx
	jmp .L202032
.L202065:
	lea rdx, [rip + aEndfill]
	vxorpd xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	mov rdi, r15
	mov rsi, r14
	xor ecx, ecx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp call_shape_method
	.size draw_dot_batch, . - draw_dot_batch
.endif

// Sets an object's visible property.
.ifndef FROM_C_set_flash_visible
	.section .text.set_flash_visible,"ax",@progbits
	.globl set_flash_visible
	.type set_flash_visible,@function
set_flash_visible:
	mov r8d, edx
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	jmp set_flash_property
	.size set_flash_visible, . - set_flash_visible
.endif

// Creates a shape with graphics and adds it to a parent.
.ifndef FROM_C_create_shape_layer
	.section .text.create_shape_layer,"ax",@progbits
	.globl create_shape_layer
	.type create_shape_layer,@function
create_shape_layer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	lea rdx, [rip + aFlashDisplaySh]
	mov r13, rcx
	mov r15, rdi
	mov rsi, rbx
	call create_flash_object
	xor r12d, r12d
	test eax, eax
	je .L204dbc
	lea rdx, [rip + data_24ec6d]
	mov rdi, r15
	mov rsi, rbx
	mov rcx, r13
	call get_flash_member
	test eax, eax
	je .L204dbc
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r15
	mov rsi, r14
	mov rcx, rbx
	call invoke_flash_method
	xor r12d, r12d
	test eax, eax
	setne r12b
.L204dbc:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_shape_layer, . - create_shape_layer
.endif

// Sets a numeric property of an object.
.ifndef FROM_C_set_flash_number_prop
	.section .text.set_flash_number_prop,"ax",@progbits
	.globl set_flash_number_prop
	.type set_flash_number_prop,@function
set_flash_number_prop:
	vmovq r8, xmm0
	push 5
	pop rcx
	jmp set_flash_property
	.size set_flash_number_prop, . - set_flash_number_prop
.endif

// Creates a child sprite with graphics.
.ifndef FROM_C_create_sprite_layer
	.section .text.create_sprite_layer,"ax",@progbits
	.globl create_sprite_layer
	.type create_sprite_layer,@function
create_sprite_layer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r15, rsi
	lea rdx, [rip + aFlashDisplaySp]
	mov r14, rdi
	mov rsi, rbx
	call create_flash_object
	test eax, eax
	je .L205d7c
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r14
	mov rsi, r15
	mov rcx, rbx
	call invoke_flash_method
	lea rcx, [rbx + 48]
	lea rdx, [rip + data_24ec6d]
	mov rdi, r14
	mov rsi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp get_flash_member
.L205d7c:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size create_sprite_layer, . - create_sprite_layer
.endif

// Builds HTML with a large coloured title and a small grey suffix.
.ifndef FROM_C_format_title_with_subtitle
	.section .text.format_title_with_subtitle,"ax",@progbits
	.globl format_title_with_subtitle
	.type format_title_with_subtitle,@function
format_title_with_subtitle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rsi
	lea rsi, [rip + flash_ui_data_24abd6]
	mov rbx, r8
	mov r14, rcx
	mov r12d, edx
	call append_string
	mov r13, rax
	call get_theme_settings_block
	mov esi, dword ptr [rax + 16]
	mov rdi, r13
	call append_number
	lea rsi, [rip + aSize46Color]
	mov rdi, rax
	call append_string
	mov edi, r12d
	mov r13, rax
	call format_hex_color_1b9a5a
	mov rdi, r13
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_25e3e8]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov rsi, r15
	call append_string
	lea rsi, [rip + aFontFontFaceFo]
	mov rdi, rax
	call append_string
	mov r15, rax
	call get_theme_settings_block
	mov esi, dword ptr [rax + 16]
	mov rdi, r15
	call append_number
	lea rsi, [rip + aSize26ColorD2d]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov rsi, r14
	call append_string
	mov rdi, rax
	mov rsi, rbx
	call append_string
	lea rsi, [rip + data_25e1b2]
	mov rdi, rax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_string
	.size format_title_with_subtitle, . - format_title_with_subtitle
.endif

// Returns a field's textWidth or zero.
.ifndef FROM_C_read_text_width
	.section .text.read_text_width,"ax",@progbits
	.globl read_text_width
	.type read_text_width,@function
read_text_width:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rbx, 627065229480
	lea rdx, [rip + aTextwidth]
	mov rcx, rbx
	call get_flash_member
	vxorps xmm0, xmm0, xmm0
	test eax, eax
	je .L20b7fc
	cmp dword ptr [rbx + 24], 5
	jne .L20b7fc
	vmovsd xmm0, qword ptr [rbx + 32]
.L20b7fc:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size read_text_width, . - read_text_width
.endif

// Creates several child sprites in a row, stopping on failure.
.ifndef FROM_C_create_sprite_layers
	.section .text.create_sprite_layers,"ax",@progbits
	.globl create_sprite_layers
	.type create_sprite_layers,@function
create_sprite_layers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	mov r13d, edx
	push -2
	pop r15
	xor edx, edx
.L20c939:
	add r15, 2
	cmp r15, r13
	jae .L20c960
	lea r12, [rdx + 96]
	add rdx, qword ptr [rbx]
	mov rdi, r14
	lea rsi, [rbx + 16]
	call create_sprite_layer
	mov rdx, r12
	test eax, eax
	jne .L20c939
	xor eax, eax
	jmp .L20c963
.L20c960:
	push 1
	pop rax
.L20c963:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_sprite_layers, . - create_sprite_layers
.endif

// Sets four numeric placement properties of a child object.
.ifndef FROM_C_set_object_placement
	.section .text.set_object_placement,"ax",@progbits
	.globl set_object_placement
	.type set_object_placement,@function
set_object_placement:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rsi
	mov r14, rdi
	xor r12d, r12d
	lea r13, [rip + flash_ui_data_2c5590]
	vmovsd qword ptr [rbp - 80], xmm2
	vmovsd qword ptr [rbp - 72], xmm3
	vmovsd qword ptr [rbp - 64], xmm0
	vmovsd qword ptr [rbp - 56], xmm1
	add rbx, 64
	push 5
	pop r15
.L20d01b:
	cmp r12, 16
	je .L20d041
	movsxd rdx, dword ptr [r12 + r13]
	mov r8, qword ptr [rbp + 2*r12 - 80]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	add rdx, r13
	call set_flash_property
	add r12, 4
	jmp .L20d01b
.L20d041:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_object_placement, . - set_object_placement
.endif

// Checks the property cache for the same value.
.ifndef FROM_C_is_property_already_set
	.section .text.is_property_already_set,"ax",@progbits
	.globl is_property_already_set
	.type is_property_already_set,@function
is_property_already_set:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	shl rdi, 4
	movsxd r14, esi
	mov rbx, rdx
	or r14, rdi
	mov rdi, r14
	call find_flash_cache_slot
	mov rcx, rax
	xor eax, eax
	cmp qword ptr [rcx], r14
	jne .L20e222
	xor eax, eax
	cmp qword ptr [rcx + 8], rbx
	sete al
.L20e222:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_property_already_set, . - is_property_already_set
.endif

// Hides a run of objects in an array.
.ifndef FROM_C_hide_object_range
	.section .text.hide_object_range,"ax",@progbits
	.globl hide_object_range
	.type hide_object_range,@function
hide_object_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd r13, edx
	mov rbx, rdi
	movsxd r15, ecx
	imul r14, r13, 48
	add r14, rsi
	push 2
	pop r12
.L2186ef:
	cmp r13, r15
	jge .L21871c
	cmp dword ptr [r14 + 24], 0
	je .L218713
	mov rdi, rbx
	mov rsi, r14
	lea rdx, [rip + data_25812e]
	mov ecx, r12d
	xor r8d, r8d
	call set_flash_property
.L218713:
	inc r13
	add r14, 48
	jmp .L2186ef
.L21871c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hide_object_range, . - hide_object_range
.endif

// Jumps to the routine that sets a text field.
.ifndef FROM_C_set_text_field_thunk
	.section .text.set_text_field_thunk,"ax",@progbits
	.globl set_text_field_thunk
	.type set_text_field_thunk,@function
set_text_field_thunk:
	jmp set_text_field
	.size set_text_field_thunk, . - set_text_field_thunk
.endif

// Returns a game object's string pointer and length if valid.
.ifndef FROM_C_read_game_text_line
	.section .text.read_game_text_line,"ax",@progbits
	.globl read_game_text_line
	.type read_game_text_line,@function
read_game_text_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r12, rdi
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .L220e78
	mov rax, qword ptr [r12]
	mov r15, qword ptr [r12 + 216]
	mov r12d, dword ptr [r12 + 224]
	cmp rax, GAME_A7E1258
	setne cl
	cmp rax, GAME_A7E1AD8
	setne al
	and al, cl
	lea ecx, [r12 - 401]
	cmp ecx, 4294966896
	setb cl
	or cl, al
	jne .L220e78
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L220e78
	mov r14d, r12d
	mov qword ptr [rbx], r15
.L220e78:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_game_text_line, . - read_game_text_line
.endif

// Sets a typed property using the captions block's value slot.
.ifndef FROM_C_set_caption_member
	.section .text.set_caption_member,"ax",@progbits
	.globl set_caption_member
	.type set_caption_member,@function
set_caption_member:
	movabs rax, 627065227264
	mov r9, qword ptr [rax]
	mov r9d, 16664
	add r9, qword ptr [rax]
	jmp set_flash_member_typed
	.size set_caption_member, . - set_caption_member
.endif

// Sets a numeric property of a caption object.
.ifndef FROM_C_set_caption_number
	.section .text.set_caption_number,"ax",@progbits
	.globl set_caption_number
	.type set_caption_number,@function
set_caption_number:
	vmovq r8, xmm0
	push 5
	pop rcx
	.byte 0xe9,0xd8,0xff,0xff,0xff
	.size set_caption_number, . - set_caption_number
.endif

// Places a text box, sets its HTML and shows it.
.ifndef FROM_C_set_caption_text_box
	.section .text.set_caption_text_box,"ax",@progbits
	.globl set_caption_text_box
	.type set_caption_text_box,@function
set_caption_text_box:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r15, rdx
	lea rdx, [rip + data_248a8d]
	vmovsd qword ptr [rbp - 40], xmm2
	vmovsd qword ptr [rbp - 32], xmm1
	mov rbx, rsi
	mov r14, rdi
	call set_caption_number
	vmovsd xmm0, qword ptr [rbp - 32]
	lea rdx, [rip + data_2476bd]
	mov rdi, r14
	mov rsi, rbx
	call set_caption_number
	vmovsd xmm0, qword ptr [rbp - 40]
	lea rdx, [rip + data_25497f]
	mov rdi, r14
	mov rsi, rbx
	call set_caption_number
	vmovsd xmm0, qword ptr [rip + long_243c48]
	lea rdx, [rip + data_24b5b3]
	mov rdi, r14
	mov rsi, rbx
	call set_caption_number
	lea rdx, [rip + aHtmltext]
	push 6
	pop rcx
	mov rdi, r14
	mov rsi, rbx
	mov r8, r15
	call set_caption_member
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	push 1
	pop r8
	mov rdi, r14
	mov rsi, rbx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_caption_member
	.size set_caption_text_box, . - set_caption_text_box
.endif

// Reads a game text object's layout numbers, converting from twips.
.ifndef FROM_C_read_text_line_metrics
	.section .text.read_text_line_metrics,"ax",@progbits
	.globl read_text_line_metrics
	.type read_text_line_metrics,@function
read_text_line_metrics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call is_valid_pointer
	test eax, eax
	je .L221e55
	mov r15, qword ptr [r14 + 72]
	jmp .L221e58
.L221e55:
	xor r15d, r15d
.L221e58:
	mov rdi, r15
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .L221ea8
	mov r12d, r15d
	and r12d, 4095
	cmp r12, 48
	jb .L221ea8
	and r15, -4096
	mov r15, qword ptr [r15 + 32]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L221ea8
	add r12d, -48
	mov cx, 72
	xor edx, edx
	mov eax, r12d
	div cx
	movzx eax, ax
	mov r15, qword ptr [r15 + 8*rax + 40]
	jmp .L221eab
.L221ea8:
	xor r15d, r15d
.L221eab:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L221f0c
	vmovss xmm0, dword ptr [r15 + 16]
	vmovss xmm1, dword ptr [r15 + 20]
	vmovss xmm2, dword ptr [r15 + 28]
	vmovss xmm3, dword ptr [rip + int_2402c8]
	vmovss xmm4, dword ptr [r15 + 32]
	vmovss xmm5, dword ptr [r15 + 36]
	vmovss xmm6, dword ptr [r15 + 44]
	vdivss xmm2, xmm2, xmm3
	vdivss xmm3, xmm6, xmm3
	vmovss dword ptr [rbx], xmm0
	vmovss dword ptr [rbx + 4], xmm1
	vmovss dword ptr [rbx + 8], xmm2
	vmovss dword ptr [rbx + 12], xmm4
	vmovss dword ptr [rbx + 16], xmm5
	vmovss dword ptr [rbx + 20], xmm3
	push 1
	pop r14
.L221f0c:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_text_line_metrics, . - read_text_line_metrics
.endif

// Creates a Flash object and optionally adds it to a parent.
.ifndef FROM_C_create_and_add_child
	.section .text.create_and_add_child,"ax",@progbits
	.globl create_and_add_child
	.type create_and_add_child,@function
create_and_add_child:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdi
	mov rdi, rsi
	mov r14, rcx
	mov r13, rdx
	mov rbx, rsi
	call clear_flash_value
	mov eax, GAME_CODE_214F9B0
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r13
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor r12d, r12d
	call rax
	test al, al
	je .L221f86
	test r14, r14
	je .L221f82
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r15
	mov rsi, r14
	mov rcx, rbx
	call invoke_flash_method
	xor r12d, r12d
	test eax, eax
	setne r12b
	jmp .L221f86
.L221f82:
	push 1
	pop r12
.L221f86:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_and_add_child, . - create_and_add_child
.endif

// Creates a shape child and fetches its graphics.
.ifndef FROM_C_create_child_with_graphics
	.section .text.create_child_with_graphics,"ax",@progbits
	.globl create_child_with_graphics
	.type create_child_with_graphics,@function
create_child_with_graphics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	lea rdx, [rip + aFlashDisplaySh]
	mov r14, rsi
	mov r15, rdi
	call create_and_add_child
	test eax, eax
	je .L221fe2
	mov rdi, rbx
	call clear_flash_value
	lea rdx, [rip + data_24ec6d]
	mov rdi, r15
	mov rsi, r14
	mov rcx, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp get_flash_member
.L221fe2:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size create_child_with_graphics, . - create_child_with_graphics
.endif

// Fills a circle on a shape.
.ifndef FROM_C_draw_overlay_circle
	.section .text.draw_overlay_circle,"ax",@progbits
	.globl draw_overlay_circle
	.type draw_overlay_circle,@function
draw_overlay_circle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 176
	vmovsd qword ptr [rbp - 40], xmm0
	vcvtsi2sd xmm0, xmm15, edx
	lea r15, [rbp - 208]
	mov r14, rdi
	vmovsd qword ptr [rbp - 64], xmm3
	vmovsd qword ptr [rbp - 56], xmm2
	vmovsd qword ptr [rbp - 48], xmm1
	mov rbx, rsi
	mov rdi, r15
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 40]
	lea r12, [rbp - 160]
	mov rdi, r12
	call set_flash_number
	lea rdx, [rip + aBeginfill]
	push 2
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	call invoke_flash_method
	vmovsd xmm0, qword ptr [rbp - 48]
	mov rdi, r15
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 56]
	mov rdi, r12
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 64]
	lea rdi, [rbp - 112]
	call set_flash_number
	lea rdx, [rip + aDrawcircle]
	push 3
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	call invoke_flash_method
	lea rdx, [rip + aEndfill]
	mov rdi, r14
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	add rsp, 176
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_overlay_circle, . - draw_overlay_circle
.endif

// Calls a Flash method and returns its result as a whole number.
.ifndef FROM_C_call_flash_int_method
	.section .text.call_flash_int_method,"ax",@progbits
	.globl call_flash_int_method
	.type call_flash_int_method,@function
call_flash_int_method:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 48], rdi
	movabs rax, 627065227264
	mov r13d, r8d
	mov rbx, rsi
	cmp qword ptr [rax], 0
	je .L2222e3
	mov r12d, 16640
	add r12, qword ptr [rax]
	jmp .L2222e6
.L2222e3:
	xor r12d, r12d
.L2222e6:
	lea r15, [r12 + 24]
	mov rdi, r15
	call clear_flash_value
	mov rdi, rbx
	call is_flash_object_valid
	push -1
	pop r14
	test eax, eax
	je .L222347
	mov rsi, qword ptr [rbx + 32]
	mov rdi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 64]
	mov r9d, r13d
	mov eax, GAME_CODE_21516D0
	mov rdx, r15
	call rax
	test al, al
	je .L222347
	mov r14, qword ptr [r12 + 56]
	mov eax, dword ptr [r12 + 48]
	vmovq xmm0, r14
	cmp eax, 5
	vcvttsd2si ecx, xmm0
	push -1
	pop rdx
	cmove edx, ecx
	cmp eax, 3
	cmovne r14d, edx
.L222347:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size call_flash_int_method, . - call_flash_int_method
.endif
