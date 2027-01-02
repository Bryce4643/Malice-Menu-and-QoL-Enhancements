// The exact code of loader/settings.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Loads saved VI-Patches unless the game closed right after them twice in a row.
.ifndef FROM_C_check_vipatch_crash_guard
	.section .text.check_vipatch_crash_guard,"ax",@progbits
	.globl check_vipatch_crash_guard
	.type check_vipatch_crash_guard,@function
check_vipatch_crash_guard:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea rdi, [rip + aDataLeonidaCon_4]
	lea rsi, [rip + modes]
	call qword ptr [rip + fopen_ptr]
	mov dword ptr [rbp - 48], 0
	test rax, rax
	je .L12eb7
	mov rbx, rax
	mov rdi, rax
	lea rsi, [rip + aD_0]
	lea rdx, [rbp - 48]
	xor eax, eax
	call qword ptr [rip + fscanf_ptr]
	cmp eax, 1
	jne .L12e55
	cmp dword ptr [rbp - 48], 0
	jg .L12e5c
.L12e55:
	mov dword ptr [rbp - 48], 1
.L12e5c:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	mov eax, dword ptr [rbp - 48]
	mov esi, 99
	mov qword ptr [rip + vipatch_applying_since], 0
	cmp eax, 99
	cmovl esi, eax
	test eax, eax
	je .L12f85
	cmp eax, 1
	jg .L12ec7
	mov ecx, dword ptr [rip + vipatch_config_mask]
	test ecx, 4261406655
	je .L12ec7
	and ecx, 4294961151
	lea rdi, [rip + aViPatchesTheGa_0]
	mov edx, 2
	xor eax, eax
	call log_printf
	jmp .L12f85
.L12eb7:
	mov qword ptr [rip + vipatch_applying_since], 0
	jmp .L12f85
.L12ec7:
	lea rdi, [rip + aDataLeonidaCon_4]
	call qword ptr [rip + remove_ptr]
	mov edx, 4261406655
	and edx, dword ptr [rip + vipatch_config_mask]
	mov qword ptr [rip + vipatch_applying_since], 0
	je .L12f85
	lea rdi, [rip + aViPatchesNotPu]
	mov esi, 2
	xor eax, eax
	call log_printf
	lea rdi, [rip + aViPatchesNotAp]
	xor eax, eax
	call notify_and_log
	mov ebx, 6208
	and ebx, dword ptr [rip + vipatch_config_mask]
	lea r14, [rbp - 48]
	lea rdx, [rip + a08x]
	mov esi, 16
	xor eax, eax
	mov rdi, r14
	or ebx, 33554432
	mov ecx, ebx
	call qword ptr [rip + snprintf_ptr]
	lea r15, [rip + filename]
	mov rsi, r14
	mov edx, eax
	mov rdi, r15
	call write_file_atomically
	test eax, eax
	lea rdx, [rip + aOk]
	lea rcx, [rip + aFailedErrno]
	lea rdi, [rip + aViPatchesSaved]
	mov esi, ebx
	mov dword ptr [rip + vipatch_config_mask], ebx
	cmove rcx, rdx
	neg eax
	mov rdx, r15
	mov r8d, eax
	xor eax, eax
	call log_printf
.L12f85:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size check_vipatch_crash_guard, . - check_vipatch_crash_guard
.endif

// Reads the saved theme file and formats the theme and variant names.
.ifndef FROM_C_read_saved_theme_name
	.section .text.read_saved_theme_name,"ax",@progbits
	.globl read_saved_theme_name
	.type read_saved_theme_name,@function
read_saved_theme_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 512
	lea rdi, [rip + aDataLeonidaCon_5]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L14159
	lea rdi, [rbp - 528]
	mov esi, 1
	mov edx, 512
	mov rcx, rax
	mov r14, rax
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	mov rbx, rax
	call qword ptr [rip + fclose_ptr]
	cmp ebx, 12
	jl .L14159
	xor eax, eax
	cmp dword ptr [rbp - 528], 826823756
	jne .L1415b
	mov ecx, dword ptr [rbp - 524]
	movzx edx, cx
	cmp edx, 1
	jne .L1415b
	cmp ecx, 13107200
	jb .L1415b
	shr ecx, 16
	add ebx, -12
	mov edx, 0
	lea esi, [rcx - 1]
	cmp esi, ebx
	jae .L1415d
	mov eax, dword ptr [rbp - 520]
	mov edx, 2166136261
	xor esi, esi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14110:
	movzx edi, byte ptr [rbp + rsi - 516]
	inc rsi
	xor edi, edx
	imul edx, edi, 16777619
	cmp rcx, rsi
	jne .L14110
	cmp edx, eax
	jne .L14159
	movzx eax, byte ptr [rbp - 317]
	movzx edx, byte ptr [rbp - 318]
	xor edi, edi
	lea esi, [rax - 1]
	lea ecx, [rdx - 1]
	dec rdx
	dec rax
	cmp sil, 5
	cmovae rax, rdi
	cmp cl, 7
	cmovae rdx, rdi
	jmp .L1415d
.L14159:
	xor eax, eax
.L1415b:
	xor edx, edx
.L1415d:
	lea rax, [rax + 8*rax]
	lea rcx, [rip + settings_data_b00c20]
	lea rsi, [rip + aRight]
	lea rdi, [rip + loaded_version_or_theme_name]
	add rcx, rax
	lea rax, [rdx + 2*rdx]
	lea rdx, [rip + aSS_2]
	lea r8, [rsi + 2*rax]
	mov esi, 32
	xor eax, eax
	add rsp, 512
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + snprintf_ptr]
	.size read_saved_theme_name, . - read_saved_theme_name
.endif

// Writes the VI-Patch attempt marker file and notes the time.
.ifndef FROM_C_mark_vipatches_applying
	.section .text.mark_vipatches_applying,"ax",@progbits
	.globl mark_vipatches_applying
	.type mark_vipatches_applying,@function
mark_vipatches_applying:
	test dword ptr [rip + vipatch_config_mask], 4294961151
	je .L18f28
	push rbp
	mov rbp, rsp
	sub rsp, 16
	cmp qword ptr [rip + vipatch_applying_since], 0
	jne .L18eea
	lea rdi, [rip + aDataLeonidaCon_4]
	call increment_counter_file
.L18eea:
	lea rsi, [rbp - 16]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 16], 1000
	mulx rcx, rcx, qword ptr [rbp - 8]
	shr rcx, 18
	add rcx, rax
	or rcx, 1
	mov qword ptr [rip + vipatch_applying_since], rcx
	add rsp, 16
	pop rbp
.L18f28:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size mark_vipatches_applying, . - mark_vipatches_applying
.endif

// Removes the VI-Patch marker after the game has kept running for 60 seconds.
.ifndef FROM_C_clear_vipatch_crash_guard
	.section .text.clear_vipatch_crash_guard,"ax",@progbits
	.globl clear_vipatch_crash_guard
	.type clear_vipatch_crash_guard,@function
clear_vipatch_crash_guard:
	cmp qword ptr [rip + vipatch_applying_since], 0
	je .L23cf9
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rsi, [rbp - 16]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 16], 1000
	mulx rcx, rcx, qword ptr [rbp - 8]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + vipatch_applying_since]
	cmp rcx, 60001
	jb .L23cf4
	lea rdi, [rip + aDataLeonidaCon_4]
	call qword ptr [rip + remove_ptr]
	lea rdi, [rip + aViPatchesGameS]
	mov qword ptr [rip + vipatch_applying_since], 0
	call log_line
.L23cf4:
	add rsp, 16
	pop rbp
.L23cf9:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size clear_vipatch_crash_guard, . - clear_vipatch_crash_guard
.endif

// Saves the chosen VI-Patch bits to vipatch.cfg.
.ifndef FROM_C_save_vipatch_config
	.section .text.save_vipatch_config,"ax",@progbits
	.globl save_vipatch_config
	.type save_vipatch_config,@function
save_vipatch_config:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, edi
	lea r14, [rbp - 48]
	lea rdx, [rip + a08x]
	mov esi, 16
	xor eax, eax
	mov rdi, r14
	mov ecx, ebx
	call qword ptr [rip + snprintf_ptr]
	lea r15, [rip + filename]
	mov rsi, r14
	mov edx, eax
	mov rdi, r15
	call write_file_atomically
	test eax, eax
	lea rdx, [rip + aOk]
	lea rcx, [rip + aFailedErrno]
	lea rdi, [rip + aViPatchesSaved]
	mov esi, ebx
	mov dword ptr [rip + vipatch_config_mask], ebx
	cmove rcx, rdx
	neg eax
	mov rdx, r15
	mov r8d, eax
	xor eax, eax
	call log_printf
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size save_vipatch_config, . - save_vipatch_config
.endif

// Loads, saves or resets config.json for the menu, with a crash guard.
.ifndef FROM_C_handle_config_request
	.section .text.handle_config_request,"ax",@progbits
	.globl handle_config_request
	.type handle_config_request,@function
handle_config_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 776
	mov r13, r8
	mov r14d, ecx
	mov r12d, edx
	mov rbx, rsi
	mov r15d, edi
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	call create_data_folders
	lea rdi, [rip + aDataLeonidaCon_16]
	lea rsi, [rip + aDataLeonidaCon_17]
	lea rdx, [rbp - 800]
	call move_file_to_folder
	cmp byte ptr [rbp - 800], 0
	je .L36c55
	lea rdi, [rbp - 800]
	call log_line
.L36c55:
	cmp r15d, 8
	je .L36c9d
	cmp r15d, 7
	jne .L36cba
	add r12d, -4
	mov eax, 4294967291
	cmp r14d, r12d
	ja .L370ab
	add rbx, 4
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L36d98
	lea rsi, [rip + config_request_data]
	mov rdi, rbx
	mov edx, r14d
	xor ecx, ecx
	call copy_game_memory_direct
	jmp .L36db0
.L36c9d:
	lea rdi, [rip + aDataLeonidaCon_17]
	lea rsi, [rip + settings_text_a7b8ec]
	mov edx, 3
	call write_file_atomically
	jmp .L370ab
.L36cba:
	cmp r15d, 9
	jne .L36d24
	lea rdi, [rip + aDataLeonidaCon_3]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L36d24
	mov rdi, rax
	call qword ptr [rip + fclose_ptr]
	lea rdi, [rip + aDataLeonidaCon_3]
	call qword ptr [rip + remove_ptr]
	lea rdi, [rip + aLoadonstartFal]
	mov esi, 17
	call update_config_json
	lea rdi, [rip + aHelperConfigJs_0]
	call log_line
	lea rdi, [rip + aSavedSettingsN]
	xor eax, eax
	call notify_and_log
	mov eax, 4294967259
	jmp .L370ab
.L36d24:
	lea rdi, [rip + settings_data_39b4090]
	lea rsi, [rbp - 80]
	call read_config_file
	test eax, eax
	jne .L370ab
	mov rsi, qword ptr [rbp - 80]
	lea rax, [rbp - 44]
	lea rdi, [rip + settings_data_39b4090]
	lea rdx, [rip + config_patch_keys]
	lea r8, [rip + settings_data_3efa0d0]
	lea rcx, [rbp - 800]
	lea r9, [rbp - 48]
	mov qword ptr [rsp], rax
	call json_index_object
	test eax, eax
	je .L36dd1
	cmp eax, -86
	jne .L370ab
	mov esi, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 44]
	lea rdi, [rip + aHelperDataLeon_10]
	xor eax, eax
	call log_printf
	mov eax, 4294967210
	jmp .L370ab
.L36d98:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + config_request_data]
	mov rsi, rbx
	mov ecx, r14d
	call read_game_memory
.L36db0:
	test eax, eax
	mov eax, 4294967291
	jne .L370ab
	mov esi, r14d
	lea rdi, [rip + config_request_data]
	call update_config_json
	jmp .L370ab
.L36dd1:
	mov r14d, dword ptr [rbp - 800]
	lea rdi, [rip + config_patch_keys]
	lea rcx, [rip + compare_json_keys]
	mov edx, 40
	mov qword ptr [rbp - 64], r13
	mov rsi, r14
	call qword ptr [rip + qsort_ptr]
	mov qword ptr [rbp - 72], r14
	test r14, r14
	je .L36f12
	mov qword ptr [rbp - 56], rbx
	xor r13d, r13d
	lea r14, [rip + config_request_data]
	xor ebx, ebx
	lea r8, [rip + config_patch_keys]
	jmp .L36e2d
	.byte 0x66,0x90
.L36e20:
	inc rbx
	cmp rbx, qword ptr [rbp - 72]
	je .L36f17
.L36e2d:
	test rbx, rbx
	je .L36e50
	lea rax, [rbx + 4*rbx]
	mov rsi, qword ptr [r8 + 8*rax - 40]
	mov rdi, qword ptr [r8 + 8*rax]
	call qword ptr [rip + strcmp_ptr]
	lea r8, [rip + config_patch_keys]
	test eax, eax
	je .L36e20
.L36e50:
	lea rdx, [rbx + 4*rbx]
	mov rdi, qword ptr [r8 + 8*rdx + 16]
	movzx ecx, byte ptr [rdi]
	cmp ecx, 45
	je .L36e7c
	cmp ecx, 116
	je .L36e6b
	cmp ecx, 102
	jne .L36e75
.L36e6b:
	xor eax, eax
	cmp cl, 116
	sete al
	jmp .L36eaf
.L36e75:
	lea eax, [rcx - 48]
	cmp al, 9
	ja .L36e20
.L36e7c:
	xor esi, esi
	call qword ptr [rip + strtod_ptr]
	vmovsd xmm1, qword ptr [rip + long_aeeeb0]
	vucomisd xmm0, qword ptr [rip + long_aeeac0]
	mov ecx, 2147483647
	lea rdx, [rbx + 4*rbx]
	lea r8, [rip + config_patch_keys]
	vmaxsd xmm0, xmm1, xmm0
	vcvttsd2si eax, xmm0
	cmovae eax, ecx
.L36eaf:
	lea rcx, [r8 + 8*rdx]
	mov rdx, qword ptr [rcx]
	mov ecx, 2166136261
	test rdx, rdx
	je .L36ee7
	movzx esi, byte ptr [rdx]
	test sil, sil
	je .L36ee7
	inc rdx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L36ed0:
	movzx esi, sil
	xor esi, ecx
	imul ecx, esi, 16777619
	movzx esi, byte ptr [rdx]
	inc rdx
	test sil, sil
	jne .L36ed0
.L36ee7:
	lea edx, [8*r13 + 16]
	cmp edx, r12d
	ja .L37059
	lea edx, [r13 + 1]
	shl r13d, 3
	mov dword ptr [r13 + r14 + 8], ecx
	mov dword ptr [r13 + r14 + 12], eax
	mov r13d, edx
	jmp .L36e20
.L36f12:
	xor r13d, r13d
	jmp .L36f65
.L36f17:
	mov rbx, qword ptr [rbp - 56]
	cmp r13d, 2
	jb .L36f65
	mov eax, r13d
	mov ecx, 1
	mov edx, 8
	jmp .L36f3c
.L36f30:
	inc rcx
	add rdx, 8
	cmp rcx, rax
	je .L36f65
.L36f3c:
	mov rsi, rdx
	nop
.L36f40:
	mov edi, esi
	and edi, -8
	mov r8d, dword ptr [rdi + r14]
	cmp r8d, dword ptr [rdi + r14 + 8]
	jbe .L36f30
	vpermilps xmm0, xmmword ptr [rdi + r14], 78
	add rsi, -8
	vmovupd xmmword ptr [rdi + r14], xmm0
	jne .L36f40
	jmp .L36f30
.L36f65:
	mov rax, qword ptr [rbp - 64]
	lea ecx, [8*r13 + 8]
	mov dword ptr [rip + config_request_data], r13d
	mov dword ptr [rip + settings_int_3ab40a4], 0
	mov dword ptr [rax], ecx
	cmp r15d, 9
	jne .L3706a
	mov eax, dword ptr [rip + config_request_data]
	test eax, eax
	je .L3706a
	mov qword ptr [rbp - 56], rbx
	lea rbx, [rip + config_request_data]
	lea r15, [rbp - 800]
	movabs r14, 4835703278458516699
	xor r12d, r12d
	xor r13d, r13d
	jmp .L36fd2
.L36fc0:
	inc r13
	mov ecx, eax
	add r12, 8
	cmp r13, rcx
	jae .L37060
.L36fd2:
	mov ecx, r12d
	and ecx, -8
	cmp dword ptr [rcx + rbx + 8], 4037405496
	jne .L36fc0
	cmp dword ptr [rcx + rbx + 12], 0
	je .L36fc0
	xor edi, edi
	call qword ptr [rip + time_ptr]
	mov rcx, rax
	mov esi, 32
	mov rdi, r15
	lea rdx, [rip + aLu]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aDataLeonidaCon_3]
	mov rsi, r15
	mov edx, eax
	call write_file_atomically
	mov edi, 4
	lea rsi, [rbp - 96]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, r14
	imul rax, qword ptr [rbp - 96], 1000
	mulx rcx, rcx, qword ptr [rbp - 88]
	shr rcx, 18
	add rcx, rax
	mov eax, dword ptr [rip + config_request_data]
	or rcx, 1
	mov qword ptr [rip + risky_option_started_at], rcx
	jmp .L36fc0
.L37059:
	mov eax, 4294967269
	jmp .L370ab
.L37060:
	mov rax, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 56]
	mov ecx, dword ptr [rax]
.L3706a:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	je .L3708b
	mov edx, ecx
	lea rsi, [rip + config_request_data]
	mov rdi, rbx
	mov ecx, 1
	call copy_game_memory_direct
	jmp .L370a0
.L3708b:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + config_request_data]
	mov rsi, rbx
	call write_game_memory
.L370a0:
	xor ecx, ecx
	test eax, eax
	sete cl
	lea eax, [rcx + 4*rcx - 5]
.L370ab:
	add rsp, 776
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
	.size handle_config_request, . - handle_config_request
.endif

// Merges key=value settings from the menu into config.json.
.ifndef FROM_C_update_config_json
	.section .text.update_config_json,"ax",@progbits
	.globl update_config_json
	.type update_config_json,@function
update_config_json:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, rsi
	mov r15, rdi
	lea rdi, [rip + settings_data_3ab80a0]
	lea rsi, [rbp - 80]
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 52], 0
	call read_config_file
	test eax, eax
	je .L422f8
.L422e9:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L422f8:
	mov rsi, qword ptr [rbp - 80]
	lea rbx, [rip + config_json_keys]
	lea rax, [rbp - 52]
	lea rdi, [rip + settings_data_3ab80a0]
	lea r8, [rip + settings_data_3cd00b0]
	lea rcx, [rbp - 60]
	lea r9, [rbp - 56]
	mov rdx, rbx
	mov qword ptr [rsp], rax
	call json_index_object
	test eax, eax
	je .L4234d
	cmp eax, -86
	jne .L422e9
	mov esi, dword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 52]
	lea rdi, [rip + aHelperDataLeon_11]
	xor eax, eax
	call log_printf
	mov eax, 4294967210
	jmp .L422e9
.L4234d:
	mov eax, dword ptr [rbp - 60]
	mov qword ptr [rbp - 48], rax
	test r14, r14
	je .L42426
	add r14, r15
	jmp .L4237f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L42370:
	inc rax
	mov r15, rax
	cmp rax, r14
	jae .L42426
.L4237f:
	mov r12, qword ptr [rip + memchr_ptr]
	mov r13, r14
	mov rdi, r15
	mov esi, 61
	sub r13, r15
	mov rdx, r13
	call r12
	mov rcx, r12
	mov rdi, r15
	mov esi, 10
	mov rdx, r13
	mov r12, rax
	call rcx
	mov r8, qword ptr [rbp - 48]
	test rax, rax
	cmove rax, r14
	cmp r8d, 2048
	je .L42619
	cmp r12, r15
	jbe .L42370
	test r12, r12
	je .L42370
	cmp r12, rax
	jae .L42370
	mov ecx, r8d
	mov esi, r12d
	lea rdx, [r12 + 1]
	not r12d
	lea edi, [r8 - 2147483648]
	inc r8d
	lea rcx, [rcx + 4*rcx]
	sub esi, r15d
	add r12d, eax
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbx + 8*rcx], r15
	mov qword ptr [rbx + 8*rcx + 8], 0
	mov qword ptr [rbx + 8*rcx + 16], rdx
	mov dword ptr [rbx + 8*rcx + 24], esi
	mov dword ptr [rbx + 8*rcx + 28], 0
	mov dword ptr [rbx + 8*rcx + 32], r12d
	mov dword ptr [rbx + 8*rcx + 36], edi
	jmp .L42370
.L42426:
	mov rax, qword ptr [rbp - 48]
	test eax, eax
	je .L42507
	mov eax, eax
	lea r15, [rip + settings_data_3dd00c0]
	xor r13d, r13d
	mov qword ptr [rbp - 72], rax
	lea rax, [8*rax]
	lea r14, [rax + 4*rax]
	jmp .L4245d
.L42450:
	add r15, 64
	add r13, 40
	cmp r14, r13
	je .L42495
.L4245d:
	cmp qword ptr [r13 + rbx + 8], 0
	jne .L42450
	mov eax, dword ptr [r13 + rbx + 24]
	mov ecx, 63
	mov rsi, qword ptr [r13 + rbx]
	mov rdi, r15
	cmp eax, 63
	cmovge eax, ecx
	movsxd r12, eax
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r15 + r12], 0
	mov qword ptr [r13 + rbx], r15
	jmp .L42450
.L42495:
	mov rsi, qword ptr [rbp - 72]
	lea rdi, [rip + config_json_keys]
	lea rcx, [rip + compare_json_keys]
	mov edx, 40
	call qword ptr [rip + qsort_ptr]
	mov rsi, qword ptr [rip + settings_long_3cbc0b8]
	mov byte ptr [rip + config_json_output], 123
	mov word ptr [rip + settings_short_3bb80b1], 8202
	mov byte ptr [rip + settings_byte_3bb80b3], 32
	test rsi, rsi
	je .L4258a
	movsxd rdx, dword ptr [rip + settings_int_3cbc0cc]
	mov rbx, qword ptr [rbp - 48]
	lea r15, [rdx + 4]
	cmp r15, 1064960
	ja .L42619
	lea rdi, [rip + settings_byte_3bb80b4]
	call qword ptr [rip + memcpy_ptr]
	jmp .L425ea
.L42507:
	lea rdi, [rip + config_json_keys]
	lea rcx, [rip + compare_json_keys]
	mov edx, 40
	xor esi, esi
	call qword ptr [rip + qsort_ptr]
	lea rax, [rip + settings_text_a79b8c]
	mov byte ptr [rip + config_json_output], 123
	mov r15d, 2
	mov r12d, 1
	mov qword ptr [rbp - 48], rax
.L42540:
	lea rbx, [r15 + r12]
	cmp rbx, 1064960
	ja .L42619
	mov rsi, qword ptr [rbp - 48]
	lea r13, [rip + config_json_output]
	mov rdx, r15
	add r12, r13
	mov rdi, r12
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rip + aDataLeonidaCon_17]
	mov rsi, r13
	mov edx, ebx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_file_atomically
.L4258a:
	mov r15, qword ptr [rip + config_json_keys]
	mov byte ptr [rip + settings_byte_3bb80b4], 34
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rax - 1064956]
	cmp rcx, -1064961
	jb .L42619
	lea rdi, [rip + settings_data_3bb80b5]
	mov rsi, r15
	mov rdx, rax
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	lea r15, [rax + 6]
	cmp r15, 1064960
	ja .L42619
	lea rcx, [rip + config_json_output]
	mov byte ptr [rax + rcx + 5], 34
.L425ea:
	cmp r15, 1064958
	ja .L42619
	movsxd rdx, dword ptr [rip + settings_int_3cbc0d0]
	lea rax, [rip + config_json_output]
	mov word ptr [r15 + rax], 8250
	add r15, 2
	lea r12, [r15 + rdx]
	cmp r12, 1064960
	jbe .L42623
.L42619:
	mov eax, 4294967269
	jmp .L422e9
.L42623:
	mov rsi, qword ptr [rip + settings_long_3cbc0c0]
	add r15, rax
	mov rdi, r15
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + settings_text_a85c38]
	mov r15d, 3
	mov qword ptr [rbp - 48], rax
	cmp ebx, 1
	je .L42540
	mov ebx, 40
	lea r13, [rip + config_json_keys]
	jmp .L42686
.L4265e:
	lea rax, [rip + config_json_keys]
	add r13, rcx
	mov rsi, qword ptr [rbx + rax + 16]
	mov rdi, r13
	mov r13, rax
	call qword ptr [rip + memcpy_ptr]
.L42679:
	add rbx, 40
	cmp r14, rbx
	je .L42540
.L42686:
	mov rsi, qword ptr [rbx + r13 - 40]
	mov rdi, qword ptr [rbx + r13]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L42679
	lea rcx, [rip + config_json_output]
	cmp r12, 1064956
	ja .L42619
	lea rax, [rip + config_json_keys]
	lea rdi, [r12 + 4]
	mov dword ptr [r12 + rcx], 538970668
	mov rsi, qword ptr [rbx + rax + 8]
	test rsi, rsi
	je .L426f3
	movsxd rdx, dword ptr [rbx + rax + 28]
	lea r13, [rdi + rdx]
	cmp r13, 1064960
	ja .L42619
	add rdi, rcx
	call qword ptr [rip + memcpy_ptr]
	lea rcx, [rip + config_json_output]
	jmp .L4276d
.L426f3:
	cmp rdi, 1064960
	je .L42619
	lea rax, [rip + config_json_keys]
	mov byte ptr [rdi + rcx], 34
	add r12, 5
	mov r13, qword ptr [rbx + rax]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	lea rcx, [rax + r12]
	cmp rcx, 1064960
	lea rcx, [rip + config_json_output]
	ja .L42619
	lea rdi, [rcx + r12]
	mov rsi, r13
	mov rdx, rax
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	lea rcx, [rip + config_json_output]
	lea r13, [rax + r12 + 1]
	cmp r13, 1064960
	ja .L42619
	add rax, r12
	mov byte ptr [rax + rcx], 34
.L4276d:
	cmp r13, 1064958
	ja .L42619
	lea rax, [rip + config_json_keys]
	mov word ptr [r13 + rcx], 8250
	add r13, 2
	movsxd rdx, dword ptr [rbx + rax + 32]
	lea r12, [r13 + rdx]
	cmp r12, 1064960
	jbe .L4265e
	jmp .L42619
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size update_config_json, . - update_config_json
.endif

// Reads config.json into a buffer.
.ifndef FROM_C_read_config_file
	.section .text.read_config_file,"ax",@progbits
	.globl read_config_file
	.type read_config_file,@function
read_config_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r15, rdi
	lea rdi, [rip + aDataLeonidaCon_17]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	mov qword ptr [rbx], 0
	test rax, rax
	je .L42816
	mov esi, 1
	mov edx, 1048577
	mov rdi, r15
	mov rcx, rax
	mov r14, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov qword ptr [rbx], rax
	cmp dword ptr [rcx], 0
	je .L42835
	mov rdi, r14
	call qword ptr [rip + ferror_ptr]
	mov r15d, eax
	jmp .L42840
.L42816:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	cmp dword ptr [rcx], 2
	je .L42864
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .L42864
.L42835:
	mov eax, 262
	bextr r15d, dword ptr [r14 + 16], eax
.L42840:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov eax, 4294967291
	test r15d, r15d
	jne .L42864
	xor ecx, ecx
	cmp qword ptr [rbx], 1048577
	mov eax, 4294967269
	cmovb eax, ecx
.L42864:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size read_config_file, . - read_config_file
.endif

// Reads or writes two online privacy settings in vi2gether.cfg.
.ifndef FROM_C_load_or_save_online_config
	.section .text.load_or_save_online_config,"ax",@progbits
	.globl load_or_save_online_config
	.type load_or_save_online_config,@function
load_or_save_online_config:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	test edi, edi
	lea rax, [rip + aRb]
	lea rsi, [rip + aWb]
	mov r14d, edi
	lea rdi, [rip + aDataLeonidaCon_13]
	cmove rsi, rax
	call qword ptr [rip + fopen_ptr]
	cmp byte ptr [rip + is_voice_chat_enabled], 0
	mov rbx, rax
	movzx eax, byte ptr [rip + data_356629c]
	mov byte ptr [rbp - 18], al
	sete al
	cmp dword ptr [rip + is_voice_option_enabled], 0
	sete cl
	add cl, cl
	or cl, al
	mov byte ptr [rbp - 17], cl
	test rbx, rbx
	je .L6a0d9
	lea rdi, [rbp - 18]
	mov esi, 1
	mov edx, 2
	mov rcx, rbx
	test r14d, r14d
	je .L6a0e2
	call qword ptr [rip + fwrite_ptr]
.L6a0c8:
	mov rdi, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + fclose_ptr]
.L6a0d9:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L6a0e2:
	call qword ptr [rip + fread_ptr]
	test rax, rax
	je .L6a0c8
	movzx ecx, byte ptr [rbp - 18]
	cmp ecx, 2
	ja .L6a0fc
	mov dword ptr [rip + data_356629c], ecx
.L6a0fc:
	cmp rax, 2
	jne .L6a0c8
	movzx eax, byte ptr [rbp - 17]
	mov ecx, eax
	not cl
	and cl, 1
	mov byte ptr [rip + is_voice_chat_enabled], cl
	xor ecx, ecx
	test al, 2
	sete cl
	mov dword ptr [rip + is_voice_option_enabled], ecx
	jmp .L6a0c8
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
	int3
	int3
	int3
	.size load_or_save_online_config, . - load_or_save_online_config
.endif

// Loads saved VI-Patches unless the game closed right after them twice in a row.
.ifndef FROM_C_check_vipatch_crash_guard_7f9c0
	.section .text.check_vipatch_crash_guard_7f9c0,"ax",@progbits
	.globl check_vipatch_crash_guard_7f9c0
	.type check_vipatch_crash_guard_7f9c0,@function
check_vipatch_crash_guard_7f9c0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	lea rdi, [rip + aDataLeonidaCon_4]
	lea rsi, [rip + modes]
	call qword ptr [rip + fopen_ptr]
	mov dword ptr [rbp - 48], 0
	test rax, rax
	je .L7fa77
	mov rbx, rax
	mov rdi, rax
	lea rsi, [rip + aD_0]
	lea rdx, [rbp - 48]
	xor eax, eax
	call qword ptr [rip + fscanf_ptr]
	cmp eax, 1
	jne .L7fa15
	cmp dword ptr [rbp - 48], 0
	jg .L7fa1c
.L7fa15:
	mov dword ptr [rbp - 48], 1
.L7fa1c:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	mov eax, dword ptr [rbp - 48]
	mov esi, 99
	mov qword ptr [rip + vipatch_applying_since_v1003], 0
	cmp eax, 99
	cmovl esi, eax
	test eax, eax
	je .L7fb45
	cmp eax, 1
	jg .L7fa87
	mov ecx, dword ptr [rip + vipatch_config_mask_v1003]
	test ecx, 4261406655
	je .L7fa87
	and ecx, 4294961151
	lea rdi, [rip + aViPatchesTheGa_0]
	mov edx, 2
	xor eax, eax
	call log_printf_7eef0
	jmp .L7fb45
.L7fa77:
	mov qword ptr [rip + vipatch_applying_since_v1003], 0
	jmp .L7fb45
.L7fa87:
	lea rdi, [rip + aDataLeonidaCon_4]
	call qword ptr [rip + remove_ptr]
	mov edx, 4261406655
	and edx, dword ptr [rip + vipatch_config_mask_v1003]
	mov qword ptr [rip + vipatch_applying_since_v1003], 0
	je .L7fb45
	lea rdi, [rip + aViPatchesNotPu]
	mov esi, 2
	xor eax, eax
	call log_printf_7eef0
	lea rdi, [rip + aViPatchesNotAp]
	xor eax, eax
	call notify_and_log_7efb0
	mov ebx, 6208
	and ebx, dword ptr [rip + vipatch_config_mask_v1003]
	lea r14, [rbp - 48]
	lea rdx, [rip + a08x]
	mov esi, 16
	xor eax, eax
	mov rdi, r14
	or ebx, 33554432
	mov ecx, ebx
	call qword ptr [rip + snprintf_ptr]
	lea r15, [rip + filename]
	mov rsi, r14
	mov edx, eax
	mov rdi, r15
	call write_file_atomically_93410
	test eax, eax
	lea rdx, [rip + aOk]
	lea rcx, [rip + aFailedErrno]
	lea rdi, [rip + aViPatchesSaved]
	mov esi, ebx
	mov dword ptr [rip + vipatch_config_mask_v1003], ebx
	cmove rcx, rdx
	neg eax
	mov rdx, r15
	mov r8d, eax
	xor eax, eax
	call log_printf_7eef0
.L7fb45:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size check_vipatch_crash_guard_7f9c0, . - check_vipatch_crash_guard_7f9c0
.endif

// Reads the saved theme file and formats the theme and variant names.
.ifndef FROM_C_read_saved_theme_name_80c20
	.section .text.read_saved_theme_name_80c20,"ax",@progbits
	.globl read_saved_theme_name_80c20
	.type read_saved_theme_name_80c20,@function
read_saved_theme_name_80c20:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 512
	lea rdi, [rip + aDataLeonidaCon_5]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L80d19
	lea rdi, [rbp - 528]
	mov esi, 1
	mov edx, 512
	mov rcx, rax
	mov r14, rax
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	mov rbx, rax
	call qword ptr [rip + fclose_ptr]
	cmp ebx, 12
	jl .L80d19
	xor eax, eax
	cmp dword ptr [rbp - 528], 826823756
	jne .L80d1b
	mov ecx, dword ptr [rbp - 524]
	movzx edx, cx
	cmp edx, 1
	jne .L80d1b
	cmp ecx, 13107200
	jb .L80d1b
	shr ecx, 16
	add ebx, -12
	mov edx, 0
	lea esi, [rcx - 1]
	cmp esi, ebx
	jae .L80d1d
	mov eax, dword ptr [rbp - 520]
	mov edx, 2166136261
	xor esi, esi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L80cd0:
	movzx edi, byte ptr [rbp + rsi - 516]
	inc rsi
	xor edi, edx
	imul edx, edi, 16777619
	cmp rcx, rsi
	jne .L80cd0
	cmp edx, eax
	jne .L80d19
	movzx eax, byte ptr [rbp - 317]
	movzx edx, byte ptr [rbp - 318]
	xor edi, edi
	lea esi, [rax - 1]
	lea ecx, [rdx - 1]
	dec rdx
	dec rax
	cmp sil, 5
	cmovae rax, rdi
	cmp cl, 7
	cmovae rdx, rdi
	jmp .L80d1d
.L80d19:
	xor eax, eax
.L80d1b:
	xor edx, edx
.L80d1d:
	lea rax, [rax + 8*rax]
	lea rcx, [rip + settings_data_b468e0]
	lea rsi, [rip + aRight_0]
	lea rdi, [rip + loaded_version_or_theme_name_v1003]
	add rcx, rax
	lea rax, [rdx + 2*rdx]
	lea rdx, [rip + aSS_2]
	lea r8, [rsi + 2*rax]
	mov esi, 32
	xor eax, eax
	add rsp, 512
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + snprintf_ptr]
	.size read_saved_theme_name_80c20, . - read_saved_theme_name_80c20
.endif

// Writes the VI-Patch attempt marker file and notes the time.
.ifndef FROM_C_mark_vipatches_applying_85a80
	.section .text.mark_vipatches_applying_85a80,"ax",@progbits
	.globl mark_vipatches_applying_85a80
	.type mark_vipatches_applying_85a80,@function
mark_vipatches_applying_85a80:
	test dword ptr [rip + vipatch_config_mask_v1003], 4294961151
	je .L85ae8
	push rbp
	mov rbp, rsp
	sub rsp, 16
	cmp qword ptr [rip + vipatch_applying_since_v1003], 0
	jne .L85aaa
	lea rdi, [rip + aDataLeonidaCon_4]
	call increment_counter_file_81f90
.L85aaa:
	lea rsi, [rbp - 16]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 16], 1000
	mulx rcx, rcx, qword ptr [rbp - 8]
	shr rcx, 18
	add rcx, rax
	or rcx, 1
	mov qword ptr [rip + vipatch_applying_since_v1003], rcx
	add rsp, 16
	pop rbp
.L85ae8:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size mark_vipatches_applying_85a80, . - mark_vipatches_applying_85a80
.endif

// Removes the VI-Patch marker after the game has kept running for 60 seconds.
.ifndef FROM_C_clear_vipatch_crash_guard_90840
	.section .text.clear_vipatch_crash_guard_90840,"ax",@progbits
	.globl clear_vipatch_crash_guard_90840
	.type clear_vipatch_crash_guard_90840,@function
clear_vipatch_crash_guard_90840:
	cmp qword ptr [rip + vipatch_applying_since_v1003], 0
	je .L908b9
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rsi, [rbp - 16]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 16], 1000
	mulx rcx, rcx, qword ptr [rbp - 8]
	shr rcx, 18
	add rcx, rax
	sub rcx, qword ptr [rip + vipatch_applying_since_v1003]
	cmp rcx, 60001
	jb .L908b4
	lea rdi, [rip + aDataLeonidaCon_4]
	call qword ptr [rip + remove_ptr]
	lea rdi, [rip + aViPatchesGameS]
	mov qword ptr [rip + vipatch_applying_since_v1003], 0
	call log_line_7ede0
.L908b4:
	add rsp, 16
	pop rbp
.L908b9:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size clear_vipatch_crash_guard_90840, . - clear_vipatch_crash_guard_90840
.endif

// Saves the chosen VI-Patch bits to vipatch.cfg.
.ifndef FROM_C_save_vipatch_config_93510
	.section .text.save_vipatch_config_93510,"ax",@progbits
	.globl save_vipatch_config_93510
	.type save_vipatch_config_93510,@function
save_vipatch_config_93510:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, edi
	lea r14, [rbp - 48]
	lea rdx, [rip + a08x]
	mov esi, 16
	xor eax, eax
	mov rdi, r14
	mov ecx, ebx
	call qword ptr [rip + snprintf_ptr]
	lea r15, [rip + filename]
	mov rsi, r14
	mov edx, eax
	mov rdi, r15
	call write_file_atomically_93410
	test eax, eax
	lea rdx, [rip + aOk]
	lea rcx, [rip + aFailedErrno]
	lea rdi, [rip + aViPatchesSaved]
	mov esi, ebx
	mov dword ptr [rip + vipatch_config_mask_v1003], ebx
	cmove rcx, rdx
	neg eax
	mov rdx, r15
	mov r8d, eax
	xor eax, eax
	call log_printf_7eef0
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size save_vipatch_config_93510, . - save_vipatch_config_93510
.endif

// Loads, saves or resets config.json for the menu, with a crash guard.
.ifndef FROM_C_handle_config_request_a37b0
	.section .text.handle_config_request_a37b0,"ax",@progbits
	.globl handle_config_request_a37b0
	.type handle_config_request_a37b0,@function
handle_config_request_a37b0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 776
	mov r13, r8
	mov r14d, ecx
	mov r12d, edx
	mov rbx, rsi
	mov r15d, edi
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 44], 0
	call create_data_folders_92cf0
	lea rdi, [rip + aDataLeonidaCon_16]
	lea rsi, [rip + aDataLeonidaCon_17]
	lea rdx, [rbp - 800]
	call move_file_to_folder_92a00
	cmp byte ptr [rbp - 800], 0
	je .La3815
	lea rdi, [rbp - 800]
	call log_line_7ede0
.La3815:
	cmp r15d, 8
	je .La385d
	cmp r15d, 7
	jne .La387a
	add r12d, -4
	mov eax, 4294967291
	cmp r14d, r12d
	ja .La3c6b
	add rbx, 4
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .La3958
	lea rsi, [rip + config_request_data_v1003]
	mov rdi, rbx
	mov edx, r14d
	xor ecx, ecx
	call copy_game_memory_direct_944a0
	jmp .La3970
.La385d:
	lea rdi, [rip + aDataLeonidaCon_17]
	lea rsi, [rip + settings_text_a7b8ec]
	mov edx, 3
	call write_file_atomically_93410
	jmp .La3c6b
.La387a:
	cmp r15d, 9
	jne .La38e4
	lea rdi, [rip + aDataLeonidaCon_3]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .La38e4
	mov rdi, rax
	call qword ptr [rip + fclose_ptr]
	lea rdi, [rip + aDataLeonidaCon_3]
	call qword ptr [rip + remove_ptr]
	lea rdi, [rip + aLoadonstartFal]
	mov esi, 17
	call update_config_json_aee70
	lea rdi, [rip + aHelperConfigJs_0]
	call log_line_7ede0
	lea rdi, [rip + aSavedSettingsN]
	xor eax, eax
	call notify_and_log_7efb0
	mov eax, 4294967259
	jmp .La3c6b
.La38e4:
	lea rdi, [rip + settings_data_478a5b0]
	lea rsi, [rbp - 80]
	call read_config_file_af370
	test eax, eax
	jne .La3c6b
	mov rsi, qword ptr [rbp - 80]
	lea rax, [rbp - 44]
	lea rdi, [rip + settings_data_478a5b0]
	lea rdx, [rip + config_patch_keys_v1003]
	lea r8, [rip + settings_data_4cd05f0]
	lea rcx, [rbp - 800]
	lea r9, [rbp - 48]
	mov qword ptr [rsp], rax
	call json_index_object_af430
	test eax, eax
	je .La3991
	cmp eax, -86
	jne .La3c6b
	mov esi, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 44]
	lea rdi, [rip + aHelperDataLeon_10]
	xor eax, eax
	call log_printf_7eef0
	mov eax, 4294967210
	jmp .La3c6b
.La3958:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + config_request_data_v1003]
	mov rsi, rbx
	mov ecx, r14d
	call read_game_memory_81670
.La3970:
	test eax, eax
	mov eax, 4294967291
	jne .La3c6b
	mov esi, r14d
	lea rdi, [rip + config_request_data_v1003]
	call update_config_json_aee70
	jmp .La3c6b
.La3991:
	mov r14d, dword ptr [rbp - 800]
	lea rdi, [rip + config_patch_keys_v1003]
	lea rcx, [rip + compare_json_keys_af7b0]
	mov edx, 40
	mov qword ptr [rbp - 64], r13
	mov rsi, r14
	call qword ptr [rip + qsort_ptr]
	mov qword ptr [rbp - 72], r14
	test r14, r14
	je .La3ad2
	mov qword ptr [rbp - 56], rbx
	xor r13d, r13d
	lea r14, [rip + config_request_data_v1003]
	xor ebx, ebx
	lea r8, [rip + config_patch_keys_v1003]
	jmp .La39ed
	.byte 0x66,0x90
.La39e0:
	inc rbx
	cmp rbx, qword ptr [rbp - 72]
	je .La3ad7
.La39ed:
	test rbx, rbx
	je .La3a10
	lea rax, [rbx + 4*rbx]
	mov rsi, qword ptr [r8 + 8*rax - 40]
	mov rdi, qword ptr [r8 + 8*rax]
	call qword ptr [rip + strcmp_ptr]
	lea r8, [rip + config_patch_keys_v1003]
	test eax, eax
	je .La39e0
.La3a10:
	lea rdx, [rbx + 4*rbx]
	mov rdi, qword ptr [r8 + 8*rdx + 16]
	movzx ecx, byte ptr [rdi]
	cmp ecx, 45
	je .La3a3c
	cmp ecx, 116
	je .La3a2b
	cmp ecx, 102
	jne .La3a35
.La3a2b:
	xor eax, eax
	cmp cl, 116
	sete al
	jmp .La3a6f
.La3a35:
	lea eax, [rcx - 48]
	cmp al, 9
	ja .La39e0
.La3a3c:
	xor esi, esi
	call qword ptr [rip + strtod_ptr]
	vmovsd xmm1, qword ptr [rip + long_aeeeb0]
	vucomisd xmm0, qword ptr [rip + long_aeeac0]
	mov ecx, 2147483647
	lea rdx, [rbx + 4*rbx]
	lea r8, [rip + config_patch_keys_v1003]
	vmaxsd xmm0, xmm1, xmm0
	vcvttsd2si eax, xmm0
	cmovae eax, ecx
.La3a6f:
	lea rcx, [r8 + 8*rdx]
	mov rdx, qword ptr [rcx]
	mov ecx, 2166136261
	test rdx, rdx
	je .La3aa7
	movzx esi, byte ptr [rdx]
	test sil, sil
	je .La3aa7
	inc rdx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.La3a90:
	movzx esi, sil
	xor esi, ecx
	imul ecx, esi, 16777619
	movzx esi, byte ptr [rdx]
	inc rdx
	test sil, sil
	jne .La3a90
.La3aa7:
	lea edx, [8*r13 + 16]
	cmp edx, r12d
	ja .La3c19
	lea edx, [r13 + 1]
	shl r13d, 3
	mov dword ptr [r13 + r14 + 8], ecx
	mov dword ptr [r13 + r14 + 12], eax
	mov r13d, edx
	jmp .La39e0
.La3ad2:
	xor r13d, r13d
	jmp .La3b25
.La3ad7:
	mov rbx, qword ptr [rbp - 56]
	cmp r13d, 2
	jb .La3b25
	mov eax, r13d
	mov ecx, 1
	mov edx, 8
	jmp .La3afc
.La3af0:
	inc rcx
	add rdx, 8
	cmp rcx, rax
	je .La3b25
.La3afc:
	mov rsi, rdx
	nop
.La3b00:
	mov edi, esi
	and edi, -8
	mov r8d, dword ptr [rdi + r14]
	cmp r8d, dword ptr [rdi + r14 + 8]
	jbe .La3af0
	vpermilps xmm0, xmmword ptr [rdi + r14], 78
	add rsi, -8
	vmovupd xmmword ptr [rdi + r14], xmm0
	jne .La3b00
	jmp .La3af0
.La3b25:
	mov rax, qword ptr [rbp - 64]
	lea ecx, [8*r13 + 8]
	mov dword ptr [rip + config_request_data_v1003], r13d
	mov dword ptr [rip + settings_int_488a5c4], 0
	mov dword ptr [rax], ecx
	cmp r15d, 9
	jne .La3c2a
	mov eax, dword ptr [rip + config_request_data_v1003]
	test eax, eax
	je .La3c2a
	mov qword ptr [rbp - 56], rbx
	lea rbx, [rip + config_request_data_v1003]
	lea r15, [rbp - 800]
	movabs r14, 4835703278458516699
	xor r12d, r12d
	xor r13d, r13d
	jmp .La3b92
.La3b80:
	inc r13
	mov ecx, eax
	add r12, 8
	cmp r13, rcx
	jae .La3c20
.La3b92:
	mov ecx, r12d
	and ecx, -8
	cmp dword ptr [rcx + rbx + 8], 4037405496
	jne .La3b80
	cmp dword ptr [rcx + rbx + 12], 0
	je .La3b80
	xor edi, edi
	call qword ptr [rip + time_ptr]
	mov rcx, rax
	mov esi, 32
	mov rdi, r15
	lea rdx, [rip + aLu]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aDataLeonidaCon_3]
	mov rsi, r15
	mov edx, eax
	call write_file_atomically_93410
	mov edi, 4
	lea rsi, [rbp - 96]
	call qword ptr [rip + clock_gettime_ptr]
	mov rdx, r14
	imul rax, qword ptr [rbp - 96], 1000
	mulx rcx, rcx, qword ptr [rbp - 88]
	shr rcx, 18
	add rcx, rax
	mov eax, dword ptr [rip + config_request_data_v1003]
	or rcx, 1
	mov qword ptr [rip + risky_option_started_at_v1003], rcx
	jmp .La3b80
.La3c19:
	mov eax, 4294967269
	jmp .La3c6b
.La3c20:
	mov rax, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 56]
	mov ecx, dword ptr [rax]
.La3c2a:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	je .La3c4b
	mov edx, ecx
	lea rsi, [rip + config_request_data_v1003]
	mov rdi, rbx
	mov ecx, 1
	call copy_game_memory_direct_944a0
	jmp .La3c60
.La3c4b:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + config_request_data_v1003]
	mov rsi, rbx
	call write_game_memory_83b50
.La3c60:
	xor ecx, ecx
	test eax, eax
	sete cl
	lea eax, [rcx + 4*rcx - 5]
.La3c6b:
	add rsp, 776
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
	.size handle_config_request_a37b0, . - handle_config_request_a37b0
.endif

// Merges key=value settings from the menu into config.json.
.ifndef FROM_C_update_config_json_aee70
	.section .text.update_config_json_aee70,"ax",@progbits
	.globl update_config_json_aee70
	.type update_config_json_aee70,@function
update_config_json_aee70:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, rsi
	mov r15, rdi
	lea rdi, [rip + settings_data_488e5c0]
	lea rsi, [rbp - 80]
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 52], 0
	call read_config_file_af370
	test eax, eax
	je .Laeeb8
.Laeea9:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Laeeb8:
	mov rsi, qword ptr [rbp - 80]
	lea rbx, [rip + config_json_keys_v1003]
	lea rax, [rbp - 52]
	lea rdi, [rip + settings_data_488e5c0]
	lea r8, [rip + settings_data_4aa65d0]
	lea rcx, [rbp - 60]
	lea r9, [rbp - 56]
	mov rdx, rbx
	mov qword ptr [rsp], rax
	call json_index_object_af430
	test eax, eax
	je .Laef0d
	cmp eax, -86
	jne .Laeea9
	mov esi, dword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 52]
	lea rdi, [rip + aHelperDataLeon_11]
	xor eax, eax
	call log_printf_7eef0
	mov eax, 4294967210
	jmp .Laeea9
.Laef0d:
	mov eax, dword ptr [rbp - 60]
	mov qword ptr [rbp - 48], rax
	test r14, r14
	je .Laefe6
	add r14, r15
	jmp .Laef3f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laef30:
	inc rax
	mov r15, rax
	cmp rax, r14
	jae .Laefe6
.Laef3f:
	mov r12, qword ptr [rip + memchr_ptr]
	mov r13, r14
	mov rdi, r15
	mov esi, 61
	sub r13, r15
	mov rdx, r13
	call r12
	mov rcx, r12
	mov rdi, r15
	mov esi, 10
	mov rdx, r13
	mov r12, rax
	call rcx
	mov r8, qword ptr [rbp - 48]
	test rax, rax
	cmove rax, r14
	cmp r8d, 2048
	je .Laf1d9
	cmp r12, r15
	jbe .Laef30
	test r12, r12
	je .Laef30
	cmp r12, rax
	jae .Laef30
	mov ecx, r8d
	mov esi, r12d
	lea rdx, [r12 + 1]
	not r12d
	lea edi, [r8 - 2147483648]
	inc r8d
	lea rcx, [rcx + 4*rcx]
	sub esi, r15d
	add r12d, eax
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbx + 8*rcx], r15
	mov qword ptr [rbx + 8*rcx + 8], 0
	mov qword ptr [rbx + 8*rcx + 16], rdx
	mov dword ptr [rbx + 8*rcx + 24], esi
	mov dword ptr [rbx + 8*rcx + 28], 0
	mov dword ptr [rbx + 8*rcx + 32], r12d
	mov dword ptr [rbx + 8*rcx + 36], edi
	jmp .Laef30
.Laefe6:
	mov rax, qword ptr [rbp - 48]
	test eax, eax
	je .Laf0c7
	mov eax, eax
	lea r15, [rip + settings_data_4ba65e0]
	xor r13d, r13d
	mov qword ptr [rbp - 72], rax
	lea rax, [8*rax]
	lea r14, [rax + 4*rax]
	jmp .Laf01d
.Laf010:
	add r15, 64
	add r13, 40
	cmp r14, r13
	je .Laf055
.Laf01d:
	cmp qword ptr [r13 + rbx + 8], 0
	jne .Laf010
	mov eax, dword ptr [r13 + rbx + 24]
	mov ecx, 63
	mov rsi, qword ptr [r13 + rbx]
	mov rdi, r15
	cmp eax, 63
	cmovge eax, ecx
	movsxd r12, eax
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r15 + r12], 0
	mov qword ptr [r13 + rbx], r15
	jmp .Laf010
.Laf055:
	mov rsi, qword ptr [rbp - 72]
	lea rdi, [rip + config_json_keys_v1003]
	lea rcx, [rip + compare_json_keys_af7b0]
	mov edx, 40
	call qword ptr [rip + qsort_ptr]
	mov rsi, qword ptr [rip + settings_long_4a925d8]
	mov byte ptr [rip + config_json_output_v1003], 123
	mov word ptr [rip + settings_short_498e5d1], 8202
	mov byte ptr [rip + settings_byte_498e5d3], 32
	test rsi, rsi
	je .Laf14a
	movsxd rdx, dword ptr [rip + settings_int_4a925ec]
	mov rbx, qword ptr [rbp - 48]
	lea r15, [rdx + 4]
	cmp r15, 1064960
	ja .Laf1d9
	lea rdi, [rip + settings_byte_498e5d4]
	call qword ptr [rip + memcpy_ptr]
	jmp .Laf1aa
.Laf0c7:
	lea rdi, [rip + config_json_keys_v1003]
	lea rcx, [rip + compare_json_keys_af7b0]
	mov edx, 40
	xor esi, esi
	call qword ptr [rip + qsort_ptr]
	lea rax, [rip + settings_text_a79b8c]
	mov byte ptr [rip + config_json_output_v1003], 123
	mov r15d, 2
	mov r12d, 1
	mov qword ptr [rbp - 48], rax
.Laf100:
	lea rbx, [r15 + r12]
	cmp rbx, 1064960
	ja .Laf1d9
	mov rsi, qword ptr [rbp - 48]
	lea r13, [rip + config_json_output_v1003]
	mov rdx, r15
	add r12, r13
	mov rdi, r12
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rip + aDataLeonidaCon_17]
	mov rsi, r13
	mov edx, ebx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_file_atomically_93410
.Laf14a:
	mov r15, qword ptr [rip + config_json_keys_v1003]
	mov byte ptr [rip + settings_byte_498e5d4], 34
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	mov rbx, qword ptr [rbp - 48]
	lea rcx, [rax - 1064956]
	cmp rcx, -1064961
	jb .Laf1d9
	lea rdi, [rip + settings_data_498e5d5]
	mov rsi, r15
	mov rdx, rax
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	lea r15, [rax + 6]
	cmp r15, 1064960
	ja .Laf1d9
	lea rcx, [rip + config_json_output_v1003]
	mov byte ptr [rax + rcx + 5], 34
.Laf1aa:
	cmp r15, 1064958
	ja .Laf1d9
	movsxd rdx, dword ptr [rip + settings_int_4a925f0]
	lea rax, [rip + config_json_output_v1003]
	mov word ptr [r15 + rax], 8250
	add r15, 2
	lea r12, [r15 + rdx]
	cmp r12, 1064960
	jbe .Laf1e3
.Laf1d9:
	mov eax, 4294967269
	jmp .Laeea9
.Laf1e3:
	mov rsi, qword ptr [rip + settings_long_4a925e0]
	add r15, rax
	mov rdi, r15
	call qword ptr [rip + memcpy_ptr]
	lea rax, [rip + settings_text_a85c38]
	mov r15d, 3
	mov qword ptr [rbp - 48], rax
	cmp ebx, 1
	je .Laf100
	mov ebx, 40
	lea r13, [rip + config_json_keys_v1003]
	jmp .Laf246
.Laf21e:
	lea rax, [rip + config_json_keys_v1003]
	add r13, rcx
	mov rsi, qword ptr [rbx + rax + 16]
	mov rdi, r13
	mov r13, rax
	call qword ptr [rip + memcpy_ptr]
.Laf239:
	add rbx, 40
	cmp r14, rbx
	je .Laf100
.Laf246:
	mov rsi, qword ptr [rbx + r13 - 40]
	mov rdi, qword ptr [rbx + r13]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Laf239
	lea rcx, [rip + config_json_output_v1003]
	cmp r12, 1064956
	ja .Laf1d9
	lea rax, [rip + config_json_keys_v1003]
	lea rdi, [r12 + 4]
	mov dword ptr [r12 + rcx], 538970668
	mov rsi, qword ptr [rbx + rax + 8]
	test rsi, rsi
	je .Laf2b3
	movsxd rdx, dword ptr [rbx + rax + 28]
	lea r13, [rdi + rdx]
	cmp r13, 1064960
	ja .Laf1d9
	add rdi, rcx
	call qword ptr [rip + memcpy_ptr]
	lea rcx, [rip + config_json_output_v1003]
	jmp .Laf32d
.Laf2b3:
	cmp rdi, 1064960
	je .Laf1d9
	lea rax, [rip + config_json_keys_v1003]
	mov byte ptr [rdi + rcx], 34
	add r12, 5
	mov r13, qword ptr [rbx + rax]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	lea rcx, [rax + r12]
	cmp rcx, 1064960
	lea rcx, [rip + config_json_output_v1003]
	ja .Laf1d9
	lea rdi, [rcx + r12]
	mov rsi, r13
	mov rdx, rax
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	lea rcx, [rip + config_json_output_v1003]
	lea r13, [rax + r12 + 1]
	cmp r13, 1064960
	ja .Laf1d9
	add rax, r12
	mov byte ptr [rax + rcx], 34
.Laf32d:
	cmp r13, 1064958
	ja .Laf1d9
	lea rax, [rip + config_json_keys_v1003]
	mov word ptr [r13 + rcx], 8250
	add r13, 2
	movsxd rdx, dword ptr [rbx + rax + 32]
	lea r12, [r13 + rdx]
	cmp r12, 1064960
	jbe .Laf21e
	jmp .Laf1d9
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size update_config_json_aee70, . - update_config_json_aee70
.endif

// Reads config.json into a buffer.
.ifndef FROM_C_read_config_file_af370
	.section .text.read_config_file_af370,"ax",@progbits
	.globl read_config_file_af370
	.type read_config_file_af370,@function
read_config_file_af370:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r15, rdi
	lea rdi, [rip + aDataLeonidaCon_17]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	mov qword ptr [rbx], 0
	test rax, rax
	je .Laf3d6
	mov esi, 1
	mov edx, 1048577
	mov rdi, r15
	mov rcx, rax
	mov r14, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov qword ptr [rbx], rax
	cmp dword ptr [rcx], 0
	je .Laf3f5
	mov rdi, r14
	call qword ptr [rip + ferror_ptr]
	mov r15d, eax
	jmp .Laf400
.Laf3d6:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	cmp dword ptr [rcx], 2
	je .Laf424
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .Laf424
.Laf3f5:
	mov eax, 262
	bextr r15d, dword ptr [r14 + 16], eax
.Laf400:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov eax, 4294967291
	test r15d, r15d
	jne .Laf424
	xor ecx, ecx
	cmp qword ptr [rbx], 1048577
	mov eax, 4294967269
	cmovb eax, ecx
.Laf424:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size read_config_file_af370, . - read_config_file_af370
.endif

// Reads or writes the two byte vi2gether.cfg holding the voice mode and two switches.
.ifndef FROM_C_load_or_save_voice_config
	.section .text.load_or_save_voice_config,"ax",@progbits
	.globl load_or_save_voice_config
	.type load_or_save_voice_config,@function
load_or_save_voice_config:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	test edi, edi
	lea rax, [rip + aRb]
	lea rsi, [rip + aWb]
	mov r14d, edi
	lea rdi, [rip + aDataLeonidaCon_13]
	cmove rsi, rax
	call qword ptr [rip + fopen_ptr]
	cmp byte ptr [rip + is_voice_chat_enabled_v1003], 0
	mov rbx, rax
	movzx eax, byte ptr [rip + data_35f964c]
	mov byte ptr [rbp - 18], al
	sete al
	cmp dword ptr [rip + is_voice_option_enabled_v1003], 0
	sete cl
	add cl, cl
	or cl, al
	mov byte ptr [rbp - 17], cl
	test rbx, rbx
	je .Ld6c99
	lea rdi, [rbp - 18]
	mov esi, 1
	mov edx, 2
	mov rcx, rbx
	test r14d, r14d
	je .Ld6ca2
	call qword ptr [rip + fwrite_ptr]
.Ld6c88:
	mov rdi, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + fclose_ptr]
.Ld6c99:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.Ld6ca2:
	call qword ptr [rip + fread_ptr]
	test rax, rax
	je .Ld6c88
	movzx ecx, byte ptr [rbp - 18]
	cmp ecx, 2
	ja .Ld6cbc
	mov dword ptr [rip + data_35f964c], ecx
.Ld6cbc:
	cmp rax, 2
	jne .Ld6c88
	movzx eax, byte ptr [rbp - 17]
	mov ecx, eax
	not cl
	and cl, 1
	mov byte ptr [rip + is_voice_chat_enabled_v1003], cl
	xor ecx, ecx
	test al, 2
	sete cl
	mov dword ptr [rip + is_voice_option_enabled_v1003], ecx
	jmp .Ld6c88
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
	int3
	int3
	int3
	.size load_or_save_voice_config, . - load_or_save_voice_config
.endif
