// The exact code of modhost/host_start.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Unsure: allocates memory, copies the image page by page and continues the host setup.
.ifndef FROM_C_copy_host_image_pages
	.section .text.copy_host_image_pages,"ax",@progbits
	.globl copy_host_image_pages
	.type copy_host_image_pages,@function
copy_host_image_pages:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	call is_stack_aligned_16
	test al, al
	je .L4490
	mov qword ptr [rip + inside_30], 2
	mov rcx, qword ptr [rip + inside_b0]
	mov rdx, qword ptr [rip + inside_d0]
	lea rsi, [rdx + rcx]
	mov rax, qword ptr [rip + inside_120]
	add rsi, rax
	mov r14, qword ptr [rip + inside_150]
	add rsi, r14
	jne .L43d0
	pop rbx
	pop r14
	pop rbp
	jmp initialize_mod_host
.L43d0:
	add rcx, 15
	and rcx, -16
	add rcx, rdx
	add rcx, 63
	and rcx, -64
	lea rbx, [rax + rcx]
	add rbx, 63
	and rbx, -64
	lea rdi, [rbx + r14]
	add rdi, 64
	call qword ptr [GAME_A7EA9C8]
	test rax, rax
	je .L4490
	add r14, rbx
	add rax, 63
	and rax, -64
	test r14, r14
	je .L443b
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4420:
	mov byte ptr [rax + r14 - 1], 0
	movzx edx, byte ptr [rax + r14 - 1]
	mov byte ptr [rax + rcx], dl
	add rcx, 4096
	cmp rcx, r14
	jb .L4420
.L443b:
	mov rcx, qword ptr [rip + inside_b0]
	test rcx, rcx
	je .L444e
	mov qword ptr [rip + inside_a8], rax
.L444e:
	cmp qword ptr [rip + inside_d0], 0
	je .L446a
	add rcx, 15
	and rcx, -16
	add rcx, rax
	mov qword ptr [rip + inside_c8], rcx
.L446a:
	cmp qword ptr [rip + inside_150], 0
	je .L447e
	add rbx, rax
	mov qword ptr [rip + inside_148], rbx
.L447e:
	mov qword ptr [rip + inside_30], 3
	mov qword ptr [rip + inside_100], rax
.L4490:
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size copy_host_image_pages, . - copy_host_image_pages
.endif

// Main setup of the mod host that wires all parts and natives together.
.ifndef FROM_C_initialize_mod_host
	.section .text.initialize_mod_host,"ax",@progbits
	.globl initialize_mod_host
	.type initialize_mod_host,@function
initialize_mod_host:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 224
	mov qword ptr [rip + inside_30], 3
	mov rax, qword ptr [rip + inside_b0]
	mov rcx, qword ptr [rip + inside_d0]
	add rax, 15
	and rax, -16
	lea rdx, [rcx + rax]
	add rdx, 63
	and rdx, -64
	movabs rax, -4294967296
	add rdx, qword ptr [rip + inside_100]
	cmp qword ptr [rip + inside_130], 0
	je .L4544
	mov rcx, qword ptr [rip + inside_128]
	add rcx, rdx
	lea rsi, [rip + mod_host_header]
	mov rdi, rdx
	sub rdi, rsi
	add rdi, rax
	xor r8d, r8d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4530:
	mov r9d, dword ptr [rcx + 4*r8]
	add qword ptr [r9 + rsi], rdi
	inc r8
	cmp r8, qword ptr [rip + inside_130]
	jb .L4530
.L4544:
	lea rcx, [rip + host_start_data_1bceb8]
	lea rsi, [rip + host_start_data_1bceb8]
	cmp rsi, rcx
	jne .L45b3
.L4557:
	lea rsi, [rip + host_start_data_1bd390]
	lea rdi, [rip + host_start_data_1bceb8]
	cmp rdi, rsi
	jne .L45fe
.L456e:
	lea rax, [rip + data_48d000]
	lea rdi, [rip + int_1fb000]
	cmp rdi, rax
	je .L474b
	mov rcx, rax
	sub rcx, rdi
	cmp rcx, 8
	jb .L4740
	lea rcx, [rip + int_1fb000]
	mov rdx, rax
	sub rdx, rcx
	cmp rdx, 32
	jae .L46cc
	xor esi, esi
	jmp .L4706
.L45b3:
	lea rdi, [rdx + rax]
	lea r8, [rip + mod_host_header]
	jmp .L45d0
.L45c0:
	add r10, r9
	mov qword ptr [rbx + r11], r10
.L45c7:
	add rsi, 24
	cmp rsi, rcx
	je .L4557
.L45d0:
	cmp qword ptr [rsi + 8], 8
	jne .L45c7
	mov r9, qword ptr [rsi + 16]
	mov r10, r9
	shr r10, 32
	mov r10, r8
	je .L45ea
	mov r10, rdi
.L45ea:
	mov r11, qword ptr [rsi]
	mov rbx, r11
	shr rbx, 32
	mov rbx, r8
	je .L45c0
	mov rbx, rdi
	jmp .L45c0
.L45fe:
	add rdx, rax
	xor r9d, r9d
	lea r8, [rip + mod_host_header]
	jmp .L464c
	nop dword ptr [rax]
.L4610:
	mov rax, r10
	shr rax, 32
	mov rax, rdx
	cmove rax, r8
	mov rcx, qword ptr [rax + r10]
	mov r9, rcx
	shr r9, 32
	mov r9, rdx
	cmove r9, r8
	add r9, rcx
	mov qword ptr [rax + r10], r9
	lea r9, [rax + r10]
	add r9, 8
.L463f:
	add rdi, 8
	cmp rdi, rsi
	je .L456e
.L464c:
	mov r10, qword ptr [rdi]
	test r10b, 1
	je .L4610
	xor eax, eax
	jmp .L4666
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4660:
	inc rcx
	mov rax, rcx
.L4666:
	mov r11, r10
	mov ecx, eax
	shr r11, cl
	test r11b, 2
	je .L468d
	mov rcx, qword ptr [r9 + 8*rax]
	mov r11, rcx
	shr r11, 32
	mov r11, rdx
	cmove r11, r8
	add r11, rcx
	mov qword ptr [r9 + 8*rax], r11
.L468d:
	lea rcx, [rax + 1]
	cmp rcx, 63
	je .L46c0
	mov r11, r10
	shr r11, cl
	test r11b, 2
	je .L4660
	mov r11, qword ptr [r9 + 8*rax + 8]
	mov rbx, r11
	shr rbx, 32
	mov rbx, rdx
	cmove rbx, r8
	add rbx, r11
	mov qword ptr [r9 + 8*rax + 8], rbx
	jmp .L4660
.L46c0:
	add r9, 504
	jmp .L463f
.L46cc:
	mov rsi, rdx
	and rsi, -32
	xor edi, edi
	xorps xmm0, xmm0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L46e0:
	movups xmmword ptr [rdi + rcx], xmm0
	movups xmmword ptr [rdi + rcx + 16], xmm0
	add rdi, 32
	cmp rsi, rdi
	jne .L46e0
	cmp rsi, rdx
	je .L474b
	lea rdi, [rip + data_48d000]
	sub edi, ecx
	test dil, 24
	je .L4738
.L4706:
	mov r8, rdx
	and r8, -8
	lea rdi, [rcx + r8]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4720:
	mov qword ptr [rsi + rcx], 0
	add rsi, 8
	cmp r8, rsi
	jne .L4720
	cmp r8, rdx
	jne .L4740
	jmp .L474b
.L4738:
	add rcx, rsi
	mov rdi, rcx
	.byte 0x66,0x90
.L4740:
	mov byte ptr [rdi], 0
	inc rdi
	cmp rdi, rax
	jne .L4740
.L474b:
	lea rbx, [rip + host_start_data_1fa6a8]
	lea r14, [rip + host_start_data_1fa620]
	cmp r14, rbx
	je .L476c
	.byte 0x66,0x90
.L4760:
	call qword ptr [r14]
	add r14, 8
	cmp r14, rbx
	jne .L4760
.L476c:
	lea rax, [rip + long_203d40]
	mov qword ptr [rip + inside_1b8], rax
	lea rax, [rip + data_2345c0]
	mov qword ptr [rip + inside_1d0], rax
	call register_native_hook_pair
	mov rax, qword ptr [rip + inside_88]
	test rax, rax
	lea rsi, [rip + return_zero_stub]
	cmove rsi, rax
	mov edi, GAME_AFC2818
	call set_script_object_functions
	mov rdi, qword ptr [rip + inside_c8]
	test rdi, rdi
	je .L47c4
	mov rsi, qword ptr [rip + inside_d0]
	call open_packed_file_index
.L47c4:
	call get_unpack_cache_slots
	mov qword ptr [rip + inside_d8], rax
	mov r12d, 16
	lea r14, [rip + pointer_1bd4f0]
	lea rbx, [rip + aGetFrameCount]
	xor r15d, r15d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47f0:
	mov rdi, qword ptr [r12 + r14 - 16]
	mov rsi, rbx
	call strcmp
	test eax, eax
	je .L4810
	add r12, 24
	cmp r12, 736
	jne .L47f0
	jmp .L4814
.L4810:
	mov r15, qword ptr [r12 + r14]
.L4814:
	mov qword ptr [rbp - 256], r15
	mov r12d, 16
	lea rbx, [rip + aGetSystemTime]
	xor r15d, r15d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L4830:
	mov rdi, qword ptr [r12 + r14 - 16]
	mov rsi, rbx
	call strcmp
	test eax, eax
	je .L4850
	add r12, 24
	cmp r12, 736
	jne .L4830
	jmp .L4854
.L4850:
	mov r15, qword ptr [r12 + r14]
.L4854:
	mov qword ptr [rbp - 248], r15
	mov r12d, 16
	lea rbx, [rip + aGetIdOfThisThr]
	xor r15d, r15d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L4870:
	mov rdi, qword ptr [r12 + r14 - 16]
	mov rsi, rbx
	call strcmp
	test eax, eax
	je .L4890
	add r12, 24
	cmp r12, 736
	jne .L4870
	jmp .L4894
.L4890:
	mov r15, qword ptr [r12 + r14]
.L4894:
	mov qword ptr [rbp - 240], r15
	mov r12d, 16
	lea rbx, [rip + aIsThreadActive]
	xor r15d, r15d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L48b0:
	mov rdi, qword ptr [r12 + r14 - 16]
	mov rsi, rbx
	call strcmp
	test eax, eax
	je .L48d0
	add r12, 24
	cmp r12, 736
	jne .L48b0
	jmp .L48d4
.L48d0:
	mov r15, qword ptr [r12 + r14]
.L48d4:
	mov qword ptr [rbp - 232], r15
	mov qword ptr [rbp - 224], GAME_A7B0EA0
	lea rdi, [rbp - 256]
	call initialize_tick_watcher
	test al, al
	je .L5430
	lea rdi, [rip + host_start_data_1bd7c0]
	lea rsi, [rip + filter_native_hook_lookup]
	call set_hook_installer_functions
	call get_hook_table
	mov qword ptr [rip + long_1fa268], rax
	mov qword ptr [rip + inside_f8], rax
	mov qword ptr [rbp - 256], GAME_139A650
	mov qword ptr [rbp - 248], GAME_EBC5210
	mov qword ptr [rbp - 240], GAME_EBC5280
	mov qword ptr [rbp - 232], GAME_EBC5290
	mov qword ptr [rbp - 224], GAME_EB6C690
	mov qword ptr [rbp - 216], GAME_139AA30
	mov qword ptr [rbp - 208], GAME_2D14920
	lea rbx, [rip + write_log_line]
	lea rdi, [rbp - 256]
	mov rsi, rbx
	call set_phone_game_functions
	mov qword ptr [rbp - 256], GAME_E0DBCB0
	mov qword ptr [rbp - 248], GAME_1EDFF60
	mov qword ptr [rbp - 240], GAME_1EDDB30
	mov qword ptr [rbp - 232], GAME_E0EDB10
	mov qword ptr [rbp - 224], GAME_5AC4210
	mov qword ptr [rbp - 216], GAME_24D8740
	mov qword ptr [rbp - 208], GAME_24D84B0
	mov qword ptr [rbp - 200], GAME_22C3C60
	mov qword ptr [rbp - 192], GAME_3E19EA0
	mov qword ptr [rbp - 184], GAME_24D4FF0
	mov qword ptr [rbp - 176], GAME_5AC4680
	mov qword ptr [rbp - 168], GAME_A65D680
	mov qword ptr [rbp - 160], GAME_5AC4C30
	mov qword ptr [rbp - 152], GAME_5AC4F00
	mov qword ptr [rbp - 144], GAME_24D4BE0
	mov qword ptr [rbp - 136], GAME_E0ECE20
	mov qword ptr [rbp - 128], GAME_7A4CA0
	mov qword ptr [rbp - 120], GAME_DB96260
	mov qword ptr [rbp - 112], GAME_EAB6F10
	mov qword ptr [rbp - 104], GAME_401050
	mov qword ptr [rbp - 96], GAME_401000
	mov qword ptr [rbp - 88], GAME_3D14BF0
	mov qword ptr [rbp - 80], GAME_A7685F0
	lea rdi, [rbp - 256]
	mov rsi, rbx
	call export_set_item_log
	mov qword ptr [rbp - 256], GAME_ACCC70
	mov dword ptr [rbp - 248], 4162890409
	mov qword ptr [rbp - 240], GAME_A9CB50
	mov qword ptr [rbp - 232], GAME_82DE50
	mov qword ptr [rbp - 224], GAME_E0DBC30
	mov qword ptr [rbp - 216], GAME_401050
	mov qword ptr [rbp - 208], GAME_401000
	mov qword ptr [rbp - 200], GAME_845C550
	mov qword ptr [rbp - 192], GAME_3144E80
	mov qword ptr [rbp - 184], GAME_D065280
	mov qword ptr [rbp - 176], GAME_E0ECDD8
	mov qword ptr [rbp - 168], GAME_EA7DAC0
	mov qword ptr [rbp - 160], GAME_D065210
	mov qword ptr [rbp - 152], GAME_DB96CC0
	mov qword ptr [rbp - 144], GAME_EBC5280
	mov qword ptr [rbp - 136], GAME_EB6C690
	mov qword ptr [rbp - 128], 13631488
	lea rdi, [rbp - 256]
	call apply_catalogue_addresses
	mov qword ptr [rbp - 256], GAME_E0EDB10
	mov qword ptr [rbp - 248], GAME_CD8E00
	mov qword ptr [rbp - 240], GAME_EB6F230
	mov qword ptr [rbp - 232], GAME_71712A0
	mov qword ptr [rbp - 224], GAME_2CCF2F0
	mov qword ptr [rbp - 216], GAME_4536B60
	mov qword ptr [rbp - 208], GAME_C30D454
	mov qword ptr [rbp - 200], GAME_C31A628
	mov qword ptr [rbp - 192], GAME_E7BEE20
	mov qword ptr [rbp - 184], GAME_EB6F2F8
	lea rdi, [rbp - 256]
	call set_game_global_pointers
	mov qword ptr [rbp - 256], GAME_E0DBC74
	mov qword ptr [rbp - 248], GAME_E0DBC80
	mov qword ptr [rbp - 240], GAME_E0DBC90
	mov qword ptr [rbp - 232], GAME_A7B4F20
	mov qword ptr [rbp - 224], GAME_A6B25B0
	mov qword ptr [rbp - 216], GAME_A6B2670
	mov qword ptr [rbp - 208], GAME_A9B3A0
	mov qword ptr [rbp - 200], GAME_A48CD0
	mov qword ptr [rbp - 192], GAME_EAB6F10
	mov qword ptr [rbp - 184], GAME_401050
	mov qword ptr [rbp - 176], GAME_401000
	lea rdi, [rbp - 256]
	call set_game_object_accessors
	movabs rax, -3704645253094896548
	mov qword ptr [rbp - 256], rax
	mov qword ptr [rbp - 248], GAME_719F120
	mov qword ptr [rbp - 240], GAME_D065280
	mov qword ptr [rbp - 232], GAME_D065210
	mov dword ptr [rbp - 224], 3329874814
	lea rdi, [rbp - 256]
	call set_native_replacement_data
	mov qword ptr [rbp - 256], GAME_D05CEC0
	mov qword ptr [rbp - 248], GAME_B424548
	mov qword ptr [rbp - 240], GAME_C97ECE8
	mov qword ptr [rbp - 232], GAME_A22C580
	mov dword ptr [rbp - 224], 858
	lea rdi, [rbp - 256]
	call set_string_store_functions
	movups xmm0, xmmword ptr [rip + host_start_block_16cb10]
	movaps xmmword ptr [rbp - 256], xmm0
	mov qword ptr [rbp - 240], GAME_E0EBCB0
	mov qword ptr [rbp - 232], GAME_C962F0
	mov qword ptr [rbp - 224], GAME_E9565E0
	mov qword ptr [rbp - 216], GAME_DB99580
	mov qword ptr [rbp - 208], GAME_3D7F9D0
	mov qword ptr [rbp - 200], GAME_2D14920
	mov qword ptr [rbp - 192], GAME_DB97100
	mov qword ptr [rbp - 184], GAME_DB9C344
	lea rdi, [rbp - 256]
	call set_game_table_functions
	mov qword ptr [rbp - 256], GAME_C71F340
	mov qword ptr [rbp - 248], GAME_1ED7BE0
	mov dword ptr [rbp - 240], 1414275168
	mov byte ptr [rbp - 236], 88
	mov qword ptr [rbp - 232], GAME_C742B38
	mov qword ptr [rbp - 224], GAME_DC27420
	mov qword ptr [rbp - 216], GAME_EA7DAC0
	mov qword ptr [rbp - 208], GAME_AEE4B90
	mov qword ptr [rbp - 200], GAME_AF63240
	mov qword ptr [rbp - 192], GAME_E8F0540
	lea rdi, [rbp - 256]
	call set_game_setting_addresses
	mov qword ptr [rbp - 256], GAME_796CC0
	mov qword ptr [rbp - 248], GAME_7975A0
	mov qword ptr [rbp - 240], GAME_E0EBCB0
	lea rdi, [rbp - 256]
	call set_model_name_source
	mov qword ptr [rbp - 256], GAME_FFA0C0
	mov qword ptr [rbp - 248], GAME_E947E28
	lea rdi, [rbp - 256]
	call set_script_call_function
	mov qword ptr [rbp - 256], GAME_209DE30
	mov qword ptr [rbp - 248], GAME_33AE110
	mov qword ptr [rbp - 240], GAME_209D9E0
	mov rax, qword ptr [GAME_A7EA9C8]
	cmp qword ptr [rip + inside_188], 0
	mov qword ptr [rbp - 232], rax
	setne byte ptr [rbp - 224]
	mov qword ptr [rbp - 216], GAME_279BEA0
	mov qword ptr [rbp - 208], GAME_164F8FC
	mov qword ptr [rbp - 200], GAME_33AEEA1
.if GAME_VERSION == 1002
	mov dword ptr [rbp - 192], 280
.else
	mov dword ptr [rbp - 192], 248
.endif
	mov qword ptr [rbp - 184], GAME_5650185
	movabs rax, 1236950581456
	mov qword ptr [rbp - 176], rax
	mov qword ptr [rbp - 168], GAME_EB688E0
	mov qword ptr [rbp - 160], GAME_401050
	mov qword ptr [rbp - 152], GAME_401000
	lea rdi, [rbp - 256]
	call set_web_page_interfaces
	mov qword ptr [rbp - 256], GAME_EB6B200
	mov qword ptr [rbp - 248], GAME_401050
	mov qword ptr [rbp - 240], GAME_401000
	lea rsi, [rip + return_zero_two_args_stub]
	lea rdi, [rbp - 256]
	call set_texture_dictionary_functions
	mov qword ptr [rbp - 256], GAME_4718D0
	mov qword ptr [rbp - 248], GAME_1166A10
	mov qword ptr [rbp - 240], GAME_2AA5470
	mov qword ptr [rbp - 232], GAME_91C810
	mov qword ptr [rbp - 224], GAME_2AAA6C0
	mov qword ptr [rbp - 216], GAME_91A870
	mov qword ptr [rbp - 208], GAME_8D44E60
	mov dword ptr [rbp - 200], 2491553369
	mov rax, qword ptr [GAME_A7EA9C8]
	mov qword ptr [rbp - 192], rax
	mov qword ptr [rbp - 184], GAME_8D3E50
	mov qword ptr [rbp - 176], GAME_8C6160
	mov qword ptr [rbp - 168], GAME_1166A10
	movabs rcx, -7430529211631031969
	mov qword ptr [rbp - 160], rcx
	mov dword ptr [rbp - 152], 2058002272
	mov qword ptr [rbp - 144], rax
	mov qword ptr [rbp - 136], GAME_8D697C0
	cmp qword ptr [rip + inside_188], 0
	mov qword ptr [rbp - 128], GAME_EA7D7C0
	setne byte ptr [rbp - 120]
	lea rdi, [rbp - 256]
	call install_skeleton_update_hook
	mov qword ptr [rbp - 256], GAME_E946320
	mov qword ptr [rbp - 248], GAME_E946328
	mov qword ptr [rbp - 240], GAME_164F2D0
	mov qword ptr [rbp - 232], GAME_EBC5280
	mov qword ptr [rbp - 224], 13631488
	mov qword ptr [rbp - 216], GAME_AFC28B8
	mov qword ptr [rbp - 208], GAME_EB6C690
	lea rdi, [rbp - 256]
	call set_script_engine_layout
	mov qword ptr [rbp - 256], GAME_E0EC6C0
	mov qword ptr [rbp - 248], GAME_46B700
	mov qword ptr [rbp - 240], GAME_48CE060
	mov qword ptr [rbp - 232], GAME_21AF710
	mov qword ptr [rbp - 224], GAME_1B3A420
	lea rdi, [rbp - 256]
	call set_radio_functions
	mov qword ptr [rbp - 256], GAME_DC27360
	mov dword ptr [rbp - 248], 731245150
	mov qword ptr [rbp - 240], GAME_A3B2780
.if GAME_VERSION == 1002
	mov dword ptr [rbp - 232], 214
.else
	mov dword ptr [rbp - 232], 218
.endif
	lea rdi, [rbp - 256]
	call set_entity_pool_layout
	mov dword ptr [rbp - 256], 2491553369
	mov qword ptr [rbp - 248], GAME_E961800
	mov qword ptr [rbp - 240], GAME_EB58078
	mov qword ptr [rbp - 232], GAME_EB58058
	mov qword ptr [rbp - 224], GAME_EB58060
	mov qword ptr [rbp - 216], GAME_602F2D0
	mov qword ptr [rbp - 208], GAME_602FBE0
	mov qword ptr [rbp - 200], GAME_1F5C5E0
	mov qword ptr [rbp - 192], GAME_4226D0
	mov qword ptr [rbp - 184], GAME_985520
	mov qword ptr [rbp - 176], GAME_5E1F9F0
	mov qword ptr [rbp - 168], GAME_1F5CA90
	mov qword ptr [rbp - 160], GAME_1F627C0
	mov qword ptr [rbp - 152], GAME_1AD4730
	mov qword ptr [rbp - 144], GAME_1D07E80
	mov qword ptr [rbp - 136], GAME_2DA9870
	mov qword ptr [rbp - 128], GAME_2DAC4B0
	mov qword ptr [rbp - 120], GAME_2DABD90
	mov qword ptr [rbp - 112], GAME_60489D0
	mov qword ptr [rbp - 104], GAME_6048470
	mov qword ptr [rbp - 96], GAME_80AF280
	mov qword ptr [rbp - 88], GAME_7A5C760
	mov qword ptr [rbp - 80], GAME_80AF3B0
	mov qword ptr [rbp - 72], GAME_896E40
	mov qword ptr [rbp - 64], GAME_4012D0
	mov qword ptr [rbp - 56], GAME_E0ECE80
	mov qword ptr [rbp - 48], GAME_DCDC90
	mov qword ptr [rbp - 40], GAME_EA7DAC8
	lea rdi, [rbp - 256]
	call set_scripthook_game_functions
	mov qword ptr [rbp - 256], GAME_C318A20
	mov qword ptr [rbp - 248], GAME_401050
	mov qword ptr [rbp - 240], GAME_401000
	mov qword ptr [rbp - 232], GAME_C314734
	mov qword ptr [rbp - 224], GAME_C314738
	mov qword ptr [rbp - 216], GAME_C315EE0
	mov qword ptr [rbp - 208], GAME_C315EF0
	mov qword ptr [rbp - 200], GAME_C315F60
	mov qword ptr [rbp - 192], GAME_C3174CC
	mov qword ptr [rbp - 184], GAME_C3174D0
	lea rdi, [rbp - 256]
	mov rsi, rbx
	call set_phone_screen_functions
	mov qword ptr [rbp - 256], GAME_15ED730
	mov qword ptr [rbp - 248], GAME_15F4F10
	lea rsi, [rip + find_texture_by_name_id]
	lea rdi, [rbp - 256]
	call set_sprite_hook_addresses
	cmp qword ptr [rip + inside_188], 0
	je .L5262
	lea rax, [rip + hook_web_memory_call]
	mov qword ptr [rip + inside_1b0], rax
.L5262:
	mov qword ptr [rip + inside_30], 4
	mov rdi, qword ptr [rip + inside_148]
	mov rsi, qword ptr [rip + inside_150]
	call load_mod_package_index
	call get_package_load_buffer
	mov qword ptr [rip + inside_158], rax
	mov rbx, qword ptr [rip + inside_a8]
	mov r14, qword ptr [rip + inside_b0]
	mov edi, 10485760
	call malloc
	test rax, rax
	je .L5430
	cmp byte ptr [rip + byte_2056c1], 0
	jne .L5430
	mov rdi, rax
	call free
	mov rdi, qword ptr [rip + host_start_long_1beac0]
	mov rsi, qword ptr [rip + host_start_long_1beac8]
	sub rsi, rdi
	call read_mod_package_if_sized
	test rbx, rbx
	je .L52e8
	mov rdi, rbx
	mov rsi, r14
	call read_mod_package_if_sized
.L52e8:
	lea rdi, [rip + allocate_host_memory]
	call set_routine_start_function
	call get_file_slot_table
	mov qword ptr [rip + inside_a0], rax
	cmp qword ptr [rip + inside_18], 6
	je .L5425
	mov qword ptr [rbp - 256], GAME_EB58090
	mov qword ptr [rbp - 248], GAME_175C480
	mov qword ptr [rbp - 240], GAME_E955D70
	mov qword ptr [rbp - 232], GAME_E9565A8
	mov qword ptr [rbp - 224], GAME_EBC3600
	mov qword ptr [rbp - 216], GAME_EBC3618
	mov qword ptr [rbp - 208], GAME_8817200
	mov qword ptr [rbp - 200], GAME_8EDF180
	mov qword ptr [rbp - 192], GAME_1EA1400
	mov qword ptr [rbp - 184], GAME_CD0840
	mov qword ptr [rbp - 176], GAME_41F70E0
	mov qword ptr [rbp - 168], GAME_E46F00
	mov qword ptr [rbp - 160], GAME_8EDCB80
	mov qword ptr [rbp - 152], GAME_8FB91C0
	mov qword ptr [rbp - 144], GAME_8FE2C90
	mov qword ptr [rbp - 136], GAME_3344D90
	mov qword ptr [rbp - 128], GAME_37604D0
	lea rdi, [rbp - 256]
	call set_game_resource_functions
	mov edi, GAME_209D9E0
	call set_game_class_lookup
	mov qword ptr [rbp - 256], GAME_209D9E0
	mov qword ptr [rbp - 248], GAME_87FD050
	mov qword ptr [rbp - 240], GAME_EAC4AE0
	mov qword ptr [rbp - 232], GAME_EAC4AD8
	lea rdi, [rbp - 256]
	call set_frame_present_hooks
	call run_loose_update_if_free
	lea rdi, [rip + run_loose_update_if_free]
	call set_frame_callback
.L5425:
	mov qword ptr [rip + inside_30], 6
.L5430:
	add rsp, 224
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size initialize_mod_host, . - initialize_mod_host
.endif

// State machine that runs the next start step of the host from the game's frame.
.ifndef FROM_C_drive_host_startup_state
	.section .text.drive_host_startup_state,"ax",@progbits
	.globl drive_host_startup_state
	.type drive_host_startup_state,@function
drive_host_startup_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 88
	mov ecx, 1
	xor eax, eax
	lock
	cmpxchg qword ptr [rip + inside_30], rcx
	jne .L551e
	add rsp, 88
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp copy_host_image_pages
.L551e:
	cmp rax, 6
	je .L5556
	cmp rax, 3
	jne .L58f5
	mov ecx, 2
	mov eax, 1
	lock
	cmpxchg qword ptr [rip + inside_108], rcx
	jne .L5a78
	add rsp, 88
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp initialize_mod_host
.L5556:
	call call_frame_callback
	mov rax, qword ptr [rip + inside_178]
	test rax, rax
	je .L5a78
	mov ecx, 4
	mov eax, 6
	lock
	cmpxchg qword ptr [rip + inside_30], rcx
	jne .L590f
	mov rdi, qword ptr [rip + inside_c0]
	call set_pad_read_routine
	call initialize_console_keyboard
	cmp qword ptr [rip + inside_18], 6
	je .L5a0b
	lea rbx, [rip + mod_host_header]
	mov rdi, qword ptr [rip + inside_e0]
	call set_thread_register_function
	mov rdi, qword ptr [rip + inside_1f0]
	call set_fault_stack_callback
	lea rdi, [rip + forward_to_c_library_call]
	call set_routine_start_function
	mov rdi, qword ptr [rip + inside_e8]
	mov rsi, qword ptr [rip + inside_1e8]
	call install_memory_fault_handlers
	mov rdi, qword ptr [rip + inside_1a8]
	call set_page_mapping_function
	mov rax, qword ptr [rip + inside_138]
	add rbx, rax
	test rax, rax
	cmove rbx, rax
	mov rsi, qword ptr [rip + inside_140]
	mov rdi, rbx
	call set_loader_hooks_and_start
	mov rax, qword ptr [rip + inside_18]
	add rax, -7
	cmp rax, -3
	ja .L5a0b
	mov qword ptr [rbp - 104], GAME_EB58088
	mov qword ptr [rbp - 96], GAME_E955D70
	mov qword ptr [rbp - 88], GAME_EBC3600
	lea rax, [rip + find_loose_value_by_key]
	mov qword ptr [rbp - 80], rax
	lea rdi, [rbp - 104]
	call set_game_type_reader_functions
	lea rdi, [rip + run_loose_files_thread]
	xor esi, esi
	call create_script_routine
	lea rdi, [rip + run_loose_report_thread]
	xor esi, esi
	call create_script_routine
	lea rdi, [rip + load_and_dump_originals]
	xor esi, esi
	call create_script_routine
	mov edi, GAME_E961800
	call set_part_sheet_index
	lea rdi, [rip + run_sheet_search_thread]
	xor esi, esi
	call create_script_routine
	lea rdi, [rip + thunk_to_load_step]
	xor esi, esi
	call create_script_routine
	mov rax, qword ptr [rip + inside_18]
	add rax, -7
	cmp rax, -3
	ja .L5a0b
	xor edi, edi
	call init_overlay_drawing
	mov qword ptr [rbp - 104], GAME_C742EE0
	mov qword ptr [rbp - 96], GAME_EAB6FE8
	movabs r15, 137438953504008
	mov qword ptr [rbp - 88], r15
	lea rsi, [rip + is_online_flag_bit_one]
	lea rdi, [rbp - 104]
	call set_frame_data_source
	mov edi, 4
	mov esi, 1
	call set_native_group_enabled
	movabs rdi, -78848338789063484
	mov esi, 2181534057
	call set_font_dictionary
	lea rdx, [rip + open_file_or_report]
	movabs rdi, 6413636497244849068
	mov esi, 2145612362
	call set_overlay_texture_functions
	movabs rbx, -5160386615754151551
	mov rdi, rbx
	mov esi, 1202928663
	call set_icon_dictionary
	call release_all_blur_tiles
	call fill_soft_picture_texture
	lea r14, [rip + host_start_data_16ce90]
	mov rdi, r14
	call set_blip_cover_callback
	mov rdi, r14
	call forward_blur_setup_copy
	mov rdi, rbx
	mov esi, 1474176636
	call set_soft_picture_source
	mov qword ptr [rbp - 104], GAME_2802ED0
	mov qword ptr [rbp - 96], GAME_280A280
	lea r14, [rip + write_log_line]
	lea rdi, [rbp - 104]
	movabs rsi, -3712411243534241012
	mov edx, 3773287456
	mov rcx, r14
	call set_menu_icon_interfaces
	mov qword ptr [rbp - 104], GAME_EB92440
	mov qword ptr [rbp - 96], GAME_EB92438
	mov qword ptr [rbp - 88], GAME_EB92428
	mov qword ptr [rbp - 80], GAME_EB923F0
	mov qword ptr [rbp - 72], GAME_EB923E8
	mov qword ptr [rbp - 64], rbx
	mov dword ptr [rbp - 56], 1474176636
	mov rax, qword ptr [GAME_A7EA9C8]
	mov qword ptr [rbp - 48], rax
	lea rbx, [rip + return_zero_two_args_stub]
	mov qword ptr [rbp - 40], rbx
	mov qword ptr [rbp - 32], r14
	lea rdi, [rbp - 104]
	call set_own_texture_game_functions
	mov qword ptr [rbp - 104], GAME_EB92440
	mov qword ptr [rbp - 96], GAME_EB92438
	mov qword ptr [rbp - 88], GAME_EB92428
	mov qword ptr [rbp - 80], GAME_EB923F0
	mov qword ptr [rbp - 72], GAME_EB923E8
	mov qword ptr [rbp - 64], GAME_EB6F2F8
	mov rax, qword ptr [GAME_A7EA9C8]
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 48], rbx
	lea rdi, [rbp - 104]
	call set_ui_picture_functions
	mov edi, 1
	call set_frame_redraw_flag
	mov edi, GAME_E463660
	mov esi, GAME_E463A8C
	call set_pad_button_source
	mov edi, GAME_E463BC8
	call set_pad_report_callback
	lea rdi, [rip + rearm_tick_callback_with_args]
	xor esi, esi
	call schedule_tick_callback
	lea rdi, [rip + run_hotkey_tick]
	xor esi, esi
	call schedule_tick_callback
	lea rdi, [rip + run_repeating_idle_tick]
	xor esi, esi
	call schedule_tick_callback
	cmp qword ptr [rip + inside_68], 0
	je .L58cf
	mov qword ptr [rbp - 104], GAME_7238DB0
	mov qword ptr [rbp - 96], GAME_C742EE0
	mov qword ptr [rbp - 88], GAME_EAB6FE8
	mov qword ptr [rbp - 80], r15
	lea rdi, [rbp - 104]
	call set_game_draw_hook_data
	mov edi, 1
	call set_tick_drawing_mode
	lea rdi, [rip + query_script_clock_tick]
	call set_after_tick_function
.L58cf:
	lea rdi, [rip + check_online_state_change]
	call set_frame_check_function
	cmp qword ptr [rip + inside_68], 0
	je .L59ee
	lea rdi, [rip + inside_16a50]
	jmp .L59f5
.L58f5:
	cmp rax, 5
	jne .L590f
	cmp qword ptr [rip + inside_68], 0
	je .L590f
	call call_frame_callback
	mov eax, 5
.L590f:
	cmp rax, 5
	jne .L5a78
	cmp qword ptr [rip + inside_68], 0
	je .L5a78
	lock
	inc qword ptr [rip + inside_70]
	lock
	inc dword ptr [rip + int_203d58]
	rdtsc
	mov rbx, rdx
	shl rbx, 32
	or rbx, rax
	mov r15, qword ptr [rip + long_2056c8]
	call walk_web_view_frames
	call is_frame_budget_left
	mov r14d, eax
	movzx edi, al
	call set_draw_queue_function
	call count_tick_entry
	test al, al
	je .L5970
	call is_keyboard_active
	test al, al
	je .L5977
.L5970:
	test r14b, r14b
	je .L5983
	jmp .L59c2
.L5977:
	call is_in_tick_window
	xor al, 1
	or r14b, al
	jne .L59c2
.L5983:
	call get_current_frame_value
	mov r14d, eax
	lea rdi, [rip + draw_overlay_2d_list]
	call try_run_claimed_callback
	mov ecx, 2
	test al, al
	je .L59b5
	mov edi, r14d
	call restore_frame_usage_mark
	mov edi, r14d
	call save_frame_usage_mark
	mov ecx, 1
.L59b5:
	lea rax, [rip + mod_host_header]
	lock
	inc qword ptr [rax + 8*rcx + 112]
.L59c2:
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, rbx
	sub r15, qword ptr [rip + long_2056c8]
	add r15, rdx
	test r15, r15
	jle .L5a78
	lock
	add qword ptr [rip + long_2056d0], r15
	jmp .L5a78
.L59ee:
	lea rdi, [rip + draw_overlay_2d_list]
.L59f5:
	lea rsi, [rip + has_game_timer_changed]
	call set_routine_context_callback
	cmp qword ptr [rip + inside_18], 1
	je .L5a31
.L5a0b:
	lea rsi, [rip + run_call_preserving_value]
	movabs rdi, 2087423106144602602
	call add_hook_listener
	test al, al
	jne .L5a31
	lea rdi, [rip + aWhatTheScripts]
	call write_log_line
.L5a31:
	call publish_command_mailbox
	lea rdi, [rip + hook_native_call_by_name]
	call set_native_setup_callback_one
	lea rdi, [rip + inside_9420]
	call set_native_setup_callback_two
	lea rdi, [rip + reapply_catalogue_copies]
	lea rsi, [rip + restore_game_catalogues]
	call set_native_setup_callback_pair
	lea rdi, [rip + describe_native_by_hash]
	call set_native_table_lookup
	mov qword ptr [rip + inside_30], 5
.L5a78:
	add rsp, 88
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size drive_host_startup_state, . - drive_host_startup_state
.endif

// Reads bit 1 of a shared launcher block, rechecking its magic now and then.
.ifndef FROM_C_is_online_flag_bit_one
	.section .text.is_online_flag_bit_one,"ax",@progbits
	.globl is_online_flag_bit_one
	.type is_online_flag_bit_one,@function
is_online_flag_bit_one:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	cmp byte ptr [rip + host_start_byte_2056a9], 0
	je .L5fa8
.L5f82:
	movabs rax, 627065225216
	mov rcx, qword ptr [rax]
	movabs rdx, 3624357859683418690
	cmp rcx, rdx
	jne .L5fc2
	mov eax, dword ptr [rax + 2076]
	and al, 1
	jmp .L5fc4
.L5fa8:
	mov eax, dword ptr [rip + host_start_int_2056ac]
	lea ecx, [rax + 1]
	mov dword ptr [rip + host_start_int_2056ac], ecx
	test al, 63
	je .L5fcb
.L5fbb:
	mov byte ptr [rip + host_start_byte_2056a9], 0
.L5fc2:
	xor eax, eax
.L5fc4:
	add rsp, 72
	pop rbx
	pop rbp
	ret
.L5fcb:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 16], 0
	movabs rbx, 627065225216
	lea rdx, [rbp - 80]
	mov ecx, 72
	mov rdi, rbx
	xor esi, esi
	call query_memory_region_import
	test eax, eax
	jne .L5fbb
	cmp qword ptr [rbp - 80], rbx
	ja .L5fbb
	or rbx, 2080
	cmp qword ptr [rbp - 72], rbx
	jb .L5fbb
	movzx eax, byte ptr [rbp - 56]
	shr al
	and al, 1
	mov byte ptr [rip + host_start_byte_2056a9], al
	jne .L5f82
	jmp .L5fc2
	.size is_online_flag_bit_one, . - is_online_flag_bit_one
.endif

// Reads the launcher flag and logs that mods rest while the player is online.
.ifndef FROM_C_check_online_state_change
	.section .text.check_online_state_change,"ax",@progbits
	.globl check_online_state_change
	.type check_online_state_change,@function
check_online_state_change:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	cmp byte ptr [rip + host_start_byte_2056a9], 0
	je .L6127
.L60f4:
	movabs rax, 627065225216
	mov rcx, qword ptr [rax]
	xor r14d, r14d
	movabs rdx, 3624357859683418690
	cmp rcx, rdx
	jne .L61b8
	mov r14d, dword ptr [rax + 2076]
	and r14d, 2
	jmp .L61b8
.L6127:
	mov eax, dword ptr [rip + host_start_int_2056ac]
	lea ecx, [rax + 1]
	mov dword ptr [rip + host_start_int_2056ac], ecx
	test al, 63
	je .L6146
	mov byte ptr [rip + host_start_byte_2056a9], 0
	xor r14d, r14d
	jmp .L61b8
.L6146:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 32], 0
	movabs rbx, 627065225216
	xor r14d, r14d
	lea rdx, [rbp - 96]
	mov ecx, 72
	mov rdi, rbx
	xor esi, esi
	call query_memory_region_import
	test eax, eax
	jne .L61b1
	cmp qword ptr [rbp - 96], rbx
	ja .L61b1
	or rbx, 2080
	cmp qword ptr [rbp - 88], rbx
	jb .L61b1
	movzx eax, byte ptr [rbp - 72]
	shr al
	xor r14d, r14d
	and al, 1
	mov byte ptr [rip + host_start_byte_2056a9], al
	jne .L60f4
	jmp .L61b8
.L61b1:
	mov byte ptr [rip + host_start_byte_2056a9], 0
.L61b8:
	mov ebx, r14d
	shr ebx
	movzx eax, byte ptr [rip + host_start_byte_2056b0]
	cmp ebx, eax
	je .L61e2
	test r14d, r14d
	lea rax, [rip + aHeGoesOnlineWi]
	lea rdi, [rip + aHeIsOfflineAga]
	cmovne rdi, rax
	call write_log_line
.L61e2:
	test r14d, r14d
	setne al
	mov byte ptr [rip + host_start_byte_2056b0], bl
	add rsp, 80
	pop rbx
	pop r14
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
	.size check_online_state_change, . - check_online_state_change
.endif

// Unsure: forwards to a routine that returns a time or version value used by many callers.
.ifndef FROM_C_get_game_tick_time
	.section .text.get_game_tick_time,"ax",@progbits
	.globl get_game_tick_time
	.type get_game_tick_time,@function
get_game_tick_time:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp read_game_frame_count
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size get_game_tick_time, . - get_game_tick_time
.endif

// Stores a callback pointer for later use.
.ifndef FROM_C_set_extra_callback
	.section .text.set_extra_callback,"ax",@progbits
	.globl set_extra_callback
	.type set_extra_callback,@function
set_extra_callback:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + host_start_long_230560], rdi
	lea rdi, [rip + call_extra_callback]
	pop rbp
	jmp set_input_block_callback
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_extra_callback, . - set_extra_callback
.endif

// Calls the stored callback if one is set, else returns zero.
.ifndef FROM_C_call_extra_callback
	.section .text.call_extra_callback,"ax",@progbits
	.globl call_extra_callback
	.type call_extra_callback,@function
call_extra_callback:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + host_start_long_230560]
	test rax, rax
	je .L395a3
	pop rbp
	jmp rax
.L395a3:
	xor eax, eax
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size call_extra_callback, . - call_extra_callback
.endif

// Unsure: one-argument forwarder to a routine of the host.
.ifndef FROM_C_forward_to_query_13e30
	.section .text.forward_to_query_13e30,"ax",@progbits
	.globl forward_to_query_13e30
	.type forward_to_query_13e30,@function
forward_to_query_13e30:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp read_mod_key_state
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_query_13e30, . - forward_to_query_13e30
.endif

// Unsure: one-argument forwarder to a second routine of the host.
.ifndef FROM_C_forward_to_query_13eb0
	.section .text.forward_to_query_13eb0,"ax",@progbits
	.globl forward_to_query_13eb0
	.type forward_to_query_13eb0,@function
forward_to_query_13eb0:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp read_mod_key_toggle_state
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_query_13eb0, . - forward_to_query_13eb0
.endif

// Unsure: one-argument forwarder that returns a flag.
.ifndef FROM_C_forward_to_query_13de0
	.section .text.forward_to_query_13de0,"ax",@progbits
	.globl forward_to_query_13de0
	.type forward_to_query_13de0,@function
forward_to_query_13de0:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp is_mod_key_held
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_query_13de0, . - forward_to_query_13de0
.endif

// Unsure: forwards an input, a buffer and a size to a host routine.
.ifndef FROM_C_forward_three_argument_query
	.section .text.forward_three_argument_query,"ax",@progbits
	.globl forward_three_argument_query
	.type forward_three_argument_query,@function
forward_three_argument_query:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp get_typed_character
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_three_argument_query, . - forward_three_argument_query
.endif

// Unsure: one-argument forwarder to a host routine.
.ifndef FROM_C_forward_to_query_13dc0
	.section .text.forward_to_query_13dc0,"ax",@progbits
	.globl forward_to_query_13dc0
	.type forward_to_query_13dc0,@function
forward_to_query_13dc0:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp latch_pressed_key
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_query_13dc0, . - forward_to_query_13dc0
.endif

// Unsure: forwards two arguments to a host routine without result.
.ifndef FROM_C_forward_pair_to_13c10
	.section .text.forward_pair_to_13c10,"ax",@progbits
	.globl forward_pair_to_13c10
	.type forward_pair_to_13c10,@function
forward_pair_to_13c10:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp set_pad_functions
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_pair_to_13c10, . - forward_pair_to_13c10
.endif

// Unsure: forwards a value and a pointer to a host routine.
.ifndef FROM_C_forward_pair_to_13c30
	.section .text.forward_pair_to_13c30,"ax",@progbits
	.globl forward_pair_to_13c30
	.type forward_pair_to_13c30,@function
forward_pair_to_13c30:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp set_pad_data_source
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_pair_to_13c30, . - forward_pair_to_13c30
.endif

// Returns true if either of two host checks succeeds.
.ifndef FROM_C_check_either_of_two_states
	.section .text.check_either_of_two_states,"ax",@progbits
	.globl check_either_of_two_states
	.type check_either_of_two_states,@function
check_either_of_two_states:
	push rbp
	mov rbp, rsp
	call is_input_blocked_recently
	test al, al
	je .L39631
	mov al, 1
	pop rbp
	ret
.L39631:
	pop rbp
	jmp is_menu_recently_open
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size check_either_of_two_states, . - check_either_of_two_states
.endif

// Unsure: forwards two buffers, a size and a flag to a search routine.
.ifndef FROM_C_forward_four_argument_search
	.section .text.forward_four_argument_search,"ax",@progbits
	.globl forward_four_argument_search
	.type forward_four_argument_search,@function
forward_four_argument_search:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp rewrite_key_prompts_in_text
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_four_argument_search, . - forward_four_argument_search
.endif

// Unsure: forwards to a host routine with no arguments.
.ifndef FROM_C_forward_to_query_13d90
	.section .text.forward_to_query_13d90,"ax",@progbits
	.globl forward_to_query_13d90
	.type forward_to_query_13d90,@function
forward_to_query_13d90:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp is_first_block_active
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_query_13d90, . - forward_to_query_13d90
.endif

// Unsure: forwards to a host routine with no arguments.
.ifndef FROM_C_forward_to_query_2a930
	.section .text.forward_to_query_2a930,"ax",@progbits
	.globl forward_to_query_2a930
	.type forward_to_query_2a930,@function
forward_to_query_2a930:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp read_new_button_presses
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_query_2a930, . - forward_to_query_2a930
.endif

// Unsure: forwards to a low routine of the host.
.ifndef FROM_C_forward_to_host_query_270
	.section .text.forward_to_host_query_270,"ax",@progbits
	.globl forward_to_host_query_270
	.type forward_to_host_query_270,@function
forward_to_host_query_270:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp get_native_table_count
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_host_query_270, . - forward_to_host_query_270
.endif

// Tells whether a text the host returns exists and is not empty.
.ifndef FROM_C_has_nonempty_host_text
	.section .text.has_nonempty_host_text,"ax",@progbits
	.globl has_nonempty_host_text
	.type has_nonempty_host_text,@function
has_nonempty_host_text:
	push rbp
	mov rbp, rsp
	movabs rdi, 8218541480160195913
	call begin_native_call
	call finish_native_call
	test rax, rax
	je .L39a7b
	cmp byte ptr [rax], 0
	je .L39a7b
	call update_controller_key_mapping
	mov al, 1
	pop rbp
	ret
.L39a7b:
	xor eax, eax
	pop rbp
	ret
	nop
	.size has_nonempty_host_text, . - has_nonempty_host_text
.endif

// Stores a callback pointer that is called later.
.ifndef FROM_C_set_frame_callback
	.section .text.set_frame_callback,"ax",@progbits
	.globl set_frame_callback
	.type set_frame_callback,@function
set_frame_callback:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + host_start_long_230568], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_frame_callback, . - set_frame_callback
.endif

// Calls the stored callback if one is set.
.ifndef FROM_C_call_frame_callback
	.section .text.call_frame_callback,"ax",@progbits
	.globl call_frame_callback
	.type call_frame_callback,@function
call_frame_callback:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + host_start_long_230568]
	test rax, rax
	je .L39ad3
	pop rbp
	jmp rax
.L39ad3:
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size call_frame_callback, . - call_frame_callback
.endif

// Sets up the PC function table and loads every mod file, DLL and script package.
.ifndef FROM_C_load_all_mods
	.section .text.load_all_mods,"ax",@progbits
	.globl load_all_mods
	.type load_all_mods,@function
load_all_mods:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	lea rdi, [rip + forward_reset_call]
	call set_package_read_callback
	lea rsi, [rbp - 64]
	mov qword ptr [rsi], 0
	lea rdi, [rip + aLayerRowsOffTx]
	call load_whole_file
	mov rbx, rax
	mov rdi, qword ptr [rip + host_start_long_1e98a0]
	mov rsi, qword ptr [rip + host_start_long_1e98a8]
	sub rsi, rdi
	mov rdx, qword ptr [rip + inside_1c0]
	mov r8, rax
	test rax, rax
	je .L53214
	mov r8, qword ptr [rbp - 64]
.L53214:
	mov rcx, rbx
	call load_pc_function_table
	mov r14d, eax
	mov rdi, rbx
	call free
	lea rbx, [rbp - 144]
	mov rdi, rbx
	call get_function_table_stats
	lea rax, [rip + aTableOfThePcGa]
	lea rdi, [rip + aTableOfThePcGa_0]
	test r14b, r14b
	cmovne rdi, rax
	mov esi, dword ptr [rbx]
	mov edx, dword ptr [rbx + 8]
	xor eax, eax
	call write_log_line_cc1cc
	call build_pc_function_image
	mov ebx, eax
	lea rax, [rip + aInPlace]
	lea rsi, [rip + aNoRoomModsThat]
	test bl, bl
	cmovne rsi, rax
	lea rdi, [rip + aFunctionsOfThe]
	xor eax, eax
	call write_log_line_cc1cc
	call build_fake_game_header
	test bl, bl
	je .L532af
	call get_main_thread_block
	test rax, rax
	je .L532af
	call get_game_image_base
	mov rdi, rax
	call init_task_tables
	mov rbx, rax
	call get_main_thread_block
	mov qword ptr [rax + 6784], rbx
.L532af:
	lea rax, [rip + aGameExe]
	lea rbx, [rbp - 144]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	call get_game_image_base
	mov qword ptr [rbx + 16], rax
	call get_game_image_size
	mov qword ptr [rbx + 24], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 32], xmm0
	xor r15d, r15d
	mov byte ptr [rbx + 48], r15b
	movups xmmword ptr [rbx + 56], xmm0
	mov rdi, rbx
	call add_loaded_module
	lea rax, [rip + aVicehookDll]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + host_start_data_2a3360]
	mov qword ptr [rbx + 16], rax
	mov r12d, 1
	mov qword ptr [rbx + 24], r12
	mov qword ptr [rbx + 32], r15
	call get_builtin_export_list_cached
	mov qword ptr [rbx + 40], rax
	mov byte ptr [rbx + 48], r15b
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 56], xmm0
	lea r14, [rbp - 144]
	mov rdi, r14
	call add_loaded_module
	lea rax, [rip + aSdl3Dll]
	mov qword ptr [r14], rax
	mov qword ptr [r14 + 8], rax
	lea rax, [rip + host_start_data_2a3372]
	mov qword ptr [r14 + 16], rax
	mov qword ptr [r14 + 24], r12
	mov qword ptr [r14 + 32], r15
	call get_sdl_export_table
	mov qword ptr [r14 + 40], rax
	mov byte ptr [r14 + 48], r15b
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 56], xmm0
	lea rdi, [rbp - 144]
	call add_loaded_module
	lea r14, [rip + host_start_data_2a3361]
	lea r12, [rip + host_start_pointer_1e9ac0]
.L5338a:
	mov rax, qword ptr [r15 + r12]
	mov qword ptr [rbp - 144], rax
	mov qword ptr [rbp - 136], rax
	mov qword ptr [rbp - 128], r14
	mov qword ptr [rbp - 120], 1
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 32], xmm0
	mov byte ptr [rbp - 96], 1
	movups xmmword ptr [rbx + 56], xmm0
	mov rdi, rbx
	call add_loaded_module
	add r15, 8
	inc r14
	cmp r15, 136
	jne .L5338a
	call install_cpp_library_module
	call open_handles_for_flagged_entries
	xor r14d, r14d
	lea rbx, [rip + aAsi]
.L533e3:
	call get_file_slot_table
	cmp dword ptr [rax + r14 + 116], 0
	jne .L53432
	mov r15, rax
	mov r12, qword ptr [rax + r14 + 96]
	test r12, r12
	je .L53432
	mov r13, r15
	add r13, r14
	mov rdi, r13
	mov rsi, rbx
	call has_file_extension
	test al, al
	jne .L53425
	mov rdi, r13
	lea rsi, [rip + aDll]
	call has_file_extension
	test al, al
	je .L53432
.L53425:
	mov esi, dword ptr [r15 + r14 + 104]
	mov rdi, r12
	call apply_mod_function_patches
.L53432:
	add r14, 136
	cmp r14, 34816
	jne .L533e3
	lea rsi, [rip + aMods]
	lea rbx, [rbp - 144]
	mov rdi, rbx
	xor edx, edx
	call list_mod_files_in_folder
	mov rdx, qword ptr [rbx]
	test rdx, rdx
	je .L534b3
	lea rbx, [rip + aMods]
	lea r14, [rbp - 64]
.L5346d:
	mov rax, qword ptr [rbp - 128]
	test rax, rax
	je .L53489
	mov rdi, qword ptr [rax + 16]
	mov esi, dword ptr [rax + 24]
	call apply_mod_function_patches
	mov rdx, qword ptr [rbp - 144]
.L53489:
	mov rdi, r14
	mov rsi, rbx
	call list_mod_files_in_folder
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 128], rax
	movups xmm0, xmmword ptr [rbp - 64]
	movaps xmmword ptr [rbp - 144], xmm0
	mov rdx, qword ptr [rbp - 144]
	test rdx, rdx
	jne .L5346d
.L534b3:
	call count_provided_functions
	lea rdi, [rip + aTheModsBringTh]
	mov esi, eax
	xor eax, eax
	call write_log_line_cc1cc
	lea rsi, [rip + aMods]
	lea rbx, [rbp - 144]
	mov rdi, rbx
	xor edx, edx
	call list_mod_files_in_folder
	cmp qword ptr [rbx], 0
	je .L53528
	lea r14, [rip + aMods]
	lea r15, [rbp - 64]
.L534f1:
	mov rdi, rbx
	call load_mod_library
	mov rdx, qword ptr [rbp - 144]
	mov rdi, r15
	mov rsi, r14
	call list_mod_files_in_folder
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 128], rax
	movups xmm0, xmmword ptr [rbp - 64]
	movaps xmmword ptr [rbp - 144], xmm0
	cmp qword ptr [rbp - 144], 0
	jne .L534f1
.L53528:
	mov eax, dword ptr [rip + int_2a3374]
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_all_mods, . - load_all_mods
.endif

// Stores the game image start and end, sets allocation functions and continues setup.
.ifndef FROM_C_set_up_game_image_addresses
	.section .text.set_up_game_image_addresses,"ax",@progbits
	.globl set_up_game_image_addresses
	.type set_up_game_image_addresses,@function
set_up_game_image_addresses:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + malloc]
	lea rsi, [rip + free]
	call set_catalogue_allocator
	mov qword ptr [rip + long_2d96b8], rbx
	lea rax, [rbx + 185008128]
	mov qword ptr [rip + long_2d96c0], rax
	lea rdi, [rip + data_2d96d0]
	mov edx, 1040
	xor esi, esi
	call memset
	call get_weather_watch_target
	test rax, rax
	je .L5bbab
	lea rdi, [rip + data_2d96d0]
	mov edx, 1040
	mov rsi, rax
	call memcpy_import
.L5bbab:
	add rbx, 179593536
	lea rsi, [rip + data_2d96d0]
	mov edx, 1040
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp memcpy_import
	.size set_up_game_image_addresses, . - set_up_game_image_addresses
.endif

// Stores the mailbox address at a fixed place and schedules its polling.
.ifndef FROM_C_publish_command_mailbox
	.section .text.publish_command_mailbox,"ax",@progbits
	.globl publish_command_mailbox
	.type publish_command_mailbox,@function
publish_command_mailbox:
	push rbp
	mov rbp, rsp
	lea rax, [rip + host_start_int_3ed148]
	mov qword ptr [rip + inside_f0], rax
	lea rdi, [rip + poll_command_mailbox_tick]
	xor esi, esi
	pop rbp
	jmp schedule_tick_callback
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size publish_command_mailbox, . - publish_command_mailbox
.endif

// Reschedules itself every tick to poll the command mailbox.
.ifndef FROM_C_poll_command_mailbox_tick
	.section .text.poll_command_mailbox_tick,"ax",@progbits
	.globl poll_command_mailbox_tick
	.type poll_command_mailbox_tick,@function
poll_command_mailbox_tick:
	push rbp
	mov rbp, rsp
	call process_command_mailbox
	lea rdi, [rip + poll_command_mailbox_tick]
	xor esi, esi
	pop rbp
	jmp schedule_tick_callback
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size poll_command_mailbox_tick, . - poll_command_mailbox_tick
.endif

// Writes the latest spawn request into the mailbox's ring of records.
.ifndef FROM_C_record_spawn_request
	.section .text.record_spawn_request,"ax",@progbits
	.globl record_spawn_request
	.type record_spawn_request,@function
record_spawn_request:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rcx, [rip + host_start_int_3ed148]
	mov rdi, qword ptr [rip + host_start_long_3ed1e0]
	movzx r8d, dil
	shl r8d, 5
	movups xmm0, xmmword ptr [rdx]
	mov qword ptr [r8 + rcx + 160], rsi
	movups xmmword ptr [r8 + rcx + 168], xmm0
	mov qword ptr [r8 + rcx + 184], rax
	inc rdi
	mov qword ptr [rip + host_start_long_3ed1e0], rdi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size record_spawn_request, . - record_spawn_request
.endif

// Reads new commands from the mailbox and runs them, such as a spawn measurement.
.ifndef FROM_C_process_command_mailbox
	.section .text.process_command_mailbox,"ax",@progbits
	.globl process_command_mailbox
	.type process_command_mailbox,@function
process_command_mailbox:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2056
	mov ebx, dword ptr [rip + host_start_int_3ed148]
	cmp ebx, dword ptr [rip + host_start_int_3ed14c]
	je .Lffc44
	mov qword ptr [rip + host_start_long_3ed1d8], 0
	mov rdi, qword ptr [rip + host_start_long_3ed158]
	cmp rdi, 1
	jne .Lffb19
	mov rax, qword ptr [rip + host_start_long_3ed168]
	xor esi, esi
	cmp rax, 256
	ja .Lffb0d
	mov rcx, qword ptr [rip + host_start_long_3ed1e0]
	cmp rcx, 256
	mov edx, 256
	cmovb rdx, rcx
	test eax, eax
	je .Lffafe
	test rcx, rcx
	je .Lffafe
	dec rcx
	xor esi, esi
	mov edi, 1
	lea r8, [rip + host_start_int_3ed148]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lffac0:
	movzx r9d, cl
	mov r10d, r9d
	shl r10d, 5
	cmp qword ptr [r10 + r8 + 184], 3
	jne .Lffaef
	shl r9d, 5
	mov r9, qword ptr [r9 + r8 + 160]
	movsxd r10, esi
	inc esi
	mov qword ptr [rbp + 8*r10 - 2096], r9
.Lffaef:
	cmp rdi, rdx
	jae .Lffafe
	inc rdi
	dec rcx
	cmp esi, eax
	jl .Lffac0
.Lffafe:
	lea rdi, [rbp - 2096]
	call start_spawn_measurement
	movzx esi, al
.Lffb0d:
	mov qword ptr [rip + host_start_long_3ed1d8], rsi
	jmp .Lffc3e
.Lffb19:
	cmp dword ptr [rip + host_start_int_3ed154], 12
	ja .Lffc3e
	call lookup_native_hash_value
	test rax, rax
	je .Lffc3e
	mov rax, qword ptr [rip + host_start_long_3ed1e0]
	cmp rax, 256
	mov r14d, 256
	cmovb r14, rax
	mov ecx, dword ptr [rip + host_start_int_3ed150]
	test ecx, ecx
	je .Lffc56
	test rax, rax
	je .Lffc3e
	xor r15d, r15d
	lea r12, [rip + host_start_int_3ed148]
	jmp .Lffb98
	.byte 0x66,0x90
.Lffb70:
	mov rdx, qword ptr [rax]
	mov qword ptr [rip + host_start_long_3ed1c8], rdx
	mov rax, qword ptr [rax + 8]
.Lffb7e:
	mov qword ptr [rip + host_start_long_3ed1d0], rax
	inc qword ptr [rip + host_start_long_3ed1d8]
.Lffb8c:
	inc r15
	cmp r15, r14
	je .Lffc3e
.Lffb98:
	mov r13, r15
	shl r13, 5
	mov eax, ecx
	cmp qword ptr [r13 + r12 + 184], rax
	jne .Lffb8c
	mov rax, qword ptr [rip + host_start_long_3ed160]
	test rax, rax
	je .Lffbc7
	lea rdx, [r12 + r13]
	add rdx, 160
	cmp qword ptr [rdx], rax
	jne .Lffb8c
.Lffbc7:
	mov rdi, qword ptr [rip + host_start_long_3ed158]
	call begin_native_call_context
	mov rdi, qword ptr [r13 + r12 + 168]
	call add_native_call_argument
	mov rdi, qword ptr [r13 + r12 + 176]
	call add_native_call_argument
	cmp dword ptr [rip + host_start_int_3ed154], 0
	je .Lffc18
	xor r13d, r13d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lffc00:
	mov rdi, qword ptr [r12 + 8*r13 + 32]
	call add_native_call_argument
	inc r13
	mov eax, dword ptr [rip + host_start_int_3ed154]
	cmp r13, rax
	jb .Lffc00
.Lffc18:
	call run_prepared_native_handler
	mov ecx, dword ptr [rip + host_start_int_3ed150]
	test rax, rax
	jne .Lffb70
	mov qword ptr [rip + host_start_long_3ed1c8], 0
	xor eax, eax
	jmp .Lffb7e
.Lffc3e:
	mov dword ptr [rip + host_start_int_3ed14c], ebx
.Lffc44:
	add rsp, 2056
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lffc56:
	mov rdi, qword ptr [rip + host_start_long_3ed158]
	call begin_native_call_context
	cmp dword ptr [rip + host_start_int_3ed154], 0
	je .Lffc98
	xor r14d, r14d
	lea r15, [rip + host_start_int_3ed148]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lffc80:
	mov rdi, qword ptr [r15 + 8*r14 + 32]
	call add_native_call_argument
	inc r14
	mov eax, dword ptr [rip + host_start_int_3ed154]
	cmp r14, rax
	jb .Lffc80
.Lffc98:
	call run_prepared_native_handler
	test rax, rax
	je .Lffcb2
	mov rcx, qword ptr [rax]
	mov qword ptr [rip + host_start_long_3ed1c8], rcx
	mov rax, qword ptr [rax + 8]
	jmp .Lffcbf
.Lffcb2:
	mov qword ptr [rip + host_start_long_3ed1c8], 0
	xor eax, eax
.Lffcbf:
	mov qword ptr [rip + host_start_long_3ed1d0], rax
	mov rsi, qword ptr [rip + host_start_long_3ed1d8]
	inc rsi
	jmp .Lffb0d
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
	.size process_command_mailbox, . - process_command_mailbox
.endif
