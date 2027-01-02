// The exact code of modhost/settings.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Reads mods/goodloader.ini once and remembers whether sound is set to note or off.
.ifndef FROM_C_is_sound_note_enabled
	.section .text.is_sound_note_enabled,"ax",@progbits
	.globl is_sound_note_enabled
	.type is_sound_note_enabled,@function
is_sound_note_enabled:
	cmp dword ptr [rip + settings_int_1e989c], 0
	js .L3970d
	setne al
	ret
.L3970d:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea rdi, [rip + aModsGoodloader]
	call find_written_file
	mov rbx, rax
	lea rdi, [rip + aSoundNote]
	call strlen
	test rbx, rbx
	je .L3980e
	mov rdi, qword ptr [rbx + 96]
	test rdi, rdi
	je .L397a3
	mov r14, rax
	xor r12d, r12d
	lea r15, [rip + aSoundNote]
	jmp .L39768
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L39760:
	inc r12d
	test rdi, rdi
	je .L397a3
.L39768:
	mov r12d, r12d
	lea rax, [r14 + r12]
	mov ecx, dword ptr [rbx + 104]
	cmp rax, rcx
	ja .L397a3
	test r12, r12
	je .L39787
	lea eax, [r12 - 1]
	cmp byte ptr [rdi + rax], 10
	jne .L39760
.L39787:
	add rdi, r12
	mov rsi, r15
	mov rdx, r14
	call memcmp
	test eax, eax
	je .L3983d
	mov rdi, qword ptr [rbx + 96]
	jmp .L39760
.L397a3:
	lea rdi, [rip + aSoundOff]
	call strlen
	mov rdi, qword ptr [rbx + 96]
	test rdi, rdi
	je .L3981a
	mov r15, rax
	xor r14d, r14d
	lea r12, [rip + aSoundOff]
	xor r13d, r13d
	jmp .L397d8
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L397d0:
	inc r13d
	test rdi, rdi
	je .L3981d
.L397d8:
	mov r13d, r13d
	lea rax, [r15 + r13]
	mov ecx, dword ptr [rbx + 104]
	cmp rax, rcx
	ja .L3981d
	test r13, r13
	je .L397f6
	lea eax, [r13 - 1]
	cmp byte ptr [rdi + rax], 10
	jne .L397d0
.L397f6:
	add rdi, r13
	mov rsi, r12
	mov rdx, r15
	call memcmp
	test eax, eax
	je .L39845
	mov rdi, qword ptr [rbx + 96]
	jmp .L397d0
.L3980e:
	lea rdi, [rip + aSoundOff]
	call strlen
.L3981a:
	xor r14d, r14d
.L3981d:
	mov edi, r14d
	call open_sound_output
	movzx ecx, al
	mov dword ptr [rip + settings_int_1e989c], ecx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L3983d:
	mov r14d, 1
	jmp .L3981d
.L39845:
	mov r14d, 2
	jmp .L3981d
	nop dword ptr [rax]
	.size is_sound_note_enabled, . - is_sound_note_enabled
.endif

// Saves settings files changed at least half a second ago.
.ifndef FROM_C_flush_changed_settings_files
	.section .text.flush_changed_settings_files,"ax",@progbits
	.globl flush_changed_settings_files
	.type flush_changed_settings_files,@function
flush_changed_settings_files:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	inc dword ptr [rip + settings_int_1eb0d8]
	xor ebx, ebx
	lea r14, [rip + settings_data_3666a0]
.L6f135:
	cmp byte ptr [rbx + r14 + 138], 0
	je .L6f15d
	call get_game_tick_time
	sub eax, dword ptr [rbx + r14 + 148]
	cmp eax, 500
	jb .L6f15d
	lea rdi, [r14 + rbx]
	call save_settings_file
.L6f15d:
	add rbx, 160
	cmp rbx, 5120
	jne .L6f135
	pop rbx
	pop r14
	pop rbp
	ret
	.size flush_changed_settings_files, . - flush_changed_settings_files
.endif

// Reads a whole number from the mod's ini file.
.ifndef FROM_C_configGetInt
	.section .text.configGetInt,"ax",@progbits
	.globl configGetInt
	.type configGetInt,@function
configGetInt:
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
	mov ebx, r8d
	mov r14, rdx
	mov r15, rcx
	mov rdi, qword ptr [rbp + 8]
	call get_caller_ini_file
	lea rcx, [rbp - 288]
	mov rdi, rax
	mov rsi, r15
	mov rdx, r14
	call read_short_ini_value
	test al, al
	je .L6f20b
	lea rdi, [rbp - 288]
	lea rsi, [rbp - 212]
	call parse_integer_prefix
	test al, al
	je .L6f20b
	mov ebx, dword ptr [rbp - 212]
.L6f20b:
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
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size configGetInt, . - configGetInt
.endif

// Reads a decimal number from the mod's ini file.
.ifndef FROM_C_configGetFloat
	.section .text.configGetFloat,"ax",@progbits
	.globl configGetFloat
	.type configGetFloat,@function
configGetFloat:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 256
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
	movss dword ptr [rbp - 196], xmm2
	mov rbx, rdx
	mov r14, rcx
	mov rdi, qword ptr [rbp + 8]
	call get_caller_ini_file
	lea rcx, [rbp - 288]
	mov rdi, rax
	mov rsi, r14
	mov rdx, rbx
	call read_short_ini_value
	test al, al
	je .L6f30d
	mov r14b, byte ptr [rbp - 288]
	lea eax, [r14 - 43]
	xor ecx, ecx
	test al, -3
	sete cl
	lea rbx, [rcx + rbp]
	add rbx, -288
	mov al, byte ptr [rbx]
	lea ecx, [rax - 58]
	xorpd xmm4, xmm4
	cmp cl, -10
	jae .L6f31a
	movss xmm3, dword ptr [rbp - 196]
	jmp .L6f34c
.L6f30d:
	movss xmm0, dword ptr [rbp - 196]
	jmp .L6f442
.L6f31a:
	movsd xmm0, qword ptr [rip + long_16d188]
	movss xmm3, dword ptr [rbp - 196]
.L6f32a:
	add al, -48
	movsx eax, al
	xorps xmm1, xmm1
	cvtsi2sd xmm1, eax
	mulsd xmm4, xmm0
	addsd xmm4, xmm1
	mov al, byte ptr [rbx + 1]
	inc rbx
	lea edx, [rax - 48]
	cmp dl, 10
	jb .L6f32a
.L6f34c:
	cmp al, 46
	jne .L6f396
	mov al, byte ptr [rbx + 1]
	inc rbx
	lea edx, [rax - 48]
	cmp dl, 9
	ja .L6f396
	movsd xmm0, qword ptr [rip + long_16d138]
	movsd xmm1, qword ptr [rip + long_16d188]
.L6f36e:
	add al, -48
	movsx eax, al
	xorps xmm2, xmm2
	cvtsi2sd xmm2, eax
	divsd xmm0, xmm1
	mulsd xmm2, xmm0
	addsd xmm4, xmm2
	mov al, byte ptr [rbx + 1]
	inc rbx
	lea ecx, [rax - 48]
	cmp cl, 10
	jb .L6f36e
	jmp .L6f39f
.L6f396:
	cmp cl, -10
	jb .L6f43f
.L6f39f:
	mov ecx, eax
	and cl, -33
	cmp cl, 69
	jne .L6f43b
	movapd xmmword ptr [rbp - 224], xmm4
	lea rdi, [rbx + 1]
	lea rsi, [rbp - 200]
	call parse_integer_prefix
	test al, al
	je .L6f3fc
	mov eax, dword ptr [rbp - 200]
	cmp eax, 60
	jg .L6f3fc
	cmp eax, -60
	jl .L6f3fc
	test eax, eax
	movapd xmm1, xmmword ptr [rbp - 224]
	jle .L6f406
	inc eax
	movsd xmm0, qword ptr [rip + long_16d188]
.L6f3ef:
	mulsd xmm1, xmm0
	dec eax
	cmp eax, 1
	ja .L6f3ef
	jmp .L6f418
.L6f3fc:
	movss xmm3, dword ptr [rbp - 196]
	jmp .L6f43f
.L6f406:
	jns .L6f418
	movsd xmm0, qword ptr [rip + long_16d188]
.L6f410:
	divsd xmm1, xmm0
	inc eax
	jne .L6f410
.L6f418:
	movapd xmmword ptr [rbp - 224], xmm1
	mov rdi, rbx
	call strlen
	movapd xmm4, xmmword ptr [rbp - 224]
	mov al, byte ptr [rbx + rax]
	movss xmm3, dword ptr [rbp - 196]
.L6f43b:
	test al, al
	je .L6f48c
.L6f43f:
	movaps xmm0, xmm3
.L6f442:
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
	add rsp, 256
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.L6f48c:
	cmp r14b, 45
	jne .L6f49a
	xorpd xmm4, xmmword ptr [rip + block_16c180]
.L6f49a:
	xorps xmm0, xmm0
	cvtsd2ss xmm0, xmm4
	movaps xmm1, xmm0
	subss xmm1, xmm0
	xorpd xmm2, xmm2
	ucomiss xmm1, xmm2
	jne .L6f43f
	jnp .L6f442
	jmp .L6f43f
	.size configGetFloat, . - configGetFloat
.endif

// Reads a true or false value from the ini file.
.ifndef FROM_C_configGetBool
	.section .text.configGetBool,"ax",@progbits
	.globl configGetBool
	.type configGetBool,@function
configGetBool:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 224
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
	mov ebx, r8d
	mov r14, rdx
	mov r15, rcx
	mov rdi, qword ptr [rbp + 8]
	call get_caller_ini_file
	lea rcx, [rbp - 272]
	mov rdi, rax
	mov rsi, r15
	mov rdx, r14
	call read_short_ini_value
	test al, al
	je .L6f594
	xor r15d, r15d
	lea r12, [rip + settings_pointer_1eb0e0]
	lea r14, [rbp - 272]
.L6f544:
	mov rsi, qword ptr [r15 + r12]
	mov rdi, r14
	call strstr
	test eax, eax
	je .L6f58b
	add r15, 8
	cmp r15, 24
	jne .L6f544
	xor r15d, r15d
	lea r12, [rip + settings_pointer_1eb0f8]
	lea r14, [rbp - 272]
.L6f56f:
	mov rsi, qword ptr [r15 + r12]
	mov rdi, r14
	call strstr
	test eax, eax
	je .L6f592
	add r15, 8
	cmp r15, 24
	jne .L6f56f
	jmp .L6f594
.L6f58b:
	mov ebx, 1
	jmp .L6f594
.L6f592:
	xor ebx, ebx
.L6f594:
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
	add rsp, 224
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size configGetBool, . - configGetBool
.endif

// Reads a text from the mod's ini file.
.ifndef FROM_C_configGetString
	.section .text.configGetString,"ax",@progbits
	.globl configGetString
	.type configGetString,@function
configGetString:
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
	mov rbx, r9
	mov r14, r8
	mov r15, rdx
	mov r12, rcx
	mov r13d, dword ptr [rbp + 48]
	mov rdi, qword ptr [rbp + 8]
	call get_caller_ini_file
	mov rdi, rax
	mov rsi, r12
	mov rdx, r15
	mov rcx, r14
	mov r8, rbx
	mov r9d, r13d
	call get_ini_text_value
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
	.size configGetString, . - configGetString
.endif

// Writes a value into the mod's ini file.
.ifndef FROM_C_configSet
	.section .text.configSet,"ax",@progbits
	.globl configSet
	.type configSet,@function
configSet:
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
	mov r15, rcx
	mov rdi, qword ptr [rbp + 8]
	call get_caller_ini_file
	mov rdi, rax
	mov rsi, r15
	mov rdx, r14
	mov rcx, rbx
	call set_ini_value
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
	.size configSet, . - configSet
.endif

// Returns the version counter of the mod's ini file.
.ifndef FROM_C_configVersion
	.section .text.configVersion,"ax",@progbits
	.globl configVersion
	.type configVersion,@function
configVersion:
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
	mov rdi, qword ptr [rbp + 8]
	call get_caller_ini_file
	test rax, rax
	je .L6f7e4
	mov eax, dword ptr [rax + 140]
	jmp .L6f7e6
.L6f7e4:
	xor eax, eax
.L6f7e6:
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
	lea rax, [rip + get_named_ini_value]
	jmp inside_434d7
	lea rax, [rip + set_named_ini_value]
	jmp inside_434d7
	lea rax, [rip + get_named_ini_version]
	jmp inside_434d7
	.size configVersion, . - configVersion
.endif

// Copies a short ini value into a small buffer.
.ifndef FROM_C_read_short_ini_value
	.section .text.read_short_ini_value,"ax",@progbits
	.globl read_short_ini_value
	.type read_short_ini_value,@function
read_short_ini_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rcx
	lea rcx, [rbp - 32]
	call find_ini_value_start
	test al, al
	je .L6f978
	mov rsi, qword ptr [rbp - 32]
	mov r14, qword ptr [rbp - 24]
	xor eax, eax
	sub r14, rsi
	je .L6f97a
	cmp r14, 63
	ja .L6f97a
	mov rdi, rbx
	mov rdx, r14
	call memcpy_import
	mov byte ptr [rbx + r14], 0
	mov al, 1
	jmp .L6f97a
.L6f978:
	xor eax, eax
.L6f97a:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_short_ini_value, . - read_short_ini_value
.endif

// Loads the ini file that belongs to the calling module.
.ifndef FROM_C_get_caller_ini_file
	.section .text.get_caller_ini_file,"ax",@progbits
	.globl get_caller_ini_file
	.type get_caller_ini_file,@function
get_caller_ini_file:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	lea rsi, [rip + aIni]
	lea rdx, [rbp - 96]
	call build_module_file_path
	test al, al
	je .L6f9aa
	lea rdi, [rbp - 96]
	call load_cached_ini_file
	jmp .L6f9ac
.L6f9aa:
	xor eax, eax
.L6f9ac:
	add rsp, 96
	pop rbp
	ret
	.size get_caller_ini_file, . - get_caller_ini_file
.endif

// Returns on a missing file, else looks up the value.
.ifndef FROM_C_find_ini_value_start
	.section .text.find_ini_value_start,"ax",@progbits
	.globl find_ini_value_start
	.type find_ini_value_start,@function
find_ini_value_start:
	test rdi, rdi
	.byte 0x74,0x2b
	.size find_ini_value_start, . - find_ini_value_start
.endif

// Looks up a section and key and returns the value range.
.ifndef FROM_C_find_ini_value
	.section .text.find_ini_value,"ax",@progbits
	.globl find_ini_value
	.type find_ini_value,@function
find_ini_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rbx, rcx
	mov rcx, rdx
	mov rdx, rsi
	mov rsi, rdi
	cmp byte ptr [rdi + 137], 0
	je .L6faaf
.L6faa1:
	xor eax, eax
.L6faa3:
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_6faac
inside_6faac:
	xor eax, eax
	ret
.L6faaf:
	xor eax, eax
	test rcx, rcx
	je .L6faa3
	cmp qword ptr [rsi + 96], 0
	je .L6faa3
	cmp byte ptr [rcx], 0
	je .L6faa1
	lea r14, [rbp - 64]
	mov rdi, r14
	call locate_ini_key_line
	movups xmm0, xmmword ptr [r14 + 16]
	movups xmmword ptr [rbx], xmm0
	cmp qword ptr [r14], 0
	setne al
	jmp .L6faa3
	.size find_ini_value, . - find_ini_value
.endif

// Scans ini text for the section and key.
.ifndef FROM_C_locate_ini_key_line
	.section .text.locate_ini_key_line,"ax",@progbits
	.globl locate_ini_key_line
	.type locate_ini_key_line,@function
locate_ini_key_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 64], rcx
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 32], xmm0
	movups xmmword ptr [rdi + 16], xmm0
	movups xmmword ptr [rdi], xmm0
	test rdx, rdx
	lea rax, [rip + data_15b0c2]
	cmovne rax, rdx
	mov qword ptr [rbp - 72], rax
	mov al, byte ptr [rax]
	mov byte ptr [rbp - 41], al
	test al, al
	sete byte ptr [rdi + 40]
	sete al
	mov dword ptr [rbp - 48], eax
	mov r12, qword ptr [rsi + 96]
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rdi + 32], r12
	test r12, r12
	je .L6fc4f
	cmp byte ptr [r12], 0
	je .L6fc4f
	mov rbx, qword ptr [rsi + 104]
	add rbx, r12
.L6fb4c:
	mov r15, r12
	mov rdi, r12
	mov esi, 10
	call strchr
	lea r12, [rax + 1]
	test rax, rax
	cmove rax, rbx
	cmove r12, rbx
	mov rdi, r15
	mov rsi, rax
	call trim_white_space
	cmp rax, rdx
	je .L6fc44
	mov r14, rax
	mov r13, rdx
	cmp byte ptr [rax], 91
	jne .L6fbee
	sub r13, r14
	mov rdi, r14
	mov esi, 93
	mov rdx, r13
	call snprintf
	test byte ptr [rbp - 48], 1
	jne .L6fc4f
	cmp byte ptr [rbp - 41], 0
	je .L6fc4f
	test rax, rax
	je .L6fc3d
	inc r14
	mov rdi, r14
	mov rsi, rax
	call trim_white_space
	mov rdi, rax
	mov rsi, rdx
	mov rdx, qword ptr [rbp - 72]
	call equals_text_ignoring_case
	test al, al
	je .L6fc3d
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rax + 40], 1
	mov qword ptr [rax + 32], r12
	mov al, 1
	mov dword ptr [rbp - 48], eax
	jmp .L6fc44
.L6fbee:
	test byte ptr [rbp - 48], 1
	je .L6fc44
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax + 32], r12
	cmp byte ptr [r14], 59
	je .L6fc44
	mov rdx, r13
	sub rdx, r14
	mov rdi, r14
	mov esi, 61
	call snprintf
	test rax, rax
	je .L6fc44
	mov rdi, r14
	mov rsi, rax
	mov r14, rax
	call trim_white_space
	mov rdi, rax
	mov rsi, rdx
	mov rdx, qword ptr [rbp - 64]
	call equals_text_ignoring_case
	test al, al
	je .L6fc44
	jmp .L6fc62
.L6fc3d:
	mov dword ptr [rbp - 48], 0
.L6fc44:
	cmp byte ptr [r12], 0
	jne .L6fb4c
.L6fc4f:
	mov rax, qword ptr [rbp - 56]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6fc62:
	inc r14
	cmp r14, r13
	mov rdi, r14
	jae .L6fc97
	movabs rax, 4294976000
	mov rsi, rdi
.L6fc7a:
	cmp byte ptr [rsi], 59
	jne .L6fc8f
	movzx ecx, byte ptr [rsi - 1]
	cmp rcx, 32
	ja .L6fc8f
	bt rax, rcx
	jb .L6fc9a
.L6fc8f:
	inc rsi
	cmp rsi, r13
	jb .L6fc7a
.L6fc97:
	mov rsi, r13
.L6fc9a:
	mov rbx, qword ptr [rbp - 56]
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 8], r12
	mov r14, rdi
	call trim_white_space
	mov qword ptr [rbx + 16], rax
	mov qword ptr [rbx + 24], rdx
	cmp rax, rdx
	jne .L6fc4f
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax + 16], r14
	mov qword ptr [rax + 24], r14
	jmp .L6fc4f
	.size locate_ini_key_line, . - locate_ini_key_line
.endif

// Returns an ini file from 32 cache slots, loading it if needed.
.ifndef FROM_C_load_cached_ini_file
	.section .text.load_cached_ini_file,"ax",@progbits
	.globl load_cached_ini_file
	.type load_cached_ini_file,@function
load_cached_ini_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rdi
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	lea r13, [rip + settings_data_3666a0]
	xor r15d, r15d
	xor r12d, r12d
.L6fe43:
	lea rbx, [r12 + r13]
	mov rdi, rbx
	mov rsi, r14
	call strcmp
	test eax, eax
	je .L6fe7c
.L6fe56:
	test r15, r15
	je .L6fe77
	cmp byte ptr [rbx], 0
	je .L6fe77
	cmp byte ptr [r15], 0
	je .L6fe86
	mov eax, dword ptr [r12 + r13 + 152]
	cmp eax, dword ptr [r15 + 152]
	jae .L6fe86
.L6fe77:
	mov r15, rbx
	jmp .L6fe86
.L6fe7c:
	cmp byte ptr [r14], 0
	je .L6fe56
	mov qword ptr [rbp - 56], rbx
.L6fe86:
	add r12, 160
	cmp r12, 5120
	jne .L6fe43
	mov r12, qword ptr [rbp - 56]
	mov rbx, r12
	test r12, r12
	jne .L6fee8
	cmp byte ptr [r15 + 138], 0
	je .L6feb4
	mov rdi, r15
	call save_settings_file
.L6feb4:
	mov rdi, qword ptr [r15 + 96]
	call free
	mov edx, 160
	mov rdi, r15
	xor esi, esi
	call memset
	lea rdx, [rip + aS_5]
	mov esi, 96
	mov rdi, r15
	mov rcx, r14
	xor eax, eax
	call measure_text_length_import
	mov rbx, r15
.L6fee8:
	mov eax, dword ptr [rip + settings_int_1eb0d8]
	mov dword ptr [rbx + 152], eax
	cmp dword ptr [rbx + 144], eax
	je .L70071
	cmp byte ptr [rbx + 138], 0
	jne .L70071
	mov dword ptr [rbx + 144], eax
	xorps xmm0, xmm0
	lea rsi, [rbp - 80]
	movaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 0
	mov rdi, rbx
	call find_file_info
	test r12, r12
	je .L6ff52
	cmp byte ptr [rbx + 136], al
	jne .L6ff52
	mov rcx, qword ptr [rbp - 80]
	cmp rcx, qword ptr [rbx + 112]
	jne .L6ff52
	mov rcx, qword ptr [rbp - 72]
	cmp rcx, qword ptr [rbx + 120]
	je .L70071
.L6ff52:
	mov byte ptr [rbx + 136], al
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rbx + 112], xmm0
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rbx + 128], rcx
	inc dword ptr [rbx + 140]
	mov qword ptr [rbp - 48], 0
	xor r14d, r14d
	xor r12d, r12d
	test al, al
	je .L6ffda
	cmp qword ptr [rbx + 112], 1048576
	mov r13d, 0
	ja .L6ffdd
	lea rsi, [rbp - 48]
	mov rdi, rbx
	call load_whole_file
	mov r14, rax
	xor r13d, r13d
	test rax, rax
	setne r12b
	je .L6ffdd
	cmp qword ptr [rbp - 48], 3
	jb .L6ffdd
	movzx eax, word ptr [r14]
	xor eax, 48111
	movzx ecx, byte ptr [r14 + 2]
	xor ecx, 191
	xor edx, edx
	or cx, ax
	sete dl
	lea r13, [rdx + 2*rdx]
	mov r12b, 1
	jmp .L6ffdd
.L6ffda:
	xor r13d, r13d
.L6ffdd:
	mov rdi, qword ptr [rbx + 96]
	call free
	mov rax, qword ptr [rbp - 48]
	mov rcx, r13
	neg rcx
	lea rdi, [rax + rcx]
	inc rdi
	call malloc
	mov qword ptr [rbx + 96], rax
	mov qword ptr [rbx + 104], 0
	test rax, rax
	je .L7004c
	mov r15, rax
	test r12b, r12b
	je .L70055
	lea rax, [r14 + r13]
	mov r12, qword ptr [rbp - 48]
	sub r12, r13
	mov r13, rax
	mov rdi, rax
	mov rsi, r12
	call check_utf8_text
	xor al, 1
	mov byte ptr [rbx + 137], al
	jne .L70061
	mov qword ptr [rbx + 104], r12
	mov rdi, r15
	mov rsi, r13
	mov rdx, r12
	call memcpy_import
	jmp .L70064
.L7004c:
	mov byte ptr [rbx + 137], 1
	jmp .L70069
.L70055:
	mov al, byte ptr [rbx + 136]
	mov byte ptr [rbx + 137], al
.L70061:
	xor r12d, r12d
.L70064:
	mov byte ptr [r15 + r12], 0
.L70069:
	mov rdi, r14
	call free
.L70071:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_cached_ini_file, . - load_cached_ini_file
.endif

// Writes a changed ini file and logs a failure.
.ifndef FROM_C_save_settings_file
	.section .text.save_settings_file,"ax",@progbits
	.globl save_settings_file
	.type save_settings_file,@function
save_settings_file:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov byte ptr [rdi + 138], 0
	mov rsi, qword ptr [rdi + 96]
	mov rdx, qword ptr [rdi + 104]
	call write_virtual_file
	test al, al
	jne .L70126
	lea rdi, [rip + aSCouldNotBeSav]
	mov rsi, rbx
	xor eax, eax
	call write_log_line_cc1cc
.L70126:
	lea rsi, [rbx + 112]
	mov rdi, rbx
	call find_file_info
	mov byte ptr [rbx + 136], al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size save_settings_file, . - save_settings_file
.endif

// Copies an ini value or the default into the caller's buffer.
.ifndef FROM_C_get_ini_text_value
	.section .text.get_ini_text_value,"ax",@progbits
	.globl get_ini_text_value
	.type get_ini_text_value,@function
get_ini_text_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, r9d
	mov r14, r8
	mov r15, rcx
	lea rcx, [rbp - 56]
	call find_ini_value_start
	test al, al
	je .L7025f
	mov r13, qword ptr [rbp - 56]
	mov r12, qword ptr [rbp - 48]
	sub r12, r13
	lea rdi, [r12 + 1]
	call malloc
	test rax, rax
	je .L70290
	mov r15, rax
	mov rdi, rax
	mov rsi, r13
	mov rdx, r12
	call memcpy_import
	mov byte ptr [r15 + r12], 0
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	mov ebx, eax
	mov rdi, r15
	call free
	mov eax, ebx
	jmp .L70295
.L7025f:
	test r15, r15
	je .L7027f
	mov rdi, r15
	mov rsi, r14
	mov edx, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp copy_text_to_buffer
.L7027f:
	lea rdi, [rip + data_15b0c2]
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
.L70290:
	mov eax, 4294967295
.L70295:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_ini_text_value, . - get_ini_text_value
.endif

// Changes, adds or removes a key in the ini text.
.ifndef FROM_C_set_ini_value
	.section .text.set_ini_value,"ax",@progbits
	.globl set_ini_value
	.type set_ini_value,@function
set_ini_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r12, rsi
	test rsi, rsi
	lea r14, [rip + data_15b0c2]
	cmove r12, r14
	xor r13d, r13d
	test rdi, rdi
	je .L702dd
	mov rbx, rdi
	cmp byte ptr [rdi + 137], 0
	je .L702f2
.L702dd:
	mov eax, r13d
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L702f2:
	mov r15, rdx
	test rdx, rdx
	je .L702dd
	mov rax, qword ptr [rbx + 96]
	test rax, rax
	je .L702dd
	cmp byte ptr [r15], 0
	je .L702dd
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 56], rcx
	mov rdi, r15
	mov esi, 1
	mov edx, 61
	call check_ini_text_allowed
	test al, al
	je .L702dd
	xor r13d, r13d
	mov rdi, r12
	xor esi, esi
	mov edx, 93
	call check_ini_text_allowed
	test al, al
	je .L702dd
	cmp qword ptr [rbp - 56], 0
	je .L70358
	xor r13d, r13d
	mov rdi, qword ptr [rbp - 56]
	xor esi, esi
	xor edx, edx
	call check_ini_text_allowed
	test al, al
	je .L702dd
.L70358:
	lea r13, [rbp - 128]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r12
	mov rcx, r15
	call locate_ini_key_line
	mov rsi, qword ptr [r13]
	mov rdi, qword ptr [rbp - 56]
	test rdi, rdi
	jne .L703a1
	test rsi, rsi
	je .L703a1
	mov rdx, qword ptr [rbp - 120]
	xorps xmm0, xmm0
	lea rcx, [rbp - 176]
	movaps xmmword ptr [rcx + 16], xmm0
	movaps xmmword ptr [rcx], xmm0
	mov qword ptr [rcx + 32], 0
	mov rdi, rbx
	jmp .L703f1
.L703a1:
	test rsi, rsi
	je .L703ff
	mov r12, qword ptr [rbp - 112]
	mov r15, qword ptr [rbp - 104]
	mov r13, r15
	sub r13, r12
	mov r14, rdi
	call strlen
	cmp r13, rax
	jne .L703d3
	mov rdi, r12
	mov rsi, r14
	mov rdx, r13
	call strncasecmp
	test eax, eax
	je .L70417
.L703d3:
	xorps xmm0, xmm0
	lea rcx, [rbp - 176]
	movups xmmword ptr [rcx + 24], xmm0
	movups xmmword ptr [rcx + 8], xmm0
	mov qword ptr [rcx], r14
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r15
.L703f1:
	call splice_ini_text
	movzx r13d, al
	jmp .L702dd
.L703ff:
	test rdi, rdi
	je .L70417
	mov r13b, byte ptr [rbp - 88]
	test r13b, r13b
	je .L70422
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 48]
	jmp .L7042d
.L70417:
	mov r13d, 1
	jmp .L702dd
.L70422:
	mov rax, qword ptr [rbx + 104]
	mov rcx, qword ptr [rbp - 48]
	add rax, rcx
.L7042d:
	cmp rax, rcx
	mov qword ptr [rbp - 48], rax
	jbe .L7045d
	cmp byte ptr [rax - 1], 10
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 64], 0
	je .L7046c
	lea rsi, [rip + settings_text_15fa0f]
	lea rdi, [rbp - 80]
	call append_text_to_builder
	jmp .L7046c
.L7045d:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 64], 0
.L7046c:
	test r13b, r13b
	jne .L704ab
	cmp qword ptr [rbx + 104], 0
	lea rax, [rip + text_15d2fa]
	lea rsi, [rip + settings_text_161959]
	cmove rsi, rax
	lea rdi, [rbp - 80]
	call append_text_to_builder
	mov rdi, rax
	mov rsi, r12
	call append_text_to_builder
	lea rsi, [rip + settings_text_159ede]
	mov rdi, rax
	call append_text_to_builder
.L704ab:
	lea r12, [rbp - 80]
	mov rdi, r12
	mov rsi, r15
	call append_text_to_builder
	lea rsi, [rip + settings_text_1633d6]
	mov rdi, rax
	call append_text_to_builder
	mov rdi, rax
	mov rsi, qword ptr [rbp - 56]
	call append_text_to_builder
	lea rsi, [rip + settings_text_15fa0f]
	mov rdi, rax
	call append_text_to_builder
	xorps xmm0, xmm0
	lea rcx, [rbp - 176]
	movups xmmword ptr [rcx + 24], xmm0
	movups xmmword ptr [rcx + 8], xmm0
	mov rax, qword ptr [r12]
	test rax, rax
	cmovne r14, rax
	mov qword ptr [rcx], r14
	mov rdi, rbx
	mov rdx, qword ptr [rbp - 48]
	mov rsi, rdx
	call splice_ini_text
	movzx r13d, al
	mov rdi, qword ptr [r12]
	call free
	jmp .L702dd
	.size set_ini_value, . - set_ini_value
.endif

// Rejects names and values that would break the ini file.
.ifndef FROM_C_check_ini_text_allowed
	.section .text.check_ini_text_allowed,"ax",@progbits
	.globl check_ini_text_allowed
	.type check_ini_text_allowed,@function
check_ini_text_allowed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r15d, esi
	mov r14, rdi
	call strlen
	mov rdi, r14
	mov rsi, rax
	call check_utf8_text
	test al, al
	je .L705a9
	test r15b, r15b
	je .L70560
	movzx ecx, byte ptr [r14]
	xor eax, eax
	cmp ecx, 59
	je .L705ab
	cmp ecx, 91
	je .L705ab
.L70560:
	movabs rcx, 4294976000
	mov rdx, r14
.L7056d:
	movzx esi, byte ptr [rdx]
	test esi, esi
	je .L705b6
	xor eax, eax
	cmp esi, 10
	je .L705ab
	cmp esi, 13
	je .L705ab
	test bl, bl
	je .L70589
	cmp sil, bl
	je .L705a9
.L70589:
	cmp rdx, r14
	jbe .L705a4
	cmp sil, 59
	jne .L705a4
	movzx eax, byte ptr [rdx - 1]
	cmp rax, 32
	ja .L705a4
	bt rcx, rax
	jb .L705a9
.L705a4:
	inc rdx
	jmp .L7056d
.L705a9:
	xor eax, eax
.L705ab:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L705b6:
	mov al, 1
	jmp .L705ab
	.size check_ini_text_allowed, . - check_ini_text_allowed
.endif

// Replaces a part of the ini text with new pieces and marks it changed.
.ifndef FROM_C_splice_ini_text
	.section .text.splice_ini_text,"ax",@progbits
	.globl splice_ini_text
	.type splice_ini_text,@function
splice_ini_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, rcx
	mov qword ptr [rbp - 56], rdx
	mov r14, rsi
	mov qword ptr [rbp - 48], rdi
	xor r15d, r15d
	xor ebx, ebx
.L705de:
	mov rdi, qword ptr [r12 + rbx]
	test rdi, rdi
	je .L705ee
	call strlen
	jmp .L705f0
.L705ee:
	xor eax, eax
.L705f0:
	add r15, rax
	add rbx, 8
	cmp rbx, 40
	jne .L705de
	mov r13, r14
	mov rax, qword ptr [rbp - 48]
	sub r13, qword ptr [rax + 96]
	add r14, qword ptr [rax + 104]
	mov rax, qword ptr [rbp - 56]
	add rax, r13
	sub r14, rax
	add r15, r13
	mov qword ptr [rbp - 72], r14
	add r15, r14
	cmp r15, 1048576
	ja .L706e7
	inc r15
	mov rdi, r15
	call malloc
	test rax, rax
	je .L706e7
	mov r14, rax
	mov rax, qword ptr [rbp - 48]
	mov rsi, qword ptr [rax + 96]
	mov rdi, r14
	mov qword ptr [rbp - 64], rsi
	mov rdx, r13
	call memcpy_import
	xor r15d, r15d
	mov qword ptr [rbp - 80], r12
.L70662:
	mov rbx, qword ptr [r12 + r15]
	test rbx, rbx
	je .L70694
	lea r12, [r14 + r13]
	mov rdi, rbx
	call strlen
	mov rdi, r12
	mov r12, qword ptr [rbp - 80]
	mov rsi, rbx
	mov rdx, rax
	call memcpy_import
	mov rdi, rbx
	call strlen
	add r13, rax
.L70694:
	add r15, 8
	cmp r15, 40
	jne .L70662
	mov rdi, r14
	add rdi, r13
	mov rsi, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 72]
	mov rdx, rbx
	call memcpy_import
	add r13, rbx
	mov byte ptr [r14 + r13], 0
	mov rdi, qword ptr [rbp - 64]
	call free
	mov rbx, qword ptr [rbp - 48]
	mov qword ptr [rbx + 96], r14
	mov qword ptr [rbx + 104], r13
	mov byte ptr [rbx + 138], 1
	call get_game_tick_time
	mov dword ptr [rbx + 148], eax
	mov al, 1
	jmp .L706e9
.L706e7:
	xor eax, eax
.L706e9:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size splice_ini_text, . - splice_ini_text
.endif

// Reads a text from an ini file chosen by name.
.ifndef FROM_C_get_named_ini_value
	.section .text.get_named_ini_value,"ax",@progbits
	.globl get_named_ini_value
	.type get_named_ini_value,@function
get_named_ini_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, r9d
	mov r14, r8
	mov r15, rcx
	mov r12, rdx
	mov r13, rsi
	call get_ini_file_by_name
	mov rdi, rax
	mov rsi, r13
	mov rdx, r12
	mov rcx, r15
	mov r8, r14
	mov r9d, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp get_ini_text_value
	.size get_named_ini_value, . - get_named_ini_value
.endif

// Loads the ini file with a given name.
.ifndef FROM_C_get_ini_file_by_name
	.section .text.get_ini_file_by_name,"ax",@progbits
	.globl get_ini_file_by_name
	.type get_ini_file_by_name,@function
get_ini_file_by_name:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	lea rsi, [rip + aIni]
	lea rdx, [rbp - 96]
	call build_named_file_path
	test al, al
	je .L70766
	lea rdi, [rbp - 96]
	call load_cached_ini_file
	jmp .L70768
.L70766:
	xor eax, eax
.L70768:
	add rsp, 96
	pop rbp
	ret
	.size get_ini_file_by_name, . - get_ini_file_by_name
.endif

// Writes a value into an ini file chosen by name.
.ifndef FROM_C_set_named_ini_value
	.section .text.set_named_ini_value,"ax",@progbits
	.globl set_named_ini_value
	.type set_named_ini_value,@function
set_named_ini_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	call get_ini_file_by_name
	mov rdi, rax
	mov rsi, r15
	mov rdx, r14
	mov rcx, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_ini_value
	.size set_named_ini_value, . - set_named_ini_value
.endif

// Returns the version counter of a named ini file.
.ifndef FROM_C_get_named_ini_version
	.section .text.get_named_ini_version,"ax",@progbits
	.globl get_named_ini_version
	.type get_named_ini_version,@function
get_named_ini_version:
	push rbp
	mov rbp, rsp
	call get_ini_file_by_name
	test rax, rax
	je .L7085e
	mov eax, dword ptr [rax + 140]
	jmp .L70860
.L7085e:
	xor eax, eax
.L70860:
	pop rbp
	ret
	.size get_named_ini_version, . - get_named_ini_version
.endif

// Reads one INI value through GetPrivateProfileStringW into UTF-8.
.ifndef FROM_C_read_ini_string
	.section .text.read_ini_string,"ax",@progbits
	.globl read_ini_string
	.type read_ini_string,@function
read_ini_string:
.if GAME_VERSION == 1002
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1112
	mov dword ptr [rbp - 44], r8d
	mov r15, rcx
	mov qword ptr [rbp - 56], rdx
	mov r12, rsi
	mov r13, rdi
	cmp byte ptr [rip + settings_byte_3865f0], 0
	je .L8759f
.L874ef:
	lea rbx, [rbp - 1104]
	mov edx, 520
	mov rdi, rbx
	xor esi, esi
	call memset
	lea r14, [rbp - 576]
	mov edx, 512
	mov rdi, r14
	xor esi, esi
	call memset
	mov edi, 65001
	xor esi, esi
	mov rdx, r13
	mov ecx, 4294967295
	mov r8, rbx
	mov r9d, 260
	call convert_utf8_to_utf16
	mov qword ptr [rsp + 40], rbx
	mov dword ptr [rsp + 32], 256
	lea r8, [rip + data_1a055e]
	mov rcx, r12
	mov rdx, qword ptr [rbp - 56]
	mov r9, r14
	call qword ptr [rip + settings_long_3865e8]
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r14
	mov ecx, 4294967295
	mov r8, r15
	mov r9d, dword ptr [rbp - 44]
	call convert_utf16_if_no_length
	cmp eax, 1
	jg .L87587
	mov byte ptr [r15], 0
.L87587:
	cmp eax, 2
	setge al
	add rsp, 1112
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8759f:
	lea rdi, [rip + aGetprivateprof]
	call find_builtin_windows_function
	mov qword ptr [rip + settings_long_3865e8], rax
	mov byte ptr [rip + settings_byte_3865f0], 1
	jmp .L874ef
	lea rax, [rip + inside_87636]
	jmp inside_434d7
	lea rax, [rip + set_vicehook_key]
	jmp inside_434d7
	lea rax, [rip + get_mod_frame_time]
	jmp inside_434d7
	lea rax, [rip + set_perf_logging]
	jmp inside_434d7
	lea rax, [rip + create_support_bundle]
	jmp inside_434d7
	lea rax, [rip + read_update_check_choice]
	jmp inside_434d7
	lea rax, [rip + set_update_check_choice]
	jmp inside_434d7
	lea rax, [rip + should_start_update_check]
	jmp inside_434d7
	lea rax, [rip + get_update_check_state]
	jmp inside_434d7
	lea rax, [rip + build_update_notice_text]
	jmp inside_434d7
	.globl inside_87636
inside_87636:
	mov eax, 4294967295
	cmp edi, 1
	.byte 0x77,0x1f
.else
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1112
	mov dword ptr [rbp - 44], r8d
	mov r15, rcx
	mov qword ptr [rbp - 56], rdx
	mov r12, rsi
	mov r13, rdi
	cmp byte ptr [rip + data_3865f0_v3], 0
	je .Lv3_875be
.Lv3_8750e:
	lea rbx, [rbp - 1104]
	mov edx, 520
	mov rdi, rbx
	xor esi, esi
	call memset
	lea r14, [rbp - 576]
	mov edx, 512
	mov rdi, r14
	xor esi, esi
	call memset
	mov edi, 65001
	xor esi, esi
	mov rdx, r13
	mov ecx, 4294967295
	mov r8, rbx
	mov r9d, 260
	call convert_utf8_to_utf16
	mov qword ptr [rsp + 40], rbx
	mov dword ptr [rsp + 32], 256
	lea r8, [rip + data_1a055e]
	mov rcx, r12
	mov rdx, qword ptr [rbp - 56]
	mov r9, r14
	call qword ptr [rip + data_3865e8_v3]
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r14
	mov ecx, 4294967295
	mov r8, r15
	mov r9d, dword ptr [rbp - 44]
	call convert_utf16_if_no_length
	cmp eax, 1
	jg .Lv3_875a6
	mov byte ptr [r15], 0
.Lv3_875a6:
	cmp eax, 2
	setge al
	add rsp, 1112
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lv3_875be:
	lea rdi, [rip + aGetprivateprof]
	call find_builtin_windows_function
	mov qword ptr [rip + data_3865e8_v3], rax
	mov byte ptr [rip + data_3865f0_v3], 1
	jmp .Lv3_8750e
	int3
	lea rax, [rip + inside_87656_v3]
	jmp inside_434d7
	lea rax, [rip + set_vicehook_key]
	jmp inside_434d7
	lea rax, [rip + get_mod_frame_time]
	jmp inside_434d7
	lea rax, [rip + set_perf_logging]
	jmp inside_434d7
	lea rax, [rip + create_support_bundle]
	jmp inside_434d7
	lea rax, [rip + read_update_check_choice]
	jmp inside_434d7
	lea rax, [rip + set_update_check_choice]
	jmp inside_434d7
	lea rax, [rip + should_start_update_check]
	jmp inside_434d7
	lea rax, [rip + get_update_check_state]
	jmp inside_434d7
	lea rax, [rip + build_update_notice_text]
	jmp inside_434d7
	.globl inside_87656_v3
inside_87656_v3:
	mov eax, 4294967295
	cmp edi, 1
	.byte 0x77,0x1f
.endif
	.size read_ini_string, . - read_ini_string
.endif

// Writes one value to ViceHook.ini.
.ifndef FROM_C_write_vicehook_ini_value
	.section .text.write_vicehook_ini_value,"ax",@progbits
	.globl write_vicehook_ini_value
	.type write_vicehook_ini_value,@function
write_vicehook_ini_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	mov r15, rdx
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + settings_byte_386600], 0
	je .L87822
.L87794:
	lea r12, [rbp - 608]
	mov edx, 520
	mov rdi, r12
	xor esi, esi
	call memset
	xorps xmm0, xmm0
	lea r13, [rbp - 80]
	movaps xmmword ptr [r13 + 16], xmm0
	movaps xmmword ptr [r13], xmm0
	lea rdx, [rip + aCGoodloaderVic_0]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, r12
	mov r9d, 260
	call convert_utf8_to_utf16
	mov edi, 65001
	xor esi, esi
	mov rdx, r15
	mov ecx, 4294967295
	mov r8, r13
	mov r9d, 16
	call convert_utf8_to_utf16
	mov rcx, r14
	mov rdx, rbx
	mov r8, r13
	mov r9, r12
	call qword ptr [rip + settings_long_3865f8]
	test eax, eax
	setne al
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L87822:
	lea rdi, [rip + aWriteprivatepr]
	call find_builtin_windows_function
	mov qword ptr [rip + settings_long_3865f8], rax
	mov byte ptr [rip + settings_byte_386600], 1
	jmp .L87794
	.size write_vicehook_ini_value, . - write_vicehook_ini_value
.endif

// Returns the table of exported INI file functions.
.ifndef FROM_C_get_profile_export_table
	.section .text.get_profile_export_table,"ax",@progbits
	.globl get_profile_export_table
	.type get_profile_export_table,@function
get_profile_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + settings_pointer_1f3280]
	pop rbp
	ret
	lea rax, [rip + get_profile_section]
	jmp inside_434d7
	lea rax, [rip + get_profile_string]
	jmp inside_434d7
	lea rax, [rip + inside_cb4c0]
	jmp inside_434d7
	lea rax, [rip + get_profile_integer]
	jmp inside_434d7
	lea rax, [rip + write_profile_string]
	jmp inside_434d7
	.size get_profile_export_table, . - get_profile_export_table
.endif

// Copies all entries of an INI section into a double-terminated wide buffer.
.ifndef FROM_C_get_profile_section
	.section .text.get_profile_section,"ax",@progbits
	.globl get_profile_section
	.type get_profile_section,@function
get_profile_section:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1304
	test rdi, rdi
	je .Lcafbd
	mov r15, rsi
	test rsi, rsi
	je .Lcafbd
	cmp edx, 1
	jbe .Lcafbd
	mov rbx, rdi
	mov qword ptr [rbp - 72], rdx
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 208], xmm0
	xor r12d, r12d
	mov qword ptr [rbp - 192], r12
	mov al, 1
	mov byte ptr [rbp - 184], al
	mov qword ptr [rbp - 96], r12
	movaps xmmword ptr [rbp - 112], xmm0
	mov byte ptr [rbp - 88], al
	lea rsi, [rbp - 304]
	mov rdi, rcx
	call resolve_windows_path
	mov byte ptr [rbp - 41], al
	test al, al
	je .Lcae3f
	lea rdi, [rbp - 304]
	lea r14, [rbp - 208]
	mov rsi, r14
	call read_ini_file_text
	mov r12, qword ptr [r14]
.Lcae3f:
	lea rdi, [rbp - 1329]
	mov rsi, rbx
	call convert_ini_name
	test r12, r12
	lea rax, [rip + data_15b0c2]
	cmovne rax, r12
	lea rdi, [rbp - 80]
	mov qword ptr [rdi], rax
	lea rsi, [rbp - 168]
	call parse_next_ini_line
	test al, al
	je .Lcafd0
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 56], r15
	xor r15d, r15d
	lea r13, [rbp - 112]
	lea rbx, [rbp - 80]
	lea r12, [rbp - 168]
	lea r14, [rbp - 1329]
.Lcae98:
	mov eax, dword ptr [rbp - 168]
	cmp eax, 2
	je .Lcaec3
	cmp eax, 1
	jne .Lcaf1d
	mov rdi, qword ptr [rbp - 144]
	mov rsi, qword ptr [rbp - 136]
	mov rdx, r14
	call ini_name_matches
	mov r15d, eax
	jmp .Lcaf1d
.Lcaec3:
	test r15b, 1
	je .Lcaf1d
	mov rsi, qword ptr [rbp - 144]
	mov rdx, qword ptr [rbp - 136]
	sub rdx, rsi
	mov rdi, r13
	call append_to_text_buffer
	mov edx, 1
	mov rdi, r13
	lea rsi, [rip + settings_text_1633d6]
	call append_to_text_buffer
	mov rsi, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 120]
	sub rdx, rsi
	mov rdi, r13
	call append_to_text_buffer
	mov edx, 1
	mov rdi, r13
	lea rsi, [rip + data_15b0c2]
	call append_to_text_buffer
.Lcaf1d:
	mov rdi, rbx
	mov rsi, r12
	call parse_next_ini_line
	test al, al
	jne .Lcae98
	mov rbx, qword ptr [rbp - 104]
	test rbx, rbx
	je .Lcafda
	mov r12, qword ptr [rbp - 112]
	xor r14d, r14d
	mov edi, 65001
	xor esi, esi
	mov rdx, r12
	mov ecx, ebx
	xor r8d, r8d
	xor r9d, r9d
	call convert_utf8_to_utf16
	mov r13b, 1
	test eax, eax
	jle .Lcafe0
	mov r15d, eax
	lea edi, [r15 + r15]
	call malloc
	test rax, rax
	je .Lcafdd
	mov r14, rax
	mov edi, 65001
	xor esi, esi
	mov rdx, r12
	mov ecx, ebx
	mov r8, rax
	mov r9d, r15d
	call convert_utf8_to_utf16
	mov rax, qword ptr [rbp - 72]
	lea ebx, [rax - 2]
	cmp r15d, eax
	mov r12d, ebx
	cmovb r12d, r15d
	lea rdx, [r12 + r12]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r14
	call memcpy_import
	cmp r15d, dword ptr [rbp - 72]
	jae .Lcb055
	mov ebx, r15d
	jmp .Lcafe2
.Lcafbd:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor ebx, ebx
	jmp .Lcb041
.Lcafd0:
	xor r13d, r13d
	xor r14d, r14d
	xor ebx, ebx
	jmp .Lcafea
.Lcafda:
	xor r13d, r13d
.Lcafdd:
	xor r14d, r14d
.Lcafe0:
	xor ebx, ebx
.Lcafe2:
	mov r15, qword ptr [rbp - 56]
.Lcafe6:
	mov r12, qword ptr [rbp - 64]
.Lcafea:
	mov rdi, r14
	call free
	mov rax, qword ptr [rbp - 72]
	add eax, -2
	cmp ebx, eax
	sete al
	and al, r13b
	movzx eax, al
	add eax, ebx
	mov word ptr [r15 + 2*rax], 0
	test ebx, ebx
	jne .Lcb018
	mov word ptr [r15 + 2], 0
.Lcb018:
	mov al, byte ptr [rbp - 41]
	xor al, 1
	movzx r14d, al
	add r14d, r14d
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov rdi, qword ptr [rbp - 112]
	call free
	mov rdi, r12
	call free
.Lcb041:
	mov eax, ebx
	add rsp, 1304
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcb055:
	mov r15, qword ptr [rbp - 56]
	mov word ptr [r15 + 2*r12], 0
	jmp .Lcafe6
	.size get_profile_section, . - get_profile_section
.endif

// Reads an INI file and converts it to UTF-8 text.
.ifndef FROM_C_read_ini_file_text
	.section .text.read_ini_file_text,"ax",@progbits
	.globl read_ini_file_text
	.type read_ini_file_text,@function
read_ini_file_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rsi
	lea rsi, [rbp - 56]
	mov qword ptr [rsi], 0
	call load_whole_file
	test rax, rax
	je .Lcb0d4
	mov rbx, rax
	mov r15, qword ptr [rbp - 56]
	cmp r15, 2
	jb .Lcb174
	mov cl, byte ptr [rbx]
	cmp cl, -1
	je .Lcb0ea
	xor eax, eax
	cmp r15, 2
	je .Lcb176
	cmp cl, -17
	jne .Lcb176
	cmp byte ptr [rbx + 1], -69
	jne .Lcb174
	xor eax, eax
	cmp byte ptr [rbx + 2], -65
	sete al
	lea rax, [rax + 2*rax]
	jmp .Lcb176
.Lcb0d4:
	lea rsi, [rip + data_15b0c2]
	mov rdi, r14
	xor edx, edx
	call append_to_text_buffer
	jmp .Lcb192
.Lcb0ea:
	cmp byte ptr [rbx + 1], -2
	jne .Lcb174
	movabs rax, 8589934590
	add r15, rax
	shr r15
	test r15d, r15d
	je .Lcb1a1
	mov r12, rbx
	add r12, 2
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r12
	mov ecx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call convert_utf16_if_no_length
	test eax, eax
	jle .Lcb1a1
	mov edi, eax
	mov dword ptr [rbp - 44], eax
	call malloc
	mov r9d, dword ptr [rbp - 44]
	test rax, rax
	je .Lcb1a1
	mov r13, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r12
	mov ecx, r15d
	mov r8, rax
	call convert_utf16_if_no_length
	movsxd rdx, eax
	mov rdi, r14
	mov rsi, r13
	jmp .Lcb1b0
.Lcb174:
	xor eax, eax
.Lcb176:
	mov rsi, rbx
	add rsi, rax
	sub r15, rax
	mov rdi, r14
	mov rdx, r15
	call append_to_text_buffer
.Lcb18a:
	mov rdi, rbx
	call free
.Lcb192:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcb1a1:
	lea rsi, [rip + data_15b0c2]
	xor r13d, r13d
	mov rdi, r14
	xor edx, edx
.Lcb1b0:
	call append_to_text_buffer
	mov rdi, r13
	call free
	jmp .Lcb18a
	int3
	.size read_ini_file_text, . - read_ini_file_text
.endif

// Converts a wide section or key name to UTF-8 and notes whether it was given.
.ifndef FROM_C_convert_ini_name
	.section .text.convert_ini_name,"ax",@progbits
	.globl convert_ini_name
	.type convert_ini_name,@function
convert_ini_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, rsi
	mov rbx, rdi
	mov edx, 1024
	xor esi, esi
	call memset
	test r14, r14
	setne byte ptr [rbx + 1024]
	je .Lcb20d
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r14
	mov ecx, 4294967295
	mov r8, rbx
	mov r9d, 1024
	call convert_utf16_if_no_length
.Lcb20d:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size convert_ini_name, . - convert_ini_name
.endif

// Parses the next INI line into section, key and unquoted value.
.ifndef FROM_C_parse_next_ini_line
	.section .text.parse_next_ini_line,"ax",@progbits
	.globl parse_next_ini_line
	.type parse_next_ini_line,@function
parse_next_ini_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, qword ptr [rdi]
	mov r14b, byte ptr [r13]
	test r14b, r14b
	je .Lcb35a
	mov rbx, rsi
	mov r12, rdi
	mov byte ptr [rbp - 41], r14b
	mov rdi, r13
	mov esi, 10
	call strchr
	test rax, rax
	je .Lcb258
	mov r14, rax
	inc r14
	jmp .Lcb266
.Lcb258:
	mov rdi, r13
	call strlen
	add rax, r13
	mov r14, rax
.Lcb266:
	mov rdi, r13
	mov rsi, rax
	call trim_white_space_cb45a
	mov dword ptr [rbx], 0
	mov qword ptr [rbx + 8], r13
	mov qword ptr [rbx + 16], r14
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 24], xmm0
	movups xmmword ptr [rbx + 40], xmm0
	mov qword ptr [r12], r14
	cmp rax, rdx
	mov r14b, byte ptr [rbp - 41]
	je .Lcb35a
	mov r15, rax
	movzx eax, byte ptr [rax]
	cmp eax, 59
	je .Lcb35a
	mov r12, rdx
	sub rdx, r15
	mov rdi, r15
	cmp eax, 91
	jne .Lcb2e7
	mov esi, 93
	call snprintf
	mov dword ptr [rbx], 1
	inc r15
	test rax, rax
	cmovne r12, rax
	mov rdi, r15
	mov rsi, r12
	call trim_white_space_cb45a
	mov qword ptr [rbx + 24], rax
	mov qword ptr [rbx + 32], rdx
	jmp .Lcb35a
.Lcb2e7:
	mov esi, 61
	call snprintf
	test rax, rax
	je .Lcb35a
	mov rcx, r12
	mov r12, rax
	mov dword ptr [rbx], 2
	mov rdi, r15
	mov rsi, rax
	mov r15, rcx
	call trim_white_space_cb45a
	mov qword ptr [rbx + 24], rax
	mov qword ptr [rbx + 32], rdx
	inc r12
	mov rdi, r12
	mov rsi, r15
	call trim_white_space_cb45a
	mov qword ptr [rbx + 40], rax
	mov qword ptr [rbx + 48], rdx
	mov rcx, rdx
	sub rcx, rax
	cmp rcx, 2
	jb .Lcb35a
	movzx ecx, byte ptr [rax]
	cmp ecx, 39
	je .Lcb347
	cmp ecx, 34
	jne .Lcb35a
.Lcb347:
	cmp byte ptr [rdx - 1], cl
	jne .Lcb35a
	dec rdx
	inc rax
	mov qword ptr [rbx + 40], rax
	mov qword ptr [rbx + 48], rdx
.Lcb35a:
	test r14b, r14b
	setne al
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size parse_next_ini_line, . - parse_next_ini_line
.endif

// Compares a parsed name with a wanted name, ignoring case.
.ifndef FROM_C_ini_name_matches
	.section .text.ini_name_matches,"ax",@progbits
	.globl ini_name_matches
	.type ini_name_matches,@function
ini_name_matches:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov rbx, rsi
	mov r15, rdi
	sub rbx, rdi
	mov rdi, rdx
	call strlen
	cmp rbx, rax
	jne .Lcb3a7
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	call strcasecmp
	test eax, eax
	sete al
	jmp .Lcb3a9
.Lcb3a7:
	xor eax, eax
.Lcb3a9:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size ini_name_matches, . - ini_name_matches
.endif

// Reads a string from an INI file or lists keys, with a default.
.ifndef FROM_C_get_profile_string
	.section .text.get_profile_string,"ax",@progbits
	.globl get_profile_string
	.type get_profile_string,@function
get_profile_string:
	push rbp
	mov rbp, rsp
	lea r9, [rip + aW_1]
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_cb4c0
inside_cb4c0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 3368
	xor r13d, r13d
	test rcx, rcx
	je .Lcb855
	test r8d, r8d
	je .Lcb855
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	mov qword ptr [rbp - 56], r8
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	xor eax, eax
	mov qword ptr [rbp - 144], rax
	mov cl, 1
	mov byte ptr [rbp - 136], cl
	mov qword ptr [rbp - 80], rax
	movaps xmmword ptr [rbp - 96], xmm0
	mov byte ptr [rbp - 72], cl
	lea rsi, [rbp - 320]
	mov rdi, r9
	call resolve_windows_path
	mov byte ptr [rbp - 41], al
	test al, al
	mov qword ptr [rbp - 120], rbx
	je .Lcb54e
	lea rdi, [rbp - 320]
	lea rsi, [rbp - 160]
	call read_ini_file_text
	jmp .Lcb563
.Lcb54e:
	lea rsi, [rip + data_15b0c2]
	lea rdi, [rbp - 160]
	xor edx, edx
	call append_to_text_buffer
.Lcb563:
	mov rax, qword ptr [rbp - 160]
	test rax, rax
	lea rbx, [rip + data_15b0c2]
	mov qword ptr [rbp - 64], rax
	cmovne rbx, rax
	lea r13, [rbp - 2370]
	mov rdi, r13
	mov rsi, r12
	call convert_ini_name
	lea r12, [rbp - 1345]
	mov rdi, r12
	mov rsi, r15
	call convert_ini_name
	lea rdi, [rbp - 3395]
	mov rsi, r14
	call convert_ini_name
	mov al, byte ptr [r12 + 1024]
	xor al, 1
	cmp byte ptr [r13 + 1024], 0
	movzx eax, al
	mov ecx, 1
	cmovne ecx, eax
	mov dword ptr [rbp - 48], ecx
	lea rdi, [rbp - 128]
	mov qword ptr [rdi], rbx
	lea rsi, [rbp - 216]
	call parse_next_ini_line
	test al, al
	mov rbx, qword ptr [rbp - 120]
	je .Lcb6d0
	xor r14d, r14d
	lea r13, [rbp - 96]
	lea r12, [rbp - 128]
	lea r15, [rbp - 216]
.Lcb600:
	mov eax, dword ptr [rbp - 216]
	cmp eax, 2
	je .Lcb642
	cmp eax, 1
	jne .Lcb6bd
	cmp byte ptr [rbp - 1346], 0
	mov rsi, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 184]
	je .Lcb67a
	mov rdi, rsi
	mov rsi, rdx
	lea rdx, [rbp - 2370]
	call ini_name_matches
	mov r14d, eax
	jmp .Lcb6bd
.Lcb642:
	test r14b, 1
	je .Lcb6bd
	cmp byte ptr [rbp - 321], 0
	mov rsi, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 184]
	je .Lcb69e
	mov rdi, rsi
	mov rsi, rdx
	lea rdx, [rbp - 1345]
	call ini_name_matches
	test al, al
	je .Lcb6bd
	jmp .Lcb86a
.Lcb67a:
	sub rdx, rsi
	mov rdi, r13
	call append_to_text_buffer
	mov edx, 1
	mov rdi, r13
	lea rsi, [rip + data_15b0c2]
	call append_to_text_buffer
	xor r14d, r14d
	jmp .Lcb6bd
.Lcb69e:
	sub rdx, rsi
	mov rdi, r13
	call append_to_text_buffer
	mov edx, 1
	mov rdi, r13
	lea rsi, [rip + data_15b0c2]
	call append_to_text_buffer
.Lcb6bd:
	mov rdi, r12
	mov rsi, r15
	call parse_next_ini_line
	test al, al
	jne .Lcb600
.Lcb6d0:
	mov r15d, dword ptr [rbp - 48]
	test r15b, r15b
	je .Lcb6e8
	lea rsi, [rip + data_15b0c2]
	lea rdi, [rbp - 96]
	xor edx, edx
	jmp .Lcb701
.Lcb6e8:
	lea r14, [rbp - 3395]
	mov rdi, r14
	call strlen
	lea rdi, [rbp - 96]
	mov rsi, r14
	mov rdx, rax
.Lcb701:
	call append_to_text_buffer
.Lcb706:
	cmp r15b, 1
	mov r12d, 2
	sbb r12d, 0
	cmp r12d, dword ptr [rbp - 56]
	jbe .Lcb72b
	mov word ptr [rbx], 0
	xor r13d, r13d
	mov r14, qword ptr [rbp - 64]
	jmp .Lcb844
.Lcb72b:
	mov r15, qword ptr [rbp - 88]
	test r15, r15
	je .Lcb7c0
	mov rdx, qword ptr [rbp - 96]
	xor r14d, r14d
	mov edi, 65001
	xor esi, esi
	mov qword ptr [rbp - 112], rdx
	mov ecx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call convert_utf8_to_utf16
	mov r13d, 0
	test eax, eax
	jle .Lcb7c6
	mov qword ptr [rbp - 104], rax
	lea edi, [rax + rax]
	call malloc
	test rax, rax
	je .Lcb7c0
	mov r14, rax
	xor r13d, r13d
	mov edi, 65001
	xor esi, esi
	mov rdx, qword ptr [rbp - 112]
	mov ecx, r15d
	mov r8, rax
	mov r15, qword ptr [rbp - 104]
	mov r9d, r15d
	call convert_utf8_to_utf16
	movzx eax, byte ptr [rbp - 48]
	add eax, dword ptr [rbp - 56]
	sub eax, r12d
	cmovb eax, r13d
	mov ecx, r15d
.Lcb7a7:
	cmp rax, r13
	je .Lcb7c6
	movzx edx, word ptr [r14 + 2*r13]
	mov word ptr [rbx + 2*r13], dx
	inc r13
	cmp rcx, r13
	jne .Lcb7a7
	jmp .Lcb7c6
.Lcb7c0:
	xor r14d, r14d
	xor r13d, r13d
.Lcb7c6:
	mov rdi, r14
	call free
	mov ecx, dword ptr [rbp - 48]
	test cl, cl
	je .Lcb7fb
	test r13d, r13d
	je .Lcb7fb
	lea eax, [r13 + 1]
	mov rdx, qword ptr [rbp - 56]
	lea ecx, [rdx - 1]
	cmp eax, ecx
	mov r14, qword ptr [rbp - 64]
	jbe .Lcb815
	lea eax, [rdx - 2]
	mov word ptr [rbx + 2*rax], 0
	mov r13d, eax
	jmp .Lcb818
.Lcb7fb:
	mov eax, r13d
	mov word ptr [rbx + 2*rax], 0
	test cl, cl
	mov rdx, qword ptr [rbp - 56]
	mov cl, byte ptr [rbp - 41]
	mov r14, qword ptr [rbp - 64]
	jne .Lcb821
	jmp .Lcb831
.Lcb815:
	mov eax, r13d
.Lcb818:
	mov cl, byte ptr [rbp - 41]
	mov word ptr [rbx + 2*rax], 0
.Lcb821:
	lea eax, [r13 + 1]
	cmp eax, edx
	jae .Lcb831
	mov eax, eax
	mov word ptr [rbx + 2*rax], 0
.Lcb831:
	xor cl, 1
	movzx ebx, cl
	add ebx, ebx
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
.Lcb844:
	mov rdi, qword ptr [rbp - 96]
	call free
	mov rdi, r14
	call free
.Lcb855:
	mov eax, r13d
	add rsp, 3368
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcb86a:
	mov rsi, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 168]
	sub rdx, rsi
	lea rdi, [rbp - 96]
	call append_to_text_buffer
	mov r15d, dword ptr [rbp - 48]
	jmp .Lcb706
	.size get_profile_string, . - get_profile_string
.endif

// Reads an integer value from an INI file.
.ifndef FROM_C_get_profile_integer
	.section .text.get_profile_integer,"ax",@progbits
	.globl get_profile_integer
	.type get_profile_integer,@function
get_profile_integer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	mov r9, rcx
	mov ebx, edx
	xor r14d, r14d
	lea rcx, [rbp - 80]
	xor edx, edx
	mov r8d, 32
	call inside_cb4c0
	test eax, eax
	je .Lcb90c
	movzx eax, word ptr [rbp - 80]
	xor edx, edx
	cmp ax, 45
	sete dl
	movzx ecx, word ptr [rbp + 2*rdx - 80]
	lea esi, [rcx - 48]
	cmp si, 9
	ja .Lcb8ff
	lea rdx, [2*rdx - 78]
	add rdx, rbp
	xor r14d, r14d
.Lcb8de:
	movzx ecx, cx
	lea esi, [r14 + 4*r14]
	lea r14d, [rcx + 2*rsi]
	add r14d, -48
	movzx ecx, word ptr [rdx]
	mov esi, ecx
	add esi, -48
	add rdx, 2
	cmp si, 10
	jb .Lcb8de
.Lcb8ff:
	mov ebx, r14d
	neg ebx
	cmp ax, 45
	cmovne ebx, r14d
.Lcb90c:
	mov eax, ebx
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_profile_integer, . - get_profile_integer
.endif

// Writes or removes a key or section in an INI file.
.ifndef FROM_C_write_profile_string
	.section .text.write_profile_string,"ax",@progbits
	.globl write_profile_string
	.type write_profile_string,@function
write_profile_string:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 3400
	test rdi, rdi
	je .Lcbc55
	mov r15, rdx
	mov r12, rsi
	mov r14, rdi
	lea rsi, [rbp - 336]
	mov rdi, rcx
	call resolve_windows_path
	xor ebx, ebx
	test al, al
	je .Lcbde0
	lea r13, [rbp - 3411]
	mov edx, 1024
	mov rdi, r13
	xor esi, esi
	call memset
	mov bl, 1
	mov byte ptr [r13 + 1024], bl
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r14
	mov ecx, 4294967295
	mov r8, r13
	mov r9d, 1024
	call convert_utf16_if_no_length
	lea rdi, [rbp - 1361]
	mov rsi, r12
	call convert_ini_name
	lea rdi, [rbp - 2386]
	mov rsi, r15
	call convert_ini_name
	lea r14, [rbp - 240]
	xor ecx, ecx
	mov qword ptr [r14 + 16], rcx
	xorps xmm0, xmm0
	movaps xmmword ptr [r14], xmm0
	mov byte ptr [r14 + 24], bl
	lea rax, [rbp - 80]
	mov qword ptr [rax + 16], rcx
	xor r13d, r13d
	movaps xmmword ptr [rax], xmm0
	mov byte ptr [rax + 24], bl
	lea rdi, [rbp - 336]
	mov rsi, r14
	call read_ini_file_text
	test r12, r12
	sete al
	mov qword ptr [rbp - 120], r15
	test r15, r15
	sete r15b
	or r15b, al
	lea rdx, [rbp - 112]
	xor eax, eax
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rdx + 16], r13
	xorps xmm0, xmm0
	movaps xmmword ptr [rdx], xmm0
	mov rax, qword ptr [r14]
	test rax, rax
	lea rcx, [rip + data_15b0c2]
	mov qword ptr [rbp - 136], rax
	cmove rax, rcx
	mov byte ptr [rdx + 24], bl
	lea rcx, [rbp - 144]
	mov qword ptr [rcx], rax
	xor r13d, r13d
	xor r14d, r14d
.Lcba42:
	lea rdi, [rbp - 144]
	lea rsi, [rbp - 200]
	call parse_next_ini_line
	test al, al
	je .Lcbc6e
	mov ebx, dword ptr [rbp - 200]
	cmp ebx, 1
	jne .Lcbb43
	test r14b, 1
	je .Lcbb1f
	test r15b, r15b
	jne .Lcbb1f
	mov qword ptr [rbp - 104], 0
	mov rsi, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 48]
	add rsi, r14
	mov rdx, qword ptr [rbp - 72]
	sub rdx, r14
	lea rdi, [rbp - 112]
	call append_to_text_buffer
	mov qword ptr [rbp - 72], r14
	lea r14, [rbp - 1361]
	mov rdi, r14
	call strlen
	lea r15, [rbp - 80]
	mov rdi, r15
	mov rsi, r14
	mov rdx, rax
	call append_to_text_buffer
	mov edx, 1
	mov rdi, r15
	lea rsi, [rip + settings_text_1633d6]
	call append_to_text_buffer
	lea r14, [rbp - 2386]
	mov rdi, r14
	call strlen
	mov rdi, r15
	mov rsi, r14
	mov rdx, rax
	call append_to_text_buffer
	mov edx, 2
	mov rdi, r15
	lea rsi, [rip + settings_text_15fa0f]
	call append_to_text_buffer
	mov rsi, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 104]
	mov rdi, r15
	call append_to_text_buffer
	mov r15b, 1
.Lcbb1f:
	mov rdi, qword ptr [rbp - 176]
	mov rsi, qword ptr [rbp - 168]
	lea rdx, [rbp - 3411]
	call ini_name_matches
	mov r14d, eax
	or r13b, al
	and r13b, 1
.Lcbb43:
	mov eax, r14d
	and al, 1
	test r12, r12
	jne .Lcbb55
	test al, al
	jne .Lcba42
.Lcbb55:
	cmp ebx, 2
	jne .Lcbc03
	test al, al
	je .Lcbc03
	mov rdi, qword ptr [rbp - 176]
	mov rsi, qword ptr [rbp - 168]
	lea rdx, [rbp - 1361]
	call ini_name_matches
	test al, al
	je .Lcbc03
	cmp qword ptr [rbp - 120], 0
	je .Lcbc48
	test r15b, r15b
	jne .Lcbc48
	lea rbx, [rbp - 1361]
	mov rdi, rbx
	call strlen
	lea r15, [rbp - 80]
	mov rdi, r15
	mov rsi, rbx
	mov rdx, rax
	call append_to_text_buffer
	mov edx, 1
	mov rdi, r15
	lea rsi, [rip + settings_text_1633d6]
	call append_to_text_buffer
	lea rbx, [rbp - 2386]
	mov rdi, rbx
	call strlen
	mov rdi, r15
	mov rsi, rbx
	mov rdx, rax
	call append_to_text_buffer
	mov edx, 2
	mov rdi, r15
	lea rsi, [rip + settings_text_15fa0f]
	call append_to_text_buffer
	mov r15b, 1
	jmp .Lcbc48
.Lcbc03:
	mov rsi, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 184]
	mov qword ptr [rbp - 128], rdx
	sub rdx, rsi
	lea rdi, [rbp - 80]
	call append_to_text_buffer
	mov rax, qword ptr [rbp - 128]
	cmp byte ptr [rax - 1], 10
	je .Lcbc40
	mov edx, 2
	lea rdi, [rbp - 80]
	lea rsi, [rip + settings_text_15fa0f]
	call append_to_text_buffer
.Lcbc40:
	test ebx, ebx
	je .Lcba42
.Lcbc48:
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 48], rax
	jmp .Lcba42
.Lcbc55:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov ebx, 1
	jmp .Lcbde0
.Lcbc6e:
	test r15b, r15b
	jne .Lcbd6c
	test r13b, 1
	jne .Lcbcc8
	lea rsi, [rip + text_15d2fa]
	lea rbx, [rbp - 80]
	mov edx, 1
	mov rdi, rbx
	call append_to_text_buffer
	lea r14, [rbp - 3411]
	mov rdi, r14
	call strlen
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call append_to_text_buffer
	lea rsi, [rip + settings_text_159ede]
	mov edx, 3
	mov rdi, rbx
	call append_to_text_buffer
	jmp .Lcbcef
.Lcbcc8:
	lea rdi, [rbp - 112]
	mov qword ptr [rdi + 8], 0
	mov rsi, qword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 48]
	add rsi, rbx
	mov rdx, qword ptr [rbp - 72]
	sub rdx, rbx
	call append_to_text_buffer
	mov qword ptr [rbp - 72], rbx
.Lcbcef:
	lea r14, [rbp - 1361]
	mov rdi, r14
	call strlen
	lea rbx, [rbp - 80]
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call append_to_text_buffer
	lea rsi, [rip + settings_text_1633d6]
	mov edx, 1
	mov rdi, rbx
	call append_to_text_buffer
	lea r14, [rbp - 2386]
	mov rdi, r14
	call strlen
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call append_to_text_buffer
	lea rsi, [rip + settings_text_15fa0f]
	mov edx, 2
	mov rdi, rbx
	call append_to_text_buffer
	test r13b, 1
	je .Lcbd6c
	mov rsi, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 104]
	lea rdi, [rbp - 80]
	call append_to_text_buffer
.Lcbd6c:
	xor ebx, ebx
	cmp byte ptr [rbp - 216], 0
	mov r15d, 5
	mov r14, qword ptr [rbp - 80]
	je .Lcbdb7
	cmp byte ptr [rbp - 56], 0
	je .Lcbdb7
	cmp byte ptr [rbp - 88], 0
	je .Lcbdb7
	test r14, r14
	lea rsi, [rip + data_15b0c2]
	cmovne rsi, r14
	mov rdx, qword ptr [rbp - 72]
	lea rdi, [rbp - 336]
	call write_virtual_file
	movzx ebx, al
	xor al, 1
	movzx eax, al
	lea r15d, [rax + 4*rax]
.Lcbdb7:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r15d
	mov rdi, qword ptr [rbp - 112]
	call free
	mov rdi, r14
	call free
	mov rdi, qword ptr [rbp - 136]
	call free
.Lcbde0:
	mov eax, ebx
	add rsp, 3400
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_profile_string, . - write_profile_string
.endif
