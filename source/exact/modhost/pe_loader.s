// The exact code of modhost/pe_loader.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Unsure: thunk that jumps to a large routine.
.ifndef FROM_C_thunk_to_load_step
	.section .text.thunk_to_load_step,"ax",@progbits
	.globl thunk_to_load_step
	.type thunk_to_load_step,@function
thunk_to_load_step:
	jmp load_vise_packages
	.size thunk_to_load_step, . - thunk_to_load_step
.endif

// Writes a made-up Windows program header for the game so that mods can read it.
.ifndef FROM_C_build_fake_game_header
	.section .text.build_fake_game_header,"ax",@progbits
	.globl build_fake_game_header
	.type build_fake_game_header,@function
build_fake_game_header:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	test rcx, rcx
	lea rax, [rip + pe_loader_data_48c000]
	cmove rcx, rax
	mov word ptr [rcx], 23117
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	test rcx, rcx
	cmove rcx, rax
	mov dword ptr [rcx + 60], 128
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	test rcx, rcx
	cmove rcx, rax
	mov dword ptr [rcx + 128], 17744
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	test rcx, rcx
	cmove rcx, rax
	mov word ptr [rcx + 132], 34404
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	test rcx, rcx
	cmove rcx, rax
	mov dword ptr [rcx + 136], 1794606036
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	test rcx, rcx
	cmove rcx, rax
	mov word ptr [rcx + 148], 240
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	test rcx, rcx
	cmove rcx, rax
	mov word ptr [rcx + 152], 523
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	mov edx, 176
	lea rsi, [rcx + rdx]
	add rdx, rax
	test rcx, rcx
	cmove rcx, rax
	cmovne rdx, rsi
	mov qword ptr [rdx], rcx
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	mov edx, 208
	lea rsi, [rcx + rdx]
	add rdx, rax
	test rcx, rcx
	mov ecx, 536870912
	mov edi, 184995840
	cmove edi, ecx
	cmovne rdx, rsi
	mov dword ptr [rdx], edi
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	test rcx, rcx
	cmove rcx, rax
	mov dword ptr [rcx + 212], 4096
	mov rcx, qword ptr [rip + pe_loader_long_299960]
	test rcx, rcx
	cmove rcx, rax
	mov dword ptr [rcx + 260], 16
	mov byte ptr [rip + pe_loader_byte_299958], 1
	pop rbp
	ret
	.size build_fake_game_header, . - build_fake_game_header
.endif

// Returns the size of the game image as shown to mods.
.ifndef FROM_C_get_game_image_size
	.section .text.get_game_image_size,"ax",@progbits
	.globl get_game_image_size
	.type get_game_image_size,@function
get_game_image_size:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + pe_loader_long_299960], 0
	mov ecx, 536870912
	mov eax, 184995840
	cmove rax, rcx
	pop rbp
	ret
	.size get_game_image_size, . - get_game_image_size
.endif

// Returns the base address of the game image as shown to mods.
.ifndef FROM_C_get_game_image_base
	.section .text.get_game_image_base,"ax",@progbits
	.globl get_game_image_base
	.type get_game_image_base,@function
get_game_image_base:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + pe_loader_long_299960]
	test rax, rax
	lea rcx, [rip + pe_loader_data_48c000]
	cmovne rcx, rax
	cmp byte ptr [rip + pe_loader_byte_299958], 0
	movabs rax, 87960930222080
	cmovne rax, rcx
	pop rbp
	ret
	.size get_game_image_base, . - get_game_image_base
.endif

// Stores the pointer of the prepared game image.
.ifndef FROM_C_set_game_image_copy
	.section .text.set_game_image_copy,"ax",@progbits
	.globl set_game_image_copy
	.type set_game_image_copy,@function
set_game_image_copy:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + pe_loader_long_299960], rdi
	pop rbp
	ret
	.size set_game_image_copy, . - set_game_image_copy
.endif

// Records or merges a range of the game image in a list of up to 320.
.ifndef FROM_C_add_patched_game_range
	.section .text.add_patched_game_range,"ax",@progbits
	.globl add_patched_game_range
	.type add_patched_game_range,@function
add_patched_game_range:
	push rbp
	mov rbp, rsp
	mov ecx, dword ptr [rip + pe_loader_int_299968]
	lea rax, [rip + pe_loader_data_299970]
	test ecx, ecx
	jle .L3e747
	xor edx, edx
.L3e6ed:
	movsxd r10, edx
	mov r8d, dword ptr [rax + 8*r10]
	mov r9d, dword ptr [rax + 8*r10 + 4]
	add r9d, r8d
	cmp edi, r9d
	ja .L3e70a
	lea r11d, [rdi + rsi]
	cmp r8d, r11d
	jbe .L3e70e
.L3e70a:
	inc edx
	jmp .L3e73b
.L3e70e:
	cmp edi, r8d
	cmovb r8d, edi
	cmp r11d, r9d
	cmova r9d, r11d
	sub r9d, r8d
	movsxd rdx, ecx
	dec ecx
	mov dword ptr [rip + pe_loader_int_299968], ecx
	mov rdx, qword ptr [rax + 8*rdx - 8]
	mov qword ptr [rax + 8*r10], rdx
	xor edx, edx
	mov esi, r9d
	mov edi, r8d
.L3e73b:
	cmp edx, ecx
	jl .L3e6ed
	cmp ecx, 320
	jge .L3e75a
.L3e747:
	lea edx, [rcx + 1]
	mov dword ptr [rip + pe_loader_int_299968], edx
	movsxd rcx, ecx
	mov dword ptr [rax + 8*rcx], edi
	mov dword ptr [rax + 8*rcx + 4], esi
.L3e75a:
	pop rbp
	ret
	.size add_patched_game_range, . - add_patched_game_range
.endif

// Appends a page offset to a list of up to 256.
.ifndef FROM_C_add_game_code_page
	.section .text.add_game_code_page,"ax",@progbits
	.globl add_game_code_page
	.type add_game_code_page,@function
add_game_code_page:
	push rbp
	mov rbp, rsp
	movsxd rax, dword ptr [rip + pe_loader_int_29a370]
	cmp rax, 255
	jg .L3e782
	lea ecx, [rax + 1]
	mov dword ptr [rip + pe_loader_int_29a370], ecx
	lea rcx, [rip + pe_loader_data_29a380]
	mov dword ptr [rcx + 4*rax], edi
.L3e782:
	pop rbp
	ret
	.size add_game_code_page, . - add_game_code_page
.endif

// Tells whether an address lies on a listed page of the game image.
.ifndef FROM_C_is_listed_image_page
	.section .text.is_listed_image_page,"ax",@progbits
	.globl is_listed_image_page
	.type is_listed_image_page,@function
is_listed_image_page:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + pe_loader_long_299960]
	test rax, rax
	je .L3e7ef
	cmp byte ptr [rip + pe_loader_byte_299958], 0
	movabs rcx, 87960930222080
	cmovne rcx, rax
	sub rdi, rcx
	cmp rdi, 184995839
	ja .L3e7ef
	mov eax, dword ptr [rip + pe_loader_int_29a370]
	test eax, eax
	jle .L3e7ef
	and edi, 268431360
	lea rcx, [4*rax - 4]
	xor edx, edx
	lea rsi, [rip + pe_loader_data_29a380]
.L3e7d6:
	mov eax, dword ptr [rdx + rsi]
	cmp rdi, rax
	sete al
	je .L3e7f1
	lea r8, [rdx + 4]
	cmp rcx, rdx
	mov rdx, r8
	jne .L3e7d6
	jmp .L3e7f1
.L3e7ef:
	xor eax, eax
.L3e7f1:
	pop rbp
	ret
	.size is_listed_image_page, . - is_listed_image_page
.endif

// Maps an address range in the shown game image to where it really is.
.ifndef FROM_C_translate_image_address
	.section .text.translate_image_address,"ax",@progbits
	.globl translate_image_address
	.type translate_image_address,@function
translate_image_address:
	push rbp
	mov rbp, rsp
	mov al, byte ptr [rip + pe_loader_byte_299958]
	mov rdx, qword ptr [rip + pe_loader_long_299960]
	test rdx, rdx
	lea rcx, [rip + pe_loader_data_48c000]
	cmovne rcx, rdx
	mov r8d, 536870912
	mov r9d, 184995840
	cmove r9, r8
	test al, al
	movabs r8, 87960930222080
	cmovne r8, rcx
	mov rcx, rdi
	sub rcx, r8
	cmp rcx, r9
	jae .L3e8c1
	test al, al
	je .L3e85b
	cmp rsi, 4096
	ja .L3e87f
	mov eax, 4096
	sub rax, rsi
	cmp rcx, rax
	jbe .L3e8c1
.L3e85b:
	cmp rsi, 16
	ja .L3e87f
	cmp rcx, 130164864
	jb .L3e87f
	lea rax, [rcx - 130164864]
	mov r8d, 16
	sub r8, rsi
	cmp rax, r8
	jbe .L3e8c6
.L3e87f:
	xor eax, eax
	test rdx, rdx
	je .L3e8c4
	mov edx, dword ptr [rip + pe_loader_int_299968]
	test edx, edx
	jle .L3e8c4
	xor eax, eax
	lea r8, [rip + pe_loader_data_299970]
	xor r9d, r9d
.L3e89c:
	mov r11d, dword ptr [r8 + 8*r9]
	mov r10, rcx
	sub r10, r11
	jb .L3e8b7
	mov r11d, dword ptr [r8 + 8*r9 + 4]
	sub r11, rsi
	jb .L3e8b7
	cmp r10, r11
	jbe .L3e8c1
.L3e8b7:
	inc r9
	cmp r9, rdx
	jb .L3e89c
	jmp .L3e8c4
.L3e8c1:
	mov rax, rdi
.L3e8c4:
	pop rbp
	ret
.L3e8c6:
	add rcx, GAME_38315C8
	mov rax, rcx
	jmp .L3e8c4
	.size translate_image_address, . - translate_image_address
.endif

// Tells whether an address's page touches one of the recorded ranges.
.ifndef FROM_C_is_address_in_patched_range
	.section .text.is_address_in_patched_range,"ax",@progbits
	.globl is_address_in_patched_range
	.type is_address_in_patched_range,@function
is_address_in_patched_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15b, byte ptr [rip + pe_loader_byte_299958]
	mov r14, qword ptr [rip + pe_loader_long_299960]
	test r14, r14
	lea rax, [rip + pe_loader_data_48c000]
	cmovne rax, r14
	mov ecx, 184995840
	mov edx, 536870912
	cmovne rdx, rcx
	test r15b, r15b
	movabs rcx, 87960930222080
	cmovne rcx, rax
	mov rbx, rdi
	sub rbx, rcx
	cmp rbx, rdx
	jae .L3e978
	call is_listed_image_page
	test al, al
	jne .L3e93a
	and rbx, -4096
	sete al
	test r15b, al
	je .L3e93e
.L3e93a:
	mov al, 1
	jmp .L3e97a
.L3e93e:
	xor eax, eax
	test r14, r14
	je .L3e97a
	mov ecx, dword ptr [rip + pe_loader_int_299968]
	test ecx, ecx
	jle .L3e97a
	lea rax, [rbx + 4096]
	xor edx, edx
	lea rsi, [rip + pe_loader_data_299970]
.L3e95f:
	mov edi, dword ptr [rsi + 8*rdx]
	cmp rax, rdi
	jbe .L3e970
	add edi, dword ptr [rsi + 8*rdx + 4]
	cmp rbx, rdi
	jb .L3e93a
.L3e970:
	inc rdx
	cmp rdx, rcx
	jb .L3e95f
.L3e978:
	xor eax, eax
.L3e97a:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_address_in_patched_range, . - is_address_in_patched_range
.endif

// Finds where the plain part of the game image ends after an address.
.ifndef FROM_C_find_image_range_end
	.section .text.find_image_range_end,"ax",@progbits
	.globl find_image_range_end
	.type find_image_range_end,@function
find_image_range_end:
	mov rax, qword ptr [rip + pe_loader_long_299960]
	test rax, rax
	lea rdx, [rip + pe_loader_data_48c000]
	cmovne rdx, rax
	cmp byte ptr [rip + pe_loader_byte_299958], 0
	movabs rcx, 87960930222080
	cmovne rcx, rdx
	sub rdi, rcx
	and rdi, -4096
	add rdi, 4096
	mov esi, 536870912
	mov edx, 184995840
	test rax, rax
	cmove rdx, rsi
	je .L3ea15
	mov esi, dword ptr [rip + pe_loader_int_299968]
	test esi, esi
	jle .L3ea15
	xor r8d, r8d
	lea r9, [rip + pe_loader_data_299970]
.L3e9e7:
	mov r10d, dword ptr [r9 + 8*r8]
	mov r11d, dword ptr [r9 + 8*r8 + 4]
	add r11, r10
	cmp r11, rdi
	jbe .L3ea0d
	and r10d, 4294963200
	cmp r10, rdi
	cmovbe r10, rdi
	cmp r10, rdx
	cmovb rdx, r10
.L3ea0d:
	inc r8
	cmp r8, rsi
	jb .L3e9e7
.L3ea15:
	test rax, rax
	.byte 0x74,0x3e
	mov esi, dword ptr [rip + pe_loader_int_29a370]
	test esi, esi
	.byte 0x7e,0x34
	.size find_image_range_end, . - find_image_range_end
.endif

// Returns the nearest listed page above an offset, or the image end.
.ifndef FROM_C_find_next_listed_page
	.section .text.find_next_listed_page,"ax",@progbits
	.globl find_next_listed_page
	.type find_next_listed_page,@function
find_next_listed_page:
	push rbp
	mov rbp, rsp
	lea r8, [rip + pe_loader_data_29a380]
	xor r9d, r9d
.L3ea32:
	mov r10d, dword ptr [r8]
	cmp rdx, r10
	mov rax, r10
	cmovb rax, rdx
	cmp rdi, r10
	cmova rax, rdx
	inc r9
	add r8, 4
	mov rdx, rax
	cmp r9, rsi
	jb .L3ea32
	pop rbp
	jmp .L3ea5b
	.globl inside_3ea58
inside_3ea58:
	mov rax, rdx
.L3ea5b:
	add rax, rcx
	ret
	.size find_next_listed_page, . - find_next_listed_page
.endif

// Returns the shown game image base through a forwarder.
.ifndef FROM_C_forward_get_image_base
	.section .text.forward_get_image_base,"ax",@progbits
	.globl forward_get_image_base
	.type forward_get_image_base,@function
forward_get_image_base:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp get_game_image_base
	.size forward_get_image_base, . - forward_get_image_base
.endif

// Sets up the built-in msvcp140.dll image that mods link against.
.ifndef FROM_C_install_cpp_library_module
	.section .text.install_cpp_library_module,"ax",@progbits
	.globl install_cpp_library_module
	.type install_cpp_library_module,@function
install_cpp_library_module:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	lea rax, [rip + pe_loader_data_1bead0]
	mov qword ptr [rip + pe_loader_long_2a30d8], rax
	lea rcx, [rip + pe_loader_long_2a30d8]
	lea rdx, [rip + int_1e9840]
	sub rdx, rax
	mov dword ptr [rip + pe_loader_int_2a30e0], edx
	lea rsi, [rip + aMsvcp140Dll]
	lea rdi, [rbp - 72]
	mov qword ptr [rdi], rsi
	mov qword ptr [rdi + 8], rsi
	mov qword ptr [rdi + 16], rax
	mov eax, edx
	mov qword ptr [rdi + 24], rax
	mov qword ptr [rdi + 32], rcx
	mov qword ptr [rdi + 40], 0
	mov byte ptr [rdi + 48], 1
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 56], xmm0
	call add_loaded_module
	add rsp, 80
	pop rbp
	ret
	.size install_cpp_library_module, . - install_cpp_library_module
.endif

// Looks up a C++ library function by name hash and logs when the library is made ready.
.ifndef FROM_C_find_cpp_library_export
	.section .text.find_cpp_library_export,"ax",@progbits
	.globl find_cpp_library_export
	.type find_cpp_library_export,@function
find_cpp_library_export:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov eax, dword ptr [rip + pe_loader_int_1d7790]
	mov dl, byte ptr [rdi]
	test dl, dl
	je .L41363
	inc rdi
	mov ecx, 2166136261
.L4134d:
	movzx edx, dl
	xor edx, ecx
	imul ecx, edx, 16777619
	mov dl, byte ptr [rdi]
	inc rdi
	test dl, dl
	jne .L4134d
	jmp .L41368
.L41363:
	mov ecx, 2166136261
.L41368:
	xor ebx, ebx
	test eax, eax
	je .L41462
	lea rdx, [rip + pe_loader_int_1d7790]
	xor esi, esi
.L4137b:
	lea edi, [rsi + rax]
	mov r8d, edi
	or r8d, 1
	mov r8d, dword ptr [rdx + 4*r8]
	cmp r8d, ecx
	je .L413a6
	shr edi
	cmp r8d, ecx
	jb .L41399
	mov eax, edi
	jmp .L4139d
.L41399:
	inc edi
	mov esi, edi
.L4139d:
	cmp esi, eax
	jb .L4137b
	jmp .L41462
.L413a6:
	and edi, -2
	add edi, 2
	mov r14d, dword ptr [rdx + 4*rdi]
	test r14, r14
	je .L4141c
	mov eax, dword ptr [rip + pe_loader_int_2a3130]
	cmp eax, 2
	je .L41458
	test eax, eax
	jne .L4141c
	mov dword ptr [rip + pe_loader_int_2a3130], 1
	mov esi, dword ptr [rip + pe_loader_int_2a30e0]
	lea rcx, [rip + pe_loader_long_2a30d8]
	lea rdi, [rip + pe_loader_data_1bead0]
	lea rdx, [rip + resolve_import_or_stub]
	call load_pe_into_buffer
	mov edi, eax
	test eax, eax
	je .L41420
.L413f8:
	call get_message_by_index
	lea rdi, [rip + aTheCLibraryFor]
	xor ebx, ebx
	mov rsi, rax
	xor eax, eax
	call write_log_line_cc1cc
	mov dword ptr [rip + pe_loader_int_2a3130], 3
	jmp .L41462
.L4141c:
	xor ebx, ebx
	jmp .L41462
.L41420:
	mov rcx, qword ptr [rip + pe_loader_long_2a30d8]
	mov edx, 1
	xor r8d, r8d
	call qword ptr [rip + pe_loader_long_2a30e8]
	test eax, eax
	je .L413f8
	lea rdi, [rip + aTheCLibraryFor]
	lea rsi, [rip + aReady]
	xor eax, eax
	call write_log_line_cc1cc
	mov dword ptr [rip + pe_loader_int_2a3130], 2
.L41458:
	lea rbx, [rip + pe_loader_data_1bead0]
	add rbx, r14
.L41462:
	mov rax, rbx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_cpp_library_export, . - find_cpp_library_export
.endif

// Returns the address of the built-in C++ library table.
.ifndef FROM_C_get_cpp_library_table
	.section .text.get_cpp_library_table,"ax",@progbits
	.globl get_cpp_library_table
	.type get_cpp_library_table,@function
get_cpp_library_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + pe_loader_pointer_1e98b8]
	pop rbp
	ret
	.size get_cpp_library_table, . - get_cpp_library_table
.endif

// Checks a Windows file's headers and returns its image size and header offset.
.ifndef FROM_C_parse_pe_headers
	.section .text.parse_pe_headers,"ax",@progbits
	.globl parse_pe_headers
	.type parse_pe_headers,@function
parse_pe_headers:
	push rbp
	mov rbp, rsp
	cmp rsi, 2
	jb .L45338
	movzx eax, word ptr [rdi]
	cmp eax, 23117
	jne .L45338
	cmp rsi, 60
	jb .L45338
	mov rax, rsi
	and rax, -4
	cmp rax, 60
	je .L45338
	mov ecx, dword ptr [rdi + 60]
	mov r9, rsi
	sub r9, rcx
	jb .L45338
	cmp r9, 4
	jb .L45338
	cmp dword ptr [rdi + rcx], 17744
	jne .L45338
	lea r8, [rcx + 4]
	mov r10, rsi
	mov eax, 2
	sub r10, r8
	jb .L4533d
	cmp r10, 2
	jb .L4533d
	movzx r8d, word ptr [rdi + r8]
	cmp r8d, 34404
	jne .L4533d
	lea r8, [rcx + 24]
	mov r10, rsi
	sub r10, r8
	jb .L4533d
	cmp r10, 2
	jb .L4533d
	movzx r10d, word ptr [rdi + r8]
	cmp r10d, 523
	jne .L4533d
	lea rax, [r9 - 6]
	cmp rax, 2
	jb .L45338
	movzx eax, word ptr [rdi + rcx + 6]
	mov word ptr [rdx + 20], ax
	add r9, -20
	cmp r9, 2
	jb .L45338
	lea r9, [rcx + 40]
	mov rax, rsi
	sub rax, r9
	jb .L45338
	cmp rax, 4
	jb .L45338
	movzx eax, word ptr [rdi + rcx + 20]
	mov r9d, dword ptr [rdi + rcx + 40]
	mov dword ptr [rdx + 8], r9d
	lea r10, [rcx + 48]
	mov r9, rsi
	sub r9, r10
	jb .L45338
	cmp r9, 8
	jb .L45338
	mov r9, qword ptr [rdi + rcx + 48]
	mov qword ptr [rdx + 24], r9
	lea r10, [rcx + 80]
	mov r9, rsi
	sub r9, r10
	jb .L45338
	cmp r9, 4
	jb .L45338
	mov r9d, dword ptr [rdi + rcx + 80]
	mov dword ptr [rdx], r9d
	lea r11, [rcx + 84]
	mov r10, rsi
	sub r10, r11
	jb .L45338
	cmp r10, 4
	jb .L45338
	mov r10d, dword ptr [rdi + rcx + 84]
	mov dword ptr [rdx + 4], r10d
	add rcx, 132
	mov r11, rsi
	sub r11, rcx
	jb .L45338
	cmp r11, 4
	jb .L45338
	mov ecx, dword ptr [rdi + rcx]
	mov dword ptr [rdx + 32], ecx
	mov dword ptr [rdx + 12], r8d
	add eax, r8d
	mov dword ptr [rdx + 16], eax
	mov eax, 1
	cmp r10, rsi
	ja .L4533d
	xor eax, eax
	cmp r10d, r9d
	seta al
	jmp .L4533d
.L45338:
	mov eax, 1
.L4533d:
	pop rbp
	ret
	.size parse_pe_headers, . - parse_pe_headers
.endif

// Checks a Windows file, prepares the image memory and maps it.
.ifndef FROM_C_load_pe_image
	.section .text.load_pe_image,"ax",@progbits
	.globl load_pe_image
	.type load_pe_image,@function
load_pe_image:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov qword ptr [rbp - 72], r9
	mov qword ptr [rbp - 64], r8
	mov r14, rcx
	mov qword ptr [rbp - 48], rdx
	mov r13, rsi
	mov r12, rdi
	xorps xmm0, xmm0
	lea rdx, [rbp - 112]
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
	mov qword ptr [rdx + 32], 0
	call parse_pe_headers
	test eax, eax
	jne .L454ac
	mov edx, dword ptr [rbp - 112]
	mov eax, 3
	cmp rdx, r14
	ja .L454ac
	mov rbx, qword ptr [rbp - 48]
	mov rdi, rbx
	xor esi, esi
	mov qword ptr [rbp - 56], rdx
	call memset
	mov edx, dword ptr [rbp - 108]
	mov rdi, rbx
	mov rsi, r12
	call memcpy_import
	movzx r14d, word ptr [rbp - 92]
	test r14, r14
	je .L4545e
	mov ebx, dword ptr [rbp - 96]
	mov r15, r13
	sub r15, rbx
.L453d3:
	mov eax, 4
	cmp rbx, r13
	ja .L454ac
	cmp r15, 40
	jb .L454ac
	mov edx, dword ptr [r12 + rbx + 8]
	mov esi, dword ptr [r12 + rbx + 16]
	cmp edx, esi
	mov ecx, esi
	cmovb ecx, edx
	test edx, edx
	cmove ecx, esi
	test ecx, ecx
	je .L4544d
	mov esi, dword ptr [r12 + rbx + 20]
	mov rdi, r13
	sub rdi, rsi
	jb .L454ac
	mov edx, ecx
	cmp rdi, rdx
	jb .L454ac
	cmp qword ptr [rbp - 48], 0
	je .L454ac
	mov edi, dword ptr [r12 + rbx + 12]
	mov rcx, qword ptr [rbp - 56]
	cmp ecx, edi
	jbe .L454ac
	sub rcx, rdi
	cmp rcx, rdx
	jb .L454ac
	add rdi, qword ptr [rbp - 48]
	add rsi, r12
	call memcpy_import
.L4544d:
	add rbx, 40
	add r15, -40
	dec r14
	jne .L453d3
.L4545e:
	lea rsi, [rbp - 200]
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rsi], rax
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rsi + 8], eax
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 12], xmm0
	movups xmmword ptr [rsi + 28], xmm0
	movups xmmword ptr [rsi + 44], xmm0
	movups xmmword ptr [rsi + 60], xmm0
	movups xmmword ptr [rsi + 72], xmm0
	mov ecx, 11
	mov rdi, rsp
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	lea rdx, [rbp - 112]
	mov rdi, r12
	mov rsi, r13
	mov rcx, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 72]
	call map_and_relocate_pe
.L454ac:
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_pe_image, . - load_pe_image
.endif

// Copies sections, applies relocations and resolves imports of a Windows file.
.ifndef FROM_C_map_and_relocate_pe
	.section .text.map_and_relocate_pe,"ax",@progbits
	.globl map_and_relocate_pe
	.type map_and_relocate_pe,@function
map_and_relocate_pe:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rbx, r8
	mov r10, rdx
	mov r14, rsi
	lea rsi, [rbp + 16]
	mov r9d, dword ptr [rdx + 32]
	cmp r9d, 6
	jl .L4554f
	mov eax, dword ptr [r10 + 12]
	add rax, 152
	mov rdx, r14
	sub rdx, rax
	jb .L4554f
	cmp rdx, 7
	jbe .L4554f
	mov rdx, qword ptr [rdi + rax]
	mov r8, rdx
	shr r8, 32
	mov r11, qword ptr [rsi]
	je .L4555c
	mov qword ptr [rbp - 56], rcx
	mov r15d, edx
	mov ecx, dword ptr [rsi + 8]
	mov rdx, rcx
	mov eax, 5
	mov qword ptr [rbp - 48], r15
	sub rdx, r15
	jbe .L4570a
	cmp rdx, r8
	jb .L4570a
	test r11, r11
	je .L4570a
	cmp r8d, 8
	jae .L45915
	mov rcx, qword ptr [rbp - 56]
	jmp .L4555c
.L4554f:
	mov r11, qword ptr [rsi]
.L45552:
	cmp r9d, 2
	jl .L45677
.L4555c:
	mov eax, dword ptr [r10 + 12]
	add rax, 120
	mov rdx, r14
	sub rdx, rax
	jb .L45583
	cmp rdx, 8
	jb .L45583
	mov rax, qword ptr [rdi + rax]
	mov rdx, rax
	shr rdx, 32
	jne .L45719
.L45583:
	cmp r9d, 10
	jl .L45650
	mov eax, dword ptr [r10 + 12]
	add rax, 184
	mov rcx, r14
	sub rcx, rax
	jb .L45656
	cmp rcx, 8
	jb .L45656
	mov rax, qword ptr [rdi + rax]
	mov rcx, rax
	shr rcx, 32
	je .L45656
	mov r12d, eax
	mov ecx, dword ptr [rsi + 8]
	mov rdx, rcx
	mov eax, 7
	sub rdx, r12
	jbe .L4570a
	cmp rdx, 40
	jb .L4570a
	test r11, r11
	je .L4570a
	mov r15, r14
	mov rdx, qword ptr [r11 + r12]
	mov r14, qword ptr [r11 + r12 + 8]
	cmp r14, rdx
	jb .L4570a
	mov r8, qword ptr [r11 + r12 + 16]
	mov r9, r8
	sub r9, r11
	cmp r9, rcx
	jae .L45a52
	mov r9, r14
	sub r9, rdx
	mov qword ptr [rsi + 48], r9
	jne .L45a2b
.L45621:
	mov qword ptr [rsi + 40], rdx
	mov qword ptr [rsi + 64], r8
	mov rdx, qword ptr [r11 + r12 + 24]
	mov r8, rdx
	sub r8, r11
	xor r9d, r9d
	cmp r8, rcx
	cmovb r9, rdx
	mov qword ptr [rsi + 72], r9
	mov eax, dword ptr [r11 + r12 + 32]
	mov qword ptr [rsi + 56], rax
	mov r14, r15
	jmp .L45656
.L45650:
	cmp r9d, 4
	jl .L45677
.L45656:
	mov edx, dword ptr [r10 + 12]
	lea rcx, [rdx + 136]
	xor eax, eax
	mov r8, r14
	sub r8, rcx
	jb .L45682
	cmp r8, 8
	jb .L45682
	mov rax, qword ptr [rdi + rcx]
	jmp .L45682
.L45677:
	test r9d, r9d
	jle .L456d9
	mov edx, dword ptr [r10 + 12]
	xor eax, eax
.L45682:
	add rdx, 112
	xor ecx, ecx
	sub r14, rdx
	jb .L45697
	cmp r14, 8
	jb .L45697
	mov rcx, qword ptr [rdi + rdx]
.L45697:
	mov r8, rcx
	shr r8, 32
	mov rdx, rax
	shr rdx, 32
	je .L456de
	mov edi, eax
	mov r9d, dword ptr [rsi + 8]
	sub r9, rdi
	jbe .L456de
	cmp r9, rdx
	jb .L456de
	test r11, r11
	je .L456de
	movabs rdx, -6148914691236517205
	mul rdx
	add rdi, r11
	mov qword ptr [rsi + 24], rdi
	shr rdx, 35
	mov dword ptr [rsi + 32], edx
	jmp .L456de
.L456d9:
	xor r8d, r8d
	xor ecx, ecx
.L456de:
	mov dword ptr [rsi + 80], ecx
	mov dword ptr [rsi + 84], r8d
	mov ecx, dword ptr [r10 + 8]
	add r11, rcx
	xor eax, eax
	cmp dword ptr [rsi + 8], ecx
	cmovbe r11, rax
	test ecx, ecx
	cmove r11, rax
	mov qword ptr [rsi + 16], r11
	mov ecx, 11
	mov rdi, rbx
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
.L4570a:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L45719:
	mov qword ptr [rbp - 56], rcx
	mov edx, eax
	mov r15d, dword ptr [rsi + 8]
	mov rcx, r15
	mov eax, 6
	sub rcx, rdx
	jbe .L4570a
	cmp rcx, 20
	jb .L4570a
	mov r12, r15
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 64], r10
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 72], r14
.L45749:
	test r11, r11
	je .L4570a
	mov ecx, dword ptr [r11 + rdx + 12]
	test rcx, rcx
	je .L45a22
	cmp r15d, ecx
	jbe .L4570a
	mov ebx, dword ptr [r11 + rdx]
	mov qword ptr [rbp - 104], rdx
	mov r13d, dword ptr [r11 + rdx + 16]
	mov r14, r11
	lea rdi, [r11 + rcx]
	mov rdx, r12
	sub rdx, rcx
	mov qword ptr [rbp - 112], rdi
	xor esi, esi
	call snprintf
	test rax, rax
	je .L45a18
	test ebx, ebx
	cmove ebx, r13d
	cmp r15d, r13d
	lea rsi, [rbp + 16]
	mov eax, 6
	jbe .L4570a
	mov rcx, r12
	sub rcx, r13
	cmp rcx, 8
	jb .L4570a
	mov rcx, r12
	sub rcx, rbx
	mov r11, r14
	lea rdx, [r14 + rbx]
	cmp rcx, 8
	mov ecx, 0
	cmovb rdx, rcx
	cmp r15d, ebx
	cmovbe rdx, rcx
	mov rcx, -8
	sub rcx, r13
	add r13, 8
	mov r8, -8
	sub r8, rbx
	add rbx, 8
.L457f4:
	test r11, r11
	je .L4570a
	test rdx, rdx
	je .L4570a
	mov r14, qword ptr [rdx]
	test r14, r14
	je .L458df
	mov qword ptr [rbp - 48], r13
	mov qword ptr [rbp - 88], rcx
	mov qword ptr [rbp - 120], r8
	js .L4584d
	add r14, 2
	sub r12, r14
	jbe .L45a18
	mov r13, r11
	add r14, r11
	xor r15d, r15d
	mov rdi, r14
	xor esi, esi
	mov rdx, r12
	call snprintf
	test rax, rax
	jne .L45857
	jmp .L45a18
.L4584d:
	mov r13, r11
	movzx r15d, r14w
	xor r14d, r14d
.L45857:
	mov rdi, qword ptr [rbp - 112]
	mov rsi, r14
	mov edx, r15d
	call qword ptr [rbp - 56]
	test rax, rax
	je .L45a18
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [r13 + rcx - 8], rax
	mov r13, rcx
	lea rsi, [rbp + 16]
	mov r15d, dword ptr [rsi + 8]
	mov r8, qword ptr [rbp - 120]
	lea rcx, [r8 + r15]
	mov r11, qword ptr [rsi]
	lea rdx, [r11 + rbx]
	cmp rcx, 8
	mov eax, 0
	cmovb rdx, rax
	cmp rbx, r15
	cmovae rdx, rax
	cmp r13, r15
	mov eax, 6
	mov rdi, qword ptr [rbp - 88]
	jae .L4570a
	lea rcx, [rdi + r15]
	add r13, 8
	add rdi, -8
	add rbx, 8
	add r8, -8
	mov r12, r15
	cmp rcx, 8
	mov rcx, rdi
	jae .L457f4
	jmp .L4570a
.L458df:
	mov rdx, qword ptr [rbp - 104]
	add rdx, 20
	mov r12d, r15d
	mov rcx, r12
	sub rcx, rdx
	mov r10, qword ptr [rbp - 64]
	jbe .L4570a
	cmp rcx, 20
	mov rbx, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 72]
	jae .L45749
	jmp .L4570a
.L45915:
	mov rax, r11
	mov qword ptr [rbp - 64], r10
	sub rax, qword ptr [r10 + 24]
	mov rdx, r8
	mov r8, r11
	add qword ptr [rbp - 48], r11
	xor esi, esi
	mov qword ptr [rbp - 88], rdx
	mov r10d, edx
	xor edx, edx
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 72], r14
.L4593d:
	mov r11d, edx
	mov r9, qword ptr [rbp - 48]
	mov r9d, dword ptr [r9 + r11 + 4]
	cmp r9d, 8
	jb .L45a0e
	cmp r9d, r10d
	ja .L45a0e
	mov rdi, rbx
	cmp r9d, 10
	jb .L459d4
	mov rbx, qword ptr [rbp - 48]
	lea r10, [rbx + r11]
	mov r11d, dword ptr [rbx + r11]
	mov ebx, 8
.L45976:
	mov r14d, ebx
	movzx r14d, word ptr [r10 + r14]
	cmp r14, 4096
	jb .L459c5
	mov r12d, r14d
	and r12d, 4095
	add r12, r11
	mov r13, rcx
	sub r13, r12
	lea r15, [r8 + r12]
	cmp r13, 8
	cmovb r15, rsi
	cmp rcx, r12
	cmovbe r15, rsi
	and r14d, 61440
	cmp r14d, 40960
	jne .L45a0e
	test r15, r15
	je .L45a0e
	add qword ptr [r15], rax
.L459c5:
	lea r14d, [rbx + 2]
	add ebx, 4
	cmp ebx, r9d
	mov ebx, r14d
	jbe .L45976
.L459d4:
	add edx, r9d
	mov r9, qword ptr [rbp - 88]
	mov r10d, r9d
	sub r10d, edx
	cmp r10d, 7
	mov rbx, rdi
	mov rdi, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 72]
	ja .L4593d
	mov r10, qword ptr [rbp - 64]
	mov r9d, dword ptr [r10 + 32]
	lea rsi, [rbp + 16]
	mov r11, r8
	mov rcx, qword ptr [rbp - 56]
	jmp .L45552
.L45a0e:
	mov eax, 5
	jmp .L4570a
.L45a18:
	mov eax, 6
	jmp .L4570a
.L45a22:
	mov r9d, dword ptr [r10 + 32]
	jmp .L45583
.L45a2b:
	mov r9, rdx
	sub r9, r11
	cmp r9, rcx
	jae .L45a52
	mov r9, r11
	not r9
	add r14, r9
	cmp r14, rcx
	mov eax, 7
	jb .L45621
	jmp .L4570a
.L45a52:
	mov eax, 7
	jmp .L4570a
	.size map_and_relocate_pe, . - map_and_relocate_pe
.endif

// Maps a Windows file into a given place after checking its size.
.ifndef FROM_C_load_pe_into_buffer
	.section .text.load_pe_into_buffer,"ax",@progbits
	.globl load_pe_into_buffer
	.type load_pe_into_buffer,@function
load_pe_into_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 224
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	xorps xmm0, xmm0
	lea rdx, [rbp - 80]
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
	mov qword ptr [rdx + 32], 0
	call parse_pe_headers
	test eax, eax
	jne .L45aea
	mov ecx, dword ptr [rbp - 80]
	mov eax, 3
	cmp rcx, r15
	jne .L45aea
	xorps xmm0, xmm0
	lea rsi, [rbp - 168]
	movups xmmword ptr [rsi + 72], xmm0
	movups xmmword ptr [rsi + 60], xmm0
	movups xmmword ptr [rsi + 44], xmm0
	movups xmmword ptr [rsi + 28], xmm0
	movups xmmword ptr [rsi + 12], xmm0
	mov qword ptr [rsi], r12
	mov dword ptr [rsi + 8], ecx
	mov ecx, 11
	mov rdi, rsp
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	lea rdx, [rbp - 80]
	mov rdi, r12
	mov rsi, r15
	mov rcx, r14
	mov r8, rbx
	call map_and_relocate_pe
.L45aea:
	add rsp, 224
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size load_pe_into_buffer, . - load_pe_into_buffer
.endif

// Binary searches a module's exception table for the function of an address.
.ifndef FROM_C_find_function_table_entry
	.section .text.find_function_table_entry,"ax",@progbits
	.globl find_function_table_entry
	.type find_function_table_entry,@function
find_function_table_entry:
	push rbp
	mov rbp, rsp
	sub esi, dword ptr [rdi]
	mov eax, dword ptr [rdi + 32]
	test eax, eax
	je .L45b34
	mov rdx, qword ptr [rdi + 24]
	xor ecx, ecx
	mov r8d, eax
.L45b10:
	lea r9d, [rcx + r8]
	shr r9d
	lea r10, [r9 + 2*r9]
	cmp dword ptr [rdx + 4*r10 + 4], esi
	ja .L45b2a
	inc r9d
	mov ecx, r9d
	jmp .L45b2d
.L45b2a:
	mov r8d, r9d
.L45b2d:
	cmp ecx, r8d
	jb .L45b10
	jmp .L45b36
.L45b34:
	xor ecx, ecx
.L45b36:
	cmp ecx, eax
	jae .L45b52
	mov rax, qword ptr [rdi + 24]
	mov ecx, ecx
	lea rcx, [rcx + 2*rcx]
	lea rcx, [rax + 4*rcx]
	xor eax, eax
	cmp dword ptr [rcx], esi
	cmovbe rax, rcx
	jmp .L45b54
.L45b52:
	xor eax, eax
.L45b54:
	pop rbp
	ret
	.size find_function_table_entry, . - find_function_table_entry
.endif

// Tells whether an address is the start of a function or lies in an executable section.
.ifndef FROM_C_is_function_start_address
	.section .text.is_function_start_address,"ax",@progbits
	.globl is_function_start_address
	.type is_function_start_address,@function
is_function_start_address:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r14, rdi
	mov rbx, qword ptr [rdi]
	mov r15, rsi
	sub r15, rbx
	call find_function_table_entry
	test rax, rax
	je .L45b81
	cmp dword ptr [rax], r15d
	sete al
	jmp .L45b9f
.L45b81:
	mov r14d, dword ptr [r14 + 8]
	cmp r15, r14
	jae .L45b9d
	lea rdx, [rbp - 64]
	mov rdi, rbx
	mov rsi, r14
	call parse_pe_headers
	test eax, eax
	je .L45baa
.L45b9d:
	xor eax, eax
.L45b9f:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L45baa:
	movzx ecx, word ptr [rbp - 44]
	test rcx, rcx
	je .L45b9d
	mov edx, dword ptr [rbp - 48]
	mov rsi, r14
	sub rsi, rdx
.L45bbc:
	xor eax, eax
	cmp rdx, r14
	ja .L45b9f
	cmp rsi, 40
	jb .L45b9f
	mov eax, r15d
	sub eax, dword ptr [rbx + rdx + 12]
	jb .L45bd8
	cmp eax, dword ptr [rbx + rdx + 8]
	jb .L45be7
.L45bd8:
	add rdx, 40
	add rsi, -40
	dec rcx
	jne .L45bbc
	jmp .L45b9d
.L45be7:
	test byte ptr [rbx + rdx + 39], 32
	je .L45b9d
	lea eax, [r15 + 8]
	cmp r14d, eax
	cmovb eax, r14d
	cmp eax, r15d
	jbe .L45b9d
	mov ecx, r15d
	mov edx, eax
.L45c03:
	mov al, byte ptr [rbx + rcx]
	test al, al
	je .L45b9d
	add al, -127
	cmp al, -96
	jbe .L45c1c
	inc rcx
	xor eax, eax
	cmp rdx, rcx
	jne .L45c03
	jmp .L45b9f
.L45c1c:
	mov al, 1
	jmp .L45b9f
	.size is_function_start_address, . - is_function_start_address
.endif

// Starts the export lookup when the module has not been marked without one.
.ifndef FROM_C_find_export_table_if_present
	.section .text.find_export_table_if_present,"ax",@progbits
	.globl find_export_table_if_present
	.type find_export_table_if_present,@function
find_export_table_if_present:
	cmp dword ptr [rdi + 84], 0
	je inside_45d74
	.size find_export_table_if_present, . - find_export_table_if_present
.endif

// Searches a module's export table for a name or ordinal and returns the address.
.ifndef FROM_C_find_export_by_name
	.section .text.find_export_by_name,"ax",@progbits
	.globl find_export_by_name
	.type find_export_by_name,@function
find_export_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12d, dword ptr [rdi + 8]
	mov r10d, dword ptr [rdi + 80]
	xor eax, eax
	cmp r12d, r10d
	jbe .L45da7
	mov rcx, r12
	sub rcx, r10
	cmp rcx, 40
	jb .L45da7
	mov r8, qword ptr [rdi]
	test r8, r8
	je .L45da5
	mov ebx, dword ptr [r8 + r10 + 24]
	mov r9d, dword ptr [r8 + r10 + 32]
	mov rdi, r12
	sub rdi, r9
	shr rdi, 2
	mov r14, r9
	add r14, r8
	xor ecx, ecx
	cmp rdi, rbx
	cmovb r14, rcx
	cmp r12d, r9d
	cmovbe r14, rcx
	mov r9d, dword ptr [r8 + r10 + 36]
	mov rdi, r12
	sub rdi, r9
	shr rdi
	mov r15, r9
	add r15, r8
	cmp rdi, rbx
	cmovb r15, rcx
	cmp r12d, r9d
	cmovbe r15, rcx
	mov eax, dword ptr [r8 + r10 + 20]
	mov r9d, dword ptr [r8 + r10 + 28]
	mov rdi, r12
	sub rdi, r9
	shr rdi, 2
	mov r11, r9
	add r11, r8
	mov qword ptr [rbp - 48], rax
	cmp rdi, rax
	cmovb r11, rcx
	cmp r12d, r9d
	cmovbe r11, rcx
	xor eax, eax
	test rsi, rsi
	je .L45d77
	test r14, r14
	je .L45da7
	test r15, r15
	je .L45da7
	test r11, r11
	je .L45da7
	test ebx, ebx
	je .L45da7
	mov qword ptr [rbp - 72], r15
	mov qword ptr [rbp - 64], r11
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 56], r8
	xor r13d, r13d
.L45d26:
	mov eax, dword ptr [r14 + 4*r13]
	cmp r12d, eax
	jbe .L45d6a
	mov rcx, qword ptr [rbp - 56]
	lea r15, [rcx + rax]
	mov rdx, r12
	sub rdx, rax
	mov rdi, r15
	xor esi, esi
	call snprintf
	test rax, rax
	je .L45d6a
	mov rdi, r15
	mov rsi, qword ptr [rbp - 80]
	call strcmp
	test eax, eax
	jne .L45d6a
	mov rax, qword ptr [rbp - 72]
	movzx eax, word ptr [rax + 2*r13]
	cmp dword ptr [rbp - 48], eax
	ja .L45db6
.L45d6a:
	inc r13
	cmp rbx, r13
	jne .L45d26
	jmp .L45da5
	.globl inside_45d74
inside_45d74:
	xor eax, eax
	ret
.L45d77:
	test r11, r11
	je .L45da7
	mov ecx, dword ptr [r8 + r10 + 16]
	cmp edx, ecx
	jb .L45da7
	sub edx, ecx
	cmp edx, dword ptr [rbp - 48]
	jae .L45da7
	mov eax, edx
	mov ecx, dword ptr [r11 + 4*rax]
	test rcx, rcx
	je .L45da5
	add r8, rcx
	xor eax, eax
	cmp r12d, ecx
	cmova rax, r8
	jmp .L45da7
.L45da5:
	xor eax, eax
.L45da7:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L45db6:
	mov rcx, qword ptr [rbp - 64]
	mov edx, dword ptr [rcx + 4*rax]
	mov rcx, qword ptr [rbp - 56]
	add rcx, rdx
	xor eax, eax
	cmp r12d, edx
	cmova rax, rcx
	jmp .L45da7
	.size find_export_by_name, . - find_export_by_name
.endif

// Walks the import table and asks a resolver for each function.
.ifndef FROM_C_resolve_pe_imports
	.section .text.resolve_pe_imports,"ax",@progbits
	.globl resolve_pe_imports
	.type resolve_pe_imports,@function
resolve_pe_imports:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 64], rcx
	mov dword ptr [rbp - 44], edx
	mov r15, rsi
	mov r13, rdi
	xorps xmm0, xmm0
	lea rdx, [rbp - 128]
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
	mov qword ptr [rdx + 32], 0
	call parse_pe_headers
	test eax, eax
	jne .L45ef0
	cmp dword ptr [rbp - 96], 2
	jl .L45ef0
	mov eax, dword ptr [rbp - 116]
	add rax, 120
	mov rcx, r15
	sub rcx, rax
	jb .L45ef0
	cmp rcx, 8
	jb .L45ef0
	mov rax, qword ptr [r13 + rax]
	mov rcx, rax
	mov qword ptr [rbp - 56], rax
	shr rax, 32
	je .L45ef0
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 80], rax
	xor ebx, ebx
	mov r12, r15
.L45e5d:
	mov rax, qword ptr [rbp - 80]
	cmp byte ptr [rbp - 44], 0
	jne .L45e7a
	mov rdi, r13
	mov rsi, r15
	lea rdx, [rbp - 128]
	mov rcx, qword ptr [rbp - 56]
	call convert_rva_to_file_offset
.L45e7a:
	lea rcx, [rax + rbx]
	cmp rcx, r15
	ja .L45ef0
	mov rcx, r12
	sub rcx, rax
	cmp rcx, 20
	jb .L45ef0
	add rax, r13
	mov r14d, dword ptr [rbx + rax + 12]
	test r14, r14
	je .L45ef0
	cmp byte ptr [rbp - 44], 0
	jne .L45eb7
	mov rdi, r13
	mov rsi, r15
	lea rdx, [rbp - 128]
	mov ecx, r14d
	call convert_rva_to_file_offset
	mov r14, rax
.L45eb7:
	mov rdx, r15
	sub rdx, r14
	jbe .L45edb
	add r14, r13
	mov rdi, r14
	xor esi, esi
	call snprintf
	test rax, rax
	je .L45edb
	mov rdi, r14
	mov rsi, qword ptr [rbp - 72]
	call qword ptr [rbp - 64]
.L45edb:
	add rbx, 20
	add r12, -20
	cmp rbx, 5120
	jne .L45e5d
.L45ef0:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_pe_imports, . - resolve_pe_imports
.endif

// Unsure: reads a PE data directory and checks its entries for a set value.
.ifndef FROM_C_has_pe_thread_local_data
	.section .text.has_pe_thread_local_data,"ax",@progbits
	.globl has_pe_thread_local_data
	.type has_pe_thread_local_data,@function
has_pe_thread_local_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov qword ptr [rbp - 56], rdx
	mov r13, rsi
	mov r15, rdi
	xorps xmm0, xmm0
	lea rdx, [rbp - 96]
	movaps xmmword ptr [rdx + 16], xmm0
	movaps xmmword ptr [rdx], xmm0
	mov qword ptr [rdx + 32], 0
	call parse_pe_headers
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L45f69
	cmp dword ptr [rbp - 64], 0
	jle .L45f69
	mov ecx, dword ptr [rbp - 84]
	add rcx, 112
	xor eax, eax
	mov rdx, r13
	sub rdx, rcx
	jb .L45f69
	cmp rdx, 8
	jb .L45f69
	mov rcx, qword ptr [r15 + rcx]
	mov rax, rcx
	shr rax, 32
	jne .L45f78
.L45f67:
	xor eax, eax
.L45f69:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L45f78:
	lea rdx, [rbp - 96]
	mov rdi, r15
	mov rsi, r13
	call convert_rva_to_file_offset
	mov rcx, rax
	xor eax, eax
	mov rdx, r13
	sub rdx, rcx
	jb .L45f69
	cmp rdx, 40
	jb .L45f69
	mov ebx, dword ptr [r15 + rcx + 24]
	mov ecx, dword ptr [r15 + rcx + 32]
	lea rdx, [rbp - 96]
	mov rdi, r15
	mov rsi, r13
	call convert_rva_to_file_offset
	mov r12, rax
	mov rdi, qword ptr [rbp - 56]
	call strlen
	test rbx, rbx
	je .L45f67
	inc rax
	mov qword ptr [rbp - 48], rax
	mov r14, r13
	sub r14, r12
.L45fd1:
	xor eax, eax
	cmp r12, r13
	ja .L45f69
	cmp r14, 4
	jb .L45f69
	mov ecx, dword ptr [r15 + r12]
	mov rdi, r15
	mov rsi, r13
	lea rdx, [rbp - 96]
	call convert_rva_to_file_offset
	mov rcx, r13
	sub rcx, rax
	jbe .L46016
	cmp rcx, qword ptr [rbp - 48]
	jb .L46016
	add rax, r15
	mov rdi, rax
	mov rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	call strncasecmp
	test eax, eax
	je .L4602a
.L46016:
	add r12, 4
	add r14, -4
	xor eax, eax
	dec rbx
	jne .L45fd1
	jmp .L45f69
.L4602a:
	mov al, 1
	jmp .L45f69
	.size has_pe_thread_local_data, . - has_pe_thread_local_data
.endif

// Converts a relative address to a file offset using the section table.
.ifndef FROM_C_convert_rva_to_file_offset
	.section .text.convert_rva_to_file_offset,"ax",@progbits
	.globl convert_rva_to_file_offset
	.type convert_rva_to_file_offset,@function
convert_rva_to_file_offset:
	push rbp
	mov rbp, rsp
	mov rax, rsi
	movzx esi, word ptr [rdx + 20]
	test rsi, rsi
	je .L46082
	mov edx, dword ptr [rdx + 16]
	mov r8, rax
	sub r8, rdx
.L4604a:
	sub r8, 40
	setb r9b
	cmp rdx, rax
	ja .L46082
	test r9b, r9b
	jne .L46082
	mov r9d, ecx
	sub r9d, dword ptr [rdi + rdx + 12]
	jb .L4606d
	cmp r9d, dword ptr [rdi + rdx + 16]
	jb .L46078
.L4606d:
	add rdx, 40
	dec rsi
	jne .L4604a
	jmp .L46082
.L46078:
	mov ecx, dword ptr [rdi + rdx + 20]
	mov eax, r9d
	add rax, rcx
.L46082:
	pop rbp
	ret
	.size convert_rva_to_file_offset, . - convert_rva_to_file_offset
.endif

// Finds a mod file by name under mods and loads it.
.ifndef FROM_C_load_mod_by_name
	.section .text.load_mod_by_name,"ax",@progbits
	.globl load_mod_by_name
	.type load_mod_by_name,@function
load_mod_by_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	test rdi, rdi
	je .L52ea5
	mov rsi, rdi
	cmp byte ptr [rdi], 0
	je .L52ea5
	lea rbx, [rbp - 40]
	mov rdi, rbx
	call find_mod_file_by_name
	cmp qword ptr [rbx], 0
	je .L52ea5
	call get_current_thread_block
	mov r14, rax
	lea rdi, [rbp - 40]
	call load_mod_library
	mov ebx, eax
	mov rdi, r14
	call switch_thread_block_start
	jmp .L52ea7
.L52ea5:
	xor ebx, ebx
.L52ea7:
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size load_mod_by_name, . - load_mod_by_name
.endif

// Loads a mod DLL once, records it and calls its vise_plugin_init if present.
.ifndef FROM_C_load_mod_library
	.section .text.load_mod_library,"ax",@progbits
	.globl load_mod_library
	.type load_mod_library,@function
load_mod_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov r14, qword ptr [rdi]
	movsxd r12, dword ptr [rip + pe_loader_int_2a337c]
	mov r13d, r12d
	test r12, r12
	jle .L52fa5
	lea rdi, [rip + pe_loader_data_2a3380]
	mov rsi, r14
	call strstr
	test eax, eax
	je .L53116
	mov qword ptr [rbp - 48], rbx
	mov ecx, 1
	lea r15, [rip + pe_loader_data_2a33e0]
.L52f7a:
	mov rbx, rcx
	cmp r13, rcx
	je .L52f99
	mov rdi, r15
	mov rsi, r14
	call strstr
	lea rcx, [rbx + 1]
	add r15, 96
	test eax, eax
	jne .L52f7a
.L52f99:
	cmp rbx, r13
	setb al
	mov rbx, qword ptr [rbp - 48]
	jmp .L52fa7
.L52fa5:
	xor eax, eax
.L52fa7:
	xor r15d, r15d
	cmp r13d, 32
	je .L53119
	test al, al
	jne .L53119
	lea eax, [r12 + 1]
	mov dword ptr [rip + pe_loader_int_2a337c], eax
	lea rax, [r12 + 2*r12]
	shl rax, 5
	lea rdi, [rip + pe_loader_data_2a3380]
	add rdi, rax
	lea rdx, [rip + aS_5]
	mov esi, 96
	mov rcx, r14
	xor eax, eax
	call measure_text_length_import
	mov rcx, qword ptr [rbx + 16]
	test rcx, rcx
	je .L52ffe
	mov rdi, qword ptr [rcx + 16]
	jmp .L53006
.L52ffe:
	mov rax, qword ptr [rbx + 8]
	mov rdi, qword ptr [rax + 96]
.L53006:
	test rdi, rdi
	je .L53038
	mov rax, qword ptr [rbx + 8]
	add rax, 104
	lea rsi, [rcx + 24]
	xor edx, edx
	test rcx, rcx
	cmove rsi, rax
	mov esi, dword ptr [rsi]
	setne dl
	lea rcx, [rip + load_library_by_name]
	xor r8d, r8d
	call resolve_pe_imports
	mov rcx, qword ptr [rbx + 16]
.L53038:
	test rcx, rcx
	je .L53047
	mov rax, qword ptr [rcx + 16]
	mov rdx, qword ptr [rbx + 8]
	jmp .L5304f
.L53047:
	mov rdx, qword ptr [rbx + 8]
	mov rax, qword ptr [rdx + 96]
.L5304f:
	lea rsi, [rcx + 24]
	add rdx, 104
	test rcx, rcx
	cmovne rdx, rsi
	test rax, rax
	je .L530b0
	mov ecx, dword ptr [rdx]
	cmp ecx, 17
	jb .L530b0
	add rcx, -16
	movabs rdx, 8388357179805952359
	movabs rsi, 8461261354948585846
.L53082:
	cmp byte ptr [rax], 118
	jne .L530a1
	mov rdi, qword ptr [rax + 8]
	xor rdi, rdx
	mov r8, qword ptr [rax]
	xor r8, rsi
	movzx r9d, byte ptr [rax + 16]
	or r9, r8
	or r9, rdi
	je .L530ab
.L530a1:
	inc rax
	dec rcx
	jne .L53082
	jmp .L530b0
.L530ab:
	call ensure_vise_core_ready
.L530b0:
	movsxd r14, dword ptr [rip + pe_loader_int_2a3f80]
	mov rdi, rbx
	call load_windows_dll
	test al, al
	je .L53116
	inc dword ptr [rip + int_2a3374]
	imul rax, r14, 88
	lea rbx, [rip + pe_loader_data_2a3f90]
	add rbx, rax
	lea rsi, [rip + aVisePluginInit]
	mov rdi, rbx
	xor edx, edx
	call find_export_table_if_present
	mov r15b, 1
	test rax, rax
	je .L53119
	imul rax, r14, 104
	lea rdi, [rip + pe_loader_data_2a4510]
	add rdi, rax
	mov esi, 92
	call strrchr
	lea rsi, [rax + 1]
	mov rdi, rbx
	call add_vise_plugin
	jmp .L53119
.L53116:
	xor r15d, r15d
.L53119:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_mod_library, . - load_mod_library
.endif

// Unsure: tells whether an address falls in the game image or low host range.
.ifndef FROM_C_is_address_in_game_or_host
	.section .text.is_address_in_game_or_host,"ax",@progbits
	.globl is_address_in_game_or_host
	.type is_address_in_game_or_host,@function
is_address_in_game_or_host:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call get_game_image_base
	mov r14, rbx
	sub r14, rax
	call get_game_image_size
	cmp r14, rax
	setb cl
	lea rax, [rip + mod_host_header]
	sub rbx, rax
	lea rdx, [rip + data_48d000]
	sub rdx, rax
	cmp rbx, rdx
	setb al
	or al, cl
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_address_in_game_or_host, . - is_address_in_game_or_host
.endif

// Tells whether an address is in the game image above the code area.
.ifndef FROM_C_is_address_in_game_data_part
	.section .text.is_address_in_game_data_part,"ax",@progbits
	.globl is_address_in_game_data_part
	.type is_address_in_game_data_part,@function
is_address_in_game_data_part:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call get_game_image_base
	mov r14, rbx
	sub r14, rax
	call get_game_image_size
	cmp r14, rax
	jae .L5319f
	call get_game_image_base
	sub rbx, rax
	cmp rbx, 99880960
	setae al
	jmp .L531a1
.L5319f:
	xor eax, eax
.L531a1:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_address_in_game_data_part, . - is_address_in_game_data_part
.endif

// Stores optional callbacks and starts loading the mods.
.ifndef FROM_C_set_loader_hooks_and_start
	.section .text.set_loader_hooks_and_start,"ax",@progbits
	.globl set_loader_hooks_and_start
	.type set_loader_hooks_and_start,@function
set_loader_hooks_and_start:
	test rdi, rdi
	.byte 0x74,0x0e
	mov qword ptr [rip + pe_loader_pointer_1e9ab0], rdi
	mov qword ptr [rip + pe_loader_long_1e9ab8], rsi
	.size set_loader_hooks_and_start, . - set_loader_hooks_and_start
.endif

// Loads one plugin file and calls its start entry if successful.
.ifndef FROM_C_load_plugin_dll
	.section .text.load_plugin_dll,"ax",@progbits
	.globl load_plugin_dll
	.type load_plugin_dll,@function
load_plugin_dll:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movsxd r14, dword ptr [rip + pe_loader_int_2a3f80]
	call load_windows_dll
	test al, al
	je .L53abf
	imul rax, r14, 88
	lea rbx, [rip + pe_loader_data_2a3f90]
	add rbx, rax
	imul rax, r14, 104
	lea rdi, [rip + pe_loader_data_2a4510]
	add rdi, rax
	mov esi, 92
	call strrchr
	lea rsi, [rax + 1]
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp add_vise_plugin
.L53abf:
	pop rbx
	pop r14
	pop rbp
	ret
	.size load_plugin_dll, . - load_plugin_dll
.endif

// Loads one DLL into memory, sets up its tables and calls DllMain.
.ifndef FROM_C_load_windows_dll
	.section .text.load_windows_dll,"ax",@progbits
	.globl load_windows_dll
	.type load_windows_dll,@function
load_windows_dll:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r13, rdi
	mov rdi, qword ptr [rdi]
	call register_mod_slot
	mov ebx, eax
	lea rdi, [rbp - 44]
	mov esi, eax
	xor edx, edx
	call enter_mod_context
	test ebx, ebx
	je .L53c04
	mov eax, dword ptr [rip + pe_loader_int_2a3f80]
	cmp eax, 16
	je .L53c04
	movsxd r14, eax
	imul rax, r14, 104
	lea r12, [rip + pe_loader_data_2a4510]
	add r12, rax
	mov rsi, qword ptr [r13]
	mov rdi, r12
	call copy_string_bounded_import
	mov eax, 47
	mov rcx, r12
.L53bd0:
	movzx edx, byte ptr [rcx]
	mov sil, 92
	cmp edx, 47
	je .L53bfc
	test edx, edx
	je .L53c34
	lea esi, [rdx - 65]
	mov edi, edx
	or dil, 32
	cmp dl, 92
	movzx edx, dl
	cmove edx, eax
	cmp sil, 26
	movzx esi, dil
	cmovae esi, edx
.L53bfc:
	mov byte ptr [rcx], sil
	inc rcx
	jmp .L53bd0
.L53c04:
	mov rsi, qword ptr [r13]
	lea rdi, [rip + aNoRoomForS]
	xor r15d, r15d
	xor eax, eax
	call write_log_line_cc1cc
	mov edx, dword ptr [rip + pe_loader_int_2a3f80]
	lea rsi, [rip + aDDllsAreInNoMo]
	mov edi, ebx
	xor eax, eax
	call report_mod_not_running
	jmp .L53e29
.L53c34:
	imul r14, r14, 88
	lea rax, [rip + pe_loader_data_2a3f90]
	lea r15, [rax + r14]
	mov rdi, r12
	mov esi, 92
	call strrchr
	mov rcx, qword ptr [r13 + 16]
	test rcx, rcx
	je .L53c81
	mov rdi, qword ptr [rcx + 16]
	test rdi, rdi
	je .L53ce0
	mov qword ptr [rbp - 56], rax
	mov esi, dword ptr [rcx + 24]
	lea rdx, [rip + resolve_import_or_stub]
	mov rcx, r15
	call load_pe_into_buffer
	test eax, eax
	jne .L53cbe
	jmp .L53d09
.L53c81:
	mov qword ptr [rbp - 56], rax
	mov rax, qword ptr [r13 + 8]
	mov rdi, qword ptr [rax + 96]
	mov esi, dword ptr [rax + 104]
	mov rax, qword ptr [rip + pe_loader_long_2a4b90]
	mov rdx, qword ptr [rip + pe_loader_pointer_1e9ab0]
	add rdx, rax
	mov rcx, qword ptr [rip + pe_loader_long_1e9ab8]
	sub rcx, rax
	lea r8, [rip + resolve_import_or_stub]
	mov r9, r15
	call load_pe_image
	test eax, eax
	je .L53cec
.L53cbe:
	mov edi, eax
	call get_message_by_index
	lea rsi, [rip + aS_5]
	xor r15d, r15d
	mov edi, ebx
	mov rdx, rax
	xor eax, eax
	call report_mod_not_running
	jmp .L53e29
.L53ce0:
	lea rsi, [rip + aTheLoaderFound]
	jmp .L53e1d
.L53cec:
	mov eax, 4095
	lea rcx, [rip + pe_loader_data_2a3f90]
	add eax, dword ptr [r14 + rcx + 8]
	and eax, 4294963200
	add qword ptr [rip + pe_loader_long_2a4b90], rax
.L53d09:
	mov rdi, r15
	call register_module_thread_storage
	test al, al
	je .L53e16
	mov rax, qword ptr [rbp - 56]
	inc rax
	lea rdi, [rbp - 128]
	mov r13, rax
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], r12
	mov rax, qword ptr [r15]
	mov qword ptr [rdi + 16], rax
	lea rax, [rip + pe_loader_data_2a3f90]
	mov eax, dword ptr [r14 + rax + 8]
	mov qword ptr [rdi + 24], rax
	mov qword ptr [rdi + 32], r15
	mov qword ptr [rdi + 40], 0
	mov byte ptr [rdi + 48], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 56], xmm0
	call add_loaded_module
	test al, al
	je .L53e16
	mov edi, ebx
	mov rsi, r15
	call set_mod_module
	inc dword ptr [rip + pe_loader_int_2a3f80]
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	test al, al
	je .L53e44
	lea rax, [rip + pe_loader_data_2a3f90]
	mov rsi, qword ptr [r14 + rax + 72]
	test rsi, rsi
	je .L53dc4
	mov rax, qword ptr [rsi]
	test rax, rax
	je .L53dc4
	add rsi, 8
.L53dab:
	mov rcx, qword ptr [r15]
	mov edx, 1
	xor r8d, r8d
	call rax
	mov rax, qword ptr [rsi]
	add rsi, 8
	test rax, rax
	jne .L53dab
.L53dc4:
	lea rax, [rip + pe_loader_data_2a3f90]
	lea rsi, [r14 + rax]
	add rsi, 8
	mov rax, qword ptr [rsi + 8]
	test rax, rax
	je .L53e4d
	mov rcx, qword ptr [r15]
	mov edx, 1
	xor r8d, r8d
	call rax
	mov edx, dword ptr [rsi]
	shr edx, 10
	test eax, eax
	jne .L53e52
	lea rdi, [rip + aSUKbDllmainS]
	lea rcx, [rip + aSaysNo]
	xor r15d, r15d
	mov rsi, r13
	xor eax, eax
	call write_log_line_cc1cc
	lea rsi, [rip + aItsDllmainSays]
	jmp .L53e20
.L53e16:
	lea rsi, [rip + aNoRoomForMoreM]
.L53e1d:
	xor r15d, r15d
.L53e20:
	mov edi, ebx
	xor eax, eax
	call report_mod_not_running
.L53e29:
	lea rdi, [rbp - 44]
	call leave_mod_context
	mov eax, r15d
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L53e44:
	lea rsi, [rip + aGsCannotBeSet]
	jmp .L53e1d
.L53e4d:
	mov edx, dword ptr [rsi]
	shr edx, 10
.L53e52:
	lea rdi, [rip + aSUKbDllmainS]
	lea rcx, [rip + aOk]
	mov rsi, r13
	xor eax, eax
	call write_log_line_cc1cc
	mov edi, ebx
	call mark_mod_slot_finished
	mov r15b, 1
	jmp .L53e29
	.size load_windows_dll, . - load_windows_dll
.endif

// Adds a module's thread-local data and copies it for all threads.
.ifndef FROM_C_register_module_thread_storage
	.section .text.register_module_thread_storage,"ax",@progbits
	.globl register_module_thread_storage
	.type register_module_thread_storage,@function
register_module_thread_storage:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov bl, 1
	cmp qword ptr [rdi + 64], 0
	je .L692d9
	movsxd rax, dword ptr [rip + int_35d4d8]
	cmp rax, 16
	je .L692d7
	mov r14, rdi
	lea rcx, [rip + pe_loader_data_35d4e0]
	mov qword ptr [rcx + 8*rax], rdi
	xor r12d, r12d
	lea r15, [rip + long_35d3d0]
.L6924e:
	mov rdi, qword ptr [r12 + r15]
	test rdi, rdi
	je .L6926f
	cmp byte ptr [rdi + 7836], 0
	je .L6926f
	mov esi, dword ptr [rip + int_35d4d8]
	call copy_thread_storage_for_block
	test al, al
	je .L69293
.L6926f:
	add r12, 8
	cmp r12, 256
	jne .L6924e
	mov eax, dword ptr [rip + int_35d4d8]
	lea ecx, [rax + 1]
	mov dword ptr [rip + int_35d4d8], ecx
	mov rcx, qword ptr [r14 + 64]
	mov dword ptr [rcx], eax
	jmp .L692d9
.L69293:
	movsxd rbx, dword ptr [rip + int_35d4d8]
	xor r14d, r14d
.L6929d:
	mov r12, qword ptr [r14 + r15]
	test r12, r12
	je .L692ca
	cmp byte ptr [r12 + 7836], 0
	je .L692ca
	mov rdi, qword ptr [r12 + 8*rbx + 6656]
	call free
	mov qword ptr [r12 + 8*rbx + 6656], 0
.L692ca:
	add r14, 8
	cmp r14, 256
	jne .L6929d
.L692d7:
	xor ebx, ebx
.L692d9:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size register_module_thread_storage, . - register_module_thread_storage
.endif

// Allocates one thread block's copy of a module's thread-local data.
.ifndef FROM_C_copy_thread_storage_for_block
	.section .text.copy_thread_storage_for_block,"ax",@progbits
	.globl copy_thread_storage_for_block
	.type copy_thread_storage_for_block,@function
copy_thread_storage_for_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd r12, esi
	lea rax, [rip + pe_loader_data_35d4e0]
	mov r13, qword ptr [rax + 8*r12]
	mov rax, qword ptr [r13 + 48]
	cmp rax, 67108864
	ja .L69361
	mov rcx, qword ptr [r13 + 56]
	cmp rcx, 67108864
	ja .L69361
	mov rbx, rdi
	lea rdi, [rax + rcx]
	add rdi, 16
	call malloc
	test rax, rax
	je .L69361
	mov r14, rax
	mov rsi, qword ptr [r13 + 40]
	mov r15, qword ptr [r13 + 48]
	mov rdi, rax
	mov rdx, r15
	call memcpy_import
	mov rdi, r14
	add rdi, r15
	mov rdx, qword ptr [r13 + 56]
	xor esi, esi
	call memset
	mov qword ptr [rbx + 8*r12 + 6656], r14
	mov al, 1
	jmp .L69363
.L69361:
	xor eax, eax
.L69363:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_thread_storage_for_block, . - copy_thread_storage_for_block
.endif

// Returns when no module has thread data, else calls the callbacks.
.ifndef FROM_C_call_tls_callbacks_start
	.section .text.call_tls_callbacks_start,"ax",@progbits
	.globl call_tls_callbacks_start
	.type call_tls_callbacks_start,@function
call_tls_callbacks_start:
	cmp dword ptr [rip + int_35d4d8], 0
	jle inside_6a622
	.size call_tls_callbacks_start, . - call_tls_callbacks_start
.endif

// Calls every module's thread callbacks with a reason code.
.ifndef FROM_C_call_module_tls_callbacks
	.section .text.call_module_tls_callbacks,"ax",@progbits
	.globl call_module_tls_callbacks
	.type call_module_tls_callbacks,@function
call_module_tls_callbacks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov ebx, edi
	xor r15d, r15d
	lea r12, [rip + pe_loader_data_35d4e0]
	lea r14, [rbp - 36]
.L6a5b1:
	mov rax, qword ptr [r12 + 8*r15]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	mov rdi, r14
	mov esi, eax
	mov edx, 2
	call enter_mod_context
	mov rax, qword ptr [r12 + 8*r15]
	mov rsi, qword ptr [rax + 72]
	test rsi, rsi
	je .L6a5ff
	mov rax, qword ptr [rsi]
	test rax, rax
	je .L6a5ff
	add rsi, 8
.L6a5e5:
	mov rcx, qword ptr [r12 + 8*r15]
	mov rcx, qword ptr [rcx]
	mov edx, ebx
	xor r8d, r8d
	call rax
	mov rax, qword ptr [rsi]
	add rsi, 8
	test rax, rax
	jne .L6a5e5
.L6a5ff:
	mov rdi, r14
	call leave_mod_context
	inc r15
	movsxd rax, dword ptr [rip + int_35d4d8]
	cmp r15, rax
	jl .L6a5b1
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	.globl inside_6a622
inside_6a622:
	ret
	int3
	.size call_module_tls_callbacks, . - call_module_tls_callbacks
.endif

// Finds a built-in module by name and runs its load hook.
.ifndef FROM_C_load_builtin_module_by_name
	.section .text.load_builtin_module_by_name,"ax",@progbits
	.globl load_builtin_module_by_name
	.type load_builtin_module_by_name,@function
load_builtin_module_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, 4294967295
	test rdi, rdi
	je .L6aac2
	mov r14, rdi
	xor r12d, r12d
	lea r13, [rip + pe_loader_pointer_1ea7f0]
.L6aa87:
	mov r15, qword ptr [r12 + r13]
	mov rdi, r15
	mov rsi, r14
	call find_name_in_export_table
	test rax, rax
	jne .L6aaaa
	add r12, 8
	cmp r12, 256
	jne .L6aa87
	jmp .L6aac2
.L6aaaa:
	mov rax, qword ptr [r15 + 16]
	test rax, rax
	je .L6aabd
	mov rdi, r14
	call rax
	movzx ebx, al
	jmp .L6aac2
.L6aabd:
	mov ebx, 1
.L6aac2:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_builtin_module_by_name, . - load_builtin_module_by_name
.endif

// Calls the periodic and change hooks of the built-in modules.
.ifndef FROM_C_update_builtin_modules
	.section .text.update_builtin_modules,"ax",@progbits
	.globl update_builtin_modules
	.type update_builtin_modules,@function
update_builtin_modules:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, dword ptr [rip + pe_loader_int_35e980]
	mov r14d, dword ptr [rip + int_203d58]
	cmp ebx, r14d
	je .L6aafc
	mov dword ptr [rip + pe_loader_int_35e980], r14d
	call report_memory_table_stats
.L6aafc:
	call forward_to_game_query_118d70
	test al, al
	je .L6ab32
	xor r15d, r15d
	lea r12, [rip + pe_loader_pointer_1ea7f0]
.L6ab0f:
	cmp ebx, r14d
	je .L6ab23
	mov rax, qword ptr [r15 + r12]
	mov rax, qword ptr [rax + 32]
	test rax, rax
	je .L6ab23
	call rax
.L6ab23:
	add r15, 8
	cmp r15, 256
	jne .L6ab0f
	jmp .L6ab74
.L6ab32:
	mov rbx, qword ptr [rip + pe_loader_long_1ea7e0]
	call get_frame_count
	cmp rbx, rax
	je .L6ab74
	call get_frame_count
	mov qword ptr [rip + pe_loader_long_1ea7e0], rax
	xor ebx, ebx
	lea r14, [rip + pe_loader_pointer_1ea7f0]
.L6ab58:
	mov rax, qword ptr [rbx + r14]
	mov rax, qword ptr [rax + 24]
	test rax, rax
	je .L6ab67
	call rax
.L6ab67:
	add rbx, 8
	cmp rbx, 256
	jne .L6ab58
.L6ab74:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size update_builtin_modules, . - update_builtin_modules
.endif

// Builds the export list once and returns it.
.ifndef FROM_C_get_builtin_export_list_cached
	.section .text.get_builtin_export_list_cached,"ax",@progbits
	.globl get_builtin_export_list_cached
	.type get_builtin_export_list_cached,@function
get_builtin_export_list_cached:
	cmp qword ptr [rip + pe_loader_long_35e990], 0
	jne inside_6ac13
	.size get_builtin_export_list_cached, . - get_builtin_export_list_cached
.endif

// Collects the functions of all built-in modules into one list.
.ifndef FROM_C_build_builtin_export_list
	.section .text.build_builtin_export_list,"ax",@progbits
	.globl build_builtin_export_list
	.type build_builtin_export_list,@function
build_builtin_export_list:
	push rbp
	mov rbp, rsp
	push rbx
	xor edx, edx
	lea rcx, [rip + pe_loader_pointer_1ea7f0]
	lea rax, [rip + pe_loader_data_35e9a0]
	xor esi, esi
.L6aba2:
	mov rdi, qword ptr [rsi + rcx]
	cmp qword ptr [rdi + 8], 0
	je .L6abf6
	cmp rdx, 399
	ja .L6abf6
	mov r8, rdx
	shl r8, 4
	add r8, rax
	mov r9d, 1
	xor r10d, r10d
	mov r11, rdx
.L6abcc:
	mov rbx, qword ptr [rdi]
	lea rdx, [r11 + 1]
	movups xmm0, xmmword ptr [rbx + r10]
	movups xmmword ptr [r8 + r10], xmm0
	cmp r9, qword ptr [rdi + 8]
	jae .L6abf6
	add r10, 16
	inc r9
	cmp r11, 399
	mov r11, rdx
	jb .L6abcc
.L6abf6:
	add rsi, 8
	cmp rsi, 256
	jne .L6aba2
	mov qword ptr [rip + pe_loader_long_35e988], rax
	mov qword ptr [rip + pe_loader_long_35e990], rdx
	pop rbx
	pop rbp
	.globl inside_6ac13
inside_6ac13:
	lea rax, [rip + pe_loader_long_35e988]
	ret
	.size build_builtin_export_list, . - build_builtin_export_list
.endif

// Picks a failure result for a missing function by its library and name.
.ifndef FROM_C_answer_missing_import_call
	.section .text.answer_missing_import_call,"ax",@progbits
	.globl answer_missing_import_call
	.type answer_missing_import_call,@function
answer_missing_import_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r12, rdi
	mov r13d, 2147500033
	lea rsi, [rip + pe_loader_pointer_1f3f50]
	mov rdi, rbx
	call match_name_in_prefix_table
	test al, al
	je .Lcfbde
	lea r14, [r13 + 1073725441]
	xor r15d, r15d
	cmp byte ptr [rbx], 78
	jne .Lcfd5d
	cmp byte ptr [rbx + 1], 67
	jne .Lcfd5d
.Lcfbde:
	lea rsi, [rip + aNcrypt]
	mov edx, 6
	mov rdi, rbx
	call strcasecmp
	xor r15d, r15d
	test eax, eax
	je .Lcfd48
	lea rsi, [rip + aReg]
	mov edx, 3
	mov rdi, rbx
	call strcasecmp
	mov r14d, 120
	test eax, eax
	je .Lcfd5d
	lea rsi, [rip + aShreg]
	mov edx, 5
	mov rdi, rbx
	call strcasecmp
	test eax, eax
	je .Lcfd5d
	xor r14d, r14d
	lea r13, [rip + pe_loader_pointer_1f3f70]
.Lcfc45:
	mov r15, qword ptr [r14 + r13]
	mov rdi, r15
	call strlen
	mov rdi, r12
	mov rsi, r15
	mov rdx, rax
	call strcasecmp
	test eax, eax
	je .Lcfc73
	lea rcx, [r14 + 8]
	cmp r14, 160
	mov r14, rcx
	jne .Lcfc45
.Lcfc73:
	test eax, eax
	je .Lcfd54
	xor r14d, r14d
	lea r13, [rip + pe_loader_pointer_1f4020]
.Lcfc85:
	mov r15, qword ptr [r14 + r13]
	mov rdi, r15
	call strlen
	mov rdi, rbx
	mov rsi, r15
	mov rdx, rax
	call strcasecmp
	test eax, eax
	je .Lcfcb0
	lea rcx, [r14 + 8]
	cmp r14, 72
	mov r14, rcx
	jne .Lcfc85
.Lcfcb0:
	xor r15d, r15d
	test eax, eax
	je .Lcfd57
	lea rsi, [rip + aOleaut32]
	mov rdi, r12
	call starts_with_prefix
	test al, al
	mov r14d, 120
	mov r13d, 2147500033
	je .Lcfd13
	lea rsi, [rip + aVar]
	mov rdi, rbx
	call starts_with_prefix
	test al, al
	jne .Lcfd57
	lea rsi, [rip + aLoadtypelib]
	mov rdi, rbx
	call starts_with_prefix
	test al, al
	jne .Lcfd57
	lea rsi, [rip + aDispatch]
	mov rdi, rbx
	call starts_with_prefix
	test al, al
	jne .Lcfd57
.Lcfd13:
	lea rsi, [rip + pe_loader_pointer_1f4070]
	mov rdi, r12
	call match_name_in_prefix_table
	test al, al
	je .Lcfd72
	lea rsi, [rip + aGet]
	mov rdi, rbx
	call starts_with_prefix
	mov r15d, 10045
	test al, al
	je .Lcfe72
	xor r14d, r14d
	jmp .Lcfd5d
.Lcfd48:
	add r13, 573480
	mov r14, r13
	jmp .Lcfd5d
.Lcfd54:
	xor r15d, r15d
.Lcfd57:
	mov r14d, 2147500033
.Lcfd5d:
	mov rax, r14
	mov edx, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcfd72:
	mov rdi, r12
	call match_name_in_short_list
	test al, al
	jne .Lcfd5d
	lea rsi, [rip + aWinmm]
	mov rdi, r12
	call starts_with_prefix
	test al, al
	je .Lcfe30
	lea rsi, [rip + aWave_0]
	mov rdi, rbx
	call starts_with_prefix
	mov r14d, 8
	test al, al
	jne .Lcfd5d
	lea rsi, [rip + aMidi]
	mov rdi, rbx
	call starts_with_prefix
	test al, al
	jne .Lcfd5d
	lea rsi, [rip + aJoy]
	mov rdi, rbx
	call starts_with_prefix
	test al, al
	jne .Lcfd5d
	lea rsi, [rip + aTime]
	mov rdi, rbx
	call starts_with_prefix
	test al, al
	jne .Lcfd5d
	lea rsi, [rip + aMci]
	mov rdi, rbx
	call starts_with_prefix
	test al, al
	jne .Lcfd5d
	lea rsi, [rip + aAux]
	mov rdi, rbx
	call starts_with_prefix
	test al, al
	jne .Lcfd5d
	lea rsi, [rip + aMixer]
	mov rdi, rbx
	call starts_with_prefix
	test al, al
	jne .Lcfd5d
.Lcfe30:
	mov rdi, r12
	call match_name_in_six_list
	test al, al
	je .Lcfe96
	mov rdi, rbx
	call strlen
	cmp rax, 3
	jb .Lcfeb0
	lea rdi, [rbx + rax]
	add rdi, -2
	lea rsi, [rip + aS_3]
	call strcmp
	xor r15d, r15d
	test eax, eax
	mov r14d, 40
	cmovne r14, r15
	jmp .Lcfd5d
.Lcfe72:
	lea rsi, [rip + aInet]
	mov rdi, rbx
	call starts_with_prefix
	add r13, 2147467262
	xor r14d, r14d
	test al, al
	cmove r14, r13
	jmp .Lcfd5d
.Lcfe96:
	mov rdi, rbx
	call match_name_in_pair_list
	movzx r14d, al
	neg r14
	mov r15d, 120
	jmp .Lcfd5d
.Lcfeb0:
	xor r14d, r14d
	xor r15d, r15d
	jmp .Lcfd5d
	.size answer_missing_import_call, . - answer_missing_import_call
.endif

// Tells whether a name starts with one of the listed words.
.ifndef FROM_C_match_name_in_prefix_table
	.section .text.match_name_in_prefix_table,"ax",@progbits
	.globl match_name_in_prefix_table
	.type match_name_in_prefix_table,@function
match_name_in_prefix_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14, rdi
	xor r12d, r12d
.Lcfecf:
	mov r15, qword ptr [rbx + r12]
	mov rdi, r15
	call strlen
	mov rdi, r14
	mov rsi, r15
	mov rdx, rax
	call strcasecmp
	test eax, eax
	je .Lcfefb
	lea rcx, [r12 + 8]
	cmp r12, 16
	mov r12, rcx
	jne .Lcfecf
.Lcfefb:
	test eax, eax
	sete al
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size match_name_in_prefix_table, . - match_name_in_prefix_table
.endif

// Unsure: compares a name with a prefix and reports a match.
.ifndef FROM_C_starts_with_prefix
	.section .text.starts_with_prefix,"ax",@progbits
	.globl starts_with_prefix
	.type starts_with_prefix,@function
starts_with_prefix:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, rsi
	call strlen
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rax
	call strcasecmp
	test eax, eax
	sete al
	pop rbx
	pop r14
	pop rbp
	ret
	.size starts_with_prefix, . - starts_with_prefix
.endif

// Checks a name against a short list of four prefixes.
.ifndef FROM_C_match_name_in_short_list
	.section .text.match_name_in_short_list,"ax",@progbits
	.globl match_name_in_short_list
	.type match_name_in_short_list,@function
match_name_in_short_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	xor r15d, r15d
	lea r12, [rip + pe_loader_pointer_1f4090]
.Lcff4e:
	mov r14, qword ptr [r15 + r12]
	mov rdi, r14
	call strlen
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call strcasecmp
	test eax, eax
	je .Lcff79
	lea rcx, [r15 + 8]
	cmp r15, 24
	mov r15, rcx
	jne .Lcff4e
.Lcff79:
	test eax, eax
	sete al
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size match_name_in_short_list, . - match_name_in_short_list
.endif

// Checks a name against a list of six prefixes.
.ifndef FROM_C_match_name_in_six_list
	.section .text.match_name_in_six_list,"ax",@progbits
	.globl match_name_in_six_list
	.type match_name_in_six_list,@function
match_name_in_six_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	xor r15d, r15d
	lea r12, [rip + pe_loader_pointer_1f40b0]
.Lcff9f:
	mov r14, qword ptr [r15 + r12]
	mov rdi, r14
	call strlen
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call strcasecmp
	test eax, eax
	je .Lcffca
	lea rcx, [r15 + 8]
	cmp r15, 40
	mov r15, rcx
	jne .Lcff9f
.Lcffca:
	test eax, eax
	sete al
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size match_name_in_six_list, . - match_name_in_six_list
.endif

// Checks a name against a list of two prefixes.
.ifndef FROM_C_match_name_in_pair_list
	.section .text.match_name_in_pair_list,"ax",@progbits
	.globl match_name_in_pair_list
	.type match_name_in_pair_list,@function
match_name_in_pair_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	xor r15d, r15d
	lea r12, [rip + pe_loader_pointer_1f40e0]
.Lcfff0:
	mov r14, qword ptr [r15 + r12]
	mov rdi, r14
	call strlen
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call strcasecmp
	test eax, eax
	je .Ld001b
	lea rcx, [r15 + 8]
	cmp r15, 8
	mov r15, rcx
	jne .Lcfff0
.Ld001b:
	test eax, eax
	sete al
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size match_name_in_pair_list, . - match_name_in_pair_list
.endif

// Returns a stub for a missing import and records its library and name.
.ifndef FROM_C_create_missing_import_stub
	.section .text.create_missing_import_stub,"ax",@progbits
	.globl create_missing_import_stub
	.type create_missing_import_stub,@function
create_missing_import_stub:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14, rdi
	movsxd rsi, dword ptr [rip + pe_loader_int_3d9d38]
	mov eax, esi
	test rsi, rsi
	jle .Ld00a9
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rax
	lea rax, [8*rax]
	lea r13, [rax + 2*rax]
	xor r12d, r12d
	lea r15, [rip + pe_loader_data_3d9d40]
.Ld006c:
	mov rdi, qword ptr [r12 + r15 + 8]
	mov rsi, rbx
	call strcmp
	test eax, eax
	jne .Ld008d
	mov rdi, qword ptr [r12 + r15]
	mov rsi, r14
	call strstr
	test eax, eax
	je .Ld010c
.Ld008d:
	add r12, 24
	cmp r13, r12
	jne .Ld006c
	mov rax, qword ptr [rbp - 48]
	cmp eax, 512
	mov rsi, qword ptr [rbp - 56]
	jne .Ld00a9
	xor eax, eax
	jmp .Ld0116
.Ld00a9:
	mov rdi, rax
	lea eax, [rsi + 1]
	mov dword ptr [rip + pe_loader_int_3d9d38], eax
	lea rax, [8*rsi]
	lea rcx, [rax + 2*rax]
	lea rax, [rip + pe_loader_data_3d9d40]
	mov qword ptr [rax + rcx], r14
	mov qword ptr [rax + rcx + 8], rbx
	mov qword ptr [rax + rcx + 16], 0
	lea rdx, [rip + pe_loader_data_3dcd40]
	lea rax, [rdx + rcx]
	mov byte ptr [rdx + rcx], -71
	mov byte ptr [rdx + rcx + 1], sil
	mov rbx, rdi
	mov byte ptr [rdx + rcx + 2], bh
	mov qword ptr [rdx + rcx + 3], 637468672
	lea rsi, [rip + report_missing_import_call]
	mov qword ptr [rdx + rcx + 11], rsi
	jmp .Ld0116
.Ld010c:
	lea rax, [rip + pe_loader_data_3dcd40]
	add rax, r12
.Ld0116:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_missing_import_stub, . - create_missing_import_stub
.endif

// Logs the first call of a missing function and returns a failure result.
.ifndef FROM_C_report_missing_import_call
	.section .text.report_missing_import_call,"ax",@progbits
	.globl report_missing_import_call
	.type report_missing_import_call,@function
report_missing_import_call:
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
	mov eax, ecx
	lea rbx, [rax + 2*rax]
	lea r14, [rip + pe_loader_data_3d9d40]
	cmp dword ptr [rip + long_203d40], 0
	je .Ld01b9
	mov r15, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	mov edx, dword ptr [rip + long_203d40]
	and edx, 63
	xor ecx, ecx
	cmp r15, rax
	cmove rcx, rdx
	jmp .Ld01bb
.Ld01b9:
	xor ecx, ecx
.Ld01bb:
	mov eax, 1
	shl rax, cl
	lea r15, [r14 + 8*rbx]
	mov rdx, qword ptr [r15 + 16]
	bt rdx, rcx
	jb .Ld01f4
	lea rcx, [r14 + 8*rbx]
	add rcx, 16
	or rdx, rax
	mov qword ptr [rcx], rdx
	mov rsi, qword ptr [r15]
	mov rdx, qword ptr [rcx - 8]
	lea rdi, [rip + aMissingSSTheMo]
	xor eax, eax
	call write_log_line_cc1cc
.Ld01f4:
	mov rdi, qword ptr [r15]
	mov rsi, qword ptr [r14 + 8*rbx + 8]
	call answer_missing_import_call
	mov rbx, rax
	test edx, edx
	je .Ld0217
	mov r14d, edx
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
.Ld0217:
	mov rax, rbx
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
	int3
	.size report_missing_import_call, . - report_missing_import_call
.endif

// Adds a module record to the list of at most 48.
.ifndef FROM_C_add_loaded_module
	.section .text.add_loaded_module,"ax",@progbits
	.globl add_loaded_module
	.type add_loaded_module,@function
add_loaded_module:
	movsxd rax, dword ptr [rip + int_3e0ac0]
	cmp rax, 48
	.byte 0x74,0x28
	.size add_loaded_module, . - add_loaded_module
.endif

// Copies a 72-byte record into the next slot of the module list.
.ifndef FROM_C_copy_module_record
	.section .text.copy_module_record,"ax",@progbits
	.globl copy_module_record
	.type copy_module_record,@function
copy_module_record:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea ecx, [rax + 1]
	mov dword ptr [rip + int_3e0ac0], ecx
	lea rcx, [rax + 8*rax]
	lea rdx, [rip + data_3dfd40]
	lea rdi, [rdx + 8*rcx]
	mov ecx, 9
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	pop rbp
	.globl inside_d042d
inside_d042d:
	cmp eax, 48
	setne al
	ret
	.size copy_module_record, . - copy_module_record
.endif

// Finds a loaded module by name, mapping API set and game executable names.
.ifndef FROM_C_find_loaded_module_by_name
	.section .text.find_loaded_module_by_name,"ax",@progbits
	.globl find_loaded_module_by_name
	.type find_loaded_module_by_name,@function
find_loaded_module_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	lea rsi, [rip + aApiMsWin]
	mov edx, 11
	call strcasecmp
	test eax, eax
	je .Ld0475
	lea rsi, [rip + aExtMsWin]
	mov edx, 11
	mov rdi, rbx
	call strcasecmp
	test eax, eax
	jne .Ld04b8
.Ld0475:
	lea r14, [rbx + 11]
	mov r12d, 8
	lea r13, [rip + pe_loader_pointer_1f4220]
.Ld0486:
	mov r15, qword ptr [r12 + r13 - 8]
	mov rdi, r15
	call strlen
	mov rdi, r14
	mov rsi, r15
	mov rdx, rax
	call strcasecmp
	test eax, eax
	je .Ld04b4
	add r12, 16
	cmp r12, 168
	jne .Ld0486
	jmp .Ld04b8
.Ld04b4:
	mov rbx, qword ptr [r12 + r13]
.Ld04b8:
	lea r14, [rbp - 64]
	mov rdi, rbx
	mov rsi, r14
	call get_module_base_name
	mov r15, rax
	mov eax, dword ptr [rip + int_3e0ac0]
	mov r14, qword ptr [r14]
	mov qword ptr [rbp - 48], rax
	test eax, eax
	jle .Ld0516
	lea rbx, [rip + data_3dfd40]
	lea r12, [rbp - 56]
	mov r13, qword ptr [rbp - 48]
.Ld04ea:
	mov rdi, qword ptr [rbx]
	mov rsi, r12
	call get_module_base_name
	cmp rax, r15
	jne .Ld050d
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r14
	mov rdx, r15
	call strcasecmp
	test eax, eax
	je .Ld053e
.Ld050d:
	add rbx, 72
	dec r13
	jne .Ld04ea
.Ld0516:
	mov rdi, r14
	call strlen
	cmp rax, 5
	jb .Ld053c
	lea rdi, [r14 + rax]
	add rdi, -4
	lea rsi, [rip + aExe]
	call strstr
	test eax, eax
	je .Ld0550
.Ld053c:
	xor ebx, ebx
.Ld053e:
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld0550:
	lea rsi, [rip + aGame]
	mov edx, 4
	mov rdi, r14
	call strcasecmp
	test eax, eax
	je .Ld058d
	lea rsi, [rip + aGta]
	mov edx, 3
	mov rdi, r14
	call strcasecmp
	xor ebx, ebx
	test eax, eax
	mov r15, qword ptr [rbp - 48]
	jne .Ld053e
	test r15d, r15d
	jg .Ld0596
	jmp .Ld053e
.Ld058d:
	mov r15, qword ptr [rbp - 48]
	test r15d, r15d
	jle .Ld053c
.Ld0596:
	lea rbx, [rip + data_3dfd40]
	lea r14, [rip + aGameExe]
.Ld05a4:
	mov rdi, qword ptr [rbx]
	mov rsi, r14
	call strcmp
	test eax, eax
	je .Ld053e
	add rbx, 72
	dec r15
	jne .Ld05a4
	jmp .Ld053c
	.size find_loaded_module_by_name, . - find_loaded_module_by_name
.endif

// Returns the file name part of a path and its length without extension.
.ifndef FROM_C_get_module_base_name
	.section .text.get_module_base_name,"ax",@progbits
	.globl get_module_base_name
	.type get_module_base_name,@function
get_module_base_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rax, [rdi + 1]
.Ld05ce:
	movzx ecx, byte ptr [rax - 1]
	cmp ecx, 47
	je .Ld05e2
	cmp ecx, 92
	je .Ld05e2
	test ecx, ecx
	jne .Ld05e5
	jmp .Ld05ea
.Ld05e2:
	mov rbx, rax
.Ld05e5:
	inc rax
	jmp .Ld05ce
.Ld05ea:
	mov qword ptr [rsi], rbx
	mov rdi, rbx
	mov esi, 46
	call strrchr
	test rax, rax
	je .Ld0609
	sub rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Ld0609:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp strlen
	.size get_module_base_name, . - get_module_base_name
.endif

// Returns the loaded module record that contains an address.
.ifndef FROM_C_find_module_by_address
	.section .text.find_module_by_address,"ax",@progbits
	.globl find_module_by_address
	.type find_module_by_address,@function
find_module_by_address:
	mov ecx, dword ptr [rip + int_3e0ac0]
	test ecx, ecx
	.byte 0x7e,0x25
	.size find_module_by_address, . - find_module_by_address
.endif

// Walks the module records looking for one whose range holds an address.
.ifndef FROM_C_search_module_ranges
	.section .text.search_module_ranges,"ax",@progbits
	.globl search_module_ranges
	.type search_module_ranges,@function
search_module_ranges:
	push rbp
	mov rbp, rsp
	lea rax, [rip + data_3dfd40]
.Ld062c:
	mov rdx, rdi
	sub rdx, qword ptr [rax + 16]
	cmp rdx, qword ptr [rax + 24]
	jb .Ld0644
	add rax, 72
	dec rcx
	jne .Ld062c
	xor eax, eax
.Ld0644:
	pop rbp
	ret
	.globl inside_d0646
inside_d0646:
	xor eax, eax
	ret
	.size search_module_ranges, . - search_module_ranges
.endif

// Marks the module containing an address.
.ifndef FROM_C_flag_module_at_address
	.section .text.flag_module_at_address,"ax",@progbits
	.globl flag_module_at_address
	.type flag_module_at_address,@function
flag_module_at_address:
	mov eax, dword ptr [rip + int_3e0ac0]
	test eax, eax
	.byte 0x7e,0x33
	.size flag_module_at_address, . - flag_module_at_address
.endif

// Sets the flag byte of the module whose range holds an address.
.ifndef FROM_C_set_module_flag_by_range
	.section .text.set_module_flag_by_range,"ax",@progbits
	.globl set_module_flag_by_range
	.type set_module_flag_by_range,@function
set_module_flag_by_range:
	push rbp
	mov rbp, rsp
	lea rdx, [rip + pe_loader_data_3dfd58]
	xor ecx, ecx
.Ld0660:
	mov rsi, rdi
	sub rsi, qword ptr [rdx - 8]
	cmp rsi, qword ptr [rdx]
	jb .Ld067a
	inc rcx
	add rdx, 72
	cmp rax, rcx
	jne .Ld0660
	jmp .Ld0685
.Ld067a:
	lea rax, [rip + pe_loader_data_3e0ad0]
	mov byte ptr [rcx + rax], 1
.Ld0685:
	pop rbp
	.globl inside_d0686
inside_d0686:
	ret
	.size set_module_flag_by_range, . - set_module_flag_by_range
.endif

// Tells whether the module at an address has its flag set.
.ifndef FROM_C_is_module_at_address_flagged
	.section .text.is_module_at_address_flagged,"ax",@progbits
	.globl is_module_at_address_flagged
	.type is_module_at_address_flagged,@function
is_module_at_address_flagged:
	mov edx, dword ptr [rip + int_3e0ac0]
	mov al, 1
	test edx, edx
	.byte 0x7e,0x43
	.size is_module_at_address_flagged, . - is_module_at_address_flagged
.endif

// Finds the module by address and reads its flag byte.
.ifndef FROM_C_check_module_flag_by_range
	.section .text.check_module_flag_by_range,"ax",@progbits
	.globl check_module_flag_by_range
	.type check_module_flag_by_range,@function
check_module_flag_by_range:
	push rbp
	mov rbp, rsp
	lea rsi, [rip + pe_loader_data_3dfd70]
	xor ecx, ecx
.Ld06a0:
	mov r8, rdi
	sub r8, qword ptr [rsi - 32]
	cmp r8, qword ptr [rsi - 24]
	jb .Ld06bb
	inc rcx
	add rsi, 72
	cmp rdx, rcx
	jne .Ld06a0
	jmp .Ld06d5
.Ld06bb:
	cmp qword ptr [rsi - 16], 0
	je .Ld06d5
	cmp byte ptr [rsi], 0
	jne .Ld06d5
	lea rax, [rip + pe_loader_data_3e0ad0]
	cmp byte ptr [rcx + rax], 0
	setne al
.Ld06d5:
	pop rbp
	.globl inside_d06d6
inside_d06d6:
	ret
	.size check_module_flag_by_range, . - check_module_flag_by_range
.endif

// Returns the n-th counted module record.
.ifndef FROM_C_get_loaded_mod_by_index
	.section .text.get_loaded_mod_by_index,"ax",@progbits
	.globl get_loaded_mod_by_index
	.type get_loaded_mod_by_index,@function
get_loaded_mod_by_index:
	xor eax, eax
	test edi, edi
	.byte 0x78,0x38
	mov ecx, dword ptr [rip + int_3e0ac0]
	test ecx, ecx
	.byte 0x7e,0x2e
	.size get_loaded_mod_by_index, . - get_loaded_mod_by_index
.endif

// Skips unused and built-in records to reach the n-th module.
.ifndef FROM_C_walk_to_nth_module
	.section .text.walk_to_nth_module,"ax",@progbits
	.globl walk_to_nth_module
	.type walk_to_nth_module,@function
walk_to_nth_module:
	push rbp
	mov rbp, rsp
	lea rax, [rip + data_3dfd40]
	xor edx, edx
.Ld06f4:
	cmp qword ptr [rax + 32], 0
	je .Ld0706
	cmp byte ptr [rax + 48], 0
	jne .Ld0706
	sub edi, 1
	jb .Ld0714
.Ld0706:
	inc rdx
	add rax, 72
	cmp rdx, rcx
	jb .Ld06f4
	xor eax, eax
.Ld0714:
	pop rbp
	.globl inside_d0715
inside_d0715:
	ret
	.size walk_to_nth_module, . - walk_to_nth_module
.endif

// Unsure: counts module records by asking for one index after another.
.ifndef FROM_C_count_loaded_mods
	.section .text.count_loaded_mods,"ax",@progbits
	.globl count_loaded_mods
	.type count_loaded_mods,@function
count_loaded_mods:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, 4294967295
.Ld0721:
	inc ebx
	mov edi, ebx
	call get_loaded_mod_by_index
	test rax, rax
	jne .Ld0721
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size count_loaded_mods, . - count_loaded_mods
.endif

// Looks up a function by name in one table of name and address pairs.
.ifndef FROM_C_find_name_in_export_table
	.section .text.find_name_in_export_table,"ax",@progbits
	.globl find_name_in_export_table
	.type find_name_in_export_table,@function
find_name_in_export_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, qword ptr [rdi + 8]
	test r15, r15
	je .Ld0774
	mov r14, rsi
	mov r12, qword ptr [rdi]
	add r12, 8
	xor ebx, ebx
.Ld0758:
	mov rdi, qword ptr [r12 - 8]
	mov rsi, r14
	call strcmp
	test eax, eax
	je .Ld0778
	add r12, 16
	dec r15
	jne .Ld0758
	jmp .Ld077c
.Ld0774:
	xor ebx, ebx
	jmp .Ld077c
.Ld0778:
	mov rbx, qword ptr [r12]
.Ld077c:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_name_in_export_table, . - find_name_in_export_table
.endif

// Looks up a function name in all built-in export tables, building them once.
.ifndef FROM_C_find_builtin_windows_function
	.section .text.find_builtin_windows_function,"ax",@progbits
	.globl find_builtin_windows_function
	.type find_builtin_windows_function,@function
find_builtin_windows_function:
.Ld0788:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rdi
	cmp byte ptr [rip + pe_loader_byte_3e17b8], 0
	je .Ld0899
.Ld07a9:
	xor r14d, r14d
	lea r15, [rip + pe_loader_long_3e1640]
.Ld07b3:
	mov rdi, qword ptr [r14 + r15]
	mov rsi, rbx
	call find_name_in_export_table
	test rax, rax
	jne .Ld07d4
	lea rcx, [r14 + 8]
	cmp r14, 368
	mov r14, rcx
	jne .Ld07b3
.Ld07d4:
	test rax, rax
	je .Ld07e8
.Ld07d9:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld07e8:
	lea rsi, [rbp - 112]
	mov rdi, rbx
	call make_wide_function_name
	test al, al
	je .Ld0836
	cmp byte ptr [rip + pe_loader_byte_3e1938], 0
	je .Ld0adb
.Ld0805:
	xor r14d, r14d
	lea r15, [rip + pe_loader_long_3e17c0]
	lea rbx, [rbp - 112]
.Ld0813:
	mov rdi, qword ptr [r14 + r15]
	mov rsi, rbx
	call find_name_in_export_table
	test rax, rax
	jne .Ld07d9
	lea rcx, [r14 + 8]
	cmp r14, 368
	mov r14, rcx
	jne .Ld0813
	jmp .Ld07d9
.Ld0836:
	xor r12d, r12d
	lea r13, [rip + pe_loader_pointer_1f41f0]
.Ld0840:
	mov r15, qword ptr [r12 + r13]
	mov rdi, r15
	call strlen
	mov r14, rax
	mov rdi, rbx
	mov rsi, r15
	mov rdx, rax
	call strncmp
	test eax, eax
	je .Ld0889
	add r12, 8
	cmp r12, 24
	jne .Ld0840
	mov rdi, rbx
	call resolve_runtime_name_variant
	test rax, rax
	jne .Ld07d9
	mov rdi, rbx
	call find_cpp_library_export
	jmp .Ld07d9
.Ld0889:
	add rbx, r14
	mov rdi, rbx
	call .Ld0788
	jmp .Ld07d9
.Ld0899:
	call get_fiber_export_table
	mov qword ptr [rip + pe_loader_long_3e1640], rax
	call get_direct3d_export_table
	mov qword ptr [rip + pe_loader_long_3e1648], rax
	call get_volume_export_table
	mov qword ptr [rip + pe_loader_long_3e1650], rax
	call get_locale_export_table
	mov qword ptr [rip + pe_loader_long_3e1658], rax
	call get_file_export_table
	mov qword ptr [rip + pe_loader_long_3e1660], rax
	call get_system_info_export_table
	mov qword ptr [rip + pe_loader_long_3e1668], rax
	call get_resource_export_table
	mov qword ptr [rip + pe_loader_long_3e1670], rax
	call get_synchronization_export_table
	mov qword ptr [rip + pe_loader_long_3e1678], rax
	call get_thread_pool_export_table
	mov qword ptr [rip + pe_loader_long_3e1680], rax
	call get_environment_export_table
	mov qword ptr [rip + pe_loader_long_3e1688], rax
	call get_format_message_export_table
	mov qword ptr [rip + pe_loader_long_3e1690], rax
	call get_console_export_table
	mov qword ptr [rip + pe_loader_long_3e1698], rax
	call get_file_export_table_bdaba
	mov qword ptr [rip + pe_loader_long_3e16a0], rax
	lea rax, [rip + pe_loader_pointer_1f4208]
	mov qword ptr [rip + pe_loader_long_3e16a8], rax
	call get_kernel_misc_export_table
	mov qword ptr [rip + pe_loader_long_3e16b0], rax
	call get_cpp_library_table
	mov qword ptr [rip + pe_loader_long_3e16b8], rax
	call get_thread_export_table
	mov qword ptr [rip + pe_loader_long_3e16c0], rax
	call get_crt_print_export_table
	mov qword ptr [rip + pe_loader_long_3e16c8], rax
	call get_math_export_table
	mov qword ptr [rip + pe_loader_long_3e16d0], rax
	call get_complex_export_table
	mov qword ptr [rip + pe_loader_long_3e16d8], rax
	call get_multibyte_export_table
	mov qword ptr [rip + pe_loader_long_3e16e0], rax
	call get_string_export_table
	mov qword ptr [rip + pe_loader_long_3e16e8], rax
	call get_overlapped_export_table
	mov qword ptr [rip + pe_loader_long_3e16f0], rax
	call get_stream_export_table
	mov qword ptr [rip + pe_loader_long_3e16f8], rax
	call get_cpp_runtime_export_table
	mov qword ptr [rip + pe_loader_long_3e1700], rax
	call get_c_runtime_export_table
	mov qword ptr [rip + pe_loader_long_3e1708], rax
	call get_random_export_table
	mov qword ptr [rip + pe_loader_long_3e1710], rax
	call get_locale_export_table_f1d49
	mov qword ptr [rip + pe_loader_long_3e1718], rax
	call get_window_export_table
	mov qword ptr [rip + pe_loader_long_3e1720], rax
	call get_keyboard_export_table
	mov qword ptr [rip + pe_loader_long_3e1728], rax
	call get_gdi_export_table
	mov qword ptr [rip + pe_loader_long_3e1730], rax
	call get_gdiplus_export_table
	mov qword ptr [rip + pe_loader_long_3e1738], rax
	call get_gdiplus_text_export_table
	mov qword ptr [rip + pe_loader_long_3e1740], rax
	call get_directory_export_table
	mov qword ptr [rip + pe_loader_long_3e1748], rax
	call get_resource_export_table_df5f9
	mov qword ptr [rip + pe_loader_long_3e1750], rax
	call get_format_export_table
	mov qword ptr [rip + pe_loader_long_3e1758], rax
	call get_time_locale_export_table
	mov qword ptr [rip + pe_loader_long_3e1760], rax
	call get_profile_export_table
	mov qword ptr [rip + pe_loader_long_3e1768], rax
	call get_file_mapping_export_table
	mov qword ptr [rip + pe_loader_long_3e1770], rax
	call get_bcrypt_export_table
	mov qword ptr [rip + pe_loader_long_3e1778], rax
	call get_sound_export_table
	mov qword ptr [rip + pe_loader_long_3e1780], rax
	call get_dll_export_table
	mov qword ptr [rip + pe_loader_long_3e1788], rax
	call get_gdi_text_export_table
	mov qword ptr [rip + pe_loader_long_3e1790], rax
	call get_refused_functions_export_table
	mov qword ptr [rip + pe_loader_long_3e1798], rax
	call get_ansi_export_table
	mov qword ptr [rip + pe_loader_long_3e17a0], rax
	call get_module_export_table
	mov qword ptr [rip + pe_loader_long_3e17a8], rax
	call get_time_export_table
	mov qword ptr [rip + pe_loader_long_3e17b0], rax
	mov byte ptr [rip + pe_loader_byte_3e17b8], 1
	jmp .Ld07a9
.Ld0adb:
	call get_fiber_export_table
	mov qword ptr [rip + pe_loader_long_3e17c0], rax
	call get_direct3d_export_table
	mov qword ptr [rip + pe_loader_long_3e17c8], rax
	call get_volume_export_table
	mov qword ptr [rip + pe_loader_long_3e17d0], rax
	call get_locale_export_table
	mov qword ptr [rip + pe_loader_long_3e17d8], rax
	call get_file_export_table
	mov qword ptr [rip + pe_loader_long_3e17e0], rax
	call get_system_info_export_table
	mov qword ptr [rip + pe_loader_long_3e17e8], rax
	call get_resource_export_table
	mov qword ptr [rip + pe_loader_long_3e17f0], rax
	call get_synchronization_export_table
	mov qword ptr [rip + pe_loader_long_3e17f8], rax
	call get_thread_pool_export_table
	mov qword ptr [rip + pe_loader_long_3e1800], rax
	call get_environment_export_table
	mov qword ptr [rip + pe_loader_long_3e1808], rax
	call get_format_message_export_table
	mov qword ptr [rip + pe_loader_long_3e1810], rax
	call get_console_export_table
	mov qword ptr [rip + pe_loader_long_3e1818], rax
	call get_file_export_table_bdaba
	mov qword ptr [rip + pe_loader_long_3e1820], rax
	lea rax, [rip + pe_loader_pointer_1f4208]
	mov qword ptr [rip + pe_loader_long_3e1828], rax
	call get_kernel_misc_export_table
	mov qword ptr [rip + pe_loader_long_3e1830], rax
	call get_cpp_library_table
	mov qword ptr [rip + pe_loader_long_3e1838], rax
	call get_thread_export_table
	mov qword ptr [rip + pe_loader_long_3e1840], rax
	call get_crt_print_export_table
	mov qword ptr [rip + pe_loader_long_3e1848], rax
	call get_math_export_table
	mov qword ptr [rip + pe_loader_long_3e1850], rax
	call get_complex_export_table
	mov qword ptr [rip + pe_loader_long_3e1858], rax
	call get_multibyte_export_table
	mov qword ptr [rip + pe_loader_long_3e1860], rax
	call get_string_export_table
	mov qword ptr [rip + pe_loader_long_3e1868], rax
	call get_overlapped_export_table
	mov qword ptr [rip + pe_loader_long_3e1870], rax
	call get_stream_export_table
	mov qword ptr [rip + pe_loader_long_3e1878], rax
	call get_cpp_runtime_export_table
	mov qword ptr [rip + pe_loader_long_3e1880], rax
	call get_c_runtime_export_table
	mov qword ptr [rip + pe_loader_long_3e1888], rax
	call get_random_export_table
	mov qword ptr [rip + pe_loader_long_3e1890], rax
	call get_locale_export_table_f1d49
	mov qword ptr [rip + pe_loader_long_3e1898], rax
	call get_window_export_table
	mov qword ptr [rip + pe_loader_long_3e18a0], rax
	call get_keyboard_export_table
	mov qword ptr [rip + pe_loader_long_3e18a8], rax
	call get_gdi_export_table
	mov qword ptr [rip + pe_loader_long_3e18b0], rax
	call get_gdiplus_export_table
	mov qword ptr [rip + pe_loader_long_3e18b8], rax
	call get_gdiplus_text_export_table
	mov qword ptr [rip + pe_loader_long_3e18c0], rax
	call get_directory_export_table
	mov qword ptr [rip + pe_loader_long_3e18c8], rax
	call get_resource_export_table_df5f9
	mov qword ptr [rip + pe_loader_long_3e18d0], rax
	call get_format_export_table
	mov qword ptr [rip + pe_loader_long_3e18d8], rax
	call get_time_locale_export_table
	mov qword ptr [rip + pe_loader_long_3e18e0], rax
	call get_profile_export_table
	mov qword ptr [rip + pe_loader_long_3e18e8], rax
	call get_file_mapping_export_table
	mov qword ptr [rip + pe_loader_long_3e18f0], rax
	call get_bcrypt_export_table
	mov qword ptr [rip + pe_loader_long_3e18f8], rax
	call get_sound_export_table
	mov qword ptr [rip + pe_loader_long_3e1900], rax
	call get_dll_export_table
	mov qword ptr [rip + pe_loader_long_3e1908], rax
	call get_gdi_text_export_table
	mov qword ptr [rip + pe_loader_long_3e1910], rax
	call get_refused_functions_export_table
	mov qword ptr [rip + pe_loader_long_3e1918], rax
	call get_ansi_export_table
	mov qword ptr [rip + pe_loader_long_3e1920], rax
	call get_module_export_table
	mov qword ptr [rip + pe_loader_long_3e1928], rax
	call get_time_export_table
	mov qword ptr [rip + pe_loader_long_3e1930], rax
	mov byte ptr [rip + pe_loader_byte_3e1938], 1
	jmp .Ld0805
	.size find_builtin_windows_function, . - find_builtin_windows_function
.endif

// Tells whether a library name is one the host provides itself.
.ifndef FROM_C_is_builtin_library_name
	.section .text.is_builtin_library_name,"ax",@progbits
	.globl is_builtin_library_name
	.type is_builtin_library_name,@function
is_builtin_library_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp byte ptr [rip + pe_loader_byte_3e1ab8], 0
	je .Ld0d7a
.Ld0d2f:
	xor eax, eax
	lea rcx, [rip + pe_loader_long_3e1940]
.Ld0d38:
	mov rsi, qword ptr [rax + rcx]
	mov rdx, qword ptr [rsi + 8]
	test rdx, rdx
	je .Ld0d61
	mov rsi, qword ptr [rsi]
	add rsi, 8
.Ld0d4c:
	cmp qword ptr [rsi], rbx
	je .Ld0d5c
	add rsi, 16
	dec rdx
	jne .Ld0d4c
	jmp .Ld0d61
.Ld0d5c:
	test rbx, rbx
	jne .Ld0d71
.Ld0d61:
	add rax, 8
	cmp rax, 376
	jne .Ld0d38
	xor eax, eax
	jmp .Ld0d73
.Ld0d71:
	mov al, 1
.Ld0d73:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Ld0d7a:
	call get_fiber_export_table
	mov qword ptr [rip + pe_loader_long_3e1940], rax
	call get_direct3d_export_table
	mov qword ptr [rip + pe_loader_long_3e1948], rax
	call get_volume_export_table
	mov qword ptr [rip + pe_loader_long_3e1950], rax
	call get_locale_export_table
	mov qword ptr [rip + pe_loader_long_3e1958], rax
	call get_file_export_table
	mov qword ptr [rip + pe_loader_long_3e1960], rax
	call get_system_info_export_table
	mov qword ptr [rip + pe_loader_long_3e1968], rax
	call get_resource_export_table
	mov qword ptr [rip + pe_loader_long_3e1970], rax
	call get_synchronization_export_table
	mov qword ptr [rip + pe_loader_long_3e1978], rax
	call get_thread_pool_export_table
	mov qword ptr [rip + pe_loader_long_3e1980], rax
	call get_environment_export_table
	mov qword ptr [rip + pe_loader_long_3e1988], rax
	call get_format_message_export_table
	mov qword ptr [rip + pe_loader_long_3e1990], rax
	call get_console_export_table
	mov qword ptr [rip + pe_loader_long_3e1998], rax
	call get_file_export_table_bdaba
	mov qword ptr [rip + pe_loader_long_3e19a0], rax
	lea rax, [rip + pe_loader_pointer_1f4208]
	mov qword ptr [rip + pe_loader_long_3e19a8], rax
	call get_kernel_misc_export_table
	mov qword ptr [rip + pe_loader_long_3e19b0], rax
	call get_cpp_library_table
	mov qword ptr [rip + pe_loader_long_3e19b8], rax
	call get_thread_export_table
	mov qword ptr [rip + pe_loader_long_3e19c0], rax
	call get_crt_print_export_table
	mov qword ptr [rip + pe_loader_long_3e19c8], rax
	call get_math_export_table
	mov qword ptr [rip + pe_loader_long_3e19d0], rax
	call get_complex_export_table
	mov qword ptr [rip + pe_loader_long_3e19d8], rax
	call get_multibyte_export_table
	mov qword ptr [rip + pe_loader_long_3e19e0], rax
	call get_string_export_table
	mov qword ptr [rip + pe_loader_long_3e19e8], rax
	call get_overlapped_export_table
	mov qword ptr [rip + pe_loader_long_3e19f0], rax
	call get_stream_export_table
	mov qword ptr [rip + pe_loader_long_3e19f8], rax
	call get_cpp_runtime_export_table
	mov qword ptr [rip + pe_loader_long_3e1a00], rax
	call get_c_runtime_export_table
	mov qword ptr [rip + pe_loader_long_3e1a08], rax
	call get_random_export_table
	mov qword ptr [rip + pe_loader_long_3e1a10], rax
	call get_locale_export_table_f1d49
	mov qword ptr [rip + pe_loader_long_3e1a18], rax
	call get_window_export_table
	mov qword ptr [rip + pe_loader_long_3e1a20], rax
	call get_keyboard_export_table
	mov qword ptr [rip + pe_loader_long_3e1a28], rax
	call get_gdi_export_table
	mov qword ptr [rip + pe_loader_long_3e1a30], rax
	call get_gdiplus_export_table
	mov qword ptr [rip + pe_loader_long_3e1a38], rax
	call get_gdiplus_text_export_table
	mov qword ptr [rip + pe_loader_long_3e1a40], rax
	call get_directory_export_table
	mov qword ptr [rip + pe_loader_long_3e1a48], rax
	call get_resource_export_table_df5f9
	mov qword ptr [rip + pe_loader_long_3e1a50], rax
	call get_format_export_table
	mov qword ptr [rip + pe_loader_long_3e1a58], rax
	call get_time_locale_export_table
	mov qword ptr [rip + pe_loader_long_3e1a60], rax
	call get_profile_export_table
	mov qword ptr [rip + pe_loader_long_3e1a68], rax
	call get_file_mapping_export_table
	mov qword ptr [rip + pe_loader_long_3e1a70], rax
	call get_bcrypt_export_table
	mov qword ptr [rip + pe_loader_long_3e1a78], rax
	call get_sound_export_table
	mov qword ptr [rip + pe_loader_long_3e1a80], rax
	call get_dll_export_table
	mov qword ptr [rip + pe_loader_long_3e1a88], rax
	call get_gdi_text_export_table
	mov qword ptr [rip + pe_loader_long_3e1a90], rax
	call get_refused_functions_export_table
	mov qword ptr [rip + pe_loader_long_3e1a98], rax
	call get_ansi_export_table
	mov qword ptr [rip + pe_loader_long_3e1aa0], rax
	call get_module_export_table
	mov qword ptr [rip + pe_loader_long_3e1aa8], rax
	call get_time_export_table
	mov qword ptr [rip + pe_loader_long_3e1ab0], rax
	mov byte ptr [rip + pe_loader_byte_3e1ab8], 1
	jmp .Ld0d2f
	.size is_builtin_library_name, . - is_builtin_library_name
.endif

// Logs once that a module lacks a requested function, remembered by hash.
.ifndef FROM_C_log_missing_export_once
	.section .text.log_missing_export_once,"ax",@progbits
	.globl log_missing_export_once
	.type log_missing_export_once,@function
log_missing_export_once:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	mov rsi, rdi
	mov dil, byte ptr [rdx]
	test dil, dil
	je .Ld0ff0
	lea rcx, [rdx + 1]
	mov eax, 2166136261
.Ld0fd7:
	movzx edi, dil
	xor edi, eax
	imul eax, edi, 16777619
	mov dil, byte ptr [rcx]
	inc rcx
	test dil, dil
	jne .Ld0fd7
	jmp .Ld0ff5
.Ld0ff0:
	mov eax, 2166136261
.Ld0ff5:
	movsxd rcx, dword ptr [rip + pe_loader_int_3e0d00]
	lea rdi, [rip + pe_loader_data_3e0b00]
	test rcx, rcx
	jle .Ld102b
	mov r8d, ecx
	lea r9, [4*r8]
	xor r10d, r10d
.Ld1016:
	cmp dword ptr [r10 + rdi], eax
	je .Ld1048
	add r10, 4
	cmp r9, r10
	jne .Ld1016
	cmp r8d, 127
	jg .Ld1039
.Ld102b:
	lea r8d, [rcx + 1]
	mov dword ptr [rip + pe_loader_int_3e0d00], r8d
	mov dword ptr [rdi + 4*rcx], eax
.Ld1039:
	lea rdi, [rip + aSDoesNotHaveS]
	xor eax, eax
	pop rbp
	jmp write_log_line_cc1cc
.Ld1048:
	pop rbp
	ret
	.size log_missing_export_once, . - log_missing_export_once
.endif

// Resolves an import by name or number and makes a stub when it is missing.
.ifndef FROM_C_resolve_import_or_stub
	.section .text.resolve_import_or_stub,"ax",@progbits
	.globl resolve_import_or_stub
	.type resolve_import_or_stub,@function
resolve_import_or_stub:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 56], rsi
	lea rbx, [rbp - 88]
	mov qword ptr [rbp - 64], rdi
	mov rsi, rbx
	call get_module_base_name
	mov r12, rax
	mov rax, qword ptr [rbx]
	mov qword ptr [rbp - 72], rax
	mov r15d, 1
	mov r14d, dword ptr [rip + int_3e0ac0]
.Ld1089:
	test r14d, r14d
	jle .Ld112a
	lea r13, [rip + pe_loader_data_3dfd70]
	xor ebx, ebx
.Ld109b:
	cmp byte ptr [r13], 0
	je .Ld10b3
.Ld10a2:
	inc rbx
	movsxd rax, r14d
	add r13, 72
	cmp rbx, rax
	jl .Ld109b
	jmp .Ld112a
.Ld10b3:
	test r15d, r15d
	je .Ld10c1
	cmp qword ptr [r13 - 16], 0
	jne .Ld10c8
	jmp .Ld10a2
.Ld10c1:
	cmp qword ptr [r13 - 8], 0
	je .Ld10a2
.Ld10c8:
	mov rdi, qword ptr [r13 - 48]
	lea rsi, [rbp - 80]
	call get_module_base_name
	cmp rax, r12
	jne .Ld10a2
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 72]
	mov rdx, r12
	call strcasecmp
	test eax, eax
	jne .Ld10a2
	mov rdi, qword ptr [r13 - 16]
	test rdi, rdi
	je .Ld1105
	mov rsi, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 44]
	call find_export_table_if_present
	jmp .Ld1119
.Ld1105:
	cmp qword ptr [rbp - 56], 0
	je .Ld10a2
	mov rdi, qword ptr [r13 - 8]
	mov rsi, qword ptr [rbp - 56]
	call find_name_in_export_table
.Ld1119:
	test rax, rax
	jne .Ld1173
	mov r14d, dword ptr [rip + int_3e0ac0]
	jmp .Ld10a2
.Ld112a:
	sub r15d, 1
	jae .Ld1089
	mov rbx, qword ptr [rbp - 56]
	test rbx, rbx
	jne .Ld1151
	mov rdi, qword ptr [rbp - 64]
	mov esi, dword ptr [rbp - 44]
	call find_export_by_ordinal
	mov rbx, rax
	test rax, rax
	je .Ld1182
.Ld1151:
	mov rdi, rbx
	call find_builtin_windows_function
	test rax, rax
	jne .Ld1173
	call get_builtin_export_list_cached
	mov rdi, rax
	mov rsi, rbx
	call find_name_in_export_table
	test rax, rax
	je .Ld11a6
.Ld1173:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld1182:
	lea rdi, [rip + aImportByNumber]
	mov rbx, qword ptr [rbp - 64]
	mov rsi, rbx
	mov edx, dword ptr [rbp - 44]
	xor eax, eax
	call write_log_line_cc1cc
	lea rsi, [rip + aByNumber]
	mov rdi, rbx
	jmp .Ld11ad
.Ld11a6:
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rbx
.Ld11ad:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp create_missing_import_stub
	lea rax, [rip + virtual_alloc]
	jmp inside_434d7
	lea rax, [rip + virtual_free]
	jmp inside_434d7
	lea rax, [rip + virtual_protect]
	jmp inside_434d7
	lea rax, [rip + flush_instruction_cache]
	jmp inside_434d7
	lea rax, [rip + find_module_base_of_address]
	jmp inside_434d7
	.size resolve_import_or_stub, . - resolve_import_or_stub
.endif

// Returns the handle of a module by narrow name.
.ifndef FROM_C_GetModuleHandleA
	.section .text.GetModuleHandleA,"ax",@progbits
	.globl GetModuleHandleA
	.type GetModuleHandleA,@function
GetModuleHandleA:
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
	mov rdi, rcx
	call load_or_find_module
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
	.size GetModuleHandleA, . - GetModuleHandleA
.endif

// Returns the handle of a module by wide name.
.ifndef FROM_C_GetModuleHandleW
	.section .text.GetModuleHandleW,"ax",@progbits
	.globl GetModuleHandleW
	.type GetModuleHandleW,@function
GetModuleHandleW:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 712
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
	test rcx, rcx
	je .Ld1315
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	lea rbx, [rbp - 712]
	mov edi, 65001
	xor esi, esi
	mov rdx, rcx
	mov ecx, 4294967295
	mov r8, rbx
	mov r9d, 520
	call convert_utf16_if_no_length
	test eax, eax
	jg .Ld1317
	mov byte ptr [rbp - 712], 0
	jmp .Ld1317
.Ld1315:
	xor ebx, ebx
.Ld1317:
	mov rdi, rbx
	call load_or_find_module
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
	add rsp, 712
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size GetModuleHandleW, . - GetModuleHandleW
.endif

// Returns a module handle by narrow name or address.
.ifndef FROM_C_GetModuleHandleExA
	.section .text.GetModuleHandleExA,"ax",@progbits
	.globl GetModuleHandleExA
	.type GetModuleHandleExA,@function
GetModuleHandleExA:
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
	mov edi, ecx
	mov rsi, rdx
	mov rdx, r8
	call get_module_handle_ex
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
	.size GetModuleHandleExA, . - GetModuleHandleExA
.endif

// Returns a module handle by wide name or address.
.ifndef FROM_C_GetModuleHandleExW
	.section .text.GetModuleHandleExW,"ax",@progbits
	.globl GetModuleHandleExW
	.type GetModuleHandleExW,@function
GetModuleHandleExW:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 704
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
	mov rbx, r8
	mov r14d, ecx
	test r14b, 4
	jne .Ld1497
	test rdx, rdx
	je .Ld1497
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	lea r8, [rbp - 712]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r9d, 520
	call convert_utf16_if_no_length
	test eax, eax
	jg .Ld148b
	mov byte ptr [rbp - 712], 0
.Ld148b:
	lea rsi, [rbp - 712]
	mov edi, r14d
	jmp .Ld149d
.Ld1497:
	mov edi, r14d
	mov rsi, rdx
.Ld149d:
	mov rdx, rbx
	call get_module_handle_ex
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
	add rsp, 704
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size GetModuleHandleExW, . - GetModuleHandleExW
.endif

// Loads or finds a module by narrow name.
.ifndef FROM_C_LoadLibraryA
	.section .text.LoadLibraryA,"ax",@progbits
	.globl LoadLibraryA
	.type LoadLibraryA,@function
LoadLibraryA:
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
	test rcx, rcx
	lea rdi, [rip + data_15b0c2]
	cmovne rdi, rcx
	call load_or_find_module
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
	.size LoadLibraryA, . - LoadLibraryA
.endif

// Loads or finds a module by wide name.
.ifndef FROM_C_LoadLibraryW
	.section .text.LoadLibraryW,"ax",@progbits
	.globl LoadLibraryW
	.type LoadLibraryW,@function
LoadLibraryW:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 696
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
	lea rbx, [rbp - 712]
	mov rdi, rbx
	mov rsi, rcx
	call convert_module_name_to_utf8
	mov rdi, rbx
	call load_or_find_module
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
	add rsp, 696
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size LoadLibraryW, . - LoadLibraryW
.endif

// Loads or finds a module by wide name, ignoring the flags.
.ifndef FROM_C_LoadLibraryExW
	.section .text.LoadLibraryExW,"ax",@progbits
	.globl LoadLibraryExW
	.type LoadLibraryExW,@function
LoadLibraryExW:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 696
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
	lea rbx, [rbp - 712]
	mov rdi, rbx
	mov rsi, rcx
	call convert_module_name_to_utf8
	mov rdi, rbx
	call load_or_find_module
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
	add rsp, 696
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size LoadLibraryExW, . - LoadLibraryExW
.endif

// Loads or finds a module by narrow name, ignoring the flags.
.ifndef FROM_C_LoadLibraryExA
	.section .text.LoadLibraryExA,"ax",@progbits
	.globl LoadLibraryExA
	.type LoadLibraryExA,@function
LoadLibraryExA:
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
	test rcx, rcx
	lea rdi, [rip + data_15b0c2]
	cmovne rdi, rcx
	call load_or_find_module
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
	lea rax, [rip + free_library]
	jmp inside_434d7
	lea rax, [rip + disable_thread_library_calls]
	jmp inside_434d7
	lea rax, [rip + get_proc_address]
	jmp inside_434d7
	lea rax, [rip + get_module_file_name]
	jmp inside_434d7
	lea rax, [rip + create_toolhelp_snapshot]
	jmp inside_434d7
	.size LoadLibraryExA, . - LoadLibraryExA
.endif

// Restarts a module snapshot and returns its first entry.
.ifndef FROM_C_Module32FirstW
	.section .text.Module32FirstW,"ax",@progbits
	.globl Module32FirstW
	.type Module32FirstW,@function
Module32FirstW:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov rbx, rdx
	mov r14, rcx
	mov rdi, rcx
	call look_up_handle_object
	test rax, rax
	je .Ld182c
	cmp dword ptr [rax], 1448083463
	jne .Ld182c
	mov dword ptr [rax + 24], 0
.Ld182c:
	mov rdi, r14
	mov rsi, rbx
	call fill_next_module_entry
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size Module32FirstW, . - Module32FirstW
.endif

// Returns the next entry of a module snapshot.
.ifndef FROM_C_Module32NextW
	.section .text.Module32NextW,"ax",@progbits
	.globl Module32NextW
	.type Module32NextW,@function
Module32NextW:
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
	mov rdi, rcx
	mov rsi, rdx
	call fill_next_module_entry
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
	lea rax, [rip + read_process_memory]
	jmp inside_434d7
	lea rax, [rip + write_process_memory]
	jmp inside_434d7
	lea rax, [rip + virtual_query]
	jmp inside_434d7
	lea rax, [rip + query_virtual_memory_native]
	jmp inside_434d7
	lea rax, [rip + query_working_set]
	jmp inside_434d7
	.size Module32NextW, . - Module32NextW
.endif

// Returns the base of the module that holds an address.
.ifndef FROM_C_find_module_base_of_address
	.section .text.find_module_base_of_address,"ax",@progbits
	.globl find_module_base_of_address
	.type find_module_base_of_address,@function
find_module_base_of_address:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + int_3e0ac0]
	test eax, eax
	jle .Ld1dd3
	shl rax, 3
	lea rcx, [rax + 8*rax]
	lea rdx, [rip + data_3dfd40]
	xor r8d, r8d
.Ld1db8:
	mov rax, qword ptr [r8 + rdx + 16]
	mov r9, rdi
	sub r9, rax
	cmp r9, qword ptr [r8 + rdx + 24]
	jb .Ld1dd5
	add r8, 72
	cmp rcx, r8
	jne .Ld1db8
.Ld1dd3:
	xor eax, eax
.Ld1dd5:
	mov qword ptr [rsi], rax
	pop rbp
	ret
	.size find_module_base_of_address, . - find_module_base_of_address
.endif

// Finds a module by name, loading it if needed, or creates a stand-in handle.
.ifndef FROM_C_load_or_find_module
	.section .text.load_or_find_module,"ax",@progbits
	.globl load_or_find_module
	.type load_or_find_module,@function
load_or_find_module:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	test rdi, rdi
	je .Ld1e12
	mov rdi, rbx
	call find_loaded_module_by_name
	mov r14, rax
	test rax, rax
	jne .Ld1e1e
	mov rdi, rbx
	call load_mod_by_name
	test al, al
	je .Ld1e1b
	mov rdi, rbx
	call find_loaded_module_by_name
	mov r14, rax
	jmp .Ld1e1e
.Ld1e12:
	lea r14, [rip + data_3dfd40]
	jmp .Ld1e1e
.Ld1e1b:
	xor r14d, r14d
.Ld1e1e:
	call get_current_thread_block
	xor ecx, ecx
	mov edx, 126
	test r14, r14
	cmovne edx, ecx
	mov dword ptr [rax + 7820], edx
	je .Ld1e41
	mov r14, qword ptr [r14 + 16]
	jmp .Ld1eca
.Ld1e41:
	mov dl, byte ptr [rbx]
	test dl, dl
	je .Ld1e69
	lea rcx, [rbx + 1]
	mov eax, 2166136261
.Ld1e50:
	or dl, 32
	movzx edx, dl
	xor edx, eax
	imul eax, edx, 16777619
	mov dl, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .Ld1e50
	jmp .Ld1e6e
.Ld1e69:
	mov eax, 2166136261
.Ld1e6e:
	movsxd rcx, dword ptr [rip + pe_loader_int_3e1630]
	lea rdx, [rip + pe_loader_data_3e1530]
	test rcx, rcx
	jle .Ld1eaa
	mov esi, ecx
	lea rdi, [4*rsi]
	xor r14d, r14d
	xor r8d, r8d
.Ld1e91:
	cmp dword ptr [r8 + rdx], eax
	je .Ld1eca
	add r8, 4
	cmp rdi, r8
	jne .Ld1e91
	cmp esi, 64
	jne .Ld1eaa
	xor r14d, r14d
	jmp .Ld1eca
.Ld1eaa:
	lea esi, [rcx + 1]
	mov dword ptr [rip + pe_loader_int_3e1630], esi
	mov dword ptr [rdx + 4*rcx], eax
	lea rdi, [rip + aTheModLooksFor]
	xor r14d, r14d
	mov rsi, rbx
	xor eax, eax
	call write_log_line_cc1cc
.Ld1eca:
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	ret
	.size load_or_find_module, . - load_or_find_module
.endif

// Converts a wide module name to UTF-8, empty on failure.
.ifndef FROM_C_convert_module_name_to_utf8
	.section .text.convert_module_name_to_utf8,"ax",@progbits
	.globl convert_module_name_to_utf8
	.type convert_module_name_to_utf8,@function
convert_module_name_to_utf8:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	test rsi, rsi
	je .Ld1f0b
	mov rdx, rsi
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, rbx
	mov r9d, 520
	call convert_utf16_if_no_length
	test eax, eax
	jg .Ld1f0e
.Ld1f0b:
	mov byte ptr [rbx], 0
.Ld1f0e:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size convert_module_name_to_utf8, . - convert_module_name_to_utf8
.endif

// Finds a module by name or contained address and returns its handle.
.ifndef FROM_C_get_module_handle_ex
	.section .text.get_module_handle_ex,"ax",@progbits
	.globl get_module_handle_ex
	.type get_module_handle_ex,@function
get_module_handle_ex:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	test dil, 4
	jne .Ld1f3d
	test rsi, rsi
	jne .Ld1fd7
	lea rax, [rip + data_3dfd40]
	jmp .Ld1fe4
.Ld1f3d:
	mov ecx, dword ptr [rip + int_3e0ac0]
	test ecx, ecx
	jle .Ld1fc4
	lea rax, [rip + data_3dfd40]
	mov rdx, rcx
.Ld1f51:
	mov rdi, rsi
	sub rdi, qword ptr [rax + 16]
	cmp rdi, qword ptr [rax + 24]
	jb .Ld1fe4
	add rax, 72
	dec rdx
	jne .Ld1f51
	xor eax, eax
	lea rdx, [rip + data_3dfd40]
.Ld1f74:
	lea rdi, [rax + 8*rax]
	mov r9, qword ptr [rdx + 8*rdi + 40]
	test r9, r9
	je .Ld1fbc
	mov r8, qword ptr [r9 + 8]
	test r8, r8
	je .Ld1fbc
	mov r9, qword ptr [r9]
	cmp qword ptr [r9 + 8], rsi
	je .Ld201b
	add r9, 24
	lea r10, [r8 - 1]
	xor r11d, r11d
.Ld1fa3:
	cmp r10, r11
	je .Ld1fbc
	lea r14, [r9 + 16]
	inc r11
	cmp qword ptr [r9], rsi
	mov r9, r14
	jne .Ld1fa3
	cmp r11, r8
	jb .Ld201b
.Ld1fbc:
	inc rax
	cmp rax, rcx
	jne .Ld1f74
.Ld1fc4:
	mov rdi, rsi
	call is_builtin_library_name
	test al, al
	je .Ld1ff3
	lea rsi, [rip + aKernel32Dll]
.Ld1fd7:
	mov rdi, rsi
	call find_loaded_module_by_name
	test rax, rax
	je .Ld1ff3
.Ld1fe4:
	mov rax, qword ptr [rax + 16]
	xor r15d, r15d
	mov r14d, 1
	jmp .Ld1ffe
.Ld1ff3:
	mov r15d, 126
	xor eax, eax
	xor r14d, r14d
.Ld1ffe:
	mov qword ptr [rbx], rax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r15d
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Ld201b:
	lea rax, [rdx + 8*rdi]
	jmp .Ld1fe4
	.size get_module_handle_ex, . - get_module_handle_ex
.endif

// Stub that returns true.
.ifndef FROM_C_free_library
	.section .text.free_library,"ax",@progbits
	.globl free_library
	.type free_library,@function
free_library:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size free_library, . - free_library
.endif

// Second stub that returns true.
.ifndef FROM_C_disable_thread_library_calls
	.section .text.disable_thread_library_calls,"ax",@progbits
	.globl disable_thread_library_calls
	.type disable_thread_library_calls,@function
disable_thread_library_calls:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size disable_thread_library_calls, . - disable_thread_library_calls
.endif

// GetProcAddress: finds an export of a loaded or built-in module by name or number.
.ifndef FROM_C_get_proc_address
	.section .text.get_proc_address,"ax",@progbits
	.globl get_proc_address
	.type get_proc_address,@function
get_proc_address:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [rip + int_3e0ac0]
	mov r13d, 127
	test eax, eax
	jle .Ld2090
	mov rbx, rsi
	shl rax, 3
	lea rax, [rax + 8*rax]
	xor r14d, r14d
	lea r15, [rip + data_3dfd40]
	xor r12d, r12d
.Ld206d:
	mov rcx, rdi
	sub rcx, qword ptr [r12 + r15 + 16]
	cmp rcx, qword ptr [r12 + r15 + 24]
	jb .Ld2087
	add r12, 72
	cmp rax, r12
	jne .Ld206d
	jmp .Ld2093
.Ld2087:
	cmp rbx, 65536
	jae .Ld20b1
.Ld2090:
	xor r14d, r14d
.Ld2093:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r13d
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld20b1:
	cmp byte ptr [r12 + r15 + 48], 0
	je .Ld20c3
	mov rdi, rbx
	call find_builtin_windows_function
	jmp .Ld20eb
.Ld20c3:
	mov rdi, qword ptr [r12 + r15 + 32]
	test rdi, rdi
	je .Ld20d9
	mov rsi, rbx
	xor edx, edx
	call find_export_table_if_present
	jmp .Ld20eb
.Ld20d9:
	mov rdi, qword ptr [r12 + r15 + 40]
	test rdi, rdi
	je .Ld210d
	mov rsi, rbx
	call find_name_in_export_table
.Ld20eb:
	mov r14, rax
	xor r13d, r13d
	test rax, rax
	jne .Ld2093
.Ld20f6:
	mov rdi, qword ptr [r12 + r15]
	mov rsi, rbx
	call log_missing_export_once
	xor r14d, r14d
	mov r13d, 127
	jmp .Ld2093
.Ld210d:
	mov rdi, qword ptr [r12 + r15 + 56]
	test rdi, rdi
	je .Ld20f6
	mov rsi, qword ptr [r12 + r15 + 64]
	mov rdx, rbx
	call has_pe_thread_local_data
	test al, al
	je .Ld20f6
	mov rdi, qword ptr [r12 + r15]
	mov rsi, rbx
	call create_missing_import_stub
	jmp .Ld20eb
	.size get_proc_address, . - get_proc_address
.endif

// Builds the Windows-style path of a module.
.ifndef FROM_C_get_module_file_name
	.section .text.get_module_file_name,"ax",@progbits
	.globl get_module_file_name
	.type get_module_file_name,@function
get_module_file_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 272
	mov ebx, edx
	mov r14, rsi
	test rdi, rdi
	je .Ld2181
	mov eax, dword ptr [rip + int_3e0ac0]
	test eax, eax
	jle .Ld21fa
	lea r12, [rip + data_3dfd40]
.Ld2167:
	mov rcx, rdi
	sub rcx, qword ptr [r12 + 16]
	cmp rcx, qword ptr [r12 + 24]
	jb .Ld2188
	add r12, 72
	dec rax
	jne .Ld2167
	jmp .Ld21fa
.Ld2181:
	lea r12, [rip + data_3dfd40]
.Ld2188:
	test ebx, ebx
	je .Ld21fa
	cmp byte ptr [r12 + 48], 0
	lea rax, [rip + aCGoodloader_5]
	lea rsi, [rip + aCWindowsSystem]
	cmove rsi, rax
	lea r15, [rbp - 304]
	mov rdi, r15
	call copy_string_bounded_import
	mov rsi, qword ptr [r12 + 8]
	mov rdi, r15
	call import_thunk_libc_2e8
	mov cl, byte ptr [r15]
	xor eax, eax
	test cl, cl
	je .Ld220d
	cmp ebx, 1
	je .Ld220d
	mov edx, ebx
	xor esi, esi
.Ld21d2:
	movsx ecx, cl
	mov word ptr [r14 + 2*rsi], cx
	mov cl, byte ptr [rbp + rsi - 303]
	lea r15, [rsi + 1]
	test cl, cl
	je .Ld21f5
	add rsi, 2
	cmp rsi, rdx
	mov rsi, r15
	jb .Ld21d2
.Ld21f5:
	mov r12d, r15d
	jmp .Ld2213
.Ld21fa:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor ebx, ebx
	jmp .Ld223f
.Ld220d:
	xor r15d, r15d
	xor r12d, r12d
.Ld2213:
	mov word ptr [r14 + 2*r15], 0
	test cl, cl
	mov r14d, 122
	cmove r14d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	cmp byte ptr [rbp + r15 - 304], 0
	cmove ebx, r12d
.Ld223f:
	mov eax, ebx
	add rsp, 272
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_module_file_name, . - get_module_file_name
.endif

// Fills a module entry structure from the next module record.
.ifndef FROM_C_fill_next_module_entry
	.section .text.fill_next_module_entry,"ax",@progbits
	.globl fill_next_module_entry
	.type fill_next_module_entry,@function
fill_next_module_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 272
	mov rbx, rsi
	call look_up_handle_object
	test rax, rax
	je .Ld23c6
	cmp dword ptr [rax], 1448083463
	jne .Ld23c6
	movsxd rcx, dword ptr [rax + 24]
	cmp ecx, dword ptr [rip + int_3e0ac0]
	jge .Ld23c6
	lea edx, [rcx + 1]
	mov dword ptr [rax + 24], edx
	lea r15, [rcx + 8*rcx]
	lea r12, [rip + data_3dfd40]
	cmp byte ptr [r12 + 8*r15 + 48], 0
	lea rax, [rip + aCGoodloader_5]
	lea rsi, [rip + aCWindowsSystem]
	cmove rsi, rax
	lea r14, [rbp - 304]
	mov rdi, r14
	call copy_string_bounded_import
	mov rsi, qword ptr [r12 + 8*r15 + 8]
	mov rdi, r14
	call import_thunk_libc_2e8
	mov edx, 1080
	mov rdi, rbx
	xor esi, esi
	call memset
	mov dword ptr [rbx], 1080
	mov dword ptr [rbx + 8], 1
	mov rax, qword ptr [r12 + 8*r15 + 16]
	mov qword ptr [rbx + 24], rax
	mov qword ptr [rbx + 40], rax
	mov eax, dword ptr [r12 + 8*r15 + 24]
	mov dword ptr [rbx + 32], eax
	mov rax, qword ptr [r12 + 8*r15]
	mov cl, byte ptr [rax]
	test cl, cl
	je .Ld239a
	xor edx, edx
.Ld2387:
	movsx ecx, cl
	mov word ptr [rbx + 2*rdx + 48], cx
	mov cl, byte ptr [rax + rdx + 1]
	inc rdx
	test cl, cl
	jne .Ld2387
.Ld239a:
	mov al, byte ptr [rbp - 304]
	test al, al
	je .Ld23bf
	xor ecx, ecx
.Ld23a6:
	movsx eax, al
	mov word ptr [rbx + 2*rcx + 560], ax
	mov al, byte ptr [rbp + rcx - 303]
	inc rcx
	test al, al
	jne .Ld23a6
.Ld23bf:
	mov eax, 1
	jmp .Ld23d7
.Ld23c6:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 18
	xor eax, eax
.Ld23d7:
	add rsp, 272
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_next_module_entry, . - fill_next_module_entry
.endif

// Unsure: zeroes a 16-byte field in each of the 48 module records.
.ifndef FROM_C_clear_module_extra_fields
	.section .text.clear_module_extra_fields,"ax",@progbits
	.globl clear_module_extra_fields
	.type clear_module_extra_fields,@function
clear_module_extra_fields:
	push rbp
	mov rbp, rsp
	mov eax, 56
	lea rcx, [rip + data_3dfd40]
	xorps xmm0, xmm0
.Ld28fc:
	movups xmmword ptr [rax + rcx], xmm0
	add rax, 72
	cmp rax, 3512
	jne .Ld28fc
	pop rbp
	ret
	.size clear_module_extra_fields, . - clear_module_extra_fields
.endif

// Builds the device-style path of the module at an address.
.ifndef FROM_C_build_device_path_of_module
	.section .text.build_device_path_of_module,"ax",@progbits
	.globl build_device_path_of_module
	.type build_device_path_of_module,@function
build_device_path_of_module:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, ecx
	mov r14, rdx
	mov rdi, rsi
	call find_module_by_address
	test r14, r14
	je .Ld30c3
	test rax, rax
	je .Ld30c3
	cmp byte ptr [rax + 48], 0
	lea rcx, [rip + aDeviceHarddisk]
	lea rdi, [rip + aDeviceHarddisk_0]
	cmove rdi, rcx
	mov rsi, qword ptr [rax + 8]
	mov rdx, r14
	mov ecx, ebx
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x22,0x00,0x00,0x00
.Ld30c3:
	test rax, rax
	mov eax, 87
	mov ebx, 998
	cmovne ebx, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_d30e5
inside_d30e5:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 24], rdi
	mov qword ptr [rbp - 16], rsi
	mov eax, ecx
	xor ebx, ebx
	xor esi, esi
.Ld30fc:
	mov rdi, qword ptr [rbp + rsi - 24]
	mov r8b, byte ptr [rdi]
	test r8b, r8b
	je .Ld3140
	lea r9d, [rbx + 1]
	cmp r9d, ecx
	jae .Ld3140
	mov r9d, r9d
	inc r9
	inc rdi
.Ld311b:
	movzx r8d, r8b
	mov r10d, ebx
	mov word ptr [rdx + 2*r10], r8w
	mov r8b, byte ptr [rdi]
	inc ebx
	test r8b, r8b
	je .Ld3140
	lea r10, [r9 + 1]
	inc rdi
	cmp r9, rax
	mov r9, r10
	jb .Ld311b
.Ld3140:
	add rsi, 8
	cmp rsi, 16
	jne .Ld30fc
	test ecx, ecx
	je .Ld3156
	mov eax, ebx
	mov word ptr [rdx + 2*rax], 0
.Ld3156:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size build_device_path_of_module, . - build_device_path_of_module
.endif

// Returns the file name of the module mapped at an address.
.ifndef FROM_C_get_mapped_file_name
	.section .text.get_mapped_file_name,"ax",@progbits
	.globl get_mapped_file_name
	.type get_mapped_file_name,@function
get_mapped_file_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, ecx
	mov r14, rdx
	mov r15, rsi
	cmp byte ptr [rip + pe_loader_byte_3e1ad8], 1
	jne .Ld31e0
	mov rdi, qword ptr [rip + pe_loader_long_3e1ad0]
.Ld3190:
	test r15, r15
	cmovne rdi, r15
	call find_module_by_address
	test r14, r14
	je .Ld31c4
	test rax, rax
	je .Ld31c4
	mov rsi, qword ptr [rax]
	lea rdi, [rip + data_15b0c2]
	mov rdx, r14
	mov ecx, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp inside_d30e5
.Ld31c4:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Ld31e0:
	call get_game_image_base
	mov rdi, rax
	mov qword ptr [rip + pe_loader_long_3e1ad0], rax
	mov byte ptr [rip + pe_loader_byte_3e1ad8], 1
	jmp .Ld3190
	.size get_mapped_file_name, . - get_mapped_file_name
.endif

// Process variant that forwards to GetModuleFileNameW.
.ifndef FROM_C_get_module_file_name_ex
	.section .text.get_module_file_name_ex,"ax",@progbits
	.globl get_module_file_name_ex
	.type get_module_file_name_ex,@function
get_module_file_name_ex:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov ebx, ecx
	mov r14, rdx
	mov r15, rsi
	cmp byte ptr [rip + pe_loader_byte_3e1ae8], 1
	jne .Ld3233
	mov rax, qword ptr [rip + pe_loader_long_3e1ae0]
.Ld321d:
	mov rcx, r15
	mov rdx, r14
	mov r8d, ebx
	call rax
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Ld3233:
	lea rdi, [rip + aGetmodulefilen]
	call find_builtin_windows_function
	mov qword ptr [rip + pe_loader_long_3e1ae0], rax
	mov byte ptr [rip + pe_loader_byte_3e1ae8], 1
	jmp .Ld321d
	.size get_module_file_name_ex, . - get_module_file_name_ex
.endif

// Returns base, size and entry point of a module.
.ifndef FROM_C_get_module_information
	.section .text.get_module_information,"ax",@progbits
	.globl get_module_information
	.type get_module_information,@function
get_module_information:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, ecx
	mov rbx, rdx
	mov rdi, rsi
	call find_module_by_address
	test rbx, rbx
	je .Ld32a6
	cmp r14d, 24
	jb .Ld32a6
	test rax, rax
	je .Ld32a6
	mov rcx, qword ptr [rax + 16]
	mov edx, dword ptr [rax + 24]
	mov rsi, qword ptr [rax + 32]
	mov rax, rcx
	test rsi, rsi
	je .Ld328b
	mov rax, qword ptr [rsi + 16]
.Ld328b:
	mov qword ptr [rbx], rcx
	mov dword ptr [rbx + 8], edx
	mov dword ptr [rbx + 12], 0
	mov qword ptr [rbx + 16], rax
	mov ebx, 1
	xor r14d, r14d
	jmp .Ld32ba
.Ld32a6:
	test rax, rax
	mov eax, 6
	mov r14d, 122
	cmove r14d, eax
	xor ebx, ebx
.Ld32ba:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_module_information, . - get_module_information
.endif

// Looks up a function for a library and import number in a table.
.ifndef FROM_C_find_export_by_ordinal
	.section .text.find_export_by_ordinal,"ax",@progbits
	.globl find_export_by_ordinal
	.type find_export_by_ordinal,@function
find_export_by_ordinal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, esi
	mov r15, rdi
	mov r13d, 16
	lea rbx, [rip + pe_loader_pointer_1f62a0]
.Ldaf1b:
	movzx eax, word ptr [r13 + rbx - 8]
	cmp eax, r14d
	jne .Ldaf45
	mov r12, qword ptr [r13 + rbx - 16]
	mov rdi, r12
	call strlen
	mov rdi, r15
	mov rsi, r12
	mov rdx, rax
	call strcasecmp
	test eax, eax
	je .Ldaf56
.Ldaf45:
	add r13, 24
	cmp r13, 928
	jne .Ldaf1b
	xor eax, eax
	jmp .Ldaf5b
.Ldaf56:
	mov rax, qword ptr [r13 + rbx]
.Ldaf5b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_export_by_ordinal, . - find_export_by_ordinal
.endif

// Looks up a resource by type, name and language in a loaded file.
.ifndef FROM_C_find_resource_in_image
	.section .text.find_resource_in_image,"ax",@progbits
	.globl find_resource_in_image
	.type find_resource_in_image,@function
find_resource_in_image:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, r9
	mov r14d, r8d
	mov r15, rcx
	mov r12, rdx
	mov dword ptr [rbp - 44], 0
	lea rdx, [rbp - 88]
	call locate_resource_directory
	test al, al
	je .Lddf80
	lea rdi, [rbp - 88]
	lea rcx, [rbp - 44]
	xor esi, esi
	mov rdx, r12
	call find_resource_directory_entry
	test al, al
	je .Lddea0
	mov esi, dword ptr [rbp - 44]
	test esi, esi
	js .Lddeab
.Lddea0:
	mov dword ptr [rbx], 1813
	jmp .Lddf86
.Lddeab:
	and esi, 2147483647
	lea rdi, [rbp - 88]
	lea rcx, [rbp - 44]
	mov rdx, r15
	call find_resource_directory_entry
	test al, al
	je .Lddece
	mov r15d, dword ptr [rbp - 44]
	test r15d, r15d
	js .Ldded9
.Lddece:
	mov dword ptr [rbx], 1814
	jmp .Lddf86
.Ldded9:
	and r15d, 2147483647
	mov word ptr [rbp - 50], r14w
	mov dword ptr [rbp - 48], 67698688
	xor r12d, r12d
	lea r13, [rbp - 44]
.Lddef3:
	movzx edx, word ptr [rbp + r12 - 50]
	lea rdi, [rbp - 88]
	mov esi, r15d
	mov rcx, r13
	call find_resource_directory_entry
	test r14w, r14w
	jne .Lddf1e
	test al, al
	jne .Lddf1e
	add r12, 2
	cmp r12, 6
	jne .Lddef3
	jmp .Lddf27
.Lddf1e:
	test al, al
	je .Lddf27
	mov eax, dword ptr [rbp - 44]
	jmp .Lddf6d
.Lddf27:
	mov rdx, qword ptr [rbp - 64]
	lea rax, [rdx - 16]
	cmp rax, r15
	jb .Lddf56
	mov rax, qword ptr [rbp - 80]
	movzx esi, word ptr [rax + r15 + 12]
	movzx ecx, word ptr [rax + r15 + 14]
	add ecx, esi
	sub rdx, r15
	add rdx, -16
	shr rdx, 3
	cmp rdx, rcx
	jae .Lddf5e
.Lddf56:
	mov dword ptr [rbx], 1815
	jmp .Lddf86
.Lddf5e:
	test r14w, r14w
	jne .Lddf56
	test ecx, ecx
	je .Lddf56
	mov eax, dword ptr [rax + r15 + 20]
.Lddf6d:
	test eax, eax
	js .Lddf80
	mov eax, eax
	mov rcx, qword ptr [rbp - 64]
	add rcx, -16
	cmp rcx, rax
	jae .Lddf97
.Lddf80:
	mov dword ptr [rbx], 1812
.Lddf86:
	xor eax, eax
.Lddf88:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lddf97:
	add rax, qword ptr [rbp - 80]
	jmp .Lddf88
	.size find_resource_in_image, . - find_resource_in_image
.endif

// Checks a PE image and finds its resource directory.
.ifndef FROM_C_locate_resource_directory
	.section .text.locate_resource_directory,"ax",@progbits
	.globl locate_resource_directory
	.type locate_resource_directory,@function
locate_resource_directory:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .Lde018
	cmp rsi, 64
	jb .Lde018
	movzx eax, word ptr [rdi]
	cmp eax, 23117
	jne .Lde016
	mov ecx, dword ptr [rdi + 60]
	xor eax, eax
	mov r8, rsi
	sub r8, rcx
	jb .Lde018
	cmp r8, 160
	jb .Lde018
	cmp dword ptr [rdi + rcx + 132], 3
	jb .Lde016
	mov r8d, dword ptr [rdi + rcx + 152]
	test r8, r8
	je .Lde016
	mov r9, rsi
	sub r9, r8
	jbe .Lde016
	mov ecx, dword ptr [rdi + rcx + 156]
	xor eax, eax
	cmp ecx, 16
	jb .Lde018
	cmp r9, rcx
	jb .Lde018
	add r8, rdi
	mov qword ptr [rdx], rdi
	mov qword ptr [rdx + 8], r8
	mov qword ptr [rdx + 16], rsi
	mov qword ptr [rdx + 24], rcx
	mov al, 1
	jmp .Lde018
.Lde016:
	xor eax, eax
.Lde018:
	pop rbp
	ret
	.size locate_resource_directory, . - locate_resource_directory
.endif

// Finds an entry by name or number in a resource directory.
.ifndef FROM_C_find_resource_directory_entry
	.section .text.find_resource_directory_entry,"ax",@progbits
	.globl find_resource_directory_entry
	.type find_resource_directory_entry,@function
find_resource_directory_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov eax, esi
	mov rsi, qword ptr [rdi + 24]
	lea r8, [rsi - 16]
	cmp r8, rax
	jae .Lde03e
	xor r10d, r10d
	xor r8d, r8d
	jmp .Lde073
.Lde03e:
	mov r8, qword ptr [rdi + 8]
	lea r9, [r8 + rax]
	add r9, 16
	movzx r8d, word ptr [r9 - 4]
	movzx r10d, word ptr [r9 - 2]
	add r10d, r8d
	mov r11, rsi
	sub r11, rax
	add r11, -16
	shr r11, 3
	xor r8d, r8d
	cmp r11, r10
	cmovb r10d, r8d
	cmovae r8, r9
.Lde073:
	mov r9, rdx
	cmp rdx, 65536
	jb .Lde0cf
	cmp word ptr [rdx], 35
	mov r9, rdx
	jne .Lde0cf
	movzx r11d, word ptr [rdx + 2]
	cmp r11w, 48
	jb .Lde0cc
	lea rax, [rdx + 4]
	xor r9d, r9d
.Lde09b:
	cmp r11w, 57
	ja .Lde0cf
	cmp r9, 65535
	ja .Lde0cf
	lea r9, [r9 + 4*r9]
	movzx r11d, r11w
	add r11d, -48
	lea r9, [r11 + 2*r9]
	movzx r11d, word ptr [rax]
	add rax, 2
	cmp r11w, 47
	ja .Lde09b
	jmp .Lde0cf
.Lde0cc:
	xor r9d, r9d
.Lde0cf:
	xor eax, eax
	test r8, r8
	je .Lde1b1
	test r10d, r10d
	je .Lde1b1
	mov qword ptr [rbp - 56], rcx
	add rsi, -2
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rbp - 48], rax
	mov edi, r10d
	xor r10d, r10d
.Lde0f9:
	mov r11, qword ptr [r8 + 8*r10]
	cmp r9, 65535
	ja .Lde117
	mov ebx, r11d
	cmp rbx, r9
	jne .Lde194
	jmp .Lde1a4
.Lde117:
	test r11d, r11d
	jns .Lde194
	mov ebx, r11d
	and ebx, 2147483647
	mov r15, rsi
	sub r15, rbx
	jb .Lde194
	mov rax, qword ptr [rbp - 48]
	movzx r14d, word ptr [rax + rbx]
	lea r12d, [r14 + r14]
	cmp r15, r12
	jb .Lde194
	test r14, r14
	je .Lde18c
	add rbx, qword ptr [rbp - 48]
	xor r15d, r15d
.Lde14b:
	movzx r12d, word ptr [rdx + 2*r15]
	test r12w, r12w
	je .Lde194
	movzx r13d, word ptr [rbx + 2*r15 + 2]
	lea eax, [r13 - 97]
	lea ecx, [r13 - 32]
	cmp ax, 26
	cmovae ecx, r13d
	lea eax, [r12 - 97]
	lea r13d, [r12 - 32]
	cmp ax, 26
	cmovae r13d, r12d
	cmp cx, r13w
	jne .Lde194
	inc r15
	cmp r14, r15
	jne .Lde14b
.Lde18c:
	cmp word ptr [rdx + 2*r14], 0
	je .Lde1a4
.Lde194:
	inc r10
	cmp r10, rdi
	jb .Lde0f9
	xor eax, eax
	jmp .Lde1b1
.Lde1a4:
	shr r11, 32
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rax], r11d
	mov al, 1
.Lde1b1:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_resource_directory_entry, . - find_resource_directory_entry
.endif

// Returns the table of exported resource functions.
.ifndef FROM_C_get_resource_export_table
	.section .text.get_resource_export_table,"ax",@progbits
	.globl get_resource_export_table
	.type get_resource_export_table,@function
get_resource_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + pe_loader_pointer_1f71d0]
	pop rbp
	ret
	int3
	lea rax, [rip + find_resource_wide]
	jmp inside_434d7
	lea rax, [rip + find_resource_ansi]
	jmp inside_434d7
	.size get_resource_export_table, . - get_resource_export_table
.endif

// Finds a resource by wide type, name and language.
.ifndef FROM_C_FindResourceExW
	.section .text.FindResourceExW,"ax",@progbits
	.globl FindResourceExW
	.type FindResourceExW,@function
FindResourceExW:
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
	movzx eax, r9w
	mov rdi, rcx
	mov rsi, rdx
	mov rdx, r8
	mov ecx, eax
	call find_module_resource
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
	.size FindResourceExW, . - FindResourceExW
.endif

// Finds a resource by narrow type, name and language.
.ifndef FROM_C_FindResourceExA
	.section .text.FindResourceExA,"ax",@progbits
	.globl FindResourceExA
	.type FindResourceExA,@function
FindResourceExA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 1208
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	mov ebx, r9d
	mov r14, r8
	mov r15, rcx
	lea r12, [rbp - 1264]
	mov rdi, r12
	mov rsi, rdx
	call convert_resource_name
	mov r12, qword ptr [r12 + 512]
	lea r13, [rbp - 744]
	mov rdi, r13
	mov rsi, r14
	call convert_resource_name
	mov rdx, qword ptr [r13 + 512]
	movzx ecx, bx
	mov rdi, r15
	mov rsi, r12
	call find_module_resource
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 1208
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	lea rax, [rip + load_resource]
	jmp inside_434d7
	lea rax, [rip + lock_resource]
	jmp inside_434d7
	lea rax, [rip + get_resource_size]
	jmp inside_434d7
	lea rax, [rip + free_resource]
	jmp inside_434d7
	lea rax, [rip + load_string_wide]
	jmp inside_434d7
	lea rax, [rip + load_string_ansi]
	jmp inside_434d7
	lea rax, [rip + find_string_ordinal]
	jmp inside_434d7
	lea rax, [rip + EnumResourceTypesW]
	jmp inside_434d7
	lea rax, [rip + EnumResourceTypesA]
	jmp inside_434d7
	lea rax, [rip + EnumResourceNamesW]
	jmp inside_434d7
	lea rax, [rip + EnumResourceNamesA]
	jmp inside_434d7
	lea rax, [rip + EnumResourceLanguagesW]
	jmp inside_434d7
	lea rax, [rip + EnumResourceLanguagesA]
	jmp inside_434d7
	.size FindResourceExA, . - FindResourceExA
.endif

// FindResourceW: looks up a resource with neutral language.
.ifndef FROM_C_find_resource_wide
	.section .text.find_resource_wide,"ax",@progbits
	.globl find_resource_wide
	.type find_resource_wide,@function
find_resource_wide:
	push rbp
	mov rbp, rsp
	mov rax, rsi
	mov rsi, rdx
	mov rdx, rax
	xor ecx, ecx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size find_resource_wide, . - find_resource_wide
.endif

// Finds a resource in the module with the given handle and sets the error.
.ifndef FROM_C_find_module_resource
	.section .text.find_module_resource,"ax",@progbits
	.globl find_module_resource
	.type find_module_resource,@function
find_module_resource:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, ecx
	mov rbx, rdx
	mov r14, rsi
	mov r12, rdi
	call find_module_by_address
	test rax, rax
	je .Lde453
	cmp qword ptr [rax + 16], r12
	je .Lde482
.Lde453:
	mov eax, 1812
	xor ebx, ebx
.Lde45a:
	xor r14d, r14d
	test rbx, rbx
	cmove r14d, eax
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lde482:
	cmp qword ptr [rax + 32], 0
	je .Lde453
	lea r13, [rbp - 44]
	mov dword ptr [r13], 1812
	mov rsi, qword ptr [rax + 24]
	movzx r8d, r15w
	mov rdi, r12
	mov rdx, r14
	mov rcx, rbx
	mov r9, r13
	call find_resource_in_image
	mov rbx, rax
	mov eax, dword ptr [r13]
	jmp .Lde45a
	.size find_module_resource, . - find_module_resource
.endif

// FindResourceA: converts the names and looks up the resource.
.ifndef FROM_C_find_resource_ansi
	.section .text.find_resource_ansi,"ax",@progbits
	.globl find_resource_ansi
	.type find_resource_ansi,@function
find_resource_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 1040
	mov rbx, rsi
	mov r14, rdi
	lea r15, [rbp - 1072]
	mov rdi, r15
	mov rsi, rdx
	call convert_resource_name
	mov r15, qword ptr [r15 + 512]
	lea r12, [rbp - 552]
	mov rdi, r12
	mov rsi, rbx
	call convert_resource_name
	mov rdx, qword ptr [r12 + 512]
	mov rdi, r14
	mov rsi, r15
	xor ecx, ecx
	call find_module_resource
	add rsp, 1040
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size find_resource_ansi, . - find_resource_ansi
.endif

// Converts a narrow resource name to wide, keeping numeric ids.
.ifndef FROM_C_convert_resource_name
	.section .text.convert_resource_name,"ax",@progbits
	.globl convert_resource_name
	.type convert_resource_name,@function
convert_resource_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rdx, rsi
	mov rbx, rdi
	mov qword ptr [rdi + 512], rdi
	cmp rsi, 65535
	ja .Lde545
	mov qword ptr [rbx + 512], rdx
	jmp .Lde568
.Lde545:
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, rbx
	mov r9d, 256
	call convert_utf8_to_utf16
	test eax, eax
	jg .Lde568
	mov word ptr [rbx], 0
.Lde568:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size convert_resource_name, . - convert_resource_name
.endif

// Returns the data address of a resource entry.
.ifndef FROM_C_load_resource
	.section .text.load_resource,"ax",@progbits
	.globl load_resource
	.type load_resource,@function
load_resource:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rsi
	mov r15, rdi
	call find_module_by_address
	test rax, rax
	je .Lde593
	mov rbx, rax
	cmp qword ptr [rax + 16], r15
	je .Lde5b1
.Lde593:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
.Lde5a2:
	xor r15d, r15d
.Lde5a5:
	mov rax, r15
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lde5b1:
	mov rax, qword ptr [rbx + 32]
	test rax, rax
	cmove rbx, rax
	test r14, r14
	je .Lde593
	test rbx, rbx
	je .Lde593
	mov rax, qword ptr [rbx + 16]
	cmp rax, r14
	ja .Lde593
	mov r12, qword ptr [rbx + 24]
	add rax, r12
	add rax, -16
	cmp rax, r14
	jb .Lde593
	mov r15d, dword ptr [r14]
	mov r14d, dword ptr [r14 + 4]
	call get_current_thread_block
	sub r12, r15
	jb .Lde605
	cmp r12, r14
	jb .Lde605
	mov dword ptr [rax + 7820], 0
	add r15, qword ptr [rbx + 16]
	jmp .Lde5a5
.Lde605:
	mov dword ptr [rax + 7820], 1812
	jmp .Lde5a2
	.size load_resource, . - load_resource
.endif

// Returns the resource pointer unchanged.
.ifndef FROM_C_lock_resource
	.section .text.lock_resource,"ax",@progbits
	.globl lock_resource
	.type lock_resource,@function
lock_resource:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	pop rbp
	ret
	.size lock_resource, . - lock_resource
.endif

// Returns the byte size of a resource.
.ifndef FROM_C_get_resource_size
	.section .text.get_resource_size,"ax",@progbits
	.globl get_resource_size
	.type get_resource_size,@function
get_resource_size:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call find_module_by_address
	test rax, rax
	je .Lde637
	cmp qword ptr [rax + 16], r14
	je .Lde64d
.Lde637:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
.Lde648:
	pop rbx
	pop r14
	pop rbp
	ret
.Lde64d:
	mov rcx, qword ptr [rax + 32]
	test rcx, rcx
	cmove rax, rcx
	test rbx, rbx
	je .Lde637
	test rax, rax
	je .Lde637
	mov rcx, qword ptr [rax + 16]
	cmp rcx, rbx
	ja .Lde637
	mov rax, qword ptr [rax + 24]
	add rax, rcx
	add rax, -16
	cmp rax, rbx
	jb .Lde637
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, dword ptr [rbx + 4]
	jmp .Lde648
	.size get_resource_size, . - get_resource_size
.endif

// Returns zero without doing anything.
.ifndef FROM_C_free_resource
	.section .text.free_resource,"ax",@progbits
	.globl free_resource
	.type free_resource,@function
free_resource:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size free_resource, . - free_resource
.endif

// LoadStringW: copies a string resource or returns its pointer.
.ifndef FROM_C_load_string_wide
	.section .text.load_string_wide,"ax",@progbits
	.globl load_string_wide
	.type load_string_wide,@function
load_string_wide:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, ecx
	mov r14, rdx
	lea rdx, [rbp - 20]
	mov dword ptr [rdx], 0
	call find_string_resource
	test r14, r14
	je .Lde6e7
	test ebx, ebx
	je .Lde703
	js .Lde6e7
	test rax, rax
	je .Lde717
	mov ecx, dword ptr [rbp - 20]
	dec ebx
	cmp ecx, ebx
	cmovb ebx, ecx
	lea edx, [rbx + rbx]
	mov rdi, r14
	mov rsi, rax
	call memcpy_import
	mov word ptr [r14 + 2*rbx], 0
	jmp .Lde6f8
.Lde6e7:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Lde6f6:
	xor ebx, ebx
.Lde6f8:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.Lde703:
	test rax, rax
	je .Lde70b
	mov qword ptr [r14], rax
.Lde70b:
	xor ebx, ebx
	test rax, rax
	je .Lde6f8
	mov ebx, dword ptr [rbp - 20]
	jmp .Lde6f8
.Lde717:
	mov word ptr [r14], 0
	jmp .Lde6f6
	.size load_string_wide, . - load_string_wide
.endif

// Finds a string by id in the string table resources.
.ifndef FROM_C_find_string_resource
	.section .text.find_string_resource,"ax",@progbits
	.globl find_string_resource
	.type find_string_resource,@function
find_string_resource:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	mov r15d, esi
	mov r12, rdi
	mov edx, esi
	shr edx, 4
	inc edx
	xor r14d, r14d
	mov esi, 6
	xor ecx, ecx
	call find_module_resource
	test rax, rax
	je .Lde7c1
	mov r13, rax
	mov rdi, r12
	mov rsi, rax
	call load_resource
	test rax, rax
	je .Lde7be
	mov ecx, dword ptr [r13 + 4]
	cmp rcx, 2
	jb .Lde7af
	mov r14, rax
	add rax, rcx
	and r15d, 15
	inc r15d
.Lde77b:
	movzx edx, word ptr [r14]
	lea esi, [rdx + rdx]
	add ecx, -2
	cmp esi, ecx
	ja .Lde7af
	dec r15d
	je .Lde7a3
	add r14, rsi
	add r14, 2
	mov rcx, rax
	sub rcx, r14
	cmp rcx, 1
	jg .Lde77b
	jmp .Lde7af
.Lde7a3:
	test edx, edx
	je .Lde7af
	mov dword ptr [rbx], edx
	add r14, 2
	jmp .Lde7c1
.Lde7af:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1814
.Lde7be:
	xor r14d, r14d
.Lde7c1:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_string_resource, . - find_string_resource
.endif

// LoadStringA: converts a string resource to narrow text.
.ifndef FROM_C_load_string_ansi
	.section .text.load_string_ansi,"ax",@progbits
	.globl load_string_ansi
	.type load_string_ansi,@function
load_string_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15d, ecx
	mov rbx, rdx
	lea rdx, [rbp - 44]
	mov dword ptr [rdx], 0
	call find_string_resource
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 64], rbx
	test rbx, rbx
	je .Lde897
	test r15d, r15d
	jle .Lde897
	cmp qword ptr [rbp - 56], 0
	je .Lde8aa
	mov r13d, dword ptr [rbp - 44]
	lea edi, [2*r13]
	call malloc
	mov r12, rax
	xor ebx, ebx
	test rax, rax
	je .Lde88d
	test r13d, r13d
	je .Lde88d
	dec r15d
	lea r14, [2*r13]
.Lde849:
	mov edx, r14d
	and edx, -2
	mov rdi, r12
	mov rsi, qword ptr [rbp - 56]
	call memcpy_import
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r12
	mov ecx, r13d
	mov r8, qword ptr [rbp - 64]
	mov r9d, r15d
	call convert_utf16_if_no_length
	mov ebx, eax
	dec r13
	test r13d, r13d
	je .Lde88d
	add r14, -2
	test ebx, ebx
	je .Lde849
.Lde88d:
	mov rdi, r12
	call free
	jmp .Lde8ac
.Lde897:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor ebx, ebx
	jmp .Lde8b7
.Lde8aa:
	xor ebx, ebx
.Lde8ac:
	movsxd rax, ebx
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [rcx + rax], 0
.Lde8b7:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_string_ansi, . - load_string_ansi
.endif

// Returns a fixed export table used by the function lookup.
.ifndef FROM_C_get_dll_export_table
	.section .text.get_dll_export_table,"ax",@progbits
	.globl get_dll_export_table
	.type get_dll_export_table,@function
get_dll_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + pe_loader_pointer_1f9eb8]
	pop rbp
	ret
	lea rax, [rip + inside_f872e]
	jmp inside_434d7
	lea rax, [rip + create_xaudio2_engine_checked]
	jmp inside_434d7
	.globl inside_f872e
inside_f872e:
	test rdi, rdi
	.byte 0x74,0x31
	.size get_dll_export_table, . - get_dll_export_table
.endif
