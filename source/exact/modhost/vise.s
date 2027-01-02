// The exact code of modhost/vise.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Reads plugins and packages with their vise.mod.json and loads the listed scripts.
.ifndef FROM_C_load_vise_packages
	.section .text.load_vise_packages,"ax",@progbits
	.globl load_vise_packages
	.type load_vise_packages,@function
load_vise_packages:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 504
	lea rsi, [rip + aPlugins]
	lea rbx, [rbp - 352]
	mov rdi, rbx
	xor edx, edx
	call list_mod_files_in_folder
	cmp qword ptr [rbx], 0
	je .L536f5
	lea r14, [rip + aPlugins]
	lea r15, [rbp - 224]
.L536b0:
	call ensure_vise_core_ready
	mov rdi, rbx
	call load_plugin_dll
	mov rdx, qword ptr [rbp - 352]
	mov rdi, r15
	mov rsi, r14
	call list_mod_files_in_folder
	mov rax, qword ptr [rbp - 208]
	mov qword ptr [rbp - 336], rax
	movups xmm0, xmmword ptr [rbp - 224]
	movaps xmmword ptr [rbp - 352], xmm0
	cmp qword ptr [rbp - 352], 0
	jne .L536b0
.L536f5:
	lea rsi, [rbp - 44]
	mov dword ptr [rsi], 0
	lea rdi, [rip + aPackages]
	lea rdx, [rbp - 352]
	call find_next_directory_entry
	test al, al
	je .L539dd
	lea r14, [rip + aPackages]
	lea rbx, [rbp - 44]
	lea r15, [rbp - 352]
	lea r12, [rip + aPackagesS]
	movabs r13, 8317701454872473634
.L5373d:
	cmp byte ptr [rbp - 240], 0
	je .L5381e
	cmp byte ptr [rbp - 352], 46
	je .L5381e
	mov esi, 96
	lea rdi, [rbp - 448]
	mov rdx, r12
	mov rcx, r15
	xor eax, eax
	call measure_text_length_import
	cmp eax, 95
	jg .L5381e
	call ensure_vise_core_ready
	mov esi, 96
	lea rdi, [rbp - 224]
	lea rdx, [rip + aSviseModJson]
	lea rcx, [rbp - 448]
	xor eax, eax
	call measure_text_length_import
	cmp eax, 95
	jg .L5381e
	mov qword ptr [rbp - 72], 0
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 72]
	call load_whole_file
	test rax, rax
	je .L5381e
	mov qword ptr [rbp - 64], rax
	mov rdx, qword ptr [rbp - 72]
	cmp rdx, 10
	jl .L5380a
	mov rdi, qword ptr [rbp - 64]
	mov r12, rdi
	add r12, rdx
	add rdx, -8
.L537dd:
	mov rcx, rdi
	mov rsi, qword ptr [rdi]
	xor rsi, r13
	movzx eax, byte ptr [rdi + 8]
	xor rax, 34
	or rax, rsi
	inc rdi
	add rcx, 11
	dec rdx
	cmp rcx, r12
	ja .L53805
	test rax, rax
	jne .L537dd
.L53805:
	test rax, rax
	je .L53839
.L5380a:
	mov rdi, qword ptr [rbp - 64]
	call free
	lea rbx, [rbp - 44]
	lea r12, [rip + aPackagesS]
.L5381e:
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r15
	call find_next_directory_entry
	test al, al
	jne .L5373d
	jmp .L539dd
.L53839:
	add rdi, 8
	mov esi, 91
	call snprintf
	test rax, rax
	je .L5380a
	mov rbx, rax
	sub r12, rax
	mov rdi, rax
	mov esi, 93
	mov rdx, r12
	call snprintf
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L5380a
	mov rdx, qword ptr [rbp - 56]
	sub rdx, rbx
	mov rdi, rbx
	mov esi, 34
	call snprintf
	mov rbx, rax
	test rax, rax
	je .L5380a
.L53887:
	inc rbx
	mov rdx, qword ptr [rbp - 56]
	sub rdx, rbx
	mov rdi, rbx
	mov esi, 34
	call snprintf
	test rax, rax
	je .L5380a
	mov r12, rax
	mov r8d, r12d
	sub r8d, ebx
	mov esi, 96
	lea rdi, [rbp - 224]
	lea rdx, [rip + aSS_0]
	lea rcx, [rbp - 448]
	mov r9, rbx
	xor eax, eax
	call measure_text_length_import
	cmp eax, 95
	jg .L5380a
	lea rbx, [rbp - 224]
	mov rdi, rbx
	mov esi, 47
	call strrchr
	sub rax, rbx
	lea rbx, [rax + 1]
	mov edx, 95
	sub rdx, rax
	cmp rbx, 96
	mov ecx, 0
	cmovae rdx, rcx
	lea r14, [rax + rbp]
	add r14, -543
	mov rdi, r14
	xor esi, esi
	call memset
	lea rdi, [rbp - 544]
	lea rsi, [rbp - 224]
	mov rdx, rbx
	call memcpy_import
	mov byte ptr [r14], 0
	lea r14, [rbp - 544]
	lea rdi, [rbp - 96]
	mov rsi, r14
	xor edx, edx
	call list_mod_files_in_folder
.L53951:
	mov rbx, qword ptr [rbp - 96]
	test rbx, rbx
	je .L5398e
	mov rdi, rbx
	lea rsi, [rbp - 224]
	call strstr
	test eax, eax
	je .L539a5
	lea rdi, [rbp - 120]
	mov rsi, r14
	mov rdx, rbx
	call list_mod_files_in_folder
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbp - 80], rax
	movups xmm0, xmmword ptr [rbp - 120]
	movaps xmmword ptr [rbp - 96], xmm0
	jmp .L53951
.L5398e:
	lea rdi, [rip + aSIsMissingFrom]
	lea rsi, [rbp - 224]
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L539ae
.L539a5:
	lea rdi, [rbp - 96]
	call load_plugin_dll
.L539ae:
	inc r12
	mov rdx, qword ptr [rbp - 56]
	sub rdx, r12
	mov rdi, r12
	mov esi, 34
	call snprintf
	mov rbx, rax
	test rax, rax
	lea r14, [rip + aPackages]
	jne .L53887
	jmp .L5380a
.L539dd:
	cmp byte ptr [rip + vise_byte_2a3378], 0
	je .L539f7
	lea rdi, [rip + aScripts]
	call create_virtual_folder
	call start_vise_script
.L539f7:
	add rsp, 504
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_vise_packages, . - load_vise_packages
.endif

// Sets up vise_core.dll unless it is already there.
.ifndef FROM_C_ensure_vise_core_ready
	.section .text.ensure_vise_core_ready,"ax",@progbits
	.globl ensure_vise_core_ready
	.type ensure_vise_core_ready,@function
ensure_vise_core_ready:
	cmp byte ptr [rip + vise_byte_2a3378], 0
	.byte 0x74,0x01
	ret
	.size ensure_vise_core_ready, . - ensure_vise_core_ready
.endif

// Installs the built-in vise_core.dll module.
.ifndef FROM_C_install_vise_core
	.section .text.install_vise_core,"ax",@progbits
	.globl install_vise_core
	.type install_vise_core,@function
install_vise_core:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	lea rax, [rip + aViseCoreDll]
	lea rbx, [rbp - 80]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + vise_data_2a6000]
	mov qword ptr [rbx + 16], rax
	mov qword ptr [rbx + 24], 1
	mov qword ptr [rbx + 32], 0
	call get_vise_export_table
	mov qword ptr [rbx + 40], rax
	mov byte ptr [rbx + 48], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 56], xmm0
	mov rdi, rbx
	call add_loaded_module
	mov byte ptr [rip + vise_byte_2a3378], al
	add rsp, 72
	pop rbx
	pop rbp
	ret
	.size install_vise_core, . - install_vise_core
.endif

// Unsure: forwards to a getter only when the output pointer is set.
.ifndef FROM_C_get_value_if_output
	.section .text.get_value_if_output,"ax",@progbits
	.globl get_value_if_output
	.type get_value_if_output,@function
get_value_if_output:
	test rsi, rsi
	.byte 0x74,0x0e
	.size get_value_if_output, . - get_value_if_output
.endif

// Unsure: forwards an id and output pointer to a getter.
.ifndef FROM_C_forward_world_getter
	.section .text.forward_world_getter,"ax",@progbits
	.globl forward_world_getter
	.type forward_world_getter,@function
forward_world_getter:
	push rbp
	mov rbp, rsp
	call get_timecycle_variable_default
	movzx eax, al
	pop rbp
	ret
	.globl inside_8dcbc
inside_8dcbc:
	xor eax, eax
	ret
	.size forward_world_getter, . - forward_world_getter
.endif

// Unsure: only forwards one argument to another function.
.ifndef FROM_C_forward_world_action
	.section .text.forward_world_action,"ax",@progbits
	.globl forward_world_action
	.type forward_world_action,@function
forward_world_action:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp clear_timecycle_override
	.size forward_world_action, . - forward_world_action
.endif

// Per frame blends the active timecycle overrides into the game.
.ifndef FROM_C_update_timecycle_overrides
	.section .text.update_timecycle_overrides,"ax",@progbits
	.globl update_timecycle_overrides
	.type update_timecycle_overrides,@function
update_timecycle_overrides:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	call get_game_tick_time
	mov ecx, eax
	sub ecx, dword ptr [rip + vise_int_38eec0]
	mov dword ptr [rip + vise_int_38eec0], eax
	mov r14d, dword ptr [rip + vise_int_38eec4]
	test r14d, r14d
	je .L8df9b
	inc qword ptr [rip + vise_long_38eec8]
	test r14d, r14d
	jle .L8df9b
	cvtsi2ss xmm0, rcx
	divss xmm0, dword ptr [rip + int_16c578]
	minss xmm0, dword ptr [rip + int_16c6b0]
	movss dword ptr [rbp - 44], xmm0
	xor r15d, r15d
	lea r12, [rip + vise_data_38eee0]
	xorps xmm4, xmm4
.L8dd34:
	mov r13, qword ptr [rip + vise_long_38eed0]
	movsxd rax, r15d
	movsxd rcx, dword ptr [r12 + 4*rax]
	imul rbx, rcx, 240
	movss xmm0, dword ptr [r13 + rbx + 84]
	movss xmm1, dword ptr [r13 + rbx + 88]
	ucomiss xmm4, xmm1
	jae .L8dd9d
	mulss xmm1, dword ptr [rbp - 44]
	movss xmm2, dword ptr [r13 + rbx + 80]
	movaps xmm3, xmm0
	subss xmm3, xmm2
	andps xmm3, xmmword ptr [rip + block_16bde0]
	ucomiss xmm1, xmm3
	jae .L8dd9d
	movaps xmm3, xmm2
	cmpltss xmm3, xmm0
	movaps xmm0, xmm3
	andps xmm0, xmm1
	xorps xmm1, xmmword ptr [rip + block_16c1e0]
	andnps xmm3, xmm1
	orps xmm3, xmm0
	addss xmm3, xmm2
	movaps xmm0, xmm3
.L8dd9d:
	movss dword ptr [r13 + rbx + 80], xmm0
	cmp byte ptr [r13 + rbx + 78], 0
	je .L8dde2
	ucomiss xmm4, xmm0
	jb .L8dde2
	lea rdi, [r12 + 4*rax]
	mov byte ptr [r13 + rbx + 76], 0
	lea rsi, [rdi + 4]
	dec r14d
	mov dword ptr [rip + vise_int_38eec4], r14d
	mov ecx, r14d
	sub ecx, eax
	movsxd rdx, ecx
	shl rdx, 2
	call memmove
	xorps xmm4, xmm4
	jmp .L8df92
.L8dde2:
	lea r12, [rbx + r13]
	add r12, 80
	cmp byte ptr [r12 - 3], 0
	je .L8de54
	lea rdi, [rbx + r13]
	add rdi, 112
	mov eax, dword ptr [rdi - 12]
	cmp eax, 2
	je .L8dec0
	cmp eax, 1
	jne .L8def1
	mulss xmm0, dword ptr [r13 + rbx + 104]
	divss xmm0, dword ptr [rip + int_16ca18]
	call get_variable_override_scale
	mov qword ptr [r13 + rbx + 128], rax
	movss dword ptr [r13 + rbx + 136], xmm0
	movss xmm0, dword ptr [r12]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jbe .L8df15
	movss xmm1, dword ptr [rip + int_16ca18]
	jmp .L8df15
.L8de54:
	ucomiss xmm0, xmm4
	jbe .L8df81
	mov edi, dword ptr [r13 + rbx + 72]
	call resolve_timecycle_index
	test eax, eax
	js .L8df7e
	mov r14d, eax
	lea rdi, [rbp - 144]
	call get_timecycle_modifier_list
	cmp eax, r14d
	jle .L8df7e
	mov rax, qword ptr [rbp - 144]
	mov ecx, r14d
	mov rdi, qword ptr [rax + 8*rcx]
	test rdi, rdi
	xorps xmm4, xmm4
	je .L8df81
	movss xmm0, dword ptr [r12]
	mov esi, dword ptr [r13 + rbx + 96]
	call call_timecycle_apply_function
	xorps xmm4, xmm4
	inc qword ptr [rip + vise_long_38f2e8]
	jmp .L8df81
.L8dec0:
	xorps xmm0, xmm0
	call get_variable_override_scale
	mov qword ptr [r13 + rbx + 128], rax
	movss dword ptr [r13 + rbx + 136], xmm0
	movss xmm1, dword ptr [rip + int_16c594]
	subss xmm1, dword ptr [r13 + rbx + 104]
	mulss xmm1, dword ptr [r12]
	jmp .L8df15
.L8def1:
	movss xmm0, dword ptr [r13 + rbx + 104]
	call get_variable_override_scale
	mov qword ptr [r13 + rbx + 128], rax
	movss dword ptr [r13 + rbx + 136], xmm0
	movss xmm1, dword ptr [r12]
.L8df15:
	movss dword ptr [rbp - 48], xmm1
	lea rsi, [rbx + r13]
	add rsi, 128
	lea ecx, [r15 + 13200]
	lea r14, [rbp - 144]
	mov rdi, r14
	mov edx, 1
	call init_variable_value_record
	movss xmm0, dword ptr [rbp - 48]
	lea rax, [rbx + r13]
	add rax, 144
	mov ecx, 12
	mov rdi, rax
	mov rsi, r14
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	xorps xmm4, xmm4
	ucomiss xmm0, xmm4
	jbe .L8df81
	mov rdi, rax
	mov esi, 4294967295
	call call_timecycle_apply_function
	xorps xmm4, xmm4
	inc qword ptr [rip + vise_long_38f2e0]
	jmp .L8df81
.L8df7e:
	xorps xmm4, xmm4
.L8df81:
	inc r15d
	mov r14d, dword ptr [rip + vise_int_38eec4]
	lea r12, [rip + vise_data_38eee0]
.L8df92:
	cmp r15d, r14d
	jl .L8dd34
.L8df9b:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_timecycle_overrides, . - update_timecycle_overrides
.endif

// Unsure: finds a timecycle modifier entry that matches an id.
.ifndef FROM_C_resolve_timecycle_index
	.section .text.resolve_timecycle_index,"ax",@progbits
	.globl resolve_timecycle_index
	.type resolve_timecycle_index,@function
resolve_timecycle_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 88
	mov ebx, edi
	lea rdi, [rbp - 100]
	call read_timecycle_state
	test al, al
	je .L8e000
	cmp dword ptr [rbp - 36], 0
	jle .L8e000
	mov r15d, 12
	lea r14, [rbp - 100]
.L8dfd6:
	cmp dword ptr [rbp + 4*r15 - 116], ebx
	je .L8dffb
	mov rdi, r14
	call read_timecycle_state
	test al, al
	je .L8e000
	lea rax, [r15 - 11]
	movsxd rcx, dword ptr [rbp - 36]
	inc r15
	cmp rax, rcx
	jl .L8dfd6
	jmp .L8e000
.L8dffb:
	mov ebx, dword ptr [rbp + 4*r15 - 100]
.L8e000:
	mov r14d, 4294967295
	test ebx, ebx
	je .L8e03a
	lea rdi, [rbp - 32]
	call get_timecycle_modifier_list
	test eax, eax
	jle .L8e03a
	mov rcx, qword ptr [rbp - 32]
	mov edx, eax
	xor eax, eax
.L8e01f:
	mov rsi, qword ptr [rcx + 8*rax]
	test rsi, rsi
	je .L8e02d
	cmp dword ptr [rsi + 56], ebx
	je .L8e037
.L8e02d:
	inc rax
	cmp rdx, rax
	jne .L8e01f
	jmp .L8e03a
.L8e037:
	mov r14d, eax
.L8e03a:
	mov eax, r14d
	add rsp, 88
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_timecycle_index, . - resolve_timecycle_index
.endif

// Forwards two values to the size writing helper.
.ifndef FROM_C_write_timecycle_count_size
	.section .text.write_timecycle_count_size,"ax",@progbits
	.globl write_timecycle_count_size
	.type write_timecycle_count_size,@function
write_timecycle_count_size:
	push rbp
	mov rbp, rsp
	lea rdx, [rip + vise_data_1ecc18]
	mov ecx, 128
	pop rbp
	jmp write_capped_size
	.size write_timecycle_count_size, . - write_timecycle_count_size
.endif

// Fetches the game's timecycle modifier list in a script.
.ifndef FROM_C_get_timecycle_list
	.section .text.get_timecycle_list,"ax",@progbits
	.globl get_timecycle_list
	.type get_timecycle_list,@function
get_timecycle_list:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 248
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
	xor ebx, ebx
	call is_on_script_thread
	test al, al
	je .L8e0c2
	lea rdi, [rbp - 260]
	call read_timecycle_state
	movzx ebx, al
.L8e0c2:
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
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size get_timecycle_list, . - get_timecycle_list
.endif

// Returns whether the timecycle feature is ready, armed or offline.
.ifndef FROM_C_get_timecycle_status
	.section .text.get_timecycle_status,"ax",@progbits
	.globl get_timecycle_status
	.type get_timecycle_status,@function
get_timecycle_status:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 248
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
	mov r15d, 1
	test rdx, rdx
	je .L8e1c3
	test r8d, r8d
	je .L8e1c3
	mov rbx, rdx
	mov r14d, r8d
	call is_on_script_thread
	test al, al
	je .L8e1a5
	lea rdi, [rbp - 276]
	call read_timecycle_state
	cmp dword ptr [rip + vise_int_38eec4], 0
	lea rdx, [rip + aReady]
	lea rcx, [rip + aArmed]
	cmove rcx, rdx
	test al, al
	jne .L8e1ac
.L8e1a5:
	lea rcx, [rip + aOffline]
.L8e1ac:
	lea rdx, [rip + aS_5]
	xor r15d, r15d
	mov rdi, rbx
	mov rsi, r14
	xor eax, eax
	call measure_text_length_import
.L8e1c3:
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
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size get_timecycle_status, . - get_timecycle_status
.endif

// Unsure: fills a structure about a timecycle modifier.
.ifndef FROM_C_get_timecycle_current_info
	.section .text.get_timecycle_current_info,"ax",@progbits
	.globl get_timecycle_current_info
	.type get_timecycle_current_info,@function
get_timecycle_current_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 240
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
	mov r14d, 1
	test rdx, rdx
	je .L8e334
	mov rbx, rdx
	cmp dword ptr [rdx], 48
	jb .L8e334
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L8e334
	lea rdi, [rbp - 280]
	call read_timecycle_state
	test al, al
	je .L8e334
	mov r14d, dword ptr [rbp - 280]
	mov edi, r14d
	call get_timecycle_id_at
	mov r15d, eax
	movss xmm0, dword ptr [rbp - 276]
	movss dword ptr [rbp - 212], xmm0
	mov r12d, dword ptr [rbp - 272]
	mov edi, r12d
	call get_timecycle_id_at
	mov cl, byte ptr [rbp - 260]
	mov dword ptr [rbx], 48
	mov dword ptr [rbx + 4], r14d
	mov dword ptr [rbx + 8], r15d
	movss xmm0, dword ptr [rbp - 212]
	movss dword ptr [rbx + 12], xmm0
	mov dword ptr [rbx + 16], r12d
	mov dword ptr [rbx + 20], eax
	movsd xmm0, qword ptr [rbp - 268]
	movsd qword ptr [rbx + 24], xmm0
	mov byte ptr [rbx + 32], cl
	mov byte ptr [rbx + 35], 0
	mov word ptr [rbx + 33], 0
	movsd xmm0, qword ptr [rbp - 256]
	movsd qword ptr [rbx + 36], xmm0
	mov dword ptr [rbx + 44], 0
	xor r14d, r14d
.L8e334:
	mov eax, r14d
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
	add rsp, 240
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_timecycle_current_info, . - get_timecycle_current_info
.endif

// Fills the information of the timecycle modifier at an index.
.ifndef FROM_C_get_timecycle_entry_at
	.section .text.get_timecycle_entry_at,"ax",@progbits
	.globl get_timecycle_entry_at
	.type get_timecycle_entry_at,@function
get_timecycle_entry_at:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 248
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
	mov r14d, 1
	test r9, r9
	je .L8e454
	mov rbx, r9
	cmp dword ptr [r9], 40
	jb .L8e454
	mov r15d, edx
	test edx, edx
	je .L8e432
.L8e3f4:
	call is_on_script_thread
	test al, al
	je .L8e44e
	lea rdi, [rbp - 276]
	call read_timecycle_state
	mov r14d, 7
	test al, al
	je .L8e454
	mov edi, r15d
	call resolve_timecycle_index
	test eax, eax
	js .L8e4a6
	mov edi, eax
	mov rsi, rbx
	call fill_timecycle_entry_info
	xor r14d, r14d
	jmp .L8e454
.L8e432:
	test r8, r8
	je .L8e454
	cmp byte ptr [r8], 0
	je .L8e454
	mov rdi, r8
	call hash_name_lowercase
	mov r15d, eax
	test eax, eax
	jne .L8e3f4
	jmp .L8e454
.L8e44e:
	mov r14d, 7
.L8e454:
	mov eax, r14d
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
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
.L8e4a6:
	mov r14d, 6
	jmp .L8e454
	.size get_timecycle_entry_at, . - get_timecycle_entry_at
.endif

// Searches the timecycle modifiers and fills the matching entry.
.ifndef FROM_C_find_timecycle_entry
	.section .text.find_timecycle_entry,"ax",@progbits
	.globl find_timecycle_entry
	.type find_timecycle_entry,@function
find_timecycle_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 264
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
	mov r12d, 1
	test r9, r9
	je .L8e641
	mov rbx, r9
	mov r14d, r8d
	mov r15, rdx
	test rdx, rdx
	jne .L8e52c
	test r14d, r14d
	jne .L8e641
.L8e52c:
	call is_on_script_thread
	test al, al
	je .L8e628
	lea rdi, [rbp - 320]
	call read_timecycle_state
	mov r12d, 7
	test al, al
	je .L8e641
	lea rdi, [rbp - 248]
	call get_timecycle_modifier_list
	test r14d, r14d
	je .L8e585
	mov ecx, r14d
	shl rcx, 3
	lea rcx, [rcx + 4*rcx]
	xor edx, edx
.L8e571:
	cmp dword ptr [r15 + rdx], 40
	jb .L8e63b
	add rdx, 40
	cmp rcx, rdx
	jne .L8e571
.L8e585:
	mov qword ptr [rbp - 232], rbx
	xor r12d, r12d
	mov ebx, 0
	test eax, eax
	jle .L8e630
	mov eax, eax
	mov qword ptr [rbp - 240], rax
	xor r13d, r13d
	xor ebx, ebx
.L8e5aa:
	test r14d, r14d
	je .L8e5f0
	cmp ebx, r14d
	jae .L8e613
	lea rdi, [rbp - 320]
	call get_timecycle_modifier_list
	cdqe
	cmp r13, rax
	jge .L8e613
	mov rax, qword ptr [rbp - 320]
	mov rax, qword ptr [rax + 8*r13]
	test r15, r15
	je .L8e621
	test rax, rax
	je .L8e621
	mov eax, ebx
	lea rax, [rax + 4*rax]
	lea rsi, [r15 + 8*rax]
	mov edi, r13d
	call fill_timecycle_entry_info
	jmp .L8e611
.L8e5f0:
	lea rdi, [rbp - 320]
	call get_timecycle_modifier_list
	cdqe
	cmp r13, rax
	jge .L8e613
	mov rax, qword ptr [rbp - 320]
	cmp qword ptr [rax + 8*r13], 0
	je .L8e613
.L8e611:
	inc ebx
.L8e613:
	inc r13
	cmp qword ptr [rbp - 240], r13
	jne .L8e5aa
	jmp .L8e630
.L8e621:
	test rax, rax
	jne .L8e611
	jmp .L8e613
.L8e628:
	mov r12d, 7
	jmp .L8e641
.L8e630:
	mov rax, qword ptr [rbp - 232]
	mov dword ptr [rax], ebx
	jmp .L8e641
.L8e63b:
	mov r12d, 1
.L8e641:
	mov eax, r12d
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
	add rsp, 264
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	mov eax, 1
	test r9, r9
	je inside_8ea0b
	.size find_timecycle_entry, . - find_timecycle_entry
.endif

// Unsure: collects the variables of a timecycle modifier into an array.
.ifndef FROM_C_list_timecycle_variables
	.section .text.list_timecycle_variables,"ax",@progbits
	.globl list_timecycle_variables
	.type list_timecycle_variables,@function
list_timecycle_variables:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 280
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
	mov rbx, r9
	mov r14d, r8d
	mov r15, rdx
	test rdx, rdx
	jne .L8e717
	test r14d, r14d
	jne .L8e9b6
.L8e717:
	call is_on_script_thread
	test al, al
	je .L8e9b1
	lea rdi, [rbp - 336]
	call read_timecycle_state
	mov ecx, eax
	mov eax, 7
	test cl, cl
	je .L8e9b6
	mov qword ptr [rbp - 264], rbx
	lea rsi, [rbp - 336]
	xor edi, edi
	call get_timecycle_cycle_list
	mov dword ptr [rbp - 228], eax
	lea rsi, [rbp - 256]
	mov edi, 1
	call get_timecycle_cycle_list
	mov r8d, eax
	test r14d, r14d
	je .L8e790
	mov eax, r14d
	shl rax, 5
	xor ecx, ecx
.L8e77c:
	cmp dword ptr [r15 + rcx], 32
	jb .L8ea0c
	add rcx, 32
	cmp rax, rcx
	jne .L8e77c
.L8e790:
	add r8d, dword ptr [rbp - 228]
	test r8d, r8d
	lea rsi, [rbp - 336]
	mov edi, 0
	jle .L8e9a4
	lea r11, [rip + vise_data_38eee0]
	xor r13d, r13d
	xor edi, edi
	mov dword ptr [rbp - 236], r8d
.L8e7bf:
	test r14d, r14d
	je .L8e924
	cmp edi, r14d
	jae .L8e998
	mov eax, dword ptr [rbp - 228]
	cmp eax, r13d
	mov ecx, 0
	cmovg eax, ecx
	lea rcx, [rbp - 256]
	cmovg rcx, rsi
	mov edx, r13d
	sub edx, eax
	mov r9, qword ptr [rcx]
	movsxd rax, edx
	lea r12, [rax + 2*rax]
	mov rcx, qword ptr [r9 + 8*r12]
	test rcx, rcx
	je .L8e998
	mov rax, qword ptr [rip + vise_long_38eed0]
	test rax, rax
	setne dl
	cmp rcx, rax
	setae r8b
	and r8b, dl
	add rax, 61440
	cmp rcx, rax
	setb bl
	mov eax, 4294967295
	and bl, r8b
	mov qword ptr [rbp - 248], r9
	jne .L8e866
	mov dword ptr [rbp - 232], edi
	mov edi, dword ptr [rcx + 56]
	call resolve_timecycle_index
	mov r9, qword ptr [rbp - 248]
	lea r11, [rip + vise_data_38eee0]
	mov edi, dword ptr [rbp - 232]
	lea rsi, [rbp - 336]
.L8e866:
	lea rcx, [r9 + 8*r12]
	mov edx, dword ptr [rip + vise_int_38eec4]
	test edx, edx
	jle .L8e8bf
	mov r8, qword ptr [rip + vise_long_38eed0]
	shl rdx, 2
	xor r9d, r9d
.L8e882:
	test bl, 1
	mov bl, 1
	jne .L8e8b6
	movsxd r10, dword ptr [r9 + r11]
	imul r10, r10, 240
	cmp byte ptr [r8 + r10 + 77], 0
	je .L8e8a0
	xor ebx, ebx
	jmp .L8e8b6
.L8e8a0:
	mov r10d, dword ptr [r8 + r10 + 72]
	mov r11, qword ptr [rcx]
	cmp r10d, dword ptr [r11 + 56]
	lea r11, [rip + vise_data_38eee0]
	sete bl
.L8e8b6:
	add r9, 4
	cmp rdx, r9
	jne .L8e882
.L8e8bf:
	test r15, r15
	je .L8e98f
	mov edx, edi
	shl rdx, 5
	add rdx, r15
	mov rcx, qword ptr [rcx]
	mov r8, qword ptr [rbp - 248]
	movss xmm0, dword ptr [r8 + 8*r12 + 8]
	mov r8d, dword ptr [r8 + 8*r12 + 12]
	mov r9d, dword ptr [rcx + 56]
	mov ecx, dword ptr [rcx + 72]
	cmp dword ptr [rbp - 228], r13d
	mov dword ptr [rdx], 32
	mov dword ptr [rdx + 4], r9d
	mov dword ptr [rdx + 8], eax
	movss dword ptr [rdx + 12], xmm0
	mov dword ptr [rdx + 16], r8d
	mov dword ptr [rdx + 20], ecx
	setle byte ptr [rdx + 24]
	mov byte ptr [rdx + 25], bl
	mov word ptr [rdx + 26], 0
	mov dword ptr [rdx + 28], 0
	jmp .L8e98f
.L8e924:
	mov eax, dword ptr [rbp - 228]
	cmp eax, r13d
	mov ecx, 0
	cmovg eax, ecx
	lea rcx, [rbp - 256]
	cmovg rcx, rsi
	mov edx, r13d
	sub edx, eax
	mov rax, qword ptr [rcx]
	movsxd rcx, edx
	lea rcx, [rcx + 2*rcx]
	mov rax, qword ptr [rax + 8*rcx]
	test rax, rax
	je .L8e998
	mov rcx, qword ptr [rip + vise_long_38eed0]
	test rcx, rcx
	je .L8e975
	cmp rax, rcx
	jb .L8e975
	add rcx, 61440
	cmp rax, rcx
	jb .L8e98f
.L8e975:
	mov ebx, edi
	mov edi, dword ptr [rax + 56]
	call resolve_timecycle_index
	lea r11, [rip + vise_data_38eee0]
	mov edi, ebx
	lea rsi, [rbp - 336]
.L8e98f:
	inc edi
	mov r8d, dword ptr [rbp - 236]
.L8e998:
	inc r13d
	cmp r13d, r8d
	jne .L8e7bf
.L8e9a4:
	mov rax, qword ptr [rbp - 264]
	mov dword ptr [rax], edi
	xor eax, eax
	jmp .L8e9b6
.L8e9b1:
	mov eax, 7
.L8e9b6:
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
	add rsp, 280
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_8ea0b
inside_8ea0b:
	ret
.L8ea0c:
	mov eax, 1
	jmp .L8e9b6
	.size list_timecycle_variables, . - list_timecycle_variables
.endif

// Unsure: looks up one variable of a modifier by name or hash.
.ifndef FROM_C_get_timecycle_variable
	.section .text.get_timecycle_variable,"ax",@progbits
	.globl get_timecycle_variable
	.type get_timecycle_variable,@function
get_timecycle_variable:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 248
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
	mov r15d, 1
	test r9, r9
	je .L8eb4f
	mov rbx, r9
	cmp dword ptr [r9], 32
	jb .L8eb4f
	mov edi, edx
	mov rsi, r8
	call resolve_timecycle_variable_hash
	test eax, eax
	je .L8eb4f
	mov r14d, eax
	call is_on_script_thread
	test al, al
	je .L8eb49
	lea rdi, [rbp - 280]
	call read_timecycle_state
	mov r15d, 7
	test al, al
	je .L8eb4f
	lea rsi, [rbp - 280]
	mov edi, r14d
	call get_timecycle_variable_info
	mov r15d, 6
	test al, al
	je .L8eb4f
	mov eax, dword ptr [rip + vise_int_38eec4]
	test eax, eax
	jle .L8eba1
	mov rcx, qword ptr [rip + vise_long_38eed0]
	shl rax, 2
	xor r8d, r8d
	lea r9, [rip + vise_data_38eee0]
	xor edx, edx
.L8eafa:
	movsxd r10, dword ptr [r8 + r9]
	imul r10, r10, 240
	cmp byte ptr [rcx + r10 + 77], 0
	je .L8eb1a
	lea r11, [rcx + r10]
	cmp dword ptr [rcx + r10 + 72], r14d
	cmove rdx, r11
.L8eb1a:
	add r8, 4
	cmp rax, r8
	jne .L8eafa
	movsd xmm0, qword ptr [rbp - 280]
	movss xmm1, dword ptr [rbp - 272]
	test rdx, rdx
	je .L8ebb1
	movss xmm3, dword ptr [rdx + 108]
	mov al, 1
	movss xmm2, dword ptr [rbp - 268]
	jmp .L8ebbe
.L8eb49:
	mov r15d, 7
.L8eb4f:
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
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
.L8eba1:
	movsd xmm0, qword ptr [rbp - 280]
	movss xmm1, dword ptr [rbp - 272]
.L8ebb1:
	movss xmm2, dword ptr [rbp - 268]
	xor eax, eax
	movaps xmm3, xmm2
.L8ebbe:
	mov dword ptr [rbx], 32
	mov dword ptr [rbx + 4], r14d
	movlps qword ptr [rbx + 8], xmm0
	movss dword ptr [rbx + 16], xmm1
	movss dword ptr [rbx + 20], xmm3
	movss dword ptr [rbx + 24], xmm2
	mov byte ptr [rbx + 28], al
	mov word ptr [rbx + 29], 0
	mov byte ptr [rbx + 31], 0
	xor r15d, r15d
	jmp .L8eb4f
	.size get_timecycle_variable, . - get_timecycle_variable
.endif

// Checks a named override and stores it for a timecycle variable.
.ifndef FROM_C_add_timecycle_override
	.section .text.add_timecycle_override,"ax",@progbits
	.globl add_timecycle_override
	.type add_timecycle_override,@function
add_timecycle_override:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 648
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
	mov ebx, 1
	test r8, r8
	je .L8ed6b
	mov r14, r8
	cmp dword ptr [r8], 96
	jb .L8ed6b
	mov r12, rdx
	lea r15, [r14 + 24]
	mov rdi, r15
	call is_valid_override_name
	test al, al
	je .L8ed6b
	movss xmm0, dword ptr [r14 + 8]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jb .L8ed6b
	movss xmm1, dword ptr [rip + int_16c5b0]
	ucomiss xmm1, xmm0
	jb .L8ed6b
	movss xmm0, dword ptr [r14 + 12]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jb .L8ed6b
	movss xmm1, dword ptr [rip + vise_int_16c9f8]
	ucomiss xmm1, xmm0
	jb .L8ed6b
	cmp dword ptr [r14 + 16], -1
	jl .L8ed6b
	mov r13d, dword ptr [r14 + 4]
	test r13d, r13d
	je .L8ed46
.L8ecd4:
	call get_timecycle_list
	test eax, eax
	je .L8ed66
	lea rbx, [rbp - 456]
	mov edx, 232
	mov rdi, rbx
	xor esi, esi
	call memset
	mov qword ptr [rbx - 8], r12
	mov dword ptr [rbx + 64], r13d
	movss xmm0, dword ptr [r14 + 8]
	movss dword ptr [rbx + 76], xmm0
	movq xmm0, qword ptr [r14 + 16]
	pshufd xmm0, xmm0, 225
	movq qword ptr [rbx + 84], xmm0
	mov rdi, rbx
	mov rsi, r15
	call copy_string_bounded_import
	movss xmm0, dword ptr [r14 + 12]
	lea rsi, [rbp - 464]
	mov ecx, 30
	mov rdi, rsp
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	call store_timecycle_override
	mov ebx, eax
	jmp .L8ed6b
.L8ed46:
	mov rdi, qword ptr [r14 + 88]
	test rdi, rdi
	je .L8ed6b
	cmp byte ptr [rdi], 0
	je .L8ed6b
	call hash_name_lowercase
	mov r13d, eax
	test eax, eax
	jne .L8ecd4
	jmp .L8ed6b
.L8ed66:
	mov ebx, 7
.L8ed6b:
	mov eax, ebx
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
	add rsp, 648
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_timecycle_override, . - add_timecycle_override
.endif

// Changes the strength of a named timecycle override.
.ifndef FROM_C_set_timecycle_override_strength
	.section .text.set_timecycle_override_strength,"ax",@progbits
	.globl set_timecycle_override_strength
	.type set_timecycle_override_strength,@function
set_timecycle_override_strength:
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
	movaps xmm0, xmm3
	mov rsi, r8
	mov rdi, rdx
	xor edx, edx
	xor ecx, ecx
	call modify_timecycle_override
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
	.size set_timecycle_override_strength, . - set_timecycle_override_strength
.endif

// Stores a named override after checking the variable's type filter.
.ifndef FROM_C_add_timecycle_variable_override
	.section .text.add_timecycle_variable_override,"ax",@progbits
	.globl add_timecycle_variable_override
	.type add_timecycle_variable_override,@function
add_timecycle_variable_override:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 664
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
	mov r12d, 1
	test r8, r8
	je .L8f042
	mov rbx, r8
	cmp dword ptr [r8], 104
	jb .L8f042
	mov r15, rdx
	lea r14, [rbx + 32]
	mov rdi, r14
	call is_valid_override_name
	test al, al
	je .L8f042
	movss xmm1, dword ptr [rbx + 8]
	subss xmm1, xmm1
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .L8f042
	jp .L8f042
	movss xmm1, dword ptr [rbx + 12]
	ucomiss xmm1, xmm0
	jb .L8f042
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, xmm1
	jb .L8f042
	movss xmm0, dword ptr [rbx + 16]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jb .L8f042
	movss xmm1, dword ptr [rip + vise_int_16c9f8]
	ucomiss xmm1, xmm0
	jb .L8f042
	cmp dword ptr [rbx + 20], 4
	ja .L8f042
	mov edi, dword ptr [rbx + 4]
	mov rsi, qword ptr [rbx + 96]
	call resolve_timecycle_variable_hash
	test eax, eax
	je .L8f042
	mov r13d, eax
	call get_timecycle_list
	test eax, eax
	je .L8f03c
	lea rdi, [rbp - 472]
	mov edx, 240
	xor esi, esi
	call memset
	lea rsi, [rbp - 360]
	mov edi, r13d
	call get_timecycle_variable_info
	mov r12d, 6
	test al, al
	je .L8f042
	mov esi, dword ptr [rbx + 20]
	movss xmm0, dword ptr [rbx + 8]
	lea rdi, [rbp - 360]
	mov dword ptr [rbp - 232], esi
	movss dword ptr [rbp - 228], xmm0
	call matches_timecycle_variable_filter
	mov r12d, 3
	test al, al
	je .L8f042
	lea rdi, [rbp - 464]
	mov qword ptr [rdi - 8], r15
	mov dword ptr [rdi + 64], r13d
	mov byte ptr [rdi + 69], 1
	movss xmm0, dword ptr [rbx + 12]
	movss dword ptr [rdi + 76], xmm0
	mov eax, dword ptr [rbx + 24]
	mov dword ptr [rdi + 84], eax
	mov eax, dword ptr [rbp - 232]
	mov dword ptr [rdi + 92], eax
	movss xmm0, dword ptr [rbp - 228]
	movss dword ptr [rdi + 96], xmm0
	movss xmm0, dword ptr [rdi + 116]
	movss dword ptr [rdi + 100], xmm0
	mov rsi, r14
	call copy_string_bounded_import
	movss xmm0, dword ptr [rbx + 16]
	lea rsi, [rbp - 472]
	mov ecx, 30
	mov rdi, rsp
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	call store_timecycle_override
	mov r12d, eax
	jmp .L8f042
.L8f03c:
	mov r12d, 7
.L8f042:
	mov eax, r12d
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
	add rsp, 664
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_timecycle_variable_override, . - add_timecycle_variable_override
.endif

// Changes a named override of one timecycle variable.
.ifndef FROM_C_change_timecycle_variable_override
	.section .text.change_timecycle_variable_override,"ax",@progbits
	.globl change_timecycle_variable_override
	.type change_timecycle_variable_override,@function
change_timecycle_variable_override:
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
	mov edi, r9d
	mov rbx, r8
	mov r14, rdx
	mov rsi, qword ptr [rbp + 48]
	call resolve_timecycle_variable_hash
	mov rdi, r14
	mov rsi, rbx
	mov edx, 1
	mov ecx, eax
	movss xmm0, dword ptr [rbp + 56]
	call modify_timecycle_override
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
	.size change_timecycle_variable_override, . - change_timecycle_variable_override
.endif

// Logs that JSON timecycle presets are not read and returns an error.
.ifndef FROM_C_load_timecycle_preset_json
	.section .text.load_timecycle_preset_json,"ax",@progbits
	.globl load_timecycle_preset_json
	.type load_timecycle_preset_json,@function
load_timecycle_preset_json:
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
	mov rbx, r8
	mov rdi, qword ptr [rbp + 56]
	test rdi, rdi
	je .L8f1c7
	mov eax, dword ptr [rbp + 64]
	test eax, eax
	je .L8f1c7
	mov esi, eax
	lea rdx, [rip + aTimeCyclePrese]
	xor eax, eax
	call measure_text_length_import
.L8f1c7:
	xor eax, eax
	test rbx, rbx
	setne al
	lea eax, [2*rax + 1]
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
	.size load_timecycle_preset_json, . - load_timecycle_preset_json
.endif

// Unsure: walks the active overrides and copies or counts them.
.ifndef FROM_C_list_timecycle_overrides
	.section .text.list_timecycle_overrides,"ax",@progbits
	.globl list_timecycle_overrides
	.type list_timecycle_overrides,@function
list_timecycle_overrides:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	mov r14, rdx
	call is_on_script_thread
	mov ecx, dword ptr [rip + vise_int_38eec4]
	xor edx, edx
	test al, al
	mov r15d, 0
	cmovne r15d, ecx
	test r15d, r15d
	jle .L8f320
	mov rbx, qword ptr [rip + vise_long_38eed0]
	mov r13d, r15d
	inc r13
	neg r15d
	xor edx, edx
	lea r12, [rip + vise_data_38eee0]
	mov qword ptr [rbp - 240], r14
.L8f2bb:
	movsxd rax, dword ptr [r12 + 4*r13 - 8]
	imul rax, rax, 240
	cmp qword ptr [rbx + rax], r14
	jne .L8f314
	lea rdi, [r12 + 4*r13]
	add rdi, -8
	mov byte ptr [rbx + rax + 76], 0
	lea rsi, [r12 + 4*r13]
	add rsi, -4
	lea r14d, [rcx - 1]
	mov dword ptr [rip + vise_int_38eec4], r14d
	add ecx, r15d
	mov dword ptr [rbp - 228], edx
	movsxd rdx, ecx
	shl rdx, 2
	call memmove
	mov edx, dword ptr [rbp - 228]
	inc edx
	mov ecx, r14d
	mov r14, qword ptr [rbp - 240]
.L8f314:
	dec r13
	inc r15d
	cmp r13, 1
	ja .L8f2bb
.L8f320:
	mov eax, edx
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	mov eax, 1
	test rdx, rdx
	je inside_8f562
	.size list_timecycle_overrides, . - list_timecycle_overrides
.endif

// Fills a structure with timecycle override counters.
.ifndef FROM_C_get_timecycle_statistics
	.section .text.get_timecycle_statistics,"ax",@progbits
	.globl get_timecycle_statistics
	.type get_timecycle_statistics,@function
get_timecycle_statistics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 280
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
	mov rbx, rdx
	cmp dword ptr [rdx], 64
	jb .L8f50d
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	mov eax, dword ptr [rip + vise_int_38eec4]
	test eax, eax
	jle .L8f438
	mov rcx, qword ptr [rip + vise_long_38eed0]
	shl rax, 2
	xor edx, edx
	lea r8, [rip + vise_data_38eee0]
	xor r12d, r12d
.L8f415:
	movsxd r9, dword ptr [rdx + r8]
	imul r9, r9, 240
	movzx r9d, byte ptr [rcx + r9 + 77]
	xor r9d, 1
	add r12d, r9d
	add rdx, 4
	cmp rax, rdx
	jne .L8f415
	jmp .L8f43b
.L8f438:
	xor r12d, r12d
.L8f43b:
	call is_on_script_thread
	test al, al
	je .L8f4b9
	lea rdi, [rbp - 328]
	call read_timecycle_state
	mov ecx, eax
	xor r14d, r14d
	mov r15d, 0
	mov eax, 0
	test cl, cl
	je .L8f4c1
	mov r14d, 4294967295
	lea r15, [rbp - 256]
.L8f471:
	inc r14d
	mov edi, r14d
	mov rsi, r15
	call read_timecycle_variable
	test al, al
	jne .L8f471
	lea rdi, [rbp - 328]
	call get_timecycle_modifier_list
	mov r15d, eax
	lea rsi, [rbp - 232]
	xor edi, edi
	call get_timecycle_cycle_list
	mov r13d, eax
	mov edi, 1
	lea rsi, [rbp - 232]
	call get_timecycle_cycle_list
	add eax, r13d
	jmp .L8f4c1
.L8f4b9:
	xor r14d, r14d
	xor r15d, r15d
	xor eax, eax
.L8f4c1:
	mov ecx, dword ptr [rip + vise_int_38eec4]
	sub ecx, r12d
	mov rdx, qword ptr [rip + vise_long_38eec8]
	mov r8, qword ptr [rip + vise_long_38f2e8]
	mov r9, qword ptr [rip + vise_long_38f2e0]
	mov dword ptr [rbx], 64
	mov dword ptr [rbx + 4], r15d
	mov dword ptr [rbx + 8], r14d
	mov dword ptr [rbx + 12], eax
	mov dword ptr [rbx + 16], r12d
	mov dword ptr [rbx + 20], ecx
	xor eax, eax
	mov qword ptr [rbx + 24], rax
	mov qword ptr [rbx + 32], rdx
	mov qword ptr [rbx + 40], r8
	mov qword ptr [rbx + 48], r9
	mov qword ptr [rbx + 56], rax
.L8f50d:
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
	add rsp, 280
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_8f562
inside_8f562:
	ret
	.size get_timecycle_statistics, . - get_timecycle_statistics
.endif

// Returns the id of the modifier at an index.
.ifndef FROM_C_get_timecycle_id_at
	.section .text.get_timecycle_id_at,"ax",@progbits
	.globl get_timecycle_id_at
	.type get_timecycle_id_at,@function
get_timecycle_id_at:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test edi, edi
	js .L8f590
	mov ebx, edi
	lea rdi, [rbp - 16]
	call get_timecycle_modifier_list
	cmp eax, ebx
	jle .L8f590
	mov rax, qword ptr [rbp - 16]
	mov ecx, ebx
	mov rax, qword ptr [rax + 8*rcx]
	test rax, rax
	je .L8f590
	mov eax, dword ptr [rax + 56]
	jmp .L8f592
.L8f590:
	xor eax, eax
.L8f592:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_timecycle_id_at, . - get_timecycle_id_at
.endif

// Copies a modifier's fields into a 40 byte information structure.
.ifndef FROM_C_fill_timecycle_entry_info
	.section .text.fill_timecycle_entry_info,"ax",@progbits
	.globl fill_timecycle_entry_info
	.type fill_timecycle_entry_info,@function
fill_timecycle_entry_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14d, edi
	lea r15, [rbp - 32]
	mov rdi, r15
	call get_timecycle_modifier_list
	mov rax, qword ptr [r15]
	mov ecx, r14d
	mov rax, qword ptr [rax + 8*rcx]
	mov ecx, dword ptr [rax + 56]
	mov edx, dword ptr [rax + 4]
	mov esi, dword ptr [rax + 72]
	movss xmm0, dword ptr [rax + 88]
	movzx edi, word ptr [rax + 48]
	mov rax, qword ptr [rax + 80]
	mov dword ptr [rbx], 40
	mov dword ptr [rbx + 4], ecx
	mov dword ptr [rbx + 8], r14d
	mov dword ptr [rbx + 12], edx
	mov dword ptr [rbx + 16], esi
	mov qword ptr [rbx + 20], rax
	movss dword ptr [rbx + 28], xmm0
	mov word ptr [rbx + 32], di
	mov word ptr [rbx + 34], 0
	mov dword ptr [rbx + 36], 0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_timecycle_entry_info, . - fill_timecycle_entry_info
.endif

// Turns a variable name into its hash using a name table.
.ifndef FROM_C_resolve_timecycle_variable_hash
	.section .text.resolve_timecycle_variable_hash,"ax",@progbits
	.globl resolve_timecycle_variable_hash
	.type resolve_timecycle_variable_hash,@function
resolve_timecycle_variable_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rsi
	mov ebx, edi
	test edi, edi
	sete al
	test rsi, rsi
	setne r15b
	and r15b, al
	mov r12d, 8
	lea r13, [rip + vise_pointer_1ecca0]
.L8f63c:
	test r15b, r15b
	je .L8f652
	mov rsi, qword ptr [r12 + r13 - 8]
	mov rdi, r14
	call strstr
	test eax, eax
	je .L8f686
.L8f652:
	add r12, 16
	cmp r12, 680
	jne .L8f63c
	test ebx, ebx
	jne .L8f68a
	xor ebx, ebx
	test r14, r14
	je .L8f68a
	cmp byte ptr [r14], 0
	je .L8f68a
	mov rdi, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp hash_name_lowercase
.L8f686:
	mov ebx, dword ptr [r12 + r13]
.L8f68a:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_timecycle_variable_hash, . - resolve_timecycle_variable_hash
.endif

// Checks an override name's characters and length.
.ifndef FROM_C_is_valid_override_name
	.section .text.is_valid_override_name,"ax",@progbits
	.globl is_valid_override_name
	.type is_valid_override_name,@function
is_valid_override_name:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L8f6f0
	xor eax, eax
	movabs rcx, 1125899906850819
.L8f6b0:
	mov dl, byte ptr [rdi + rax]
	test dl, dl
	je .L8f6f4
	lea esi, [rdx - 48]
	cmp sil, 10
	jb .L8f6e1
	mov esi, edx
	and sil, -33
	add sil, -65
	cmp sil, 26
	jb .L8f6e1
	movzx edx, dl
	add edx, -45
	cmp edx, 50
	ja .L8f6f0
	bt rcx, rdx
	jae .L8f6f0
.L8f6e1:
	lea rdx, [rax + 1]
	cmp rax, 63
	mov rax, rdx
	jb .L8f6b0
	jmp .L8f6f7
.L8f6f0:
	xor eax, eax
	jmp .L8f701
.L8f6f4:
	mov rdx, rax
.L8f6f7:
	dec rdx
	cmp rdx, 63
	setb al
.L8f701:
	pop rbp
	ret
	.size is_valid_override_name, . - is_valid_override_name
.endif

// Adds or updates an entry in the override array.
.ifndef FROM_C_store_timecycle_override
	.section .text.store_timecycle_override,"ax",@progbits
	.globl store_timecycle_override
	.type store_timecycle_override,@function
store_timecycle_override:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r10, qword ptr [rip + vise_long_38eed0]
	test r10, r10
	movss dword ptr [rbp - 48], xmm0
	jne .L8f74c
	mov edi, 256
	mov esi, 240
	call calloc
	movss xmm0, dword ptr [rbp - 48]
	mov r10, rax
	mov qword ptr [rip + vise_long_38eed0], rax
	test rax, rax
	je .L8f96d
.L8f74c:
	lea r14, [rbp + 16]
	mov r9d, dword ptr [rip + vise_int_38eec4]
	lea r12, [rip + vise_data_38eee0]
	test r9d, r9d
	jle .L8f8ac
	mov rcx, qword ptr [r14]
	lea rax, [r14 + 8]
	mov qword ptr [rbp - 64], rax
	mov r11b, byte ptr [r14 + 77]
	mov eax, dword ptr [r14 + 72]
	mov dword ptr [rbp - 52], eax
	xor ebx, ebx
	mov byte ptr [rbp - 41], r11b
	mov qword ptr [rbp - 72], rcx
.L8f787:
	movsxd rax, dword ptr [r12]
	imul r13, rax, 240
	cmp qword ptr [r10 + r13], rcx
	jne .L8f7df
	cmp byte ptr [r10 + r13 + 77], r11b
	jne .L8f7df
	lea rdi, [r10 + r13]
	add rdi, 8
	mov rsi, qword ptr [rbp - 64]
	mov r14, r9
	mov r15, r10
	call strcmp
	mov rcx, qword ptr [rbp - 72]
	mov r11b, byte ptr [rbp - 41]
	mov r10, r15
	mov r9, r14
	test eax, eax
	jne .L8f7df
	test r11b, r11b
	je .L8f974
	mov eax, dword ptr [rbp - 52]
	cmp dword ptr [r10 + r13 + 72], eax
	je .L8f974
.L8f7df:
	inc rbx
	add r12, 4
	cmp r9, rbx
	jne .L8f787
	mov ebx, 4294967295
	lea r14, [rbp + 16]
.L8f7f4:
	xor ecx, ecx
	test r9d, r9d
	lea r12, [rip + vise_data_38eee0]
	jle .L8f83c
	lea rax, [4*r9]
	lea rdx, [rip + vise_data_38eee0]
	xor esi, esi
.L8f813:
	movsxd rdi, dword ptr [rsi + rdx]
	imul rdi, rdi, 240
	xor r8d, r8d
	cmp byte ptr [r10 + rdi + 77], r11b
	sete r8b
	add ecx, r8d
	add rsi, 4
	cmp rax, rsi
	jne .L8f813
	cmp ecx, 64
	sete cl
.L8f83c:
	test ebx, ebx
	js .L8f887
	mov eax, ebx
	lea rcx, [rip + vise_data_38eee0]
	lea rdi, [rcx + 4*rax]
	movsxd rdx, dword ptr [rdi]
	imul rdx, rdx, 240
	mov byte ptr [r10 + rdx + 76], 0
	lea rsi, [rcx + 4*rax]
	add rsi, 4
	dec r9d
	mov eax, r9d
	sub eax, ebx
	movsxd rdx, eax
	shl rdx, 2
	mov rbx, r9
	mov r15, r10
	call memmove
	mov r10, r15
	mov r9, rbx
	jmp .L8f8a7
.L8f887:
	test r11b, r11b
	sete dl
	mov eax, 5
	cmp r9d, 256
	je .L8f95e
	and dl, cl
	jne .L8f95e
.L8f8a7:
	movss xmm0, dword ptr [rbp - 48]
.L8f8ac:
	xorps xmm2, xmm2
	ucomiss xmm2, xmm0
	jb .L8f8c0
	movss xmm1, dword ptr [r14 + 84]
	movss dword ptr [r14 + 80], xmm1
.L8f8c0:
	ucomiss xmm0, xmm2
	jbe .L8f8dc
	movss xmm2, dword ptr [r14 + 84]
	subss xmm2, dword ptr [r14 + 80]
	andps xmm2, xmmword ptr [rip + block_16bde0]
	divss xmm2, xmm0
.L8f8dc:
	movss dword ptr [r14 + 88], xmm2
	mov byte ptr [r14 + 76], 1
	lea rdi, [r10 + 76]
	mov ebx, 4294967295
.L8f8f0:
	inc ebx
	cmp byte ptr [rdi], 0
	lea rdi, [rdi + 240]
	jne .L8f8f0
	mov r15d, r9d
	test r9d, r9d
	jle .L8f934
	mov eax, dword ptr [r14 + 92]
	mov r15d, r9d
.L8f90d:
	movsxd rcx, dword ptr [r12 + 4*r15 - 4]
	imul rdx, rcx, 240
	cmp dword ptr [r10 + rdx + 92], eax
	jle .L8f934
	mov dword ptr [r12 + 4*r15], ecx
	dec r15
	lea rcx, [r15 + 1]
	cmp rcx, 1
	ja .L8f90d
	xor r15d, r15d
.L8f934:
	add rdi, -316
	mov edx, 240
	mov rsi, r14
	mov r14, r9
	call memcpy_import
	movsxd rax, r15d
	mov dword ptr [r12 + 4*rax], ebx
	inc r14d
	mov dword ptr [rip + vise_int_38eec4], r14d
	xor eax, eax
.L8f95e:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8f96d:
	mov eax, 5
	jmp .L8f95e
.L8f974:
	movss xmm0, dword ptr [r10 + r13 + 80]
	lea r14, [rbp + 16]
	movss dword ptr [r14 + 80], xmm0
	movss xmm0, dword ptr [r10 + r13 + 108]
	movss dword ptr [r14 + 108], xmm0
	jmp .L8f7f4
	.size store_timecycle_override, . - store_timecycle_override
.endif

// Finds overrides by name and changes their strength.
.ifndef FROM_C_modify_timecycle_override
	.section .text.modify_timecycle_override,"ax",@progbits
	.globl modify_timecycle_override
	.type modify_timecycle_override,@function
modify_timecycle_override:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	movss dword ptr [rbp - 52], xmm0
	mov ebx, ecx
	mov dword ptr [rbp - 56], edx
	mov r14, rsi
	mov r12, rdi
	mov rdi, rsi
	call is_valid_override_name
	mov r13d, 1
	test al, al
	je .L8fb4f
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp - 52]
	ucomiss xmm1, xmm0
	jb .L8fb4f
	movss xmm0, dword ptr [rip + vise_int_16c9f8]
	ucomiss xmm0, xmm1
	jb .L8fb4f
	mov r13d, 7
	call is_on_script_thread
	test al, al
	je .L8fb4f
	mov eax, dword ptr [rip + vise_int_38eec4]
	test eax, eax
	jle .L8fb49
	mov qword ptr [rbp - 80], r14
	mov rcx, rax
	mov r13, qword ptr [rip + vise_long_38eed0]
	mov dword ptr [rbp - 60], ebx
	test ebx, ebx
	setne al
	and al, byte ptr [rbp - 56]
	mov byte ptr [rbp - 41], al
	lea rbx, [rcx + 1]
	mov qword ptr [rbp - 72], rcx
	mov r14d, ecx
	neg r14d
	mov dword ptr [rbp - 48], 0
	lea rcx, [rip + vise_data_38eee0]
.L8fa49:
	movsxd rax, dword ptr [rcx + 4*rbx - 8]
	imul r15, rax, 240
	cmp qword ptr [r13 + r15], r12
	jne .L8fb27
	mov eax, dword ptr [rbp - 56]
	cmp byte ptr [r13 + r15 + 77], al
	jne .L8fb27
	lea rdi, [r15 + r13]
	add rdi, 8
	mov rsi, qword ptr [rbp - 80]
	call strcmp
	test eax, eax
	je .L8fa8f
	lea rcx, [rip + vise_data_38eee0]
	jmp .L8fb27
.L8fa8f:
	cmp byte ptr [rbp - 41], 0
	movss xmm1, dword ptr [rbp - 52]
	lea rcx, [rip + vise_data_38eee0]
	je .L8faab
	mov eax, dword ptr [rbp - 60]
	cmp dword ptr [r13 + r15 + 72], eax
	jne .L8fb27
.L8faab:
	xorps xmm0, xmm0
	ucomiss xmm0, xmm1
	jae .L8fae3
	movss xmm0, dword ptr [r13 + r15 + 80]
	xorps xmm2, xmm2
	ucomiss xmm2, xmm0
	jae .L8fae3
	mov dword ptr [r13 + r15 + 84], 0
	divss xmm0, xmm1
	movss dword ptr [r13 + r15 + 88], xmm0
	mov byte ptr [r13 + r15 + 78], 1
	mov al, 1
	mov dword ptr [rbp - 48], eax
	jmp .L8fb27
.L8fae3:
	lea rdi, [rcx + 4*rbx]
	add rdi, -8
	mov byte ptr [r13 + r15 + 76], 0
	lea rsi, [rcx + 4*rbx - 4]
	mov rax, qword ptr [rbp - 72]
	lea r15d, [rax - 1]
	mov dword ptr [rip + vise_int_38eec4], r15d
	add eax, r14d
	movsxd rdx, eax
	shl rdx, 2
	call memmove
	lea rcx, [rip + vise_data_38eee0]
	mov al, 1
	mov dword ptr [rbp - 48], eax
	mov eax, r15d
	mov qword ptr [rbp - 72], rax
.L8fb27:
	dec rbx
	inc r14d
	cmp rbx, 1
	ja .L8fa49
	xor eax, eax
	test byte ptr [rbp - 48], 1
	mov r13d, 6
	cmovne r13d, eax
	jmp .L8fb4f
.L8fb49:
	mov r13d, 6
.L8fb4f:
	mov eax, r13d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size modify_timecycle_override, . - modify_timecycle_override
.endif

// Tests whether a variable passes the requested filter kind.
.ifndef FROM_C_matches_timecycle_variable_filter
	.section .text.matches_timecycle_variable_filter,"ax",@progbits
	.globl matches_timecycle_variable_filter
	.type matches_timecycle_variable_filter,@function
matches_timecycle_variable_filter:
	cmp esi, 2
	.byte 0x74,0x2b
	cmp esi, 1
	je .L8fb84
	test esi, esi
	.byte 0x75,0x4f
	cmp dword ptr [rdi + 4], 6
	setne cl
	movss xmm1, dword ptr [rdi + 12]
	ucomiss xmm1, xmm0
	setae al
	or al, cl
	ret
.L8fb84:
	mov eax, dword ptr [rdi + 4]
	and eax, -2
	cmp eax, 2
	sete al
	ret
	.size matches_timecycle_variable_filter, . - matches_timecycle_variable_filter
.endif

// Tests a variable type and that the value lies from 0 to 1.
.ifndef FROM_C_is_fraction_variable_match
	.section .text.is_fraction_variable_match,"ax",@progbits
	.globl is_fraction_variable_match
	.type is_fraction_variable_match,@function
is_fraction_variable_match:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rdi + 4]
	and eax, -2
	cmp eax, 2
	sete al
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	setae cl
	and cl, al
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm0
	setae al
	and al, cl
	pop rbp
	ret
	.globl inside_8fbbe
inside_8fbbe:
	xor eax, eax
	ret
	.size is_fraction_variable_match, . - is_fraction_variable_match
.endif

// Applies, blends and restores float overrides kept per entity.
.ifndef FROM_C_update_entity_value_overrides
	.section .text.update_entity_value_overrides,"ax",@progbits
	.globl update_entity_value_overrides
	.type update_entity_value_overrides,@function
update_entity_value_overrides:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rip + vise_int_38f2f4], 0
	jne .L8fbe0
	cmp dword ptr [rip + vise_int_38f2f8], 0
	jne .L8fbe0
	cmp dword ptr [rip + vise_int_38f2fc], 0
	je .L8fbf2
.L8fbe0:
	mov eax, dword ptr [rip + vise_int_38f300]
	inc eax
	mov dword ptr [rip + vise_int_38f300], eax
	test al, 7
	je .L8fbf4
.L8fbf2:
	pop rbp
	ret
.L8fbf4:
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_8fbfa
inside_8fbfa:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, dword ptr [rip + vise_int_38f2fc]
	test r14d, r14d
	jle .L8fc80
	lea rax, [r14 + 2*r14]
	inc r14
	lea r15, [rip + vise_data_38f310]
	lea rbx, [r15 + 8*rax]
	add rbx, -24
.L8fc27:
	mov rdi, rbx
	mov rsi, rbx
	call apply_entity_value_override
	movss xmm0, dword ptr [rbx + 20]
	ucomiss xmm0, dword ptr [rbx + 16]
	jne .L8fc66
	jp .L8fc66
.L8fc3f:
	movsxd rax, dword ptr [rip + vise_int_38f2fc]
	dec rax
	mov dword ptr [rip + vise_int_38f2fc], eax
	lea rax, [rax + 2*rax]
	mov rcx, qword ptr [r15 + 8*rax + 16]
	mov qword ptr [rbx + 16], rcx
	movups xmm0, xmmword ptr [r15 + 8*rax]
	movups xmmword ptr [rbx], xmm0
	jmp .L8fc73
.L8fc66:
	mov rdi, rbx
	call get_entity_float_field
	test rax, rax
	je .L8fc3f
.L8fc73:
	dec r14
	add rbx, -24
	cmp r14, 1
	ja .L8fc27
.L8fc80:
	mov eax, dword ptr [rip + vise_int_38f2f4]
	or eax, dword ptr [rip + vise_int_38f2f8]
	je .L8fd4e
	lea rbx, [rip + vise_data_390b10]
	mov edi, 1
	mov rsi, rbx
	mov edx, 256
	call list_catalogue_keys
	test eax, eax
	jle .L8fd4e
	mov r14d, eax
	dec r14d
	mov eax, 255
	cmp r14d, eax
	cmovae r14d, eax
	inc r14d
	mov eax, dword ptr [rip + vise_int_38f2fc]
	xor r15d, r15d
	lea r12, [rip + vise_data_38f310]
.L8fcd8:
	test eax, eax
	jle .L8fd2f
	mov rdx, r15
	shl rdx, 4
	lea rcx, [rbx + rdx]
	add rdx, rbx
	add rdx, 8
	mov esi, eax
	xor edi, edi
	xor r8d, r8d
.L8fcf5:
	test r8b, 1
	je .L8fd08
	inc rdi
	mov r8b, 1
	cmp rdi, rsi
	jne .L8fcf5
	jmp .L8fd46
.L8fd08:
	lea r8, [rdi + 2*rdi]
	mov r9, qword ptr [r12 + 8*r8]
	xor r9, qword ptr [rcx]
	mov r8, qword ptr [r12 + 8*r8 + 8]
	xor r8, qword ptr [rdx]
	or r8, r9
	sete r8b
	inc rdi
	cmp rdi, rsi
	jne .L8fcf5
	test r8b, r8b
	jne .L8fd46
.L8fd2f:
	mov rdi, r15
	shl rdi, 4
	add rdi, rbx
	xor esi, esi
	call apply_entity_value_override
	mov eax, dword ptr [rip + vise_int_38f2fc]
.L8fd46:
	inc r15
	cmp r15, r14
	jne .L8fcd8
.L8fd4e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size update_entity_value_overrides, . - update_entity_value_overrides
.endif

// Forwards two values to the size writing helper.
.ifndef FROM_C_write_override_value_size
	.section .text.write_override_value_size,"ax",@progbits
	.globl write_override_value_size
	.type write_override_value_size,@function
write_override_value_size:
	push rbp
	mov rbp, rsp
	lea rdx, [rip + vise_data_1ecf40]
	mov ecx, 80
	pop rbp
	jmp write_capped_size
	.size write_override_value_size, . - write_override_value_size
.endif

// Writes an entity's overridden float and returns its location.
.ifndef FROM_C_apply_entity_value_override
	.section .text.apply_entity_value_override,"ax",@progbits
	.globl apply_entity_value_override
	.type apply_entity_value_override,@function
apply_entity_value_override:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov r14, rsi
	mov rbx, rdi
	call get_entity_float_field
	test rax, rax
	je .L8fed2
	mov rcx, rax
	test r14, r14
	je .L8fda8
	movss xmm0, dword ptr [rax]
	ucomiss xmm0, dword ptr [r14 + 20]
	mov rcx, rax
	jne .L8fda8
	jp .L8fda8
	lea rcx, [r14 + 16]
.L8fda8:
	movss xmm2, dword ptr [rcx]
	mov edx, dword ptr [rip + vise_int_38f2f8]
	test edx, edx
	jle .L8fdd9
	mov rsi, qword ptr [rbx]
	mov rdi, qword ptr [rbx + 8]
	lea rcx, [rip + vise_data_391b20]
.L8fdc4:
	cmp qword ptr [rcx - 16], rsi
	jne .L8fdd0
	cmp qword ptr [rcx - 8], rdi
	je .L8fe15
.L8fdd0:
	add rcx, 24
	dec rdx
	jne .L8fdc4
.L8fdd9:
	mov edx, dword ptr [rip + vise_int_38f2f4]
	movaps xmm1, xmm2
	test edx, edx
	jle .L8fe36
	lea rcx, [rip + vise_data_392120]
	xorps xmm0, xmm0
.L8fdf0:
	ucomiss xmm2, dword ptr [rcx - 8]
	jb .L8fe07
	movss xmm1, dword ptr [rcx - 4]
	ucomiss xmm1, xmm0
	jne .L8fe02
	jnp .L8fe15
.L8fe02:
	ucomiss xmm1, xmm2
	ja .L8fe15
.L8fe07:
	add rcx, 88
	dec rdx
	jne .L8fdf0
	movaps xmm1, xmm2
	jmp .L8fe36
.L8fe15:
	movss xmm0, dword ptr [rcx]
	ucomiss xmm0, dword ptr [rip + int_16c594]
	movaps xmm1, xmm2
	jne .L8fe27
	jnp .L8fe36
.L8fe27:
	maxss xmm0, dword ptr [rip + int_16c9ac]
	movaps xmm1, xmm2
	divss xmm1, xmm0
.L8fe36:
	movss xmm0, dword ptr [rax]
	test r14, r14
	jne .L8fe7d
	ucomiss xmm1, xmm0
	jne .L8fe4a
	jnp .L8fed2
.L8fe4a:
	mov ecx, dword ptr [rip + vise_int_38f2fc]
	cmp ecx, 255
	jg .L8fed2
	movsxd rdx, ecx
	inc ecx
	mov dword ptr [rip + vise_int_38f2fc], ecx
	lea rcx, [rdx + 2*rdx]
	lea rdx, [rip + vise_data_38f310]
	lea r14, [rdx + 8*rcx]
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [r14], xmm0
	movss xmm0, dword ptr [rax]
.L8fe7d:
	ucomiss xmm1, xmm0
	jne .L8fe84
	jnp .L8fec6
.L8fe84:
	movups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 64]
	movaps xmmword ptr [rsi], xmm0
	movd eax, xmm1
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], 0
	movabs rdi, -8068933517934461193
	mov edx, 3
	movss dword ptr [rbp - 24], xmm2
	movss dword ptr [rbp - 20], xmm1
	call call_game_native
	movss xmm1, dword ptr [rbp - 20]
	movss xmm2, dword ptr [rbp - 24]
.L8fec6:
	movss dword ptr [r14 + 16], xmm2
	movss dword ptr [r14 + 20], xmm1
.L8fed2:
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size apply_entity_value_override, . - apply_entity_value_override
.endif

// Unsure: returns whether the caller is in a script.
.ifndef FROM_C_is_entity_override_ready
	.section .text.is_entity_override_ready,"ax",@progbits
	.globl is_entity_override_ready
	.type is_entity_override_ready,@function
is_entity_override_ready:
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
	call is_on_script_thread
	movzx eax, al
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
	.size is_entity_override_ready, . - is_entity_override_ready
.endif

// Adds a named override for an entity and checks its owner.
.ifndef FROM_C_add_entity_value_override
	.section .text.add_entity_value_override,"ax",@progbits
	.globl add_entity_value_override
	.type add_entity_value_override,@function
add_entity_value_override:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 264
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
	mov r12d, 1
	test r8, r8
	je .L90091
	mov r15, r8
	cmp dword ptr [r8], 80
	jb .L90091
	mov r14, rdx
	lea rbx, [r15 + 16]
	mov rdi, rbx
	call is_valid_entity_override_name
	test al, al
	je .L90091
	movss xmm0, dword ptr [r15 + 4]
	movaps xmm1, xmm0
	subss xmm1, xmm0
	xorps xmm2, xmm2
	ucomiss xmm1, xmm2
	jne .L90091
	jp .L90091
	movss xmm1, dword ptr [r15 + 8]
	ucomiss xmm2, xmm1
	ja .L90091
	ucomiss xmm2, xmm0
	ja .L90091
	movaps xmm3, xmm1
	subss xmm3, xmm1
	ucomiss xmm3, xmm2
	jne .L90091
	jp .L90091
	ucomiss xmm1, xmm2
	jbe .L900ea
	ucomiss xmm0, xmm1
	jb .L900ea
.L90091:
	mov eax, r12d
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
	add rsp, 264
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L900ea:
	movss xmm0, dword ptr [r15 + 12]
	ucomiss xmm0, xmm2
	jb .L90091
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm0
	jb .L90091
	mov r12d, 7
	call is_on_script_thread
	test al, al
	je .L90091
	movsxd rax, dword ptr [rip + vise_int_38f2f4]
	imul rdx, rax, 88
	lea r12, [rip + vise_data_392110]
	add rdx, r12
	xor ecx, ecx
	cmp rax, 32
	mov qword ptr [rbp - 248], rdx
	cmovl rcx, rdx
	mov qword ptr [rbp - 232], rcx
	mov r13d, eax
	test rax, rax
	mov qword ptr [rbp - 240], r13
	jle .L90178
.L9014d:
	lea rdi, [r12 + 20]
	mov rsi, rbx
	call strcmp
	test eax, eax
	jne .L9016f
	mov qword ptr [rbp - 232], r12
	cmp qword ptr [r12], r14
	jne .L90206
.L9016f:
	add r12, 88
	dec r13
	jne .L9014d
.L90178:
	mov rax, qword ptr [rbp - 232]
	test rax, rax
	je .L901fb
	cmp rax, qword ptr [rbp - 248]
	jne .L9019c
	mov rcx, qword ptr [rbp - 240]
	inc ecx
	mov dword ptr [rip + vise_int_38f2f4], ecx
.L9019c:
	xorps xmm0, xmm0
	lea rsi, [rbp - 320]
	movaps xmmword ptr [rsi + 48], xmm0
	movaps xmmword ptr [rsi + 32], xmm0
	movaps xmmword ptr [rsi + 16], xmm0
	movaps xmmword ptr [rsi], xmm0
	mov dword ptr [rsi + 64], 0
	movss xmm0, dword ptr [r15 + 12]
	movsd xmm1, qword ptr [r15 + 4]
	mov qword ptr [rax], r14
	movsd qword ptr [rax + 8], xmm1
	movss dword ptr [rax + 16], xmm0
	add rax, 20
	mov ecx, 17
	mov rdi, rax
	rep movsd dword ptr es:[rdi], dword ptr [rsi]
	mov rdi, rax
	mov rsi, rbx
	call copy_string_bounded_import
	call inside_8fbfa
	xor r12d, r12d
	jmp .L90091
.L901fb:
	mov r12d, 5
	jmp .L90091
.L90206:
	mov r12d, 4
	jmp .L90091
	.size add_entity_value_override, . - add_entity_value_override
.endif

// Removes an entity's override with a given name.
.ifndef FROM_C_remove_entity_named_override
	.section .text.remove_entity_named_override,"ax",@progbits
	.globl remove_entity_named_override
	.type remove_entity_named_override,@function
remove_entity_named_override:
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
	mov rbx, r8
	mov r14, rdx
	mov rdi, r8
	call is_valid_entity_override_name
	mov r15d, 1
	test al, al
	je .L902a2
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L902a2
	mov rdi, r14
	mov rsi, rbx
	call erase_entity_overrides
	xor ecx, ecx
	test eax, eax
	mov r15d, 6
	cmovne r15d, ecx
.L902a2:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_entity_named_override, . - remove_entity_named_override
.endif

// Removes all entity overrides of one owner.
.ifndef FROM_C_remove_owner_overrides
	.section .text.remove_owner_overrides,"ax",@progbits
	.globl remove_owner_overrides
	.type remove_owner_overrides,@function
remove_owner_overrides:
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
	mov rbx, rdx
	call is_on_script_thread
	test al, al
	je .L90356
	mov rdi, rbx
	xor esi, esi
	call erase_entity_overrides
	jmp .L90358
.L90356:
	xor eax, eax
.L90358:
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
	.size remove_owner_overrides, . - remove_owner_overrides
.endif

// Stores or updates an entity's override value and original.
.ifndef FROM_C_set_entity_value_override
	.section .text.set_entity_value_override,"ax",@progbits
	.globl set_entity_value_override
	.type set_entity_value_override,@function
set_entity_value_override:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	mov rax, r9
	or rax, r8
	mov ebx, 1
	je .L905af
	movss xmm1, dword ptr [rbp + 48]
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jb .L905af
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, xmm1
	jb .L905af
	mov qword ptr [rbp - 224], r8
	mov qword ptr [rbp - 216], r9
	mov ebx, 7
	call is_on_script_thread
	test al, al
	je .L905af
	lea rdi, [rbp - 224]
	call get_entity_float_field
	test rax, rax
	je .L904fd
	mov r14d, dword ptr [rip + vise_int_38f2f8]
	lea r15, [rip + vise_long_391b10]
	test r14d, r14d
	jle .L90507
	lea rax, [r14 + 2*r14]
	inc r14
	lea rbx, [r15 + 8*rax]
	add rbx, -24
.L9047f:
	mov rdi, rbx
	call get_entity_float_field
	test rax, rax
	jne .L904b1
	movsxd rax, dword ptr [rip + vise_int_38f2f8]
	dec rax
	mov dword ptr [rip + vise_int_38f2f8], eax
	lea rax, [rax + 2*rax]
	mov rcx, qword ptr [r15 + 8*rax + 16]
	mov qword ptr [rbx + 16], rcx
	movups xmm0, xmmword ptr [r15 + 8*rax]
	movups xmmword ptr [rbx], xmm0
.L904b1:
	dec r14
	add rbx, -24
	cmp r14, 1
	ja .L9047f
	movsxd r14, dword ptr [rip + vise_int_38f2f8]
	test r14, r14
	movss xmm1, dword ptr [rbp + 48]
	movss xmm0, dword ptr [rip + int_16c594]
	jle .L90514
	mov rcx, qword ptr [rbp - 224]
	mov rdx, qword ptr [rbp - 216]
	cmp qword ptr [rip + vise_long_391b10], rcx
	jne .L90520
	cmp qword ptr [rip + vise_long_391b18], rdx
	jne .L90520
	xor eax, eax
	mov cl, 1
	jmp .L9055e
.L904fd:
	mov ebx, 6
	jmp .L905af
.L90507:
	movss xmm1, dword ptr [rbp + 48]
	movss xmm0, dword ptr [rip + int_16c594]
.L90514:
	xor eax, eax
	ucomiss xmm0, xmm1
	ja .L9057e
	jmp .L905a8
.L90520:
	mov r8d, r14d
	lea r9, [r8 - 1]
	lea r10, [rip + vise_data_391b30]
	xor eax, eax
.L90530:
	cmp r9, rax
	je .L90552
	mov r11, r10
	add r10, 24
	inc rax
	cmp qword ptr [r11 - 8], rcx
	jne .L90530
	cmp qword ptr [r11], rdx
	jne .L90530
	cmp rax, r8
	setb cl
	jmp .L9055e
.L90552:
	inc rax
	cmp rax, r8
	setb cl
	mov eax, r8d
.L9055e:
	mov ebx, 5
	cmp eax, 64
	je .L905af
	movss xmm1, dword ptr [rbp + 48]
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, xmm1
	jbe .L90600
.L9057e:
	mov ecx, eax
	lea rcx, [rcx + 2*rcx]
	movups xmm0, xmmword ptr [rbp - 224]
	movups xmmword ptr [r15 + 8*rcx], xmm0
	movss dword ptr [r15 + 8*rcx + 16], xmm1
	xor ecx, ecx
	cmp eax, r14d
	sete cl
	add ecx, r14d
	mov dword ptr [rip + vise_int_38f2f8], ecx
.L905a8:
	call inside_8fbfa
	xor ebx, ebx
.L905af:
	mov eax, ebx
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
.L90600:
	test cl, cl
	je .L905a8
	dec r14
	mov dword ptr [rip + vise_int_38f2f8], r14d
	lea rcx, [r14 + 2*r14]
	mov eax, eax
	lea rax, [rax + 2*rax]
	mov rdx, qword ptr [r15 + 8*rcx + 16]
	mov qword ptr [r15 + 8*rax + 16], rdx
	movups xmm0, xmmword ptr [r15 + 8*rcx]
	movups xmmword ptr [r15 + 8*rax], xmm0
	jmp .L905a8
	.size set_entity_value_override, . - set_entity_value_override
.endif

// Unsure: returns zero if the fifth argument is zero, else error 7.
.ifndef FROM_C_report_override_argument
	.section .text.report_override_argument,"ax",@progbits
	.globl report_override_argument
	.type report_override_argument,@function
report_override_argument:
	push rbp
	mov rbp, rsp
	test r8d, r8d
	mov eax, 7
	cmove eax, r8d
	pop rbp
	ret
	.size report_override_argument, . - report_override_argument
.endif

// Fills a 112 byte structure with override counts.
.ifndef FROM_C_get_override_statistics
	.section .text.get_override_statistics,"ax",@progbits
	.globl get_override_statistics
	.type get_override_statistics,@function
get_override_statistics:
	push rbp
	mov rbp, rsp
	mov eax, 1
	test rdx, rdx
	je .L90691
	cmp dword ptr [rdx], 112
	jb .L90691
	xorps xmm0, xmm0
	movups xmmword ptr [rdx + 88], xmm0
	movups xmmword ptr [rdx + 72], xmm0
	movups xmmword ptr [rdx + 56], xmm0
	movups xmmword ptr [rdx + 40], xmm0
	movups xmmword ptr [rdx + 24], xmm0
	movups xmmword ptr [rdx + 8], xmm0
	mov qword ptr [rdx + 104], 0
	mov dword ptr [rdx], 112
	mov eax, dword ptr [rip + vise_int_38f2f4]
	mov dword ptr [rdx + 4], eax
	mov dword ptr [rdx + 16], 1
	xor eax, eax
.L90691:
	pop rbp
	ret
	.size get_override_statistics, . - get_override_statistics
.endif

// Checks a name's characters and length.
.ifndef FROM_C_is_valid_entity_override_name
	.section .text.is_valid_entity_override_name,"ax",@progbits
	.globl is_valid_entity_override_name
	.type is_valid_entity_override_name,@function
is_valid_entity_override_name:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L906e8
	xor eax, eax
	movabs rcx, 1125899906850819
.L906a8:
	mov dl, byte ptr [rdi + rax]
	test dl, dl
	je .L906ec
	lea esi, [rdx - 48]
	cmp sil, 10
	jb .L906d9
	mov esi, edx
	and sil, -33
	add sil, -65
	cmp sil, 26
	jb .L906d9
	movzx edx, dl
	add edx, -45
	cmp edx, 50
	ja .L906e8
	bt rcx, rdx
	jae .L906e8
.L906d9:
	lea rdx, [rax + 1]
	cmp rax, 63
	mov rax, rdx
	jb .L906a8
	jmp .L906ef
.L906e8:
	xor eax, eax
	jmp .L906f9
.L906ec:
	mov rdx, rax
.L906ef:
	dec rdx
	cmp rdx, 63
	setb al
.L906f9:
	pop rbp
	ret
	.size is_valid_entity_override_name, . - is_valid_entity_override_name
.endif

// Removes matching override records and returns how many.
.ifndef FROM_C_erase_entity_overrides
	.section .text.erase_entity_overrides,"ax",@progbits
	.globl erase_entity_overrides
	.type erase_entity_overrides,@function
erase_entity_overrides:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, dword ptr [rip + vise_int_38f2f4]
	test ebx, ebx
	mov qword ptr [rbp - 56], rbx
	jle .L9077f
	mov r15, rsi
	mov r13, rdi
	xor r14d, r14d
	lea r12, [rip + vise_data_392124]
	lea rdx, [rip + vise_data_392110]
.L90731:
	cmp qword ptr [r12 - 20], r13
	jne .L9075a
	test r15, r15
	je .L90774
	mov rdi, r12
	mov rsi, r15
	mov dword ptr [rbp - 44], r14d
	mov r14, rdx
	call strcmp
	mov rdx, r14
	mov r14d, dword ptr [rbp - 44]
	test eax, eax
	je .L90774
.L9075a:
	lea rsi, [r12 - 20]
	movsxd rax, r14d
	inc r14d
	imul rdi, rax, 88
	add rdi, rdx
	mov ecx, 11
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
.L90774:
	add r12, 88
	dec rbx
	jne .L90731
	jmp .L90782
.L9077f:
	xor r14d, r14d
.L90782:
	mov dword ptr [rip + vise_int_38f2f4], r14d
	mov rbx, qword ptr [rbp - 56]
	cmp ebx, r14d
	je .L90797
	call inside_8fbfa
.L90797:
	sub ebx, r14d
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size erase_entity_overrides, . - erase_entity_overrides
.endif

// Returns the table of VISE exports.
.ifndef FROM_C_get_vise_export_table
	.section .text.get_vise_export_table,"ax",@progbits
	.globl get_vise_export_table
	.type get_vise_export_table,@function
get_vise_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + vise_pointer_1ecf90]
	pop rbp
	ret
	.size get_vise_export_table, . - get_vise_export_table
.endif

// Records a VISE plugin in a list of up to 16.
.ifndef FROM_C_add_vise_plugin
	.section .text.add_vise_plugin,"ax",@progbits
	.globl add_vise_plugin
	.type add_vise_plugin,@function
add_vise_plugin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	movsxd rax, dword ptr [rip + vise_int_392c14]
	cmp rax, 15
	jg .L90845
	mov r14, rdi
	lea ecx, [rax + 1]
	mov dword ptr [rip + vise_int_392c14], ecx
	mov rcx, rax
	shl rcx, 8
	lea r15, [rcx + 8*rax]
	lea r12, [rip + vise_data_392c20]
	lea rdi, [r12 + r15]
	mov edx, 240
	xor esi, esi
	call memset
	mov qword ptr [r12 + r15 + 240], r14
	mov qword ptr [r12 + r15 + 248], rbx
	mov qword ptr [r12 + r15 + 256], 0
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L90845:
	lea rdi, [rip + aViseNoRoomForM]
	mov rsi, rbx
	xor eax, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp write_log_line_cc1cc
	.size add_vise_plugin, . - add_vise_plugin
.endif

// Creates the VISE script thread and logs a failure.
.ifndef FROM_C_start_vise_script
	.section .text.start_vise_script,"ax",@progbits
	.globl start_vise_script
	.type start_vise_script,@function
start_vise_script:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + run_vise_script]
	xor esi, esi
	call forward_two_argument_call
	test al, al
	je .L90876
	pop rbp
	ret
.L90876:
	lea rdi, [rip + aViseDoesNotSta]
	xor eax, eax
	pop rbp
	jmp write_log_line_cc1cc
	.size start_vise_script, . - start_vise_script
.endif

// Starts the VISE plugins and then runs their frame work.
.ifndef FROM_C_run_vise_script
	.section .text.run_vise_script,"ax",@progbits
	.globl run_vise_script
	.type run_vise_script,@function
run_vise_script:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	test al, al
	je .L90b95
	call get_builtin_export_list_cached
	lea rsi, [rip + aKeyboardhandle]
	mov rdi, rax
	call find_name_in_export_table
	test rax, rax
	je .L908d0
	lea rcx, [rip + run_vise_draw_callbacks]
	call rax
.L908d0:
	cmp dword ptr [rip + vise_int_392c14], 0
	jle .L90bb4
	lea r13, [rip + vise_data_392c20]
	lea rbx, [rip + data_393cb0]
	xor r14d, r14d
.L908ee:
	mov rax, r14
	shl rax, 8
	mov qword ptr [rbp - 80], r14
	lea r14, [rax + 8*r14]
	lea r15, [r14 + r13]
	mov rdi, qword ptr [r13 + r14 + 240]
	lea rsi, [rip + aVisePluginInit_0]
	xor edx, edx
	call find_export_table_if_present
	mov r12, rax
	mov rax, qword ptr [r13 + r14 + 240]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	lea rdi, [rbp - 72]
	mov esi, eax
	xor edx, edx
	call enter_mod_context
	test r12, r12
	je .L90a03
	mov qword ptr [rbp - 64], r14
	mov edx, 240
	mov rdi, r15
	lea rsi, [rip + vise_data_1ed0e0]
	call memcpy_import
	mov qword ptr [r15 + 8], r15
	xorpd xmm0, xmm0
	movapd xmmword ptr [rbp - 160], xmm0
	movapd xmmword ptr [rbp - 128], xmm0
	movapd xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 112], 0
	mov dword ptr [rbp - 160], 56
	mov rcx, r15
	lea rdx, [rbp - 160]
	call r12
	test eax, eax
	je .L90a7c
	mov r12d, eax
	lea rax, [rip + vise_data_392c20]
	mov rcx, qword ptr [rbp - 64]
	add rax, rcx
	add rax, 240
	mov rax, qword ptr [rax]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	lea rdx, [rip + aUnknown]
	cmp r12d, 8
	ja .L909dd
	movsxd rcx, r12d
	lea rsi, [rip + vise_data_1bb368]
	movsxd rdx, dword ptr [rsi + 4*rcx - 4]
	add rdx, rsi
.L909dd:
	mov edi, eax
	lea rsi, [rip + aVisePlugInItsS]
	xor eax, eax
	call report_mod_not_running
	lea rdi, [rbp - 72]
	call leave_mod_context
	lea r13, [rip + vise_data_392c20]
	mov r14, qword ptr [rbp - 64]
	jmp .L90a22
.L90a03:
	mov rsi, qword ptr [r13 + r14 + 248]
	lea rdi, [rip + aViseSIsNotAVis]
	xor eax, eax
	call write_log_line_cc1cc
	lea rdi, [rbp - 72]
	call leave_mod_context
.L90a22:
	mov byte ptr [r13 + r14 + 256], 2
	xor r12d, r12d
	mov r14, qword ptr [rbp - 80]
.L90a32:
	cmp qword ptr [r12 + rbx + 8], r15
	je .L90a4e
.L90a39:
	add r12, 184
	cmp r12, 58880
	jne .L90a32
	jmp .L90aec
.L90a4e:
	lea rdi, [rbx + r12]
	movzx eax, byte ptr [rdi]
	cmp eax, 8
	je .L90a70
	cmp eax, 7
	jne .L90a77
	mov rdi, qword ptr [r12 + rbx + 24]
	call remove_function_redirect
	mov byte ptr [r12 + rbx], 0
	jmp .L90a39
.L90a70:
	call release_vise_menu_entry
	jmp .L90a39
.L90a77:
	mov byte ptr [rdi], 0
	jmp .L90a39
.L90a7c:
	mov rcx, qword ptr [rbp - 152]
	xor eax, eax
	test rcx, rcx
	mov edx, dword ptr [rbp - 144]
	cmove edx, eax
	lea r9, [rip + data_15b0c2]
	cmove rcx, r9
	mov rax, qword ptr [rbp - 136]
	mov r8d, 0
	test rax, rax
	je .L90ab5
	mov r8d, dword ptr [rbp - 128]
	mov r9, rax
.L90ab5:
	lea r13, [rip + vise_data_392c20]
	mov r14, qword ptr [rbp - 64]
	mov rsi, qword ptr [r13 + r14 + 248]
	lea rdi, [rip + aViseSRunsSS]
	xor eax, eax
	call write_log_line_cc1cc
	lea rdi, [rbp - 72]
	call leave_mod_context
	mov byte ptr [r13 + r14 + 256], 1
	mov r14, qword ptr [rbp - 80]
.L90aec:
	inc r14
	movsxd rax, dword ptr [rip + vise_int_392c14]
	cmp r14, rax
	jl .L908ee
	test eax, eax
	jle .L90bb4
	lea rbx, [rip + vise_data_392d20]
	lea r14, [rip + aViseLuauDispat]
	xor r15d, r15d
.L90b18:
	cmp byte ptr [rbx], 2
	je .L90b39
	mov rdi, qword ptr [rbx - 16]
	mov rsi, r14
	xor edx, edx
	call find_export_table_if_present
	mov r12, rax
	mov eax, dword ptr [rip + vise_int_392c14]
	test r12, r12
	jne .L90b4e
.L90b39:
	inc r15
	movsxd rcx, eax
	add rbx, 264
	cmp r15, rcx
	jl .L90b18
	xor r12d, r12d
.L90b4e:
	test eax, eax
	jle .L90bb7
	lea rbx, [rip + vise_data_392d20]
	lea r15, [rip + aViseLuauHasUiH]
	xor r14d, r14d
.L90b63:
	cmp byte ptr [rbx], 2
	je .L90b81
	mov rdi, qword ptr [rbx - 16]
	mov rsi, r15
	xor edx, edx
	call find_export_table_if_present
	test rax, rax
	jne .L90bb9
	mov eax, dword ptr [rip + vise_int_392c14]
.L90b81:
	inc r14
	movsxd rcx, eax
	add rbx, 264
	cmp r14, rcx
	jl .L90b63
	jmp .L90bb7
.L90b95:
	lea rdi, [rip + aViseDoesNotSta_0]
	xor eax, eax
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line_cc1cc
.L90bb4:
	xor r12d, r12d
.L90bb7:
	xor eax, eax
.L90bb9:
	mov qword ptr [rbp - 56], rax
	lea rdi, [rip + aViseLuauSetGam]
	call check_vise_plugins_present
	test rax, rax
	je .L90c05
	mov r15, rax
	call get_vise_api_table
	mov rcx, rax
	call r15
	cmp eax, 8
	ja .L90bf0
	mov eax, eax
	lea rcx, [rip + vise_pointer_1ed230]
	mov rsi, qword ptr [rcx + 8*rax]
	jmp .L90bf7
.L90bf0:
	lea rsi, [rip + aUnknown]
.L90bf7:
	lea rdi, [rip + aViseTheScripts]
	xor eax, eax
	call write_log_line_cc1cc
.L90c05:
	lea rdi, [rip + aViseLuauSetUiB]
	call check_vise_plugins_present
	test rax, rax
	je .L90c24
	mov r15, rax
	call get_vise_draw_table
	mov rcx, rax
	call r15
.L90c24:
	lea rdi, [rip + aViseLuauSetAni]
	call check_vise_plugins_present
	test rax, rax
	je .L90c43
	mov r15, rax
	call get_vise_ped_bone_table
	mov rcx, rax
	call r15
.L90c43:
	mov eax, dword ptr [rip + vise_int_392c14]
	test eax, eax
	jle .L90ce5
	lea rbx, [rip + vise_data_392d20]
	xor r14d, r14d
	lea r15, [rip + aViseLuauWatchD]
.L90c62:
	cmp byte ptr [rbx], 2
	je .L90c80
	mov rdi, qword ptr [rbx - 16]
	mov rsi, r15
	xor edx, edx
	call find_export_table_if_present
	test rax, rax
	jne .L90c94
	mov eax, dword ptr [rip + vise_int_392c14]
.L90c80:
	inc r14
	movsxd rcx, eax
	add rbx, 264
	cmp r14, rcx
	jl .L90c62
	jmp .L90ce5
.L90c94:
	lea rdx, [rip + aCGoodloaderScr]
	lea rcx, [rbp - 176]
	mov qword ptr [rcx], rdx
	mov qword ptr [rcx + 8], 21
	call rax
	xor ecx, ecx
	test eax, eax
	sete cl
	mov dword ptr [rip + vise_int_393ca8], ecx
	cmp eax, 8
	ja .L90cd0
	mov eax, eax
	lea rcx, [rip + vise_pointer_1ed230]
	mov rsi, qword ptr [rcx + 8*rax]
	jmp .L90cd7
.L90cd0:
	lea rsi, [rip + aUnknown]
.L90cd7:
	lea rdi, [rip + aViseScriptsInS]
	xor eax, eax
	call write_log_line_cc1cc
.L90ce5:
	test r12, r12
	setne al
	cmp qword ptr [rbp - 56], 0
	setne cl
	and cl, al
	mov byte ptr [rbp - 42], cl
	lea rbx, [rip + data_393cb0]
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 96], r12
.L90d09:
	test byte ptr [rbp - 64], 1
	jne .L90d40
	xor eax, eax
.L90d11:
	mov cl, byte ptr [rax + rbx]
	cmp cl, 8
	je .L90d2b
	lea rdx, [rax + 184]
	cmp rax, 58696
	mov rax, rdx
	jne .L90d11
.L90d2b:
	cmp cl, 8
	jne .L90d40
	call return_without_effect
	call forward_to_game_query_118d50
	mov al, 1
	mov qword ptr [rbp - 64], rax
.L90d40:
	call forward_to_game_query_118d70
	test al, al
	jne .L90e8e
	mov r14d, dword ptr [rip + vise_int_3a6304]
	test r14d, r14d
	lea r15, [rip + vise_long_3a6308]
	jle .L90db9
	inc r14d
.L90d63:
	mov r13, qword ptr [rip + vise_long_3a6308]
	mov rax, qword ptr [r13]
	mov qword ptr [rip + vise_long_3a6308], rax
	dec dword ptr [rip + vise_int_3a6304]
	test rax, rax
	jne .L90d87
	mov qword ptr [rip + vise_pointer_1ed228], r15
.L90d87:
	lea rdi, [r13 + 32]
	mov r8, qword ptr [r13 + 8]
	mov rsi, qword ptr [r13 + 16]
	mov rcx, qword ptr [r13 + 24]
	test rcx, rcx
	lea rdx, [r13 + rsi + 32]
	cmove rdx, rcx
	call dispatch_vise_event
	mov rdi, r13
	call free
	dec r14d
	cmp r14d, 1
	jg .L90d63
.L90db9:
	mov al, byte ptr [rip + vise_byte_3a6301]
	mov byte ptr [rbp - 41], al
	mov byte ptr [rip + vise_byte_3a6301], 1
	call get_mod_tick_count
	mov r13d, eax
	cmp eax, 1
	mov r15d, eax
	adc r15d, 0
	mov r12d, 32
.L90de1:
	cmp byte ptr [r12 + rbx - 32], 1
	jne .L90e61
	mov rax, qword ptr [r12 + rbx - 24]
	cmp byte ptr [rax + 256], 1
	jne .L90e61
	mov ecx, dword ptr [r12 + rbx]
	mov edx, r13d
	sub edx, ecx
	xorps xmm0, xmm0
	cvtsi2sd xmm0, rdx
	divsd xmm0, qword ptr [rip + long_16d310]
	xorpd xmm1, xmm1
	test ecx, ecx
	je .L90e1c
	movapd xmm1, xmm0
.L90e1c:
	movsd qword ptr [rbp - 80], xmm1
	mov dword ptr [r12 + rbx], r15d
	mov rax, qword ptr [rax + 240]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	lea r14, [rbp - 160]
	mov rdi, r14
	mov esi, eax
	mov edx, 3
	call enter_mod_context
	mov rcx, qword ptr [r12 + rbx - 8]
	movsd xmm1, qword ptr [rbp - 80]
	call qword ptr [r12 + rbx - 16]
	mov rdi, r14
	call leave_mod_context
.L90e61:
	add r12, 184
	cmp r12, 58912
	jne .L90de1
	mov al, byte ptr [rbp - 41]
	and al, 1
	mov byte ptr [rip + vise_byte_3a6301], al
	call update_entity_value_overrides
	call update_timecycle_overrides
	mov r12, qword ptr [rbp - 96]
.L90e8e:
	call forward_to_query_2a930
	mov rcx, qword ptr [rip + vise_long_3a6320]
	mov r13d, dword ptr [rip + vise_int_3a6328]
	not r13d
	and r13d, eax
	cmp qword ptr [rip + vise_long_3a6330], rcx
	mov edx, 0
	cmovne r13d, edx
	mov dword ptr [rip + vise_int_3a6328], eax
	mov qword ptr [rip + vise_long_3a6330], rcx
	test rcx, rcx
	je .L90ff3
	mov edi, 61536
	call ignore_value_hook
	movabs rax, 137438953536
	mov qword ptr [rbp - 72], rax
	mov r12, qword ptr [rip + vise_long_3a6320]
	xor r14d, r14d
.L90eef:
	test r12, r12
	je .L90fe1
	mov r15d, dword ptr [rbp + r14 - 72]
	mov eax, r15d
	and eax, r13d
	je .L90fe1
	mov dword ptr [rbp - 160], 32
	xor eax, eax
	cmp r15d, 64
	sete al
	mov dword ptr [rbp - 156], eax
	shl eax, 5
	add rax, 103907696
	mov qword ptr [rbp - 152], rax
	inc dword ptr [rip + vise_int_3a22b0]
	lea rax, [rbp - 144]
	xorpd xmm0, xmm0
	movupd xmmword ptr [rax], xmm0
	mov rax, qword ptr [r12 + 8]
	mov rax, qword ptr [rax + 240]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	lea rdi, [rbp - 84]
	mov esi, eax
	mov edx, 4
	call enter_mod_context
	mov rax, qword ptr [r12 + 176]
	test rax, rax
	je .L90fab
	mov rcx, qword ptr [r12 + 24]
	mov rdx, r12
	sub rdx, rbx
	shr rdx, 3
	imul edx, edx, 3921491879
	inc edx
	mov esi, dword ptr [r12 + 4]
	shl rsi, 32
	or rdx, rsi
	lea r8, [rbp - 160]
	call rax
	test eax, eax
	setne al
	jmp .L90fad
.L90fab:
	xor eax, eax
.L90fad:
	test al, al
	jne .L90fcb
	cmp r15d, 32
	jne .L90fcb
	cmp qword ptr [rip + vise_long_3a6320], r12
	jne .L90fcb
	mov qword ptr [rip + vise_long_3a6320], 0
.L90fcb:
	lea rdi, [rbp - 84]
	call leave_mod_context
	dec dword ptr [rip + vise_int_3a22b0]
	mov r12, qword ptr [rip + vise_long_3a6320]
.L90fe1:
	add r14, 4
	cmp r14, 8
	jne .L90eef
	mov r12, qword ptr [rbp - 96]
.L90ff3:
	inc dword ptr [rip + vise_int_3a22b0]
	mov r14d, 24
	lea r13, [rbp - 160]
.L91006:
	cmp byte ptr [r14 + rbx - 24], 5
	jne .L91060
	mov rax, qword ptr [r14 + rbx - 16]
	cmp byte ptr [rax + 256], 1
	jne .L91060
	mov rax, qword ptr [rax + 240]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	mov rdi, r13
	mov esi, eax
	mov edx, 6
	call enter_mod_context
	mov r15, qword ptr [r14 + rbx - 8]
	mov r13, qword ptr [r14 + rbx]
	call reset_vise_draw_context
	mov rcx, r13
	lea r13, [rbp - 160]
	mov rdx, rax
	call r15
	mov rdi, r13
	call leave_mod_context
.L91060:
	add r14, 184
	cmp r14, 58904
	jne .L91006
	call reset_vise_draw_context
	mov rsi, rax
	cmp byte ptr [rbp - 42], 0
	je .L9108d
	mov ecx, 1
	call qword ptr [rbp - 56]
	test eax, eax
	setne al
	jmp .L9108f
.L9108d:
	xor eax, eax
.L9108f:
	movss xmm0, dword ptr [rsi + 16]
	movss xmm1, dword ptr [rsi + 20]
	movzx edi, al
	call update_vise_script_windows
	mov byte ptr [rip + vise_byte_3a6302], al
	mov r14d, 24
.L910ad:
	test al, al
	je .L910fe
	cmp byte ptr [r14 + rbx - 24], 2
	jne .L91100
	mov rcx, qword ptr [r14 + rbx - 16]
	cmp byte ptr [rcx + 256], 1
	jne .L91100
	mov rax, qword ptr [rcx + 240]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	mov rdi, r13
	mov esi, eax
	mov edx, 6
	call enter_mod_context
	mov rcx, qword ptr [r14 + rbx]
	call qword ptr [r14 + rbx - 8]
	mov rdi, r13
	call leave_mod_context
	mov al, byte ptr [rip + vise_byte_3a6302]
	jmp .L91100
.L910fe:
	xor eax, eax
.L91100:
	add r14, 184
	cmp r14, 58904
	jne .L910ad
	test r12, r12
	je .L91138
	mov rdi, r12
	call find_current_caller_mod
	mov rdi, r13
	mov esi, eax
	mov edx, 6
	call enter_mod_context
	movzx ecx, byte ptr [rip + vise_byte_3a6302]
	call r12
	jmp .L91164
.L91138:
	cmp dword ptr [rip + long_203d40], 0
	je .L9115c
	mov r14, qword ptr [rip + long_203d68]
	call get_thread_block_pointer
	xor ecx, ecx
	cmp r14, rax
	jne .L9115e
	mov ecx, dword ptr [rip + long_203d40]
	jmp .L9115e
.L9115c:
	xor ecx, ecx
.L9115e:
	mov dword ptr [rbp - 160], ecx
.L91164:
	mov rdi, r13
	call leave_mod_context
	dec dword ptr [rip + vise_int_3a22b0]
	xor edi, edi
	call give_mods_frame_turn
	inc qword ptr [rip + vise_long_393ca0]
	jmp .L90d09
	int3
	lea rax, [rip + return_one_vise_stub]
	jmp inside_434d7
	lea rax, [rip + do_nothing_vise_stub]
	jmp inside_434d7
	lea rax, [rip + get_vise_status_if_set]
	jmp inside_434d7
	lea rax, [rip + set_vise_menu_open_flag]
	jmp inside_434d7
	lea rax, [rip + return_zero_vise_first]
	jmp inside_434d7
	lea rax, [rip + return_zero_vise_second]
	jmp inside_434d7
	lea rax, [rip + return_zero_vise_third]
	jmp inside_434d7
	lea rax, [rip + return_zero_vise_fourth]
	jmp inside_434d7
	lea rax, [rip + return_zero_vise_fifth]
	jmp inside_434d7
	lea rax, [rip + write_vise_table_size]
	jmp inside_434d7
	lea rax, [rip + write_vise_draw_size]
	jmp inside_434d7
	lea rax, [rip + write_weapon_table_size]
	jmp inside_434d7
	lea rax, [rip + write_override_value_size]
	jmp inside_434d7
	lea rax, [rip + write_timecycle_count_size]
	jmp inside_434d7
	.size run_vise_script, . - run_vise_script
.endif

// Returns one.
.ifndef FROM_C_return_one_vise_stub
	.section .text.return_one_vise_stub,"ax",@progbits
	.globl return_one_vise_stub
	.type return_one_vise_stub,@function
return_one_vise_stub:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size return_one_vise_stub, . - return_one_vise_stub
.endif

// Does nothing.
.ifndef FROM_C_do_nothing_vise_stub
	.section .text.do_nothing_vise_stub,"ax",@progbits
	.globl do_nothing_vise_stub
	.type do_nothing_vise_stub,@function
do_nothing_vise_stub:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size do_nothing_vise_stub, . - do_nothing_vise_stub
.endif

// Fills the status only when a pointer is given.
.ifndef FROM_C_get_vise_status_if_set
	.section .text.get_vise_status_if_set,"ax",@progbits
	.globl get_vise_status_if_set
	.type get_vise_status_if_set,@function
get_vise_status_if_set:
	xor eax, eax
	test rdi, rdi
	je inside_91300
	.size get_vise_status_if_set, . - get_vise_status_if_set
.endif

// Fills a structure with VISE version and plugin counts.
.ifndef FROM_C_fill_vise_status
	.section .text.fill_vise_status,"ax",@progbits
	.globl fill_vise_status
	.type fill_vise_status,@function
fill_vise_status:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov ecx, dword ptr [rdi]
	cmp ecx, 24
	jb .L912f6
	cmp ecx, 40
	mov r14d, 40
	cmovb r14d, ecx
	mov dword ptr [rbp - 64], r14d
	mov qword ptr [rbp - 60], 2
	xor r15d, r15d
	mov dword ptr [rbp - 52], r15d
	call get_game_image_base
	mov qword ptr [rbp - 48], rax
	mov rax, qword ptr [rip + vise_long_393ca0]
	mov qword ptr [rbp - 40], rax
	mov eax, dword ptr [rip + vise_int_393ca8]
	mov dword ptr [rbp - 32], eax
	mov dword ptr [rbp - 28], r15d
	mov eax, dword ptr [rip + vise_int_392c14]
	test eax, eax
	jle .L912e2
	mov rcx, rax
	shl rcx, 8
	lea rax, [rcx + 8*rax]
	xor ecx, ecx
	lea rdx, [rip + vise_data_392c20]
.L912c4:
	xor esi, esi
	cmp byte ptr [rcx + rdx + 256], 2
	sete sil
	inc dword ptr [rbp + 4*rsi - 56]
	add rcx, 264
	cmp rax, rcx
	jne .L912c4
.L912e2:
	mov edx, r14d
	lea rsi, [rbp - 64]
	mov rdi, rbx
	call memcpy_import
	mov eax, 1
.L912f6:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_91300
inside_91300:
	ret
	.size fill_vise_status, . - fill_vise_status
.endif

// Unsure: stores a boolean that later reports a menu as open.
.ifndef FROM_C_set_vise_menu_open_flag
	.section .text.set_vise_menu_open_flag,"ax",@progbits
	.globl set_vise_menu_open_flag
	.type set_vise_menu_open_flag,@function
set_vise_menu_open_flag:
	push rbp
	mov rbp, rsp
	test edi, edi
	setne byte ptr [rip + vise_byte_393cac]
	pop rbp
	ret
	.size set_vise_menu_open_flag, . - set_vise_menu_open_flag
.endif

// Returns zero.
.ifndef FROM_C_return_zero_vise_first
	.section .text.return_zero_vise_first,"ax",@progbits
	.globl return_zero_vise_first
	.type return_zero_vise_first,@function
return_zero_vise_first:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_vise_first, . - return_zero_vise_first
.endif

// Returns zero.
.ifndef FROM_C_return_zero_vise_second
	.section .text.return_zero_vise_second,"ax",@progbits
	.globl return_zero_vise_second
	.type return_zero_vise_second,@function
return_zero_vise_second:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_vise_second, . - return_zero_vise_second
.endif

// Returns zero.
.ifndef FROM_C_return_zero_vise_third
	.section .text.return_zero_vise_third,"ax",@progbits
	.globl return_zero_vise_third
	.type return_zero_vise_third,@function
return_zero_vise_third:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_vise_third, . - return_zero_vise_third
.endif

// Returns zero.
.ifndef FROM_C_return_zero_vise_fourth
	.section .text.return_zero_vise_fourth,"ax",@progbits
	.globl return_zero_vise_fourth
	.type return_zero_vise_fourth,@function
return_zero_vise_fourth:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_vise_fourth, . - return_zero_vise_fourth
.endif

// Returns zero.
.ifndef FROM_C_return_zero_vise_fifth
	.section .text.return_zero_vise_fifth,"ax",@progbits
	.globl return_zero_vise_fifth
	.type return_zero_vise_fifth,@function
return_zero_vise_fifth:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_vise_fifth, . - return_zero_vise_fifth
.endif

// Forwards to the size writing helper.
.ifndef FROM_C_write_vise_table_size
	.section .text.write_vise_table_size,"ax",@progbits
	.globl write_vise_table_size
	.type write_vise_table_size,@function
write_vise_table_size:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r14, rdi
	call get_vise_api_table
	mov r15, rax
	call get_vise_api_table
	mov ecx, dword ptr [rax]
	mov rdi, r14
	mov esi, ebx
	mov rdx, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp write_capped_size
	.size write_vise_table_size, . - write_vise_table_size
.endif

// Forwards to the size writing helper.
.ifndef FROM_C_write_vise_draw_size
	.section .text.write_vise_draw_size,"ax",@progbits
	.globl write_vise_draw_size
	.type write_vise_draw_size,@function
write_vise_draw_size:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14, rdi
	call get_vise_draw_table
	mov rdi, r14
	mov esi, ebx
	mov rdx, rax
	mov ecx, 272
	pop rbx
	pop r14
	pop rbp
	jmp write_capped_size
	.size write_vise_draw_size, . - write_vise_draw_size
.endif

// Calls every registered callback of one kind.
.ifndef FROM_C_run_vise_draw_callbacks
	.section .text.run_vise_draw_callbacks,"ax",@progbits
	.globl run_vise_draw_callbacks
	.type run_vise_draw_callbacks,@function
run_vise_draw_callbacks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	xor eax, eax
	cmp dword ptr [rbp + 48], 0
	setne al
	inc dword ptr [rip + vise_int_3a22b0]
	shl eax, 2
	cmp dword ptr [rbp + 56], 0
	setne dl
	xor ebx, ebx
	cmp dword ptr [rbp + 64], 0
	mov dword ptr [rbp - 228], ecx
	sete bl
	and dl, bl
	movzx ecx, dl
	lea r15d, [rax + 8*rcx]
	mov r13d, 24
	lea r14, [rip + data_393cb0]
	lea r12, [rbp - 232]
.L91431:
	cmp byte ptr [r13 + r14 - 24], 6
	jne .L91483
	mov rax, qword ptr [r13 + r14 - 16]
	cmp byte ptr [rax + 256], 1
	jne .L91483
	mov rax, qword ptr [rax + 240]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	mov rdi, r12
	mov esi, eax
	mov edx, 4
	call enter_mod_context
	mov rcx, qword ptr [r13 + r14]
	mov edx, dword ptr [rbp - 228]
	mov r8d, ebx
	mov r9d, r15d
	call qword ptr [r13 + r14 - 8]
	mov rdi, r12
	call leave_mod_context
.L91483:
	add r13, 184
	cmp r13, 58904
	jne .L91431
	dec dword ptr [rip + vise_int_3a22b0]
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size run_vise_draw_callbacks, . - run_vise_draw_callbacks
.endif

// Removes the menu or pause row behind a registration.
.ifndef FROM_C_release_vise_menu_entry
	.section .text.release_vise_menu_entry,"ax",@progbits
	.globl release_vise_menu_entry
	.type release_vise_menu_entry,@function
release_vise_menu_entry:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp qword ptr [rip + vise_long_3a6320], rdi
	jne .L9150c
	mov qword ptr [rip + vise_long_3a6320], 0
.L9150c:
	cmp byte ptr [rbx + 172], 0
	mov edi, dword ptr [rbx + 168]
	je .L91522
	call remove_pause_menu_row
	jmp .L91527
.L91522:
	call remove_mod_settings_entry
.L91527:
	mov byte ptr [rbx], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size release_vise_menu_entry, . - release_vise_menu_entry
.endif

// Unsure: runs the plugin scan only if plugins exist.
.ifndef FROM_C_check_vise_plugins_present
	.section .text.check_vise_plugins_present,"ax",@progbits
	.globl check_vise_plugins_present
	.type check_vise_plugins_present,@function
check_vise_plugins_present:
	mov eax, dword ptr [rip + vise_int_392c14]
	test eax, eax
	.byte 0x7e,0x55
	.size check_vise_plugins_present, . - check_vise_plugins_present
.endif

// Unsure: queries each plugin not marked failed until one answers.
.ifndef FROM_C_find_running_vise_plugin
	.section .text.find_running_vise_plugin,"ax",@progbits
	.globl find_running_vise_plugin
	.type find_running_vise_plugin,@function
find_running_vise_plugin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	lea r14, [rip + vise_data_392d20]
	xor r15d, r15d
.L91552:
	cmp byte ptr [r14], 2
	je .L91571
	mov rdi, qword ptr [r14 - 16]
	mov rsi, rbx
	xor edx, edx
	call find_export_table_if_present
	test rax, rax
	jne .L91585
	mov eax, dword ptr [rip + vise_int_392c14]
.L91571:
	inc r15
	movsxd rcx, eax
	add r14, 264
	cmp r15, rcx
	jl .L91552
	xor eax, eax
.L91585:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.globl inside_91590
inside_91590:
	xor eax, eax
	ret
	.size find_running_vise_plugin, . - find_running_vise_plugin
.endif

// Registers a plugin callback of type 1 in a free slot.
.ifndef FROM_C_register_vise_frame_callback
	.section .text.register_vise_frame_callback,"ax",@progbits
	.globl register_vise_frame_callback
	.type register_vise_frame_callback,@function
register_vise_frame_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	mov r13d, 1
	test r9, r9
	je .L918dd
	mov rbx, r9
	mov qword ptr [r9], 0
	test rcx, rcx
	je .L918dd
	test rdx, rdx
	je .L918dd
	mov r13d, 7
	cmp byte ptr [rcx + 256], 2
	je .L918dd
	mov r14d, 1
	xor r15d, r15d
	lea r12, [rip + data_393cb0]
.L91837:
	cmp byte ptr [r15 + r12], 0
	je .L9185c
	add r15, 184
	inc r14d
	cmp r15, 58880
	jne .L91837
	mov r13d, 5
	jmp .L918dd
.L9185c:
	lea rdi, [r12 + r15]
	mov eax, dword ptr [r15 + r12 + 4]
	mov qword ptr [rbp - 264], rax
	inc eax
	mov dword ptr [rbp - 228], eax
	xor r13d, r13d
	mov qword ptr [rbp - 256], rdx
	mov edx, 184
	xor esi, esi
	mov qword ptr [rbp - 248], r8
	mov qword ptr [rbp - 240], rcx
	call memset
	mov byte ptr [r15 + r12], 1
	cmp dword ptr [rbp - 228], 1
	mov rax, qword ptr [rbp - 264]
	adc eax, 1
	mov dword ptr [r15 + r12 + 4], eax
	mov rcx, qword ptr [rbp - 240]
	mov qword ptr [r15 + r12 + 8], rcx
	mov rcx, qword ptr [rbp - 256]
	mov qword ptr [r15 + r12 + 16], rcx
	mov rcx, qword ptr [rbp - 248]
	mov qword ptr [r15 + r12 + 24], rcx
	mov dword ptr [rbx], r14d
	mov dword ptr [rbx + 4], eax
.L918dd:
	mov eax, r13d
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size register_vise_frame_callback, . - register_vise_frame_callback
.endif

// Removes a type 1 callback.
.ifndef FROM_C_unregister_vise_frame_callback
	.section .text.unregister_vise_frame_callback,"ax",@progbits
	.globl unregister_vise_frame_callback
	.type unregister_vise_frame_callback,@function
unregister_vise_frame_callback:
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
	mov esi, 1
	call unregister_vise_slot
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
	mov r9d, 1
	test r8, r8
	je inside_91b04
	.size unregister_vise_frame_callback, . - unregister_vise_frame_callback
.endif

// Unsure: checks eleven entries and returns a bit mask.
.ifndef FROM_C_read_vise_key_states
	.section .text.read_vise_key_states,"ax",@progbits
	.globl read_vise_key_states
	.type read_vise_key_states,@function
read_vise_key_states:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	mov r12, r8
	mov dword ptr [r8], 0
	test rcx, rcx
	je .L91aaf
	mov rax, qword ptr [rdx]
	mov r15, qword ptr [rdx + 8]
	mov qword ptr [rbp - 232], rax
	test rax, rax
	je .L91aaa
.L91a56:
	xor r14d, r14d
	xor ebx, ebx
.L91a5b:
	lea rax, [rip + vise_pointer_1ed1d0]
	mov r13, qword ptr [r14 + rax]
	mov rdi, r13
	call strlen
	xor r9d, r9d
	mov ecx, 0
	cmp rax, r15
	jne .L91a95
	mov rdi, r13
	mov rsi, qword ptr [rbp - 232]
	mov rdx, r15
	call strncasecmp
	xor r9d, r9d
	test eax, eax
	sete cl
.L91a95:
	movzx eax, cl
	or ebx, eax
	mov dword ptr [r12], ebx
	add r14, 8
	cmp r14, 88
	jne .L91a5b
	jmp .L91aaf
.L91aaa:
	test r15, r15
	je .L91b08
.L91aaf:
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_91b04
inside_91b04:
	mov eax, r9d
	ret
.L91b08:
	xor r15d, r15d
	jmp .L91a56
	.size read_vise_key_states, . - read_vise_key_states
.endif

// Unsure: registers a type 2 callback for a given value.
.ifndef FROM_C_register_vise_key_callback
	.section .text.register_vise_key_callback,"ax",@progbits
	.globl register_vise_key_callback
	.type register_vise_key_callback,@function
register_vise_key_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	mov rax, qword ptr [rbp + 48]
	test rax, rax
	je .L91be6
	mov r15, rcx
	mov qword ptr [rax], 0
	test rcx, rcx
	je .L91be6
	mov r14, r8
	test r8, r8
	je .L91be6
	mov r12d, 7
	cmp byte ptr [r15 + 256], 2
	je .L91bec
	cmp qword ptr [rdx], 0
	je .L91be6
	mov rax, -129
	add rax, qword ptr [rdx + 8]
	mov r12d, 1
	cmp rax, -128
	jb .L91bec
	mov ebx, 1
	xor r13d, r13d
	lea rax, [rip + data_393cb0]
	mov r12d, 5
.L91bca:
	cmp byte ptr [r13 + rax], 0
	je .L91c45
	add r13, 184
	inc ebx
	cmp r13, 58880
	jne .L91bca
	jmp .L91bec
.L91be6:
	mov r12d, 1
.L91bec:
	mov eax, r12d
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L91c45:
	lea rdi, [rax + r13]
	mov edx, dword ptr [r13 + rax + 4]
	mov qword ptr [rbp - 248], rdx
	inc edx
	mov dword ptr [rbp - 228], edx
	xor r12d, r12d
	mov edx, 184
	xor esi, esi
	mov qword ptr [rbp - 240], r9
	call memset
	lea rdx, [rip + data_393cb0]
	mov byte ptr [r13 + rdx], 2
	cmp dword ptr [rbp - 228], 1
	mov rax, qword ptr [rbp - 248]
	adc eax, 1
	mov dword ptr [r13 + rdx + 4], eax
	mov qword ptr [r13 + rdx + 8], r15
	mov qword ptr [r13 + rdx + 16], r14
	mov rcx, qword ptr [rbp - 240]
	mov qword ptr [r13 + rdx + 24], rcx
	mov rcx, qword ptr [rbp + 48]
	mov dword ptr [rcx], ebx
	mov dword ptr [rcx + 4], eax
	jmp .L91bec
	.size register_vise_key_callback, . - register_vise_key_callback
.endif

// Removes a type 2 callback.
.ifndef FROM_C_unregister_vise_key_callback
	.section .text.unregister_vise_key_callback,"ax",@progbits
	.globl unregister_vise_key_callback
	.type unregister_vise_key_callback,@function
unregister_vise_key_callback:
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
	mov esi, 2
	call unregister_vise_slot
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
	mov eax, 1
	test rcx, rcx
	je inside_91f25
	.size unregister_vise_key_callback, . - unregister_vise_key_callback
.endif

// Invokes a game native or built-in function for a plugin.
.ifndef FROM_C_call_vise_native
	.section .text.call_vise_native,"ax",@progbits
	.globl call_vise_native
	.type call_vise_native,@function
call_vise_native:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 208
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
	test r8, r8
	je .L91edc
	cmp dword ptr [rbx], 304
	jb .L91edc
	cmp dword ptr [rbx + 4], 32
	ja .L91edc
	mov r14, rdx
	test rdx, rdx
	je .L91edc
	cmp dword ptr [rbx + 12], 0
	jne .L91edc
	cmp byte ptr [rcx + 256], 1
	mov eax, 7
	jne .L91edc
	test byte ptr [rip + vise_byte_3a6301], 1
	je .L91edc
	cmp dword ptr [rip + vise_int_3a22b0], 0
	jne .L91edc
	cmp byte ptr [rip + vise_byte_3a62d0], 0
	je .L91f26
.L91e1c:
	cmp byte ptr [rip + vise_byte_3a62e0], 0
	je .L91f4d
.L91e29:
	cmp byte ptr [rip + vise_byte_3a62f0], 0
	je .L91f74
.L91e36:
	cmp byte ptr [rip + vise_byte_3a6300], 0
	je .L91f9b
.L91e43:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 288], xmm0
	movups xmmword ptr [rbx + 272], xmm0
	mov dword ptr [rbx + 8], 0
	lea rdx, [rbp - 196]
	mov rdi, r14
	mov rsi, rbx
	call call_vise_builtin
	test al, al
	je .L91e79
	mov eax, dword ptr [rbp - 196]
	jmp .L91edc
.L91e79:
	mov rcx, r14
	call qword ptr [rip + vise_long_3a62c8]
	test eax, eax
	je .L91ed0
	mov rcx, r14
	call qword ptr [rip + vise_long_3a62d8]
	cmp dword ptr [rbx + 4], 0
	je .L91ead
	xor esi, esi
.L91e97:
	mov rcx, qword ptr [rbx + 8*rsi + 16]
	call qword ptr [rip + vise_long_3a62e8]
	inc rsi
	mov eax, dword ptr [rbx + 4]
	cmp rsi, rax
	jb .L91e97
.L91ead:
	call qword ptr [rip + vise_long_3a62f8]
	test rax, rax
	je .L91ed7
	lea rcx, [rbx + 272]
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rcx], xmm0
	mov dword ptr [rbx + 8], 4
	xor eax, eax
	jmp .L91edc
.L91ed0:
	mov eax, 6
	jmp .L91edc
.L91ed7:
	mov eax, 7
.L91edc:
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
	add rsp, 208
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	.globl inside_91f25
inside_91f25:
	ret
.L91f26:
	call get_builtin_export_list_cached
	lea rsi, [rip + aNativeexists]
	mov rdi, rax
	call find_name_in_export_table
	mov qword ptr [rip + vise_long_3a62c8], rax
	mov byte ptr [rip + vise_byte_3a62d0], 1
	jmp .L91e1c
.L91f4d:
	call get_builtin_export_list_cached
	lea rsi, [rip + aNativeinit]
	mov rdi, rax
	call find_name_in_export_table
	mov qword ptr [rip + vise_long_3a62d8], rax
	mov byte ptr [rip + vise_byte_3a62e0], 1
	jmp .L91e29
.L91f74:
	call get_builtin_export_list_cached
	lea rsi, [rip + aNativepush64]
	mov rdi, rax
	call find_name_in_export_table
	mov qword ptr [rip + vise_long_3a62e8], rax
	mov byte ptr [rip + vise_byte_3a62f0], 1
	jmp .L91e36
.L91f9b:
	call get_builtin_export_list_cached
	lea rsi, [rip + aNativecall]
	mov rdi, rax
	call find_name_in_export_table
	mov qword ptr [rip + vise_long_3a62f8], rax
	mov byte ptr [rip + vise_byte_3a6300], 1
	jmp .L91e43
	.size call_vise_native, . - call_vise_native
.endif

// Checks a call structure and returns not supported.
.ifndef FROM_C_reject_vise_native_call
	.section .text.reject_vise_native_call,"ax",@progbits
	.globl reject_vise_native_call
	.type reject_vise_native_call,@function
reject_vise_native_call:
	push rbp
	mov rbp, rsp
	mov eax, 1
	test rcx, rcx
	je .L92010
	test r9, r9
	je .L92010
	cmp dword ptr [r9], 304
	jb .L92010
	cmp dword ptr [r9 + 4], 32
	ja .L92010
	test edx, edx
	je .L92010
	cmp dword ptr [r9 + 12], 0
	jne .L92010
	xorps xmm0, xmm0
	movups xmmword ptr [r9 + 288], xmm0
	movups xmmword ptr [r9 + 272], xmm0
	mov dword ptr [r9 + 8], 0
	mov eax, 6
.L92010:
	pop rbp
	ret
	mov eax, 1
	test r8, r8
	je inside_9219b
	.size reject_vise_native_call, . - reject_vise_native_call
.endif

// Looks up a function name in a sorted hash table.
.ifndef FROM_C_resolve_vise_native_hash
	.section .text.resolve_vise_native_hash,"ax",@progbits
	.globl resolve_vise_native_hash
	.type resolve_vise_native_hash,@function
resolve_vise_native_hash:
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
	mov rbx, r8
	mov qword ptr [r8], 0
	test rcx, rcx
	je .L92152
	mov r14, rdx
	mov rdi, qword ptr [rdx]
	test rdi, rdi
	je .L92152
	mov rsi, qword ptr [r14 + 8]
	test rsi, rsi
	je .L92152
	call resolve_builtin_name_checked
	mov rcx, rax
	mov qword ptr [rbx], rax
	xor eax, eax
	test rcx, rcx
	jne .L92152
	movabs r9, -3750763034362895579
	mov rax, qword ptr [r14 + 8]
	test rax, rax
	je .L920ed
	mov rdx, qword ptr [r14]
	xor r8d, r8d
	movabs r10, 1099511628211
.L920d4:
	movzx ecx, byte ptr [rdx + r8]
	xor rcx, r9
	imul rcx, r10
	inc r8
	mov r9, rcx
	cmp rax, r8
	jne .L920d4
	jmp .L920f0
.L920ed:
	mov rcx, r9
.L920f0:
	xor r8d, r8d
.if GAME_VERSION == 1002
	mov eax, 6828
.else
	mov eax, 6829
.endif
	lea rdx, [rip + vise_data_1a08a0]
.L920ff:
	lea r10d, [rax + r8]
	mov r9d, r10d
	shr r9d, 31
	add r9d, r10d
	sar r9d
	movsxd r10, r9d
	shl r10, 4
	cmp qword ptr [r10 + rdx], rcx
	jb .L92122
	mov eax, r9d
	jmp .L92128
.L92122:
	inc r9d
	mov r8d, r9d
.L92128:
	cmp r8d, eax
	jl .L920ff
	mov eax, 6
.if GAME_VERSION == 1002
	cmp r8d, 6828
.else
	cmp r8d, 6829
.endif
	je .L92152
	movsxd r8, r8d
	shl r8, 4
	cmp qword ptr [r8 + rdx], rcx
	jne .L92152
	mov rax, qword ptr [r8 + rdx + 8]
	mov qword ptr [rbx], rax
	xor eax, eax
.L92152:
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
	.globl inside_9219b
inside_9219b:
	ret
	mov eax, 1
	test rdx, rdx
	je inside_9226d
	.size resolve_vise_native_hash, . - resolve_vise_native_hash
.endif

// Returns whether a menu or overlay is open.
.ifndef FROM_C_get_vise_input_blocked
	.section .text.get_vise_input_blocked,"ax",@progbits
	.globl get_vise_input_blocked
	.type get_vise_input_blocked,@function
get_vise_input_blocked:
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
	mov rbx, rdx
	mov dword ptr [rdx], 0
	test rcx, rcx
	je .L92226
	call call_extra_callback
	cmp byte ptr [rip + vise_byte_393cac], 0
	movzx ecx, byte ptr [rip + vise_byte_3a6302]
	mov edx, 1
	cmovne ecx, edx
	test al, al
	cmovne ecx, edx
	mov dword ptr [rbx], ecx
	xor eax, eax
.L92226:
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
	.globl inside_9226d
inside_9226d:
	ret
	mov eax, 1
	test rcx, rcx
	je inside_92348
	.size get_vise_input_blocked, . - get_vise_input_blocked
.endif

// Fills game version information with 1.0.2.1.
.ifndef FROM_C_get_vise_game_version
	.section .text.get_vise_game_version,"ax",@progbits
	.globl get_vise_game_version
	.type get_vise_game_version,@function
get_vise_game_version:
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
	mov rbx, rdx
	test rdx, rdx
	je .L92301
	cmp dword ptr [rbx], 40
	jb .L92301
	mov dword ptr [rbx + 4], 1794606036
	call get_game_image_base
	mov qword ptr [rbx + 8], rax
	call get_game_image_size
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + a1021]
	mov qword ptr [rbx + 24], rax
	mov qword ptr [rbx + 32], 7
	xor eax, eax
.L92301:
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
	.globl inside_92348
inside_92348:
	ret
	.size get_vise_game_version, . - get_vise_game_version
.endif

// Registers a type 3 event callback under a name.
.ifndef FROM_C_register_vise_named_callback
	.section .text.register_vise_named_callback,"ax",@progbits
	.globl register_vise_named_callback
	.type register_vise_named_callback,@function
register_vise_named_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	mov r14, qword ptr [rbp + 48]
	test r14, r14
	je .L92441
	mov r12, rcx
	mov qword ptr [r14], 0
	test rcx, rcx
	je .L92441
	mov r15, r8
	test r8, r8
	je .L92441
	mov r13d, 7
	cmp byte ptr [r12 + 256], 2
	je .L92447
	mov rax, rdx
	mov rdi, qword ptr [rdx]
	test rdi, rdi
	je .L92441
	mov rdx, qword ptr [rax + 8]
	test rdx, rdx
	je .L92441
	cmp rdx, 128
	ja .L92441
	xor esi, esi
	mov rbx, rax
	mov r13, r9
	call snprintf
	mov r9, r13
	mov r13d, 1
	test rax, rax
	jne .L92447
	mov r8, rbx
	mov ebx, 1
	xor eax, eax
	lea rcx, [rip + data_393cb0]
	mov r13d, 5
.L92429:
	cmp byte ptr [rax + rcx], 0
	je .L924a0
	add rax, 184
	inc ebx
	cmp rax, 58880
	jne .L92429
	jmp .L92447
.L92441:
	mov r13d, 1
.L92447:
	mov eax, r13d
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L924a0:
	lea rdi, [rcx + rax]
	mov qword ptr [rbp - 272], rdi
	add rax, rcx
	add rax, 37
	mov qword ptr [rbp - 248], rax
	mov eax, dword ptr [rax - 33]
	mov qword ptr [rbp - 256], rax
	inc eax
	mov dword ptr [rbp - 228], eax
	xor r13d, r13d
	mov edx, 184
	xor esi, esi
	mov qword ptr [rbp - 264], r8
	mov qword ptr [rbp - 240], r9
	call memset
	mov rdi, qword ptr [rbp - 248]
	mov byte ptr [rdi - 37], 3
	cmp dword ptr [rbp - 228], 1
	mov rax, qword ptr [rbp - 256]
	adc eax, 1
	mov dword ptr [rdi - 33], eax
	mov qword ptr [rdi - 29], r12
	mov qword ptr [rdi - 21], r15
	mov rcx, qword ptr [rbp - 240]
	mov qword ptr [rdi - 13], rcx
	mov dword ptr [r14], ebx
	mov dword ptr [r14 + 4], eax
	mov rax, qword ptr [rbp - 264]
	mov rsi, qword ptr [rax]
	mov rdx, qword ptr [rax + 8]
	mov rbx, rax
	call memcpy_import
	mov rax, qword ptr [rbx + 8]
	mov rcx, qword ptr [rbp - 272]
	mov byte ptr [rax + rcx + 37], 0
	jmp .L92447
	.size register_vise_named_callback, . - register_vise_named_callback
.endif

// Removes a type 3 callback.
.ifndef FROM_C_unregister_vise_named_callback
	.section .text.unregister_vise_named_callback,"ax",@progbits
	.globl unregister_vise_named_callback
	.type unregister_vise_named_callback,@function
unregister_vise_named_callback:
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
	mov esi, 3
	call unregister_vise_slot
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
	.size unregister_vise_named_callback, . - unregister_vise_named_callback
.endif

// Checks an event name and dispatches or queues it.
.ifndef FROM_C_send_vise_event
	.section .text.send_vise_event,"ax",@progbits
	.globl send_vise_event
	.type send_vise_event,@function
send_vise_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	mov r12d, 1
	test rcx, rcx
	je .L927c4
	mov ebx, r9d
	mov r14, rdx
	mov r15, rcx
	mov qword ptr [rbp - 248], r8
	mov r13, qword ptr [rdx]
	mov rsi, qword ptr [rdx + 8]
	mov rdi, r13
	mov qword ptr [rbp - 240], rsi
	xor edx, edx
	call is_valid_vise_event_name
	test al, al
	je .L927c4
	mov rax, qword ptr [rbp - 248]
	mov r8, qword ptr [rax]
	mov rdx, qword ptr [rax + 8]
	test r8, r8
	je .L926dd
	cmp ebx, 3
	ja .L927c4
	cmp rdx, 32768
	ja .L927c4
	test rdx, rdx
	je .L926ef
	mov qword ptr [rbp - 232], r8
	mov rdi, qword ptr [rbp - 232]
	xor esi, esi
	mov qword ptr [rbp - 256], rdx
	call snprintf
	mov rcx, qword ptr [rbp - 256]
	mov r8, qword ptr [rbp - 232]
	test rax, rax
	jne .L927c4
	jmp .L926f1
.L926dd:
	test rdx, rdx
	jne .L927c4
	cmp ebx, 4
	jae .L927c4
.L926ef:
	xor ecx, ecx
.L926f1:
	xor eax, eax
	cmp ebx, 2
	cmovb r15, rax
	cmp byte ptr [rip + vise_byte_3a6301], 1
	jne .L92728
	and ebx, 1
	or ebx, dword ptr [rip + vise_int_3a22b0]
	jne .L92728
	mov rdx, r8
	mov rdi, r13
	mov rsi, qword ptr [rbp - 240]
	mov r8, r15
	call dispatch_vise_event
	jmp .L927c1
.L92728:
	mov r12d, 5
	cmp dword ptr [rip + vise_int_3a6304], 255
	jg .L927c4
	mov rax, qword ptr [rbp - 240]
	lea rdi, [rax + rcx]
	add rdi, 40
	call malloc
	mov rcx, qword ptr [rbp - 248]
	test rax, rax
	je .L927c4
	mov rbx, rax
	mov qword ptr [rax], 0
	mov qword ptr [rax + 8], r15
	mov r12, qword ptr [r14 + 8]
	mov qword ptr [rax + 16], r12
	mov r15, qword ptr [rcx + 8]
	mov qword ptr [rax + 24], r15
	mov r13, rax
	add r13, 32
	mov rsi, qword ptr [r14]
	mov rdi, r13
	mov rdx, r12
	mov r14, rcx
	call memcpy_import
	test r15, r15
	je .L927aa
	add r13, r12
	mov rsi, qword ptr [r14]
	mov rdi, r13
	mov rdx, r15
	call memcpy_import
.L927aa:
	mov rax, qword ptr [rip + vise_pointer_1ed228]
	mov qword ptr [rax], rbx
	mov qword ptr [rip + vise_pointer_1ed228], rbx
	inc dword ptr [rip + vise_int_3a6304]
.L927c1:
	xor r12d, r12d
.L927c4:
	mov eax, r12d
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size send_vise_event, . - send_vise_event
.endif

// Registers a plugin script of type 4 with its own thread.
.ifndef FROM_C_register_vise_script
	.section .text.register_vise_script,"ax",@progbits
	.globl register_vise_script
	.type register_vise_script,@function
register_vise_script:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	mov r13d, 1
	test r9, r9
	je .L92999
	mov rbx, r9
	mov qword ptr [r9], 0
	test rcx, rcx
	je .L92999
	test rdx, rdx
	je .L92999
	mov r13d, 7
	cmp byte ptr [rcx + 256], 2
	je .L92999
	mov r15d, 1
	xor r12d, r12d
	lea r14, [rip + data_393cb0]
.L928c3:
	cmp byte ptr [r12 + r14], 0
	je .L928e2
	add r12, 184
	inc r15d
	cmp r12, 58880
	jne .L928c3
	jmp .L92993
.L928e2:
	lea rdi, [r14 + r12]
	mov eax, dword ptr [r12 + r14 + 4]
	mov qword ptr [rbp - 264], rax
	inc eax
	mov dword ptr [rbp - 228], eax
	xor r13d, r13d
	mov qword ptr [rbp - 256], rdx
	mov edx, 184
	xor esi, esi
	mov qword ptr [rbp - 240], rcx
	mov qword ptr [rbp - 248], r8
	call memset
	mov byte ptr [r12 + r14], 4
	cmp dword ptr [rbp - 228], 1
	mov rax, qword ptr [rbp - 264]
	adc eax, 1
	mov dword ptr [r12 + r14 + 4], eax
	mov rcx, rax
	mov rax, qword ptr [rbp - 240]
	mov qword ptr [r12 + r14 + 8], rax
	mov rax, qword ptr [rbp - 256]
	mov qword ptr [r12 + r14 + 16], rax
	mov rax, qword ptr [rbp - 248]
	mov qword ptr [r12 + r14 + 24], rax
	mov dword ptr [rbx], r15d
	mov dword ptr [rbx + 4], ecx
	lea rdi, [rip + run_vise_script_thread]
	xor esi, esi
	call forward_two_argument_call
	mov rdi, qword ptr [rbp - 240]
	test al, al
	jne .L92999
	mov rdx, qword ptr [rbx]
	mov esi, 4
	call unregister_vise_slot
	mov qword ptr [rbx], 0
.L92993:
	mov r13d, 5
.L92999:
	mov eax, r13d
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size register_vise_script, . - register_vise_script
.endif

// Removes a type 4 script registration.
.ifndef FROM_C_unregister_vise_script
	.section .text.unregister_vise_script,"ax",@progbits
	.globl unregister_vise_script
	.type unregister_vise_script,@function
unregister_vise_script:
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
	mov esi, 4
	call unregister_vise_slot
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
	.size unregister_vise_script, . - unregister_vise_script
.endif

// Suspends the current plugin script for some milliseconds.
.ifndef FROM_C_wait_vise_script
	.section .text.wait_vise_script,"ax",@progbits
	.globl wait_vise_script
	.type wait_vise_script,@function
wait_vise_script:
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
	movsd xmm0, qword ptr [rip + vise_long_16d090]
	ucomisd xmm0, xmm1
	mov eax, 1
	jb .L92b83
	test rcx, rcx
	je .L92b83
	xorpd xmm0, xmm0
	ucomisd xmm1, xmm0
	jb .L92b83
	mov rbx, qword ptr [rip + vise_long_3a6310]
	test rbx, rbx
	je .L92b7e
	mov r14b, byte ptr [rip + vise_byte_3a6301]
	mov qword ptr [rip + vise_long_3a6310], 0
	mov byte ptr [rip + vise_byte_3a6301], 0
	addsd xmm1, qword ptr [rip + vise_long_16d2c0]
	cvttsd2si rdi, xmm1
	call give_mods_frame_turn
	lea r15, [rip + data_393cb0]
.L92b42:
	mov eax, dword ptr [rbx]
	imul rax, rax, 184
	mov ecx, dword ptr [rax + r15 + 4]
	cmp ecx, dword ptr [rbx + 4]
	jne .L92b5c
	cmp byte ptr [rax + r15], 4
	je .L92b68
.L92b5c:
	mov edi, 2147483647
	call give_mods_frame_turn
	jmp .L92b42
.L92b68:
	mov qword ptr [rip + vise_long_3a6310], rbx
	and r14b, 1
	mov byte ptr [rip + vise_byte_3a6301], r14b
	xor eax, eax
	jmp .L92b83
.L92b7e:
	mov eax, 7
.L92b83:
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
	.size wait_vise_script, . - wait_vise_script
.endif

// Unsure: registers a plugin callback of type 5.
.ifndef FROM_C_register_vise_type5_callback
	.section .text.register_vise_type5_callback,"ax",@progbits
	.globl register_vise_type5_callback
	.type register_vise_type5_callback,@function
register_vise_type5_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	mov r13d, 1
	test r9, r9
	je .L92d1e
	mov rbx, r9
	mov qword ptr [r9], 0
	test rcx, rcx
	je .L92d1e
	test rdx, rdx
	je .L92d1e
	mov r13d, 7
	cmp byte ptr [rcx + 256], 2
	je .L92d1e
	mov r14d, 1
	xor r15d, r15d
	lea r12, [rip + data_393cb0]
.L92c78:
	cmp byte ptr [r15 + r12], 0
	je .L92c9d
	add r15, 184
	inc r14d
	cmp r15, 58880
	jne .L92c78
	mov r13d, 5
	jmp .L92d1e
.L92c9d:
	lea rdi, [r12 + r15]
	mov eax, dword ptr [r15 + r12 + 4]
	mov qword ptr [rbp - 264], rax
	inc eax
	mov dword ptr [rbp - 228], eax
	xor r13d, r13d
	mov qword ptr [rbp - 256], rdx
	mov edx, 184
	xor esi, esi
	mov qword ptr [rbp - 248], r8
	mov qword ptr [rbp - 240], rcx
	call memset
	mov byte ptr [r15 + r12], 5
	cmp dword ptr [rbp - 228], 1
	mov rax, qword ptr [rbp - 264]
	adc eax, 1
	mov dword ptr [r15 + r12 + 4], eax
	mov rcx, qword ptr [rbp - 240]
	mov qword ptr [r15 + r12 + 8], rcx
	mov rcx, qword ptr [rbp - 256]
	mov qword ptr [r15 + r12 + 16], rcx
	mov rcx, qword ptr [rbp - 248]
	mov qword ptr [r15 + r12 + 24], rcx
	mov dword ptr [rbx], r14d
	mov dword ptr [rbx + 4], eax
.L92d1e:
	mov eax, r13d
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size register_vise_type5_callback, . - register_vise_type5_callback
.endif

// Removes a type 5 callback.
.ifndef FROM_C_unregister_vise_type5_callback
	.section .text.unregister_vise_type5_callback,"ax",@progbits
	.globl unregister_vise_type5_callback
	.type unregister_vise_type5_callback,@function
unregister_vise_type5_callback:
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
	mov esi, 5
	call unregister_vise_slot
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
	.size unregister_vise_type5_callback, . - unregister_vise_type5_callback
.endif

// Unsure: registers a plugin callback of type 6.
.ifndef FROM_C_register_vise_type6_callback
	.section .text.register_vise_type6_callback,"ax",@progbits
	.globl register_vise_type6_callback
	.type register_vise_type6_callback,@function
register_vise_type6_callback:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	mov r13d, 1
	test r9, r9
	je .L92f5a
	mov rbx, r9
	mov qword ptr [r9], 0
	test rcx, rcx
	je .L92f5a
	test rdx, rdx
	je .L92f5a
	mov r13d, 7
	cmp byte ptr [rcx + 256], 2
	je .L92f5a
	mov r14d, 1
	xor r15d, r15d
	lea r12, [rip + data_393cb0]
.L92eb4:
	cmp byte ptr [r15 + r12], 0
	je .L92ed9
	add r15, 184
	inc r14d
	cmp r15, 58880
	jne .L92eb4
	mov r13d, 5
	jmp .L92f5a
.L92ed9:
	lea rdi, [r12 + r15]
	mov eax, dword ptr [r15 + r12 + 4]
	mov qword ptr [rbp - 264], rax
	inc eax
	mov dword ptr [rbp - 228], eax
	xor r13d, r13d
	mov qword ptr [rbp - 256], rdx
	mov edx, 184
	xor esi, esi
	mov qword ptr [rbp - 248], r8
	mov qword ptr [rbp - 240], rcx
	call memset
	mov byte ptr [r15 + r12], 6
	cmp dword ptr [rbp - 228], 1
	mov rax, qword ptr [rbp - 264]
	adc eax, 1
	mov dword ptr [r15 + r12 + 4], eax
	mov rcx, qword ptr [rbp - 240]
	mov qword ptr [r15 + r12 + 8], rcx
	mov rcx, qword ptr [rbp - 256]
	mov qword ptr [r15 + r12 + 16], rcx
	mov rcx, qword ptr [rbp - 248]
	mov qword ptr [r15 + r12 + 24], rcx
	mov dword ptr [rbx], r14d
	mov dword ptr [rbx + 4], eax
.L92f5a:
	mov eax, r13d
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size register_vise_type6_callback, . - register_vise_type6_callback
.endif

// Removes a type 6 callback.
.ifndef FROM_C_unregister_vise_type6_callback
	.section .text.unregister_vise_type6_callback,"ax",@progbits
	.globl unregister_vise_type6_callback
	.type unregister_vise_type6_callback,@function
unregister_vise_type6_callback:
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
	mov esi, 6
	call unregister_vise_slot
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
	.size unregister_vise_type6_callback, . - unregister_vise_type6_callback
.endif

// Registers a type 8 entry and adds it to a menu.
.ifndef FROM_C_register_vise_menu_item
	.section .text.register_vise_menu_item,"ax",@progbits
	.globl register_vise_menu_item
	.type register_vise_menu_item,@function
register_vise_menu_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 472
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
	mov r15d, 1
	test r8, r8
	je .L930fc
	mov rbx, r8
	mov r12, rcx
	mov qword ptr [r8], 0
	test rcx, rcx
	je .L930fc
	mov r14, rdx
	test rdx, rdx
	je .L930fc
	mov eax, dword ptr [r14]
	cmp eax, 48
	jb .L930fc
	cmp dword ptr [r14 + 4], 1
	ja .L930fc
	mov r8, qword ptr [r14 + 24]
	test r8, r8
	je .L930fc
	mov rsi, qword ptr [r14 + 8]
	test rsi, rsi
	je .L930fc
	mov r13, qword ptr [r14 + 16]
	lea rcx, [r13 - 256]
	cmp rcx, -255
	jae .L93155
.L930fc:
	mov eax, r15d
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
	add rsp, 472
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L93155:
	xor ecx, ecx
.L93157:
	mov dl, byte ptr [rsi + rcx]
	cmp dl, 32
	jb .L930fc
	cmp dl, 127
	je .L930fc
	inc rcx
	cmp r13, rcx
	jne .L93157
	cmp eax, 64
	jb .L931a8
	mov eax, dword ptr [r14 + 48]
	cmp eax, 3
	ja .L930fc
	mov r15d, 3
	cmp eax, 1
	je .L930fc
	cmp eax, 3
	je .L930fc
	cmp eax, 2
	jne .L931a8
	cmp dword ptr [r14 + 52], 6
	mov r15d, 1
	ja .L930fc
.L931a8:
	mov r15d, 7
	cmp byte ptr [r12 + 256], 2
	je .L930fc
	mov qword ptr [rbp - 264], r8
	lea rdi, [rbp - 528]
	mov rdx, r13
	call memcpy_import
	mov byte ptr [rbp + r13 - 528], 0
	mov rcx, qword ptr [r14 + 40]
	mov r15d, 1
	xor r13d, r13d
	lea rax, [rip + data_393cb0]
.L931f0:
	cmp byte ptr [r13 + rax], 0
	je .L93216
	add r13, 184
	inc r15d
	cmp r13, 58880
	jne .L931f0
.L9320b:
	mov r15d, 5
	jmp .L930fc
.L93216:
	lea rdx, [rax + r13]
	add rdx, 37
	mov qword ptr [rbp - 248], rdx
	mov edx, dword ptr [rdx - 33]
	mov qword ptr [rbp - 256], rdx
	inc edx
	mov dword ptr [rbp - 228], edx
	lea rdi, [rax + r13]
	mov edx, 184
	xor esi, esi
	mov qword ptr [rbp - 240], rcx
	call memset
	mov rcx, qword ptr [rbp - 248]
	mov byte ptr [rcx - 37], 8
	cmp dword ptr [rbp - 228], 1
	mov rax, qword ptr [rbp - 256]
	adc eax, 1
	mov dword ptr [rcx - 33], eax
	mov rdx, rax
	mov qword ptr [rcx - 29], r12
	mov rax, qword ptr [rbp - 264]
	mov qword ptr [rcx - 21], rax
	mov rax, qword ptr [rbp - 240]
	mov qword ptr [rcx - 13], rax
	mov r12, rcx
	mov dword ptr [rbx], r15d
	mov dword ptr [rbx + 4], edx
	lea rdx, [rip + aS_5]
	lea rcx, [rbp - 528]
	mov esi, 129
	mov rdi, r12
	xor eax, eax
	call measure_text_length_import
	mov rax, qword ptr [r14 + 32]
	mov qword ptr [r12 + 139], rax
	test byte ptr [r14 + 4], 1
	jne .L932d6
	lea rdx, [rip + data_393cb0]
	mov eax, dword ptr [r13 + rdx + 168]
	xor ecx, ecx
	jmp .L93301
.L932d6:
	lea rdx, [rip + call_vise_menu_callback]
	lea rdi, [rbp - 528]
	xor esi, esi
	xor ecx, ecx
	call add_pause_menu_row
	lea rdx, [rip + data_393cb0]
	mov dword ptr [r13 + rdx + 168], eax
	test eax, eax
	setne cl
.L93301:
	mov byte ptr [r13 + rdx + 172], cl
	xor r15d, r15d
	test eax, eax
	jne .L930fc
	lea rdi, [rbp - 528]
	xor r15d, r15d
	xor esi, esi
	mov r14, rdx
	call add_vise_menu_entry
	mov dword ptr [r13 + r14 + 168], eax
	test eax, eax
	jne .L930fc
	mov rcx, r14
	mov byte ptr [r13 + r14], 0
	mov qword ptr [rbx], 0
	jmp .L9320b
	test rcx, rcx
	je inside_9342e
	lea r8d, [rdx - 321]
	mov eax, 6
	cmp r8d, 4294966976
	jb inside_93433
	.size register_vise_menu_item, . - register_vise_menu_item
.endif

// Removes a type 8 menu entry.
.ifndef FROM_C_unregister_vise_menu_item
	.section .text.unregister_vise_menu_item,"ax",@progbits
	.globl unregister_vise_menu_item
	.type unregister_vise_menu_item,@function
unregister_vise_menu_item:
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
	lea r8d, [rdx - 1]
	imul r8, r8, 184
	lea rdi, [rip + data_393cb0]
	cmp byte ptr [r8 + rdi], 8
	jne .L933ea
	shr rdx, 32
	cmp dword ptr [r8 + rdi + 4], edx
	jne .L933ea
	cmp qword ptr [r8 + rdi + 8], rcx
	jne .L933ea
	add rdi, r8
	call release_vise_menu_entry
	xor eax, eax
.L933ea:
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
	.globl inside_9342e
inside_9342e:
	mov eax, 1
	.globl inside_93433
inside_93433:
	ret
	.size unregister_vise_menu_item, . - unregister_vise_menu_item
.endif

// Takes or gives up the single focus for a type 8 entry.
.ifndef FROM_C_set_vise_window_focus
	.section .text.set_vise_window_focus,"ax",@progbits
	.globl set_vise_window_focus
	.type set_vise_window_focus,@function
set_vise_window_focus:
	push rbp
	mov rbp, rsp
	test rcx, rcx
	je .L934b9
	lea r9d, [rdx - 321]
	mov eax, 6
	cmp r9d, 4294966976
	jb .L934be
	lea r9d, [rdx - 1]
	imul r10, r9, 184
	lea r9, [rip + data_393cb0]
	cmp byte ptr [r10 + r9], 8
	jne .L934be
	shr rdx, 32
	cmp dword ptr [r10 + r9 + 4], edx
	jne .L934be
	cmp qword ptr [r10 + r9 + 8], rcx
	jne .L934be
	add r9, r10
	mov rcx, qword ptr [rip + vise_long_3a6320]
	test r8d, r8d
	je .L9349b
	test rcx, rcx
	je .L9349b
	mov eax, 4
	cmp rcx, r9
	jne .L934be
.L9349b:
	test r8d, r8d
	jne .L934a7
	xor eax, eax
	cmp rcx, r9
	jne .L934be
.L934a7:
	xor eax, eax
	test r8d, r8d
	cmove r9, rax
	mov qword ptr [rip + vise_long_3a6320], r9
	jmp .L934be
.L934b9:
	mov eax, 1
.L934be:
	pop rbp
	ret
	.size set_vise_window_focus, . - set_vise_window_focus
.endif

// Unsure: releases the focus of a plugin's entry.
.ifndef FROM_C_release_vise_window_focus
	.section .text.release_vise_window_focus,"ax",@progbits
	.globl release_vise_window_focus
	.type release_vise_window_focus,@function
release_vise_window_focus:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	mov rdi, rdx
	mov rsi, rcx
	xor r8d, r8d
	call set_vise_window_focus
	mov ebx, eax
	test eax, eax
	jne .L93553
	dec edi
	imul rax, rdi, 184
	lea rcx, [rip + data_393cb0]
	lea rdx, [rcx + rax]
	xor r8d, r8d
	cmp qword ptr [rax + rcx + 8], rsi
	cmove r8, rdx
	cmp byte ptr [r8 + 172], 0
	jne .L93553
	mov edi, dword ptr [rip + vise_int_3a6318]
	call select_mod_settings_page
.L93553:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size release_vise_window_focus, . - release_vise_window_focus
.endif

// Clears a registration that matches type, id and owner.
.ifndef FROM_C_unregister_vise_slot
	.section .text.unregister_vise_slot,"ax",@progbits
	.globl unregister_vise_slot
	.type unregister_vise_slot,@function
unregister_vise_slot:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L93a6d
	lea ecx, [rdx - 321]
	mov eax, 6
	cmp ecx, 4294966976
	jb .L93a72
	lea ecx, [rdx - 1]
	imul rcx, rcx, 184
	lea r8, [rip + data_393cb0]
	cmp byte ptr [rcx + r8], sil
	jne .L93a72
	shr rdx, 32
	cmp dword ptr [rcx + r8 + 4], edx
	jne .L93a72
	cmp qword ptr [rcx + r8 + 8], rdi
	jne .L93a72
	add r8, rcx
	mov byte ptr [r8], 0
	xor eax, eax
	jmp .L93a72
.L93a6d:
	mov eax, 1
.L93a72:
	pop rbp
	ret
	.size unregister_vise_slot, . - unregister_vise_slot
.endif

// Checks an event name's length and the wildcard case.
.ifndef FROM_C_is_valid_vise_event_name
	.section .text.is_valid_vise_event_name,"ax",@progbits
	.globl is_valid_vise_event_name
	.type is_valid_vise_event_name,@function
is_valid_vise_event_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .L93ac2
	mov r15, rsi
	test rsi, rsi
	je .L93ac2
	cmp r15, 128
	ja .L93ac2
	mov r12d, edx
	mov r14, rdi
	xor ebx, ebx
	xor esi, esi
	mov rdx, r15
	call snprintf
	test rax, rax
	jne .L93ac2
	mov bl, 1
	test r12b, r12b
	jne .L93ac2
	cmp r15, 1
	jne .L93ac2
	cmp byte ptr [r14], 42
	setne bl
.L93ac2:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_valid_vise_event_name, . - is_valid_vise_event_name
.endif

// Calls all callbacks subscribed to an event.
.ifndef FROM_C_dispatch_vise_event
	.section .text.dispatch_vise_event,"ax",@progbits
	.globl dispatch_vise_event
	.type dispatch_vise_event,@function
dispatch_vise_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1704
	mov r13, r8
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 56], rdx
	mov r15, rsi
	mov r12, rdi
	mov al, byte ptr [rip + vise_byte_3a6301]
	mov byte ptr [rbp - 41], al
	mov byte ptr [rip + vise_byte_3a6301], 1
	lea rbx, [rip + vise_data_393cd5]
	xor r14d, r14d
.L93b0c:
	mov eax, dword ptr [rbx - 33]
	mov dword ptr [rbp + 4*r14 - 1712], eax
	cmp byte ptr [rbx - 37], 3
	jne .L93b50
	cmp qword ptr [rbx - 29], r13
	je .L93b50
	cmp byte ptr [rbx], 42
	jne .L93b2e
	cmp byte ptr [rbx + 1], 0
	je .L93b6f
.L93b2e:
	mov rdi, rbx
	call strlen
	cmp rax, r15
	jne .L93b50
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r15
	call strncasecmp
	test eax, eax
	sete al
	jmp .L93b52
.L93b50:
	xor eax, eax
.L93b52:
	mov byte ptr [rbp + r14 - 432], al
	inc r14
	add rbx, 184
	cmp r14, 320
	jne .L93b0c
	jmp .L93b73
.L93b6f:
	mov al, 1
	jmp .L93b52
.L93b73:
	lea r14, [rip + data_393cb0]
	xor r13d, r13d
	lea rbx, [rbp - 68]
.L93b81:
	cmp byte ptr [rbp + r13 - 432], 0
	je .L93bfd
	cmp byte ptr [r14], 3
	jne .L93bfd
	mov eax, dword ptr [r14 + 4]
	cmp eax, dword ptr [rbp + 4*r13 - 1712]
	jne .L93bfd
	mov rax, qword ptr [r14 + 8]
	cmp byte ptr [rax + 256], 2
	je .L93bfd
	mov rax, qword ptr [rax + 240]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	mov rdi, rbx
	mov esi, eax
	mov edx, 5
	call enter_mod_context
	mov rax, qword ptr [r14 + 16]
	mov rcx, qword ptr [r14 + 24]
	mov qword ptr [rbp - 104], r12
	mov qword ptr [rbp - 96], r15
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 88], rdx
	mov rdx, qword ptr [rbp - 64]
	mov qword ptr [rbp - 80], rdx
	lea rdx, [rbp - 104]
	lea r8, [rbp - 88]
	call rax
	mov rdi, rbx
	call leave_mod_context
.L93bfd:
	inc r13
	add r14, 184
	cmp r13, 320
	jne .L93b81
	mov al, byte ptr [rbp - 41]
	and al, 1
	mov byte ptr [rip + vise_byte_3a6301], al
	add rsp, 1704
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size dispatch_vise_event, . - dispatch_vise_event
.endif

// Script thread body that repeatedly calls one registered plugin script.
.ifndef FROM_C_run_vise_script_thread
	.section .text.run_vise_script_thread,"ax",@progbits
	.globl run_vise_script_thread
	.type run_vise_script_thread,@function
run_vise_script_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	xor eax, eax
	lea r14, [rip + data_393cb0]
	xor r15d, r15d
.L93c4c:
	cmp byte ptr [r15 + r14], 4
	jne .L93c5b
	cmp byte ptr [r15 + r14 + 36], 0
	je .L93c72
.L93c5b:
	add r15, 184
	inc eax
	cmp r15, 58880
	jne .L93c4c
	jmp .L93d3f
.L93c72:
	mov byte ptr [r15 + r14 + 36], 1
	mov dword ptr [rbp - 40], eax
	mov ebx, dword ptr [r15 + r14 + 4]
	mov dword ptr [rbp - 36], ebx
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	test al, al
	je .L93d3f
.L93c98:
	cmp byte ptr [r15 + r14], 4
	jne .L93d3f
	cmp dword ptr [r15 + r14 + 4], ebx
	jne .L93d3f
	mov rax, qword ptr [r15 + r14 + 8]
	cmp byte ptr [rax + 256], 0
	jne .L93cc5
	xor edi, edi
	call give_mods_frame_turn
	jmp .L93c98
.L93cc5:
	lea rax, [rbp - 40]
	mov qword ptr [rip + vise_long_3a6310], rax
	mov r12b, byte ptr [rip + vise_byte_3a6301]
	mov byte ptr [rip + vise_byte_3a6301], 1
	mov rax, qword ptr [r15 + r14 + 8]
	mov rax, qword ptr [rax + 240]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	lea rbx, [rbp - 44]
	mov rdi, rbx
	mov esi, eax
	mov edx, 1
	call enter_mod_context
	mov rcx, qword ptr [r15 + r14 + 24]
	call qword ptr [r15 + r14 + 16]
	mov rdi, rbx
	call leave_mod_context
	mov byte ptr [rip + vise_byte_3a6301], r12b
	mov qword ptr [rip + vise_long_3a6310], 0
	cmp byte ptr [r15 + r14], 4
	jne .L93d3f
	mov eax, dword ptr [r15 + r14 + 4]
	cmp eax, dword ptr [rbp - 36]
	jne .L93d3f
	mov byte ptr [r15 + r14], 0
.L93d3f:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size run_vise_script_thread, . - run_vise_script_thread
.endif

// Puts a plugin entry in the pause menu or the VISE Plugins menu.
.ifndef FROM_C_add_vise_menu_entry
	.section .text.add_vise_menu_entry,"ax",@progbits
	.globl add_vise_menu_entry
	.type add_vise_menu_entry,@function
add_vise_menu_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	mov rbx, rdi
	test esi, esi
	je .L93d79
	lea rdx, [rip + call_vise_menu_callback]
	mov rdi, rbx
	xor esi, esi
	xor ecx, ecx
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	jmp add_pause_menu_row
.L93d79:
	mov r14d, dword ptr [rip + vise_int_3a6318]
	test r14d, r14d
	jne .L93db5
	lea rsi, [rip + aVisePlugins]
	xor r14d, r14d
	xor edi, edi
	call add_mod_settings_item_kind1
	mov dword ptr [rip + vise_int_3a6318], eax
	test eax, eax
	je .L93db5
	lea rsi, [rip + aChooseAPlugIn]
	mov edi, eax
	call add_mod_settings_item_kind2
	mov r14d, dword ptr [rip + vise_int_3a6318]
.L93db5:
	xorps xmm0, xmm0
	lea rcx, [rbp - 96]
	movaps xmmword ptr [rcx], xmm0
	movaps xmmword ptr [rcx + 48], xmm0
	movaps xmmword ptr [rcx + 32], xmm0
	movaps xmmword ptr [rcx + 16], xmm0
	mov qword ptr [rcx + 64], 0
	mov byte ptr [rcx], 4
	lea rax, [rip + handle_vise_menu_select]
	mov qword ptr [rcx + 56], rax
	inc r14d
	mov edi, r14d
	mov rsi, rbx
	xor edx, edx
	call add_mod_settings_value_item
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
	.size add_vise_menu_entry, . - add_vise_menu_entry
.endif

// Finds a menu entry's registration and calls its callback.
.ifndef FROM_C_call_vise_menu_callback
	.section .text.call_vise_menu_callback,"ax",@progbits
	.globl call_vise_menu_callback
	.type call_vise_menu_callback,@function
call_vise_menu_callback:
	push rbp
	mov rbp, rsp
	mov eax, edi
	xor edi, edi
	lea rcx, [rip + data_393cb0]
	xor edx, edx
.L93e0b:
	cmp byte ptr [rdx + rcx], 8
	jne .L93e24
	cmp dword ptr [rdx + rcx + 168], eax
	jne .L93e24
	cmp byte ptr [rdx + rcx + 172], 0
	jne .L93e36
.L93e24:
	add rdx, 184
	cmp rdx, 58880
	jne .L93e0b
	jmp .L93e3c
.L93e36:
	add rcx, rdx
	mov rdi, rcx
.L93e3c:
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_93e42
inside_93e42:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r15b, 1
	test rdi, rdi
	je .L93ed5
	mov rbx, rdi
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	test al, al
	je .L93ed5
	inc dword ptr [rip + vise_int_3a22b0]
	mov rax, qword ptr [rbx + 8]
	mov rax, qword ptr [rax + 240]
	mov rdi, qword ptr [rax]
	call find_current_caller_mod
	lea r14, [rbp - 28]
	mov rdi, r14
	mov esi, eax
	mov edx, 4
	call enter_mod_context
	mov rcx, qword ptr [rbx + 24]
	lea rax, [rip + data_393cb0]
	mov rdx, rbx
	sub rdx, rax
	shr rdx, 3
	imul edx, edx, 3921491879
	inc edx
	mov eax, dword ptr [rbx + 4]
	shl rax, 32
	or rdx, rax
	call qword ptr [rbx + 16]
	test eax, eax
	setne r15b
	mov rdi, r14
	call leave_mod_context
	dec dword ptr [rip + vise_int_3a22b0]
.L93ed5:
	mov eax, r15d
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size call_vise_menu_callback, . - call_vise_menu_callback
.endif

// Finds the entry of a selected item and runs it.
.ifndef FROM_C_handle_vise_menu_select
	.section .text.handle_vise_menu_select,"ax",@progbits
	.globl handle_vise_menu_select
	.type handle_vise_menu_select,@function
handle_vise_menu_select:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, 172
	xor r14d, r14d
	lea rbx, [rip + data_393cb0]
.L93efa:
	cmp byte ptr [rax + rbx - 172], 8
	jne .L93f10
	cmp dword ptr [rax + rbx - 4], edi
	jne .L93f10
	cmp byte ptr [rax + rbx], 0
	je .L93f2f
.L93f10:
	add r14, -184
	add rax, 184
	cmp r14, -58880
	jne .L93efa
	pop rbx
	pop r14
	pop rbp
	jmp close_mod_settings_page
.L93f2f:
	call close_mod_settings_page
	sub rbx, r14
	mov rdi, rbx
	call inside_93e42
	test al, al
	je .L93f48
	pop rbx
	pop r14
	pop rbp
	ret
.L93f48:
	add rbx, 37
	lea rsi, [rip + text_1583d9]
	mov rdi, rbx
	xor edx, edx
	pop rbx
	pop r14
	pop rbp
	jmp open_mod_choice_list
	.size handle_vise_menu_select, . - handle_vise_menu_select
.endif

// Returns the address of the drawing function table.
.ifndef FROM_C_get_vise_draw_table
	.section .text.get_vise_draw_table,"ax",@progbits
	.globl get_vise_draw_table
	.type get_vise_draw_table,@function
get_vise_draw_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + vise_data_1ed310]
	pop rbp
	ret
	.size get_vise_draw_table, . - get_vise_draw_table
.endif

// Plugin drawing function for a box from coordinates.
.ifndef FROM_C_draw_vise_filled_rect
	.section .text.draw_vise_filled_rect,"ax",@progbits
	.globl draw_vise_filled_rect
	.type draw_vise_filled_rect,@function
draw_vise_filled_rect:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	movss xmm0, dword ptr [rbp + 48]
	movaps xmm4, xmm2
	insertps xmm4, xmm1, 16
	insertps xmm4, xmm3, 32
	insertps xmm4, xmm0, 48
	movaps xmm7, xmmword ptr [rip + block_16bde0]
	andps xmm4, xmm7
	movaps xmm5, xmmword ptr [rip + block_16b970]
	movaps xmm6, xmm4
	cmpeqps xmm6, xmm5
	cmpunordps xmm4, xmm5
	orps xmm4, xmm6
	movmskps eax, xmm4
	test eax, eax
	jne .L94eeb
	movss xmm4, dword ptr [rbp + 56]
	movaps xmm5, xmm4
	andps xmm5, xmm7
	ucomiss xmm5, dword ptr [rip + int_16c7dc]
	je .L94eeb
	movss xmm5, dword ptr [rbp + 64]
	movaps xmm6, xmm5
	andps xmm6, xmm7
	ucomiss xmm6, dword ptr [rip + int_16c7dc]
	je .L94eeb
	movss xmm6, dword ptr [rbp + 72]
	andps xmm7, xmm6
	ucomiss xmm7, dword ptr [rip + int_16c7dc]
	je .L94eeb
	xorps xmm7, xmm7
	ucomiss xmm0, xmm7
	jbe .L94eeb
	ucomiss xmm3, xmm7
	jbe .L94eeb
	movss xmm7, dword ptr [rbp + 80]
	movaps xmm8, xmmword ptr [rip + block_16bde0]
	andps xmm8, xmm7
	ucomiss xmm8, dword ptr [rip + int_16c7dc]
	je .L94eeb
	lea rbx, [rbp - 224]
	movss dword ptr [rbx], xmm1
	movss dword ptr [rbx + 4], xmm2
	insertps xmm1, xmm2, 16
	insertps xmm3, xmm0, 16
	addps xmm3, xmm1
	movlps qword ptr [rbx + 8], xmm3
	lea rdi, [rbp - 208]
	movss dword ptr [rdi], xmm4
	movss dword ptr [rdi + 4], xmm5
	movss dword ptr [rdi + 8], xmm6
	movss dword ptr [rdi + 12], xmm7
	call pack_float_color
	mov rdi, rbx
	movss xmm0, dword ptr [rbp + 88]
	mov esi, eax
	call inside_93f8c
.L94eeb:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size draw_vise_filled_rect, . - draw_vise_filled_rect
.endif

// Unsure: plugin drawing function for another kind of rectangle.
.ifndef FROM_C_draw_vise_rect_outline
	.section .text.draw_vise_rect_outline,"ax",@progbits
	.globl draw_vise_rect_outline
	.type draw_vise_rect_outline,@function
draw_vise_rect_outline:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 312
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
	movaps xmm8, xmm3
	movss dword ptr [rbp - 212], xmm3
	movaps xmm0, xmm1
	movss xmm1, dword ptr [rbp + 96]
	movss xmm7, dword ptr [rbp + 80]
	movss xmm6, dword ptr [rbp + 72]
	movss xmm5, dword ptr [rbp + 64]
	movss xmm4, dword ptr [rbp + 56]
	movss xmm3, dword ptr [rbp + 48]
	movss dword ptr [rsp], xmm1
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 240], xmm2
	movaps xmm1, xmm2
	movaps xmm2, xmm8
	call are_draw_values_finite
	movss xmm2, dword ptr [rbp - 212]
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp + 48]
	ucomiss xmm1, xmm0
	jbe .L951c5
	ucomiss xmm2, xmm0
	jbe .L951c5
	test al, al
	je .L951c5
	movaps xmm3, xmm1
	movss xmm4, dword ptr [rbp + 96]
	maxss xmm4, dword ptr [rip + int_16c594]
	movaps xmm0, xmm2
	cmpunordss xmm0, xmm2
	movaps xmm1, xmm0
	andps xmm1, xmm3
	movaps xmm5, xmm2
	movaps xmm2, xmm3
	minss xmm2, xmm5
	andnps xmm0, xmm2
	orps xmm0, xmm1
	mulss xmm0, dword ptr [rip + int_16c700]
	movaps xmm2, xmm4
	cmpunordss xmm2, xmm4
	movaps xmm1, xmm2
	andps xmm1, xmm0
	minss xmm0, xmm4
	andnps xmm2, xmm0
	orps xmm2, xmm1
	movaps xmmword ptr [rbp - 288], xmm2
	lea r14, [rbp - 304]
	movss xmm0, dword ptr [rbp + 56]
	movss dword ptr [r14], xmm0
	movss xmm0, dword ptr [rbp + 64]
	movss dword ptr [r14 + 4], xmm0
	movss xmm0, dword ptr [rbp + 72]
	movss dword ptr [r14 + 8], xmm0
	movss xmm0, dword ptr [rbp + 80]
	movss dword ptr [r14 + 12], xmm0
	mov rdi, r14
	call pack_float_color
	mov ebx, eax
	movaps xmm2, xmmword ptr [rbp - 272]
	movss dword ptr [r14], xmm2
	movaps xmm1, xmmword ptr [rbp - 240]
	movss dword ptr [r14 + 4], xmm1
	movss xmm0, dword ptr [rbp - 212]
	addss xmm0, xmm2
	movss dword ptr [rbp - 212], xmm0
	movss dword ptr [r14 + 8], xmm0
	movss xmm0, dword ptr [rbp + 48]
	addss xmm0, xmm1
	movaps xmmword ptr [rbp - 320], xmm0
	movaps xmm3, xmm0
	movaps xmm0, xmmword ptr [rbp - 288]
	subss xmm3, xmm0
	movaps xmmword ptr [rbp - 256], xmm3
	movsldup xmm0, xmm0
	insertps xmm1, xmm2, 16
	addps xmm1, xmm0
	movaps xmmword ptr [rbp - 240], xmm1
	movss dword ptr [r14 + 12], xmm1
	mov rdi, r14
	mov esi, eax
	call draw_clipped_rect
	lea r15, [rbp - 336]
	movaps xmm0, xmmword ptr [rbp - 272]
	movss dword ptr [r15], xmm0
	movaps xmm0, xmmword ptr [rbp - 256]
	movss dword ptr [r15 + 4], xmm0
	movss xmm0, dword ptr [rbp - 212]
	movss dword ptr [r15 + 8], xmm0
	movaps xmm0, xmmword ptr [rbp - 320]
	movss dword ptr [r15 + 12], xmm0
	mov rdi, r15
	mov esi, ebx
	call draw_clipped_rect
	movaps xmm0, xmmword ptr [rbp - 272]
	movss dword ptr [r14], xmm0
	movaps xmm0, xmmword ptr [rbp - 240]
	movlps qword ptr [r14 + 4], xmm0
	movaps xmm0, xmmword ptr [rbp - 256]
	movss dword ptr [r14 + 12], xmm0
	lea rdi, [rbp - 304]
	mov esi, ebx
	call draw_clipped_rect
	movss xmm1, dword ptr [rbp - 212]
	movaps xmm0, xmm1
	subss xmm0, dword ptr [rbp - 288]
	movss dword ptr [r15], xmm0
	movaps xmm0, xmmword ptr [rbp - 240]
	movss dword ptr [r15 + 4], xmm0
	movss dword ptr [r15 + 8], xmm1
	movaps xmm0, xmmword ptr [rbp - 256]
	movss dword ptr [r15 + 12], xmm0
	lea rdi, [rbp - 336]
	mov esi, ebx
	call draw_clipped_rect
.L951c5:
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
	add rsp, 312
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_vise_rect_outline, . - draw_vise_rect_outline
.endif

// Plugin drawing function for a line.
.ifndef FROM_C_draw_vise_line
	.section .text.draw_vise_line,"ax",@progbits
	.globl draw_vise_line
	.type draw_vise_line,@function
draw_vise_line:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 352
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
	movaps xmm10, xmm3
	movaps xmm0, xmm1
	movss xmm1, dword ptr [rbp + 88]
	movss xmm7, dword ptr [rbp + 80]
	movss xmm6, dword ptr [rbp + 72]
	movss xmm5, dword ptr [rbp + 64]
	movss xmm4, dword ptr [rbp + 56]
	movss xmm3, dword ptr [rbp + 48]
	cmp byte ptr [rip + vise_byte_3af528], 0
	movaps xmmword ptr [rbp - 256], xmm10
	movaps xmmword ptr [rbp - 240], xmm2
	movaps xmmword ptr [rbp - 224], xmm0
	je .L9564c
.L952a8:
	movss dword ptr [rsp], xmm1
	movaps xmm1, xmm2
	movaps xmm2, xmm10
	call are_draw_values_finite
	test al, al
	je .L95602
	movss xmm9, dword ptr [rbp + 88]
	maxss xmm9, dword ptr [rip + int_16c594]
	movaps xmm3, xmmword ptr [rbp - 240]
	movaps xmm0, xmm3
	movaps xmm4, xmmword ptr [rbp - 224]
	insertps xmm0, xmm4, 16
	movss xmm8, dword ptr [rbp + 48]
	movaps xmm1, xmm8
	movaps xmm2, xmmword ptr [rbp - 256]
	insertps xmm1, xmm2, 16
	movaps xmm10, xmm1
	minps xmm10, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm10, xmm1, xmm0
	movss xmm0, dword ptr [rip + int_16c700]
	mulss xmm0, xmm9
	movsldup xmm12, xmm0
	movaps xmm0, xmm4
	insertps xmm0, xmm3, 16
	movaps xmm1, xmm2
	insertps xmm1, xmm8, 16
	movaps xmm11, xmm1
	maxps xmm11, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm11, xmm1, xmm0
	cmp byte ptr [rip + vise_byte_3af538], 0
	movaps xmm5, xmm2
	movaps xmm6, xmm3
	movaps xmm7, xmm4
	je .L9569f
.L9535d:
	subps xmm10, xmm12
	addps xmm11, xmm12
	mov eax, dword ptr [rip + int_3a63cc]
	test eax, eax
	je .L95396
	cmp eax, 16
	mov ecx, 16
	cmovl ecx, eax
	movsxd rdx, ecx
	shl rdx, 4
	lea r8, [rip + data_3a63e0]
	mov rcx, qword ptr [rdx + r8 - 16]
	movsd xmm1, qword ptr [rdx + r8 - 8]
	jmp .L953aa
.L95396:
	movss xmm1, dword ptr [rip + int_1ed278]
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x21,0x0d,0xd4,0x7e,0x15,0x00,0x10
.else
	.byte 0x66,0x0f,0x3a,0x21,0x0d,0xa4,0x7f,0x15,0x00,0x10
.endif
	xor ecx, ecx
.L953aa:
	mov qword ptr [rbp - 288], rcx
	mov rdx, rcx
	shr rdx, 32
	movd xmm2, edx
	pinsrd xmm2, ecx, 1
	movlps qword ptr [rbp - 280], xmm1
	movdqa xmm3, xmm2
	maxps xmm3, xmm10
	movaps xmm0, xmm10
	cmpunordps xmm0, xmm10
	blendvps xmm3, xmm2, xmm0
	movaps xmm4, xmm1
	minps xmm4, xmm11
	movaps xmm0, xmm11
	cmpunordps xmm0, xmm11
	blendvps xmm4, xmm1, xmm0
	shufps xmm4, xmm4, 225
	cmpnltps xmm3, xmm4
	unpcklps xmm3, xmm3
	movmskpd ecx, xmm3
	test ecx, ecx
	jne .L95602
	cmpnleps xmm2, xmm10
	unpcklps xmm2, xmm2
	movmskpd ecx, xmm2
	test ecx, ecx
	setne cl
	test eax, eax
	je .L9554c
	cmpnleps xmm11, xmm1
	unpcklps xmm11, xmm11
	movmskpd eax, xmm11
	mov edx, eax
	shr dl
	or dl, al
	or cl, dl
	test cl, 1
	je .L9554c
	lea rdi, [rbp - 288]
	movaps xmmword ptr [rbp - 272], xmm8
	movss dword ptr [rbp - 196], xmm9
	call begin_rounded_mask
	mov ebx, eax
	mov r14, qword ptr [rip + vise_long_3af520]
	movss xmm0, dword ptr [rip + int_1ed278]
	movaps xmm1, xmmword ptr [rbp - 224]
	divss xmm1, xmm0
	movaps xmmword ptr [rbp - 224], xmm1
	movss xmm1, dword ptr [rip + int_1ed27c]
	movaps xmm2, xmmword ptr [rbp - 240]
	divss xmm2, xmm1
	movaps xmmword ptr [rbp - 240], xmm2
	movaps xmm2, xmmword ptr [rbp - 256]
	divss xmm2, xmm0
	movaps xmmword ptr [rbp - 256], xmm2
	movaps xmm0, xmmword ptr [rbp - 272]
	divss xmm0, xmm1
	movaps xmmword ptr [rbp - 272], xmm0
	movss xmm0, dword ptr [rbp - 196]
	divss xmm0, xmm1
	movss dword ptr [rbp - 196], xmm0
	lea rdi, [rbp - 336]
	movss xmm0, dword ptr [rbp + 56]
	movss dword ptr [rdi], xmm0
	movss xmm0, dword ptr [rbp + 64]
	movss dword ptr [rdi + 4], xmm0
	movss xmm0, dword ptr [rbp + 72]
	movss dword ptr [rdi + 8], xmm0
	movss xmm0, dword ptr [rbp + 80]
	movss dword ptr [rdi + 12], xmm0
	call pack_float_color
	mov dword ptr [rsp + 40], eax
	movss xmm0, dword ptr [rbp - 196]
	movss dword ptr [rsp + 32], xmm0
	movaps xmm0, xmmword ptr [rbp - 224]
	movaps xmm1, xmmword ptr [rbp - 240]
	movaps xmm2, xmmword ptr [rbp - 256]
	movaps xmm3, xmmword ptr [rbp - 272]
	call r14
	test bl, bl
	je .L95602
	call qword ptr [rip + vise_long_3af530]
	jmp .L95602
.L9554c:
	mov rbx, qword ptr [rip + vise_long_3af520]
	movss xmm0, dword ptr [rip + int_1ed278]
	divss xmm7, xmm0
	movaps xmmword ptr [rbp - 224], xmm7
	movss xmm1, dword ptr [rip + int_1ed27c]
	divss xmm6, xmm1
	movaps xmmword ptr [rbp - 240], xmm6
	divss xmm5, xmm0
	movaps xmmword ptr [rbp - 256], xmm5
	divss xmm8, xmm1
	movaps xmmword ptr [rbp - 272], xmm8
	divss xmm9, xmm1
	movss dword ptr [rbp - 196], xmm9
	lea rdi, [rbp - 336]
	movss xmm0, dword ptr [rbp + 56]
	movss dword ptr [rdi], xmm0
	movss xmm0, dword ptr [rbp + 64]
	movss dword ptr [rdi + 4], xmm0
	movss xmm0, dword ptr [rbp + 72]
	movss dword ptr [rdi + 8], xmm0
	movss xmm0, dword ptr [rbp + 80]
	movss dword ptr [rdi + 12], xmm0
	call pack_float_color
	mov dword ptr [rsp + 40], eax
	movss xmm0, dword ptr [rbp - 196]
	movss dword ptr [rsp + 32], xmm0
	movaps xmm0, xmmword ptr [rbp - 224]
	movaps xmm1, xmmword ptr [rbp - 240]
	movaps xmm2, xmmword ptr [rbp - 256]
	movaps xmm3, xmmword ptr [rbp - 272]
	call rbx
.L95602:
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
	add rsp, 352
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.L9564c:
	lea rdi, [rip + aDrawline]
	call find_script_api_function
	movss xmm4, dword ptr [rbp + 56]
	movss xmm5, dword ptr [rbp + 64]
	movss xmm6, dword ptr [rbp + 72]
	movss xmm7, dword ptr [rbp + 80]
	movss xmm1, dword ptr [rbp + 88]
	movss xmm3, dword ptr [rbp + 48]
	movaps xmm0, xmmword ptr [rbp - 224]
	movaps xmm2, xmmword ptr [rbp - 240]
	movaps xmm10, xmmword ptr [rbp - 256]
	mov qword ptr [rip + vise_long_3af520], rax
	mov byte ptr [rip + vise_byte_3af528], 1
	jmp .L952a8
.L9569f:
	lea rdi, [rip + aEndmask]
	movss dword ptr [rbp - 196], xmm9
	movaps xmmword ptr [rbp - 272], xmm10
	movaps xmmword ptr [rbp - 320], xmm11
	movaps xmmword ptr [rbp - 304], xmm12
	call find_script_api_function
	movaps xmm12, xmmword ptr [rbp - 304]
	movaps xmm11, xmmword ptr [rbp - 320]
	movaps xmm10, xmmword ptr [rbp - 272]
	movss xmm9, dword ptr [rbp - 196]
	movss xmm8, dword ptr [rbp + 48]
	movaps xmm7, xmmword ptr [rbp - 224]
	movaps xmm6, xmmword ptr [rbp - 240]
	movaps xmm5, xmmword ptr [rbp - 256]
	mov qword ptr [rip + vise_long_3af530], rax
	mov byte ptr [rip + vise_byte_3af538], 1
	jmp .L9535d
	.size draw_vise_line, . - draw_vise_line
.endif

// Plugin drawing function that draws a text.
.ifndef FROM_C_draw_vise_text
	.section .text.draw_vise_text,"ax",@progbits
	.globl draw_vise_text
	.type draw_vise_text,@function
draw_vise_text:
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
	movaps xmm3, xmm2
	movaps xmm0, xmm1
	mov ecx, dword ptr [rbp + 88]
	movss xmm1, dword ptr [rbp + 80]
	movss xmm4, dword ptr [rbp + 72]
	movss xmm5, dword ptr [rbp + 64]
	movss xmm6, dword ptr [rbp + 56]
	movss xmm7, dword ptr [rbp + 48]
	mov rdi, qword ptr [r9]
	mov rsi, qword ptr [r9 + 8]
	movss xmm8, dword ptr [rip + int_16c6d0]
	xorps xmm2, xmm2
	cmpltss xmm2, xmm7
	mulss xmm7, xmm8
	andps xmm7, xmm2
	andnps xmm2, xmm8
	orps xmm2, xmm7
	lea rdx, [rbp - 192]
	movss dword ptr [rdx], xmm6
	movss dword ptr [rdx + 4], xmm5
	movss dword ptr [rdx + 8], xmm4
	movss dword ptr [rdx + 12], xmm1
	movaps xmm1, xmm3
	call inside_94278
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
	.size draw_vise_text, . - draw_vise_text
.endif

// Measures a text at a given size for a plugin.
.ifndef FROM_C_measure_vise_text_sized
	.section .text.measure_vise_text_sized,"ax",@progbits
	.globl measure_vise_text_sized
	.type measure_vise_text_sized,@function
measure_vise_text_sized:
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
	mov rcx, qword ptr [rbp + 48]
	mov rdi, qword ptr [rdx]
	mov rsi, qword ptr [rdx + 8]
	movss xmm1, dword ptr [rip + int_16c6d0]
	xorps xmm0, xmm0
	cmpltss xmm0, xmm2
	mulss xmm2, xmm1
	andps xmm2, xmm0
	andnps xmm0, xmm1
	orps xmm0, xmm2
	mov rdx, r9
	call measure_text_size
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
	.size measure_vise_text_sized, . - measure_vise_text_sized
.endif

// Plugin drawing function for a text given as a string view.
.ifndef FROM_C_draw_vise_text_string
	.section .text.draw_vise_text_string,"ax",@progbits
	.globl draw_vise_text_string
	.type draw_vise_text_string,@function
draw_vise_text_string:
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
	movaps xmm3, xmm2
	movaps xmm0, xmm1
	movss xmm2, dword ptr [rbp + 48]
	mov ecx, dword ptr [rbp + 96]
	movss xmm1, dword ptr [rbp + 88]
	movss xmm4, dword ptr [rbp + 80]
	movss xmm5, dword ptr [rbp + 72]
	movss xmm6, dword ptr [rbp + 64]
	mov rdi, qword ptr [r9]
	mov rsi, qword ptr [r9 + 8]
	lea rdx, [rbp - 192]
	movss dword ptr [rdx], xmm6
	movss dword ptr [rdx + 4], xmm5
	movss dword ptr [rdx + 8], xmm4
	movss dword ptr [rdx + 12], xmm1
	movaps xmm1, xmm3
	call inside_94278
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
	.size draw_vise_text_string, . - draw_vise_text_string
.endif

// Measures a text for a plugin.
.ifndef FROM_C_measure_vise_text
	.section .text.measure_vise_text,"ax",@progbits
	.globl measure_vise_text
	.type measure_vise_text,@function
measure_vise_text:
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
	movaps xmm0, xmm2
	mov rax, qword ptr [rbp + 48]
	mov rcx, qword ptr [rbp + 56]
	mov rdi, qword ptr [rdx]
	mov rsi, qword ptr [rdx + 8]
	mov rdx, rax
	call measure_text_size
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
	.size measure_vise_text, . - measure_vise_text
.endif

// Draws a round shape from 16 rectangles.
.ifndef FROM_C_draw_vise_circle
	.section .text.draw_vise_circle,"ax",@progbits
	.globl draw_vise_circle
	.type draw_vise_circle,@function
draw_vise_circle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 344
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
	movaps xmm6, xmm2
	movss xmm0, dword ptr [rbp + 80]
	movss xmm4, dword ptr [rbp + 72]
	movss xmm2, dword ptr [rbp + 64]
	movss xmm5, dword ptr [rbp + 56]
	insertps xmm5, xmm2, 16
	movss xmm8, dword ptr [rbp + 48]
	movaps xmmword ptr [rbp - 304], xmm5
	movaps xmm2, xmm5
	movaps xmm7, xmm4
	insertps xmm2, xmm4, 32
	insertps xmm2, xmm0, 48
	movaps xmmword ptr [rbp - 288], xmm6
	movaps xmmword ptr [rbp - 272], xmm1
	insertps xmm6, xmm1, 16
	movaps xmmword ptr [rbp - 256], xmm3
	insertps xmm6, xmm3, 32
	insertps xmm6, xmm8, 48
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm6, xmm1
	andps xmm2, xmm1
	movaps xmm4, xmmword ptr [rip + block_16b970]
	movaps xmm5, xmm2
	cmpeqps xmm5, xmm4
	cmpunordps xmm2, xmm4
	orps xmm2, xmm5
	movaps xmm5, xmm6
	cmpeqps xmm5, xmm4
	cmpunordps xmm6, xmm4
	orps xmm6, xmm5
	packssdw xmm6, xmm2
	pmovmskb eax, xmm6
	test eax, eax
	jne .L95d43
	movss xmm2, dword ptr [rbp + 88]
	movaps xmm4, xmm2
	andps xmm2, xmm1
	ucomiss xmm2, dword ptr [rip + int_16c7dc]
	je .L95d43
	movss xmm2, dword ptr [rbp + 96]
	movaps xmm3, xmm2
	andps xmm3, xmm1
	ucomiss xmm3, dword ptr [rip + int_16c7dc]
	je .L95d43
	movss xmm3, dword ptr [rbp + 104]
	andps xmm1, xmm3
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L95d43
	movaps xmm5, xmm3
	xorps xmm1, xmm1
	movss xmm3, dword ptr [rbp + 48]
	ucomiss xmm3, xmm1
	jbe .L95d43
	movaps xmm3, xmmword ptr [rbp - 256]
	ucomiss xmm3, xmm1
	jbe .L95d43
	movss xmm1, dword ptr [rbp + 112]
	movaps xmm3, xmmword ptr [rip + block_16bde0]
	andps xmm3, xmm1
	ucomiss xmm3, dword ptr [rip + int_16c7dc]
	je .L95d43
	mov r14d, dword ptr [rbp + 120]
	insertps xmm4, xmm2, 16
	subps xmm4, xmmword ptr [rbp - 304]
	movaps xmmword ptr [rbp - 368], xmm4
	insertps xmm5, xmm1, 16
	insertps xmm7, xmm0, 16
	movaps xmmword ptr [rbp - 384], xmm7
	subps xmm5, xmm7
	movaps xmmword ptr [rbp - 352], xmm5
	movaps xmm1, xmmword ptr [rbp - 288]
	movss xmm0, dword ptr [rbp + 48]
	addss xmm1, xmm0
	movaps xmmword ptr [rbp - 336], xmm1
	movaps xmm0, xmmword ptr [rbp - 272]
	addss xmm0, dword ptr [rbp - 256]
	movaps xmmword ptr [rbp - 320], xmm0
	xor r15d, r15d
	lea rbx, [rbp - 224]
.L95c29:
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r15d
	movss dword ptr [rbp - 228], xmm0
	inc r15d
	divss xmm0, dword ptr [rip + int_16c550]
	movsldup xmm0, xmm0
	movaps xmm1, xmmword ptr [rbp - 368]
	mulps xmm1, xmm0
	addps xmm1, xmmword ptr [rbp - 304]
	mulps xmm0, xmmword ptr [rbp - 352]
	addps xmm0, xmmword ptr [rbp - 384]
	movlhps xmm1, xmm0
	movups xmmword ptr [rbp - 224], xmm1
	mov rdi, rbx
	call pack_float_color
	movss xmm4, dword ptr [rbp - 228]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r15d
	movss xmm1, dword ptr [rip + int_16c8a8]
	mulss xmm4, xmm1
	mulss xmm0, xmm1
	cmp r14d, 1
	jne .L95ce3
	movaps xmm1, xmmword ptr [rbp - 272]
	movss dword ptr [rbp - 224], xmm1
	movss xmm2, dword ptr [rbp + 48]
	mulss xmm4, xmm2
	movaps xmm1, xmmword ptr [rbp - 288]
	addss xmm4, xmm1
	movss dword ptr [rbp - 220], xmm4
	movaps xmm3, xmmword ptr [rbp - 320]
	movss dword ptr [rbp - 216], xmm3
	mulss xmm0, xmm2
	addss xmm0, xmm1
	jmp .L95d27
.L95ce3:
	movaps xmm1, xmmword ptr [rbp - 256]
	mulss xmm4, xmm1
	movaps xmm3, xmmword ptr [rbp - 272]
	addss xmm4, xmm3
	movss dword ptr [rbp - 224], xmm4
	movaps xmm2, xmmword ptr [rbp - 288]
	movss dword ptr [rbp - 220], xmm2
	mulss xmm0, xmm1
	addss xmm0, xmm3
	movss dword ptr [rbp - 216], xmm0
	movaps xmm0, xmmword ptr [rbp - 336]
.L95d27:
	movss dword ptr [rbp - 212], xmm0
	mov rdi, rbx
	mov esi, eax
	call draw_clipped_rect
	cmp r15d, 16
	jne .L95c29
.L95d43:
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
	add rsp, 344
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_vise_circle, . - draw_vise_circle
.endif

// Takes one of 32 texture slots with a given size.
.ifndef FROM_C_reserve_vise_texture_slot
	.section .text.reserve_vise_texture_slot,"ax",@progbits
	.globl reserve_vise_texture_slot
	.type reserve_vise_texture_slot,@function
reserve_vise_texture_slot:
	push rbp
	mov rbp, rsp
	mov ecx, 4294963199
	lea r9d, [rdx + rcx]
	xor eax, eax
	cmp r9d, 4294963200
	jb .L95e1a
	add ecx, r8d
	cmp ecx, 4294963200
	jb .L95e1a
	mov al, byte ptr [rip + vise_byte_3af539]
	xor r9d, r9d
	lea rcx, [rip + vise_data_3af540]
.L95dc5:
	test al, 1
	jne .L95dd2
	mov dword ptr [r9 + rcx + 8], 4294967295
.L95dd2:
	add r9, 16
	cmp r9, 512
	jne .L95dc5
	mov byte ptr [rip + vise_byte_3af539], 1
	mov eax, 1
	xor r9d, r9d
.L95dee:
	cmp byte ptr [r9 + rcx + 12], 0
	je .L95e09
	add r9, 16
	inc eax
	cmp r9, 512
	jne .L95dee
	xor eax, eax
	jmp .L95e1a
.L95e09:
	mov dword ptr [r9 + rcx], edx
	mov dword ptr [r9 + rcx + 4], r8d
	mov word ptr [r9 + rcx + 12], 1
.L95e1a:
	pop rbp
	ret
	.size reserve_vise_texture_slot, . - reserve_vise_texture_slot
.endif

// Creates a texture from pixels or updates it.
.ifndef FROM_C_upload_vise_texture_pixels
	.section .text.upload_vise_texture_pixels,"ax",@progbits
	.globl upload_vise_texture_pixels
	.type upload_vise_texture_pixels,@function
upload_vise_texture_pixels:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 232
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
	mov r15, r9
	mov r12d, edx
	cmp byte ptr [rip + vise_byte_3af748], 0
	je .L960e8
.L95e87:
	cmp byte ptr [rip + vise_byte_3af758], 0
	je .L9610d
.L95e94:
	dec r12d
	xor ebx, ebx
	cmp r12d, 31
	ja .L96063
	mov r12d, r12d
	shl r12, 4
	lea r14, [rip + vise_data_3af540]
	lea r13, [r14 + r12]
	mov al, byte ptr [r12 + r14 + 12]
	xor ebx, ebx
	test al, al
	mov r9d, 0
	cmovne r9, r13
	test r8, r8
	je .L96063
	test al, al
	je .L96063
	mov ecx, dword ptr [rbp + 48]
	mov edi, dword ptr [r13]
	lea eax, [4*rdi]
	mov edx, eax
	test ecx, ecx
	je .L95ef7
	mov edx, ecx
	cmp eax, ecx
	ja .L96063
.L95ef7:
	mov r10d, edx
	mov ecx, dword ptr [r12 + r14 + 4]
	lea edx, [rcx - 1]
	mov qword ptr [rbp - 248], r10
	imul rdx, r10
	mov eax, eax
	add rax, rdx
	cmp rax, r15
	ja .L96063
	mov qword ptr [rbp - 232], r9
	mov qword ptr [rbp - 240], r8
	imul rdi, rcx
	shl rdi, 2
	call malloc
	test rax, rax
	je .L96063
	mov rdi, rax
	lea rax, [r12 + r14]
	add rax, 4
	mov r9d, dword ptr [rax]
	mov r8d, dword ptr [r13]
	test r9, r9
	je .L96026
	lea rax, [4*r8]
	xor ecx, ecx
	mov edx, 65535
	xor r10d, r10d
.L95f6c:
	test r8, r8
	je .L96017
	mov r11, r10
	imul r11, qword ptr [rbp - 248]
	add r11, qword ptr [rbp - 240]
	mov esi, ecx
	xor r15d, r15d
.L95f8c:
	mov r12d, r15d
	and r12d, -4
	movzx r13d, byte ptr [r11 + r12 + 3]
	movzx r14d, byte ptr [r11 + r12]
	imul r14d, r13d
	movzx ebx, byte ptr [r11 + r12 + 1]
	imul ebx, r13d
	movzx r12d, byte ptr [r11 + r12 + 2]
	imul r12d, r13d
	shl r13d, 24
	add r14d, 127
	and r14d, edx
	imul r14d, r14d, 32897
	shr r14d, 7
	and r14d, 33488896
	or r14d, r13d
	add ebx, 127
	and ebx, edx
	imul ebx, ebx, 32897
	shr ebx, 15
	and ebx, 130816
	add r12d, 127
	and r12d, edx
	imul r12d, r12d, 32897
	shr r12d, 23
	or r12d, ebx
	or r12d, r14d
	mov ebx, esi
	mov dword ptr [rdi + 4*rbx], r12d
	add r15, 4
	inc esi
	cmp rax, r15
	jne .L95f8c
.L96017:
	inc r10
	add ecx, r8d
	cmp r10, r9
	jne .L95f6c
.L96026:
	mov rsi, qword ptr [rbp - 232]
	mov ecx, dword ptr [rsi + 8]
	test ecx, ecx
	js .L960bb
	mov rdx, rdi
	call qword ptr [rip + vise_long_3af750]
	mov r14d, eax
	call free
	test r14d, r14d
	mov ebx, 0
	je .L96063
.L96053:
	mov rax, qword ptr [rbp - 232]
	mov byte ptr [rax + 13], 1
	mov ebx, 1
.L96063:
	mov eax, ebx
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
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L960bb:
	mov rcx, rdi
	mov edx, r8d
	mov r8d, r9d
	call qword ptr [rip + vise_long_3af740]
	mov r14d, eax
	mov dword ptr [rsi + 8], eax
	call free
	test r14d, r14d
	mov ebx, 0
	jns .L96053
	jmp .L96063
.L960e8:
	lea rdi, [rip + aCreatetexturef]
	mov rbx, r8
	call find_script_api_function
	mov r8, rbx
	mov qword ptr [rip + vise_long_3af740], rax
	mov byte ptr [rip + vise_byte_3af748], 1
	jmp .L95e87
.L9610d:
	lea rdi, [rip + aSettexturepixe]
	mov rbx, r8
	call find_script_api_function
	mov r8, rbx
	mov qword ptr [rip + vise_long_3af750], rax
	mov byte ptr [rip + vise_byte_3af758], 1
	jmp .L95e94
	dec edx
	cmp edx, 31
	ja inside_9620e
	mov eax, edx
	shl rax, 4
	lea rcx, [rip + vise_data_3af540]
	cmp byte ptr [rax + rcx + 12], 0
	je inside_9620e
	cmp byte ptr [rax + rcx + 13], 0
	je inside_9620e
	.size upload_vise_texture_pixels, . - upload_vise_texture_pixels
.endif

// Draws a texture held in a slot.
.ifndef FROM_C_draw_vise_texture
	.section .text.draw_vise_texture,"ax",@progbits
	.globl draw_vise_texture
	.type draw_vise_texture,@function
draw_vise_texture:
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
	movss xmm4, dword ptr [rbp + 88]
	movss xmm5, dword ptr [rbp + 56]
	movss xmm6, dword ptr [rbp + 48]
	mov edi, dword ptr [rax + rcx + 8]
	movaps xmm0, xmm2
	movaps xmm1, xmm3
	movaps xmm2, xmm6
	movaps xmm3, xmm5
	call draw_image_clipped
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
	.globl inside_9620e
inside_9620e:
	xor eax, eax
	ret
	.size draw_vise_texture, . - draw_vise_texture
.endif

// Frees a texture slot.
.ifndef FROM_C_release_vise_texture_slot
	.section .text.release_vise_texture_slot,"ax",@progbits
	.globl release_vise_texture_slot
	.type release_vise_texture_slot,@function
release_vise_texture_slot:
	push rbp
	mov rbp, rsp
	dec edx
	cmp edx, 31
	ja .L9623a
	mov eax, edx
	shl rax, 4
	lea rcx, [rip + vise_data_3af540]
	cmp byte ptr [rax + rcx + 12], 0
	je .L9623a
	add rax, rcx
	add rax, 12
	mov byte ptr [rax], 0
.L9623a:
	pop rbp
	ret
	.size release_vise_texture_slot, . - release_vise_texture_slot
.endif

// Returns zero.
.ifndef FROM_C_return_zero_draw_stub
	.section .text.return_zero_draw_stub,"ax",@progbits
	.globl return_zero_draw_stub
	.type return_zero_draw_stub,@function
return_zero_draw_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_draw_stub, . - return_zero_draw_stub
.endif

// Draws text using a chosen font size entry.
.ifndef FROM_C_draw_vise_text_with_font
	.section .text.draw_vise_text_with_font,"ax",@progbits
	.globl draw_vise_text_with_font
	.type draw_vise_text_with_font,@function
draw_vise_text_with_font:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	movss dword ptr [rbp - 200], xmm2
	movss dword ptr [rbp - 196], xmm1
	test r9, r9
	je .L9664d
	mov rdi, rbx
	call strlen
	mov rsi, rax
	jmp .L9664f
.L9664d:
	xor esi, esi
.L9664f:
	movss xmm0, dword ptr [rbp + 72]
	movss xmm1, dword ptr [rbp + 64]
	movss xmm3, dword ptr [rbp + 56]
	movss xmm4, dword ptr [rbp + 48]
	movsxd rax, dword ptr [rip + int_3a63c8]
	movss xmm2, dword ptr [rip + int_16c6d0]
	test rax, rax
	je .L9669a
	lea rcx, [rip + vise_data_3af780]
	mov eax, dword ptr [rcx + 4*rax - 4]
	dec eax
	cmp eax, dword ptr [rip + vise_int_3af7c0]
	jae .L9669a
	mov eax, eax
	lea rcx, [rip + vise_data_3af7d0]
	movss xmm2, dword ptr [rcx + 4*rax]
.L9669a:
	lea rdx, [rbp - 216]
	movss dword ptr [rdx], xmm4
	movss dword ptr [rdx + 4], xmm3
	movss dword ptr [rdx + 8], xmm1
	movss dword ptr [rdx + 12], xmm0
	movss xmm0, dword ptr [rbp - 196]
	movss xmm1, dword ptr [rbp - 200]
	mov rdi, rbx
	xor ecx, ecx
	call inside_94278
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size draw_vise_text_with_font, . - draw_vise_text_with_font
.endif

// Creates a texture from a file and draws it.
.ifndef FROM_C_draw_vise_image_file
	.section .text.draw_vise_image_file,"ax",@progbits
	.globl draw_vise_image_file
	.type draw_vise_image_file,@function
draw_vise_image_file:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 720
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
	movaps xmm6, xmm3
	movaps xmm7, xmm2
	mov rbx, rdx
	cmp byte ptr [rip + vise_byte_3af858], 0
	je .L968a7
.L96778:
	test rbx, rbx
	je .L9685b
	movss xmm8, dword ptr [rbp + 88]
	movss xmm9, dword ptr [rbp + 56]
	movss xmm10, dword ptr [rbp + 48]
	mov rcx, rbx
	call qword ptr [rip + vise_long_3af850]
	mov r14d, eax
	test eax, eax
	jns .L9683f
	mov rdi, rbx
	movss dword ptr [rbp - 200], xmm6
	movss dword ptr [rbp - 196], xmm7
	call strlen
	movss xmm10, dword ptr [rbp + 48]
	movss xmm9, dword ptr [rbp + 56]
	movss xmm8, dword ptr [rbp + 88]
	movss xmm7, dword ptr [rbp - 196]
	movss xmm6, dword ptr [rbp - 200]
	add rax, 9
	cmp rax, 512
	ja .L9683f
	movabs rax, 3419204568258601843
	lea r14, [rbp - 720]
	mov qword ptr [r14], rax
	mov byte ptr [r14 + 8], 0
	mov rdi, r14
	mov rsi, rbx
	call import_thunk_libc_2e8
	movss xmm10, dword ptr [rbp + 48]
	movss xmm9, dword ptr [rbp + 56]
	movss xmm8, dword ptr [rbp + 88]
	movss xmm7, dword ptr [rbp - 196]
	movss xmm6, dword ptr [rbp - 200]
	mov rcx, r14
	call qword ptr [rip + vise_long_3af850]
	mov r14d, eax
.L9683f:
	mov edi, r14d
	movaps xmm0, xmm7
	movaps xmm1, xmm6
	movaps xmm2, xmm10
	movaps xmm3, xmm9
	movaps xmm4, xmm8
	call draw_image_clipped
	jmp .L9685d
.L9685b:
	xor eax, eax
.L9685d:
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
	add rsp, 720
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.L968a7:
	lea rdi, [rip + aCreatetexture]
	movss dword ptr [rbp - 200], xmm6
	movss dword ptr [rbp - 196], xmm7
	call find_script_api_function
	movss xmm7, dword ptr [rbp - 196]
	movss xmm6, dword ptr [rbp - 200]
	mov qword ptr [rip + vise_long_3af850], rax
	mov byte ptr [rip + vise_byte_3af858], 1
	jmp .L96778
	.size draw_vise_image_file, . - draw_vise_image_file
.endif

// Adds a font size to a list of up to 32.
.ifndef FROM_C_add_vise_font
	.section .text.add_vise_font,"ax",@progbits
	.globl add_vise_font
	.type add_vise_font,@function
add_vise_font:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdx, rdx
	je .L96986
	movd ecx, xmm2
	test ecx, ecx
	sets dl
	mov r8d, ecx
	and r8d, 2147483647
	add r8d, 4286578688
	cmp r8d, 2130706432
	setae r8b
	or r8b, dl
	dec ecx
	cmp ecx, 8388607
	setae cl
	test cl, r8b
	jne .L96986
	movsxd rcx, dword ptr [rip + vise_int_3af7c0]
	test rcx, rcx
	jle .L96971
	mov edx, ecx
	lea r8, [4*rdx]
	mov eax, 1
	xor r9d, r9d
	lea r10, [rip + vise_data_3af7d0]
.L96952:
	movss xmm0, dword ptr [r9 + r10]
	ucomiss xmm0, xmm2
	jne .L9695f
	jnp .L96986
.L9695f:
	inc eax
	add r9, 4
	cmp r8, r9
	jne .L96952
	xor eax, eax
	cmp edx, 32
	je .L96986
.L96971:
	lea eax, [rcx + 1]
	mov dword ptr [rip + vise_int_3af7c0], eax
	lea rdx, [rip + vise_data_3af7d0]
	movss dword ptr [rdx + 4*rcx], xmm2
.L96986:
	pop rbp
	ret
	.size add_vise_font, . - add_vise_font
.endif

// Pushes a font on the font stack.
.ifndef FROM_C_push_vise_font
	.section .text.push_vise_font,"ax",@progbits
	.globl push_vise_font
	.type push_vise_font,@function
push_vise_font:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test edx, edx
	je .L969bf
	cmp dword ptr [rip + vise_int_3af7c0], edx
	jb .L969bf
	mov ecx, dword ptr [rip + int_3a63c8]
	cmp ecx, 16
	je .L969bf
	movsxd rax, ecx
	inc ecx
	mov dword ptr [rip + int_3a63c8], ecx
	lea rcx, [rip + vise_data_3af780]
	mov dword ptr [rcx + 4*rax], edx
	mov eax, 1
.L969bf:
	pop rbp
	ret
	.size push_vise_font, . - push_vise_font
.endif

// Pops the font stack.
.ifndef FROM_C_pop_vise_font
	.section .text.pop_vise_font,"ax",@progbits
	.globl pop_vise_font
	.type pop_vise_font,@function
pop_vise_font:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + int_3a63c8]
	test eax, eax
	je .L969d7
	dec eax
	mov dword ptr [rip + int_3a63c8], eax
.L969d7:
	pop rbp
	ret
	.size pop_vise_font, . - pop_vise_font
.endif

// Measures text using a chosen or current font.
.ifndef FROM_C_measure_vise_text_with_font
	.section .text.measure_vise_text_with_font,"ax",@progbits
	.globl measure_vise_text_with_font
	.type measure_vise_text_with_font,@function
measure_vise_text_with_font:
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
	mov rbx, r9
	mov r15d, r8d
	mov r14, rdx
	test rdx, rdx
	je .L96a45
	mov rdi, r14
	call strlen
	mov rsi, rax
	jmp .L96a47
.L96a45:
	xor esi, esi
.L96a47:
	mov rcx, qword ptr [rbp + 48]
	test r15d, r15d
	je .L96a66
	dec r15d
	cmp r15d, dword ptr [rip + vise_int_3af7c0]
	jb .L96a92
	movss xmm0, dword ptr [rip + int_16c6d0]
	jmp .L96aa1
.L96a66:
	movsxd rax, dword ptr [rip + int_3a63c8]
	movss xmm0, dword ptr [rip + int_16c6d0]
	test rax, rax
	je .L96aa1
	lea rdx, [rip + vise_data_3af780]
	mov r15d, dword ptr [rdx + 4*rax - 4]
	dec r15d
	cmp r15d, dword ptr [rip + vise_int_3af7c0]
	jae .L96aa1
.L96a92:
	mov eax, r15d
	lea rdx, [rip + vise_data_3af7d0]
	movss xmm0, dword ptr [rdx + 4*rax]
.L96aa1:
	mov rdi, r14
	mov rdx, rbx
	call measure_text_size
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
	.size measure_vise_text_with_font, . - measure_vise_text_with_font
.endif

// Draws text with the pushed font size.
.ifndef FROM_C_draw_vise_text_current_font
	.section .text.draw_vise_text_current_font,"ax",@progbits
	.globl draw_vise_text_current_font
	.type draw_vise_text_current_font,@function
draw_vise_text_current_font:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 192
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
	movaps xmm5, xmm2
	movaps xmm0, xmm1
	mov r14d, dword ptr [rbp + 80]
	test r9, r9
	je .L96b86
	mov rdi, rbx
	movss dword ptr [rbp - 200], xmm5
	movss dword ptr [rbp - 196], xmm0
	call strlen
	movss xmm0, dword ptr [rbp - 196]
	movss xmm5, dword ptr [rbp - 200]
	mov rsi, rax
	jmp .L96b88
.L96b86:
	xor esi, esi
.L96b88:
	movss xmm6, dword ptr [rbp + 72]
	movss xmm1, dword ptr [rbp + 64]
	movss xmm3, dword ptr [rbp + 56]
	movss xmm4, dword ptr [rbp + 48]
	test r14d, r14d
	je .L96bb7
	dec r14d
	cmp r14d, dword ptr [rip + vise_int_3af7c0]
	jb .L96be3
	movss xmm2, dword ptr [rip + int_16c6d0]
	jmp .L96bf2
.L96bb7:
	movsxd rax, dword ptr [rip + int_3a63c8]
	movss xmm2, dword ptr [rip + int_16c6d0]
	test rax, rax
	je .L96bf2
	lea rcx, [rip + vise_data_3af780]
	mov r14d, dword ptr [rcx + 4*rax - 4]
	dec r14d
	cmp r14d, dword ptr [rip + vise_int_3af7c0]
	jae .L96bf2
.L96be3:
	mov eax, r14d
	lea rcx, [rip + vise_data_3af7d0]
	movss xmm2, dword ptr [rcx + 4*rax]
.L96bf2:
	lea rdx, [rbp - 216]
	movss dword ptr [rdx], xmm4
	movss dword ptr [rdx + 4], xmm3
	movss dword ptr [rdx + 8], xmm1
	movss dword ptr [rdx + 12], xmm6
	movaps xmm1, xmm5
	mov rdi, rbx
	xor ecx, ecx
	call inside_94278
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
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size draw_vise_text_current_font, . - draw_vise_text_current_font
.endif

// Returns screen width and height.
.ifndef FROM_C_get_vise_screen_size
	.section .text.get_vise_screen_size,"ax",@progbits
	.globl get_vise_screen_size
	.type get_vise_screen_size,@function
get_vise_screen_size:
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
	mov rbx, r8
	mov r14, rdx
	lea rdi, [rip + int_1ed278]
	lea rsi, [rip + int_1ed27c]
	call get_screen_size_floats
	test r14, r14
	je .L96cda
	movss xmm0, dword ptr [rip + int_1ed278]
	movss dword ptr [r14], xmm0
.L96cda:
	test rbx, rbx
	je .L96ceb
	movss xmm0, dword ptr [rip + int_1ed27c]
	movss dword ptr [rbx], xmm0
.L96ceb:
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
	.size get_vise_screen_size, . - get_vise_screen_size
.endif

// Returns zero.
.ifndef FROM_C_return_zero_font_stub
	.section .text.return_zero_font_stub,"ax",@progbits
	.globl return_zero_font_stub
	.type return_zero_font_stub,@function
return_zero_font_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_font_stub, . - return_zero_font_stub
.endif

// Unsure: another plugin text drawing function with extra options.
.ifndef FROM_C_draw_vise_text_aligned
	.section .text.draw_vise_text_aligned,"ax",@progbits
	.globl draw_vise_text_aligned
	.type draw_vise_text_aligned,@function
draw_vise_text_aligned:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 192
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
	mov r14, r9
	movaps xmm3, xmm2
	movaps xmm0, xmm1
	mov ebx, dword ptr [rbp + 96]
	movss xmm1, dword ptr [rbp + 88]
	movss xmm4, dword ptr [rbp + 80]
	movss xmm5, dword ptr [rbp + 72]
	movss xmm6, dword ptr [rbp + 64]
	movss xmm2, dword ptr [rbp + 48]
	test r9, r9
	je .L96df9
	mov rdi, r14
	movss dword ptr [rbp - 200], xmm3
	movss dword ptr [rbp - 196], xmm0
	call strlen
	movss xmm6, dword ptr [rbp + 64]
	movss xmm5, dword ptr [rbp + 72]
	movss xmm4, dword ptr [rbp + 80]
	movss xmm1, dword ptr [rbp + 88]
	movss xmm2, dword ptr [rbp + 48]
	movss xmm0, dword ptr [rbp - 196]
	movss xmm3, dword ptr [rbp - 200]
	mov rsi, rax
	jmp .L96dfb
.L96df9:
	xor esi, esi
.L96dfb:
	lea rdx, [rbp - 216]
	movss dword ptr [rdx], xmm6
	movss dword ptr [rdx + 4], xmm5
	movss dword ptr [rdx + 8], xmm4
	movss dword ptr [rdx + 12], xmm1
	movaps xmm1, xmm3
	mov rdi, r14
	mov ecx, ebx
	call inside_94278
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
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size draw_vise_text_aligned, . - draw_vise_text_aligned
.endif

// Measures a string given with its end.
.ifndef FROM_C_measure_vise_text_range
	.section .text.measure_vise_text_range,"ax",@progbits
	.globl measure_vise_text_range
	.type measure_vise_text_range,@function
measure_vise_text_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	movaps xmm0, xmm2
	mov r15, rdx
	mov rbx, qword ptr [rbp + 56]
	mov r14, qword ptr [rbp + 48]
	test rdx, rdx
	je .L96eed
	mov rdi, r15
	movss dword ptr [rbp - 212], xmm0
	call strlen
	movss xmm0, dword ptr [rbp - 212]
	mov rsi, rax
	jmp .L96eef
.L96eed:
	xor esi, esi
.L96eef:
	mov rdi, r15
	mov rdx, r14
	mov rcx, rbx
	call measure_text_size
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size measure_vise_text_range, . - measure_vise_text_range
.endif

// Returns the VISE function table, building it once.
.ifndef FROM_C_get_vise_api_table
	.section .text.get_vise_api_table,"ax",@progbits
	.globl get_vise_api_table
	.type get_vise_api_table,@function
get_vise_api_table:
	cmp dword ptr [rip + vise_int_3af860], 0
	jne inside_97338
	.size get_vise_api_table, . - get_vise_api_table
.endif

// Fills the table of functions offered to VISE plugins.
.ifndef FROM_C_build_vise_api_table
	.section .text.build_vise_api_table,"ax",@progbits
	.globl build_vise_api_table
	.type build_vise_api_table,@function
build_vise_api_table:
	push rbp
	mov rbp, rsp
	sub rsp, 928
	lea rdi, [rbp - 912]
	mov edx, 904
	xor esi, esi
	call memset
	mov eax, 3
	lea rcx, [rip + return_three_vise_stub]
	movq xmm0, rcx
	pshufd xmm0, xmm0, 68
.L96f8d:
	movdqu xmmword ptr [rbp + 8*rax - 920], xmm0
	add rax, 2
	cmp rax, 115
	jne .L96f8d
	movabs rax, 4294968216
	lea rsi, [rbp - 920]
	mov qword ptr [rsi], rax
	mov dword ptr [rsi + 8], 1
	lea rax, [rip + vise_data_3afbf8]
	mov qword ptr [rsi + 16], rax
	lea rax, [rip + get_vise_hud_status]
	mov qword ptr [rsi + 24], rax
	lea rax, [rip + show_vise_hud_message]
	mov qword ptr [rsi + 32], rax
	lea rax, [rip + remove_vise_hud_message]
	mov qword ptr [rsi + 40], rax
	lea rax, [rip + show_vise_hud_by_kind]
	mov qword ptr [rsi + 48], rax
	lea rax, [rip + get_vise_prompt_result]
	mov qword ptr [rsi + 56], rax
	lea rax, [rip + add_vise_default_prompt]
	mov qword ptr [rsi + 64], rax
	lea rax, [rip + add_vise_prompt]
	mov qword ptr [rsi + 688], rax
	lea rax, [rip + is_vise_prompt_pressed]
	mov qword ptr [rsi + 72], rax
	lea rax, [rip + is_vise_prompt_shown]
	mov qword ptr [rsi + 696], rax
	lea rax, [rip + delete_vise_prompt]
	mov qword ptr [rsi + 80], rax
	lea rax, [rip + create_vise_prompt_group]
	mov qword ptr [rsi + 88], rax
	lea rax, [rip + get_vise_group_pressed]
	mov qword ptr [rsi + 96], rax
	lea rax, [rip + delete_vise_prompt_group]
	mov qword ptr [rsi + 104], rax
	lea rax, [rip + create_vise_hud_page]
	mov qword ptr [rsi + 112], rax
	lea rax, [rip + close_vise_hud_page]
	mov qword ptr [rsi + 120], rax
	lea rax, [rip + update_vise_hud_page]
	mov qword ptr [rsi + 128], rax
	lea rax, [rip + set_vise_page_content]
	mov qword ptr [rsi + 456], rax
	lea rax, [rip + get_vise_page_result_if_set]
	mov qword ptr [rsi + 136], rax
	lea rax, [rip + add_vise_pause_row]
	mov qword ptr [rsi + 200], rax
	lea rax, [rip + remove_vise_pause_row]
	mov qword ptr [rsi + 208], rax
	lea rax, [rip + create_vise_menu]
	mov qword ptr [rsi + 216], rax
	lea rax, [rip + destroy_vise_menu]
	mov qword ptr [rsi + 224], rax
	lea rcx, [rip + add_vise_item_thunk]
	mov qword ptr [rsi + 232], rcx
	lea rcx, [rip + add_vise_menu_action]
	mov qword ptr [rsi + 248], rcx
	mov qword ptr [rsi + 240], rax
	lea rcx, [rip + check_vise_item_output]
	mov qword ptr [rsi + 256], rcx
	lea rcx, [rip + find_vise_menu_by_title]
	mov qword ptr [rsi + 792], rcx
	mov qword ptr [rsi + 800], rax
	lea rax, [rip + add_vise_submenu]
	mov qword ptr [rsi + 808], rax
	lea rax, [rip + set_vise_menu_subtitle]
	mov qword ptr [rsi + 816], rax
	lea rax, [rip + add_vise_menu_item]
	mov qword ptr [rsi + 824], rax
	lea rax, [rip + set_vise_item_value]
	mov qword ptr [rsi + 832], rax
	lea rax, [rip + set_vise_item_number]
	mov qword ptr [rsi + 840], rax
	lea rax, [rip + set_vise_item_range]
	mov qword ptr [rsi + 848], rax
	lea rax, [rip + get_vise_item_value]
	mov qword ptr [rsi + 856], rax
	lea rax, [rip + set_vise_item_text]
	mov qword ptr [rsi + 880], rax
	lea rax, [rip + open_vise_menu]
	mov qword ptr [rsi + 864], rax
	lea rax, [rip + is_vise_menu_open]
	mov qword ptr [rsi + 872], rax
	lea rax, [rip + get_vise_selected_row]
	mov qword ptr [rsi + 888], rax
	lea rax, [rip + switch_vise_submenu]
	mov qword ptr [rsi + 896], rax
	lea rax, [rip + add_vise_radio_station]
	mov qword ptr [rsi + 264], rax
	lea rax, [rip + remove_vise_radio_station]
	mov qword ptr [rsi + 272], rax
	lea rax, [rip + set_vise_station_icon]
	mov qword ptr [rsi + 280], rax
	lea rax, [rip + load_vise_ui_image]
	mov qword ptr [rsi + 288], rax
	lea rax, [rip + set_vise_image_pixels]
	mov qword ptr [rsi + 592], rax
	lea rax, [rip + find_vise_image]
	mov qword ptr [rsi + 296], rax
	lea rax, [rip + check_vise_name_nonempty]
	mov qword ptr [rsi + 704], rax
	lea rax, [rip + get_vise_image_name]
	mov qword ptr [rsi + 712], rax
	lea rax, [rip + open_vise_phone_screen_if_set]
	mov qword ptr [rsi + 336], rax
	lea rax, [rip + add_vise_phone_app]
	mov qword ptr [rsi + 144], rax
	lea rax, [rip + remove_vise_phone_app]
	mov qword ptr [rsi + 152], rax
	lea rax, [rip + take_vise_phone_app_press]
	mov qword ptr [rsi + 384], rax
	lea rax, [rip + set_vise_phone_app_badge]
	mov qword ptr [rsi + 760], rax
	lea rax, [rip + check_vise_layout_outputs]
	mov qword ptr [rsi + 344], rax
	lea rax, [rip + check_vise_layout_values]
	mov qword ptr [rsi + 352], rax
	lea rax, [rip + subscribe_vise_game_event]
	mov qword ptr [rsi + 464], rax
	lea rax, [rip + release_vise_game_event]
	mov qword ptr [rsi + 472], rax
	lea rax, [rip + add_vise_text_label]
	mov qword ptr [rsi + 616], rax
	lea rax, [rip + set_vise_text_label]
	mov qword ptr [rsi + 720], rax
	lea rax, [rip + remove_vise_text_label]
	mov qword ptr [rsi + 624], rax
	lea rax, [rip + get_vise_game_flag]
	mov qword ptr [rsi + 392], rax
	lea rax, [rip + get_vise_time_if_set]
	mov qword ptr [rsi + 912], rax
	lea rax, [rip + refuse_vise_save_data]
	mov qword ptr [rsi + 416], rax
	lea rax, [rip + refuse_vise_save_again]
	mov qword ptr [rsi + 424], rax
	lea rax, [rip + refuse_vise_save_read]
	mov qword ptr [rsi + 752], rax
	lea rdi, [rip + vise_int_3af860]
	mov edx, 920
	call memcpy_import
	add rsp, 928
	pop rbp
	.globl inside_97338
inside_97338:
	lea rax, [rip + vise_int_3af860]
	ret
	.size build_vise_api_table, . - build_vise_api_table
.endif

// Checks a pointer and size, then writes a capped size.
.ifndef FROM_C_write_capped_size
	.section .text.write_capped_size,"ax",@progbits
	.globl write_capped_size
	.type write_capped_size,@function
write_capped_size:
	xor eax, eax
	test rdi, rdi
	.byte 0x74,0x2d
	cmp esi, 4
	.byte 0x72,0x28
	.size write_capped_size, . - write_capped_size
.endif

// Returns three.
.ifndef FROM_C_return_three_vise_stub
	.section .text.return_three_vise_stub,"ax",@progbits
	.globl return_three_vise_stub
	.type return_three_vise_stub,@function
return_three_vise_stub:
	push rbp
	mov rbp, rsp
	mov eax, 3
	pop rbp
	ret
	.size return_three_vise_stub, . - return_three_vise_stub
.endif

// Returns a text saying which HUD features are ready.
.ifndef FROM_C_get_vise_hud_status
	.section .text.get_vise_hud_status,"ax",@progbits
	.globl get_vise_hud_status
	.type get_vise_hud_status,@function
get_vise_hud_status:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .L97397
	lea rax, [rip + aHudReadyPrompt]
	mov qword ptr [rdx], rax
	xor eax, eax
	jmp .L9739c
.L97397:
	mov eax, 1
.L9739c:
	pop rbp
	ret
	.size get_vise_hud_status, . - get_vise_hud_status
.endif

// Shows a hint, notice or prompt group by kind.
.ifndef FROM_C_show_vise_hud_message
	.section .text.show_vise_hud_message,"ax",@progbits
	.globl show_vise_hud_message
	.type show_vise_hud_message,@function
show_vise_hud_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	mov r15, r9
	mov r12, r8
	mov ebx, edx
	cmp byte ptr [rip + vise_byte_3afc08], 0
	je .L97605
.L9740b:
	cmp byte ptr [rip + vise_byte_3afc18], 0
	je .L97624
.L97418:
	mov r13d, 1
	cmp ebx, 5
	ja .L975ac
	mov r14, qword ptr [rbp + 80]
	test r14, r14
	je .L975ac
	mov rdi, r12
	mov esi, 1
	call is_valid_optional_text
	test al, al
	je .L975ac
	mov rdi, r15
	mov esi, 1
	call is_valid_optional_text
	movss xmm0, dword ptr [rip + int_16c768]
	movss xmm1, dword ptr [rbp + 56]
	movss dword ptr [rbp - 228], xmm1
	ucomiss xmm0, dword ptr [rbp + 56]
	jb .L975ac
	test al, al
	je .L975ac
	mov esi, dword ptr [rbp + 72]
	mov rdi, qword ptr [rbp + 64]
	cmp ebx, 5
	jne .L97497
	call check_label_array_arguments
	test al, al
	jne .L9749f
	jmp .L975ac
.L97497:
	test esi, esi
	jne .L975ac
.L9749f:
	mov r13d, 7
	call is_on_script_thread
	test al, al
	je .L975ac
	mov dword ptr [r14], 0
	test r12, r12
	je .L974c8
	cmp byte ptr [r12], 0
	setne al
	jmp .L974ca
.L974c8:
	xor eax, eax
.L974ca:
	test r15, r15
	je .L974d8
	cmp byte ptr [r15], 0
	setne dl
	jmp .L974da
.L974d8:
	xor edx, edx
.L974da:
	mov ecx, eax
	or cl, dl
	mov r13d, 1
	cmp cl, 1
	jne .L975ac
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp + 56]
	ucomiss xmm1, xmm0
	ja .L97511
	mov ecx, ebx
	lea r8, [rip + vise_data_1bb390]
	movss xmm0, dword ptr [r8 + 4*rcx]
	movss dword ptr [rbp - 228], xmm0
.L97511:
	cmp ebx, 1
	ja .L97542
	and al, dl
	jne .L97542
	test ebx, ebx
	mov eax, 4
	mov ecx, 11
	cmove ecx, eax
	test dl, dl
	cmovne r12, r15
	mov rdx, r12
	movss xmm2, dword ptr [rbp - 228]
	call qword ptr [rip + vise_long_3afc10]
	jmp .L9755f
.L97542:
	xor ecx, ecx
	test dl, dl
	cmovne rcx, r12
	cmove r15, r12
	mov rdx, r15
	movss xmm2, dword ptr [rbp - 228]
	call qword ptr [rip + vise_long_3afc00]
.L9755f:
	mov r15d, eax
	test eax, eax
	je .L97581
	cmp ebx, 5
	jne .L97589
	xor edi, edi
	mov rsi, qword ptr [rbp + 64]
	mov edx, dword ptr [rbp + 72]
	mov ecx, r15d
	mov r8, r14
	call create_prompt_group
	jmp .L975af
.L97581:
	mov r13d, 5
	jmp .L975ac
.L97589:
	cmp ebx, 4
	je .L97593
	cmp ebx, 2
	jne .L975a6
.L97593:
	mov rdi, qword ptr [rbp + 48]
	call get_vise_image_texture
	mov edi, r15d
	mov esi, eax
	call set_hud_message_result
.L975a6:
	mov dword ptr [r14], r15d
	xor r13d, r13d
.L975ac:
	mov eax, r13d
.L975af:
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L97605:
	lea rdi, [rip + aHudhint]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3afc00], rax
	mov byte ptr [rip + vise_byte_3afc08], 1
	jmp .L9740b
.L97624:
	lea rdi, [rip + aHudnotice]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3afc10], rax
	mov byte ptr [rip + vise_byte_3afc18], 1
	jmp .L97418
	.size show_vise_hud_message, . - show_vise_hud_message
.endif

// Removes a prompt group or HUD message by id.
.ifndef FROM_C_remove_vise_hud_message
	.section .text.remove_vise_hud_message,"ax",@progbits
	.globl remove_vise_hud_message
	.type remove_vise_hud_message,@function
remove_vise_hud_message:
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
	test edx, edx
	je .L976d5
	mov ebx, edx
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L976e8
	xor eax, eax
	lea rdi, [rip + vise_data_3afc30]
.L976ad:
	cmp dword ptr [rax + rdi], ebx
	je .L976dd
	add rax, 32
	cmp rax, 256
	jne .L976ad
	mov edi, ebx
	call remove_hud_message_by_id
	xor ecx, ecx
	test al, al
	mov r14d, 6
	cmovne r14d, ecx
	jmp .L976e8
.L976d5:
	mov r14d, 1
	jmp .L976e8
.L976dd:
	add rdi, rax
	call destroy_prompt_group
	xor r14d, r14d
.L976e8:
	mov eax, r14d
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
	.size remove_vise_hud_message, . - remove_vise_hud_message
.endif

// Maps a HUD message kind and passes it on.
.ifndef FROM_C_show_vise_hud_by_kind
	.section .text.show_vise_hud_by_kind,"ax",@progbits
	.globl show_vise_hud_by_kind
	.type show_vise_hud_by_kind,@function
show_vise_hud_by_kind:
	push rbp
	mov rbp, rsp
	mov eax, 1
	cmp edx, 13
	ja .L9776b
	cmp edx, 2
	je .L9776b
	mov ecx, edx
	mov eax, 3
	mov edx, 9764
	bt rdx, rcx
	jb .L9776b
	lea rax, [rip + vise_data_1bb3a8]
	movsx edx, byte ptr [rcx + rax]
	pop rbp
	jmp show_vise_hud_message
.L9776b:
	pop rbp
	ret
	.size show_vise_hud_by_kind, . - show_vise_hud_by_kind
.endif

// Returns which prompt of a group was pressed.
.ifndef FROM_C_get_vise_prompt_result
	.section .text.get_vise_prompt_result,"ax",@progbits
	.globl get_vise_prompt_result
	.type get_vise_prompt_result,@function
get_vise_prompt_result:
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
	mov r15d, 1
	test edx, edx
	je .L97824
	mov rbx, r8
	test r8, r8
	je .L97824
	mov r14d, edx
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L97824
	xor eax, eax
	lea rdi, [rip + vise_data_3afc30]
.L977eb:
	cmp dword ptr [rax + rdi], r14d
	je .L97817
	add rax, 32
	cmp rax, 256
	jne .L977eb
	mov dword ptr [rbx], 0
	mov edi, r14d
	call is_hud_message_present
	mov r15d, 6
	test al, al
	jne .L97821
	jmp .L97824
.L97817:
	add rdi, rax
	call get_group_pressed_index
	mov dword ptr [rbx], eax
.L97821:
	xor r15d, r15d
.L97824:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size get_vise_prompt_result, . - get_vise_prompt_result
.endif

// Creates a prompt with a fixed code.
.ifndef FROM_C_add_vise_default_prompt
	.section .text.add_vise_default_prompt,"ax",@progbits
	.globl add_vise_default_prompt
	.type add_vise_default_prompt,@function
add_vise_default_prompt:
	push rbp
	mov rbp, rsp
	mov r9, r8
	mov r8d, 1367437629
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size add_vise_default_prompt, . - add_vise_default_prompt
.endif

// Creates a button prompt with hudPromptFor.
.ifndef FROM_C_add_vise_prompt
	.section .text.add_vise_prompt,"ax",@progbits
	.globl add_vise_prompt
	.type add_vise_prompt,@function
add_vise_prompt:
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
	mov rbx, r9
	mov r14d, r8d
	mov r15, rdx
	cmp byte ptr [rip + vise_byte_3b4578], 0
	je .L979b3
.L978f2:
	mov r12d, 1
	test rbx, rbx
	je .L9795f
	mov rdi, r15
	xor esi, esi
	call is_valid_optional_text
	test r14d, r14d
	je .L9795f
	test al, al
	je .L9795f
	mov r12d, 7
	call is_on_script_thread
	test al, al
	je .L9795f
	xor eax, eax
	lea rcx, [rip + vise_data_16c260]
.L97928:
	cmp dword ptr [rax + rcx], r14d
	je .L97946
	add rax, 4
	cmp rax, 16
	jne .L97928
	mov dword ptr [rbx], 0
	mov r12d, 3
	jmp .L9795f
.L97946:
	mov rcx, r15
	mov edx, r14d
	call qword ptr [rip + vise_long_3b4570]
	mov dword ptr [rbx], eax
	xor ecx, ecx
	test eax, eax
	sete cl
	lea r12d, [rcx + 4*rcx]
.L9795f:
	mov eax, r12d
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
	ret
.L979b3:
	lea rdi, [rip + aHudpromptfor]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b4570], rax
	mov byte ptr [rip + vise_byte_3b4578], 1
	jmp .L978f2
	.size add_vise_prompt, . - add_vise_prompt
.endif

// Asks whether a prompt was pressed.
.ifndef FROM_C_is_vise_prompt_pressed
	.section .text.is_vise_prompt_pressed,"ax",@progbits
	.globl is_vise_prompt_pressed
	.type is_vise_prompt_pressed,@function
is_vise_prompt_pressed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	mov r14, r8
	mov ebx, edx
	cmp byte ptr [rip + vise_byte_3b4588], 0
	je .L97ad6
.L97a35:
	mov r15d, 1
	test ebx, ebx
	je .L97a84
	test r14, r14
	je .L97a84
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L97a84
	mov ecx, ebx
	call qword ptr [rip + vise_long_3b4580]
	mov dword ptr [r14], eax
	cmp byte ptr [rip + vise_byte_3b4598], 1
	jne .L97af5
	mov rax, qword ptr [rip + vise_long_3b4590]
.L97a72:
	mov ecx, ebx
	call rax
	xor ecx, ecx
	test eax, eax
	mov r15d, 6
	cmovne r15d, ecx
.L97a84:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
.L97ad6:
	lea rdi, [rip + aHudpromptpress]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b4580], rax
	mov byte ptr [rip + vise_byte_3b4588], 1
	jmp .L97a35
.L97af5:
	lea rdi, [rip + aHudpromptshown]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b4590], rax
	mov byte ptr [rip + vise_byte_3b4598], 1
	jmp .L97a72
	.size is_vise_prompt_pressed, . - is_vise_prompt_pressed
.endif

// Asks whether a prompt is shown.
.ifndef FROM_C_is_vise_prompt_shown
	.section .text.is_vise_prompt_shown,"ax",@progbits
	.globl is_vise_prompt_shown
	.type is_vise_prompt_shown,@function
is_vise_prompt_shown:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	mov r15d, 1
	test edx, edx
	je .L97ba3
	mov rbx, r8
	test r8, r8
	je .L97ba3
	mov r14d, edx
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L97ba3
	cmp byte ptr [rip + vise_byte_3b4598], 1
	jne .L97bf5
	mov rax, qword ptr [rip + vise_long_3b4590]
.L97b99:
	mov ecx, r14d
	call rax
	mov dword ptr [rbx], eax
	xor r15d, r15d
.L97ba3:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
.L97bf5:
	lea rdi, [rip + aHudpromptshown]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b4590], rax
	mov byte ptr [rip + vise_byte_3b4598], 1
	jmp .L97b99
	.size is_vise_prompt_shown, . - is_vise_prompt_shown
.endif

// Deletes a button prompt.
.ifndef FROM_C_delete_vise_prompt
	.section .text.delete_vise_prompt,"ax",@progbits
	.globl delete_vise_prompt
	.type delete_vise_prompt,@function
delete_vise_prompt:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 192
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
	mov ebx, edx
	cmp byte ptr [rip + vise_byte_3b45a8], 0
	je .L97d04
.L97c6c:
	test ebx, ebx
	je .L97cb1
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L97cb7
	cmp byte ptr [rip + vise_byte_3b4598], 1
	jne .L97d23
	mov rax, qword ptr [rip + vise_long_3b4590]
.L97c93:
	mov ecx, ebx
	call rax
	mov esi, eax
	mov ecx, ebx
	call qword ptr [rip + vise_long_3b45a0]
	xor eax, eax
	test esi, esi
	mov r14d, 6
	cmovne r14d, eax
	jmp .L97cb7
.L97cb1:
	mov r14d, 1
.L97cb7:
	mov eax, r14d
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
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.L97d04:
	lea rdi, [rip + aHudpromptdelet]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b45a0], rax
	mov byte ptr [rip + vise_byte_3b45a8], 1
	jmp .L97c6c
.L97d23:
	lea rdi, [rip + aHudpromptshown]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b4590], rax
	mov byte ptr [rip + vise_byte_3b4598], 1
	jmp .L97c93
	.size delete_vise_prompt, . - delete_vise_prompt
.endif

// Checks labels and creates a group of prompts.
.ifndef FROM_C_create_vise_prompt_group
	.section .text.create_vise_prompt_group,"ax",@progbits
	.globl create_vise_prompt_group
	.type create_vise_prompt_group,@function
create_vise_prompt_group:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 168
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
	mov r14, qword ptr [rbp + 48]
	test r14, r14
	je .L97dfb
	mov ebx, r9d
	mov r15, r8
	mov r12, rdx
	mov r13d, 1
	mov rdi, rdx
	mov esi, 1
	call is_valid_optional_text
	test al, al
	je .L97e01
	mov rdi, r15
	mov esi, ebx
	call check_label_array_arguments
	test al, al
	je .L97e01
	mov r13d, 7
	call is_on_script_thread
	test al, al
	je .L97e01
	mov dword ptr [r14], 0
	mov rdi, r12
	mov rsi, r15
	mov edx, ebx
	xor ecx, ecx
	mov r8, r14
	call create_prompt_group
	jmp .L97e04
.L97dfb:
	mov r13d, 1
.L97e01:
	mov eax, r13d
.L97e04:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_vise_prompt_group, . - create_vise_prompt_group
.endif

// Returns the pressed prompt number of a group.
.ifndef FROM_C_get_vise_group_pressed
	.section .text.get_vise_group_pressed,"ax",@progbits
	.globl get_vise_group_pressed
	.type get_vise_group_pressed,@function
get_vise_group_pressed:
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
	mov r15d, 1
	test edx, edx
	je .L97f01
	mov rbx, r8
	test r8, r8
	je .L97f01
	mov r14d, edx
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L97f01
	xor eax, eax
	lea rdi, [rip + vise_data_3afc30]
.L97ed8:
	cmp dword ptr [rax + rdi], r14d
	je .L97ef4
	add rax, 32
	cmp rax, 256
	jne .L97ed8
	mov r15d, 6
	xor eax, eax
	jmp .L97eff
.L97ef4:
	add rdi, rax
	call get_group_pressed_index
	xor r15d, r15d
.L97eff:
	mov dword ptr [rbx], eax
.L97f01:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size get_vise_group_pressed, . - get_vise_group_pressed
.endif

// Deletes a prompt group by id.
.ifndef FROM_C_delete_vise_prompt_group
	.section .text.delete_vise_prompt_group,"ax",@progbits
	.globl delete_vise_prompt_group
	.type delete_vise_prompt_group,@function
delete_vise_prompt_group:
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
	test edx, edx
	je .L97fd6
	mov ebx, edx
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L97fe9
	xor eax, eax
	lea rdi, [rip + vise_data_3afc30]
.L97fbd:
	cmp dword ptr [rax + rdi], ebx
	je .L97fde
	add rax, 32
	cmp rax, 256
	jne .L97fbd
	mov r14d, 6
	jmp .L97fe9
.L97fd6:
	mov r14d, 1
	jmp .L97fe9
.L97fde:
	add rdi, rax
	call destroy_prompt_group
	xor r14d, r14d
.L97fe9:
	mov eax, r14d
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
	.size delete_vise_prompt_group, . - delete_vise_prompt_group
.endif

// Joins lines into a page and shows it.
.ifndef FROM_C_create_vise_hud_page
	.section .text.create_vise_hud_page,"ax",@progbits
	.globl create_vise_hud_page
	.type create_vise_hud_page,@function
create_vise_hud_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 504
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
	mov r14d, 1
	cmp qword ptr [rbp + 72], 0
	je .L9816d
	mov r13, r9
	mov r15, r8
	mov rbx, rdx
	mov rdi, rdx
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L9816d
	mov r12d, dword ptr [rbp + 64]
	mov rdi, r15
	mov esi, 1
	call is_valid_optional_text
	cmp r12d, 6
	ja .L9816d
	cmp dword ptr [rbp + 56], 255
	ja .L9816d
	test al, al
	je .L9816d
	mov esi, dword ptr [rbp + 48]
	lea rdx, [rbp - 560]
	mov rdi, r13
	call join_page_lines
	test al, al
	mov r12, qword ptr [rbp + 72]
	je .L9816d
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L9816d
	test r15, r15
	je .L98129
	cmp byte ptr [r15], 0
	lea rsi, [rip + text_1583d9]
	cmovne rsi, r15
	jmp .L98130
.L98129:
	lea rsi, [rip + text_1583d9]
.L98130:
	xor r15d, r15d
	xor r13d, r13d
	cmp dword ptr [rbp + 48], 0
	sete r13b
	lea rdx, [rbp - 560]
	cmove rdx, r15
	mov rdi, rbx
	call open_mod_choice_list
	cdqe
	shl r13, 32
	or r13, rax
	xor ecx, ecx
	test eax, eax
	sete cl
	lea r14d, [rcx + 4*rcx]
	cmove r13, r15
	mov qword ptr [r12], r13
.L9816d:
	mov eax, r14d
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
	add rsp, 504
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_vise_hud_page, . - create_vise_hud_page
.endif

// Removes a shown page by id.
.ifndef FROM_C_close_vise_hud_page
	.section .text.close_vise_hud_page,"ax",@progbits
	.globl close_vise_hud_page
	.type close_vise_hud_page,@function
close_vise_hud_page:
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
	test rdx, rdx
	je .L9823e
	mov r14, rdx
	mov ebx, 7
	call is_on_script_thread
	test al, al
	je .L98243
	mov edi, r14d
	call has_choice_list
	xor ecx, ecx
	test al, al
	mov ebx, 6
	cmovne ebx, ecx
	jmp .L98243
.L9823e:
	mov ebx, 1
.L98243:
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size close_vise_hud_page, . - close_vise_hud_page
.endif

// Changes title and text of a shown page.
.ifndef FROM_C_update_vise_hud_page
	.section .text.update_vise_hud_page,"ax",@progbits
	.globl update_vise_hud_page
	.type update_vise_hud_page,@function
update_vise_hud_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	test rdx, rdx
	je .L9834c
	mov r14, r9
	mov r15, r8
	mov rbx, rdx
	mov r12d, 1
	mov rdi, r8
	mov esi, 1
	call is_valid_optional_text
	test al, al
	je .L98352
	mov rdi, r14
	mov esi, 1
	call is_valid_optional_text
	test al, al
	je .L98352
	mov r12d, 7
	call is_on_script_thread
	test al, al
	je .L98352
	xor esi, esi
	test r15, r15
	je .L98336
	cmp byte ptr [r15], 0
	cmovne rsi, r15
.L98336:
	test r14, r14
	je .L983a6
	cmp byte ptr [r14], 0
	lea rdx, [rip + text_1583d9]
	cmovne rdx, r14
	jmp .L983ad
.L9834c:
	mov r12d, 1
.L98352:
	mov eax, r12d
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L983a6:
	lea rdx, [rip + text_1583d9]
.L983ad:
	xor r14d, r14d
	mov edi, ebx
	xor ecx, ecx
	call update_choice_list_default
	test al, al
	mov r12d, 6
	cmovne r12d, r14d
	jmp .L98352
	.size update_vise_hud_page, . - update_vise_hud_page
.endif

// Updates a page's lines and buttons including Back.
.ifndef FROM_C_set_vise_page_content
	.section .text.set_vise_page_content,"ax",@progbits
	.globl set_vise_page_content
	.type set_vise_page_content,@function
set_vise_page_content:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 504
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
	test rdx, rdx
	je .L984a8
	mov r14, r9
	mov r12, r8
	mov rbx, rdx
	mov r13d, 1
	mov rdi, r8
	mov esi, 1
	call is_valid_optional_text
	test al, al
	je .L984ae
	mov rdi, r14
	mov esi, 1
	call is_valid_optional_text
	test al, al
	je .L984ae
	mov esi, dword ptr [rbp + 56]
	mov rdi, qword ptr [rbp + 48]
	lea r15, [rbp - 560]
	mov rdx, r15
	call join_page_lines
	test al, al
	je .L984ae
	mov r13d, 7
	call is_on_script_thread
	test al, al
	je .L984ae
	xor esi, esi
	test r12, r12
	je .L98492
	cmp byte ptr [r12], 0
	cmovne rsi, r12
.L98492:
	test r14, r14
	je .L98507
	cmp byte ptr [r14], 0
	lea rdx, [rip + text_1583d9]
	cmovne rdx, r14
	jmp .L9850e
.L984a8:
	mov r13d, 1
.L984ae:
	mov eax, r13d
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
	add rsp, 504
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L98507:
	lea rdx, [rip + text_1583d9]
.L9850e:
	cmp dword ptr [rbp + 56], 0
	lea rax, [rip + aBack]
	cmove r15, rax
	mov edi, ebx
	mov rcx, r15
	call update_choice_list_default
	xor ecx, ecx
	test al, al
	mov r13d, 6
	cmovne r13d, ecx
	jmp .L984ae
	.size set_vise_page_content, . - set_vise_page_content
.endif

// Reads a page result only when an output pointer is given.
.ifndef FROM_C_get_vise_page_result_if_set
	.section .text.get_vise_page_result_if_set,"ax",@progbits
	.globl get_vise_page_result_if_set
	.type get_vise_page_result_if_set,@function
get_vise_page_result_if_set:
	mov eax, 1
	test rdx, rdx
	je inside_9860c
	.size get_vise_page_result_if_set, . - get_vise_page_result_if_set
.endif

// Returns the selected button of a page.
.ifndef FROM_C_get_vise_page_result
	.section .text.get_vise_page_result,"ax",@progbits
	.globl get_vise_page_result
	.type get_vise_page_result,@function
get_vise_page_result:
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
	mov rbx, r8
	test r8, r8
	je .L985c3
	mov r14, rdx
	mov edi, r14d
	call take_choice_list_result
	xor ecx, ecx
	test eax, eax
	mov edx, 0
	cmovg edx, eax
	bt r14, 32
	cmovb edx, ecx
	mov dword ptr [rbx], edx
	sar eax, 31
	and eax, 6
.L985c3:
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
	.globl inside_9860c
inside_9860c:
	ret
	.size get_vise_page_result, . - get_vise_page_result
.endif

// Plugin function that adds a pause menu row.
.ifndef FROM_C_add_vise_pause_row
	.section .text.add_vise_pause_row,"ax",@progbits
	.globl add_vise_pause_row
	.type add_vise_pause_row,@function
add_vise_pause_row:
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
	mov r15d, 1
	test r8, r8
	je .L986a8
	mov rbx, r8
	mov r14, rdx
	mov rdi, rdx
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L986a8
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L986a8
	mov rdi, r14
	mov rsi, r14
	xor edx, edx
	xor ecx, ecx
	call add_pause_menu_row
	mov dword ptr [rbx], eax
	xor ecx, ecx
	test eax, eax
	sete cl
	lea r15d, [rcx + 4*rcx]
.L986a8:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size add_vise_pause_row, . - add_vise_pause_row
.endif

// Plugin function that removes a pause menu row.
.ifndef FROM_C_remove_vise_pause_row
	.section .text.remove_vise_pause_row,"ax",@progbits
	.globl remove_vise_pause_row
	.type remove_vise_pause_row,@function
remove_vise_pause_row:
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
	test edx, edx
	je .L98771
	mov r14d, edx
	mov ebx, 7
	call is_on_script_thread
	test al, al
	je .L98776
	mov edi, r14d
	call remove_pause_menu_row
	xor ecx, ecx
	test al, al
	mov ebx, 6
	cmovne ebx, ecx
	jmp .L98776
.L98771:
	mov ebx, 1
.L98776:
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size remove_vise_pause_row, . - remove_vise_pause_row
.endif

// Creates a menu with a title for a plugin.
.ifndef FROM_C_create_vise_menu
	.section .text.create_vise_menu,"ax",@progbits
	.globl create_vise_menu
	.type create_vise_menu,@function
create_vise_menu:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov r14d, 1
	test r8, r8
	je .L9887c
	mov rbx, r8
	mov r15, rdx
	mov rdi, rdx
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L9887c
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L9887c
	xor edi, edi
	mov rsi, r15
	call add_mod_settings_item_kind1
	mov r12d, eax
	mov r14d, 5
	test eax, eax
	je .L98879
	mov edi, r12d
	mov rsi, r15
	call add_mod_settings_item_kind2
	test eax, eax
	je .L9886e
	xor r14d, r14d
	jmp .L98879
.L9886e:
	mov edi, r12d
	call remove_mod_settings_entry
	xor r12d, r12d
.L98879:
	mov dword ptr [rbx], r12d
.L9887c:
	mov eax, r14d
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size create_vise_menu, . - create_vise_menu
.endif

// Removes a plugin's menu or item by id.
.ifndef FROM_C_destroy_vise_menu
	.section .text.destroy_vise_menu,"ax",@progbits
	.globl destroy_vise_menu
	.type destroy_vise_menu,@function
destroy_vise_menu:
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
	test edx, edx
	je .L98947
	mov r14d, edx
	mov ebx, 7
	call is_on_script_thread
	test al, al
	je .L9894c
	mov edi, r14d
	call remove_mod_settings_entry
	xor ecx, ecx
	test al, al
	mov ebx, 6
	cmovne ebx, ecx
	jmp .L9894c
.L98947:
	mov ebx, 1
.L9894c:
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size destroy_vise_menu, . - destroy_vise_menu
.endif

// Forwards to the menu item adder.
.ifndef FROM_C_add_vise_item_thunk
	.section .text.add_vise_item_thunk,"ax",@progbits
	.globl add_vise_item_thunk
	.type add_vise_item_thunk,@function
add_vise_item_thunk:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov qword ptr [rsp + 40], r9
	mov dword ptr [rsp + 32], 0
	xor r9d, r9d
	call add_vise_menu_action
	add rsp, 48
	pop rbp
	ret
	.size add_vise_item_thunk, . - add_vise_item_thunk
.endif

// Adds a menu item with a callback.
.ifndef FROM_C_add_vise_menu_action
	.section .text.add_vise_menu_action,"ax",@progbits
	.globl add_vise_menu_action
	.type add_vise_menu_action,@function
add_vise_menu_action:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 248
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
	mov r15d, 1
	test edx, edx
	je .L98abc
	mov r13, qword ptr [rbp + 56]
	test r13, r13
	je .L98abc
	mov r12d, r9d
	mov rbx, r8
	mov r14d, edx
	mov rdi, r8
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L98abc
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L98abc
	mov eax, dword ptr [rbp + 48]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	mov qword ptr [rbp - 240], 0
	mov dword ptr [rbp - 300], eax
	mov r15d, 3
	test r12d, r12d
	jne .L98abc
	inc r14d
	xor r12d, r12d
	lea rcx, [rbp - 304]
	mov edi, r14d
	mov rsi, rbx
	xor edx, edx
	call add_mod_settings_value_item
	mov dword ptr [r13], eax
	test eax, eax
	mov r15d, 6
	cmovne r15d, r12d
.L98abc:
	mov eax, r15d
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
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_vise_menu_action, . - add_vise_menu_action
.endif

// Forwards only when the output pointer is set.
.ifndef FROM_C_check_vise_item_output
	.section .text.check_vise_item_output,"ax",@progbits
	.globl check_vise_item_output
	.type check_vise_item_output,@function
check_vise_item_output:
	test r8, r8
	.byte 0x74,0x1b
	.size check_vise_item_output, . - check_vise_item_output
.endif

// Forwards to the menu item value getter.
.ifndef FROM_C_forward_vise_item_value
	.section .text.forward_vise_item_value,"ax",@progbits
	.globl forward_vise_item_value
	.type forward_vise_item_value,@function
forward_vise_item_value:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov qword ptr [rsp + 32], r9
	xor r9d, r9d
	call get_vise_item_value
	add rsp, 48
	pop rbp
	ret
	.globl inside_98b35
inside_98b35:
	mov eax, 1
	ret
	.size forward_vise_item_value, . - forward_vise_item_value
.endif

// Returns the id of the menu with a given title.
.ifndef FROM_C_find_vise_menu_by_title
	.section .text.find_vise_menu_by_title,"ax",@progbits
	.globl find_vise_menu_by_title
	.type find_vise_menu_by_title,@function
find_vise_menu_by_title:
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
	mov r14d, 1
	test r8, r8
	je .L98bcf
	mov rbx, r8
	mov r15, rdx
	mov rdi, rdx
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L98bcf
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L98bcf
	mov rdi, r15
	call add_mod_settings_page
	mov dword ptr [rbx], eax
	xor ecx, ecx
	test eax, eax
	sete cl
	lea r14d, [rcx + 4*rcx]
.L98bcf:
	mov eax, r14d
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
	.size find_vise_menu_by_title, . - find_vise_menu_by_title
.endif

// Creates a submenu under a menu.
.ifndef FROM_C_add_vise_submenu
	.section .text.add_vise_submenu,"ax",@progbits
	.globl add_vise_submenu
	.type add_vise_submenu,@function
add_vise_submenu:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov r14d, 1
	test edx, edx
	je .L98cc4
	mov rbx, r9
	test r9, r9
	je .L98cc4
	mov r15, r8
	mov r12d, edx
	mov rdi, r8
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L98cc4
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L98cc4
	mov edi, r12d
	mov rsi, r15
	call add_mod_settings_item_kind1
	mov dword ptr [rbx], eax
	xor ecx, ecx
	test eax, eax
	mov r14d, 6
	cmovne r14d, ecx
.L98cc4:
	mov eax, r14d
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size add_vise_submenu, . - add_vise_submenu
.endif

// Sets a menu's subtitle text.
.ifndef FROM_C_set_vise_menu_subtitle
	.section .text.set_vise_menu_subtitle,"ax",@progbits
	.globl set_vise_menu_subtitle
	.type set_vise_menu_subtitle,@function
set_vise_menu_subtitle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov r14d, 1
	test edx, edx
	je .L98dbb
	mov rbx, r9
	test r9, r9
	je .L98dbb
	mov r15, r8
	mov r12d, edx
	mov rdi, r8
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L98dbb
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L98dbb
	mov edi, r12d
	mov rsi, r15
	call add_mod_settings_item_kind2
	mov dword ptr [rbx], eax
	xor ecx, ecx
	test eax, eax
	mov r14d, 6
	cmovne r14d, ecx
.L98dbb:
	mov eax, r14d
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size set_vise_menu_subtitle, . - set_vise_menu_subtitle
.endif

// Adds a menu item with a description and options.
.ifndef FROM_C_add_vise_menu_item
	.section .text.add_vise_menu_item,"ax",@progbits
	.globl add_vise_menu_item
	.type add_vise_menu_item,@function
add_vise_menu_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 280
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
	mov r12d, 1
	test r8, r8
	je .L991a0
	mov r14d, edx
	test edx, edx
	je .L991a0
	mov rbx, r9
	test r9, r9
	je .L991a0
	mov r15, r8
	cmp dword ptr [r8], 80
	jb .L991a0
	cmp dword ptr [r15 + 4], 4
	ja .L991a0
	cmp dword ptr [r15 + 76], 0
	jne .L991a0
	mov rdi, qword ptr [r15 + 8]
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L991a0
	mov rdi, qword ptr [r15 + 16]
	mov esi, 1
	call is_valid_optional_text
	test al, al
	je .L991a0
	movss xmm1, dword ptr [r15 + 44]
	subss xmm1, xmm1
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .L991a0
	jp .L991a0
	movss xmm1, dword ptr [r15 + 48]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L991a0
	jp .L991a0
	movss xmm1, dword ptr [r15 + 52]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L991a0
	jp .L991a0
	movss xmm1, dword ptr [r15 + 56]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L991a0
	jp .L991a0
	movss xmm0, dword ptr [r15 + 60]
	subss xmm0, xmm0
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .L991a0
	jp .L991a0
	mov r12d, 7
	call is_on_script_thread
	test al, al
	je .L991a0
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	movaps xmmword ptr [rbp - 336], xmm0
	mov qword ptr [rbp - 272], 0
	movzx eax, byte ptr [r15 + 4]
	mov byte ptr [rbp - 336], al
	mov ecx, dword ptr [r15 + 24]
	mov dword ptr [rbp - 332], ecx
	mov ecx, dword ptr [r15 + 40]
	mov dword ptr [rbp - 316], ecx
	cmp eax, 2
	je .L98ffe
	cmp eax, 1
	jne .L99067
	mov eax, dword ptr [r15 + 28]
	mov dword ptr [rbp - 328], eax
	mov ecx, dword ptr [r15 + 32]
	mov dword ptr [rbp - 324], ecx
	mov edx, dword ptr [r15 + 36]
	cmp edx, 2
	mov r12d, 1
	cmovl edx, r12d
	mov dword ptr [rbp - 320], edx
	cmp eax, ecx
	jle .L9916a
	jmp .L991a0
.L98ffe:
	movsd xmm0, qword ptr [r15 + 44]
	movsd qword ptr [rbp - 312], xmm0
	movss xmm1, dword ptr [r15 + 52]
	movss dword ptr [rbp - 304], xmm1
	movss xmm2, dword ptr [r15 + 56]
	xorps xmm3, xmm3
	cmpltss xmm3, xmm2
	andps xmm2, xmm3
	movss xmm4, dword ptr [rip + int_16c900]
	andnps xmm3, xmm4
	orps xmm3, xmm2
	movss dword ptr [rbp - 300], xmm3
	movss xmm2, dword ptr [r15 + 60]
	movss dword ptr [rbp - 296], xmm2
	movshdup xmm0, xmm0
	mov r12d, 1
	ucomiss xmm0, xmm1
	jbe .L9916a
	jmp .L991a0
.L99067:
	cmp al, 3
	jne .L9916a
	mov r12d, 1
	cmp qword ptr [r15 + 64], 0
	je .L991a0
	mov eax, 4294967167
	add eax, dword ptr [r15 + 72]
	cmp eax, -128
	jb .L991a0
	lea rax, [rbp - 256]
	movaps xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	xor r13d, r13d
.L990a7:
	mov rax, qword ptr [r15 + 64]
	mov rdi, qword ptr [rax + 8*r13]
	mov esi, 1
	call is_valid_optional_text
	test al, al
	je .L99125
	test r13, r13
	lea rsi, [rip + data_1632a9]
	lea rax, [rip + data_15b0c2]
	cmove rsi, rax
	lea r12, [rbp - 256]
	mov rdi, r12
	call string_append_cstring
	mov rax, qword ptr [r15 + 64]
	mov rsi, qword ptr [rax + 8*r13]
	test rsi, rsi
	lea rax, [rip + data_15b0c2]
	cmove rsi, rax
	mov rdi, r12
	call string_append_cstring
	inc r13
	mov eax, dword ptr [r15 + 72]
	cmp r13, rax
	jb .L990a7
	dec eax
	test byte ptr [rbp - 256], 1
	mov dword ptr [rbp - 324], eax
	je .L99142
	mov rdi, qword ptr [rbp - 240]
	jmp .L99149
.L99125:
	test byte ptr [rbp - 256], 1
	je .L9913a
	mov rdi, qword ptr [rbp - 240]
	call operator_delete
.L9913a:
	mov r12d, 1
	jmp .L991a0
.L99142:
	lea rdi, [rbp - 255]
.L99149:
	call duplicate_text
	mov qword ptr [rbp - 288], rax
	test byte ptr [rbp - 256], 1
	je .L9916a
	mov rdi, qword ptr [rbp - 240]
	call operator_delete
.L9916a:
	mov rsi, qword ptr [r15 + 8]
	mov rdx, qword ptr [r15 + 16]
	lea rcx, [rbp - 336]
	mov edi, r14d
	call add_mod_settings_value_item
	mov r14d, eax
	xor r12d, r12d
	test eax, eax
	jne .L9919d
	mov rdi, qword ptr [rbp - 288]
	call free
	mov r12d, 6
.L9919d:
	mov dword ptr [rbx], r14d
.L991a0:
	mov eax, r12d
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
	add rsp, 280
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_vise_menu_item, . - add_vise_menu_item
.endif

// Sets a menu item's integer value.
.ifndef FROM_C_set_vise_item_value
	.section .text.set_vise_item_value,"ax",@progbits
	.globl set_vise_item_value
	.type set_vise_item_value,@function
set_vise_item_value:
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
	test edx, edx
	je .L99284
	mov ebx, r8d
	mov r15d, edx
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L99292
	mov edi, r15d
	call find_setting_value_data
	test rax, rax
	je .L9928c
	movss xmm0, dword ptr [rax + 24]
	mov rdi, rax
	mov esi, ebx
	call set_clamped_setting_value
	xor r14d, r14d
	jmp .L99292
.L99284:
	mov r14d, 1
	jmp .L99292
.L9928c:
	mov r14d, 6
.L99292:
	mov eax, r14d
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
	.size set_vise_item_value, . - set_vise_item_value
.endif

// Sets a menu item's float value.
.ifndef FROM_C_set_vise_item_number
	.section .text.set_vise_item_number,"ax",@progbits
	.globl set_vise_item_number
	.type set_vise_item_number,@function
set_vise_item_number:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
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
	mov ebx, 1
	test edx, edx
	je .L9938c
	movss dword ptr [rbp - 196], xmm2
	movaps xmm0, xmm2
	subss xmm0, xmm2
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .L9938c
	jp .L9938c
	mov r14d, edx
	mov ebx, 7
	call is_on_script_thread
	test al, al
	je .L9938c
	mov edi, r14d
	call find_setting_value_data
	test rax, rax
	je .L99387
	mov esi, dword ptr [rax + 4]
	mov rdi, rax
	movss xmm0, dword ptr [rbp - 196]
	call set_clamped_setting_value
	xor ebx, ebx
	jmp .L9938c
.L99387:
	mov ebx, 6
.L9938c:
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
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size set_vise_item_number, . - set_vise_item_number
.endif

// Sets a menu item's minimum, maximum and step.
.ifndef FROM_C_set_vise_item_range
	.section .text.set_vise_item_range,"ax",@progbits
	.globl set_vise_item_range
	.type set_vise_item_range,@function
set_vise_item_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov r15d, 1
	test edx, edx
	je .L99514
	mov ebx, r9d
	mov r14d, r8d
	cmp r8d, r9d
	jg .L99514
	movss xmm0, dword ptr [rbp + 64]
	ucomiss xmm0, dword ptr [rbp + 56]
	jb .L99514
	movss xmm0, dword ptr [rbp + 72]
	subss xmm0, xmm0
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .L99514
	jp .L99514
	mov r12d, edx
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L99514
	mov edi, r12d
	call find_setting_value_data
	test rax, rax
	je .L994c2
	movzx ecx, byte ptr [rax]
	cmp ecx, 2
	je .L994ca
	mov r15d, 1
	cmp ecx, 1
	jne .L99514
	mov ecx, dword ptr [rbp + 48]
	mov dword ptr [rax + 8], r14d
	mov dword ptr [rax + 12], ebx
	cmp ecx, 2
	mov edx, 1
	cmovge edx, ecx
	mov dword ptr [rax + 16], edx
	jmp .L99501
.L994c2:
	mov r15d, 6
	jmp .L99514
.L994ca:
	movss xmm0, dword ptr [rbp + 56]
	movss dword ptr [rax + 28], xmm0
	movss xmm0, dword ptr [rbp + 64]
	movss dword ptr [rax + 32], xmm0
	xorps xmm0, xmm0
	movss xmm2, dword ptr [rbp + 72]
	cmpltss xmm0, xmm2
	andps xmm2, xmm0
	movss xmm1, dword ptr [rip + int_16c900]
	andnps xmm0, xmm1
	orps xmm0, xmm2
	movss dword ptr [rax + 36], xmm0
.L99501:
	mov esi, dword ptr [rax + 4]
	movss xmm0, dword ptr [rax + 24]
	mov rdi, rax
	call set_clamped_setting_value
	xor r15d, r15d
.L99514:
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size set_vise_item_range, . - set_vise_item_range
.endif

// Reads a value from a menu item.
.ifndef FROM_C_get_vise_item_value
	.section .text.get_vise_item_value,"ax",@progbits
	.globl get_vise_item_value
	.type get_vise_item_value,@function
get_vise_item_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 168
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
	mov r12d, 1
	test edx, edx
	je .L99639
	mov r13, qword ptr [rbp + 48]
	test r13, r13
	je .L99639
	mov r14, r9
	mov r15, r8
	mov ebx, edx
	mov r12d, 7
	call is_on_script_thread
	test al, al
	je .L99639
	mov edi, ebx
	call find_setting_value_data
	mov r12, rax
	test r15, r15
	je .L99606
	test r12, r12
	je .L99606
	mov eax, dword ptr [r12 + 4]
	mov dword ptr [r15], eax
.L99606:
	test r14, r14
	je .L9961c
	test r12, r12
	je .L9961c
	movss xmm0, dword ptr [r12 + 24]
	movss dword ptr [r14], xmm0
.L9961c:
	mov edi, ebx
	call check_changed_flag_start
	xor ecx, ecx
	test r12, r12
	movzx eax, al
	mov dword ptr [r13], eax
	mov r12d, 6
	cmovne r12d, ecx
.L99639:
	mov eax, r12d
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_vise_item_value, . - get_vise_item_value
.endif

// Sets a menu item's text.
.ifndef FROM_C_set_vise_item_text
	.section .text.set_vise_item_text,"ax",@progbits
	.globl set_vise_item_text
	.type set_vise_item_text,@function
set_vise_item_text:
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
	test edx, edx
	je .L9972e
	mov rbx, r8
	mov r14d, edx
	mov r15d, 1
	mov rdi, r8
	mov esi, 1
	call is_valid_optional_text
	test al, al
	je .L99734
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L99734
	mov edi, r14d
	mov rsi, rbx
	call check_value_item_start
	xor ecx, ecx
	test al, al
	mov r15d, 6
	cmovne r15d, ecx
	jmp .L99734
.L9972e:
	mov r15d, 1
.L99734:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size set_vise_item_text, . - set_vise_item_text
.endif

// Opens a menu by id.
.ifndef FROM_C_open_vise_menu
	.section .text.open_vise_menu,"ax",@progbits
	.globl open_vise_menu
	.type open_vise_menu,@function
open_vise_menu:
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
	test edx, edx
	je .L997fd
	mov r14d, edx
	mov ebx, 7
	call is_on_script_thread
	test al, al
	je .L99802
	mov edi, r14d
	call select_mod_settings_page
	xor ecx, ecx
	test al, al
	mov ebx, 6
	cmovne ebx, ecx
	jmp .L99802
.L997fd:
	mov ebx, 1
.L99802:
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size open_vise_menu, . - open_vise_menu
.endif

// Tells whether a menu is the open one.
.ifndef FROM_C_is_vise_menu_open
	.section .text.is_vise_menu_open,"ax",@progbits
	.globl is_vise_menu_open
	.type is_vise_menu_open,@function
is_vise_menu_open:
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
	mov r15d, 1
	test edx, edx
	je .L998d5
	mov rbx, r8
	test r8, r8
	je .L998d5
	mov r14d, edx
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L998d5
	call get_open_settings_page
	xor ecx, ecx
	cmp eax, r14d
	sete cl
	mov dword ptr [rbx], ecx
	xor r15d, r15d
.L998d5:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size is_vise_menu_open, . - is_vise_menu_open
.endif

// Returns the selected row of the open menu.
.ifndef FROM_C_get_vise_selected_row
	.section .text.get_vise_selected_row,"ax",@progbits
	.globl get_vise_selected_row
	.type get_vise_selected_row,@function
get_vise_selected_row:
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
	mov r14d, 1
	test edx, edx
	je .L999b7
	mov rbx, r8
	test r8, r8
	je .L999b7
	mov r15d, edx
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L999b7
	call get_open_settings_page
	mov ecx, eax
	xor r14d, r14d
	mov eax, 0
	cmp ecx, r15d
	jne .L999b5
	call get_settings_cursor_if_open
.L999b5:
	mov dword ptr [rbx], eax
.L999b7:
	mov eax, r14d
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
	.size get_vise_selected_row, . - get_vise_selected_row
.endif

// Opens another menu when a given one is open.
.ifndef FROM_C_switch_vise_submenu
	.section .text.switch_vise_submenu,"ax",@progbits
	.globl switch_vise_submenu
	.type switch_vise_submenu,@function
switch_vise_submenu:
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
	mov ebx, 1
	test edx, edx
	je .L99a9a
	mov r14d, r8d
	test r8d, r8d
	je .L99a9a
	mov r15d, edx
	mov ebx, 7
	call is_on_script_thread
	test al, al
	je .L99a9a
	call get_open_settings_page
	cmp eax, r15d
	jne .L99a9a
	mov edi, r14d
	call select_mod_settings_page
	xor ecx, ecx
	test al, al
	mov ebx, 6
	cmovne ebx, ecx
.L99a9a:
	mov eax, ebx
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
	.size switch_vise_submenu, . - switch_vise_submenu
.endif

// Plugin function that adds a radio station with an icon.
.ifndef FROM_C_add_vise_radio_station
	.section .text.add_vise_radio_station,"ax",@progbits
	.globl add_vise_radio_station
	.type add_vise_radio_station,@function
add_vise_radio_station:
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
	mov r14, r9
	mov rbx, r8
	mov r15, rdx
	cmp byte ptr [rip + vise_byte_3b45b8], 0
	je .L99c03
.L99b54:
	mov r12d, 1
	test r14, r14
	je .L99baf
	mov rdi, r15
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L99baf
	mov r12d, 7
	call is_on_script_thread
	test al, al
	je .L99baf
	mov rcx, r15
	mov rdx, r15
	xor r8d, r8d
	call qword ptr [rip + vise_long_3b45b0]
	mov dword ptr [r14], eax
	xor ecx, ecx
	test eax, eax
	sete cl
	lea r12d, [rcx + 2*rcx]
	test rbx, rbx
	je .L99baf
	test eax, eax
	je .L99baf
	mov edx, eax
	mov r8, rbx
	call set_vise_station_icon
	xor r12d, r12d
.L99baf:
	mov eax, r12d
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
	ret
.L99c03:
	lea rdi, [rip + aRadiostationad_2]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b45b0], rax
	mov byte ptr [rip + vise_byte_3b45b8], 1
	jmp .L99b54
	.size add_vise_radio_station, . - add_vise_radio_station
.endif

// Plugin function that removes a radio station.
.ifndef FROM_C_remove_vise_radio_station
	.section .text.remove_vise_radio_station,"ax",@progbits
	.globl remove_vise_radio_station
	.type remove_vise_radio_station,@function
remove_vise_radio_station:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 192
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
	mov ebx, edx
	cmp byte ptr [rip + vise_byte_3b45c8], 0
	je .L99cf7
.L99c79:
	test ebx, ebx
	je .L99ca4
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L99caa
	mov ecx, ebx
	call qword ptr [rip + vise_long_3b45c0]
	xor ecx, ecx
	test eax, eax
	mov r14d, 6
	cmovne r14d, ecx
	jmp .L99caa
.L99ca4:
	mov r14d, 1
.L99caa:
	mov eax, r14d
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
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.L99cf7:
	lea rdi, [rip + aRadiostationre]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b45c0], rax
	mov byte ptr [rip + vise_byte_3b45c8], 1
	jmp .L99c79
	.size remove_vise_radio_station, . - remove_vise_radio_station
.endif

// Sets a radio station's icon from a picture.
.ifndef FROM_C_set_vise_station_icon
	.section .text.set_vise_station_icon,"ax",@progbits
	.globl set_vise_station_icon
	.type set_vise_station_icon,@function
set_vise_station_icon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	mov r14, r8
	mov ebx, edx
	cmp byte ptr [rip + vise_byte_3b45d8], 0
	je .L99e17
.L99d79:
	mov r15d, 1
	test ebx, ebx
	je .L99dc5
	test r14, r14
	je .L99dc5
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L99dc5
	mov rdi, r14
	call get_vise_image_data
	test rax, rax
	je .L99dbf
	mov ecx, ebx
	mov rdx, rax
	call qword ptr [rip + vise_long_3b45d0]
	xor ecx, ecx
	test eax, eax
	mov r15d, 6
	cmovne r15d, ecx
	jmp .L99dc5
.L99dbf:
	mov r15d, 5
.L99dc5:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
.L99e17:
	lea rdi, [rip + aRadiostationic]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b45d0], rax
	mov byte ptr [rip + vise_byte_3b45d8], 1
	jmp .L99d79
	.size set_vise_station_icon, . - set_vise_station_icon
.endif

// Loads a picture file for a plugin's game UI.
.ifndef FROM_C_load_vise_ui_image
	.section .text.load_vise_ui_image,"ax",@progbits
	.globl load_vise_ui_image
	.type load_vise_ui_image,@function
load_vise_ui_image:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 1560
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
	mov r14d, 1
	test r9, r9
	je .L99f82
	mov rbx, r9
	mov r15, r8
	mov r12, rdx
	mov rdi, rdx
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L99f82
	mov rdi, r15
	mov esi, 1
	call is_valid_optional_text
	test al, al
	je .L99f82
	mov qword ptr [rbp - 272], r15
	mov qword ptr [rbp - 264], rbx
	mov rdi, r12
	mov esi, 46
	call strrchr
	mov r13, rax
	xor ebx, ebx
	lea r15, [rip + vise_pointer_1ed420]
.L99ef4:
	test r13, r13
	je .L99f09
	mov rsi, qword ptr [rbx + r15]
	mov rdi, r13
	call strstr
	test eax, eax
	je .L99f15
.L99f09:
	add rbx, 8
	cmp rbx, 40
	jne .L99ef4
	jmp .L99f82
.L99f15:
	mov r14d, 7
	call is_on_script_thread
	test al, al
	mov rbx, qword ptr [rbp - 264]
	mov r15, qword ptr [rbp - 272]
	je .L99f82
	mov qword ptr [rbx], 0
	lea rdx, [rip + aScriptsS]
	lea rdi, [rbp - 1072]
	mov esi, 271
	mov rcx, r12
	xor eax, eax
	call measure_text_length_import
	lea rsi, [rip + text_15fc06]
	mov rdi, r12
	call import_thunk_libc_1b8
	mov r14d, 1
	test rax, rax
	jne .L99f82
	mov rdi, r12
	mov esi, 58
	call strchr
	test rax, rax
	je .L99fdb
.L99f82:
	mov eax, r14d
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
	add rsp, 1560
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L99fdb:
	lea rdx, [rbp - 1072]
	lea r8, [rbp - 1616]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r9d, 271
	call convert_utf8_to_utf16
	test eax, eax
	jle .L99f82
	lea rdi, [rbp - 1616]
	lea rsi, [rbp - 544]
	mov edx, 260
	call translate_windows_path
	test al, al
	je .L99f82
	lea r12, [rbp - 544]
	mov rdi, r12
	mov esi, 92
	call strrchr
	lea rcx, [rax + 1]
	test r15, r15
	je .L9a076
	test rax, rax
	cmove rcx, r12
	cmp byte ptr [r15], 0
	cmovne rcx, r15
	lea rdx, [rip + aS_5]
	lea rdi, [rbp - 800]
	mov esi, 256
	xor eax, eax
	call measure_text_length_import
	cmp byte ptr [r15], 0
	jne .L9a0ab
	jmp .L9a097
.L9a076:
	test rax, rax
	cmove rcx, r12
	lea rdx, [rip + aS_5]
	lea rdi, [rbp - 800]
	mov esi, 256
	xor eax, eax
	call measure_text_length_import
.L9a097:
	lea rdi, [rbp - 800]
	mov esi, 46
	call strrchr
	mov byte ptr [rax], 0
.L9a0ab:
	lea rdi, [rbp - 800]
	call hash_string_64
	mov r15, rax
	xor eax, eax
	lea rcx, [rip + vise_data_3afd60]
.L9a0c3:
	test r15, r15
	je .L9a0d2
	cmp qword ptr [rax + rcx], r15
	je .L9a15b
.L9a0d2:
	add rax, 288
	cmp rax, 18432
	jne .L9a0c3
	lea rsi, [rip + aRb_0]
	lea rdi, [rbp - 544]
	call open_c_file_stream
	test rax, rax
	je .L99f82
	mov r12, rax
	xor ebx, ebx
	mov rdi, rax
	xor esi, esi
	mov edx, 2
	call seek_c_stream
	mov rdi, r12
	call tell_c_stream
	mov r14, rax
	mov rdi, r12
	xor esi, esi
	xor edx, edx
	call seek_c_stream
	lea rax, [r14 - 1]
	cmp rax, 16777216
	cmovae r14, rbx
	lea r13, [rbp - 256]
	mov rdi, r13
	mov rsi, r14
	xor edx, edx
	call assign_string_bytes
	movzx eax, byte ptr [r13]
	test al, 1
	je .L9a182
	mov rdx, qword ptr [rbp - 248]
	jmp .L9a186
.L9a15b:
	lea rdi, [rax + rcx]
	add rdi, 20
	lea rsi, [rbp - 544]
	call strcmp
	test eax, eax
	jne .L99f82
	mov qword ptr [rbx], r15
	xor r14d, r14d
	jmp .L99f82
.L9a182:
	mov edx, eax
	shr edx
.L9a186:
	test rdx, rdx
	je .L9a198
	test al, 1
	je .L9a1b3
	mov rdi, qword ptr [rbp - 240]
	jmp .L9a1ba
.L9a198:
	mov rdi, r12
	call close_c_stream_if_set
	xor eax, eax
	mov dword ptr [rbp - 232], eax
	mov dword ptr [rbp - 228], eax
	jmp .L9a29d
.L9a1b3:
	lea rdi, [rbp - 255]
.L9a1ba:
	mov esi, 1
	mov rcx, r12
	call read_from_c_stream
	mov r14, rax
	movzx ebx, byte ptr [rbp - 256]
	test bl, 1
	je .L9a1df
	mov rbx, qword ptr [rbp - 248]
	jmp .L9a1e1
.L9a1df:
	shr ebx
.L9a1e1:
	mov rdi, r12
	call close_c_stream_if_set
	xor eax, eax
	mov dword ptr [rbp - 232], eax
	mov dword ptr [rbp - 228], eax
	cmp r14, rbx
	jne .L9a29d
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 232]
	lea rdx, [rbp - 228]
	call stbi_info_from_memory
	test al, al
	je .L9a29d
	mov eax, dword ptr [rbp - 232]
	test eax, eax
	jle .L9a29d
	mov ecx, dword ptr [rbp - 228]
	test ecx, ecx
	jle .L9a29d
	cmp eax, 4096
	jg .L9a29d
	cmp ecx, 4097
	jge .L9a29d
	lea rcx, [rip + yield_if_running_too_long]
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 232]
	lea rdx, [rbp - 228]
	call stbi_load_from_memory
	test rax, rax
	je .L9a29d
	mov r12, rax
	mov ecx, dword ptr [rbp - 232]
	mov r8d, dword ptr [rbp - 228]
	lea rsi, [rbp - 544]
	mov rdi, r15
	mov rdx, rax
	mov r9, qword ptr [rbp - 264]
	call register_vise_image
	mov r14d, eax
	mov rdi, r12
	call free
	jmp .L9a2b8
.L9a29d:
	lea rdi, [rip + aGameUiSIsNoPic]
	lea rsi, [rbp - 544]
	xor eax, eax
	call write_log_line_cc1cc
	mov r14d, 1
.L9a2b8:
	test byte ptr [rbp - 256], 1
	je .L99f82
	mov rdi, qword ptr [rbp - 240]
	call operator_delete
	jmp .L99f82
	.size load_vise_ui_image, . - load_vise_ui_image
.endif

// Registers a picture from raw pixels, converting colors.
.ifndef FROM_C_set_vise_image_pixels
	.section .text.set_vise_image_pixels,"ax",@progbits
	.globl set_vise_image_pixels
	.type set_vise_image_pixels,@function
set_vise_image_pixels:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	mov r13d, 1
	cmp qword ptr [rbp + 64], 0
	je .L9a4a2
	mov ebx, r9d
	mov r14d, r8d
	mov r12, rdx
	mov rdi, rdx
	xor esi, esi
	call is_valid_optional_text
	cmp ebx, 4096
	ja .L9a4a2
	cmp r14d, 4096
	ja .L9a4a2
	test ebx, ebx
	je .L9a4a2
	test r14d, r14d
	je .L9a4a2
	mov r15, qword ptr [rbp + 48]
	test r15, r15
	je .L9a4a2
	test al, al
	je .L9a4a2
	mov eax, r14d
	mov ecx, ebx
	imul rcx, rax
	shl rcx, 2
	cmp rcx, qword ptr [rbp + 56]
	jne .L9a4a2
	mov r13d, 7
	call is_on_script_thread
	test al, al
	je .L9a4a2
	mov rdi, r12
	call hash_string_64
	lea rsi, [rip + data_15b0c2]
	mov rdi, rax
	mov rdx, r15
	mov ecx, r14d
	mov r8d, ebx
	mov r9, qword ptr [rbp + 64]
	call register_vise_image
	mov r13d, eax
	test eax, eax
	jne .L9a4a2
	mov rax, qword ptr [rbp + 64]
	mov rcx, qword ptr [rax]
	xor r8d, r8d
	lea rax, [rip + vise_data_3afd60]
	xor edx, edx
	mov r12, qword ptr [rbp + 56]
.L9a401:
	test rcx, rcx
	je .L9a40c
	cmp qword ptr [rdx + rax], rcx
	je .L9a41e
.L9a40c:
	add rdx, 288
	cmp rdx, 18432
	jne .L9a401
	jmp .L9a424
.L9a41e:
	add rax, rdx
	mov r8, rax
.L9a424:
	mov qword ptr [rbp - 232], r8
	mov rdi, r12
	call malloc
	test rax, rax
	je .L9a470
	cmp r12, 4
	jb .L9a470
	shr r12, 2
	mov qword ptr [rbp - 240], r12
	xor r13d, r13d
.L9a44c:
	mov rdi, r15
	mov r12, rax
	call premultiply_pixel_color
	mov dword ptr [r12 + 4*r13], eax
	mov rax, r12
	inc r13
	add r15, 4
	cmp r13, qword ptr [rbp - 240]
	jb .L9a44c
	jmp .L9a475
.L9a470:
	test rax, rax
	je .L9a497
.L9a475:
	mov r15, qword ptr [rbp - 232]
	mov edi, dword ptr [r15 + 16]
	mov rsi, rax
	mov edx, r14d
	mov ecx, ebx
	mov rbx, rax
	call upload_picture_pixels
	mov dword ptr [r15 + 16], eax
	mov rax, rbx
.L9a497:
	mov rdi, rax
	call free
	xor r13d, r13d
.L9a4a2:
	mov eax, r13d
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_vise_image_pixels, . - set_vise_image_pixels
.endif

// Returns whether a registered picture name exists.
.ifndef FROM_C_find_vise_image
	.section .text.find_vise_image,"ax",@progbits
	.globl find_vise_image
	.type find_vise_image,@function
find_vise_image:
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
	test rdx, rdx
	je .L9a583
	mov rbx, rdx
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L9a5ae
	xor eax, eax
	lea rcx, [rip + vise_data_3afd60]
.L9a567:
	cmp qword ptr [rax + rcx], rbx
	je .L9a58b
	add rax, 288
	cmp rax, 18432
	jne .L9a567
	mov r14d, 6
	jmp .L9a5ae
.L9a583:
	mov r14d, 1
	jmp .L9a5ae
.L9a58b:
	lea rbx, [rcx + rax]
	mov rdi, qword ptr [rax + rcx + 280]
	call free
	xor r14d, r14d
	mov edx, 288
	mov rdi, rbx
	xor esi, esi
	call memset
.L9a5ae:
	mov eax, r14d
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
	.size find_vise_image, . - find_vise_image
.endif

// Forwards only when the string is not empty.
.ifndef FROM_C_check_vise_name_nonempty
	.section .text.check_vise_name_nonempty,"ax",@progbits
	.globl check_vise_name_nonempty
	.type check_vise_name_nonempty,@function
check_vise_name_nonempty:
	test rdx, rdx
	je inside_9a69f
	cmp byte ptr [rdx], 0
	je inside_9a69f
	.size check_vise_name_nonempty, . - check_vise_name_nonempty
.endif

// Returns the hash of a string.
.ifndef FROM_C_get_vise_name_hash
	.section .text.get_vise_name_hash,"ax",@progbits
	.globl get_vise_name_hash
	.type get_vise_name_hash,@function
get_vise_name_hash:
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
	mov rdi, rdx
	call hash_string_64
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
	.globl inside_9a69f
inside_9a69f:
	xor eax, eax
	ret
	.size get_vise_name_hash, . - get_vise_name_hash
.endif

// Copies the stored string of a registered picture.
.ifndef FROM_C_get_vise_image_name
	.section .text.get_vise_image_name,"ax",@progbits
	.globl get_vise_image_name
	.type get_vise_image_name,@function
get_vise_image_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov ebx, 1
	test r8, r8
	je .L9a739
	mov r15d, r9d
	test r9d, r9d
	je .L9a739
	mov r14, r8
	mov eax, 20
	lea r12, [rip + vise_data_3afd60]
.L9a716:
	test rdx, rdx
	je .L9a722
	cmp qword ptr [rax + r12 - 20], rdx
	je .L9a78c
.L9a722:
	add rax, 288
	cmp rax, 18452
	jne .L9a716
	mov byte ptr [r14], 0
.L9a734:
	mov ebx, 3
.L9a739:
	mov eax, ebx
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L9a78c:
	mov byte ptr [r14], 0
	cmp byte ptr [rax + r12], 0
	je .L9a734
	add r12, rax
	mov rdi, r12
	call strlen
	mov ecx, r15d
	cmp rax, rcx
	jae .L9a739
	mov rdi, r14
	mov rsi, r12
	call copy_string_bounded_import
	xor ebx, ebx
	jmp .L9a739
	.size get_vise_image_name, . - get_vise_image_name
.endif

// Opens a phone screen only when an output pointer is given.
.ifndef FROM_C_open_vise_phone_screen_if_set
	.section .text.open_vise_phone_screen_if_set,"ax",@progbits
	.globl open_vise_phone_screen_if_set
	.type open_vise_phone_screen_if_set,@function
open_vise_phone_screen_if_set:
	test rdx, rdx
	je inside_9a86d
	.size open_vise_phone_screen_if_set, . - open_vise_phone_screen_if_set
.endif

// Opens a phone screen and returns its id.
.ifndef FROM_C_open_vise_phone_screen
	.section .text.open_vise_phone_screen,"ax",@progbits
	.globl open_vise_phone_screen
	.type open_vise_phone_screen,@function
open_vise_phone_screen:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	cmp byte ptr [rip + vise_byte_3b45e8], 1
	jne .L9a873
	mov rax, qword ptr [rip + vise_long_3b45e0]
.L9a81f:
	call rax
	mov dword ptr [rbx], eax
	xor eax, eax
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.globl inside_9a86d
inside_9a86d:
	mov eax, 1
	ret
.L9a873:
	lea rdi, [rip + aPhonescreenope]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b45e0], rax
	mov byte ptr [rip + vise_byte_3b45e8], 1
	jmp .L9a81f
	.size open_vise_phone_screen, . - open_vise_phone_screen
.endif

// Adds an app to the in game phone.
.ifndef FROM_C_add_vise_phone_app
	.section .text.add_vise_phone_app,"ax",@progbits
	.globl add_vise_phone_app
	.type add_vise_phone_app,@function
add_vise_phone_app:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 280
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
	mov r15, r9
	mov rbx, r8
	mov r14, rdx
	cmp byte ptr [rip + vise_byte_3b45f8], 0
	je .L9ab7f
.L9a8fd:
	cmp byte ptr [rip + vise_byte_3b4608], 0
	je .L9ab9e
.L9a90a:
	mov r13d, 1
	cmp qword ptr [rbp + 48], 0
	je .L9ab26
	mov qword ptr [rbp - 240], rbx
	mov rdi, r14
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L9ab26
	mov rdi, qword ptr [rbp - 240]
	mov esi, 1
	call is_valid_optional_text
	test r15, r15
	je .L9ab26
	test al, al
	je .L9ab26
	mov r13d, 7
	call is_on_script_thread
	test al, al
	je .L9ab26
	mov rax, qword ptr [rbp + 48]
	mov dword ptr [rax], 0
	mov rdi, r14
	call hash_name_lowercase
	mov r12d, eax
	lea r13, [rbp - 296]
	mov rdi, r13
	mov rsi, r14
	call string_assign_from_cstring
	lea rsi, [rip + aViseApp]
	mov rdi, r13
	call string_append_cstring
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 256], rcx
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rbp - 272], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	test byte ptr [rbp - 272], 1
	je .L9a9d4
	mov rdi, qword ptr [rbp - 256]
	jmp .L9a9db
.L9a9d4:
	lea rdi, [rbp - 271]
.L9a9db:
	call hash_name_lowercase
	mov dword ptr [rbp - 228], eax
	test byte ptr [rbp - 272], 1
	je .L9a9fb
	mov rdi, qword ptr [rbp - 256]
	call operator_delete
.L9a9fb:
	test byte ptr [rbp - 296], 1
	je .L9aa10
	mov rdi, qword ptr [rbp - 280]
	call operator_delete
.L9aa10:
	xor ebx, ebx
	lea rax, [rip + data_3b4610]
	xor ecx, ecx
.L9aa1b:
	test r12d, r12d
	je .L9aa26
	cmp dword ptr [rcx + rax], r12d
	je .L9aa35
.L9aa26:
	add rcx, 12
	cmp rcx, 168
	jne .L9aa1b
	jmp .L9aa3b
.L9aa35:
	add rcx, rax
	mov rbx, rcx
.L9aa3b:
	xor ecx, ecx
.L9aa3d:
	test rbx, rbx
	jne .L9aa4d
	lea rbx, [rax + rcx]
	cmp dword ptr [rbx], 0
	je .L9aa4d
	xor ebx, ebx
.L9aa4d:
	add rcx, 12
	cmp rcx, 168
	jne .L9aa3d
	mov rdi, r15
	call get_vise_image_data
	mov r13d, 5
	test rbx, rbx
	je .L9ab26
	test rax, rax
	je .L9ab26
	mov ecx, r12d
	mov rdx, rax
	call qword ptr [rip + vise_long_3b45f0]
	test eax, eax
	je .L9ab26
	cmp dword ptr [rip + vise_int_3b460c], 0
	jne .L9aab6
	lea rdx, [rip + aPhoneSelect]
	lea r8, [rip + inside_9c5ae]
	xor ecx, ecx
	xor r9d, r9d
	call qword ptr [rip + vise_long_3b4600]
	mov dword ptr [rip + vise_int_3b460c], eax
.L9aab6:
	mov dword ptr [rbx], r12d
	mov r15d, dword ptr [rbp - 228]
	mov dword ptr [rbx + 4], r15d
	mov dword ptr [rbx + 8], 0
	mov rsi, qword ptr [rbp - 240]
	test rsi, rsi
	je .L9aadc
	cmp byte ptr [rsi], 0
	jne .L9aadf
.L9aadc:
	mov rsi, r14
.L9aadf:
	mov edi, r15d
	mov edx, 1
	call request_game_texture
	test al, al
	mov rbx, qword ptr [rbp + 48]
	je .L9aaff
	mov edi, r12d
	mov esi, r15d
	call set_phone_app_value
.L9aaff:
	mov dword ptr [rbx], r12d
	cmp byte ptr [rip + vise_byte_3b45e8], 1
	jne .L9abbd
	mov rax, qword ptr [rip + vise_long_3b45e0]
.L9ab16:
	call rax
	xor ecx, ecx
	test eax, eax
	mov r13d, 7
	cmovne r13d, ecx
.L9ab26:
	mov eax, r13d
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
	add rsp, 280
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9ab7f:
	lea rdi, [rip + aPhoneappadd]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b45f0], rax
	mov byte ptr [rip + vise_byte_3b45f8], 1
	jmp .L9a8fd
.L9ab9e:
	lea rdi, [rip + aEventsubscribe]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b4600], rax
	mov byte ptr [rip + vise_byte_3b4608], 1
	jmp .L9a90a
.L9abbd:
	lea rdi, [rip + aPhonescreenope]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b45e0], rax
	mov byte ptr [rip + vise_byte_3b45e8], 1
	jmp .L9ab16
	.size add_vise_phone_app, . - add_vise_phone_app
.endif

// Removes a phone app.
.ifndef FROM_C_remove_vise_phone_app
	.section .text.remove_vise_phone_app,"ax",@progbits
	.globl remove_vise_phone_app
	.type remove_vise_phone_app,@function
remove_vise_phone_app:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	cmp byte ptr [rip + vise_byte_3b46c0], 0
	je .L9acf4
.L9ac3c:
	test ebx, ebx
	je .L9ac74
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L9aca2
	xor r14d, r14d
	lea r15, [rip + data_3b4610]
.L9ac59:
	cmp dword ptr [r14 + r15], ebx
	je .L9ac7c
	add r14, 12
	cmp r14, 168
	jne .L9ac59
	mov r14d, 6
	jmp .L9aca2
.L9ac74:
	mov r14d, 1
	jmp .L9aca2
.L9ac7c:
	mov ecx, ebx
	call qword ptr [rip + vise_long_3b46b8]
	mov edi, dword ptr [r14 + r15 + 4]
	call release_game_texture
	mov qword ptr [r14 + r15], 0
	mov dword ptr [r14 + r15 + 8], 0
	xor r14d, r14d
.L9aca2:
	mov eax, r14d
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
.L9acf4:
	lea rdi, [rip + aPhoneappremove]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b46b8], rax
	mov byte ptr [rip + vise_byte_3b46c0], 1
	jmp .L9ac3c
	.size remove_vise_phone_app, . - remove_vise_phone_app
.endif

// Returns a phone app that was opened and counts it down.
.ifndef FROM_C_take_vise_phone_app_press
	.section .text.take_vise_phone_app_press,"ax",@progbits
	.globl take_vise_phone_app_press
	.type take_vise_phone_app_press,@function
take_vise_phone_app_press:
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
	test r8, r8
	je .L9ade2
	mov r14, r8
	mov ebx, edx
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L9adf7
	mov dword ptr [r14], 0
	mov ecx, 8
	lea rax, [rip + data_3b4610]
.L9ad90:
	mov edx, dword ptr [rcx + rax - 8]
	test edx, edx
	je .L9adb2
	test ebx, ebx
	sete r9b
	mov r8d, dword ptr [rcx + rax]
	cmp edx, ebx
	sete r10b
	test r8d, r8d
	je .L9adb2
	or r9b, r10b
	jne .L9adea
.L9adb2:
	add rcx, 12
	cmp rcx, 176
	jne .L9ad90
	test ebx, ebx
	je .L9adf4
	xor r15d, r15d
	xor ecx, ecx
.L9adc8:
	cmp dword ptr [rcx + rax], ebx
	je .L9adf7
	add rcx, 12
	cmp rcx, 168
	jne .L9adc8
	mov r15d, 6
	jmp .L9adf7
.L9ade2:
	mov r15d, 1
	jmp .L9adf7
.L9adea:
	dec r8d
	mov dword ptr [rcx + rax], r8d
	mov dword ptr [r14], edx
.L9adf4:
	xor r15d, r15d
.L9adf7:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size take_vise_phone_app_press, . - take_vise_phone_app_press
.endif

// Sets or clears a phone app's badge.
.ifndef FROM_C_set_vise_phone_app_badge
	.section .text.set_vise_phone_app_badge,"ax",@progbits
	.globl set_vise_phone_app_badge
	.type set_vise_phone_app_badge,@function
set_vise_phone_app_badge:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 200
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
	mov r14d, r8d
	mov ebx, edx
	cmp byte ptr [rip + vise_byte_3b46d0], 0
	je .L9af59
.L9aeac:
	test ebx, ebx
	je .L9aee1
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L9af07
	xor eax, eax
	lea rcx, [rip + data_3b4610]
.L9aec8:
	cmp dword ptr [rax + rcx], ebx
	je .L9aee9
	add rax, 12
	cmp rax, 168
	jne .L9aec8
	mov r15d, 6
	jmp .L9af07
.L9aee1:
	mov r15d, 1
	jmp .L9af07
.L9aee9:
	xor edx, edx
	test r14d, r14d
	setne dl
	mov ecx, ebx
	call qword ptr [rip + vise_long_3b46c8]
	xor ecx, ecx
	test eax, eax
	mov r15d, 6
	cmovne r15d, ecx
.L9af07:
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
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
.L9af59:
	lea rdi, [rip + aPhoneappbadge]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b46c8], rax
	mov byte ptr [rip + vise_byte_3b46d0], 1
	jmp .L9aeac
	.size set_vise_phone_app_badge, . - set_vise_phone_app_badge
.endif

// Unsure: forwards only when all output pointers are set.
.ifndef FROM_C_check_vise_layout_outputs
	.section .text.check_vise_layout_outputs,"ax",@progbits
	.globl check_vise_layout_outputs
	.type check_vise_layout_outputs,@function
check_vise_layout_outputs:
	mov eax, 1
	test rdx, rdx
	.byte 0x74,0x5a
	test r8, r8
	.byte 0x74,0x55
	test r9, r9
	.byte 0x74,0x50
	.size check_vise_layout_outputs, . - check_vise_layout_outputs
.endif

// Unsure: returns four stored floats.
.ifndef FROM_C_get_vise_layout_values
	.section .text.get_vise_layout_values,"ax",@progbits
	.globl get_vise_layout_values
	.type get_vise_layout_values,@function
get_vise_layout_values:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rbp + 48]
	test rcx, rcx
	pop rbp
	je .L9afdc
	movss xmm0, dword ptr [rip + vise_int_3b46e0]
	movss dword ptr [rdx], xmm0
	movss xmm0, dword ptr [rip + vise_int_3b46f0]
	movss dword ptr [r8], xmm0
	movss xmm0, dword ptr [rip + vise_int_3b46f8]
	movss dword ptr [r9], xmm0
	movss xmm1, dword ptr [rip + vise_int_3b4700]
	movss dword ptr [rcx], xmm1
	xor ecx, ecx
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	mov eax, 7
	cmova eax, ecx
	.globl inside_9afdc
inside_9afdc:
.L9afdc:
	ret
	.size get_vise_layout_values, . - get_vise_layout_values
.endif

// Unsure: rejects numbers that are not finite before storing.
.ifndef FROM_C_check_vise_layout_values
	.section .text.check_vise_layout_values,"ax",@progbits
	.globl check_vise_layout_values
	.type check_vise_layout_values,@function
check_vise_layout_values:
	movaps xmm4, xmm1
	subss xmm4, xmm1
	xorps xmm0, xmm0
	ucomiss xmm4, xmm0
	mov eax, 1
	.byte 0x75,0x68
	.byte 0x7a,0x66
	movaps xmm4, xmm2
	subss xmm4, xmm2
	ucomiss xmm4, xmm0
	.byte 0x75,0x5a
	.byte 0x7a,0x58
	movaps xmm0, xmm3
	subss xmm0, xmm3
	xorps xmm4, xmm4
	ucomiss xmm0, xmm4
	.byte 0x75,0x49
	.byte 0x7a,0x47
	.size check_vise_layout_values, . - check_vise_layout_values
.endif

// Unsure: stores four floats.
.ifndef FROM_C_set_vise_layout_values
	.section .text.set_vise_layout_values,"ax",@progbits
	.globl set_vise_layout_values
	.type set_vise_layout_values,@function
set_vise_layout_values:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rbp + 48]
	ucomiss xmm4, xmm0
	pop rbp
	jae .L9b059
	xorps xmm4, xmm4
	ucomiss xmm4, xmm3
	jae .L9b059
	movaps xmm5, xmm0
	subss xmm5, xmm0
	ucomiss xmm5, xmm4
	jne .L9b059
	jp .L9b059
	movss dword ptr [rip + vise_int_3b46e0], xmm1
	movss dword ptr [rip + vise_int_3b46f0], xmm2
	movss dword ptr [rip + vise_int_3b46f8], xmm3
	movss dword ptr [rip + vise_int_3b4700], xmm0
	xor eax, eax
	.globl inside_9b059
inside_9b059:
.L9b059:
	ret
	.size set_vise_layout_values, . - set_vise_layout_values
.endif

// Registers a vise: prefixed event and counts its users.
.ifndef FROM_C_subscribe_vise_game_event
	.section .text.subscribe_vise_game_event,"ax",@progbits
	.globl subscribe_vise_game_event
	.type subscribe_vise_game_event,@function
subscribe_vise_game_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 232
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
	mov r12d, 1
	test r8, r8
	je .L9b205
	mov rbx, r8
	mov r14, rdx
	mov rdi, rdx
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L9b205
	mov r12d, 7
	call is_on_script_thread
	test al, al
	je .L9b205
	lea rsi, [rip + aVise]
	lea r15, [rbp - 280]
	mov rdi, r15
	call string_assign_from_cstring
	mov rdi, r15
	mov rsi, r14
	call string_append_cstring
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 240], rcx
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rbp - 256], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	test byte ptr [rbp - 256], 1
	je .L9b142
	mov rdi, qword ptr [rbp - 240]
	jmp .L9b149
.L9b142:
	lea rdi, [rbp - 255]
.L9b149:
	call hash_name_lowercase
	mov r15d, eax
	test byte ptr [rbp - 256], 1
	je .L9b166
	mov rdi, qword ptr [rbp - 240]
	call operator_delete
.L9b166:
	test byte ptr [rbp - 280], 1
	je .L9b17b
	mov rdi, qword ptr [rbp - 264]
	call operator_delete
.L9b17b:
	xor r13d, r13d
	lea rax, [rip + vise_data_3b4710]
	xor ecx, ecx
.L9b187:
	lea rdx, [rax + rcx]
	cmp dword ptr [rcx + rax], r15d
	cmove r13, rdx
	add rcx, 8
	cmp rcx, 4096
	jne .L9b187
	xor ecx, ecx
.L9b1a2:
	test r13, r13
	jne .L9b1b5
	lea r13, [rax + rcx]
	cmp dword ptr [r13], 0
	je .L9b1b5
	xor r13d, r13d
.L9b1b5:
	add rcx, 8
	cmp rcx, 4096
	jne .L9b1a2
	mov r12d, 5
	test r13, r13
	je .L9b201
	mov eax, dword ptr [r13 + 4]
	test eax, eax
	jne .L9b1ef
	mov edi, r15d
	mov rsi, r14
	xor edx, edx
	call request_game_texture
	test al, al
	mov eax, 0
	je .L9b203
	mov eax, dword ptr [r13 + 4]
.L9b1ef:
	mov dword ptr [r13], r15d
	inc eax
	mov dword ptr [r13 + 4], eax
	xor r12d, r12d
	mov eax, r15d
	jmp .L9b203
.L9b201:
	xor eax, eax
.L9b203:
	mov dword ptr [rbx], eax
.L9b205:
	mov eax, r12d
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
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size subscribe_vise_game_event, . - subscribe_vise_game_event
.endif

// Lowers an event's use count and frees it at zero.
.ifndef FROM_C_release_vise_game_event
	.section .text.release_vise_game_event,"ax",@progbits
	.globl release_vise_game_event
	.type release_vise_game_event,@function
release_vise_game_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	test edx, edx
	je .L9b2eb
	mov ebx, edx
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L9b30c
	xor r15d, r15d
	lea r12, [rip + vise_data_3b4710]
.L9b2d0:
	cmp dword ptr [r15 + r12], ebx
	je .L9b2f3
	add r15, 8
	cmp r15, 4096
	jne .L9b2d0
	mov r14d, 6
	jmp .L9b30c
.L9b2eb:
	mov r14d, 1
	jmp .L9b30c
.L9b2f3:
	xor r14d, r14d
	dec dword ptr [r15 + r12 + 4]
	jne .L9b30c
	mov edi, ebx
	call release_game_texture
	mov qword ptr [r15 + r12], 0
.L9b30c:
	mov eax, r14d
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size release_vise_game_event, . - release_vise_game_event
.endif

// Finds a free label slot and sets a text for an id.
.ifndef FROM_C_add_vise_text_label
	.section .text.add_vise_text_label,"ax",@progbits
	.globl add_vise_text_label
	.type add_vise_text_label,@function
add_vise_text_label:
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
	mov r15d, 1
	test edx, edx
	je .L9b411
	mov rbx, r8
	mov r14d, edx
	mov rdi, r8
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L9b411
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L9b411
	xor eax, eax
	lea rcx, [rip + vise_data_3b5710]
.L9b3e7:
	cmp dword ptr [rax + rcx], r14d
	je .L9b463
	add rax, 4
	cmp rax, 2048
	jne .L9b3e7
	mov edi, r14d
	call get_label_for_hash
	test rax, rax
	je .L9b463
	cmp byte ptr [rax], 0
	mov r15d, 1
	je .L9b463
.L9b411:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
.L9b463:
	mov edx, r14d
	mov r8, rbx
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
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size add_vise_text_label, . - add_vise_text_label
.endif

// Remembers a label id and sets its game text.
.ifndef FROM_C_set_vise_text_label
	.section .text.set_vise_text_label,"ax",@progbits
	.globl set_vise_text_label
	.type set_vise_text_label,@function
set_vise_text_label:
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
	mov r15d, 1
	test edx, edx
	je .L9b58d
	mov rbx, r8
	mov r14d, edx
	mov rdi, r8
	xor esi, esi
	call is_valid_optional_text
	test al, al
	je .L9b58d
	mov r15d, 7
	call is_on_script_thread
	test al, al
	je .L9b58d
	xor ecx, ecx
	lea rax, [rip + vise_data_3b5710]
.L9b543:
	cmp dword ptr [rcx + rax], r14d
	je .L9b577
	add rcx, 4
	cmp rcx, 2048
	jne .L9b543
	xor ecx, ecx
.L9b558:
	cmp dword ptr [rcx + rax], 0
	je .L9b573
	add rcx, 4
	cmp rcx, 2048
	jne .L9b558
	mov r15d, 5
	jmp .L9b58d
.L9b573:
	mov dword ptr [rcx + rax], r14d
.L9b577:
	mov edi, r14d
	mov rsi, rbx
	xor edx, edx
	call request_game_texture
	xor al, 1
	movzx eax, al
	lea r15d, [rax + 4*rax]
.L9b58d:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size set_vise_text_label, . - set_vise_text_label
.endif

// Forgets a label id.
.ifndef FROM_C_remove_vise_text_label
	.section .text.remove_vise_text_label,"ax",@progbits
	.globl remove_vise_text_label
	.type remove_vise_text_label,@function
remove_vise_text_label:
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
	test edx, edx
	je .L9b66a
	mov ebx, edx
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L9b684
	xor r14d, r14d
	lea r15, [rip + vise_data_3b5710]
.L9b64f:
	cmp dword ptr [r14 + r15], ebx
	je .L9b672
	add r14, 4
	cmp r14, 2048
	jne .L9b64f
	mov r14d, 6
	jmp .L9b684
.L9b66a:
	mov r14d, 1
	jmp .L9b684
.L9b672:
	mov edi, ebx
	call release_game_texture
	mov dword ptr [r14 + r15], 0
	xor r14d, r14d
.L9b684:
	mov eax, r14d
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
	.size remove_vise_text_label, . - remove_vise_text_label
.endif

// Unsure: returns a boolean obtained from one helper.
.ifndef FROM_C_get_vise_game_flag
	.section .text.get_vise_game_flag,"ax",@progbits
	.globl get_vise_game_flag
	.type get_vise_game_flag,@function
get_vise_game_flag:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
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
	test rdx, rdx
	je .L9b762
	mov rbx, rdx
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L9b768
	lea r14, [rbp - 193]
	mov byte ptr [r14], 0
	mov rdi, r14
	call read_game_name_flag
	xor ecx, ecx
	cmp byte ptr [r14], 0
	setne cl
	mov dword ptr [rbx], ecx
	xor al, 1
	movzx eax, al
	lea r14d, [rax + 2*rax]
	jmp .L9b768
.L9b762:
	mov r14d, 1
.L9b768:
	mov eax, r14d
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
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size get_vise_game_flag, . - get_vise_game_flag
.endif

// Fills the time structure only when a pointer is given.
.ifndef FROM_C_get_vise_time_if_set
	.section .text.get_vise_time_if_set,"ax",@progbits
	.globl get_vise_time_if_set
	.type get_vise_time_if_set,@function
get_vise_time_if_set:
	mov eax, 1
	test rdx, rdx
	je inside_9b881
	.size get_vise_time_if_set, . - get_vise_time_if_set
.endif

// Unsure: fills a 28 byte structure with a tick value and constants.
.ifndef FROM_C_get_vise_time_info
	.section .text.get_vise_time_info,"ax",@progbits
	.globl get_vise_time_info
	.type get_vise_time_info,@function
get_vise_time_info:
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
	mov rbx, rdx
	cmp dword ptr [rdx], 28
	jb .L9b83a
	call get_game_tick_time
	shr eax, 4
	mov dword ptr [rbx], 28
	mov dword ptr [rbx + 4], eax
	movaps xmm0, xmmword ptr [rip + vise_block_16be20]
	movups xmmword ptr [rbx + 8], xmm0
	mov dword ptr [rbx + 24], 0
	xor eax, eax
.L9b83a:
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
	.globl inside_9b881
inside_9b881:
	ret
	.size get_vise_time_info, . - get_vise_time_info
.endif

// Creates up to eight stored groups of button prompts.
.ifndef FROM_C_create_prompt_group
	.section .text.create_prompt_group,"ax",@progbits
	.globl create_prompt_group
	.type create_prompt_group,@function
create_prompt_group:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 584
	mov r14, r8
	mov r15d, ecx
	mov ebx, edx
	mov qword ptr [rbp - 72], rsi
	cmp byte ptr [rip + vise_byte_3afc28], 1
	mov qword ptr [rbp - 48], rdi
	jne .L9bceb
.L9bba1:
	xor r12d, r12d
	lea rax, [rip + vise_data_3afc30]
	xor ecx, ecx
.L9bbad:
	mov rdx, r12
	lea r12, [rax + rcx]
	test rdx, rdx
	cmovne r12, rdx
	cmp dword ptr [rcx + rax], 0
	cmovne r12, rdx
	add rcx, 32
	cmp rcx, 256
	jne .L9bbad
	mov eax, 5
	test r12, r12
	je .L9bcd9
	mov eax, dword ptr [rip + vise_int_3afd30]
	lea ecx, [rax + 1]
	mov dword ptr [rip + vise_int_3afd30], ecx
	add eax, 1073741825
	test r15d, r15d
	mov dword ptr [r12], eax
	mov dword ptr [r12 + 4], r15d
	xorps xmm0, xmm0
	movups xmmword ptr [r12 + 8], xmm0
	mov dword ptr [r12 + 24], 0
	setne byte ptr [r12 + 28]
	test ebx, ebx
	je .L9bcc5
	mov qword ptr [rbp - 56], r14
	test rdi, rdi
	lea rax, [rip + data_15b0c2]
	mov r15, rdi
	cmove r15, rax
	mov ecx, ebx
	shl rcx, 2
	mov qword ptr [rbp - 64], rcx
	xor r13d, r13d
.L9bc40:
	mov r8, rax
	test rdi, rdi
	je .L9bc56
	cmp byte ptr [rdi], 0
	lea r8, [rip + text_1583d9]
	cmove r8, rax
.L9bc56:
	mov rbx, rax
	mov rax, qword ptr [rbp - 72]
	mov r9, qword ptr [rax + 2*r13]
	mov esi, 512
	lea r14, [rbp - 592]
	mov rdi, r14
	lea rdx, [rip + aSSS_1]
	mov rcx, r15
	xor eax, eax
	call measure_text_length_import
	lea rax, [rip + vise_data_16c260]
	mov edx, dword ptr [r13 + rax]
	mov rcx, r14
	call qword ptr [rip + vise_long_3afc20]
	test eax, eax
	je .L9bccc
	mov ecx, dword ptr [r12 + 24]
	lea edx, [rcx + 1]
	mov dword ptr [r12 + 24], edx
	mov dword ptr [r12 + 4*rcx + 8], eax
	add r13, 4
	cmp qword ptr [rbp - 64], r13
	mov rdi, qword ptr [rbp - 48]
	mov rax, rbx
	jne .L9bc40
	mov eax, dword ptr [r12]
	mov r14, qword ptr [rbp - 56]
.L9bcc5:
	mov dword ptr [r14], eax
	xor eax, eax
	jmp .L9bcd9
.L9bccc:
	mov rdi, r12
	call destroy_prompt_group
	mov eax, 5
.L9bcd9:
	add rsp, 584
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9bceb:
	lea rdi, [rip + aHudpromptfor]
	call find_script_api_function
	mov rdi, qword ptr [rbp - 48]
	mov qword ptr [rip + vise_long_3afc20], rax
	mov byte ptr [rip + vise_byte_3afc28], 1
	jmp .L9bba1
	.size create_prompt_group, . - create_prompt_group
.endif

// Creates the texture of a registered picture when first needed.
.ifndef FROM_C_get_vise_image_texture
	.section .text.get_vise_image_texture,"ax",@progbits
	.globl get_vise_image_texture
	.type get_vise_image_texture,@function
get_vise_image_texture:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	cmp byte ptr [rip + vise_byte_3afd50], 0
	je .L9bd75
.L9bd23:
	mov esi, 20
	lea rdi, [rip + vise_data_3afd60]
.L9bd2f:
	test rbx, rbx
	je .L9bd3b
	cmp qword ptr [rsi + rdi - 20], rbx
	je .L9bd52
.L9bd3b:
	add rsi, 288
	cmp rsi, 18452
	jne .L9bd2f
	mov eax, 4294967295
	jmp .L9bd6e
.L9bd52:
	mov eax, dword ptr [rsi + rdi - 4]
	test eax, eax
	jns .L9bd6e
	cmp byte ptr [rsi + rdi], 0
	je .L9bd6e
	lea rcx, [rdi + rsi]
	call qword ptr [rip + vise_long_3afd48]
	mov dword ptr [rsi + rdi - 4], eax
.L9bd6e:
	add rsp, 40
	pop rbx
	pop rbp
	ret
.L9bd75:
	lea rdi, [rip + aCreatetexture]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3afd48], rax
	mov byte ptr [rip + vise_byte_3afd50], 1
	jmp .L9bd23
	.size get_vise_image_texture, . - get_vise_image_texture
.endif

// Deletes all prompts of a group and clears it.
.ifndef FROM_C_destroy_prompt_group
	.section .text.destroy_prompt_group,"ax",@progbits
	.globl destroy_prompt_group
	.type destroy_prompt_group,@function
destroy_prompt_group:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	cmp byte ptr [rip + vise_byte_3afd40], 0
	je .L9bddc
.L9bda6:
	cmp dword ptr [rbx + 24], 0
	je .L9bdc3
	xor esi, esi
.L9bdae:
	mov ecx, dword ptr [rbx + 4*rsi + 8]
	call qword ptr [rip + vise_long_3afd38]
	inc rsi
	mov eax, dword ptr [rbx + 24]
	cmp rsi, rax
	jb .L9bdae
.L9bdc3:
	mov edi, dword ptr [rbx + 4]
	call remove_hud_message_by_id
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	movups xmmword ptr [rbx + 16], xmm0
	add rsp, 40
	pop rbx
	pop rbp
	ret
.L9bddc:
	lea rdi, [rip + aHudpromptdelet]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3afd38], rax
	mov byte ptr [rip + vise_byte_3afd40], 1
	jmp .L9bda6
	.size destroy_prompt_group, . - destroy_prompt_group
.endif

// Returns the number of the pressed prompt in a group.
.ifndef FROM_C_get_group_pressed_index
	.section .text.get_group_pressed_index,"ax",@progbits
	.globl get_group_pressed_index
	.type get_group_pressed_index,@function
get_group_pressed_index:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14, rdi
	cmp byte ptr [rip + vise_byte_3b4568], 0
	je .L9be68
.L9be0f:
	cmp dword ptr [r14 + 24], 0
	je .L9be33
	xor ebx, ebx
.L9be18:
	mov ecx, dword ptr [r14 + 4*rbx + 8]
	call qword ptr [rip + vise_long_3b4560]
	test eax, eax
	jne .L9be53
	inc rbx
	mov eax, dword ptr [r14 + 24]
	cmp rbx, rax
	jb .L9be18
.L9be33:
	xor ebx, ebx
	cmp byte ptr [r14 + 28], 0
	je .L9be5d
	mov edi, dword ptr [r14 + 4]
	call is_hud_message_present
	test al, al
	jne .L9be5d
	mov rdi, r14
	call destroy_prompt_group
	jmp .L9be5d
.L9be53:
	mov rdi, r14
	call destroy_prompt_group
	inc ebx
.L9be5d:
	mov eax, ebx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.L9be68:
	lea rdi, [rip + aHudpromptpress]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b4560], rax
	mov byte ptr [rip + vise_byte_3b4568], 1
	jmp .L9be0f
	.size get_group_pressed_index, . - get_group_pressed_index
.endif

// Loads a registered picture's resource once and returns it.
.ifndef FROM_C_get_vise_image_data
	.section .text.get_vise_image_data,"ax",@progbits
	.globl get_vise_image_data
	.type get_vise_image_data,@function
get_vise_image_data:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, rdi
	xor ebx, ebx
	lea r14, [rip + vise_data_3afd60]
.L9bf44:
	test rax, rax
	je .L9bf4f
	cmp qword ptr [rbx + r14], rax
	je .L9bf61
.L9bf4f:
	add rbx, 288
	cmp rbx, 18432
	jne .L9bf44
	jmp .L9bf84
.L9bf61:
	mov rax, qword ptr [rbx + r14 + 8]
	test rax, rax
	jne .L9bf84
	mov rdi, qword ptr [rbx + r14 + 280]
	lea rsi, [rip + yield_if_running_too_long]
	call load_packed_picture_table
	mov qword ptr [rbx + r14 + 8], rax
.L9bf84:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_vise_image_data, . - get_vise_image_data
.endif

// Stores picture data under a name in a table of 64.
.ifndef FROM_C_register_vise_image
	.section .text.register_vise_image,"ax",@progbits
	.globl register_vise_image
	.type register_vise_image,@function
register_vise_image:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 440
	mov rbx, r9
	mov qword ptr [rbp - 144], rdx
	mov r12, rsi
	mov r14, rdi
	xor r13d, r13d
	lea rax, [rip + vise_data_3afd60]
	xor edx, edx
.L9c216:
	test r14, r14
	je .L9c221
	cmp qword ptr [rdx + rax], r14
	je .L9c233
.L9c221:
	add rdx, 288
	cmp rdx, 18432
	jne .L9c216
	jmp .L9c239
.L9c233:
	add rdx, rax
	mov r13, rdx
.L9c239:
	xor edx, edx
.L9c23b:
	test r13, r13
	jne .L9c24e
	lea r13, [rax + rdx]
	cmp qword ptr [r13], 0
	je .L9c24e
	xor r13d, r13d
.L9c24e:
	add rdx, 288
	cmp rdx, 18432
	jne .L9c23b
	mov r15d, 5
	test r13, r13
	je .L9c501
	mov dword ptr [rbp - 48], ecx
	mov dword ptr [rbp - 44], r8d
	mov edi, 65536
	call malloc
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L9c501
	mov qword ptr [rbp - 104], r13
	mov qword ptr [rbp - 112], r12
	mov qword ptr [rbp - 80], r14
	mov qword ptr [rbp - 120], rbx
	mov esi, dword ptr [rbp - 48]
	mov eax, esi
	mov qword ptr [rbp - 128], rax
	lea rax, [4*rax]
	mov qword ptr [rbp - 200], rax
	xor ecx, ecx
	xor eax, eax
	mov edx, dword ptr [rbp - 44]
.L9c2ba:
	mov rdi, rcx
	mov dword ptr [rbp - 60], eax
	shr eax, 7
	mov rcx, qword ptr [rbp - 128]
	mov qword ptr [rbp - 160], rax
	imul rcx, rax
	mov qword ptr [rbp - 152], rcx
	mov eax, edi
	imul eax, edx
	shr eax, 7
	lea rcx, [rdi + 1]
	mov qword ptr [rbp - 136], rcx
	imul ecx, edx
	shr ecx, 7
	lea edx, [rax + 1]
	cmp ecx, eax
	cmova edx, ecx
	mov qword ptr [rbp - 208], rdx
	mov ecx, edx
	sub ecx, eax
	mov dword ptr [rbp - 64], ecx
	shl rdi, 9
	add rdi, qword ptr [rbp - 56]
	mov qword ptr [rbp - 168], rdi
	xor ecx, ecx
	xor eax, eax
.L9c31b:
	mov dword ptr [rbp - 68], eax
	mov edx, eax
	shr edx, 7
	mov edi, ecx
	imul edi, esi
	shr edi, 7
	mov rax, rcx
	mov qword ptr [rbp - 192], rcx
	lea rax, [rcx + 1]
	mov qword ptr [rbp - 184], rax
	imul eax, esi
	shr eax, 7
	lea r13d, [rdi + 1]
	mov qword ptr [rbp - 176], rdi
	cmp eax, edi
	cmova r13d, eax
	mov rax, qword ptr [rbp - 152]
	mov qword ptr [rbp - 216], rdx
	add rax, rdx
	mov rcx, qword ptr [rbp - 144]
	lea r12, [rcx + 4*rax]
	xorps xmm0, xmm0
	mov rbx, qword ptr [rbp - 160]
.L9c37d:
	mov r15, r12
	mov r14, qword ptr [rbp - 216]
.L9c387:
	movaps xmmword ptr [rbp - 96], xmm0
	mov rdi, r15
	call premultiply_pixel_color
	movd xmm0, eax
	pmovzxbd xmm0, xmm0
	movdqa xmm1, xmmword ptr [rbp - 96]
	paddd xmm1, xmm0
	movdqa xmmword ptr [rbp - 96], xmm1
	movdqa xmm0, xmmword ptr [rbp - 96]
	inc r14
	add r15, 4
	cmp r14, r13
	jb .L9c387
	inc rbx
	add r12, qword ptr [rbp - 200]
	cmp rbx, qword ptr [rbp - 208]
	jb .L9c37d
	sub r13d, dword ptr [rbp - 176]
	imul r13d, dword ptr [rbp - 64]
	pextrd eax, xmm0, 3
	mov edi, r13d
	shr edi
	add eax, edi
	xor edx, edx
	div r13d
	mov ecx, eax
	pextrd eax, xmm0, 2
	shl ecx, 24
	add eax, edi
	xor edx, edx
	div r13d
	mov esi, eax
	shl esi, 16
	or esi, ecx
	pextrd eax, xmm0, 1
	add eax, edi
	xor edx, edx
	div r13d
	mov ecx, eax
	shl ecx, 8
	movd eax, xmm0
	add eax, edi
	xor edx, edx
	div r13d
	or eax, ecx
	or eax, esi
	mov rcx, qword ptr [rbp - 168]
	mov rdx, qword ptr [rbp - 192]
	mov dword ptr [rcx + 4*rdx], eax
	mov esi, dword ptr [rbp - 48]
	mov eax, dword ptr [rbp - 68]
	add eax, esi
	mov rdx, qword ptr [rbp - 184]
	mov rcx, rdx
	cmp rdx, 128
	jne .L9c31b
	mov edx, dword ptr [rbp - 44]
	mov eax, dword ptr [rbp - 60]
	add eax, edx
	mov rcx, qword ptr [rbp - 136]
	cmp rcx, 128
	jne .L9c2ba
	mov r13, qword ptr [rbp - 104]
	cmp qword ptr [r13], 0
	mov r12, qword ptr [rbp - 112]
	je .L9c493
	cmp byte ptr [r12], 0
	jne .L9c493
	cmp byte ptr [r13 + 20], 0
	je .L9c516
.L9c493:
	mov rdi, qword ptr [r13 + 280]
	call free
	lea rbx, [rbp - 476]
	mov edx, 260
	mov rdi, rbx
	xor esi, esi
	call memset
	mov r14, qword ptr [rbp - 80]
	mov qword ptr [r13], r14
	mov qword ptr [r13 + 8], 0
	mov dword ptr [r13 + 16], 4294967295
	lea r15, [r13 + 20]
	mov edx, 260
	mov rdi, r15
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [r13 + 280], rax
	mov rdi, r15
	mov rsi, r12
	call copy_string_bounded_import
.L9c4f7:
	mov rax, qword ptr [rbp - 120]
	mov qword ptr [rax], r14
	xor r15d, r15d
.L9c501:
	mov eax, r15d
	add rsp, 440
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9c516:
	cmp dword ptr [r13 + 16], 0
	js .L9c493
	mov rdi, qword ptr [r13 + 280]
	call free
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [r13 + 280], rax
	mov qword ptr [r13 + 8], 0
	mov r14, qword ptr [rbp - 80]
	jmp .L9c4f7
	.size register_vise_image, . - register_vise_image
.endif

// Forwards names of at least seven bytes to the built-in lookup.
.ifndef FROM_C_resolve_builtin_name_checked
	.section .text.resolve_builtin_name_checked,"ax",@progbits
	.globl resolve_builtin_name_checked
	.type resolve_builtin_name_checked,@function
resolve_builtin_name_checked:
	cmp rsi, 7
	.byte 0x73,0x03
	xor eax, eax
	ret
	.size resolve_builtin_name_checked, . - resolve_builtin_name_checked
.endif

// Maps a VISE:: name to a built-in function id.
.ifndef FROM_C_resolve_vise_builtin
	.section .text.resolve_vise_builtin,"ax",@progbits
	.globl resolve_vise_builtin
	.type resolve_vise_builtin,@function
resolve_vise_builtin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov eax, 1163086166
	xor eax, dword ptr [rdi]
	movzx ecx, word ptr [rdi + 4]
	xor ecx, 14906
	or ecx, eax
	je .L9c68b
.L9c67a:
	xor eax, eax
.L9c67c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9c68b:
	mov rbx, rsi
	add rbx, -6
	add r14, 6
	xor r12d, r12d
	lea r13, [rip + vise_data_1ed450]
.L9c6a0:
	mov r15, qword ptr [r12 + r13 + 8]
	mov rdi, r15
	call strlen
	cmp rax, rbx
	jne .L9c6c4
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	call strncasecmp
	test eax, eax
	je .L9c718
.L9c6c4:
	add r12, 32
	cmp r12, 416
	jne .L9c6a0
	lea rax, [rip + vise_data_1bb3c8]
	mov r15d, dword ptr [rax]
	test r15d, r15d
	jle .L9c67a
	lea r13, [rip + vise_data_1ed5f0]
.L9c6e7:
	mov r12, qword ptr [r13 + 8]
	mov rdi, r12
	call strlen
	cmp rax, rbx
	jne .L9c70a
	mov rdi, r12
	mov rsi, r14
	mov rdx, rbx
	call strncasecmp
	test eax, eax
	je .L9c737
.L9c70a:
	add r13, 24
	dec r15
	jne .L9c6e7
	jmp .L9c67a
.L9c718:
	mov rax, r13
	add r13, r12
	mov rdi, qword ptr [r12 + rax + 24]
	test rdi, rdi
	je .L9c744
	call find_script_api_function
	test rax, rax
	jne .L9c744
	jmp .L9c67a
.L9c737:
	call are_bone_overrides_available
	test al, al
	je .L9c67a
.L9c744:
	mov rax, qword ptr [r13]
	jmp .L9c67c
	.size resolve_vise_builtin, . - resolve_vise_builtin
.endif

// Runs the built-in function behind an id.
.ifndef FROM_C_call_vise_builtin
	.section .text.call_vise_builtin,"ax",@progbits
	.globl call_vise_builtin
	.type call_vise_builtin,@function
call_vise_builtin:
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
	mov r15, rdi
	mov r12d, 24
	lea r13, [rip + vise_data_1ed450]
.L9c771:
	cmp qword ptr [r12 + r13 - 24], r15
	jne .L9c78b
	mov rdi, qword ptr [r12 + r13]
	test rdi, rdi
	je .L9c7c9
	call find_script_api_function
	test rax, rax
	jne .L9c7c9
.L9c78b:
	add r12, 32
	cmp r12, 440
	jne .L9c771
	lea rax, [rip + vise_data_1bb3c8]
	mov eax, dword ptr [rax]
	test eax, eax
	jle .L9c7d3
	lea rcx, [rip + vise_data_1ed5f0]
	add rcx, 16
	xor edx, edx
.L9c7b2:
	cmp qword ptr [rcx - 16], r15
	je .L9c7d7
	inc rdx
	add rcx, 24
	cmp rax, rdx
	jne .L9c7b2
	seta al
	jmp .L9c7e0
.L9c7c9:
	mov rdi, r14
	call qword ptr [r12 + r13 - 8]
	jmp .L9c7dc
.L9c7d3:
	xor eax, eax
	jmp .L9c7e0
.L9c7d7:
	mov rdi, r14
	call qword ptr [rcx]
.L9c7dc:
	mov dword ptr [rbx], eax
	mov al, 1
.L9c7e0:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	mov ecx, dword ptr [rdi + 4]
	mov eax, 1
	cmp ecx, 3
	jb inside_9c8cc
	.size call_vise_builtin, . - call_vise_builtin
.endif

// Built-in that queues a ped spawn and marks it pending.
.ifndef FROM_C_start_ped_creation
	.section .text.start_ped_creation,"ax",@progbits
	.globl start_ped_creation
	.type start_ped_creation,@function
start_ped_creation:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov rdx, qword ptr [rdi + 16]
	test rdx, rdx
	je .L9c8c6
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 64], rdx
	movups xmm0, xmmword ptr [rbx + 24]
	movups xmmword ptr [rbp - 56], xmm0
	xorps xmm0, xmm0
	cmp ecx, 3
	je .L9c845
	movss xmm0, dword ptr [rbx + 40]
.L9c845:
	movss dword ptr [rbp - 40], xmm0
	movss xmm1, dword ptr [rbp - 56]
	andps xmm1, xmmword ptr [rip + block_16bde0]
	mov eax, 1
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L9c8c6
	movss xmm1, dword ptr [rbp - 52]
	andps xmm1, xmmword ptr [rip + block_16bde0]
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L9c8c6
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm0, xmm1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9c8c6
	movss xmm0, dword ptr [rbp - 48]
	andps xmm0, xmm1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9c8c6
	lea rdi, [rbp - 80]
	call queue_spawn_request
	mov ecx, eax
	mov qword ptr [rbx + 280], rcx
	xor ecx, ecx
	test eax, eax
	setne cl
	mov qword ptr [rbx + 272], rcx
	mov dword ptr [rbx + 8], 2
	xor eax, eax
.L9c8c6:
	add rsp, 72
	pop rbx
	pop rbp
	.globl inside_9c8cc
inside_9c8cc:
	ret
	.size start_ped_creation, . - start_ped_creation
.endif

// Built-in that returns the ped of a spawn request.
.ifndef FROM_C__CREATE_PED_POLL
	.section .text._CREATE_PED_POLL,"ax",@progbits
	.globl _CREATE_PED_POLL
	.type _CREATE_PED_POLL,@function
_CREATE_PED_POLL:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rdi + 4], 0
	je .L9c8fc
	mov edx, dword ptr [rdi + 16]
	xor eax, eax
	lea rcx, [rip + data_3b5f20]
.L9c8e3:
	mov esi, dword ptr [rax + rcx]
	test esi, esi
	je .L9c8ee
	cmp esi, edx
	je .L9c903
.L9c8ee:
	add rax, 64
	cmp rax, 4096
	jne .L9c8e3
	jmp .L9c916
.L9c8fc:
	mov eax, 1
	jmp .L9c91f
.L9c903:
	cmp dword ptr [rax + rcx + 8], 2
	jne .L9c916
	movups xmm0, xmmword ptr [rax + rcx + 48]
	movups xmmword ptr [rdi + 272], xmm0
.L9c916:
	mov dword ptr [rdi + 8], 2
	xor eax, eax
.L9c91f:
	pop rbp
	ret
	mov ecx, dword ptr [rdi + 4]
	mov eax, 1
	cmp ecx, 3
	jb inside_9ca02
	.size _CREATE_PED_POLL, . - _CREATE_PED_POLL
.endif

// Unsure: built-in that queues a spawn of kind 1.
.ifndef FROM_C_start_vehicle_creation
	.section .text.start_vehicle_creation,"ax",@progbits
	.globl start_vehicle_creation
	.type start_vehicle_creation,@function
start_vehicle_creation:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov rdx, qword ptr [rdi + 16]
	test rdx, rdx
	je .L9c9fc
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	mov byte ptr [rbp - 76], 1
	mov qword ptr [rbp - 64], rdx
	movups xmm0, xmmword ptr [rbx + 24]
	movups xmmword ptr [rbp - 56], xmm0
	xorps xmm0, xmm0
	cmp ecx, 3
	je .L9c97b
	movss xmm0, dword ptr [rbx + 40]
.L9c97b:
	movss dword ptr [rbp - 40], xmm0
	movss xmm1, dword ptr [rbp - 56]
	andps xmm1, xmmword ptr [rip + block_16bde0]
	mov eax, 1
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L9c9fc
	movss xmm1, dword ptr [rbp - 52]
	andps xmm1, xmmword ptr [rip + block_16bde0]
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L9c9fc
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm0, xmm1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9c9fc
	movss xmm0, dword ptr [rbp - 48]
	andps xmm0, xmm1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9c9fc
	lea rdi, [rbp - 80]
	call queue_spawn_request
	mov ecx, eax
	mov qword ptr [rbx + 280], rcx
	xor ecx, ecx
	test eax, eax
	setne cl
	mov qword ptr [rbx + 272], rcx
	mov dword ptr [rbx + 8], 2
	xor eax, eax
.L9c9fc:
	add rsp, 72
	pop rbx
	pop rbp
	.globl inside_9ca02
inside_9ca02:
	ret
	mov eax, 1
	cmp dword ptr [rdi + 4], 3
	jb inside_9cac1
	.size start_vehicle_creation, . - start_vehicle_creation
.endif

// Unsure: built-in that queues a spawn of kind 2.
.ifndef FROM_C_start_object_creation
	.section .text.start_object_creation,"ax",@progbits
	.globl start_object_creation
	.type start_object_creation,@function
start_object_creation:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov rcx, qword ptr [rdi + 16]
	test rcx, rcx
	je .L9cabb
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	mov byte ptr [rbp - 76], 2
	mov qword ptr [rbp - 64], rcx
	movups xmm0, xmmword ptr [rbx + 24]
	movups xmmword ptr [rbp - 56], xmm0
	movss xmm0, dword ptr [rbp - 56]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	mov eax, 1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9cabb
	movss xmm0, dword ptr [rbp - 52]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9cabb
	movss xmm0, dword ptr [rbp - 48]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9cabb
	lea rdi, [rbp - 80]
	call queue_spawn_request
	mov ecx, eax
	mov qword ptr [rbx + 280], rcx
	xor ecx, ecx
	test eax, eax
	setne cl
	mov qword ptr [rbx + 272], rcx
	mov dword ptr [rbx + 8], 2
	xor eax, eax
.L9cabb:
	add rsp, 72
	pop rbx
	pop rbp
	.globl inside_9cac1
inside_9cac1:
	ret
	mov ecx, dword ptr [rdi + 4]
	mov eax, 1
	cmp ecx, 3
	jb inside_9cb95
	.size start_object_creation, . - start_object_creation
.endif

// Built-in that queues an asynchronous spawn and returns its ticket.
.ifndef FROM_C_request_ped_spawn_async
	.section .text.request_ped_spawn_async,"ax",@progbits
	.globl request_ped_spawn_async
	.type request_ped_spawn_async,@function
request_ped_spawn_async:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov rdx, qword ptr [rdi + 16]
	test rdx, rdx
	je .L9cb8f
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	mov qword ptr [rbp - 64], rdx
	mov byte ptr [rbp - 68], 1
	movups xmm0, xmmword ptr [rbx + 24]
	movups xmmword ptr [rbp - 56], xmm0
	xorps xmm0, xmm0
	cmp ecx, 3
	je .L9cb1c
	movss xmm0, dword ptr [rbx + 40]
.L9cb1c:
	movss dword ptr [rbp - 40], xmm0
	movss xmm1, dword ptr [rbp - 56]
	andps xmm1, xmmword ptr [rip + block_16bde0]
	mov eax, 1
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L9cb8f
	movss xmm1, dword ptr [rbp - 52]
	andps xmm1, xmmword ptr [rip + block_16bde0]
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L9cb8f
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm0, xmm1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9cb8f
	movss xmm0, dword ptr [rbp - 48]
	andps xmm0, xmm1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9cb8f
	lea rdi, [rbp - 80]
	call queue_spawn_request
	mov eax, eax
	mov qword ptr [rbx + 272], rax
	mov dword ptr [rbx + 8], 1
	xor eax, eax
.L9cb8f:
	add rsp, 72
	pop rbx
	pop rbp
	.globl inside_9cb95
inside_9cb95:
	ret
	mov ecx, dword ptr [rdi + 4]
	mov eax, 1
	cmp ecx, 3
	jb inside_9cc6d
	.size request_ped_spawn_async, . - request_ped_spawn_async
.endif

// Unsure: built-in that queues an asynchronous spawn of kind 1.
.ifndef FROM_C_request_vehicle_spawn_async
	.section .text.request_vehicle_spawn_async,"ax",@progbits
	.globl request_vehicle_spawn_async
	.type request_vehicle_spawn_async,@function
request_vehicle_spawn_async:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov rdx, qword ptr [rdi + 16]
	test rdx, rdx
	je .L9cc67
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	mov al, 1
	mov byte ptr [rbp - 76], al
	mov qword ptr [rbp - 64], rdx
	mov byte ptr [rbp - 68], al
	movups xmm0, xmmword ptr [rbx + 24]
	movups xmmword ptr [rbp - 56], xmm0
	xorps xmm0, xmm0
	cmp ecx, 3
	je .L9cbf4
	movss xmm0, dword ptr [rbx + 40]
.L9cbf4:
	movss dword ptr [rbp - 40], xmm0
	movss xmm1, dword ptr [rbp - 56]
	andps xmm1, xmmword ptr [rip + block_16bde0]
	mov eax, 1
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L9cc67
	movss xmm1, dword ptr [rbp - 52]
	andps xmm1, xmmword ptr [rip + block_16bde0]
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .L9cc67
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm0, xmm1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9cc67
	movss xmm0, dword ptr [rbp - 48]
	andps xmm0, xmm1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9cc67
	lea rdi, [rbp - 80]
	call queue_spawn_request
	mov eax, eax
	mov qword ptr [rbx + 272], rax
	mov dword ptr [rbx + 8], 1
	xor eax, eax
.L9cc67:
	add rsp, 72
	pop rbx
	pop rbp
	.globl inside_9cc6d
inside_9cc6d:
	ret
	mov eax, 1
	cmp dword ptr [rdi + 4], 3
	jb inside_9cd22
	.size request_vehicle_spawn_async, . - request_vehicle_spawn_async
.endif

// Unsure: built-in that queues an asynchronous spawn of kind 2.
.ifndef FROM_C_request_object_spawn_async
	.section .text.request_object_spawn_async,"ax",@progbits
	.globl request_object_spawn_async
	.type request_object_spawn_async,@function
request_object_spawn_async:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov rcx, qword ptr [rdi + 16]
	test rcx, rcx
	je .L9cd1c
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	mov byte ptr [rbp - 76], 2
	mov qword ptr [rbp - 64], rcx
	mov byte ptr [rbp - 68], 1
	movups xmm0, xmmword ptr [rbx + 24]
	movups xmmword ptr [rbp - 56], xmm0
	movss xmm0, dword ptr [rbp - 56]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	mov eax, 1
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9cd1c
	movss xmm0, dword ptr [rbp - 52]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9cd1c
	movss xmm0, dword ptr [rbp - 48]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	je .L9cd1c
	lea rdi, [rbp - 80]
	call queue_spawn_request
	mov eax, eax
	mov qword ptr [rbx + 272], rax
	mov dword ptr [rbx + 8], 1
	xor eax, eax
.L9cd1c:
	add rsp, 72
	pop rbx
	pop rbp
	.globl inside_9cd22
inside_9cd22:
	ret
	.size request_object_spawn_async, . - request_object_spawn_async
.endif

// Built-in that returns the state and result of a spawn request.
.ifndef FROM_C__CREATE_RESULT
	.section .text._CREATE_RESULT,"ax",@progbits
	.globl _CREATE_RESULT
	.type _CREATE_RESULT,@function
_CREATE_RESULT:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rdi + 4], 0
	je .L9cd52
	mov edx, dword ptr [rdi + 16]
	xor eax, eax
	lea rcx, [rip + data_3b5f20]
.L9cd39:
	mov esi, dword ptr [rax + rcx]
	test esi, esi
	je .L9cd44
	cmp esi, edx
	je .L9cd59
.L9cd44:
	add rax, 64
	cmp rax, 4096
	jne .L9cd39
	jmp .L9cd80
.L9cd52:
	mov eax, 1
	jmp .L9cd94
.L9cd59:
	cmp byte ptr [rax + rcx + 12], 0
	je .L9cd80
	movsxd rdx, dword ptr [rax + rcx + 8]
	mov qword ptr [rdi + 272], rdx
	cmp rdx, 2
	jne .L9cd8b
	movups xmm0, xmmword ptr [rax + rcx + 48]
	movups xmmword ptr [rdi + 280], xmm0
	jmp .L9cd8b
.L9cd80:
	mov qword ptr [rdi + 272], 0
.L9cd8b:
	mov dword ptr [rdi + 8], 3
	xor eax, eax
.L9cd94:
	pop rbp
	ret
	.size _CREATE_RESULT, . - _CREATE_RESULT
.endif

// Built-in that frees a spawn request.
.ifndef FROM_C__CREATE_RELEASE
	.section .text._CREATE_RELEASE,"ax",@progbits
	.globl _CREATE_RELEASE
	.type _CREATE_RELEASE,@function
_CREATE_RELEASE:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rdi + 4], 0
	je .L9cdcb
	mov esi, dword ptr [rdi + 16]
	xor eax, eax
	lea rcx, [rip + data_3b5f20]
	xor edx, edx
.L9cdae:
	mov r8d, dword ptr [rdx + rcx]
	test r8d, r8d
	je .L9cdbc
	cmp r8d, esi
	je .L9cdd2
.L9cdbc:
	add rdx, 64
	cmp rdx, 4096
	jne .L9cdae
	jmp .L9ce0b
.L9cdcb:
	mov eax, 1
	jmp .L9ce1b
.L9cdd2:
	cmp byte ptr [rdx + rcx + 12], 0
	je .L9cded
	cmp dword ptr [rdx + rcx + 8], 1
	jne .L9cdf1
	lea rax, [rdx + rcx]
	add rax, 12
	mov byte ptr [rax], 0
	jmp .L9ce06
.L9cded:
	xor eax, eax
	jmp .L9ce0b
.L9cdf1:
	add rcx, rdx
	xorps xmm0, xmm0
	movaps xmmword ptr [rcx + 48], xmm0
	movaps xmmword ptr [rcx + 32], xmm0
	movaps xmmword ptr [rcx + 16], xmm0
	movaps xmmword ptr [rcx], xmm0
.L9ce06:
	mov eax, 1
.L9ce0b:
	mov qword ptr [rdi + 272], rax
	mov dword ptr [rdi + 8], 1
	xor eax, eax
.L9ce1b:
	pop rbp
	ret
	mov eax, 1
	cmp dword ptr [rdi + 4], 4
	.byte 0x72,0x75
	.size _CREATE_RELEASE, . - _CREATE_RELEASE
.endif

// Built-in that queues giving a weapon to an entity.
.ifndef FROM_C_request_give_weapon
	.section .text.request_give_weapon,"ax",@progbits
	.globl request_give_weapon
	.type request_give_weapon,@function
request_give_weapon:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov rcx, qword ptr [rdi + 24]
	or rcx, qword ptr [rdi + 16]
	je .L9ce97
	mov ecx, dword ptr [rbx + 32]
	test rcx, rcx
	je .L9ce97
	mov edx, 4294901760
	add edx, dword ptr [rbx + 40]
	cmp edx, 4294901761
	jb .L9ce97
	lea rax, [rbx + 16]
	xorps xmm0, xmm0
	lea rdi, [rbp - 80]
	movaps xmmword ptr [rdi], xmm0
	movaps xmmword ptr [rdi + 16], xmm0
	movaps xmmword ptr [rdi + 32], xmm0
	mov byte ptr [rdi + 4], 3
	mov qword ptr [rdi + 16], rcx
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rdi + 48], xmm0
	call queue_spawn_request
	xor ecx, ecx
	test eax, eax
	setne cl
	mov qword ptr [rbx + 272], rcx
	mov dword ptr [rbx + 8], 1
	xor eax, eax
.L9ce97:
	add rsp, 72
	pop rbx
	pop rbp
	.globl inside_9ce9d
inside_9ce9d:
	ret
	.size request_give_weapon, . - request_give_weapon
.endif

// Built-in that shows a subtitle for some time.
.ifndef FROM_C__SHOW_SUBTITLE
	.section .text._SHOW_SUBTITLE,"ax",@progbits
	.globl _SHOW_SUBTITLE
	.type _SHOW_SUBTITLE,@function
_SHOW_SUBTITLE:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	cmp byte ptr [rip + vise_byte_3b6f38], 0
	je .L9cf09
.L9ceb3:
	mov esi, dword ptr [rbx + 4]
	mov eax, 1
	test esi, esi
	je .L9cf02
	mov rcx, qword ptr [rbx + 16]
	test rcx, rcx
	je .L9cf02
	mov edx, 5000
	cmp esi, 1
	je .L9cee4
	mov eax, dword ptr [rbx + 24]
	mov esi, 30000
	cmp eax, esi
	cmovl esi, eax
	test eax, eax
	cmovg edx, esi
.L9cee4:
	call qword ptr [rip + vise_long_3b6f30]
	mov dword ptr [rip + vise_int_3b6f3c], eax
	mov eax, eax
	mov qword ptr [rbx + 272], rax
	mov dword ptr [rbx + 8], 1
	xor eax, eax
.L9cf02:
	add rsp, 40
	pop rbx
	pop rbp
	ret
.L9cf09:
	lea rdi, [rip + aHudsubtitle]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b6f30], rax
	mov byte ptr [rip + vise_byte_3b6f38], 1
	jmp .L9ceb3
	.size _SHOW_SUBTITLE, . - _SHOW_SUBTITLE
.endif

// Built-in that clears a subtitle.
.ifndef FROM_C__CLEAR_SUBTITLE
	.section .text._CLEAR_SUBTITLE,"ax",@progbits
	.globl _CLEAR_SUBTITLE
	.type _CLEAR_SUBTITLE,@function
_CLEAR_SUBTITLE:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	cmp byte ptr [rip + vise_byte_3b6f48], 0
	je .L9cf72
.L9cf3a:
	cmp dword ptr [rbx + 4], 0
	je .L9cf48
	mov rcx, qword ptr [rbx + 16]
	test ecx, ecx
	jne .L9cf4e
.L9cf48:
	mov ecx, dword ptr [rip + vise_int_3b6f3c]
.L9cf4e:
	call qword ptr [rip + vise_long_3b6f40]
	xor ecx, ecx
	test eax, eax
	setne cl
	mov qword ptr [rbx + 272], rcx
	mov dword ptr [rbx + 8], 1
	xor eax, eax
	add rsp, 40
	pop rbx
	pop rbp
	ret
.L9cf72:
	lea rdi, [rip + aHudsubtitlecle]
	call find_script_api_function
	mov qword ptr [rip + vise_long_3b6f40], rax
	mov byte ptr [rip + vise_byte_3b6f48], 1
	jmp .L9cf3a
	.size _CLEAR_SUBTITLE, . - _CLEAR_SUBTITLE
.endif

// Builds and returns the ped bone function table.
.ifndef FROM_C_get_vise_ped_bone_table
	.section .text.get_vise_ped_bone_table,"ax",@progbits
	.globl get_vise_ped_bone_table
	.type get_vise_ped_bone_table,@function
get_vise_ped_bone_table:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rip + vise_long_3b6f50], 0
	jne .L9d272
	lea rax, [rip + vise_long_3b6f50]
	mov qword ptr [rip + vise_long_3b6f50], 96
	mov qword ptr [rip + vise_long_3b6f58], rax
	lea rax, [rip + set_ped_bone_table_entry]
	mov qword ptr [rip + vise_long_3b6f60], rax
	lea rax, [rip + clear_all_bone_overrides]
	mov qword ptr [rip + vise_long_3b6f68], rax
	lea rax, [rip + clear_bone_overrides_by_type]
	mov qword ptr [rip + vise_long_3b6f70], rax
	lea rax, [rip + check_bone_ped_if_set]
	mov qword ptr [rip + vise_long_3b6f78], rax
	lea rax, [rip + set_ped_bone_table_blended]
	mov qword ptr [rip + vise_long_3b6f80], rax
	lea rax, [rip + clear_ped_bone_overrides]
	mov qword ptr [rip + vise_long_3b6f88], rax
	lea rax, [rip + clear_ped_bone_override]
	mov qword ptr [rip + vise_long_3b6f90], rax
	lea rax, [rip + get_bone_count_if_valid]
	mov qword ptr [rip + vise_long_3b6f98], rax
	lea rax, [rip + reject_bone_batch_call]
	mov qword ptr [rip + vise_long_3b6fa0], rax
	lea rax, [rip + apply_ped_bone_transform]
	mov qword ptr [rip + vise_long_3b6fa8], rax
.L9d272:
	lea rax, [rip + vise_long_3b6f50]
	pop rbp
	ret
	.size get_vise_ped_bone_table, . - get_vise_ped_bone_table
.endif

// Writes a size when the buffer has at least 16 bytes.
.ifndef FROM_C_write_weapon_table_size
	.section .text.write_weapon_table_size,"ax",@progbits
	.globl write_weapon_table_size
	.type write_weapon_table_size,@function
write_weapon_table_size:
	push rbp
	mov rbp, rsp
	cmp esi, 16
	jae .L9e60f
	xor eax, eax
	pop rbp
	ret
.L9e60f:
	lea rdx, [rip + vise_data_1ed698]
	mov ecx, 104
	pop rbp
	jmp write_capped_size
	.size write_weapon_table_size, . - write_weapon_table_size
.endif

// Handles opening, input and drawing of the plugins' script windows.
.ifndef FROM_C_update_vise_script_windows
	.section .text.update_vise_script_windows,"ax",@progbits
	.globl update_vise_script_windows
	.type update_vise_script_windows,@function
update_vise_script_windows:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	movss dword ptr [rbp - 44], xmm1
	movss dword ptr [rbp - 48], xmm0
	mov r14d, edi
	test edi, edi
	je .L9f28f
	cmp byte ptr [rip + vise_byte_3b93d5], 0
	jne .L9f28f
	mov byte ptr [rip + vise_byte_3b93d5], 1
	lea rdi, [rip + aTheScriptsWind]
	xor eax, eax
	call write_log_line_cc1cc
	lea rdi, [rip + aShownotificati]
	call find_script_api_function
	lea rcx, [rip + aScriptWindowsT]
	call rax
.L9f28f:
	call forward_to_query_2a930
	mov ebx, eax
	mov r13d, dword ptr [rip + vise_int_3b93d0]
	not r13d
	cmp byte ptr [rip + vise_byte_3b93d6], 0
	je .L9f2c7
	mov eax, dword ptr [rip + vise_int_1ed7b0]
	sub eax, dword ptr [rip + vise_int_3b93d8]
	cmp eax, 3
	jb .L9f2c7
	cmp dword ptr [rip + vise_int_3b93dc], 0
	sete r15b
	jmp .L9f2ca
.L9f2c7:
	xor r15d, r15d
.L9f2ca:
	and r13d, ebx
	mov r12b, byte ptr [rip + vise_byte_3b93d4]
	mov dword ptr [rip + vise_int_3b93d0], ebx
	test r14b, r14b
	je .L9f32c
	mov edi, 45
	call forward_to_query_13de0
	mov byte ptr [rip + vise_byte_3b93d4], al
	test r12b, r12b
	jne .L9f333
	test al, al
	je .L9f333
	mov r12b, byte ptr [rip + vise_byte_3b93d6]
	xor r12b, 1
	mov byte ptr [rip + vise_byte_3b93d6], r12b
	mov eax, dword ptr [rip + vise_int_1ed7b0]
	mov dword ptr [rip + vise_int_3b93d8], eax
	xor eax, eax
	mov dword ptr [rip + vise_int_3b93e0], eax
	mov dword ptr [rip + vise_int_3b93e4], eax
	mov dword ptr [rip + vise_int_3b93e8], eax
	jmp .L9f379
.L9f32c:
	mov byte ptr [rip + vise_byte_3b93d4], 0
.L9f333:
	test r15b, r15b
	je .L9f356
	mov byte ptr [rip + vise_byte_3b93d6], 0
	lea rdi, [rip + aNoScriptHasAWi]
	xor eax, eax
	call write_log_line_cc1cc
	mov r12b, byte ptr [rip + vise_byte_3b93d6]
	jmp .L9f379
.L9f356:
	cmp byte ptr [rip + vise_byte_3b93d6], 0
	je .L9f376
	test r14b, r14b
	je .L9f36f
	mov eax, r13d
	mov r12b, 1
	and eax, 32
	je .L9f379
.L9f36f:
	mov byte ptr [rip + vise_byte_3b93d6], 0
.L9f376:
	xor r12d, r12d
.L9f379:
	inc dword ptr [rip + vise_int_1ed7b0]
	mov eax, dword ptr [rip + vise_int_3b93ec]
	xor rax, 1
	mov dword ptr [rip + vise_int_3b93ec], eax
	imul rcx, rax, 10248
	lea r14, [rip + vise_data_3b93f0]
	xor eax, eax
	mov dword ptr [rcx + r14 + 10240], eax
	mov dword ptr [rip + vise_int_3b93dc], eax
	mov dword ptr [rip + vise_int_3be400], eax
	mov dword ptr [rip + vise_int_3be404], eax
	lea rdi, [rip + vise_data_3be410]
	lea rsi, [rip + vise_data_1bb400]
	mov ecx, 12
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rip + vise_int_1ed7b8], xmm0
	mulss xmm0, dword ptr [rip + vise_int_16c6a0]
	divss xmm0, dword ptr [rip + int_16c76c]
	movss xmm1, dword ptr [rbp - 48]
	movss dword ptr [rip + vise_int_1ed7b4], xmm1
	movss dword ptr [rip + vise_int_1ed7bc], xmm0
	mulss xmm0, dword ptr [rip + int_16c658]
	movss dword ptr [rip + vise_int_3be470], xmm0
	movss dword ptr [rip + vise_int_3be474], xmm0
	mov dword ptr [rip + vise_int_3be478], eax
	test r12b, r12b
	je .L9f46e
	mov edi, 4294967295
	call ignore_value_hook
	mov eax, dword ptr [rip + vise_int_3b93ec]
	xor rax, 1
	imul rcx, rax, 10248
	mov eax, r13d
	shr al, 6
	and al, 1
	mov byte ptr [rip + vise_byte_3be47c], al
	mov dword ptr [rip + vise_int_3be480], 0
	xor eax, eax
	test bl, 8
	sete dl
	test bl, 4
	je .L9f486
	movss xmm0, dword ptr [rip + int_16c900]
	jmp .L9f494
.L9f46e:
	mov byte ptr [rip + vise_byte_3be47c], 0
	mov dword ptr [rip + vise_int_3be480], eax
	mov dword ptr [rip + vise_int_3b93e8], eax
	jmp .L9f6ea
.L9f486:
	mov al, dl
	lea rdx, [rip + vise_data_16d260]
	movss xmm0, dword ptr [rdx + 4*rax]
.L9f494:
	movss dword ptr [rip + vise_int_3be4b0], xmm0
	mov eax, dword ptr [rcx + r14 + 10240]
	test rax, rax
	je .L9f4cf
	add r14, rcx
	test eax, eax
	jle .L9f4dc
	mov edx, dword ptr [rip + vise_int_3b93e0]
	xor ecx, ecx
	mov rsi, r14
.L9f4bb:
	cmp dword ptr [rsi], edx
	je .L9f4de
	inc rcx
	add rsi, 40
	cmp rax, rcx
	jne .L9f4bb
	mov ecx, eax
	jmp .L9f4de
.L9f4cf:
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	jmp .L9f60a
.L9f4dc:
	xor ecx, ecx
.L9f4de:
	mov edx, dword ptr [rip + vise_int_3b93e4]
	lea r15d, [rax - 1]
	cmp edx, eax
	cmovl r15d, edx
	cmp ecx, eax
	cmovne r15d, ecx
	and ebx, 61440
	call get_game_tick_time
	cmp ebx, dword ptr [rip + vise_int_3be9c0]
	jne .L9f522
	xor esi, esi
	test ebx, ebx
	je .L9f53c
	cmp eax, dword ptr [rip + vise_int_3be9c4]
	js .L9f53c
	add eax, 70
	mov dword ptr [rip + vise_int_3be9c4], eax
	mov esi, ebx
	jmp .L9f53c
.L9f522:
	mov dword ptr [rip + vise_int_3be9c0], ebx
	add eax, 350
	mov dword ptr [rip + vise_int_3be9c4], eax
	mov esi, r13d
	and esi, 61440
.L9f53c:
	xor edx, edx
	cmp esi, 32768
	adc edx, -1
	bt esi, 13
	mov eax, 1
	cmovb edx, eax
	mov ecx, esi
	shl ecx, 19
	sar ecx, 31
	bt esi, 14
	cmovb ecx, eax
	test ecx, ecx
	je .L9f6ff
	xor r8d, r8d
	test esi, r13d
	setne r8b
	mov rdi, r14
	mov esi, r15d
	xor edx, edx
.L9f57c:
	call move_vise_widget_focus
	mov r15d, eax
.L9f584:
	movsxd rax, r15d
	lea rcx, [rax + 4*rax]
	mov edx, dword ptr [r14 + 8*rcx]
	mov dword ptr [rip + vise_int_3b93e0], edx
	mov dword ptr [rip + vise_int_3b93e4], eax
	mov rax, qword ptr [r14 + 8*rcx + 8]
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	cmp byte ptr [rax + 41], 0
	je .L9f60a
	movss xmm4, dword ptr [rip + int_16c658]
	mulss xmm4, xmm0
	movss xmm1, dword ptr [rax + 8]
	movss xmm2, dword ptr [rax + 16]
	addss xmm2, xmm1
	movss xmm3, dword ptr [rip + vise_int_1ed7b4]
	subss xmm3, xmm4
	ucomiss xmm2, xmm3
	jbe .L9f5ed
	subss xmm2, xmm3
	addss xmm2, dword ptr [rip + vise_int_3b93e8]
	movss dword ptr [rip + vise_int_3b93e8], xmm2
.L9f5ed:
	ucomiss xmm4, xmm1
	jbe .L9f60a
	subss xmm4, xmm1
	movss xmm1, dword ptr [rip + vise_int_3b93e8]
	subss xmm1, xmm4
	movss dword ptr [rip + vise_int_3b93e8], xmm1
.L9f60a:
	mulss xmm0, dword ptr [rip + int_16c6d0]
	movss dword ptr [rbp - 44], xmm0
	lea rbx, [rip + aArrowsGoXChoos]
	mov esi, 72
	mov rdi, rbx
	call get_text_width
	movss xmm3, dword ptr [rip + vise_int_1ed7b4]
	subss xmm3, xmm0
	mulss xmm3, dword ptr [rip + int_16c700]
	movss xmm1, dword ptr [rip + vise_int_16c964]
	movss xmm2, dword ptr [rbp - 44]
	mulss xmm1, xmm2
	addss xmm1, dword ptr [rip + vise_int_1ed7b8]
	movaps xmm4, xmm1
	movaps xmm1, xmm3
	movss dword ptr [rbp - 48], xmm3
	subss xmm1, xmm2
	lea rdi, [rbp - 68]
	movss dword ptr [rdi], xmm1
	movss xmm1, dword ptr [rip + vise_int_16c584]
	mulss xmm1, xmm2
	movss dword ptr [rbp - 52], xmm4
	addss xmm1, xmm4
	movss dword ptr [rdi + 4], xmm1
	addss xmm0, xmm3
	addss xmm0, xmm2
	movss dword ptr [rdi + 8], xmm0
	movss xmm0, dword ptr [rip + vise_int_16c8b4]
	mulss xmm0, xmm2
	addss xmm0, xmm4
	movss dword ptr [rdi + 12], xmm0
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	mulss xmm0, dword ptr [rip + int_16c680]
	lea rsi, [rip + vise_data_1bb4ac]
	call draw_bordered_box
	lea rdx, [rip + vise_data_1bb410]
	mov esi, 72
	movss xmm0, dword ptr [rbp - 48]
	movss xmm1, dword ptr [rbp - 52]
	mov rdi, rbx
	movss xmm2, dword ptr [rbp - 44]
	call draw_overlay_text_9426c
.L9f6ea:
	test r12b, r12b
	setne al
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9f6ff:
	test edx, edx
	je .L9f584
	movsxd rax, r15d
	lea rax, [rax + 4*rax]
	cmp byte ptr [r14 + 8*rax + 32], 0
	je .L9f721
	mov dword ptr [rip + vise_int_3be480], edx
	jmp .L9f584
.L9f721:
	xor r8d, r8d
	test esi, r13d
	setne r8b
	mov rdi, r14
	mov esi, r15d
	xor ecx, ecx
	jmp .L9f57c
	.size update_vise_script_windows, . - update_vise_script_windows
.endif

// Draws one script window with its title and content.
.ifndef FROM_C_draw_vise_window
	.section .text.draw_vise_window,"ax",@progbits
	.globl draw_vise_window
	.type draw_vise_window,@function
draw_vise_window:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 296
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
	test rdx, rdx
	lea rbx, [rip + aVise_0]
	cmovne rbx, rdx
	mov r14d, dword ptr [rip + vise_int_3be400]
	cmp r14d, 4
	jge .L9f7f3
	movaps xmmword ptr [rbp - 320], xmm3
	movaps xmmword ptr [rbp - 256], xmm2
	lea rsi, [rip + vise_text_15850f]
	mov rdi, rbx
	call import_thunk_libc_1b8
	test rax, rax
	cmove rax, rbx
	mov dl, byte ptr [rax]
	test dl, dl
	je .L9f802
	inc rax
	mov ecx, 2166136261
.L9f7dd:
	movzx edx, dl
	xor edx, ecx
	imul ecx, edx, 16777619
	mov dl, byte ptr [rax]
	inc rax
	test dl, dl
	jne .L9f7dd
	jmp .L9f807
.L9f7f3:
	inc r14d
	mov dword ptr [rip + vise_int_3be400], r14d
	jmp .L9f8ef
.L9f802:
	mov ecx, 2166136261
.L9f807:
	mov r10d, dword ptr [rbp + 64]
	cmp ecx, 1
	adc ecx, 0
	mov edx, dword ptr [rip + vise_int_1ed7b0]
	xor r13d, r13d
	lea rax, [rip + vise_data_3be9d0]
	xor r8d, r8d
.L9f824:
	cmp dword ptr [r8 + rax], ecx
	je .L9f883
	mov r9d, dword ptr [r8 + rax + 4]
	cmp r9d, edx
	je .L9f843
	test r13, r13
	je .L9f83f
	cmp r9d, dword ptr [r13 + 4]
	jae .L9f843
.L9f83f:
	lea r13, [rax + r8]
.L9f843:
	add r8, 96
	cmp r8, 3072
	jne .L9f824
	test r13, r13
	je .L9f88b
	xorps xmm0, xmm0
	movups xmmword ptr [r13 + 80], xmm0
	movups xmmword ptr [r13 + 68], xmm0
	movups xmmword ptr [r13 + 52], xmm0
	movups xmmword ptr [r13 + 36], xmm0
	movups xmmword ptr [r13 + 20], xmm0
	movups xmmword ptr [r13 + 4], xmm0
	mov dword ptr [r13], ecx
	mov r14d, dword ptr [rip + vise_int_3be400]
	jmp .L9f88e
.L9f883:
	add rax, r8
	mov r13, rax
	jmp .L9f88e
.L9f88b:
	xor r13d, r13d
.L9f88e:
	lea eax, [r14 + 1]
	mov dword ptr [rip + vise_int_3be400], eax
	cmp r14d, 3
	jg .L9f8ac
	movsxd rax, r14d
	lea rcx, [rip + vise_data_3be490]
	mov qword ptr [rcx + 8*rax], r13
.L9f8ac:
	test r13, r13
	je .L9f8ef
	inc dword ptr [rip + vise_int_3b93dc]
	mov r12d, dword ptr [r13 + 4]
	mov r15d, dword ptr [rip + vise_int_1ed7b0]
	mov r14d, 1
	cmp r12d, r15d
	je .L9f8f2
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	test r10b, 1
	movaps xmmword ptr [rbp - 304], xmm0
	je .L9f94b
	xorps xmm0, xmm0
	movss dword ptr [rbp - 228], xmm0
	jmp .L9f95f
.L9f8ef:
	xor r14d, r14d
.L9f8f2:
	mov eax, r14d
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
	add rsp, 296
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9f94b:
	movss xmm1, dword ptr [rip + vise_int_16c6d4]
	mulss xmm1, xmm0
	movss dword ptr [rbp - 228], xmm1
.L9f95f:
	mov rdi, rbx
	call get_label_visible_length
	mov qword ptr [rbp - 280], rax
	inc r12d
	cmp r12d, r15d
	je .L9f986
	mov dword ptr [r13 + 32], 0
	mov qword ptr [r13 + 24], 0
.L9f986:
	movss xmm5, dword ptr [rip + int_16c658]
	movaps xmm7, xmmword ptr [rbp - 304]
	mulss xmm5, xmm7
	mov dword ptr [r13 + 4], r15d
	xorps xmm1, xmm1
	xorps xmm2, xmm2
	movss xmm0, dword ptr [rbp + 56]
	cmpltps xmm2, xmm0
	movss xmm6, dword ptr [rbp + 48]
	cmpltps xmm1, xmm6
	andps xmm1, xmm2
	movd eax, xmm1
	mov edx, dword ptr [rbp + 64]
	test dl, 16
	sete cl
	and cl, al
	mov byte ptr [r13 + 40], cl
	je .L9f9e2
	movsldup xmm1, xmm7
	insertps xmm6, xmm0, 16
	mulps xmm6, xmm1
	movss dword ptr [r13 + 16], xmm6
	jmp .L9fa25
.L9f9e2:
	movss xmm6, dword ptr [r13 + 24]
	movss xmm1, dword ptr [r13 + 28]
	movss dword ptr [r13 + 16], xmm6
	movss xmm2, dword ptr [rip + vise_int_1ed7b8]
	movaps xmm3, xmm5
	addss xmm3, xmm5
	subss xmm2, xmm3
	movaps xmm3, xmm1
	cmpunordss xmm3, xmm1
	movaps xmm4, xmm3
	andps xmm4, xmm2
	minss xmm2, xmm1
	andnps xmm3, xmm2
	orps xmm3, xmm4
	insertps xmm6, xmm3, 16
.L9fa25:
	movss xmm8, dword ptr [rbp - 228]
	movaps xmm0, xmmword ptr [rbp - 256]
	movaps xmm4, xmmword ptr [rbp - 320]
	movshdup xmm1, xmm6
	movss dword ptr [r13 + 20], xmm1
	xorps xmm2, xmm2
	ucomiss xmm6, xmm2
	setbe al
	setbe byte ptr [r13 + 42]
	xorps xmm3, xmm3
	cmpnleps xmm3, xmm4
	cmpnleps xmm2, xmm0
	orps xmm2, xmm3
	movd ecx, xmm2
	and cl, 1
	mov byte ptr [r13 + 41], cl
	je .L9fade
	movss xmm2, dword ptr [rip + vise_int_3be470]
	ucomiss xmm2, xmm5
	jbe .L9fb29
	movaps xmm3, xmm1
	addss xmm3, xmm2
	movss xmm4, dword ptr [rip + vise_int_1ed7b8]
	subss xmm4, xmm5
	ucomiss xmm3, xmm4
	movss xmm9, dword ptr [rip + vise_int_3be474]
	jbe .L9fb32
	movss xmm2, dword ptr [rip + int_16c6d0]
	mulss xmm2, xmm7
	addss xmm2, dword ptr [rip + vise_int_3be478]
	addss xmm9, xmm2
	movss dword ptr [rip + vise_int_3be474], xmm9
	movss dword ptr [rip + vise_int_3be470], xmm5
	mov dword ptr [rip + vise_int_3be478], 0
	movaps xmm2, xmm5
	jmp .L9fb32
.L9fade:
	movsldup xmm2, xmm7
	insertps xmm0, xmm4, 16
	mulps xmm0, xmm2
	movss xmm2, dword ptr [rip + vise_int_1ed7b4]
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x21,0x15,0xbb,0xdc,0x14,0x00,0x10
.else
	.byte 0x66,0x0f,0x3a,0x21,0x15,0x8b,0xdd,0x14,0x00,0x10
.endif
	subps xmm2, xmm6
	movaps xmm9, xmm2
	minps xmm9, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm9, xmm2, xmm0
	xorps xmm0, xmm0
	maxps xmm0, xmm9
	cmpordps xmm9, xmm9
	andps xmm9, xmm0
	movlps qword ptr [r13 + 8], xmm9
	jmp .L9fb9a
.L9fb29:
	movss xmm9, dword ptr [rip + vise_int_3be474]
.L9fb32:
	xorps xmm0, xmm0
	ucomiss xmm6, xmm0
	subss xmm9, dword ptr [rip + vise_int_3b93e8]
	movss dword ptr [r13 + 8], xmm9
	movss dword ptr [r13 + 12], xmm2
	insertps xmm9, xmm2, 16
	jbe .L9fb9a
	movss xmm0, dword ptr [rip + int_16c6d0]
	mulss xmm0, xmm7
	addss xmm0, xmm1
	addss xmm2, xmm0
	movss dword ptr [rip + vise_int_3be470], xmm2
	movss xmm0, dword ptr [rip + vise_int_3be478]
	movaps xmm2, xmm6
	maxss xmm2, xmm0
	cmpunordss xmm0, xmm0
	movaps xmm3, xmm0
	andps xmm3, xmm6
	andnps xmm0, xmm2
	orps xmm0, xmm3
	movss dword ptr [rip + vise_int_3be478], xmm0
.L9fb9a:
	xorps xmm0, xmm0
	ucomiss xmm6, xmm0
	movshdup xmm2, xmm9
	addps xmm6, xmm9
	movaps xmm3, xmm9
	movlhps xmm3, xmm6
	movaps xmmword ptr [rbp - 272], xmm3
	addss xmm2, xmm8
	movaps xmm10, xmm7
	shufps xmm10, xmm7, 0
	insertps xmm3, xmm2, 16
	movaps xmm2, xmmword ptr [rip + vise_block_16b430]
	mulps xmm2, xmm10
	addps xmm2, xmm3
	movups xmmword ptr [r13 + 44], xmm2
	ja .L9fc04
	movss xmm3, dword ptr [rip + vise_int_1ed7b4]
	movss xmm4, dword ptr [rip + vise_int_1ed7b8]
	extractps dword ptr [r13 + 48], xmm2, 1
	movss dword ptr [r13 + 52], xmm3
	movss dword ptr [r13 + 56], xmm4
.L9fc04:
	movss xmm3, dword ptr [r13 + 28]
	movss xmm4, dword ptr [r13 + 32]
	subss xmm3, xmm1
	movaps xmm5, xmm4
	cmpunordss xmm5, xmm4
	movaps xmm1, xmm5
	andps xmm1, xmm3
	minss xmm3, xmm4
	andnps xmm5, xmm3
	orps xmm5, xmm1
	maxss xmm5, xmm0
	movss dword ptr [r13 + 32], xmm5
	movss dword ptr [r13 + 64], xmm2
	movss dword ptr [r13 + 60], xmm2
	movss dword ptr [r13 + 36], xmm5
	movshdup xmm1, xmm2
	subss xmm1, xmm5
	movss dword ptr [r13 + 68], xmm1
	xor ecx, ecx
	mov dword ptr [r13 + 72], ecx
	movss dword ptr [r13 + 76], xmm2
	movss dword ptr [r13 + 80], xmm1
	mov dword ptr [r13 + 84], ecx
	ucomiss xmm8, xmm0
	movaps xmm0, xmm9
	jbe .L9fcf4
	movss xmm0, dword ptr [rip + int_16c6d0]
	mulss xmm0, xmm7
	movaps xmm1, xmm0
	addss xmm1, xmm9
	movss dword ptr [rbp - 232], xmm1
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 280]
	movaps xmmword ptr [rbp - 256], xmm6
	movaps xmmword ptr [rbp - 320], xmm9
	movaps xmmword ptr [rbp - 336], xmm10
	call get_text_width
	movaps xmm10, xmmword ptr [rbp - 336]
	movaps xmm9, xmmword ptr [rbp - 320]
	movss xmm8, dword ptr [rbp - 228]
	movaps xmm7, xmmword ptr [rbp - 304]
	mov edx, dword ptr [rbp + 64]
	movaps xmm6, xmmword ptr [rbp - 256]
	addss xmm0, dword ptr [rbp - 232]
	movss xmm1, dword ptr [r13 + 68]
	mov al, byte ptr [r13 + 42]
.L9fcf4:
	movss dword ptr [r13 + 88], xmm0
	movss dword ptr [r13 + 92], xmm1
	test al, al
	jne .L9f8f2
	test dl, 8
	jne .L9fd74
	movddup xmm0, xmm6
	subps xmm9, xmm10
	addps xmm0, xmm10
	movsd xmm0, xmm9
	lea rdi, [rbp - 352]
	movapd xmmword ptr [rdi], xmm0
	movss xmm0, dword ptr [rip + int_16c680]
	mulss xmm0, xmm7
	movss dword ptr [rbp - 256], xmm0
	lea rsi, [rip + vise_data_3be450]
	call draw_bordered_box
	lea rsi, [rip + vise_data_3be410]
	lea rdi, [rbp - 272]
	movss xmm0, dword ptr [rbp - 256]
	call draw_bordered_box
	movss xmm8, dword ptr [rbp - 228]
	movaps xmm7, xmmword ptr [rbp - 304]
.L9fd74:
	xorps xmm0, xmm0
	ucomiss xmm8, xmm0
	jbe .L9f8f2
	movsd xmm0, qword ptr [rbp - 272]
	lea rdi, [rbp - 352]
	movsd qword ptr [rdi], xmm0
	movss xmm1, dword ptr [rbp - 264]
	movss dword ptr [rdi + 8], xmm1
	movshdup xmm0, xmm0
	addss xmm8, xmm0
	movss dword ptr [rdi + 12], xmm8
	movss xmm0, dword ptr [rip + int_16c680]
	mulss xmm0, xmm7
	lea rsi, [rip + vise_data_3be460]
	call draw_bordered_box
	movss xmm0, dword ptr [rip + int_16c5f8]
	movaps xmm2, xmmword ptr [rbp - 304]
	mulss xmm0, xmm2
	addss xmm0, dword ptr [rbp - 272]
	movss xmm1, dword ptr [rip + int_16c7a8]
	mulss xmm1, xmm2
	addss xmm1, dword ptr [rbp - 268]
	mulss xmm2, dword ptr [rip + int_16c6d0]
	lea rdx, [rip + vise_data_3be420]
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 280]
	call draw_overlay_text_9426c
	jmp .L9f8f2
	.size draw_vise_window, . - draw_vise_window
.endif

// Returns a widget label's length before its id marker.
.ifndef FROM_C_get_label_visible_length
	.section .text.get_label_visible_length,"ax",@progbits
	.globl get_label_visible_length
	.type get_label_visible_length,@function
get_label_visible_length:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rsi, [rip + vise_text_168a05]
	call import_thunk_libc_1b8
	test rax, rax
	je .L9fe3e
	sub rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L9fe3e:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp strlen
	.size get_label_visible_length, . - get_label_visible_length
.endif

// Unsure: pops the window stack and updates the layout cursor.
.ifndef FROM_C_end_vise_window_group
	.section .text.end_vise_window_group,"ax",@progbits
	.globl end_vise_window_group
	.type end_vise_window_group,@function
end_vise_window_group:
	push rbp
	mov rbp, rsp
	mov ecx, dword ptr [rip + vise_int_3be400]
	lea eax, [rcx - 1]
	cmp eax, 3
	ja .L9febc
	mov ecx, eax
	lea rdx, [rip + vise_data_3be490]
	mov rcx, qword ptr [rdx + 8*rcx]
	test rcx, rcx
	je .L9fec0
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	movss xmm1, dword ptr [rip + int_16ca00]
	mulss xmm1, xmm0
	addss xmm1, dword ptr [rcx + 88]
	subss xmm1, dword ptr [rcx + 8]
	xorps xmm2, xmm2
	maxss xmm1, xmm2
	movss dword ptr [rcx + 24], xmm1
	movss xmm1, dword ptr [rcx + 92]
	addss xmm1, dword ptr [rcx + 36]
	mulss xmm0, dword ptr [rip + int_16c5b0]
	addss xmm0, xmm1
	subss xmm0, dword ptr [rcx + 12]
	movss dword ptr [rcx + 28], xmm0
	jmp .L9fec0
.L9febc:
	test ecx, ecx
	jle .L9fec6
.L9fec0:
	mov dword ptr [rip + vise_int_3be400], eax
.L9fec6:
	pop rbp
	ret
	mov eax, dword ptr [rip + vise_int_3be400]
	dec eax
	cmp eax, 3
	ja inside_a021d
	.size end_vise_window_group, . - end_vise_window_group
.endif

// Widget function that draws text in the current window.
.ifndef FROM_C_draw_vise_window_text
	.section .text.draw_vise_window_text,"ax",@progbits
	.globl draw_vise_window_text
	.type draw_vise_window_text,@function
draw_vise_window_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 296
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
	mov eax, eax
	lea rcx, [rip + vise_data_3be490]
	mov r12, qword ptr [rcx + 8*rax]
	test r12, r12
	je .La01c8
	test rdx, rdx
	lea rbx, [rip + data_15b0c2]
	cmovne rbx, rdx
	mov qword ptr [rbp - 248], rbx
	movss xmm2, dword ptr [rip + vise_int_1ed7bc]
	movss xmm0, dword ptr [rip + int_16c6d0]
	mulss xmm0, xmm2
	movaps xmmword ptr [rbp - 336], xmm0
	movss dword ptr [rbp - 236], xmm0
	movss xmm1, dword ptr [rip + vise_int_16c6d4]
	mulss xmm1, xmm2
	movss xmm0, dword ptr [rip + int_16c7a8]
	movss dword ptr [rbp - 228], xmm2
	mulss xmm0, xmm2
	cmpless xmm1, dword ptr [r12 + 72]
	andps xmm1, xmm0
	movaps xmmword ptr [rbp - 320], xmm1
	movss dword ptr [rbp - 232], xmm1
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	mov r13d, 1
	lea r14, [rip + data_1632a9]
.L9ffd0:
	mov rdi, rbx
	mov rsi, r14
	call count_leading_delimiter_chars
	mov r15, rax
	movss xmm0, dword ptr [rbp - 228]
	mulss xmm0, dword ptr [rip + int_16c6d0]
	mov rdi, rbx
	mov rsi, rax
	call get_text_width
	movaps xmm3, xmmword ptr [rbp - 272]
	movaps xmm1, xmm3
	cmpunordss xmm1, xmm3
	movaps xmm2, xmm1
	andps xmm2, xmm0
	maxss xmm0, xmm3
	andnps xmm1, xmm0
	orps xmm1, xmm2
	movaps xmm7, xmm1
	cmp byte ptr [rbx + r15], 0
	je .La0044
	movaps xmmword ptr [rbp - 272], xmm7
	add rbx, r15
	inc rbx
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	movss dword ptr [rbp - 228], xmm0
	inc r13d
	jmp .L9ffd0
.La0044:
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r13d
	movaps xmm4, xmmword ptr [rbp - 336]
	mulss xmm4, xmm0
	addss xmm4, dword ptr [rbp - 320]
	movsd xmm2, qword ptr [r12 + 64]
	movshdup xmm1, xmm2
	insertps xmm7, xmm4, 16
	addps xmm7, xmm2
	movss dword ptr [r12 + 76], xmm7
	movss dword ptr [r12 + 80], xmm1
	movss xmm0, dword ptr [r12 + 72]
	insertps xmm0, dword ptr [r12 + 88], 16
	insertps xmm4, xmm7, 28
	movaps xmm3, xmm4
	maxps xmm3, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm3, xmm4, xmm0
	movlps qword ptr [r12 + 84], xmm3
	movss xmm0, dword ptr [r12 + 92]
	movaps xmm4, xmm1
	addss xmm4, xmm3
	movaps xmm5, xmm0
	cmpunordss xmm5, xmm0
	movaps xmm6, xmm5
	andps xmm6, xmm4
	maxss xmm4, xmm0
	andnps xmm5, xmm4
	orps xmm5, xmm6
	movss dword ptr [r12 + 92], xmm5
	movss xmm0, dword ptr [r12 + 60]
	movss dword ptr [r12 + 64], xmm0
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	mulss xmm0, dword ptr [rip + int_16c680]
	addss xmm0, xmm3
	addss xmm0, xmm1
	movss dword ptr [r12 + 68], xmm0
	mov dword ptr [r12 + 72], 0
	movaps xmm0, xmm2
	movlhps xmm0, xmm7
	lea rax, [rbp - 352]
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rbp - 304], rax
	lea rax, [rbp - 232]
	mov qword ptr [rbp - 296], rax
	lea rax, [rbp - 248]
	mov qword ptr [rbp - 288], rax
	lea rax, [rbp - 236]
	mov qword ptr [rbp - 280], rax
	cmp byte ptr [r12 + 42], 0
	jne .La01c8
	lea rdi, [r12 + 44]
	movss xmm3, dword ptr [rdi]
	ucomiss xmm3, xmm7
	jae .La01c8
	movss xmm4, dword ptr [r12 + 52]
	ucomiss xmm2, xmm4
	jae .La01c8
	movss xmm5, dword ptr [r12 + 48]
	movshdup xmm0, xmm7
	ucomiss xmm5, xmm0
	jae .La01c8
	movss xmm6, dword ptr [r12 + 56]
	ucomiss xmm1, xmm6
	jae .La01c8
	ucomiss xmm3, xmm2
	ja .La01b0
	ucomiss xmm7, xmm4
	ja .La01b0
	ucomiss xmm5, xmm1
	ja .La01b0
	ucomiss xmm0, xmm6
	ja .La01b0
	lea rdi, [rbp - 304]
	call draw_text_widget_contents
	jmp .La01c8
.La01b0:
	call push_clip_rect
	lea rdi, [rbp - 304]
	call draw_text_widget_contents
	xor edi, edi
	call push_clip_rect
.La01c8:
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
	add rsp, 296
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_a021d
inside_a021d:
	ret
	mov ecx, dword ptr [rip + vise_int_3be400]
	dec ecx
	xor eax, eax
	cmp ecx, 3
	ja inside_a052a
	.size draw_vise_window_text, . - draw_vise_window_text
.endif

// Widget function for a button.
.ifndef FROM_C_draw_vise_button
	.section .text.draw_vise_button,"ax",@progbits
	.globl draw_vise_button
	.type draw_vise_button,@function
draw_vise_button:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 312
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
	mov ecx, ecx
	lea r8, [rip + vise_data_3be490]
	mov rbx, qword ptr [r8 + 8*rcx]
	test rbx, rbx
	je .La04d5
	test rdx, rdx
	lea r14, [rip + data_15b0c2]
	cmovne r14, rdx
	lea rax, [rbp - 280]
	mov qword ptr [rax], r14
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	movaps xmmword ptr [rbp - 256], xmm0
	lea r13, [rbp - 284]
	movss dword ptr [r13], xmm0
	mov rdi, r14
	call get_label_visible_length
	lea r12, [rbp - 352]
	mov qword ptr [r12], rax
	movss xmm0, dword ptr [rip + int_16c6d0]
	mulss xmm0, dword ptr [rbp - 256]
	movss dword ptr [rbp - 272], xmm0
	mov rdi, r14
	mov rsi, rax
	call get_text_width
	movaps xmm6, xmm0
	addss xmm6, dword ptr [rbp - 272]
	movaps xmm2, xmmword ptr [rbp - 256]
	mulss xmm2, dword ptr [rip + vise_int_16c6d4]
	movsd xmm7, qword ptr [rbx + 64]
	movshdup xmm5, xmm7
	insertps xmm6, xmm2, 16
	addps xmm6, xmm7
	movss dword ptr [rbx + 76], xmm6
	movss dword ptr [rbx + 80], xmm5
	movss xmm0, dword ptr [rbx + 72]
	insertps xmm0, dword ptr [rbx + 88], 16
	insertps xmm2, xmm6, 28
	movaps xmm1, xmm2
	maxps xmm1, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm1, xmm2, xmm0
	movlps qword ptr [rbx + 84], xmm1
	movss xmm0, dword ptr [rbx + 92]
	movaps xmm2, xmm5
	addss xmm2, xmm1
	movaps xmm3, xmm0
	cmpunordss xmm3, xmm0
	movaps xmm4, xmm3
	andps xmm4, xmm2
	maxss xmm2, xmm0
	andnps xmm3, xmm2
	orps xmm3, xmm4
	movss dword ptr [rbx + 92], xmm3
	movss xmm0, dword ptr [rbx + 60]
	movss dword ptr [rbx + 64], xmm0
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	mulss xmm0, dword ptr [rip + int_16c680]
	addss xmm0, xmm1
	movaps xmmword ptr [rbp - 304], xmm5
	addss xmm0, xmm5
	movss dword ptr [rbx + 68], xmm0
	mov dword ptr [rbx + 72], 0
	movaps xmmword ptr [rbp - 272], xmm7
	movaps xmm0, xmm7
	movaps xmmword ptr [rbp - 256], xmm6
	movlhps xmm0, xmm6
	lea r15, [rbp - 368]
	movups xmmword ptr [r15], xmm0
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	xor ecx, ecx
	call add_vise_widget_item
	lea rcx, [rbp - 225]
	mov byte ptr [rcx], al
	mov qword ptr [rbp - 344], r15
	mov qword ptr [rbp - 336], rcx
	mov qword ptr [rbp - 328], r13
	lea rax, [rbp - 280]
	mov qword ptr [rbp - 320], rax
	mov qword ptr [rbp - 312], r12
	cmp byte ptr [rbx + 42], 0
	jne .La04bc
	lea rdi, [rbx + 44]
	movss xmm1, dword ptr [rdi]
	ucomiss xmm1, dword ptr [rbp - 256]
	jae .La04bc
	movss xmm2, dword ptr [rbx + 52]
	movaps xmm0, xmmword ptr [rbp - 272]
	ucomiss xmm0, xmm2
	jae .La04bc
	movss xmm3, dword ptr [rbx + 48]
	movshdup xmm0, xmmword ptr [rbp - 256]
	ucomiss xmm3, xmm0
	jae .La04bc
	movss xmm4, dword ptr [rbx + 56]
	movaps xmm5, xmmword ptr [rbp - 304]
	ucomiss xmm5, xmm4
	jae .La04bc
	movaps xmm5, xmmword ptr [rbp - 256]
	ucomiss xmm1, dword ptr [rbp - 272]
	ja .La04a4
	ucomiss xmm5, xmm2
	ja .La04a4
	ucomiss xmm3, dword ptr [rbp - 304]
	ja .La04a4
	ucomiss xmm0, xmm4
	ja .La04a4
	lea rdi, [rbp - 344]
	call draw_button_contents
	jmp .La04bc
.La04a4:
	call push_clip_rect
	lea rdi, [rbp - 344]
	call draw_button_contents
	xor edi, edi
	call push_clip_rect
.La04bc:
	cmp byte ptr [rbp - 225], 0
	setne al
	cmp byte ptr [rip + vise_byte_3be47c], 0
	setne cl
	and cl, al
	movzx eax, cl
.La04d5:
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
	add rsp, 312
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_a052a
inside_a052a:
	ret
	.size draw_vise_button, . - draw_vise_button
.endif

// Registers a widget by id in the window and moves the cursor.
.ifndef FROM_C_add_vise_widget_item
	.section .text.add_vise_widget_item,"ax",@progbits
	.globl add_vise_widget_item
	.type add_vise_widget_item,@function
add_vise_widget_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, dword ptr [rip + vise_int_3b93ec]
	imul r15, rax, 10248
	lea r14, [rip + vise_data_3b93f0]
	movsxd r13, dword ptr [r15 + r14 + 10240]
	cmp r13, 256
	je .La0634
	mov r12, rsi
	mov rbx, rdi
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 56], rdx
	lea rsi, [rip + vise_text_15850f]
	mov rdi, r12
	call import_thunk_libc_1b8
	test rax, rax
	cmove rax, r12
	mov ecx, dword ptr [rbx]
	mov dl, byte ptr [rax]
	test dl, dl
	je .La05a7
	inc rax
.La0593:
	movzx edx, dl
	xor edx, ecx
	imul ecx, edx, 16777619
	mov dl, byte ptr [rax]
	inc rax
	test dl, dl
	jne .La0593
.La05a7:
	lea rdx, [r14 + r15]
	lea rax, [r15 + r14]
	add rax, 10240
	cmp ecx, 1
	adc ecx, 0
	test r13d, r13d
	jle .La05ed
	xor esi, esi
.La05c2:
	movsxd rdi, esi
	lea r9, [rdi + 4*rdi]
	xor edi, edi
	mov r8d, 0
	cmp dword ptr [rdx + 8*r9], ecx
	sete r9b
	je .La05e0
	inc esi
	mov r8d, esi
.La05e0:
	mov dil, r9b
	add ecx, edi
	mov esi, r8d
	cmp r8d, r13d
	jl .La05c2
.La05ed:
	mov rdi, qword ptr [rbp - 56]
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rbp - 80], xmm0
	lea esi, [r13 + 1]
	mov dword ptr [rax], esi
	lea rsi, [r13 + 4*r13]
	mov dword ptr [rdx + 8*rsi], ecx
	mov qword ptr [rdx + 8*rsi + 8], rbx
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rdx + 8*rsi + 16], xmm0
	mov r8d, dword ptr [rbp - 44]
	mov byte ptr [rdx + 8*rsi + 32], r8b
	cmp byte ptr [rip + vise_byte_3b93d6], 0
	je .La0634
	mov edx, dword ptr [rip + vise_int_3b93e0]
	test edx, edx
	je .La0645
	cmp edx, ecx
	je .La0655
.La0634:
	xor eax, eax
.La0636:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La0645:
	mov dword ptr [rip + vise_int_3b93e0], ecx
	mov eax, dword ptr [rax]
	dec eax
	mov dword ptr [rip + vise_int_3b93e4], eax
.La0655:
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	mulss xmm0, dword ptr [rip + int_16c710]
	movss xmm1, dword ptr [rdi + 12]
	addss xmm1, xmm0
	movss xmm2, dword ptr [rbx + 56]
	ucomiss xmm1, xmm2
	jbe .La0686
	subss xmm1, xmm2
	addss xmm1, dword ptr [rbx + 32]
	movss dword ptr [rbx + 32], xmm1
.La0686:
	movss xmm1, dword ptr [rdi + 4]
	movaps xmm3, xmm1
	subss xmm3, xmm0
	movss xmm2, dword ptr [rbx + 48]
	mov al, 1
	ucomiss xmm2, xmm3
	jbe .La0636
	subss xmm2, xmm1
	addss xmm0, xmm2
	movss xmm1, dword ptr [rbx + 32]
	subss xmm1, xmm0
	movss dword ptr [rbx + 32], xmm1
	jmp .La0636
	.size add_vise_widget_item, . - add_vise_widget_item
.endif

// Widget function for a check box.
.ifndef FROM_C_draw_vise_checkbox
	.section .text.draw_vise_checkbox,"ax",@progbits
	.globl draw_vise_checkbox
	.type draw_vise_checkbox,@function
draw_vise_checkbox:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 376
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
	mov qword ptr [rbp - 288], r8
	mov ecx, dword ptr [rip + vise_int_3be400]
	dec ecx
	xor eax, eax
	cmp ecx, 3
	ja .La0a15
	mov r14, r8
	test r8, r8
	je .La0a15
	mov ecx, ecx
	lea r8, [rip + vise_data_3be490]
	mov rbx, qword ptr [r8 + 8*rcx]
	test rbx, rbx
	je .La0a15
	test rdx, rdx
	lea r15, [rip + data_15b0c2]
	cmovne r15, rdx
	mov qword ptr [rbp - 296], r15
	movss xmm1, dword ptr [rip + vise_int_1ed7bc]
	movss dword ptr [rbp - 236], xmm1
	movss xmm0, dword ptr [rip + vise_int_16c6d4]
	movss dword ptr [rbp - 256], xmm1
	mulss xmm0, xmm1
	movaps xmmword ptr [rbp - 272], xmm0
	divss xmm0, dword ptr [rip + int_16c888]
	movss dword ptr [rbp - 232], xmm0
	mov rdi, r15
	call get_label_visible_length
	mov qword ptr [rbp - 280], rax
	test rax, rax
	je .La07e8
	movss xmm0, dword ptr [rip + int_16c6d0]
	mulss xmm0, dword ptr [rbp - 256]
	mov rdi, r15
	mov rsi, rax
	call get_text_width
	movss xmm4, dword ptr [rbp - 256]
	mulss xmm4, dword ptr [rip + int_16c7a8]
	addss xmm4, xmm0
	movss xmm10, dword ptr [rip + vise_int_1ed7bc]
	jmp .La07f4
.La07e8:
	xorps xmm4, xmm4
	movss xmm10, dword ptr [rbp - 256]
.La07f4:
	movaps xmm5, xmmword ptr [rbp - 272]
	addss xmm4, xmm5
	movss xmm0, dword ptr [rbx + 72]
	insertps xmm0, dword ptr [rbx + 88], 16
	movss xmm3, dword ptr [rbx + 92]
	movss xmm1, dword ptr [rbx + 60]
	mov dword ptr [rbx + 72], 0
	movsd xmm7, qword ptr [rbx + 64]
	addss xmm4, xmm7
	movaps xmmword ptr [rbp - 256], xmm4
	movsldup xmm9, xmm5
	addps xmm9, xmm7
	movaps xmm2, xmm4
	blendps xmm2, xmm9, 2
	movss dword ptr [rbx + 76], xmm4
	movshdup xmm8, xmm7
	movss dword ptr [rbx + 80], xmm8
	insertps xmm5, xmm4, 16
	movaps xmm4, xmm5
	maxps xmm4, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm4, xmm5, xmm0
	movlps qword ptr [rbx + 84], xmm4
	movaps xmm0, xmm8
	addss xmm0, xmm4
	movaps xmm5, xmm3
	cmpunordss xmm5, xmm3
	movaps xmm6, xmm5
	andps xmm6, xmm0
	maxss xmm0, xmm3
	andnps xmm5, xmm0
	orps xmm5, xmm6
	movss dword ptr [rbx + 92], xmm5
	mulss xmm10, dword ptr [rip + int_16c680]
	movss dword ptr [rbx + 64], xmm1
	addss xmm10, xmm4
	movaps xmmword ptr [rbp - 320], xmm8
	addss xmm10, xmm8
	movss dword ptr [rbx + 68], xmm10
	movaps xmm0, xmm7
	movlhps xmm0, xmm2
	lea r12, [rbp - 432]
	movups xmmword ptr [r12], xmm0
	movaps xmmword ptr [rbp - 272], xmm7
	movaps xmm0, xmm7
	movaps xmmword ptr [rbp - 400], xmm9
	movlhps xmm0, xmm9
	lea r13, [rbp - 416]
	movups xmmword ptr [r13], xmm0
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	xor ecx, ecx
	call add_vise_widget_item
	lea rcx, [rbp - 225]
	mov byte ptr [rcx], al
	cmp byte ptr [rip + vise_byte_3be47c], 0
	setne r15b
	and r15b, al
	cmp dword ptr [r14], 0
	setne al
	xor al, r15b
	movzx eax, al
	mov dword ptr [r14], eax
	mov qword ptr [rbp - 384], r13
	mov qword ptr [rbp - 376], rcx
	lea rax, [rbp - 288]
	mov qword ptr [rbp - 368], rax
	lea rax, [rbp - 232]
	mov qword ptr [rbp - 360], rax
	lea rax, [rbp - 236]
	mov qword ptr [rbp - 352], rax
	mov qword ptr [rbp - 344], r12
	lea rax, [rbp - 296]
	mov qword ptr [rbp - 336], rax
	lea rax, [rbp - 280]
	mov qword ptr [rbp - 328], rax
	cmp byte ptr [rbx + 42], 0
	jne .La0a11
	lea rdi, [rbx + 44]
	movss xmm1, dword ptr [rdi]
	ucomiss xmm1, dword ptr [rbp - 256]
	jae .La0a11
	movss xmm2, dword ptr [rbx + 52]
	movaps xmm0, xmmword ptr [rbp - 272]
	ucomiss xmm0, xmm2
	jae .La0a11
	movss xmm3, dword ptr [rbx + 48]
	movshdup xmm0, xmmword ptr [rbp - 400]
	ucomiss xmm3, xmm0
	jae .La0a11
	movss xmm4, dword ptr [rbx + 56]
	movaps xmm5, xmmword ptr [rbp - 320]
	ucomiss xmm5, xmm4
	jae .La0a11
	movaps xmm5, xmmword ptr [rbp - 256]
	ucomiss xmm1, dword ptr [rbp - 272]
	ja .La09f9
	ucomiss xmm5, xmm2
	ja .La09f9
	ucomiss xmm3, dword ptr [rbp - 320]
	ja .La09f9
	ucomiss xmm0, xmm4
	ja .La09f9
	lea rdi, [rbp - 384]
	call draw_checkbox_contents
	jmp .La0a11
.La09f9:
	call push_clip_rect
	lea rdi, [rbp - 384]
	call draw_checkbox_contents
	xor edi, edi
	call push_clip_rect
.La0a11:
	movzx eax, r15b
.La0a15:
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
	add rsp, 376
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	mov ecx, dword ptr [rip + vise_int_3be400]
	dec ecx
	xor eax, eax
	cmp ecx, 3
	ja inside_a0cc3
	.size draw_vise_checkbox, . - draw_vise_checkbox
.endif

// Widget function that changes a float value.
.ifndef FROM_C_draw_vise_float_slider
	.section .text.draw_vise_float_slider,"ax",@progbits
	.globl draw_vise_float_slider
	.type draw_vise_float_slider,@function
draw_vise_float_slider:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 256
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
	mov rbx, r8
	test r8, r8
	je .La0c73
	mov r14, rdx
	mov ecx, ecx
	lea rdx, [rip + vise_data_3be490]
	mov r15, qword ptr [rdx + 8*rcx]
	test r15, r15
	je .La0c73
	movss xmm0, dword ptr [rbx]
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm1, xmm0
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	je .La0c73
	xorps xmm1, xmm1
	cvtss2sd xmm1, dword ptr [rbp + 48]
	movss dword ptr [rbp - 216], xmm3
	cvtss2sd xmm2, xmm3
	movaps xmm3, xmm1
	subsd xmm3, xmm2
	movapd xmmword ptr [rbp - 256], xmm3
	cvtss2sd xmm0, xmm0
	movaps xmm1, xmm0
	movsd qword ptr [rbp - 224], xmm2
	subsd xmm1, xmm2
	divsd xmm1, xmm3
	xorpd xmm2, xmm2
	cmpneqsd xmm3, xmm2
	andpd xmm3, xmm1
	movapd xmmword ptr [rbp - 240], xmm3
	lea rdx, [rip + a3f]
	lea r12, [rbp - 304]
	mov esi, 48
	mov rdi, r12
	mov al, 1
	call measure_text_length_import
	test r14, r14
	lea rsi, [rip + data_15b0c2]
	cmovne rsi, r14
	xorps xmm2, xmm2
	cvtss2sd xmm2, dword ptr [rip + vise_int_3be4b0]
	mulsd xmm2, qword ptr [rip + vise_long_16d060]
	lea rcx, [rbp - 209]
	xorpd xmm1, xmm1
	mov rdi, r15
	movapd xmm0, xmmword ptr [rbp - 240]
	mov rdx, r12
	call draw_vise_slider
	movapd xmm3, xmmword ptr [rbp - 256]
	xor eax, eax
	ucomisd xmm3, qword ptr [rip + long_16d148]
	jne .La0bd6
	jnp .La0c73
.La0bd6:
	cmp byte ptr [rbp - 209], 0
	je .La0c73
	cmp dword ptr [rip + vise_int_3be480], 0
	je .La0c73
	ucomisd xmm0, qword ptr [rip + long_16d138]
	jb .La0c09
	movss xmm2, dword ptr [rbp - 216]
	movss xmm3, dword ptr [rbp + 48]
	jmp .La0c52
.La0c09:
	mulsd xmm3, xmm0
	addsd xmm3, qword ptr [rbp - 224]
	movsd xmm1, qword ptr [rip + long_16d310]
	mulsd xmm3, xmm1
	movapd xmm2, xmmword ptr [rip + block_16c180]
	andpd xmm2, xmm3
	orpd xmm2, xmmword ptr [rip + vise_block_16b290]
	addsd xmm2, xmm3
	roundsd xmm2, xmm2, 11
	divsd xmm2, xmm1
	xorps xmm3, xmm3
	cvtsd2ss xmm3, xmm2
	movss xmm2, dword ptr [rbp - 216]
.La0c52:
	xorpd xmm1, xmm1
	ucomisd xmm1, xmm0
	jb .La0c5f
	movaps xmm3, xmm2
.La0c5f:
	movss xmm0, dword ptr [rbx]
	cmpneqss xmm0, xmm3
	movss dword ptr [rbx], xmm3
	movd eax, xmm0
	and eax, 1
.La0c73:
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
	add rsp, 256
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	.globl inside_a0cc3
inside_a0cc3:
	ret
	.size draw_vise_float_slider, . - draw_vise_float_slider
.endif

// Draws a slider with its label and value.
.ifndef FROM_C_draw_vise_slider
	.section .text.draw_vise_slider,"ax",@progbits
	.globl draw_vise_slider
	.type draw_vise_slider,@function
draw_vise_slider:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 240
	mov r14, rcx
	mov r15, rsi
	mov rbx, rdi
	mov qword ptr [rbp - 144], rsi
	movsd qword ptr [rbp - 72], xmm0
	movsd qword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 136], rdx
	movss dword ptr [rbp - 44], xmm1
	mov qword ptr [rbp - 128], rcx
	movss xmm1, dword ptr [rip + vise_int_1ed7bc]
	movss dword ptr [rbp - 40], xmm1
	cmp byte ptr [rdi + 40], 0
	movaps xmmword ptr [rbp - 256], xmm2
	je .La0d2e
	movss xmm0, dword ptr [rbx + 52]
	subss xmm0, dword ptr [rbx + 44]
	mulss xmm0, dword ptr [rip + vise_int_16c7e0]
	jmp .La0d3a
.La0d2e:
	movss xmm0, dword ptr [rip + int_16c54c]
	mulss xmm0, xmm1
.La0d3a:
	movss xmm2, dword ptr [rip + vise_int_16c6d4]
	mulss xmm2, xmm1
	movaps xmmword ptr [rbp - 96], xmm2
	movaps xmmword ptr [rbp - 112], xmm0
	movss dword ptr [rbp - 36], xmm0
	mov rdi, r15
	movss dword ptr [rbp - 64], xmm1
	call get_label_visible_length
	mov qword ptr [rbp - 120], rax
	test rax, rax
	je .La0d9d
	movss xmm0, dword ptr [rip + int_16c6d0]
	mulss xmm0, dword ptr [rbp - 64]
	mov rdi, r15
	mov rsi, rax
	call get_text_width
	movss xmm4, dword ptr [rbp - 64]
	mulss xmm4, dword ptr [rip + int_16c7a8]
	addss xmm4, xmm0
	movss xmm9, dword ptr [rip + vise_int_1ed7bc]
	jmp .La0da6
.La0d9d:
	xorps xmm4, xmm4
	movss xmm9, dword ptr [rbp - 64]
.La0da6:
	movups xmm0, xmmword ptr [rbx + 72]
	insertps xmm0, dword ptr [rbx + 88], 16
	movaps xmm6, xmmword ptr [rbp - 112]
	addss xmm4, xmm6
	movss xmm2, dword ptr [rbx + 92]
	movss xmm1, dword ptr [rbx + 60]
	mov dword ptr [rbx + 72], 0
	movsd xmm8, qword ptr [rbx + 64]
	addss xmm4, xmm8
	movss dword ptr [rbx + 76], xmm4
	movshdup xmm7, xmm8
	movaps xmm10, xmmword ptr [rbp - 96]
	movaps xmm3, xmm10
	movaps xmmword ptr [rbp - 64], xmm4
	insertps xmm3, xmm4, 16
	movaps xmm4, xmm3
	maxps xmm4, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm4, xmm3, xmm0
	movss dword ptr [rbx + 80], xmm7
	movlps qword ptr [rbx + 84], xmm4
	movaps xmm0, xmm7
	addss xmm0, xmm4
	movaps xmm3, xmm2
	cmpunordss xmm3, xmm2
	movaps xmm5, xmm3
	andps xmm5, xmm0
	maxss xmm0, xmm2
	andnps xmm3, xmm0
	orps xmm3, xmm5
	movss dword ptr [rbx + 92], xmm3
	movss dword ptr [rbx + 64], xmm1
	mulss xmm9, dword ptr [rip + int_16c680]
	addss xmm9, xmm4
	movaps xmmword ptr [rbp - 160], xmm7
	addss xmm9, xmm7
	movss dword ptr [rbx + 68], xmm9
	insertps xmm6, xmm10, 16
	addps xmm6, xmm8
	movaps xmmword ptr [rbp - 96], xmm8
	movaps xmm0, xmm8
	movaps xmmword ptr [rbp - 112], xmm6
	movlhps xmm0, xmm6
	lea r12, [rbp - 272]
	movups xmmword ptr [r12], xmm0
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	mov ecx, 1
	call add_vise_widget_item
	mov byte ptr [r14], al
	mov ecx, dword ptr [rip + vise_int_3be480]
	test ecx, ecx
	jne .La0ea5
	movsd xmm0, qword ptr [rbp - 72]
	movapd xmm2, xmm0
	jmp .La0ec1
.La0ea5:
	xorps xmm0, xmm0
	cvtsi2sd xmm0, ecx
	movapd xmm2, xmmword ptr [rbp - 256]
	mulsd xmm2, xmm0
	movsd xmm0, qword ptr [rbp - 72]
	addsd xmm2, xmm0
.La0ec1:
	test al, al
	jne .La0ec9
	movapd xmm2, xmm0
.La0ec9:
	movsd xmm0, qword ptr [rip + long_16d138]
	minsd xmm0, xmm2
	xorpd xmm1, xmm1
	cmpltsd xmm2, xmm1
	andnpd xmm2, xmm0
	lea rax, [rbp - 80]
	movlpd qword ptr [rax], xmm2
	lea rcx, [rbp - 40]
	mov qword ptr [rbp - 232], rcx
	lea rcx, [rbp - 36]
	mov qword ptr [rbp - 224], rcx
	lea rcx, [rbp - 44]
	mov qword ptr [rbp - 216], rcx
	mov qword ptr [rbp - 208], r12
	mov qword ptr [rbp - 200], rax
	lea rax, [rbp - 136]
	mov qword ptr [rbp - 192], rax
	lea rax, [rbp - 128]
	mov qword ptr [rbp - 184], rax
	lea rax, [rbp - 144]
	mov qword ptr [rbp - 176], rax
	lea rax, [rbp - 120]
	mov qword ptr [rbp - 168], rax
	cmp byte ptr [rbx + 42], 0
	jne .La0fd0
	lea rdi, [rbx + 44]
	movss xmm1, dword ptr [rdi]
	ucomiss xmm1, dword ptr [rbp - 64]
	jae .La0fd0
	movss xmm2, dword ptr [rbx + 52]
	movaps xmm0, xmmword ptr [rbp - 96]
	ucomiss xmm0, xmm2
	jae .La0fd0
	movss xmm3, dword ptr [rbx + 48]
	movshdup xmm0, xmmword ptr [rbp - 112]
	ucomiss xmm3, xmm0
	jae .La0fd0
	movss xmm4, dword ptr [rbx + 56]
	movaps xmm5, xmmword ptr [rbp - 160]
	ucomiss xmm5, xmm4
	jae .La0fd0
	ucomiss xmm1, dword ptr [rbp - 96]
	ja .La0fb8
	movaps xmm1, xmmword ptr [rbp - 64]
	ucomiss xmm1, xmm2
	ja .La0fb8
	ucomiss xmm3, dword ptr [rbp - 160]
	ja .La0fb8
	ucomiss xmm0, xmm4
	ja .La0fb8
	lea rdi, [rbp - 232]
	call draw_slider_contents
	jmp .La0fd0
.La0fb8:
	call push_clip_rect
	lea rdi, [rbp - 232]
	call draw_slider_contents
	xor edi, edi
	call push_clip_rect
.La0fd0:
	movsd xmm0, qword ptr [rbp - 80]
	add rsp, 240
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	mov ecx, dword ptr [rip + vise_int_3be400]
	dec ecx
	xor eax, eax
	cmp ecx, 3
	ja inside_a125a
	.size draw_vise_slider, . - draw_vise_slider
.endif

// Widget function that changes an integer value.
.ifndef FROM_C_draw_vise_int_slider
	.section .text.draw_vise_int_slider,"ax",@progbits
	.globl draw_vise_int_slider
	.type draw_vise_int_slider,@function
draw_vise_int_slider:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 232
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movapd xmmword ptr [rbp - 208], xmm6
	mov rbx, r8
	test r8, r8
	je .La120c
	mov r15, rdx
	mov ecx, ecx
	lea rdx, [rip + vise_data_3be490]
	mov r14, qword ptr [rdx + 8*rcx]
	test r14, r14
	je .La120c
	cvtsi2sd xmm1, dword ptr [rbp + 48]
	cvtsi2sd xmm0, r9d
	movsd qword ptr [rbp - 224], xmm0
	subsd xmm1, xmm0
	movapd xmmword ptr [rbp - 256], xmm1
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	andpd xmm0, xmm1
	movapd xmmword ptr [rbp - 240], xmm0
	mov ecx, dword ptr [rbx]
	lea rdx, [rip + aD_0]
	lea rdi, [rbp - 272]
	mov esi, 16
	xor eax, eax
	call measure_text_length_import
	movapd xmm5, xmmword ptr [rbp - 256]
	xorpd xmm2, xmm2
	ucomisd xmm5, xmm2
	movsd xmm1, qword ptr [rip + long_16d138]
	jne .La10e1
	movapd xmm6, xmmword ptr [rbp - 240]
	jmp .La10f1
.La10e1:
	movapd xmm2, xmm1
	movapd xmm6, xmmword ptr [rbp - 240]
	divsd xmm2, xmm6
.La10f1:
	movsd xmm0, qword ptr [rip + vise_long_16d1d8]
	ucomisd xmm0, xmm6
	movss xmm0, dword ptr [rip + vise_int_3be4b0]
	jae .La1143
	movss xmm3, dword ptr [rip + int_16c594]
	ucomiss xmm3, xmm0
	ja .La1143
	cvtss2sd xmm0, xmm0
	mulsd xmm0, qword ptr [rip + vise_long_16d060]
	movapd xmm3, xmm2
	cmpunordsd xmm3, xmm2
	movapd xmm4, xmm3
	andpd xmm4, xmm0
	maxsd xmm0, xmm2
	andnpd xmm3, xmm0
	orpd xmm3, xmm4
	movapd xmm2, xmm3
	jmp .La115b
.La1143:
	xor eax, eax
	ucomiss xmm0, dword ptr [rip + int_16c594]
	seta al
	lea rcx, [rip + vise_data_16b4f0]
	mulsd xmm2, qword ptr [rcx + 8*rax]
.La115b:
	test r15, r15
	lea rsi, [rip + data_15b0c2]
	cmovne rsi, r15
	xorpd xmm0, xmm0
	ucomisd xmm5, xmm0
	je .La1186
	xorps xmm0, xmm0
	cvtsi2sd xmm0, dword ptr [rbx]
	subsd xmm0, qword ptr [rbp - 224]
	divsd xmm0, xmm5
.La1186:
	addsd xmm6, xmm1
	divsd xmm1, xmm6
	cvtsd2ss xmm1, xmm1
	lea rdx, [rbp - 272]
	lea rcx, [rbp - 209]
	mov rdi, r14
	call draw_vise_slider
	movapd xmm1, xmmword ptr [rbp - 256]
	xor eax, eax
	ucomisd xmm1, qword ptr [rip + long_16d148]
	jne .La11be
	jnp .La120c
.La11be:
	cmp byte ptr [rbp - 209], 0
	je .La120c
	cmp dword ptr [rip + vise_int_3be480], 0
	je .La120c
	mov ecx, dword ptr [rbx]
	mulsd xmm0, xmm1
	addsd xmm0, qword ptr [rbp - 224]
	movapd xmm1, xmmword ptr [rip + block_16c180]
	andpd xmm1, xmm0
	orpd xmm1, xmmword ptr [rip + vise_block_16b290]
	addsd xmm1, xmm0
	xorps xmm0, xmm0
	roundsd xmm0, xmm1, 11
	cvttsd2si edx, xmm0
	mov dword ptr [rbx], edx
	xor eax, eax
	cmp ecx, edx
	setne al
.La120c:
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
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	.globl inside_a125a
inside_a125a:
	ret
	mov eax, dword ptr [rip + vise_int_3be400]
	dec eax
	cmp eax, 3
	ja inside_a1444
	.size draw_vise_int_slider, . - draw_vise_int_slider
.endif

// Unsure: widget function drawing a bar in the window.
.ifndef FROM_C_draw_vise_progress_bar
	.section .text.draw_vise_progress_bar,"ax",@progbits
	.globl draw_vise_progress_bar
	.type draw_vise_progress_bar,@function
draw_vise_progress_bar:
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
	mov eax, eax
	lea rcx, [rip + vise_data_3be490]
	mov rdi, qword ptr [rcx + 8*rax]
	test rdi, rdi
	je .La1401
	movss xmm3, dword ptr [rip + vise_int_1ed7bc]
	movaps xmm5, xmm3
	maxss xmm5, dword ptr [rip + int_16c594]
	movss xmm4, dword ptr [rdi + 60]
	movss xmm1, dword ptr [rdi + 68]
	xorps xmm6, xmm6
	addss xmm6, dword ptr [rdi + 64]
	movss dword ptr [rdi + 76], xmm6
	movss dword ptr [rdi + 80], xmm1
	movss xmm0, dword ptr [rdi + 72]
	insertps xmm0, dword ptr [rdi + 88], 16
	movaps xmm2, xmm5
	insertps xmm5, xmm6, 16
	movaps xmm6, xmm5
	maxps xmm6, xmm0
	cmpunordps xmm0, xmm0
	blendvps xmm6, xmm5, xmm0
	addss xmm2, xmm1
	movlps qword ptr [rdi + 84], xmm6
	movss xmm0, dword ptr [rdi + 92]
	movaps xmm5, xmm1
	addss xmm5, xmm6
	movaps xmm7, xmm0
	cmpunordss xmm7, xmm0
	movaps xmm8, xmm7
	andps xmm8, xmm5
	maxss xmm5, xmm0
	andnps xmm7, xmm5
	orps xmm7, xmm8
	movss dword ptr [rdi + 92], xmm7
	movss dword ptr [rdi + 64], xmm4
	mulss xmm3, dword ptr [rip + int_16c680]
	addss xmm3, xmm6
	addss xmm3, xmm1
	movss dword ptr [rdi + 68], xmm3
	mov dword ptr [rdi + 72], 0
	movss xmm0, dword ptr [rdi + 44]
	movss dword ptr [rbp - 192], xmm0
	movss dword ptr [rbp - 188], xmm1
	movss xmm3, dword ptr [rdi + 52]
	movss dword ptr [rbp - 184], xmm3
	movss dword ptr [rbp - 180], xmm2
	cmp byte ptr [rdi + 42], 0
	jne .La1401
	ucomiss xmm0, xmm3
	jae .La1401
	movss xmm0, dword ptr [rdi + 48]
	ucomiss xmm0, xmm2
	jae .La1401
	movss xmm3, dword ptr [rdi + 56]
	ucomiss xmm1, xmm3
	jae .La1401
	ucomiss xmm0, xmm1
	ja .La13db
	ucomiss xmm2, xmm3
	ja .La13db
	lea rsi, [rip + vise_data_1bb4fc]
	lea rdi, [rbp - 192]
	xorps xmm0, xmm0
	call draw_bordered_box
	jmp .La1401
.La13db:
	add rdi, 44
	call push_clip_rect
	lea rsi, [rip + vise_data_1bb4fc]
	lea rdi, [rbp - 192]
	xorps xmm0, xmm0
	call draw_bordered_box
	xor edi, edi
	call push_clip_rect
.La1401:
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
	.globl inside_a1444
inside_a1444:
	ret
	mov eax, dword ptr [rip + vise_int_3be400]
	dec eax
	cmp eax, 3
	.byte 0x77,0x3b
	mov eax, eax
	lea rcx, [rip + vise_data_3be490]
	mov rax, qword ptr [rcx + 8*rax]
	test rax, rax
	.byte 0x74,0x29
	.size draw_vise_progress_bar, . - draw_vise_progress_bar
.endif

// Moves the layout cursor next to the previous widget.
.ifndef FROM_C_set_window_cursor_same_line
	.section .text.set_window_cursor_same_line,"ax",@progbits
	.globl set_window_cursor_same_line
	.type set_window_cursor_same_line,@function
set_window_cursor_same_line:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rip + vise_int_1ed7bc]
	mulss xmm0, dword ptr [rip + int_16c5f8]
	addss xmm0, dword ptr [rax + 76]
	movss dword ptr [rax + 64], xmm0
	movsd xmm0, qword ptr [rax + 80]
	movsd qword ptr [rax + 68], xmm0
	pop rbp
	.globl inside_a148d
inside_a148d:
	ret
	movsxd rax, dword ptr [rip + vise_int_3be404]
	cmp rax, 63
	.byte 0x7f,0x5a
	.size set_window_cursor_same_line, . - set_window_cursor_same_line
.endif

// Saves a style color and sets a new one.
.ifndef FROM_C_push_vise_style_color
	.section .text.push_vise_style_color,"ax",@progbits
	.globl push_vise_style_color
	.type push_vise_style_color,@function
push_vise_style_color:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rbp + 56]
	movss xmm1, dword ptr [rbp + 48]
	cmp edx, 6
	mov ecx, 1
	cmovb ecx, edx
	lea rdx, [rax + 4*rax]
	lea r8, [rip + vise_data_3be4c0]
	mov dword ptr [r8 + 4*rdx], ecx
	shl rcx, 4
	lea r9, [rip + vise_data_3be410]
	movups xmm4, xmmword ptr [rcx + r9]
	movups xmmword ptr [r8 + 4*rdx + 4], xmm4
	movss dword ptr [rcx + r9], xmm2
	movss dword ptr [rcx + r9 + 4], xmm3
	movss dword ptr [rcx + r9 + 8], xmm1
	movss dword ptr [rcx + r9 + 12], xmm0
	pop rbp
	.globl inside_a14f5
inside_a14f5:
	inc eax
	mov dword ptr [rip + vise_int_3be404], eax
	ret
	test edx, edx
	.byte 0x7e,0x5e
	mov eax, dword ptr [rip + vise_int_3be404]
	test eax, eax
	.byte 0x7e,0x54
	.size push_vise_style_color, . - push_vise_style_color
.endif

// Restores a number of saved style colors.
.ifndef FROM_C_pop_vise_style_colors
	.section .text.pop_vise_style_colors,"ax",@progbits
	.globl pop_vise_style_colors
	.type pop_vise_style_colors,@function
pop_vise_style_colors:
	push rbp
	mov rbp, rsp
	lea rcx, [rax + 4*rax]
	lea r8, [rip + vise_data_3be4c0]
	lea rcx, [r8 + 4*rcx]
	add rcx, -16
	lea r8, [rip + vise_data_3be410]
.La152a:
	cmp rax, 64
	ja .La1540
	mov r9d, dword ptr [rcx - 4]
	shl r9, 4
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [r9 + r8], xmm0
.La1540:
	lea r9, [rax - 1]
	cmp edx, 2
	jl .La1558
	dec edx
	add rcx, -20
	cmp rax, 1
	mov rax, r9
	ja .La152a
.La1558:
	mov dword ptr [rip + vise_int_3be404], r9d
	pop rbp
	.globl inside_a1560
inside_a1560:
	ret
	.size pop_vise_style_colors, . - pop_vise_style_colors
.endif

// Moves the focus to the nearest widget in a direction.
.ifndef FROM_C_move_vise_widget_focus
	.section .text.move_vise_widget_focus,"ax",@progbits
	.globl move_vise_widget_focus
	.type move_vise_widget_focus,@function
move_vise_widget_focus:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov dword ptr [rbp - 44], ecx
	mov eax, esi
	mov esi, dword ptr [rdi + 10240]
	test esi, esi
	jle .La16d7
	mov r9d, eax
	movsxd rcx, eax
	lea r11, [rcx + 4*rcx]
	lea r10, [rdi + 8*r11]
	add r10, 16
	lea rcx, [rdi + 8*r11 + 20]
	lea rbx, [rdi + 8*r11 + 28]
	lea r14, [rdi + 8*r11]
	add r14, 24
	lea r11, [rdi + 16]
	xorps xmm3, xmm3
	xor r12d, r12d
	movss xmm0, dword ptr [rip + int_16c684]
	movss xmm1, dword ptr [rip + int_16c910]
	movss xmm2, dword ptr [rip + int_16c9f4]
.La15c7:
	mov r13, r14
	mov r15, r11
	test edx, edx
	jle .La161b
.La15d1:
	cmp r9, r12
	je .La16b9
	movss xmm4, dword ptr [r15]
	subss xmm4, dword ptr [r13]
	ucomiss xmm0, xmm4
	ja .La16b9
	test r8b, r8b
	jne .La1601
	mov r15, qword ptr [r11 - 8]
	cmp r15, qword ptr [r10 - 8]
	jne .La16b9
.La1601:
	test edx, edx
	je .La1649
	movss xmm6, dword ptr [rcx]
	movss xmm7, dword ptr [r11 + 4]
	subss xmm7, dword ptr [rbx]
	subss xmm6, dword ptr [r11 + 12]
	jmp .La165e
.La161b:
	js .La1638
	cmp dword ptr [rbp - 44], 0
	jle .La16cb
	lea r15, [r12 + 4*r12]
	lea r15, [rdi + 8*r15]
	add r15, 20
	mov r13, rbx
	jmp .La15d1
.La1638:
	lea r15, [r12 + 4*r12]
	lea r13, [rdi + 8*r15]
	add r13, 24
	mov r15, r10
	jmp .La15d1
.La1649:
	movss xmm6, dword ptr [r10]
	movss xmm7, dword ptr [r11]
	subss xmm7, dword ptr [r14]
	subss xmm6, dword ptr [r11 + 8]
.La165e:
	movaps xmm5, xmm7
	cmpunordss xmm5, xmm7
	movaps xmm8, xmm5
	andps xmm8, xmm6
	maxss xmm6, xmm7
	andnps xmm5, xmm6
	orps xmm5, xmm8
	xorps xmm6, xmm6
	maxss xmm5, xmm6
	mulss xmm5, xmm1
	mov r15, qword ptr [r11 - 8]
	cmp r15, qword ptr [r10 - 8]
	je .La1691
	movaps xmm6, xmm2
.La1691:
	addss xmm5, xmm4
	addss xmm5, xmm6
	cmp eax, r9d
	sete r15b
	ucomiss xmm3, xmm5
	seta r13b
	or r13b, r15b
	test r13b, r13b
	jne .La16b2
	movaps xmm5, xmm3
.La16b2:
	cmovne eax, r12d
	movaps xmm3, xmm5
.La16b9:
	inc r12
	add r11, 40
	cmp rsi, r12
	jne .La15c7
	jmp .La16d7
.La16cb:
	lea r13, [r11 + 12]
	mov r15, rcx
	jmp .La15d1
.La16d7:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size move_vise_widget_focus, . - move_vise_widget_focus
.endif

// Draws the slider bar, fill and texts.
.ifndef FROM_C_draw_slider_contents
	.section .text.draw_slider_contents,"ax",@progbits
	.globl draw_slider_contents
	.type draw_slider_contents,@function
draw_slider_contents:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	movss xmm1, dword ptr [rax]
	movaps xmm3, xmm1
	addss xmm3, xmm1
	movss xmm0, dword ptr [rip + int_16ca00]
	mulss xmm0, xmm1
	movaps xmm4, xmm1
	movss xmm1, dword ptr [rcx]
	movaps xmm2, xmm3
	movaps xmm5, xmm3
	movaps xmmword ptr [rbp - 48], xmm3
	addss xmm2, xmm3
	subss xmm1, xmm2
	mov rax, qword ptr [rdi + 16]
	movss xmm2, dword ptr [rax]
	mulss xmm2, xmm1
	movaps xmm6, xmm0
	cmpunordss xmm6, xmm0
	movaps xmm3, xmm6
	andps xmm3, xmm2
	maxss xmm2, xmm0
	andnps xmm6, xmm2
	orps xmm6, xmm3
	movaps xmmword ptr [rbp - 64], xmm6
	mov r15, qword ptr [rdi + 24]
	movss xmm0, dword ptr [r15]
	mov rax, qword ptr [rdi + 32]
	xorps xmm2, xmm2
	cvtsd2ss xmm2, qword ptr [rax]
	addss xmm0, xmm5
	subss xmm1, xmm6
	mulss xmm2, xmm1
	addss xmm2, xmm0
	movaps xmmword ptr [rbp - 80], xmm2
	mulss xmm4, dword ptr [rip + int_16c6d0]
	movss dword ptr [rbp - 28], xmm4
	mov rax, qword ptr [rdi + 40]
	mov rdi, qword ptr [rax]
	call strlen
	mov r14, rax
	mov rax, qword ptr [rbx + 48]
	mov rax, qword ptr [rax]
	movzx esi, byte ptr [rax]
	lea rdx, [rip + vise_data_1bb4bc]
	lea rcx, [rip + vise_data_1bb4cc]
	mov rdi, r15
	call draw_widget_frame
	lea rdi, [rbp - 96]
	movaps xmm3, xmmword ptr [rbp - 80]
	movss dword ptr [rdi], xmm3
	mov rax, qword ptr [rbx + 24]
	movaps xmm2, xmmword ptr [rbp - 48]
	movaps xmm0, xmm2
	insertps xmm0, dword ptr [rbp - 64], 16
	movss xmm1, dword ptr [rax + 4]
	insertps xmm1, xmm3, 16
	addps xmm1, xmm0
	movlps qword ptr [rdi + 4], xmm1
	movss xmm0, dword ptr [rax + 12]
	subss xmm0, xmm2
	movss dword ptr [rdi + 12], xmm0
	mov rax, qword ptr [rbx]
	movss xmm0, dword ptr [rax]
	mulss xmm0, dword ptr [rip + int_16c910]
	mov rax, qword ptr [rbx + 48]
	mov rax, qword ptr [rax]
	cmp byte ptr [rax], 0
	lea rax, [rip + vise_data_1bb4ec]
	lea rsi, [rip + vise_data_1bb4dc]
	cmove rsi, rax
	call draw_bordered_box
	mov rax, qword ptr [rbx + 8]
	mov rcx, qword ptr [rbx + 24]
	movss xmm0, dword ptr [rcx]
	movss dword ptr [rbp - 64], xmm0
	movss xmm0, dword ptr [rax]
	movss dword ptr [rbp - 48], xmm0
	mov rax, qword ptr [rbx + 40]
	mov rdi, qword ptr [rax]
	movss xmm0, dword ptr [rip + int_16c6d0]
	mulss xmm0, dword ptr [rip + vise_int_1ed7bc]
	mov rsi, r14
	call get_text_width
	movss xmm1, dword ptr [rbp - 48]
	subss xmm1, xmm0
	mulss xmm1, dword ptr [rip + int_16c700]
	addss xmm1, dword ptr [rbp - 64]
	movaps xmm0, xmm1
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 24]
	movss xmm1, dword ptr [rax]
	mulss xmm1, dword ptr [rip + int_16c7a8]
	addss xmm1, dword ptr [rcx + 4]
	mov rax, qword ptr [rbx + 40]
	mov rdi, qword ptr [rax]
	lea r15, [rip + vise_data_3be420]
	mov rsi, r14
	movss xmm2, dword ptr [rbp - 28]
	mov rdx, r15
	call draw_overlay_text_9426c
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 24]
	movss xmm1, dword ptr [rip + int_16c7a8]
	mulss xmm1, dword ptr [rax]
	movss xmm0, dword ptr [rcx + 8]
	addss xmm0, xmm1
	addss xmm1, dword ptr [rcx + 4]
	mov rax, qword ptr [rbx + 56]
	mov rdi, qword ptr [rax]
	mov rax, qword ptr [rbx + 64]
	mov rsi, qword ptr [rax]
	movss xmm2, dword ptr [rbp - 28]
	mov rdx, r15
	call draw_overlay_text_9426c
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_slider_contents, . - draw_slider_contents
.endif

// Draws a widget's background with focus highlight.
.ifndef FROM_C_draw_widget_frame
	.section .text.draw_widget_frame,"ax",@progbits
	.globl draw_widget_frame
	.type draw_widget_frame,@function
draw_widget_frame:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rdi
	movss xmm2, dword ptr [rip + vise_int_1ed7bc]
	test esi, esi
	je .La197f
	mov r14, rcx
	movups xmm0, xmmword ptr [rbx]
	movaps xmm1, xmm2
	shufps xmm1, xmm2, 0
	mulps xmm1, xmmword ptr [rip + vise_block_16c490]
	addps xmm1, xmm0
	lea rdi, [rbp - 48]
	movaps xmmword ptr [rdi], xmm1
	movss xmm0, dword ptr [rip + int_16c888]
	mulss xmm0, xmm2
	lea rsi, [rip + vise_data_1bb4dc]
	movaps xmmword ptr [rbp - 32], xmm2
	call draw_bordered_box
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, dword ptr [r14 + 12]
	jbe .La1978
	movss xmm0, dword ptr [rip + int_16c7a8]
	mulss xmm0, dword ptr [rbp - 32]
	movaps xmm1, xmmword ptr [rip + vise_block_16ba50]
	lea rsi, [rbp - 48]
	movaps xmmword ptr [rsi], xmm1
	mov rdi, rbx
	call draw_bordered_box
.La1978:
	mov rdx, r14
	movaps xmm2, xmmword ptr [rbp - 32]
.La197f:
	mulss xmm2, dword ptr [rip + int_16c7a8]
	mov rdi, rbx
	movaps xmm0, xmm2
	mov rsi, rdx
	call draw_bordered_box
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size draw_widget_frame, . - draw_widget_frame
.endif

// Draws the text of a text widget.
.ifndef FROM_C_draw_text_widget_contents
	.section .text.draw_text_widget_contents,"ax",@progbits
	.globl draw_text_widget_contents
	.type draw_text_widget_contents,@function
draw_text_widget_contents:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	movss xmm0, dword ptr [rax]
	movss dword ptr [rbp - 24], xmm0
	movss xmm0, dword ptr [rax + 4]
	addss xmm0, dword ptr [rcx]
	movss dword ptr [rbp - 20], xmm0
	mov rax, qword ptr [rdi + 16]
	mov r14, qword ptr [rax]
	mov rdi, r14
	call strlen
	mov rcx, qword ptr [rbx + 24]
	movss xmm2, dword ptr [rcx]
	lea rdx, [rip + vise_data_3be420]
	movss xmm0, dword ptr [rbp - 24]
	movss xmm1, dword ptr [rbp - 20]
	mov rdi, r14
	mov rsi, rax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp draw_overlay_text_9426c
	int3
	.size draw_text_widget_contents, . - draw_text_widget_contents
.endif

// Draws a button's frame and label.
.ifndef FROM_C_draw_button_contents
	.section .text.draw_button_contents,"ax",@progbits
	.globl draw_button_contents
	.type draw_button_contents,@function
draw_button_contents:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	mov rax, qword ptr [rbx + 8]
	movzx esi, byte ptr [rax]
	lea rdx, [rip + vise_data_3be430]
	lea rcx, [rip + vise_data_3be440]
	call draw_widget_frame
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 16]
	movss xmm2, dword ptr [rcx]
	movss xmm0, dword ptr [rip + int_16c5f8]
	mulss xmm0, xmm2
	addss xmm0, dword ptr [rax]
	movss xmm1, dword ptr [rip + int_16c7a8]
	mulss xmm1, xmm2
	addss xmm1, dword ptr [rax + 4]
	mov rax, qword ptr [rbx + 24]
	mov rdi, qword ptr [rax]
	mov rax, qword ptr [rbx + 32]
	mulss xmm2, dword ptr [rip + int_16c6d0]
	mov rsi, qword ptr [rax]
	lea rdx, [rip + vise_data_3be420]
	add rsp, 8
	pop rbx
	pop rbp
	jmp draw_overlay_text_9426c
	.size draw_button_contents, . - draw_button_contents
.endif

// Draws a check box with its mark and label.
.ifndef FROM_C_draw_checkbox_contents
	.section .text.draw_checkbox_contents,"ax",@progbits
	.globl draw_checkbox_contents
	.type draw_checkbox_contents,@function
draw_checkbox_contents:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	mov rax, qword ptr [rbx + 8]
	movzx esi, byte ptr [rax]
	lea rdx, [rip + vise_data_1bb4bc]
	lea rcx, [rip + vise_data_1bb4cc]
	call draw_widget_frame
	mov rax, qword ptr [rbx + 16]
	mov rax, qword ptr [rax]
	cmp dword ptr [rax], 0
	je .La1af8
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 24]
	movups xmm0, xmmword ptr [rax]
	movss xmm1, dword ptr [rcx]
	shufps xmm1, xmm1, 0
	movaps xmm2, xmm0
	addps xmm2, xmm1
	subps xmm0, xmm1
	movsd xmm0, xmm2
	lea rdi, [rbp - 32]
	movapd xmmword ptr [rdi], xmm0
	mov rax, qword ptr [rbx + 32]
	movss xmm0, dword ptr [rax]
	mulss xmm0, dword ptr [rip + int_16c910]
	lea rsi, [rip + vise_data_1bb4dc]
	call draw_bordered_box
.La1af8:
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 32]
	movss xmm2, dword ptr [rcx]
	movss xmm1, dword ptr [rip + int_16c7a8]
	mulss xmm1, xmm2
	movss xmm0, dword ptr [rax + 8]
	addss xmm0, xmm1
	mov rax, qword ptr [rbx + 40]
	addss xmm1, dword ptr [rax + 4]
	mov rax, qword ptr [rbx + 48]
	mov rdi, qword ptr [rax]
	mov rax, qword ptr [rbx + 56]
	mov rsi, qword ptr [rax]
	mulss xmm2, dword ptr [rip + int_16c6d0]
	lea rdx, [rip + vise_data_3be420]
	call draw_overlay_text_9426c
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size draw_checkbox_contents, . - draw_checkbox_contents
.endif
