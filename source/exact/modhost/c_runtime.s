// The exact code of modhost/c_runtime.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Unsure: passes one argument on to a library routine.
.ifndef FROM_C_forward_to_c_library_call
	.section .text.forward_to_c_library_call,"ax",@progbits
	.globl forward_to_c_library_call
	.type forward_to_c_library_call,@function
forward_to_c_library_call:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp allocate_guarded_mod_stack
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_c_library_call, . - forward_to_c_library_call
.endif

// libc++ string construction from a buffer of a given length.
.ifndef FROM_C_basic_string_init
	.section .text.basic_string_init,"ax",@progbits
	.globl basic_string_init
	.type basic_string_init,@function
basic_string_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	cmp rdx, 22
	ja .L36d0d
	lea eax, [rbx + rbx]
	mov byte ptr [r15], al
	inc r15
	jmp .L36d46
.L36d0d:
	cmp rbx, -8
	jae .L36d5f
	mov rax, rbx
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	mov r12d, 26
	cmovne r12, rcx
	mov rdi, r12
	call operator_new
	mov qword ptr [r15 + 16], rax
	or r12, 1
	mov qword ptr [r15], r12
	mov qword ptr [r15 + 8], rbx
	mov r15, rax
.L36d46:
	inc rbx
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp memmove
.L36d5f:
	mov rdi, r15
	call basic_string_append
	int3
	.size basic_string_init, . - basic_string_init
.endif

// libc++ string construction from part of another string.
.ifndef FROM_C_basic_string_init_substring
	.section .text.basic_string_init_substring,"ax",@progbits
	.globl basic_string_init_substring
	.type basic_string_init_substring,@function
basic_string_init_substring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rcx
	mov r12, rdx
	mov r15, rsi
	mov rbx, rdi
	movzx ecx, byte ptr [rsi]
	test cl, 1
	je .L36d90
	mov rax, qword ptr [r15 + 8]
	jmp .L36d94
.L36d90:
	mov eax, ecx
	shr eax
.L36d94:
	sub rax, r12
	jb .L36e26
	test cl, 1
	je .L36da8
	mov r15, qword ptr [r15 + 16]
	jmp .L36dab
.L36da8:
	inc r15
.L36dab:
	cmp rax, r14
	cmovb r14, rax
	cmp r14, -8
	jae .L36e2e
	cmp r14, 23
	jae .L36dce
	lea eax, [r14 + r14]
	mov byte ptr [rbx], al
	inc rbx
	test r14, r14
	jne .L36e01
	jmp .L36e12
.L36dce:
	mov rax, r14
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	mov r13d, 26
	cmovne r13, rcx
	mov rdi, r13
	call operator_new
	mov qword ptr [rbx + 16], rax
	or r13, 1
	mov qword ptr [rbx], r13
	mov qword ptr [rbx + 8], r14
	mov rbx, rax
.L36e01:
	add r15, r12
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	call memmove
.L36e12:
	mov byte ptr [rbx + r14], 0
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L36e26:
	mov rdi, rbx
	call throw_string_out_of_range
.L36e2e:
	mov rdi, rbx
	call basic_string_append
	.size basic_string_init_substring, . - basic_string_init_substring
.endif

// libc++ assignment of one string to another.
.ifndef FROM_C_basic_string_copy_assign
	.section .text.basic_string_copy_assign,"ax",@progbits
	.globl basic_string_copy_assign
	.type basic_string_copy_assign,@function
basic_string_copy_assign:
	push rbp
	mov rbp, rsp
	cmp rdi, rsi
	je .L36e80
	movzx ecx, byte ptr [rsi]
	test byte ptr [rdi], 1
	jne .L36e85
	test cl, 1
	jne .L36ea3
	mov rax, qword ptr [rsi + 16]
	mov qword ptr [rdi + 16], rax
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rdi], xmm0
.L36e80:
	mov rax, rdi
	pop rbp
	ret
.L36e85:
	lea rax, [rsi + 1]
	mov edx, ecx
	shr edx
	test cl, 1
	cmovne rax, qword ptr [rsi + 16]
	cmovne rdx, qword ptr [rsi + 8]
	mov rsi, rax
	pop rbp
	.byte 0xe9,0x7d,0x00,0x00,0x00
.L36ea3:
	mov rdx, qword ptr [rsi + 8]
	mov rsi, qword ptr [rsi + 16]
	pop rbp
	.byte 0xe9,0x01,0x00,0x00,0x00
	int3
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov rax, rsi
	mov rbx, rdi
	cmp rdx, 22
	ja .L36eef
	lea r15, [rbx + 1]
	lea ecx, [r14 + r14]
	mov byte ptr [rbx], cl
	test r14, r14
	je .L36ee8
	mov rdi, r15
	mov rsi, rax
	mov rdx, r14
	call memmove
.L36ee8:
	mov byte ptr [r15 + r14], 0
	jmp .L36f12
.L36eef:
	movzx ecx, byte ptr [rbx]
	shr ecx
	lea rdx, [r14 - 22]
	mov esi, 22
	mov rdi, rbx
	xor r8d, r8d
	mov r9, rcx
	push rax
	push r14
	call string_grow_and_replace
	add rsp, 16
.L36f12:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov rax, rsi
	mov rbx, rdi
	mov rsi, qword ptr [rdi]
	and rsi, -2
	cmp rsi, rdx
	jbe .L36f61
	mov r15, qword ptr [rbx + 16]
	mov qword ptr [rbx + 8], r14
	test r14, r14
	je .L36f5a
	mov rdi, r15
	mov rsi, rax
	mov rdx, r14
	call memmove
.L36f5a:
	mov byte ptr [r15 + r14], 0
	jmp .L36f86
.L36f61:
	mov rcx, qword ptr [rbx + 8]
	mov rdx, r14
	sub rdx, rsi
	dec rsi
	inc rdx
	mov rdi, rbx
	xor r8d, r8d
	mov r9, rcx
	push rax
	push r14
	call string_grow_and_replace
	add rsp, 16
.L36f86:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size basic_string_copy_assign, . - basic_string_copy_assign
.endif

// libc++ resize of a string with a fill character.
.ifndef FROM_C_basic_string_resize
	.section .text.basic_string_resize,"ax",@progbits
	.globl basic_string_resize
	.type basic_string_resize,@function
basic_string_resize:
	push rbp
	mov rbp, rsp
	movzx ecx, byte ptr [rdi]
	test cl, 1
	je .L36fa6
	mov r8, qword ptr [rdi + 8]
	jmp .L36fac
.L36fa6:
	mov r8d, ecx
	shr r8d
.L36fac:
	mov rax, rsi
	sub rax, r8
	jbe .L36fc0
	movsx edx, dl
	mov rsi, rax
	pop rbp
	.byte 0xe9,0x20,0x00,0x00,0x00
.L36fc0:
	test cl, 1
	jne .L36fd2
	lea eax, [rsi + rsi]
	mov byte ptr [rdi], al
	inc rdi
	mov rax, rdi
	jmp .L36fda
.L36fd2:
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rdi + 8], rsi
.L36fda:
	mov byte ptr [rax + rsi], 0
	pop rbp
	ret
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	test rsi, rsi
	je .L3709a
	mov r12d, edx
	mov r15, rsi
	mov r14, qword ptr [rbx]
	mov rax, r14
	and rax, -2
	dec rax
	test byte ptr [rbx], 1
	mov esi, 22
	cmovne rsi, rax
	mov eax, r14d
	and al, 1
	je .L37026
	mov r14, qword ptr [rbx + 8]
	jmp .L3702d
.L37026:
	shr r14d
	and r14d, 127
.L3702d:
	mov rcx, rsi
	sub rcx, r14
	cmp rcx, r15
	jae .L37062
	mov rdx, r15
	sub rdx, rsi
	add rdx, r14
	mov qword ptr [rsp], 0
	mov rdi, rbx
	mov rcx, r14
	mov r8, r14
	xor r9d, r9d
	call string_insert_buffer
	mov qword ptr [rbx + 8], r14
	mov al, byte ptr [rbx]
	and al, 1
.L37062:
	test al, al
	je .L3706c
	mov r13, qword ptr [rbx + 16]
	jmp .L37070
.L3706c:
	lea r13, [rbx + 1]
.L37070:
	lea rdi, [r14 + r13]
	movzx esi, r12b
	mov rdx, r15
	call memset
	add r14, r15
	test byte ptr [rbx], 1
	jne .L37090
	lea eax, [r14 + r14]
	mov byte ptr [rbx], al
	jmp .L37094
.L37090:
	mov qword ptr [rbx + 8], r14
.L37094:
	mov byte ptr [r13 + r14], 0
.L3709a:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size basic_string_resize, . - basic_string_resize
.endif

// libc++ append to a string, growing it when needed.
.ifndef FROM_C_basic_string_append
	.section .text.basic_string_append,"ax",@progbits
	.globl basic_string_append
	.type basic_string_append,@function
basic_string_append:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aBasicString]
	call throw_length_error
	.globl inside_370bc
inside_370bc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdx
	mov rax, rsi
	mov rbx, rdi
	mov rcx, qword ptr [rdi]
	mov rdx, rcx
	and rdx, -2
	dec rdx
	test byte ptr [rdi], 1
	mov esi, 22
	cmovne rsi, rdx
	test cl, 1
	je .L370f4
	mov r15, qword ptr [rbx + 8]
	jmp .L370fe
.L370f4:
	mov r15d, ecx
	shr r15d
	and r15d, 127
.L370fe:
	mov rdx, rsi
	sub rdx, r15
	cmp rdx, r14
	jae .L3712c
	mov rdx, r14
	sub rdx, rsi
	add rdx, r15
	mov rdi, rbx
	mov rcx, r15
	mov r8, r15
	xor r9d, r9d
	push rax
	push r14
	call string_grow_and_replace
	add rsp, 16
	jmp .L37168
.L3712c:
	test r14, r14
	je .L37168
	test cl, 1
	je .L3713c
	mov r12, qword ptr [rbx + 16]
	jmp .L37140
.L3713c:
	lea r12, [rbx + 1]
.L37140:
	lea rdi, [r12 + r15]
	mov rsi, rax
	mov rdx, r14
	call memmove
	add r15, r14
	test byte ptr [rbx], 1
	jne .L3715f
	lea eax, [r15 + r15]
	mov byte ptr [rbx], al
	jmp .L37163
.L3715f:
	mov qword ptr [rbx + 8], r15
.L37163:
	mov byte ptr [r12 + r15], 0
.L37168:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size basic_string_append, . - basic_string_append
.endif

// Unsure: import thunk used by the host's allocator.
.ifndef FROM_C_call_libc_memalign_slot
	.section .text.call_libc_memalign_slot,"ax",@progbits
	.globl call_libc_memalign_slot
	.type call_libc_memalign_slot,@function
call_libc_memalign_slot:
	movabs r11, GAME_A7EA9C8
	jmp qword ptr [r11]
	.size call_libc_memalign_slot, . - call_libc_memalign_slot
.endif

// Import thunk used everywhere to release memory.
.ifndef FROM_C_free
	.section .text.free,"ax",@progbits
	.globl free
	.type free,@function
free:
	movabs r11, GAME_A7EA410
	jmp qword ptr [r11]
	.size free, . - free
.endif

// Import thunk that copies a block of memory.
.ifndef FROM_C_memcpy_import
	.section .text.memcpy_import,"ax",@progbits
	.globl memcpy_import
	.type memcpy_import,@function
memcpy_import:
	movabs r11, GAME_A7EA9D8
	jmp qword ptr [r11]
	.size memcpy_import, . - memcpy_import
.endif

// Import thunk used when string parts are moved in place.
.ifndef FROM_C_memmove
	.section .text.memmove,"ax",@progbits
	.globl memmove
	.type memmove,@function
memmove:
	movabs r11, GAME_A7EB2A0
	jmp qword ptr [r11]
	.size memmove, . - memmove
.endif

// Import thunk that fills memory.
.ifndef FROM_C_memset
	.section .text.memset,"ax",@progbits
	.globl memset
	.type memset,@function
memset:
	movabs r11, GAME_A7EA9D0
	jmp qword ptr [r11]
	.size memset, . - memset
.endif

// Import thunk that compares two memory blocks.
.ifndef FROM_C_memcmp
	.section .text.memcmp,"ax",@progbits
	.globl memcmp
	.type memcmp,@function
memcmp:
	movabs r11, GAME_A7EA810
	jmp qword ptr [r11]
	.size memcmp, . - memcmp
.endif

// Unsure: import thunk likely formatting text into a buffer.
.ifndef FROM_C_snprintf
	.section .text.snprintf,"ax",@progbits
	.globl snprintf
	.type snprintf,@function
snprintf:
	movabs r11, GAME_A7EA070
	jmp qword ptr [r11]
	.size snprintf, . - snprintf
.endif

// Import thunk that measures a C string.
.ifndef FROM_C_strlen
	.section .text.strlen,"ax",@progbits
	.globl strlen
	.type strlen,@function
strlen:
	movabs r11, GAME_A7EA078
	jmp qword ptr [r11]
	.size strlen, . - strlen
.endif

// Import thunk that compares two strings.
.ifndef FROM_C_strcmp
	.section .text.strcmp,"ax",@progbits
	.globl strcmp
	.type strcmp,@function
strcmp:
	movabs r11, GAME_A7EA068
	jmp qword ptr [r11]
	.size strcmp, . - strcmp
.endif

// Import thunk that compares the start of two strings.
.ifndef FROM_C_strncmp
	.section .text.strncmp,"ax",@progbits
	.globl strncmp
	.type strncmp,@function
strncmp:
	movabs r11, GAME_A7EA0C0
	jmp qword ptr [r11]
	.size strncmp, . - strncmp
.endif

// Unsure: import thunk of a C string routine.
.ifndef FROM_C_strncpy
	.section .text.strncpy,"ax",@progbits
	.globl strncpy
	.type strncpy,@function
strncpy:
	movabs r11, GAME_A7EA1B0
	jmp qword ptr [r11]
	.size strncpy, . - strncpy
.endif

// Unsure: import thunk of a C string routine used to copy names.
.ifndef FROM_C_copy_string_bounded_import
	.section .text.copy_string_bounded_import,"ax",@progbits
	.globl copy_string_bounded_import
	.type copy_string_bounded_import,@function
copy_string_bounded_import:
	movabs r11, GAME_A7EA170
	jmp qword ptr [r11]
	.size copy_string_bounded_import, . - copy_string_bounded_import
.endif

// Unsure: import thunk of a C library routine.
.ifndef FROM_C_import_thunk_libc_2e8
	.section .text.import_thunk_libc_2e8,"ax",@progbits
	.globl import_thunk_libc_2e8
	.type import_thunk_libc_2e8,@function
import_thunk_libc_2e8:
	movabs r11, GAME_A7EA2E8
	jmp qword ptr [r11]
	.size import_thunk_libc_2e8, . - import_thunk_libc_2e8
.endif

// Import thunk that finds a character in a string.
.ifndef FROM_C_strchr
	.section .text.strchr,"ax",@progbits
	.globl strchr
	.type strchr,@function
strchr:
	movabs r11, GAME_A7EA090
	jmp qword ptr [r11]
	.size strchr, . - strchr
.endif

// Import thunk that finds the last occurrence of a character.
.ifndef FROM_C_strrchr
	.section .text.strrchr,"ax",@progbits
	.globl strrchr
	.type strrchr,@function
strrchr:
	movabs r11, GAME_A7EA108
	jmp qword ptr [r11]
	.size strrchr, . - strrchr
.endif

// Unsure: import thunk of a C library routine.
.ifndef FROM_C_import_thunk_libc_1b8
	.section .text.import_thunk_libc_1b8,"ax",@progbits
	.globl import_thunk_libc_1b8
	.type import_thunk_libc_1b8,@function
import_thunk_libc_1b8:
	movabs r11, GAME_A7EA1B8
	jmp qword ptr [r11]
	.size import_thunk_libc_1b8, . - import_thunk_libc_1b8
.endif

// Unsure: import thunk likely searching for a substring.
.ifndef FROM_C_strstr
	.section .text.strstr,"ax",@progbits
	.globl strstr
	.type strstr,@function
strstr:
	movabs r11, GAME_A7EA118
	jmp qword ptr [r11]
	.size strstr, . - strstr
.endif

// Unsure: import thunk of a C library routine.
.ifndef FROM_C_import_thunk_libc_1a8
	.section .text.import_thunk_libc_1a8,"ax",@progbits
	.globl import_thunk_libc_1a8
	.type import_thunk_libc_1a8,@function
import_thunk_libc_1a8:
	movabs r11, GAME_A7EA1A8
	jmp qword ptr [r11]
	movabs r11, GAME_A7EA7F8
	jmp qword ptr [r11]
	movabs r11, GAME_A7EA1E0
	jmp qword ptr [r11]
	.size import_thunk_libc_1a8, . - import_thunk_libc_1a8
.endif

// Unsure: import thunk of a C library routine.
.ifndef FROM_C_import_thunk_libc_600
	.section .text.import_thunk_libc_600,"ax",@progbits
	.globl import_thunk_libc_600
	.type import_thunk_libc_600,@function
import_thunk_libc_600:
	movabs r11, GAME_A7EA600
	jmp qword ptr [r11]
	.size import_thunk_libc_600, . - import_thunk_libc_600
.endif

// Unsure: import thunk of a C library routine.
.ifndef FROM_C_import_thunk_libc_5f8
	.section .text.import_thunk_libc_5f8,"ax",@progbits
	.globl import_thunk_libc_5f8
	.type import_thunk_libc_5f8,@function
import_thunk_libc_5f8:
	movabs r11, GAME_A7EA5F8
	jmp qword ptr [r11]
	.size import_thunk_libc_5f8, . - import_thunk_libc_5f8
.endif

// Unsure: import thunk whose result is used as a text length.
.ifndef FROM_C_measure_text_length_import
	.section .text.measure_text_length_import,"ax",@progbits
	.globl measure_text_length_import
	.type measure_text_length_import,@function
measure_text_length_import:
	movabs r11, GAME_A7EA358
	jmp qword ptr [r11]
	.size measure_text_length_import, . - measure_text_length_import
.endif

// Unsure: import thunk of a C library routine.
.ifndef FROM_C_import_thunk_libc_0e0
	.section .text.import_thunk_libc_0e0,"ax",@progbits
	.globl import_thunk_libc_0e0
	.type import_thunk_libc_0e0,@function
import_thunk_libc_0e0:
	movabs r11, GAME_A7EA0E0
	jmp qword ptr [r11]
	.size import_thunk_libc_0e0, . - import_thunk_libc_0e0
.endif

// Unsure: import thunk of a C library routine.
.ifndef FROM_C_import_thunk_libc_178
	.section .text.import_thunk_libc_178,"ax",@progbits
	.globl import_thunk_libc_178
	.type import_thunk_libc_178,@function
import_thunk_libc_178:
	movabs r11, GAME_A7EA178
	jmp qword ptr [r11]
	.size import_thunk_libc_178, . - import_thunk_libc_178
.endif

// Unsure: import thunk used while sorting or reading picture tables.
.ifndef FROM_C_import_thunk_libc_0a0
	.section .text.import_thunk_libc_0a0,"ax",@progbits
	.globl import_thunk_libc_0a0
	.type import_thunk_libc_0a0,@function
import_thunk_libc_0a0:
	movabs r11, GAME_A7EA0A0
	jmp qword ptr [r11]
	.size import_thunk_libc_0a0, . - import_thunk_libc_0a0
.endif

// Unsure: import thunk likely formatting log texts.
.ifndef FROM_C_snprintf_import
	.section .text.snprintf_import,"ax",@progbits
	.globl snprintf_import
	.type snprintf_import,@function
snprintf_import:
	movabs r11, GAME_A7EB160
	jmp qword ptr [r11]
	.size snprintf_import, . - snprintf_import
.endif

// Unsure: import thunk likely comparing names without case.
.ifndef FROM_C_strcasecmp
	.section .text.strcasecmp,"ax",@progbits
	.globl strcasecmp
	.type strcasecmp,@function
strcasecmp:
	movabs r11, GAME_A7EA110
	jmp qword ptr [r11]
	.size strcasecmp, . - strcasecmp
.endif

// Unsure: import thunk of a string comparison routine.
.ifndef FROM_C_strncasecmp
	.section .text.strncasecmp,"ax",@progbits
	.globl strncasecmp
	.type strncasecmp,@function
strncasecmp:
	movabs r11, GAME_A7EA088
	jmp qword ptr [r11]
	.size strncasecmp, . - strncasecmp
.endif

// Import thunk that returns where the error number is stored.
.ifndef FROM_C_get_errno_location
	.section .text.get_errno_location,"ax",@progbits
	.globl get_errno_location
	.type get_errno_location,@function
get_errno_location:
	movabs r11, GAME_A7EA5F0
	jmp qword ptr [r11]
	movabs r11, GAME_A7EA7E8
	jmp qword ptr [r11]
	movabs r11, GAME_A7EA7C8
	jmp qword ptr [r11]
	movabs r11, GAME_A7EA7D0
	jmp qword ptr [r11]
	movabs r11, GAME_A7EA7D8
	jmp qword ptr [r11]
	movabs r11, GAME_A7EA2D8
	jmp qword ptr [r11]
	.size get_errno_location, . - get_errno_location
.endif

// Counts how many leading characters of a string are in a given set.
.ifndef FROM_C_count_leading_delimiter_chars
	.section .text.count_leading_delimiter_chars,"ax",@progbits
	.globl count_leading_delimiter_chars
	.type count_leading_delimiter_chars,@function
count_leading_delimiter_chars:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov al, byte ptr [rdi]
	test al, al
	je .L3aaad
	mov r14, rsi
	mov r15, rdi
	xor ebx, ebx
.L3aa8f:
	movsx esi, al
	mov rdi, r14
	call strchr
	test rax, rax
	jne .L3aaaf
	mov al, byte ptr [r15 + rbx + 1]
	inc rbx
	test al, al
	jne .L3aa8f
	jmp .L3aaaf
.L3aaad:
	xor ebx, ebx
.L3aaaf:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size count_leading_delimiter_chars, . - count_leading_delimiter_chars
.endif

// Returns the first character of a string that is in a given set, or null.
.ifndef FROM_C_find_first_delimiter_char
	.section .text.find_first_delimiter_char,"ax",@progbits
	.globl find_first_delimiter_char
	.type find_first_delimiter_char,@function
find_first_delimiter_char:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call count_leading_delimiter_chars
	xor ecx, ecx
	cmp byte ptr [rbx + rax], 0
	lea rax, [rbx + rax]
	cmovne rcx, rax
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_first_delimiter_char, . - find_first_delimiter_char
.endif

// Ends the program without return.
.ifndef FROM_C_call_abort
	.section .text.call_abort,"ax",@progbits
	.globl call_abort
	.type call_abort,@function
call_abort:
	push rbp
	mov rbp, rsp
	call abort_game
	.size call_abort, . - call_abort
.endif

// Allocates a count times size block with overflow check and zeroes it.
.ifndef FROM_C_calloc
	.section .text.calloc,"ax",@progbits
	.globl calloc
	.type calloc,@function
calloc:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	test rsi, rsi
	je .L3ab02
	mov rax, rbx
	mul rdi
	jo .L3ab26
.L3ab02:
	imul rbx, rdi
	mov rdi, rbx
	call malloc
	test rax, rax
	je .L3ab26
	mov rdi, rax
	xor esi, esi
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp memset
.L3ab26:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size calloc, . - calloc
.endif

// Opens a mod file as a C stream for reading, writing or appending, loading its contents.
.ifndef FROM_C_open_c_file_stream
	.section .text.open_c_file_stream,"ax",@progbits
	.globl open_c_file_stream
	.type open_c_file_stream,@function
open_c_file_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r13, rsi
	mov r14, rdi
	mov rdi, rsi
	mov esi, 43
	call strchr
	mov bl, byte ptr [r13]
	cmp bl, 97
	sete byte ptr [rbp - 41]
	xor r12d, r12d
	mov qword ptr [rbp - 56], rax
	test rax, rax
	jne .L3ab8f
	cmp bl, 114
	jne .L3ab8f
	lea rsi, [rbp - 136]
	mov rdi, r14
	call find_file_info
	test al, al
	je .L3ab8c
	cmp dword ptr [rbp - 120], 0
	setns r12b
	jmp .L3ab8f
.L3ab8c:
	xor r12d, r12d
.L3ab8f:
	cmp bl, 119
	je .L3aba3
	test r12b, r12b
	jne .L3aba3
	mov rdi, r14
	call open_file_for_writing
	jmp .L3abab
.L3aba3:
	mov rdi, r14
	call find_written_file
.L3abab:
	mov r15, rax
	mov qword ptr [rbp - 64], 0
	test r12b, r12b
	je .L3abcc
	lea rsi, [rbp - 64]
	mov rdi, r14
	call load_whole_file
	mov r12, rax
	jmp .L3abcf
.L3abcc:
	xor r12d, r12d
.L3abcf:
	mov rax, r15
	or rax, r12
	jne .L3aceb
	cmp qword ptr [rbp - 56], 0
	jne .L3ace4
	cmp byte ptr [r13], 114
	jne .L3ace4
	lea rdx, [rbp - 68]
	lea rsi, [rbp - 72]
	mov rdi, r14
	call get_texture_size_by_name
	test al, al
	je .L3ace4
	lea rsi, [rip + c_runtime_data_186c49]
	lea rdi, [rbp - 112]
	mov edx, 16
	call memcpy_import
	movdqa xmm0, xmmword ptr [rip + block_16b4c0]
	xor eax, eax
	pcmpeqd xmm1, xmm1
	movdqa xmm2, xmmword ptr [rip + c_runtime_block_16bc00]
	movdqa xmm3, xmmword ptr [rip + c_runtime_block_16b8b0]
	movdqa xmm4, xmmword ptr [rip + block_16b5b0]
.L3ac44:
	movd xmm5, dword ptr [rbp + rax - 72]
	pshufd xmm6, xmm5, 0
	movdqa xmm7, xmm0
	pxor xmm7, xmm1
	pslld xmm7, 3
	pand xmm7, xmm2
	pshuflw xmm8, xmm7, 254
	movdqa xmm9, xmm6
	psrld xmm9, xmm8
	pshufd xmm8, xmm7, 238
	pshuflw xmm10, xmm8, 254
	movdqa xmm11, xmm6
	psrld xmm11, xmm10
	pshuflw xmm7, xmm7, 84
	psrld xmm5, xmm7
	pshuflw xmm7, xmm8, 84
	psrld xmm6, xmm7
	pblendw xmm11, xmm9, 15
	pblendw xmm6, xmm5, 15
	pblendw xmm6, xmm11, 204
	pshufb xmm6, xmm3
	movd dword ptr [rbp + rax - 96], xmm6
	add rax, 4
	paddd xmm0, xmm4
	cmp rax, 8
	jne .L3ac44
	lea rdi, [rbp - 88]
	lea rsi, [rip + c_runtime_data_186c5a]
	mov edx, 9
	call memcpy_import
	mov r13b, 1
	jmp .L3acee
.L3ace4:
	cmp byte ptr [r13], 114
	je .L3acfc
.L3aceb:
	xor r13d, r13d
.L3acee:
	mov rdi, r14
	call strlen
	cmp rax, 96
	jb .L3ad0c
.L3acfc:
	call get_errno_location
	mov dword ptr [rax], 2
	jmp .L3ae13
.L3ad0c:
	mov dword ptr [rbp - 48], r13d
	mov edi, 144
	call malloc
	test rax, rax
	je .L3ae0b
	mov r13, rax
	mov edx, 144
	mov rdi, rax
	xor esi, esi
	call memset
	mov rdi, r13
	mov rsi, r14
	call copy_string_bounded_import
	test r12, r12
	je .L3ad5c
	mov qword ptr [r13 + 104], r12
	mov qword ptr [r13 + 96], r12
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [r13 + 112], rax
	inc rax
	mov qword ptr [r13 + 120], rax
.L3ad5c:
	test r15, r15
	sete cl
	cmp bl, 97
	sete dl
	cmp bl, 119
	sete sil
	cmp qword ptr [rbp - 56], 0
	setne dil
	mov eax, edx
	or al, sil
	or al, dil
	and dl, cl
	or dl, sil
	mov byte ptr [r13 + 136], al
	mov sil, byte ptr [rbp - 41]
	mov byte ptr [r13 + 137], sil
	mov byte ptr [r13 + 140], dl
	cmp bl, 119
	je .L3adb7
	test cl, cl
	jne .L3adb7
	mov rcx, qword ptr [r15 + 96]
	mov qword ptr [r13 + 96], rcx
	mov ecx, dword ptr [r15 + 104]
	mov qword ptr [r13 + 112], rcx
.L3adb7:
	cmp byte ptr [rbp - 48], 0
	je .L3adef
	mov esi, 33
	mov rdi, r13
	call grow_stream_buffer
	test al, al
	je .L3ae06
	mov rdi, qword ptr [r13 + 104]
	lea rsi, [rbp - 112]
	mov edx, 33
	call memcpy_import
	mov qword ptr [r13 + 112], 33
	mov al, byte ptr [r13 + 136]
.L3adef:
	test al, al
	je .L3ae16
	mov rsi, qword ptr [r13 + 112]
	inc rsi
	mov rdi, r13
	call grow_stream_buffer
	test al, al
	jne .L3ae16
.L3ae06:
	mov rdi, r13
	jmp .L3ae0e
.L3ae0b:
	mov rdi, r12
.L3ae0e:
	call free
.L3ae13:
	xor r13d, r13d
.L3ae16:
	mov rax, r13
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size open_c_file_stream, . - open_c_file_stream
.endif

// Enlarges a C stream's buffer to hold at least the wanted size.
.ifndef FROM_C_grow_stream_buffer
	.section .text.grow_stream_buffer,"ax",@progbits
	.globl grow_stream_buffer
	.type grow_stream_buffer,@function
grow_stream_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov bl, 1
	cmp qword ptr [rdi + 120], rsi
	jae .L3ae84
	mov r14, rdi
	lea r15, [2*rsi + 256]
	mov rdi, r15
	call malloc
	test rax, rax
	je .L3ae82
	mov r12, rax
	mov rdx, qword ptr [r14 + 112]
	test rdx, rdx
	je .L3ae6b
	mov rsi, qword ptr [r14 + 96]
	mov rdi, r12
	call memcpy_import
.L3ae6b:
	mov rdi, qword ptr [r14 + 104]
	call free
	mov qword ptr [r14 + 104], r12
	mov qword ptr [r14 + 96], r12
	mov qword ptr [r14 + 120], r15
	jmp .L3ae84
.L3ae82:
	xor ebx, ebx
.L3ae84:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size grow_stream_buffer, . - grow_stream_buffer
.endif

// Reads whole items from a C stream and notes end of file.
.ifndef FROM_C_read_from_c_stream
	.section .text.read_from_c_stream,"ax",@progbits
	.globl read_from_c_stream
	.type read_from_c_stream,@function
read_from_c_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor r15d, r15d
	test rdx, rdx
	je .L3af36
	mov r14, rsi
	test rsi, rsi
	je .L3af36
	mov rbx, rcx
	test rcx, rcx
	je .L3af36
	mov r12, rdx
	mov r13, qword ptr [rbx + 112]
	mov rsi, qword ptr [rbx + 128]
	xor eax, eax
	sub r13, rsi
	cmovb r13, rax
	mov rax, r13
	xor edx, edx
	div r14
	cmp rax, r12
	mov r15, r12
	cmovb r15, rax
	cmp r13, r14
	jae .L3aef1
	imul r14, r15
	jmp .L3af10
.L3aef1:
	add rsi, qword ptr [rbx + 96]
	imul r14, r15
	mov rdx, r14
	mov qword ptr [rbp - 48], rax
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbx + 128]
.L3af10:
	cmp rax, r12
	setb al
	cmovb r14, r13
	add r14, rsi
	mov qword ptr [rbx + 128], r14
	cmp byte ptr [rbx + 139], 0
	setne cl
	or cl, al
	mov byte ptr [rbx + 139], cl
.L3af36:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_from_c_stream, . - read_from_c_stream
.endif

// Writes a changed stream buffer back to the file and records errors.
.ifndef FROM_C_flush_c_stream
	.section .text.flush_c_stream,"ax",@progbits
	.globl flush_c_stream
	.type flush_c_stream,@function
flush_c_stream:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .L3af9e
	mov r14, rdi
	cmp byte ptr [rdi + 140], 0
	movsx eax, byte ptr [rdi + 138]
	je .L3af9a
	test al, al
	jne .L3af8b
	mov rsi, qword ptr [r14 + 96]
	mov rdx, qword ptr [r14 + 112]
	mov rdi, r14
	call write_virtual_file
	test al, al
	je .L3af8b
	mov byte ptr [r14 + 140], 0
	jmp .L3af9e
.L3af8b:
	mov byte ptr [r14 + 138], 1
	mov ebx, 4294967295
	jmp .L3af9e
.L3af9a:
	neg eax
	mov ebx, eax
.L3af9e:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size flush_c_stream, . - flush_c_stream
.endif

// Closes a C stream, returning -1 for a null pointer.
.ifndef FROM_C_close_c_stream_if_set
	.section .text.close_c_stream_if_set,"ax",@progbits
	.globl close_c_stream_if_set
	.type close_c_stream_if_set,@function
close_c_stream_if_set:
	test rdi, rdi
	.byte 0x74,0x2b
	.size close_c_stream_if_set, . - close_c_stream_if_set
.endif

// Flushes a C stream and releases it.
.ifndef FROM_C_close_c_stream
	.section .text.close_c_stream,"ax",@progbits
	.globl close_c_stream
	.type close_c_stream,@function
close_c_stream:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call flush_c_stream
	mov r14d, eax
	mov rdi, qword ptr [rbx + 104]
	call free
	mov rdi, rbx
	call free
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_3afd5
inside_3afd5:
	mov eax, 4294967295
	ret
	.size close_c_stream, . - close_c_stream
.endif

// Moves a C stream's position from start, current position or end.
.ifndef FROM_C_seek_c_stream
	.section .text.seek_c_stream,"ax",@progbits
	.globl seek_c_stream
	.type seek_c_stream,@function
seek_c_stream:
	cmp edx, 1
	je .L3afeb
	cmp edx, 2
	jne .L3aff7
	lea rax, [rdi + 112]
	jmp .L3aff2
.L3afeb:
	lea rax, [rdi + 128]
.L3aff2:
	mov rax, qword ptr [rax]
	jmp .L3aff9
.L3aff7:
	xor eax, eax
.L3aff9:
	add rax, rsi
	.byte 0x78,0x11
	mov qword ptr [rdi + 128], rax
	mov byte ptr [rdi + 139], 0
	xor eax, eax
	ret
	.size seek_c_stream, . - seek_c_stream
.endif

// Sets the error number to invalid argument and returns -1.
.ifndef FROM_C_fail_with_invalid_argument
	.section .text.fail_with_invalid_argument,"ax",@progbits
	.globl fail_with_invalid_argument
	.type fail_with_invalid_argument,@function
fail_with_invalid_argument:
	push rbp
	mov rbp, rsp
	call get_errno_location
	mov dword ptr [rax], 22
	mov eax, 4294967295
	pop rbp
	ret
	.size fail_with_invalid_argument, . - fail_with_invalid_argument
.endif

// Returns a C stream's current position.
.ifndef FROM_C_tell_c_stream
	.section .text.tell_c_stream,"ax",@progbits
	.globl tell_c_stream
	.type tell_c_stream,@function
tell_c_stream:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 128]
	pop rbp
	ret
	.size tell_c_stream, . - tell_c_stream
.endif

// Logs that the game will close and aborts.
.ifndef FROM_C_abort_game
	.section .text.abort_game,"ax",@progbits
	.globl abort_game
	.type abort_game,@function
abort_game:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aAbortTheGameWi]
	call fail_out_of_memory
	.size abort_game, . - abort_game
.endif

// Unsure: one-argument forwarder to an imported C library routine.
.ifndef FROM_C_forward_to_libc_1a8
	.section .text.forward_to_libc_1a8,"ax",@progbits
	.globl forward_to_libc_1a8
	.type forward_to_libc_1a8,@function
forward_to_libc_1a8:
	push rbp
	mov rbp, rsp
	xor esi, esi
	mov edx, 10
	pop rbp
	jmp import_thunk_libc_1a8
	.size forward_to_libc_1a8, . - forward_to_libc_1a8
.endif

// Returns the lowercase form of an ASCII capital letter.
.ifndef FROM_C_to_lower_ascii
	.section .text.to_lower_ascii,"ax",@progbits
	.globl to_lower_ascii
	.type to_lower_ascii,@function
to_lower_ascii:
	push rbp
	mov rbp, rsp
	lea ecx, [rdi - 65]
	lea eax, [rdi + 32]
	cmp ecx, 26
	cmovae eax, edi
	pop rbp
	ret
	.size to_lower_ascii, . - to_lower_ascii
.endif

// Copies bytes, going backwards when the areas overlap.
.ifndef FROM_C_memcpy
	.section .text.memcpy,"ax",@progbits
	.globl memcpy
	.type memcpy,@function
memcpy:
	mov r9, rdi
	mov r10, rsi
	mov rax, rcx
	mov r11, rcx
	sub r11, rdx
	mov rdi, rcx
	mov rsi, rdx
	mov rcx, r8
	cmp r11, r8
	jb .L44aca
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov rdi, r9
	mov rsi, r10
	ret
.L44aca:
	lea rdi, [rdi + r8 - 1]
	lea rsi, [rsi + r8 - 1]
	std
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	cld
	mov rdi, r9
	mov rsi, r10
	ret
	mov r9, rdi
	mov r10, rsi
	mov r11, rcx
	mov rdi, rcx
	mov eax, edx
	mov rcx, r8
	rep stosb byte ptr es:[rdi], al
	mov rdi, r9
	mov rax, r11
	ret
	.size memcpy, . - memcpy
.endif

// Reads one wide character from the console.
.ifndef FROM_C__getwch
	.section .text._getwch,"ax",@progbits
	.globl _getwch
	.type _getwch,@function
_getwch:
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
	call read_console_character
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
	lea rax, [rip + _ungetch]
	jmp inside_434d7
	.size _getwch, . - _getwch
.endif

// Pushes one wide character back for the next console read.
.ifndef FROM_C__ungetwch
	.section .text._ungetwch,"ax",@progbits
	.globl _ungetwch
	.type _ungetwch,@function
_ungetwch:
	push rbp
	mov rbp, rsp
	mov ax, 65535
	cmp cx, -1
	je .La6ea0
	cmp dword ptr [rip + c_runtime_int_1ee650], 0
	jns .La6ea0
	movzx eax, cx
	mov dword ptr [rip + c_runtime_int_1ee650], eax
	mov eax, ecx
.La6ea0:
	pop rbp
	ret
	lea rax, [rip + _kbhit]
	jmp inside_434d7
	lea rax, [rip + _putch]
	jmp inside_434d7
	.size _ungetwch, . - _ungetwch
.endif

// Writes one wide character to the console.
.ifndef FROM_C__putwch
	.section .text._putwch,"ax",@progbits
	.globl _putwch
	.type _putwch,@function
_putwch:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	mov ebx, ecx
	lea rdi, [rbp - 194]
	mov word ptr [rdi], cx
	mov esi, 1
	call write_wide_console_text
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + _cputs]
	jmp inside_434d7
	lea rax, [rip + _cputws]
	jmp inside_434d7
	lea rax, [rip + _cgets]
	jmp inside_434d7
	lea rax, [rip + _cgetws]
	jmp inside_434d7
	lea rax, [rip + _cgets_s]
	jmp inside_434d7
	lea rax, [rip + _cgetws_s]
	jmp inside_434d7
	lea rax, [rip + _getch]
	jmp inside_434d7
	lea rax, [rip + _cprintf]
	jmp inside_434d7
	lea rax, [rip + _cwprintf]
	jmp inside_434d7
	.size _putwch, . - _putwch
.endif

// Returns the pushed back character or reads one from standard input.
.ifndef FROM_C_read_console_character
	.section .text.read_console_character,"ax",@progbits
	.globl read_console_character
	.type read_console_character,@function
read_console_character:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, dword ptr [rip + c_runtime_int_1ee650]
	test ebx, ebx
	js .La6fef
	mov dword ptr [rip + c_runtime_int_1ee650], 4294967295
	jmp .La7016
.La6fef:
	lea rdi, [rip + aGetstdhandle]
	call find_builtin_windows_function
	mov ecx, 4294967286
	call rax
	mov ebx, 4294967295
	test rax, rax
	je .La7016
	mov edi, 4294967295
	call wait_without_console_input
.La7016:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size read_console_character, . - read_console_character
.endif

// Pushes one byte back for the next console read.
.ifndef FROM_C__ungetch
	.section .text._ungetch,"ax",@progbits
	.globl _ungetch
	.type _ungetch,@function
_ungetch:
	push rbp
	mov rbp, rsp
	mov eax, 4294967295
	test edi, edi
	js .La703f
	cmp dword ptr [rip + c_runtime_int_1ee650], 0
	jns .La703f
	movzx eax, dil
	mov dword ptr [rip + c_runtime_int_1ee650], eax
.La703f:
	pop rbp
	ret
	.size _ungetch, . - _ungetch
.endif

// Tells whether a pushed back character is waiting.
.ifndef FROM_C__kbhit
	.section .text._kbhit,"ax",@progbits
	.globl _kbhit
	.type _kbhit,@function
_kbhit:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + c_runtime_int_1ee650]
	not eax
	shr eax, 31
	pop rbp
	ret
	.size _kbhit, . - _kbhit
.endif

// Writes one byte to the console.
.ifndef FROM_C__putch
	.section .text._putch,"ax",@progbits
	.globl _putch
	.type _putch,@function
_putch:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	lea rsi, [rbp - 9]
	mov byte ptr [rsi], bl
	mov edx, 1
	mov edi, 1
	call write_console_bytes
	movzx eax, bl
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _putch, . - _putch
.endif

// Writes wide text to the console if the length is not zero.
.ifndef FROM_C_write_wide_console_text
	.section .text.write_wide_console_text,"ax",@progbits
	.globl write_wide_console_text
	.type write_wide_console_text,@function
write_wide_console_text:
	test rsi, rsi
	je inside_a7115
	.size write_wide_console_text, . - write_wide_console_text
.endif

// Converts wide text in pieces of 80 characters and writes them to the console.
.ifndef FROM_C_write_wide_console_in_chunks
	.section .text.write_wide_console_in_chunks,"ax",@progbits
	.globl write_wide_console_in_chunks
	.type write_wide_console_in_chunks,@function
write_wide_console_in_chunks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov rbx, rsi
	mov r14, rdi
	xor r13d, r13d
	lea r15, [rbp - 304]
.La70a6:
	mov rax, rbx
	sub rax, r13
	cmp rax, 80
	mov r12d, 80
	cmovb r12, rax
	lea rdi, [r14 + 2*r13]
	cmp rax, 2
	jb .La70dc
	movzx eax, word ptr [rdi + 2*r12 - 2]
	and eax, 64512
	xor ecx, ecx
	cmp eax, 55296
	sete cl
	sub r12, rcx
.La70dc:
	mov ecx, 256
	mov rsi, r12
	mov rdx, r15
	call convert_utf16_to_utf8_a7116
	mov edi, 1
	mov rsi, r15
	mov rdx, rax
	call write_console_bytes
	add r13, r12
	cmp r13, rbx
	jb .La70a6
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_a7115
inside_a7115:
	ret
	.size write_wide_console_in_chunks, . - write_wide_console_in_chunks
.endif

// Writes a narrow string to the console.
.ifndef FROM_C__cputs
	.section .text._cputs,"ax",@progbits
	.globl _cputs
	.type _cputs,@function
_cputs:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .La722d
	mov rsi, rdi
	mov rdx, -1
.La7214:
	cmp byte ptr [rsi + rdx + 1], 0
	lea rdx, [rdx + 1]
	jne .La7214
	mov edi, 1
	call write_console_bytes
	xor eax, eax
	jmp .La723c
.La722d:
	mov edi, 22
	call set_errno_value
	mov eax, 4294967295
.La723c:
	pop rbp
	ret
	.size _cputs, . - _cputs
.endif

// Writes a wide string to the console.
.ifndef FROM_C__cputws
	.section .text._cputws,"ax",@progbits
	.globl _cputws
	.type _cputws,@function
_cputws:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .La7263
	mov rsi, -1
.La724e:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .La724e
	call write_wide_console_text
	xor eax, eax
	jmp .La7272
.La7263:
	mov edi, 22
	call set_errno_value
	mov eax, 4294967295
.La7272:
	pop rbp
	ret
	.size _cputws, . - _cputws
.endif

// Reads a line from the console into a buffer, here returning nothing.
.ifndef FROM_C__cgets
	.section .text._cgets,"ax",@progbits
	.globl _cgets
	.type _cgets,@function
_cgets:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .La7294
	mov rbx, rdi
	cmp byte ptr [rdi], 0
	jle .La7294
	call read_console_character
	mov word ptr [rbx + 1], 0
	jmp .La729e
.La7294:
	mov edi, 22
	call set_errno_value
.La729e:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _cgets, . - _cgets
.endif

// Reads a wide line from the console, here returning nothing.
.ifndef FROM_C__cgetws
	.section .text._cgetws,"ax",@progbits
	.globl _cgetws
	.type _cgetws,@function
_cgetws:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .La72c9
	mov rbx, rdi
	cmp word ptr [rdi], 0
	je .La72c9
	call read_console_character
	mov dword ptr [rbx + 2], 0
	jmp .La72d3
.La72c9:
	mov edi, 22
	call set_errno_value
.La72d3:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _cgetws, . - _cgetws
.endif

// Checks the arguments of a secure console line read.
.ifndef FROM_C__cgets_s
	.section .text._cgets_s,"ax",@progbits
	.globl _cgets_s
	.type _cgets_s,@function
_cgets_s:
	test rdi, rdi
	.byte 0x74,0x21
	test rsi, rsi
	.byte 0x74,0x1c
	test rdx, rdx
	.byte 0x74,0x17
	.size _cgets_s, . - _cgets_s
.endif

// Returns an empty narrow console line.
.ifndef FROM_C_return_empty_console_line
	.section .text.return_empty_console_line,"ax",@progbits
	.globl return_empty_console_line
	.type return_empty_console_line,@function
return_empty_console_line:
	push rbp
	mov rbp, rsp
	mov byte ptr [rdi], 0
	mov qword ptr [rdx], 0
	call read_console_character
	xor eax, eax
	pop rbp
	ret
	.globl inside_a7302
inside_a7302:
	mov edi, 22
	jmp set_errno_value
	.size return_empty_console_line, . - return_empty_console_line
.endif

// Checks the arguments of a secure wide console line read.
.ifndef FROM_C__cgetws_s
	.section .text._cgetws_s,"ax",@progbits
	.globl _cgetws_s
	.type _cgetws_s,@function
_cgetws_s:
	test rdi, rdi
	.byte 0x74,0x23
	test rsi, rsi
	.byte 0x74,0x1e
	test rdx, rdx
	.byte 0x74,0x19
	.size _cgetws_s, . - _cgetws_s
.endif

// Returns an empty wide console line.
.ifndef FROM_C_return_empty_wide_console_line
	.section .text.return_empty_wide_console_line,"ax",@progbits
	.globl return_empty_wide_console_line
	.type return_empty_wide_console_line,@function
return_empty_wide_console_line:
	push rbp
	mov rbp, rsp
	mov word ptr [rdi], 0
	mov qword ptr [rdx], 0
	call read_console_character
	xor eax, eax
	pop rbp
	ret
	.globl inside_a7334
inside_a7334:
	mov edi, 22
	jmp set_errno_value
	.size return_empty_wide_console_line, . - return_empty_wide_console_line
.endif

// Reads one character from the console.
.ifndef FROM_C__getch
	.section .text._getch,"ax",@progbits
	.globl _getch
	.type _getch,@function
_getch:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp read_console_character
	.size _getch, . - _getch
.endif

// Formats narrow text and writes it to the console.
.ifndef FROM_C__cprintf
	.section .text._cprintf,"ax",@progbits
	.globl _cprintf
	.type _cprintf,@function
_cprintf:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	test rsi, rsi
	je .La7401
	mov rbx, rcx
	mov r15, rsi
	mov r14, rdi
	lea rax, [rbp - 320]
	lea r12, [rbp - 64]
	mov qword ptr [r12], rax
	mov qword ptr [r12 + 8], 256
	mov qword ptr [r12 + 16], 0
	mov rdi, r12
	mov rdx, rcx
	mov rcx, r14
	call format_printf_narrow
	mov rdx, qword ptr [r12 + 16]
	cmp rdx, qword ptr [r12 + 8]
	jbe .La7412
	mov rdi, rdx
	call malloc_a8935
	test rax, rax
	je .La740b
	mov r12, rax
	lea r13, [rbp - 64]
	mov rax, qword ptr [r13 + 16]
	mov qword ptr [r13], r12
	mov qword ptr [r13 + 8], rax
	mov qword ptr [r13 + 16], 0
	mov rdi, r13
	mov rsi, r15
	mov rdx, rbx
	mov rcx, r14
	call format_printf_narrow
	mov rdx, qword ptr [r13 + 16]
	mov edi, 1
	mov rsi, r12
	call write_console_bytes
	mov rdi, r12
	call free_a8957
	mov eax, dword ptr [r13 + 16]
	jmp .La7426
.La7401:
	mov edi, 22
	call set_errno_value
.La740b:
	mov eax, 4294967295
	jmp .La7426
.La7412:
	lea rsi, [rbp - 320]
	mov edi, 1
	call write_console_bytes
	mov eax, dword ptr [rbp - 48]
.La7426:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size _cprintf, . - _cprintf
.endif

// Formats wide text and writes it to the console.
.ifndef FROM_C__cwprintf
	.section .text._cwprintf,"ax",@progbits
	.globl _cwprintf
	.type _cwprintf,@function
_cwprintf:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	test rsi, rsi
	je .La74ef
	mov rbx, rcx
	mov r15, rsi
	mov r14, rdi
	lea rax, [rbp - 576]
	lea r12, [rbp - 64]
	mov qword ptr [r12], rax
	mov qword ptr [r12 + 8], 256
	mov qword ptr [r12 + 16], 0
	mov rdi, r12
	mov rdx, rcx
	mov rcx, r14
	call format_printf_wide
	mov rsi, qword ptr [r12 + 16]
	cmp rsi, qword ptr [r12 + 8]
	jbe .La7500
	add rsi, rsi
	mov rdi, rsi
	call malloc_a8935
	test rax, rax
	je .La74f9
	mov r12, rax
	lea r13, [rbp - 64]
	mov rax, qword ptr [r13 + 16]
	mov qword ptr [r13], r12
	mov qword ptr [r13 + 8], rax
	mov qword ptr [r13 + 16], 0
	mov rdi, r13
	mov rsi, r15
	mov rdx, rbx
	mov rcx, r14
	call format_printf_wide
	mov rsi, qword ptr [r13 + 16]
	mov rdi, r12
	call write_wide_console_text
	mov rdi, r12
	call free_a8957
	mov eax, dword ptr [r13 + 16]
	jmp .La750f
.La74ef:
	mov edi, 22
	call set_errno_value
.La74f9:
	mov eax, 4294967295
	jmp .La750f
.La7500:
	lea rdi, [rbp - 576]
	call write_wide_console_text
	mov eax, dword ptr [rbp - 48]
.La750f:
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size _cwprintf, . - _cwprintf
.endif

// Stores an error number for the thread and calls the handler for invalid arguments.
.ifndef FROM_C_set_errno_value
	.section .text.set_errno_value,"ax",@progbits
	.globl set_errno_value
	.type set_errno_value,@function
set_errno_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], ebx
	cmp ebx, 22
	jne .La846c
	xor edi, edi
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call call_invalid_parameter_handler
.La846c:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_errno_value, . - set_errno_value
.endif

// Returns the pointer to the thread's C runtime data, which starts with errno.
.ifndef FROM_C__errno
	.section .text._errno,"ax",@progbits
	.globl _errno
	.type _errno,@function
_errno:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rcx, rax, 592
	lea rax, [rip + c_runtime_data_3c00c0]
	add rax, rcx
	pop rbp
	ret
	.size _errno, . - _errno
.endif

// Calls the thread or global invalid parameter handler without recursion.
.ifndef FROM_C_call_invalid_parameter_handler
	.section .text.call_invalid_parameter_handler,"ax",@progbits
	.globl call_invalid_parameter_handler
	.type call_invalid_parameter_handler,@function
call_invalid_parameter_handler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15, r8
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 56], rdx
	mov r12, rsi
	mov r13, rdi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rbx, [rip + c_runtime_data_3c00c0]
	cmp qword ptr [rax + rbx + 176], 0
	je .La850b
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	add rax, rbx
	add rax, 176
	jmp .La8512
.La850b:
	lea rax, [rip + c_runtime_long_3c00b8]
.La8512:
	mov r14, qword ptr [rax]
	test r14, r14
	je .La853c
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	cmp byte ptr [rax + rbx + 184], 0
	je .La8540
.La853c:
	xor eax, eax
	jmp .La8598
.La8540:
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	mov byte ptr [rax + rbx + 184], 1
	mov qword ptr [rsp + 32], r15
	mov rcx, r13
	mov rdx, r12
	mov r8, qword ptr [rbp - 56]
	mov r9d, dword ptr [rbp - 44]
	call r14
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	mov byte ptr [rax + rbx + 184], 0
	mov al, 1
.La8598:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size call_invalid_parameter_handler, . - call_invalid_parameter_handler
.endif

// Unsure: passes straight to a low level runtime routine.
.ifndef FROM_C_forward_to_memory_routine
	.section .text.forward_to_memory_routine,"ax",@progbits
	.globl forward_to_memory_routine
	.type forward_to_memory_routine,@function
forward_to_memory_routine:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rdi + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rdi, [rip + c_runtime_data_3c00c0]
	add rdi, rax
	mov edx, 592
	xor esi, esi
	pop rbp
	jmp memset
	.size forward_to_memory_routine, . - forward_to_memory_routine
.endif

// Finds a C runtime function by stripping or rebuilding variants of its name.
.ifndef FROM_C_resolve_runtime_name_variant
	.section .text.resolve_runtime_name_variant,"ax",@progbits
	.globl resolve_runtime_name_variant
	.type resolve_runtime_name_variant,@function
resolve_runtime_name_variant:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov r15, rdi
	call strlen
	lea rcx, [rax - 120]
	cmp rcx, -116
	jae .La8602
.La85fb:
	xor eax, eax
	jmp .La8842
.La8602:
	mov qword ptr [rbp - 48], rax
	lea rbx, [rbp - 176]
	mov rdi, rbx
	mov rsi, r15
	call copy_string_bounded_import
	mov rdi, rbx
	mov esi, 95
	call strrchr
	mov r15, rax
	mov al, byte ptr [rbp - 176]
	test r15, r15
	je .La86c2
	cmp al, 95
	jne .La86c2
	lea rsi, [rip + c_runtime_text_16ab4a]
	mov rdi, r15
	call strcmp
	test eax, eax
	je .La8669
	lea rsi, [rip + aNolock]
	mov rdi, r15
	call strcmp
	test eax, eax
	jne .La870a
.La8669:
	lea rsi, [rip + aPrintf]
	lea rdi, [rbp - 176]
	call import_thunk_libc_1b8
	test rax, rax
	jne .La870a
	lea rsi, [rip + aScanf]
	lea rdi, [rbp - 176]
	call import_thunk_libc_1b8
	test rax, rax
	jne .La870a
	mov byte ptr [r15], 0
	lea rdi, [rbp - 176]
	call find_builtin_windows_function
	test rax, rax
	jne .La8842
	lea rdi, [rbp - 175]
	jmp .La883d
.La86c2:
	cmp al, 63
	jne .La870a
	mov r13d, 8
	lea r15, [rbp - 175]
	lea r14, [rip + c_runtime_pointer_1ee910]
.La86da:
	mov r12, qword ptr [r13 + r14 - 8]
	mov rdi, r12
	call strlen
	mov rdi, r15
	mov rsi, r12
	mov rdx, rax
	call strncmp
	test eax, eax
	je .La8838
	add r13, 16
	cmp r13, 152
	jne .La86da
.La870a:
	cmp dword ptr [rbp - 176], 1935830367
	jne .La878f
	movzx eax, word ptr [rbp - 172]
	xor edx, edx
	cmp eax, 25198
	sete dl
	lea rax, [rip + aN_2]
	lea rcx, [rip + data_15b0c2]
	cmove rcx, rax
	or rbx, rdx
	lea r8, [rdx + rbx]
	add r8, 4
	lea rdx, [rip + aStrSS]
	lea rdi, [rbp - 320]
	mov esi, 130
	xor eax, eax
	call measure_text_length_import
	call get_math_export_table
	lea rsi, [rbp - 319]
	mov rdi, rax
	call find_name_in_export_table
	test rax, rax
	jne .La8842
	call get_math_export_table
	lea rsi, [rbp - 320]
.La8787:
	mov rdi, rax
	jmp .La8831
.La878f:
	mov eax, 1836280159
	mov ecx, dword ptr [rbp - 176]
	xor ecx, eax
	movzx edx, word ptr [rbp - 172]
	xor edx, 25186
	or edx, ecx
	je .La8802
	xor eax, dword ptr [rbp - 176]
	movzx ecx, word ptr [rbp - 172]
	xor ecx, 25442
	or ecx, eax
	je .La8802
	mov rax, qword ptr [rbp - 48]
	cmp byte ptr [rax + rbx - 1], 108
	jne .La85fb
	mov byte ptr [rbp + rax - 177], 0
	call get_complex_export_table
	lea rsi, [rbp - 176]
	mov rdi, rax
	call find_name_in_export_table
	test rax, rax
	jne .La8842
	call get_string_export_table
	lea rsi, [rbp - 176]
	jmp .La8787
.La8802:
	lea rcx, [rbp - 170]
	lea rdx, [rip + aIsS]
	lea rbx, [rbp - 320]
	mov esi, 130
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	call get_math_export_table
	mov rdi, rax
	mov rsi, rbx
.La8831:
	call find_name_in_export_table
	jmp .La8842
.La8838:
	mov rdi, qword ptr [r13 + r14]
.La883d:
	call find_builtin_windows_function
.La8842:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_runtime_name_variant, . - resolve_runtime_name_variant
.endif

// Translates the Windows error into errno and returns minus one.
.ifndef FROM_C_set_errno_from_last_error
	.section .text.set_errno_from_last_error,"ax",@progbits
	.globl set_errno_from_last_error
	.type set_errno_from_last_error,@function
set_errno_from_last_error:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	call get_current_thread_block
	mov r15d, dword ptr [rax + 7820]
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rbx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rbx + 4], r15d
	mov r14d, 2
	cmp r15d, 17
	jg .La88bc
	add r15d, -2
	cmp r15d, 6
	ja .La88d1
	lea rax, [rip + jpt_A88B2]
	movsxd rcx, dword ptr [rax + 4*r15]
	add rcx, rax
	jmp rcx
	mov r14d, 13
	jmp .La8909
.La88bc:
	cmp r15d, 144
	jg .La88d9
	cmp r15d, 18
	je .La8909
	cmp r15d, 80
	je .La88eb
.La88d1:
	mov r14d, 22
	jmp .La8909
.La88d9:
	cmp r15d, 145
	je .La8903
	cmp r15d, 183
	jne .La88d1
.La88eb:
	mov r14d, 17
	jmp .La8909
	mov r14d, 12
	jmp .La8909
	mov r14d, 9
	jmp .La8909
.La8903:
	mov r14d, 41
.La8909:
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	mov dword ptr [rax + rbx], r14d
	mov eax, 4294967295
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_errno_from_last_error, . - set_errno_from_last_error
.endif

// Allocates memory with 16 byte alignment.
.ifndef FROM_C_malloc_a8935
	.section .text.malloc_a8935,"ax",@progbits
	.globl malloc_a8935
	.type malloc_a8935,@function
malloc_a8935:
	push rbp
	mov rbp, rsp
	mov esi, 16
	xor edx, edx
	pop rbp
	jmp _aligned_offset_malloc_core
	.size malloc_a8935, . - malloc_a8935
.endif

// Resizes a block with 16 byte alignment.
.ifndef FROM_C_realloc
	.section .text.realloc,"ax",@progbits
	.globl realloc
	.type realloc,@function
realloc:
	push rbp
	mov rbp, rsp
	mov edx, 16
	xor ecx, ecx
	pop rbp
	jmp _aligned_offset_realloc_core
	.size realloc, . - realloc
.endif

// Frees a block if the pointer is not null.
.ifndef FROM_C_free_a8957
	.section .text.free_a8957,"ax",@progbits
	.globl free_a8957
	.type free_a8957,@function
free_a8957:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .La896a
	mov rdi, qword ptr [rdi - 8]
	pop rbp
	jmp free
.La896a:
	pop rbp
	ret
	.size free_a8957, . - free_a8957
.endif

// Unsure: routine that returns zero.
.ifndef FROM_C_return_zero_heap_status
	.section .text.return_zero_heap_status,"ax",@progbits
	.globl return_zero_heap_status
	.type return_zero_heap_status,@function
return_zero_heap_status:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	xorps xmm0, xmm0
	lea rbx, [rbp - 32]
	movaps xmmword ptr [rbx], xmm0
	mov rdi, rbx
	xor esi, esi
	call snprintf_import
	imul rcx, qword ptr [rbx], 1000000
	mov eax, dword ptr [rbx + 8]
	add rax, rcx
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size return_zero_heap_status, . - return_zero_heap_status
.endif

// Runs the time formatter into a limited buffer and reports overflow.
.ifndef FROM_C_format_time_into_buffer
	.section .text.format_time_into_buffer,"ax",@progbits
	.globl format_time_into_buffer
	.type format_time_into_buffer,@function
format_time_into_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	test rdi, rdi
	je .La8a25
	test rsi, rsi
	je .La8a25
	test rdx, rdx
	je .La8a25
	test rcx, rcx
	je .La8a25
	mov rbx, rdi
	lea r14, [rbp - 56]
	mov qword ptr [r14], rdi
	dec rsi
	mov qword ptr [r14 + 8], rsi
	xor r15d, r15d
	mov qword ptr [r14 + 16], r15
	mov byte ptr [r14 + 24], 1
	mov rdi, r14
	mov rsi, rdx
	mov rdx, rcx
	call expand_time_format
	cmp byte ptr [r14 + 24], 0
	mov rax, qword ptr [r14 + 16]
	cmovne r15, rax
	mov byte ptr [rbx + r15], 0
	jne .La8a31
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], 34
	jmp .La8a2f
.La8a25:
	mov edi, 22
	call set_errno_value
.La8a2f:
	xor eax, eax
.La8a31:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size format_time_into_buffer, . - format_time_into_buffer
.endif

// Expands strftime format specifiers from a time record.
.ifndef FROM_C_expand_time_format
	.section .text.expand_time_format,"ax",@progbits
	.globl expand_time_format
	.type expand_time_format,@function
expand_time_format:
.La8a3c:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rbx, rdx
	mov r14, rdi
	movsxd rcx, dword ptr [rdx + 8]
	imul rax, rcx, 715827883
	mov rdx, rax
	shr rdx, 63
	shr rax, 33
	add eax, edx
	shl eax, 2
	lea eax, [rax + 2*rax]
	sub ecx, eax
	mov eax, 12
	cmovne eax, ecx
	movsxd rdi, dword ptr [rbx + 20]
	mov r15, rdi
	add r15, 1900
	mov ecx, dword ptr [rbx + 24]
	mov r8d, dword ptr [rbx + 28]
	mov edx, ecx
	add edx, 6
	movsxd rdx, edx
	imul rdx, rdx, -1840700269
	shr rdx, 32
	add edx, ecx
	add edx, 6
	mov r9d, edx
	shr r9d, 31
	sar edx, 2
	add edx, r9d
	lea r9d, [8*rdx]
	sub edx, r9d
	add ecx, edx
	add ecx, 6
	mov dword ptr [rbp - 68], ecx
	sub r8d, ecx
	lea edx, [r8 + 3]
	movsxd rcx, r15d
	cmp r8d, -3
	mov qword ptr [rbp - 128], r15
	jge .La8b60
	add edi, 1899
	test dil, 3
	jne .La8b16
	movsxd r8, edi
	imul r8, r8, 1374389535
	mov r9, r8
	shr r9, 63
	sar r8, 37
	add r8d, r9d
	imul r9d, r8d, 100
	mov r10d, edi
	mov r8d, 366
	sub r10d, r9d
	jne .La8b39
.La8b16:
	imul r9d, edi, 3264175145
	add r9d, 85899344
	ror r9d, 4
	xor r8d, r8d
	cmp r9d, 10737419
	adc r8d, 365
.La8b39:
	add edx, r8d
	imul r8, rcx, 1374389535
	mov r9, r8
	shr r9, 63
	sar r8, 37
	add r8d, r9d
	imul r9d, r8d, 100
	mov r8d, r15d
	sub r8d, r9d
	jmp .La8be9
.La8b60:
	imul r9, rcx, 1374389535
	mov r10, r9
	shr r10, 63
	mov r8, r9
	sar r8, 37
	add r8d, r10d
	imul r11d, r8d, 100
	mov r8d, ecx
	sub r8d, r11d
	test dil, 3
	jne .La8ba7
	test r8d, r8d
	je .La8ba7
	add edi, 1901
	mov r9d, 4294966930
	cmp edx, 366
	cmovb edi, r15d
	jae .La8be6
	jmp .La8be9
.La8ba7:
	sar r9, 39
	add r9d, r10d
	imul r10d, r9d, 400
	xor r11d, r11d
	mov r9d, r15d
	sub r9d, r10d
	sete r11b
	add r11d, 365
	add edi, 1901
	cmp edx, r11d
	cmovb edi, r15d
	jb .La8be9
	cmp r9d, 1
	mov r9d, 4294966931
	sbb r9d, 0
.La8be6:
	add edx, r9d
.La8be9:
	cdqe
	mov qword ptr [rbp - 120], rax
	movsxd rax, edx
	imul rdx, rax, -1840700269
	shr rdx, 32
	add eax, edx
	mov edx, eax
	sar edx, 2
	shr eax, 31
	add eax, edx
	inc eax
	movsxd rdx, r8d
	mov qword ptr [rbp - 112], rdx
	cdqe
	mov qword ptr [rbp - 104], rax
	movsxd rdi, edi
	imul rax, rdi, 1374389535
	mov rdx, rax
	shr rdx, 63
	sar rax, 37
	add eax, edx
	imul eax, eax, 100
	mov qword ptr [rbp - 96], rdi
	mov edx, edi
	sub edx, eax
	movsxd rax, edx
	mov qword ptr [rbp - 88], rax
	imul rax, rcx, 1374389535
	mov rcx, rax
	shr rcx, 63
	sar rax, 37
	add eax, ecx
	cdqe
	mov qword ptr [rbp - 80], rax
	lea r13, [rip + jpt_A8CCE]
.La8c62:
	movzx eax, byte ptr [rsi]
	cmp eax, 37
	je .La8c8c
	test eax, eax
	je .La9902
	mov rcx, qword ptr [r14 + 16]
	cmp rcx, qword ptr [r14 + 8]
	jae .La8cdc
	mov rdx, qword ptr [r14]
	lea rdi, [rcx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rdx + rcx], al
	jmp .La8ce1
.La8c8c:
	mov al, byte ptr [rsi + 1]
	xor ecx, ecx
	cmp al, 35
	sete cl
	lea r15, [rsi + rcx]
	inc r15
	mov cl, byte ptr [rsi + rcx + 1]
	cmp cl, 69
	sete dl
	cmp cl, 79
	sete cl
	or cl, dl
	movzx edx, cl
	movzx ecx, byte ptr [rdx + r15]
	add ecx, -37
	cmp ecx, 85
	ja .La98fd
	add r15, rdx
	movsxd rcx, dword ptr [r13 + 4*rcx]
	add rcx, r13
	jmp rcx
	lea rsi, [rip + aHMS]
	jmp .La970e
.La8cdc:
	mov byte ptr [r14 + 24], 0
.La8ce1:
	mov r15, rsi
.La8ce4:
	inc r15
	mov rsi, r15
	jmp .La8c62
	mov eax, dword ptr [rbx + 16]
	cmp rax, 11
	ja .La94cb
	lea rcx, [rip + c_runtime_pointer_1ee9f0]
	mov rax, qword ptr [rcx + 8*rax]
	mov dl, byte ptr [rax]
	test dl, dl
	je .La8ce4
	xor ecx, ecx
.La8d0f:
	mov rsi, qword ptr [r14 + 16]
	cmp rsi, qword ptr [r14 + 8]
	jae .La8d29
	mov rdi, qword ptr [r14]
	lea r8, [rsi + 1]
	mov qword ptr [r14 + 16], r8
	mov byte ptr [rdi + rsi], dl
	jmp .La8d2e
.La8d29:
	mov byte ptr [r14 + 24], 0
.La8d2e:
	mov dl, byte ptr [rax + rcx + 1]
	test dl, dl
	je .La8ce4
	lea rsi, [rcx + 1]
	cmp rcx, 2
	mov rcx, rsi
	jne .La8d0f
	jmp .La8ce4
	xor ecx, ecx
	cmp al, 35
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	mov r8, qword ptr [rbp - 112]
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La8d7f:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La8d99
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La8d9e
.La8d99:
	mov byte ptr [r14 + 24], 0
.La8d9e:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La8d7f
	jmp .La8ce4
	cmp dword ptr [rbx + 8], 12
	lea rcx, [rip + aAm]
	lea rax, [rip + aPm]
	cmovl rax, rcx
	mov dl, byte ptr [rax]
	test dl, dl
	je .La8ce4
	xor ecx, ecx
.La8ddd:
	mov rsi, qword ptr [r14 + 16]
	cmp rsi, qword ptr [r14 + 8]
	jae .La8df7
	mov rdi, qword ptr [r14]
	lea r8, [rsi + 1]
	mov qword ptr [r14 + 16], r8
	mov byte ptr [rdi + rsi], dl
	jmp .La8dfc
.La8df7:
	mov byte ptr [r14 + 24], 0
.La8dfc:
	mov dl, byte ptr [rax + rcx + 1]
	test dl, dl
	je .La8ce4
	lea rsi, [rcx + 1]
	cmp rcx, 1
	mov rcx, rsi
	jne .La8ddd
	jmp .La8ce4
	cmp al, 35
	lea rax, [rip + aABDY]
	lea rsi, [rip + aMDY]
	jmp .La9465
	mov cl, 43
	mov eax, 1
.La8e36:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La8e50
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], cl
	jmp .La8e55
.La8e50:
	mov byte ptr [r14 + 24], 0
.La8e55:
	lea rcx, [rip + a0000]
	mov cl, byte ptr [rax + rcx]
	inc rax
	cmp rax, 6
	jne .La8e36
	jmp .La8ce4
	mov eax, dword ptr [rbx + 12]
	cmp eax, 9
	jg .La988c
	mov rcx, qword ptr [r14 + 16]
	cmp rcx, qword ptr [r14 + 8]
	jae .La9887
	mov rax, qword ptr [r14]
	lea rdx, [rcx + 1]
	mov qword ptr [r14 + 16], rdx
	mov byte ptr [rax + rcx], 32
	mov eax, dword ptr [rbx + 12]
	jmp .La988c
	mov cl, 85
	mov eax, 1
.La8ea5:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La8ebf
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], cl
	jmp .La8ec4
.La8ebf:
	mov byte ptr [r14 + 24], 0
.La8ec4:
	lea rcx, [rip + aUtc]
	mov cl, byte ptr [rax + rcx]
	inc rax
	cmp rax, 4
	jne .La8ea5
	jmp .La8ce4
	xor ecx, ecx
	cmp al, 35
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	mov r8, qword ptr [rbp - 88]
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La8f16:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La8f30
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La8f35
.La8f30:
	mov byte ptr [r14 + 24], 0
.La8f35:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La8f16
	jmp .La8ce4
	mov rax, qword ptr [r14 + 16]
	cmp rax, qword ptr [r14 + 8]
	jae .La94cb
	mov rcx, qword ptr [r14]
	lea rdx, [rax + 1]
	mov qword ptr [r14 + 16], rdx
	mov byte ptr [rcx + rax], 10
	jmp .La8ce4
	lea rsi, [rip + aMDY]
	jmp .La970e
	xor ecx, ecx
	cmp al, 35
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	mov r8, qword ptr [rbp - 120]
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La8fba:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La8fd4
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La8fd9
.La8fd4:
	mov byte ptr [r14 + 24], 0
.La8fd9:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La8fba
	jmp .La8ce4
	xor ecx, ecx
	cmp al, 35
	setne cl
	movsxd r8, dword ptr [rbx + 28]
	inc r8
	lea ecx, [2*rcx + 1]
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La9038:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La9052
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La9057
.La9052:
	mov byte ptr [r14 + 24], 0
.La9057:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La9038
	jmp .La8ce4
	xor ecx, ecx
	cmp al, 35
	movsxd r8, dword ptr [rbx]
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La90ad:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La90c7
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La90cc
.La90c7:
	mov byte ptr [r14 + 24], 0
.La90cc:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La90ad
	jmp .La8ce4
	xor ecx, ecx
	cmp al, 35
	setne cl
	lea ecx, [rcx + 2*rcx + 1]
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	mov r8, qword ptr [rbp - 96]
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La9125:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La913f
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La9144
.La913f:
	mov byte ptr [r14 + 24], 0
.La9144:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La9125
	jmp .La8ce4
	mov eax, dword ptr [rbx + 16]
	cmp rax, 11
	ja .La94cb
	lea rcx, [rip + c_runtime_pointer_1ee9f0]
	mov rax, qword ptr [rcx + 8*rax]
	mov dl, byte ptr [rax]
	test dl, dl
	je .La8ce4
	mov rcx, -98
.La918a:
	mov rsi, qword ptr [r14 + 16]
	cmp rsi, qword ptr [r14 + 8]
	jae .La91a4
	mov rdi, qword ptr [r14]
	lea r8, [rsi + 1]
	mov qword ptr [r14 + 16], r8
	mov byte ptr [rdi + rsi], dl
	jmp .La91a9
.La91a4:
	mov byte ptr [r14 + 24], 0
.La91a9:
	mov dl, byte ptr [rax + rcx + 99]
	test dl, dl
	je .La8ce4
	lea rsi, [rcx + 1]
	test rcx, rcx
	mov rcx, rsi
	jne .La918a
	jmp .La8ce4
	mov eax, dword ptr [rbx + 24]
	cmp rax, 6
	ja .La94cb
	lea rcx, [rip + c_runtime_pointer_1ee9b0]
	mov rax, qword ptr [rcx + 8*rax]
	mov dl, byte ptr [rax]
	test dl, dl
	je .La8ce4
	mov rcx, -98
.La91ef:
	mov rsi, qword ptr [r14 + 16]
	cmp rsi, qword ptr [r14 + 8]
	jae .La9209
	mov rdi, qword ptr [r14]
	lea r8, [rsi + 1]
	mov qword ptr [r14 + 16], r8
	mov byte ptr [rdi + rsi], dl
	jmp .La920e
.La9209:
	mov byte ptr [r14 + 24], 0
.La920e:
	mov dl, byte ptr [rax + rcx + 99]
	test dl, dl
	je .La8ce4
	lea rsi, [rcx + 1]
	test rcx, rcx
	mov rcx, rsi
	jne .La91ef
	jmp .La8ce4
	mov rax, qword ptr [r14 + 16]
	cmp rax, qword ptr [r14 + 8]
	jae .La94cb
	mov rcx, qword ptr [r14]
	lea rdx, [rax + 1]
	mov qword ptr [r14 + 16], rdx
	mov byte ptr [rcx + rax], 37
	jmp .La8ce4
	mov rax, qword ptr [r14 + 16]
	cmp rax, qword ptr [r14 + 8]
	jae .La94cb
	mov rcx, qword ptr [r14]
	lea rdx, [rax + 1]
	mov qword ptr [r14 + 16], rdx
	mov byte ptr [rcx + rax], 9
	jmp .La8ce4
	xor ecx, ecx
	cmp al, 35
	setne cl
	lea ecx, [rcx + 2*rcx + 1]
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	mov r8, qword ptr [rbp - 128]
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La92ab:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La92c5
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La92ca
.La92c5:
	mov byte ptr [r14 + 24], 0
.La92ca:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La92ab
	jmp .La8ce4
	xor ecx, ecx
	cmp al, 35
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	mov r8, qword ptr [rbp - 80]
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La9321:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La933b
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La9340
.La933b:
	mov byte ptr [r14 + 24], 0
.La9340:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La9321
	jmp .La8ce4
	xor ecx, ecx
	cmp al, 35
	movsxd r8, dword ptr [rbx + 4]
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La9397:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La93b1
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La93b6
.La93b1:
	mov byte ptr [r14 + 24], 0
.La93b6:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La9397
	jmp .La8ce4
	lea rsi, [rip + aYMD]
	jmp .La970e
	xor ecx, ecx
	cmp al, 35
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	mov r8, qword ptr [rbp - 104]
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La9419:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La9433
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La9438
.La9433:
	mov byte ptr [r14 + 24], 0
.La9438:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La9419
	jmp .La8ce4
	cmp al, 35
	lea rax, [rip + aABDYHMS]
	lea rsi, [rip + aABEHMSY]
.La9465:
	cmove rsi, rax
	jmp .La970e
	mov eax, dword ptr [rbx + 24]
	cmp rax, 6
	ja .La94cb
	lea rcx, [rip + c_runtime_pointer_1ee9b0]
	mov rax, qword ptr [rcx + 8*rax]
	mov dl, byte ptr [rax]
	test dl, dl
	je .La8ce4
	xor ecx, ecx
.La948e:
	mov rsi, qword ptr [r14 + 16]
	cmp rsi, qword ptr [r14 + 8]
	jae .La94a8
	mov rdi, qword ptr [r14]
	lea r8, [rsi + 1]
	mov qword ptr [r14 + 16], r8
	mov byte ptr [rdi + rsi], dl
	jmp .La94ad
.La94a8:
	mov byte ptr [r14 + 24], 0
.La94ad:
	mov dl, byte ptr [rax + rcx + 1]
	test dl, dl
	je .La8ce4
	lea rsi, [rcx + 1]
	cmp rcx, 2
	mov rcx, rsi
	jne .La948e
	jmp .La8ce4
.La94cb:
	mov byte ptr [r14 + 24], 0
	jmp .La8ce4
	xor ecx, ecx
	cmp al, 35
	movsxd r8, dword ptr [rbx + 8]
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La950f:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La9529
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La952e
.La9529:
	mov byte ptr [r14 + 24], 0
.La952e:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La950f
	jmp .La8ce4
	lea rsi, [rip + aHM]
	jmp .La970e
	mov ecx, dword ptr [rbx + 28]
	sub ecx, dword ptr [rbx + 24]
	mov edx, ecx
	add edx, 7
	movsxd rdx, edx
	imul rdx, rdx, -1840700269
	shr rdx, 32
	add edx, ecx
	add edx, 7
	mov ecx, edx
	shr ecx, 31
	sar edx, 2
	add edx, ecx
	xor ecx, ecx
	cmp al, 35
	movsxd r8, edx
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La95b8:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La95d2
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La95d7
.La95d2:
	mov byte ptr [r14 + 24], 0
.La95d7:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La95b8
	jmp .La8ce4
	xor ecx, ecx
	cmp al, 35
	movsxd r8, dword ptr [rbx + 12]
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La962e:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La9648
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La964d
.La9648:
	mov byte ptr [r14 + 24], 0
.La964d:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La962e
	jmp .La8ce4
	mov ecx, dword ptr [rbx + 28]
	sub ecx, dword ptr [rbp - 68]
	mov edx, ecx
	add edx, 7
	movsxd rdx, edx
	imul rdx, rdx, -1840700269
	shr rdx, 32
	add edx, ecx
	add edx, 7
	mov ecx, edx
	shr ecx, 31
	sar edx, 2
	add edx, ecx
	xor ecx, ecx
	cmp al, 35
	movsxd r8, edx
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La96cb:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La96e5
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La96ea
.La96e5:
	mov byte ptr [r14 + 24], 0
.La96ea:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La96cb
	jmp .La8ce4
	lea rsi, [rip + aIMSP]
.La970e:
	mov rdi, r14
	mov rdx, rbx
	call .La8a3c
	jmp .La8ce4
	movsxd r8, dword ptr [rbx + 16]
	inc r8
	xor ecx, ecx
	cmp al, 35
	setne cl
	inc ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La975b:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La9775
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La977a
.La9775:
	mov byte ptr [r14 + 24], 0
.La977a:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La975b
	jmp .La8ce4
	movsxd r8, dword ptr [rbx + 24]
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	mov ecx, 1
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La97cd:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La97e7
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La97ec
.La97e7:
	mov byte ptr [r14 + 24], 0
.La97ec:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La97cd
	jmp .La8ce4
	mov eax, dword ptr [rbx + 24]
	test eax, eax
	mov ecx, 7
	cmovne ecx, eax
	movsxd r8, ecx
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	mov ecx, 1
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La984b:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La9865
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La986a
.La9865:
	mov byte ptr [r14 + 24], 0
.La986a:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La984b
	jmp .La8ce4
.La9887:
	mov byte ptr [r14 + 24], 0
.La988c:
	movsxd r8, eax
	lea rdx, [rip + a0Lld]
	lea r12, [rbp - 64]
	mov esi, 24
	mov rdi, r12
	mov ecx, 1
	xor eax, eax
	call measure_text_length_import
	mov al, byte ptr [r12]
	test al, al
	je .La8ce4
	mov rcx, -23
.La98c1:
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, qword ptr [r14 + 8]
	jae .La98db
	mov rsi, qword ptr [r14]
	lea rdi, [rdx + 1]
	mov qword ptr [r14 + 16], rdi
	mov byte ptr [rsi + rdx], al
	jmp .La98e0
.La98db:
	mov byte ptr [r14 + 24], 0
.La98e0:
	mov al, byte ptr [rbp + rcx - 40]
	test al, al
	je .La8ce4
	lea rdx, [rcx + 1]
	test rcx, rcx
	mov rcx, rdx
	jne .La98c1
	jmp .La8ce4
.La98fd:
	mov byte ptr [r14 + 24], 0
.La9902:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size expand_time_format, . - expand_time_format
.endif

// Returns a table of names used by the function lookup.
.ifndef FROM_C_get_crt_print_export_table
	.section .text.get_crt_print_export_table,"ax",@progbits
	.globl get_crt_print_export_table
	.type get_crt_print_export_table,@function
get_crt_print_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1ee9a0]
	pop rbp
	ret
	.size get_crt_print_export_table, . - get_crt_print_export_table
.endif

// Unsure: returns one pointer field from the thread's runtime data.
.ifndef FROM_C_get_thread_crt_pointer
	.section .text.get_thread_crt_pointer,"ax",@progbits
	.globl get_thread_crt_pointer
	.type get_thread_crt_pointer,@function
get_thread_crt_pointer:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov rax, qword ptr [rax + rcx + 176]
	pop rbp
	ret
	.size get_thread_crt_pointer, . - get_thread_crt_pointer
.endif

// Allocates an aligned block with a size header and calls the new handler on failure.
.ifndef FROM_C__aligned_offset_malloc_core
	.section .text._aligned_offset_malloc_core,"ax",@progbits
	.globl _aligned_offset_malloc_core
	.type _aligned_offset_malloc_core,@function
_aligned_offset_malloc_core:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	lea rax, [rsi - 1]
	test rsi, rax
	jne .La99c9
	mov r14, rdx
	mov r15, rdi
	cmp rsi, 17
	mov ebx, 16
	cmovae rbx, rsi
	lea rax, [rbx + rdx]
	lea r13, [rbx + rdx]
	add r13, 16
	mov qword ptr [rbp - 48], r13
	not r13
	lea r12, [rdi + rax]
	add r12, 16
.La9993:
	cmp r13, r15
	jae .La999c
	xor eax, eax
	jmp .La99a4
.La999c:
	mov rdi, r12
	call malloc
.La99a4:
	test rax, rax
	jne .La99d5
	cmp dword ptr [rip + c_runtime_int_3c4ac0], 0
	je .La99d5
	mov rax, qword ptr [rip + c_runtime_long_3c4ac8]
	test rax, rax
	je .La99f7
	mov rcx, r15
	call rax
	test eax, eax
	jne .La9993
	jmp .La99f7
.La99c9:
	mov edi, 22
	call set_errno_value
	jmp .La9a1d
.La99d5:
	test rax, rax
	je .La99f7
	mov rcx, qword ptr [rbp - 48]
	add rcx, rax
	dec rcx
	neg rbx
	and rbx, rcx
	sub rbx, r14
	mov qword ptr [rbx - 16], r15
	mov qword ptr [rbx - 8], rax
	jmp .La9a1f
.La99f7:
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], 12
.La9a1d:
	xor ebx, ebx
.La9a1f:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size _aligned_offset_malloc_core, . - _aligned_offset_malloc_core
.endif

// Calls the installed new handler if there is one.
.ifndef FROM_C_call_new_handler
	.section .text.call_new_handler,"ax",@progbits
	.globl call_new_handler
	.type call_new_handler,@function
call_new_handler:
	mov rax, qword ptr [rip + c_runtime_long_3c4ac8]
	test rax, rax
	.byte 0x74,0x1c
	.size call_new_handler, . - call_new_handler
.endif

// Calls a handler and reports whether it returned non-zero.
.ifndef FROM_C_invoke_new_handler_function
	.section .text.invoke_new_handler_function,"ax",@progbits
	.globl invoke_new_handler_function
	.type invoke_new_handler_function,@function
invoke_new_handler_function:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rcx, rdi
	call rax
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	setne al
	add rsp, 32
	pop rbp
	ret
	.globl inside_a9a59
inside_a9a59:
	xor eax, eax
	ret
	.size invoke_new_handler_function, . - invoke_new_handler_function
.endif

// Allocates, moves or frees an aligned block to resize it.
.ifndef FROM_C__aligned_offset_realloc_core
	.section .text._aligned_offset_realloc_core,"ax",@progbits
	.globl _aligned_offset_realloc_core
	.type _aligned_offset_realloc_core,@function
_aligned_offset_realloc_core:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rsi
	test rdi, rdi
	je .La9ab0
	mov rbx, rdi
	test r15, r15
	je .La9ac8
	mov rdi, r15
	mov rsi, rdx
	mov rdx, rcx
	call _aligned_offset_malloc_core
	test rax, rax
	je .La9ad1
	mov r14, rax
	mov rax, qword ptr [rbx - 16]
	cmp rax, r15
	cmovb r15, rax
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r15
	call memcpy_import
	mov rdi, qword ptr [rbx - 8]
	call free
	jmp .La9ad4
.La9ab0:
	mov rdi, r15
	mov rsi, rdx
	mov rdx, rcx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp _aligned_offset_malloc_core
.La9ac8:
	mov rdi, qword ptr [rbx - 8]
	call free
.La9ad1:
	xor r14d, r14d
.La9ad4:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	lea rax, [rip + inside_aa286]
	jmp inside_434d7
	lea rax, [rip + _initterm_e]
	jmp inside_434d7
	lea rax, [rip + _initialize_onexit_table]
	jmp inside_434d7
	lea rax, [rip + _register_onexit_function]
	jmp inside_434d7
	lea rax, [rip + _execute_onexit_table]
	jmp inside_434d7
	lea rax, [rip + atexit]
	jmp inside_434d7
	lea rax, [rip + at_quick_exit]
	jmp inside_434d7
	lea rax, [rip + _onexit]
	jmp inside_434d7
	lea rax, [rip + __dllonexit]
	jmp inside_434d7
	lea rax, [rip + return_zero_at_startup]
	jmp inside_434d7
	lea rax, [rip + _cexit]
	jmp inside_434d7
	lea rax, [rip + return_application_type]
	jmp inside_434d7
	lea rax, [rip + exit]
	jmp inside_434d7
	lea rax, [rip + _exit]
	jmp inside_434d7
	lea rax, [rip + quick_exit]
	jmp inside_434d7
	lea rax, [rip + abort]
	jmp inside_434d7
	lea rax, [rip + terminate]
	jmp inside_434d7
	lea rax, [rip + set_terminate]
	jmp inside_434d7
	lea rax, [rip + _get_terminate]
	jmp inside_434d7
	lea rax, [rip + _purecall]
	jmp inside_434d7
	lea rax, [rip + _set_purecall_handler]
	jmp inside_434d7
	lea rax, [rip + _get_purecall_handler]
	jmp inside_434d7
	lea rax, [rip + _invalid_parameter_noinfo]
	jmp inside_434d7
	lea rax, [rip + _invalid_parameter]
	jmp inside_434d7
	lea rax, [rip + _invalid_parameter_noinfo_noreturn]
	jmp inside_434d7
	lea rax, [rip + _set_invalid_parameter_handler]
	jmp inside_434d7
	lea rax, [rip + _get_invalid_parameter_handler]
	jmp inside_434d7
	lea rax, [rip + _set_thread_local_invalid_parameter_handler]
	jmp inside_434d7
	lea rax, [rip + get_thread_crt_pointer]
	jmp inside_434d7
	lea rax, [rip + _assert]
	jmp inside_434d7
	lea rax, [rip + _wassert]
	jmp inside_434d7
	lea rax, [rip + raise]
	jmp inside_434d7
	lea rax, [rip + signal]
	jmp inside_434d7
	lea rax, [rip + _set_abort_behavior]
	jmp inside_434d7
	lea rax, [rip + get_thread_errno_record]
	jmp inside_434d7
	lea rax, [rip + __doserrno]
	jmp inside_434d7
	lea rax, [rip + _get_errno]
	jmp inside_434d7
	lea rax, [rip + _set_errno]
	jmp inside_434d7
	lea rax, [rip + _get_doserrno]
	jmp inside_434d7
	lea rax, [rip + _set_doserrno]
	jmp inside_434d7
	lea rax, [rip + strerror]
	jmp inside_434d7
	lea rax, [rip + _wcserror]
	jmp inside_434d7
	lea rax, [rip + strerror_s]
	jmp inside_434d7
	lea rax, [rip + _wcserror_s]
	jmp inside_434d7
	lea rax, [rip + perror]
	jmp inside_434d7
	lea rax, [rip + _wperror]
	jmp inside_434d7
	lea rax, [rip + _strerror]
	jmp inside_434d7
	lea rax, [rip + __wcserror]
	jmp inside_434d7
	lea rax, [rip + _strerror_s]
	jmp inside_434d7
	lea rax, [rip + __wcserror_s]
	jmp inside_434d7
	lea rax, [rip + __sys_errlist]
	jmp inside_434d7
	lea rax, [rip + __sys_nerr]
	jmp inside_434d7
	lea rax, [rip + get_thread_data_slot_a]
	jmp inside_434d7
	lea rax, [rip + get_thread_data_slot_b]
	jmp inside_434d7
	lea rax, [rip + calloc_ab241]
	jmp inside_434d7
	lea rax, [rip + _realloc_base]
	jmp inside_434d7
	lea rax, [rip + _recalloc]
	jmp inside_434d7
	lea rax, [rip + _msize]
	jmp inside_434d7
	lea rax, [rip + _expand]
	jmp inside_434d7
	lea rax, [rip + _aligned_malloc]
	jmp inside_434d7
	lea rax, [rip + _aligned_realloc]
	jmp inside_434d7
	lea rax, [rip + _aligned_free]
	jmp inside_434d7
	lea rax, [rip + _aligned_offset_malloc]
	jmp inside_434d7
	lea rax, [rip + _aligned_offset_realloc]
	jmp inside_434d7
	lea rax, [rip + _aligned_free_alias]
	jmp inside_434d7
	lea rax, [rip + _heapchk]
	jmp inside_434d7
	lea rax, [rip + _heapwalk]
	jmp inside_434d7
	lea rax, [rip + _heapmin]
	jmp inside_434d7
	lea rax, [rip + _get_heap_handle]
	jmp inside_434d7
	lea rax, [rip + call_new_handler]
	jmp inside_434d7
	lea rax, [rip + _set_new_mode]
	jmp inside_434d7
	lea rax, [rip + _query_new_mode]
	jmp inside_434d7
	lea rax, [rip + _set_new_handler]
	jmp inside_434d7
	lea rax, [rip + _query_new_handler]
	jmp inside_434d7
	lea rax, [rip + _beginthreadex]
	jmp inside_434d7
	lea rax, [rip + _beginthread]
	jmp inside_434d7
	lea rax, [rip + _endthreadex]
	jmp inside_434d7
	lea rax, [rip + _endthread]
	jmp inside_434d7
	lea rax, [rip + _sleep]
	jmp inside_434d7
	lea rax, [rip + srand]
	jmp inside_434d7
	lea rax, [rip + rand]
	jmp inside_434d7
	lea rax, [rip + rand_s]
	jmp inside_434d7
	lea rax, [rip + __p___argc]
	jmp inside_434d7
	lea rax, [rip + __p___argv]
	jmp inside_434d7
	lea rax, [rip + __p___wargv]
	jmp inside_434d7
	lea rax, [rip + __p__environ]
	jmp inside_434d7
	lea rax, [rip + __p__wenviron]
	jmp inside_434d7
	lea rax, [rip + __p__commode]
	jmp inside_434d7
	lea rax, [rip + _get_narrow_winmain_command_line]
	jmp inside_434d7
	lea rax, [rip + _get_wide_winmain_command_line]
	jmp inside_434d7
	lea rax, [rip + __getmainargs]
	jmp inside_434d7
	lea rax, [rip + __wgetmainargs]
	jmp inside_434d7
	lea rax, [rip + return_cleared_pointer_value]
	jmp inside_434d7
	lea rax, [rip + return_cleared_integer_value]
	jmp inside_434d7
	lea rax, [rip + clock]
	jmp inside_434d7
	lea rax, [rip + difftime]
	jmp inside_434d7
	lea rax, [rip + _difftime32]
	jmp inside_434d7
	lea rax, [rip + _gmtime64_s]
	jmp inside_434d7
	lea rax, [rip + _gmtime32_s]
	jmp inside_434d7
	lea rax, [rip + _gmtime64]
	jmp inside_434d7
	lea rax, [rip + _gmtime32]
	jmp inside_434d7
	lea rax, [rip + _mktime64]
	jmp inside_434d7
	lea rax, [rip + _mktime32]
	jmp inside_434d7
	lea rax, [rip + format_time_into_buffer]
	jmp inside_434d7
	lea rax, [rip + wcsftime]
	jmp inside_434d7
	lea rax, [rip + asctime]
	jmp inside_434d7
	lea rax, [rip + _wasctime]
	jmp inside_434d7
	lea rax, [rip + asctime_s]
	jmp inside_434d7
	lea rax, [rip + _wasctime_s]
	jmp inside_434d7
	lea rax, [rip + _ctime64]
	jmp inside_434d7
	lea rax, [rip + _ctime32]
	jmp inside_434d7
	lea rax, [rip + _wctime64]
	jmp inside_434d7
	lea rax, [rip + _wctime32]
	jmp inside_434d7
	lea rax, [rip + _ctime64_s]
	jmp inside_434d7
	lea rax, [rip + _ctime32_s]
	jmp inside_434d7
	lea rax, [rip + _wctime64_s]
	jmp inside_434d7
	lea rax, [rip + _wctime32_s]
	jmp inside_434d7
	lea rax, [rip + _strdate_s]
	jmp inside_434d7
	lea rax, [rip + _wstrdate_s]
	jmp inside_434d7
	lea rax, [rip + _strtime_s]
	jmp inside_434d7
	lea rax, [rip + _wstrtime_s]
	jmp inside_434d7
	lea rax, [rip + _strdate]
	jmp inside_434d7
	lea rax, [rip + _wstrdate]
	jmp inside_434d7
	lea rax, [rip + _strtime]
	jmp inside_434d7
	lea rax, [rip + _wstrtime]
	jmp inside_434d7
	lea rax, [rip + _ftime64_s]
	jmp inside_434d7
	lea rax, [rip + _ftime32_s]
	jmp inside_434d7
	lea rax, [rip + _timespec64_get]
	jmp inside_434d7
	lea rax, [rip + _timespec32_get]
	jmp inside_434d7
	lea rax, [rip + _localtime64_s]
	jmp inside_434d7
	lea rax, [rip + _stime]
	jmp inside_434d7
	lea rax, [rip + _get_tzname]
	jmp inside_434d7
	lea rax, [rip + __tzname]
	jmp inside_434d7
	lea rax, [rip + __p_time_zone_value]
	jmp inside_434d7
	lea rax, [rip + _Getdays]
	jmp inside_434d7
	lea rax, [rip + _Getmonths]
	jmp inside_434d7
	lea rax, [rip + _W_Getdays]
	jmp inside_434d7
	lea rax, [rip + _W_Getmonths]
	jmp inside_434d7
	lea rax, [rip + _Gettnames]
	jmp inside_434d7
	lea rax, [rip + _get_daylight]
	jmp inside_434d7
	lea rax, [rip + localeconv]
	jmp inside_434d7
	lea rax, [rip + setlocale]
	jmp inside_434d7
	lea rax, [rip + _wsetlocale]
	jmp inside_434d7
	lea rax, [rip + _configthreadlocale]
	jmp inside_434d7
	lea rax, [rip + _create_locale]
	jmp inside_434d7
	lea rax, [rip + _wcreate_locale]
	jmp inside_434d7
	lea rax, [rip + _get_current_locale]
	jmp inside_434d7
	lea rax, [rip + ___mb_cur_max_func]
	jmp inside_434d7
	lea rax, [rip + ___lc_codepage_func]
	jmp inside_434d7
	lea rax, [rip + ___lc_collate_cp_func]
	jmp inside_434d7
	lea rax, [rip + _setmbcp]
	jmp inside_434d7
	lea rax, [rip + get_locale_table_pointer]
	jmp inside_434d7
	lea rax, [rip + __p__pgmptr]
	jmp inside_434d7
	lea rax, [rip + __p__wpgmptr]
	jmp inside_434d7
	lea rax, [rip + _get_pgmptr]
	jmp inside_434d7
	lea rax, [rip + _get_wpgmptr]
	jmp inside_434d7
	lea rax, [rip + _set_printf_count_output]
	jmp inside_434d7
	lea rax, [rip + _get_printf_count_output]
	jmp inside_434d7
	lea rax, [rip + _beep]
	jmp inside_434d7
	lea rax, [rip + _seterrormode]
	jmp inside_434d7
	lea rax, [rip + _loaddll]
	jmp inside_434d7
	lea rax, [rip + _unloaddll]
	jmp inside_434d7
	lea rax, [rip + _getdllprocaddr]
	jmp inside_434d7
	.globl inside_aa286
inside_aa286:
	cmp rdi, rsi
	.byte 0x73,0x20
	.size _aligned_offset_realloc_core, . - _aligned_offset_realloc_core
.endif

// Calls every initializer in a function table.
.ifndef FROM_C__initterm
	.section .text._initterm,"ax",@progbits
	.globl _initterm
	.type _initterm,@function
_initterm:
	push rbp
	mov rbp, rsp
	sub rsp, 32
.Laa293:
	mov rax, qword ptr [rdi]
	test rax, rax
	je .Laa29d
	call rax
.Laa29d:
	add rdi, 8
	cmp rdi, rsi
	jb .Laa293
	add rsp, 32
	pop rbp
	.globl inside_aa2ab
inside_aa2ab:
	ret
	.size _initterm, . - _initterm
.endif

// Calls initializers until one returns an error.
.ifndef FROM_C__initterm_e
	.section .text._initterm_e,"ax",@progbits
	.globl _initterm_e
	.type _initterm_e,@function
_initterm_e:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	xor ebx, ebx
.Laa2b7:
	cmp rdi, rsi
	jae .Laa2d2
	mov rax, qword ptr [rdi]
	test rax, rax
	je .Laa2ca
	call rax
	test eax, eax
	jne .Laa2d0
.Laa2ca:
	add rdi, 8
	jmp .Laa2b7
.Laa2d0:
	mov ebx, eax
.Laa2d2:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size _initterm_e, . - _initterm_e
.endif

// Clears an empty exit function table.
.ifndef FROM_C__initialize_onexit_table
	.section .text._initialize_onexit_table,"ax",@progbits
	.globl _initialize_onexit_table
	.type _initialize_onexit_table,@function
_initialize_onexit_table:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Laa2ff
	mov rcx, qword ptr [rdi]
	xor eax, eax
	cmp rcx, qword ptr [rdi + 16]
	jne .Laa304
	xorps xmm0, xmm0
	movups xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	jmp .Laa304
.Laa2ff:
	mov eax, 4294967295
.Laa304:
	pop rbp
	ret
	.size _initialize_onexit_table, . - _initialize_onexit_table
.endif

// Appends a function to an exit table, growing it with realloc.
.ifndef FROM_C__register_onexit_function
	.section .text._register_onexit_function,"ax",@progbits
	.globl _register_onexit_function
	.type _register_onexit_function,@function
_register_onexit_function:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15d, 4294967295
	test rdi, rdi
	je .Laa388
	mov rbx, rsi
	mov r14, rdi
	mov r12, qword ptr [rdi + 8]
	cmp r12, qword ptr [rdi + 16]
	jne .Laa378
	mov rax, qword ptr [r14]
	mov rcx, r12
	sub rcx, rax
	sar rcx, 2
	sub r12, rax
	mov r13d, 32
	cmovne r13, rcx
	lea rdi, [rip + aRealloc]
	call find_builtin_windows_function
	mov rcx, qword ptr [r14]
	lea rdx, [8*r13]
	call rax
	test rax, rax
	je .Laa388
	add r12, rax
	lea rcx, [rax + 8*r13]
	mov qword ptr [r14], rax
	mov qword ptr [r14 + 16], rcx
.Laa378:
	lea rax, [r12 + 8]
	mov qword ptr [r14 + 8], rax
	mov qword ptr [r12], rbx
	xor r15d, r15d
.Laa388:
	mov eax, r15d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size _register_onexit_function, . - _register_onexit_function
.endif

// Runs an exit function table if one is given.
.ifndef FROM_C__execute_onexit_table
	.section .text._execute_onexit_table,"ax",@progbits
	.globl _execute_onexit_table
	.type _execute_onexit_table,@function
_execute_onexit_table:
	test rdi, rdi
	.byte 0x74,0x3c
	.size _execute_onexit_table, . - _execute_onexit_table
.endif

// Calls the registered exit functions in reverse order and frees the table.
.ifndef FROM_C_run_exit_functions_backwards
	.section .text.run_exit_functions_backwards,"ax",@progbits
	.globl run_exit_functions_backwards
	.type run_exit_functions_backwards,@function
run_exit_functions_backwards:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	cmp rcx, rax
	je .Laa3e1
.Laa3b7:
	lea rdx, [rcx - 8]
	mov qword ptr [rbx + 8], rdx
	mov rcx, qword ptr [rcx - 8]
	test rcx, rcx
	je .Laa3d1
	call rcx
	mov rax, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 8]
.Laa3d1:
	mov rcx, rdx
	cmp rdx, rax
	jne .Laa3b7
	jmp .Laa3e4
	.globl inside_aa3db
inside_aa3db:
	mov eax, 4294967295
	ret
.Laa3e1:
	mov rax, rcx
.Laa3e4:
	test rax, rax
	je .Laa3f2
	mov rdi, qword ptr [rax - 8]
	call free
.Laa3f2:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 0
	xor eax, eax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size run_exit_functions_backwards, . - run_exit_functions_backwards
.endif

// Registers a function to run at exit.
.ifndef FROM_C_atexit
	.section .text.atexit,"ax",@progbits
	.globl atexit
	.type atexit,@function
atexit:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + c_runtime_data_3c4ad8]
	pop rbp
	jmp _register_onexit_function
	.size atexit, . - atexit
.endif

// Registers a function to run at quick exit.
.ifndef FROM_C_at_quick_exit
	.section .text.at_quick_exit,"ax",@progbits
	.globl at_quick_exit
	.type at_quick_exit,@function
at_quick_exit:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + c_runtime_data_3c4af0]
	pop rbp
	jmp _register_onexit_function
	.size at_quick_exit, . - at_quick_exit
.endif

// Registers an exit function and returns it on success.
.ifndef FROM_C__onexit
	.section .text._onexit,"ax",@progbits
	.globl _onexit
	.type _onexit,@function
_onexit:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + c_runtime_data_3c4ad8]
	mov rsi, rbx
	call _register_onexit_function
	xor ecx, ecx
	test eax, eax
	cmove rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _onexit, . - _onexit
.endif

// Appends a function to a module's own exit table.
.ifndef FROM_C___dllonexit
	.section .text.__dllonexit,"ax",@progbits
	.globl __dllonexit
	.type __dllonexit,@function
__dllonexit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	mov r12, qword ptr [rdx]
	sub r12, qword ptr [rsi]
	mov r13, r12
	sar r13, 3
	lea rdi, [rip + aMsize]
	call find_builtin_windows_function
	mov rcx, qword ptr [r15]
	call rax
	shr rax, 3
	inc r13
	cmp r13, rax
	jbe .Laa4c5
	lea rdi, [rip + aRealloc]
	call find_builtin_windows_function
	mov rcx, qword ptr [r15]
	lea rdx, [r12 + 256]
	call rax
	test rax, rax
	je .Laa4e6
	mov qword ptr [r15], rax
	add r12, rax
	jmp .Laa4c8
.Laa4c5:
	mov r12, qword ptr [r14]
.Laa4c8:
	lea rax, [r12 + 8]
	mov qword ptr [r14], rax
	mov qword ptr [r12], rbx
.Laa4d4:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Laa4e6:
	xor ebx, ebx
	jmp .Laa4d4
	.size __dllonexit, . - __dllonexit
.endif

// Unsure: startup routine that returns zero.
.ifndef FROM_C_return_zero_at_startup
	.section .text.return_zero_at_startup,"ax",@progbits
	.globl return_zero_at_startup
	.type return_zero_at_startup,@function
return_zero_at_startup:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_at_startup, . - return_zero_at_startup
.endif

// Runs the exit functions without ending the process.
.ifndef FROM_C__cexit
	.section .text._cexit,"ax",@progbits
	.globl _cexit
	.type _cexit,@function
_cexit:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + c_runtime_data_3c4ad8]
	pop rbp
	jmp _execute_onexit_table
	.size _cexit, . - _cexit
.endif

// Unsure: returns the constant 2.
.ifndef FROM_C_return_application_type
	.section .text.return_application_type,"ax",@progbits
	.globl return_application_type
	.type return_application_type,@function
return_application_type:
	push rbp
	mov rbp, rsp
	mov eax, 2
	pop rbp
	ret
	.size return_application_type, . - return_application_type
.endif

// Runs the exit functions and ends the process.
.ifndef FROM_C_exit
	.section .text.exit,"ax",@progbits
	.globl exit
	.type exit,@function
exit:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	lea rdi, [rip + c_runtime_data_3c4ad8]
	call _execute_onexit_table
	lea rdi, [rip + aExitprocess]
	call find_builtin_windows_function
	mov ecx, ebx
	call rax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size exit, . - exit
.endif

// Ends the process at once.
.ifndef FROM_C__exit
	.section .text._exit,"ax",@progbits
	.globl _exit
	.type _exit,@function
_exit:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	lea rdi, [rip + aExitprocess]
	call find_builtin_windows_function
	mov ecx, ebx
	call rax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size _exit, . - _exit
.endif

// Runs the quick exit functions and ends the process.
.ifndef FROM_C_quick_exit
	.section .text.quick_exit,"ax",@progbits
	.globl quick_exit
	.type quick_exit,@function
quick_exit:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	lea rdi, [rip + c_runtime_data_3c4af0]
	call _execute_onexit_table
	lea rdi, [rip + aExitprocess]
	call find_builtin_windows_function
	mov ecx, ebx
	call rax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size quick_exit, . - quick_exit
.endif

// Raises the abort signal and stops the mod.
.ifndef FROM_C_abort
	.section .text.abort,"ax",@progbits
	.globl abort
	.type abort,@function
abort:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + c_runtime_long_3c4b40], 2
	jb .Laa5a4
	mov edi, 22
	call raise
.Laa5a4:
	lea rdi, [rip + aAbort]
	call stop_game_for_mod_failure
	.size abort, . - abort
.endif

// Calls the handler of a signal or ends the process.
.ifndef FROM_C_raise
	.section .text.raise,"ax",@progbits
	.globl raise
	.type raise,@function
raise:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov ebx, edi
	lea r15, [rip + c_runtime_data_3c4b10]
	xor eax, eax
	lea rcx, [rip + c_runtime_data_1bba14]
.Laa5d1:
	cmp ebx, 6
	sete dl
	cmp rax, 6
	sete sil
	test dl, sil
	jne .Laa60b
	movzx edx, byte ptr [rax + rcx]
	cmp edx, ebx
	je .Laa60b
	inc rax
	add r15, 8
	cmp rax, 7
	jne .Laa5d1
	mov edi, 22
	call set_errno_value
	mov r14d, 4294967295
	jmp .Laa63b
.Laa60b:
	mov r12, qword ptr [r15]
	xor r14d, r14d
	cmp r12, 1
	je .Laa63b
	test r12, r12
	jne .Laa62f
	lea rdi, [rip + aExitprocess]
	call find_builtin_windows_function
	mov ecx, 3
	call rax
.Laa62f:
	mov qword ptr [r15], 0
	mov ecx, ebx
	call r12
.Laa63b:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size raise, . - raise
.endif

// Calls the invalid parameter handler or logs the wrong argument.
.ifndef FROM_C__invalid_parameter_noinfo
	.section .text._invalid_parameter_noinfo,"ax",@progbits
	.globl _invalid_parameter_noinfo
	.type _invalid_parameter_noinfo,@function
_invalid_parameter_noinfo:
	push rbp
	mov rbp, rsp
	xor edi, edi
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call call_invalid_parameter_handler
	test al, al
	je .Laa70d
	pop rbp
	ret
.Laa70d:
	lea rdi, [rip + aAWrongArgument]
	xor eax, eax
	pop rbp
	jmp write_log_line_cc1cc
	.size _invalid_parameter_noinfo, . - _invalid_parameter_noinfo
.endif

// Passes the details to the invalid parameter handler or logs them.
.ifndef FROM_C__invalid_parameter
	.section .text._invalid_parameter,"ax",@progbits
	.globl _invalid_parameter
	.type _invalid_parameter,@function
_invalid_parameter:
	push rbp
	mov rbp, rsp
	call call_invalid_parameter_handler
	test al, al
	je .Laa72b
	pop rbp
	ret
.Laa72b:
	lea rdi, [rip + aAWrongArgument]
	xor eax, eax
	pop rbp
	jmp write_log_line_cc1cc
	.size _invalid_parameter, . - _invalid_parameter
.endif

// Reports a wrong argument and does not return.
.ifndef FROM_C__invalid_parameter_noinfo_noreturn
	.section .text._invalid_parameter_noinfo_noreturn,"ax",@progbits
	.globl _invalid_parameter_noinfo_noreturn
	.type _invalid_parameter_noinfo_noreturn,@function
_invalid_parameter_noinfo_noreturn:
	push rbp
	mov rbp, rsp
	xor edi, edi
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	call call_invalid_parameter_handler
	lea rdi, [rip + aAWrongArgument]
	call stop_game_for_mod_failure
	.size _invalid_parameter_noinfo_noreturn, . - _invalid_parameter_noinfo_noreturn
.endif

// Installs the global invalid parameter handler.
.ifndef FROM_C__set_invalid_parameter_handler
	.section .text._set_invalid_parameter_handler,"ax",@progbits
	.globl _set_invalid_parameter_handler
	.type _set_invalid_parameter_handler,@function
_set_invalid_parameter_handler:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + c_runtime_long_3c00b8]
	mov qword ptr [rip + c_runtime_long_3c00b8], rdi
	pop rbp
	ret
	.size _set_invalid_parameter_handler, . - _set_invalid_parameter_handler
.endif

// Returns the global invalid parameter handler.
.ifndef FROM_C__get_invalid_parameter_handler
	.section .text._get_invalid_parameter_handler,"ax",@progbits
	.globl _get_invalid_parameter_handler
	.type _get_invalid_parameter_handler,@function
_get_invalid_parameter_handler:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + c_runtime_long_3c00b8]
	pop rbp
	ret
	.size _get_invalid_parameter_handler, . - _get_invalid_parameter_handler
.endif

// Installs the thread's invalid parameter handler.
.ifndef FROM_C__set_thread_local_invalid_parameter_handler
	.section .text._set_thread_local_invalid_parameter_handler,"ax",@progbits
	.globl _set_thread_local_invalid_parameter_handler
	.type _set_thread_local_invalid_parameter_handler,@function
_set_thread_local_invalid_parameter_handler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea r15, [rip + c_runtime_data_3c00c0]
	mov r14, qword ptr [rax + r15 + 176]
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	mov qword ptr [rax + r15 + 176], rbx
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _set_thread_local_invalid_parameter_handler, . - _set_thread_local_invalid_parameter_handler
.endif

// Logs a failed assert and stops.
.ifndef FROM_C__assert
	.section .text._assert,"ax",@progbits
	.globl _assert
	.type _assert,@function
_assert:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 520
	mov ebx, edx
	mov r14, rsi
	test rdi, rdi
	cmove rdi, rsi
	mov rsi, -1
.Laa800:
	cmp byte ptr [rdi + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Laa800
	lea rdx, [rbp - 336]
	mov ecx, 300
	call copy_utf8_text_bounded
	mov rsi, -1
.Laa823:
	cmp byte ptr [r14 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Laa823
	lea r15, [rbp - 544]
	mov ecx, 200
	mov rdi, r14
	mov rdx, r15
	call copy_utf8_text_bounded
	lea rdi, [rip + aAssertSSU]
	lea rsi, [rbp - 336]
	mov rdx, r15
	mov ecx, ebx
	xor eax, eax
	call write_log_line_cc1cc
	lea rdi, [rip + aAFailedAssert]
	call stop_game_for_mod_failure
	.size _assert, . - _assert
.endif

// Logs a failed assert given as wide text and stops.
.ifndef FROM_C__wassert
	.section .text._wassert,"ax",@progbits
	.globl _wassert
	.type _wassert,@function
_wassert:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 520
	mov ebx, edx
	mov r14, rsi
	test rdi, rdi
	cmove rdi, rsi
	mov rsi, -1
.Laa97a:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Laa97a
	lea rdx, [rbp - 336]
	mov ecx, 300
	call convert_utf16_to_utf8_a7116
	mov rsi, -1
.Laa99e:
	cmp word ptr [r14 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Laa99e
	lea r15, [rbp - 544]
	mov ecx, 200
	mov rdi, r14
	mov rdx, r15
	call convert_utf16_to_utf8_a7116
	lea rdi, [rip + aAssertSSU]
	lea rsi, [rbp - 336]
	mov rdx, r15
	mov ecx, ebx
	xor eax, eax
	call write_log_line_cc1cc
	lea rdi, [rip + aAFailedAssert]
	call stop_game_for_mod_failure
	.size _wassert, . - _wassert
.endif

// Installs a handler for one of seven signals.
.ifndef FROM_C_signal
	.section .text.signal,"ax",@progbits
	.globl signal
	.type signal,@function
signal:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + c_runtime_data_3c4b10]
	xor eax, eax
	lea rdx, [rip + c_runtime_data_1bba14]
.Laa9fc:
	cmp edi, 6
	sete r8b
	cmp rax, 6
	sete r9b
	test r8b, r9b
	jne .Laaa29
	movzx r8d, byte ptr [rax + rdx]
	cmp r8d, edi
	je .Laaa29
	inc rax
	add rcx, 8
	cmp rax, 7
	jne .Laa9fc
	jmp .Laaa33
.Laaa29:
	lea rax, [rsi - 3]
	cmp rax, 1
	ja .Laaa46
.Laaa33:
	mov edi, 22
	call set_errno_value
	mov rax, -1
.Laaa44:
	pop rbp
	ret
.Laaa46:
	mov rax, qword ptr [rcx]
	cmp rsi, 2
	je .Laaa44
	mov qword ptr [rcx], rsi
	jmp .Laaa44
	.size signal, . - signal
.endif

// Changes the abort flags under a mask and returns the old ones.
.ifndef FROM_C__set_abort_behavior
	.section .text._set_abort_behavior,"ax",@progbits
	.globl _set_abort_behavior
	.type _set_abort_behavior,@function
_set_abort_behavior:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + c_runtime_int_1efac8]
	xor edi, eax
	and edi, esi
	xor edi, eax
	mov dword ptr [rip + c_runtime_int_1efac8], edi
	pop rbp
	ret
	.size _set_abort_behavior, . - _set_abort_behavior
.endif

// Unsure: returns the start of the thread's runtime data.
.ifndef FROM_C_get_thread_errno_record
	.section .text.get_thread_errno_record,"ax",@progbits
	.globl get_thread_errno_record
	.type get_thread_errno_record,@function
get_thread_errno_record:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rcx, rax, 592
	lea rax, [rip + c_runtime_data_3c00c0]
	add rax, rcx
	pop rbp
	ret
	.size get_thread_errno_record, . - get_thread_errno_record
.endif

// Returns the pointer to the thread's OS error number.
.ifndef FROM_C___doserrno
	.section .text.__doserrno,"ax",@progbits
	.globl __doserrno
	.type __doserrno,@function
__doserrno:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	add rax, rcx
	add rax, 4
	pop rbp
	ret
	.size __doserrno, . - __doserrno
.endif

// Checks the pointer and reads errno.
.ifndef FROM_C__get_errno
	.section .text._get_errno,"ax",@progbits
	.globl _get_errno
	.type _get_errno,@function
_get_errno:
	test rdi, rdi
	.byte 0x74,0x36
	.size _get_errno, . - _get_errno
.endif

// Writes errno to the given place.
.ifndef FROM_C_store_errno_value
	.section .text.store_errno_value,"ax",@progbits
	.globl store_errno_value
	.type store_errno_value,@function
store_errno_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov eax, dword ptr [rax + rcx]
	mov dword ptr [rbx], eax
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_aaafb
inside_aaafb:
	mov eax, 22
	ret
	.size store_errno_value, . - store_errno_value
.endif

// Sets errno.
.ifndef FROM_C__set_errno
	.section .text._set_errno,"ax",@progbits
	.globl _set_errno
	.type _set_errno,@function
_set_errno:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], ebx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _set_errno, . - _set_errno
.endif

// Checks the pointer and reads the OS error number.
.ifndef FROM_C__get_doserrno
	.section .text._get_doserrno,"ax",@progbits
	.globl _get_doserrno
	.type _get_doserrno,@function
_get_doserrno:
	test rdi, rdi
	.byte 0x74,0x37
	.size _get_doserrno, . - _get_doserrno
.endif

// Writes the OS error number to the given place.
.ifndef FROM_C_store_doserrno_value
	.section .text.store_doserrno_value,"ax",@progbits
	.globl store_doserrno_value
	.type store_doserrno_value,@function
store_doserrno_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov eax, dword ptr [rax + rcx + 4]
	mov dword ptr [rbx], eax
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_aab70
inside_aab70:
	mov eax, 22
	ret
	.size store_doserrno_value, . - store_doserrno_value
.endif

// Sets the OS error number.
.ifndef FROM_C__set_doserrno
	.section .text._set_doserrno,"ax",@progbits
	.globl _set_doserrno
	.type _set_doserrno,@function
_set_doserrno:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx + 4], ebx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _set_doserrno, . - _set_doserrno
.endif

// Returns the text for an error number.
.ifndef FROM_C_strerror
	.section .text.strerror,"ax",@progbits
	.globl strerror
	.type strerror,@function
strerror:
	push rbp
	mov rbp, rsp
	cmp edi, 43
	mov eax, 15
	cmovb eax, edi
	lea rcx, [rip + c_runtime_pointer_1ef970]
	mov rax, qword ptr [rcx + 8*rax]
	pop rbp
	ret
	.size strerror, . - strerror
.endif

// Returns the wide text for an error number.
.ifndef FROM_C__wcserror
	.section .text._wcserror,"ax",@progbits
	.globl _wcserror
	.type _wcserror,@function
_wcserror:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp edi, 43
	mov eax, 15
	cmovb eax, edi
	lea rcx, [rip + c_runtime_pointer_1ef970]
	mov rbx, qword ptr [rcx + 8*rax]
	mov rdi, rbx
	call strlen
	lea r14, [rip + c_runtime_data_3c4b60]
	mov ecx, 64
	mov rdi, rbx
	mov rsi, rax
	mov rdx, r14
	call convert_utf8_to_utf16_a81b7
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	ret
	.size _wcserror, . - _wcserror
.endif

// Copies the text of an error number into a buffer.
.ifndef FROM_C_strerror_s
	.section .text.strerror_s,"ax",@progbits
	.globl strerror_s
	.type strerror_s,@function
strerror_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Laac5a
	mov rbx, rsi
	test rsi, rsi
	je .Laac5a
	mov r14, rdi
	cmp edx, 43
	mov eax, 15
	cmovb eax, edx
	lea rcx, [rip + c_runtime_pointer_1ef970]
	mov r15, qword ptr [rcx + 8*rax]
	mov rdi, r15
	call strlen
	mov rdi, r15
	mov rsi, rax
	mov rdx, r14
	mov rcx, rbx
	call copy_utf8_text_bounded
	xor ebx, ebx
	jmp .Laac69
.Laac5a:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Laac69:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size strerror_s, . - strerror_s
.endif

// Copies the wide text of an error number into a buffer.
.ifndef FROM_C__wcserror_s
	.section .text._wcserror_s,"ax",@progbits
	.globl _wcserror_s
	.type _wcserror_s,@function
_wcserror_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Laacc3
	mov rbx, rsi
	test rsi, rsi
	je .Laacc3
	mov r14, rdi
	cmp edx, 43
	mov eax, 15
	cmovb eax, edx
	lea rcx, [rip + c_runtime_pointer_1ef970]
	mov r15, qword ptr [rcx + 8*rax]
	mov rdi, r15
	call strlen
	mov rdi, r15
	mov rsi, rax
	mov rdx, r14
	mov rcx, rbx
	call convert_utf8_to_utf16_a81b7
	xor ebx, ebx
	jmp .Laacd2
.Laacc3:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Laacd2:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _wcserror_s, . - _wcserror_s
.endif

// Prints a prefix and the text of errno to standard error.
.ifndef FROM_C_perror
	.section .text.perror,"ax",@progbits
	.globl perror
	.type perror,@function
perror:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 328
	mov rbx, rdi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov r15d, dword ptr [rax + rcx]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 32], 0
	lea r8, [rip + data_15b0c2]
	test rbx, rbx
	je .Laad8f
	cmp byte ptr [rbx], 0
	je .Laad8f
	mov rsi, -1
.Laad57:
	cmp byte ptr [rbx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Laad57
	lea r14, [rbp - 144]
	mov ecx, 120
	mov rdi, rbx
	mov rdx, r14
	call copy_utf8_text_bounded
	cmp byte ptr [r14], 0
	lea rax, [rip + data_15b0c2]
	lea r8, [rip + text_168893]
	cmove r8, rax
.Laad8f:
	cmp r15d, 43
	mov eax, 15
	cmovb eax, r15d
	lea rcx, [rip + c_runtime_pointer_1ef970]
	mov r9, qword ptr [rcx + 8*rax]
	lea rdx, [rip + aSSS_2]
	lea rbx, [rbp - 352]
	lea rcx, [rbp - 144]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	movsxd rdx, eax
	mov edi, 2
	mov rsi, rbx
	call write_console_bytes
	add rsp, 328
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size perror, . - perror
.endif

// Prints a wide prefix and the text of errno to standard error.
.ifndef FROM_C__wperror
	.section .text._wperror,"ax",@progbits
	.globl _wperror
	.type _wperror,@function
_wperror:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 328
	mov rbx, rdi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov r15d, dword ptr [rax + rcx]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 32], 0
	lea r8, [rip + data_15b0c2]
	test rbx, rbx
	je .Laae9b
	cmp word ptr [rbx], 0
	je .Laae9b
	mov rsi, -1
.Laae62:
	cmp word ptr [rbx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Laae62
	lea r14, [rbp - 144]
	mov ecx, 120
	mov rdi, rbx
	mov rdx, r14
	call convert_utf16_to_utf8_a7116
	cmp byte ptr [r14], 0
	lea rax, [rip + data_15b0c2]
	lea r8, [rip + text_168893]
	cmove r8, rax
.Laae9b:
	cmp r15d, 43
	mov eax, 15
	cmovb eax, r15d
	lea rcx, [rip + c_runtime_pointer_1ef970]
	mov r9, qword ptr [rcx + 8*rax]
	lea rdx, [rip + aSSS_2]
	lea rbx, [rbp - 352]
	lea rcx, [rbp - 144]
	mov esi, 200
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	movsxd rdx, eax
	mov edi, 2
	mov rsi, rbx
	call write_console_bytes
	add rsp, 328
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _wperror, . - _wperror
.endif

// Returns a prefixed error message in a static buffer.
.ifndef FROM_C__strerror
	.section .text._strerror,"ax",@progbits
	.globl _strerror
	.type _strerror,@function
_strerror:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rdx, rdi
	lea rbx, [rip + c_runtime_data_3c4be0]
	mov esi, 200
	mov rdi, rbx
	call _strerror_s
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _strerror, . - _strerror
.endif

// Builds a prefixed error message in a buffer.
.ifndef FROM_C__strerror_s
	.section .text._strerror_s,"ax",@progbits
	.globl _strerror_s
	.type _strerror_s,@function
_strerror_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	test rdi, rdi
	je .Lab03a
	mov rbx, rsi
	test rsi, rsi
	je .Lab03a
	mov r14, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	mov qword ptr [rbp - 48], 0
	lea r15, [rip + data_15b0c2]
	test rdx, rdx
	je .Laafc5
	cmp byte ptr [rdx], 0
	je .Laafc5
	mov rsi, -1
.Laaf8d:
	cmp byte ptr [rdx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Laaf8d
	lea r15, [rbp - 160]
	mov ecx, 120
	mov rdi, rdx
	mov rdx, r15
	call copy_utf8_text_bounded
	cmp byte ptr [r15], 0
	lea rax, [rip + data_15b0c2]
	lea r15, [rip + text_168893]
	cmove r15, rax
.Laafc5:
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov eax, dword ptr [rax + rcx]
	cmp eax, 43
	mov ecx, 15
	cmovb ecx, eax
	lea rax, [rip + c_runtime_pointer_1ef970]
	mov r9, qword ptr [rax + 8*rcx]
	lea rdx, [rip + aSSS_2]
	xor r12d, r12d
	lea r13, [rbp - 368]
	lea rcx, [rbp - 160]
	mov esi, 200
	mov rdi, r13
	mov r8, r15
	xor eax, eax
	call measure_text_length_import
	movsxd rsi, eax
	mov rdi, r13
	mov rdx, r14
	mov rcx, rbx
	call copy_utf8_text_bounded
	jmp .Lab04a
.Lab03a:
	mov r12d, 22
	mov edi, 22
	call set_errno_value
.Lab04a:
	mov eax, r12d
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size _strerror_s, . - _strerror_s
.endif

// Returns a prefixed wide error message in a static buffer.
.ifndef FROM_C___wcserror
	.section .text.__wcserror,"ax",@progbits
	.globl __wcserror
	.type __wcserror,@function
__wcserror:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rdx, rdi
	lea rbx, [rip + c_runtime_data_3c4cb0]
	mov esi, 200
	mov rdi, rbx
	call __wcserror_s
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size __wcserror, . - __wcserror
.endif

// Builds a prefixed wide error message in a buffer.
.ifndef FROM_C___wcserror_s
	.section .text.__wcserror_s,"ax",@progbits
	.globl __wcserror_s
	.type __wcserror_s,@function
__wcserror_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	test rdi, rdi
	je .Lab1a6
	mov rbx, rsi
	test rsi, rsi
	je .Lab1a6
	mov r14, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	mov qword ptr [rbp - 48], 0
	lea r15, [rip + data_15b0c2]
	test rdx, rdx
	je .Lab131
	cmp word ptr [rdx], 0
	je .Lab131
	mov rsi, -1
.Lab0f8:
	cmp word ptr [rdx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lab0f8
	lea r15, [rbp - 160]
	mov ecx, 120
	mov rdi, rdx
	mov rdx, r15
	call convert_utf16_to_utf8_a7116
	cmp byte ptr [r15], 0
	lea rax, [rip + data_15b0c2]
	lea r15, [rip + text_168893]
	cmove r15, rax
.Lab131:
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov eax, dword ptr [rax + rcx]
	cmp eax, 43
	mov ecx, 15
	cmovb ecx, eax
	lea rax, [rip + c_runtime_pointer_1ef970]
	mov r9, qword ptr [rax + 8*rcx]
	lea rdx, [rip + aSSS_2]
	xor r12d, r12d
	lea r13, [rbp - 368]
	lea rcx, [rbp - 160]
	mov esi, 200
	mov rdi, r13
	mov r8, r15
	xor eax, eax
	call measure_text_length_import
	movsxd rsi, eax
	mov rdi, r13
	mov rdx, r14
	mov rcx, rbx
	call convert_utf8_to_utf16_a81b7
	jmp .Lab1b6
.Lab1a6:
	mov r12d, 22
	mov edi, 22
	call set_errno_value
.Lab1b6:
	mov eax, r12d
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size __wcserror_s, . - __wcserror_s
.endif

// Returns the table of error texts.
.ifndef FROM_C___sys_errlist
	.section .text.__sys_errlist,"ax",@progbits
	.globl __sys_errlist
	.type __sys_errlist,@function
__sys_errlist:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1ef970]
	pop rbp
	ret
	.size __sys_errlist, . - __sys_errlist
.endif

// Returns the pointer to the number of error texts.
.ifndef FROM_C___sys_nerr
	.section .text.__sys_nerr,"ax",@progbits
	.globl __sys_nerr
	.type __sys_nerr,@function
__sys_nerr:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_data_1ef960]
	pop rbp
	ret
	.size __sys_nerr, . - __sys_nerr
.endif

// Unsure: returns a pointer at offset 160 of the thread's runtime data.
.ifndef FROM_C_get_thread_data_slot_a
	.section .text.get_thread_data_slot_a,"ax",@progbits
	.globl get_thread_data_slot_a
	.type get_thread_data_slot_a,@function
get_thread_data_slot_a:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	add rax, rcx
	add rax, 160
	pop rbp
	ret
	.size get_thread_data_slot_a, . - get_thread_data_slot_a
.endif

// Unsure: returns a pointer at offset 168 of the thread's runtime data.
.ifndef FROM_C_get_thread_data_slot_b
	.section .text.get_thread_data_slot_b,"ax",@progbits
	.globl get_thread_data_slot_b
	.type get_thread_data_slot_b,@function
get_thread_data_slot_b:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	add rax, rcx
	add rax, 168
	pop rbp
	ret
	.size get_thread_data_slot_b, . - get_thread_data_slot_b
.endif

// Allocates a zeroed array with an overflow check.
.ifndef FROM_C_calloc_ab241
	.section .text.calloc_ab241,"ax",@progbits
	.globl calloc_ab241
	.type calloc_ab241,@function
calloc_ab241:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, rdi
	mul rsi
	jno .Lab27e
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], 12
	xor r14d, r14d
	jmp .Lab2ab
.Lab27e:
	mov rbx, rax
	xor r14d, r14d
	mov esi, 16
	mov rdi, rax
	xor edx, edx
	call _aligned_offset_malloc_core
	test rax, rax
	je .Lab2ab
	mov r15, rax
	mov rdi, rax
	xor esi, esi
	mov rdx, rbx
	call memset
	mov r14, r15
.Lab2ab:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size calloc_ab241, . - calloc_ab241
.endif

// Resizes a block with 16 byte alignment.
.ifndef FROM_C__realloc_base
	.section .text._realloc_base,"ax",@progbits
	.globl _realloc_base
	.type _realloc_base,@function
_realloc_base:
	push rbp
	mov rbp, rsp
	mov edx, 16
	xor ecx, ecx
	pop rbp
	jmp _aligned_offset_realloc_core
	.size _realloc_base, . - _realloc_base
.endif

// Resizes an array and zeroes the new part.
.ifndef FROM_C__recalloc
	.section .text._recalloc,"ax",@progbits
	.globl _recalloc
	.type _recalloc,@function
_recalloc:
	push rbp
	mov rbp, rsp
	mov ecx, 16
	xor r8d, r8d
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_ab2dc
inside_ab2dc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, rsi
	mul rdx
	jno .Lab319
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], 12
	xor r14d, r14d
	jmp .Lab355
.Lab319:
	mov rbx, rax
	test rdi, rdi
	je .Lab327
	mov r15, qword ptr [rdi - 16]
	jmp .Lab32a
.Lab327:
	xor r15d, r15d
.Lab32a:
	mov rsi, rbx
	mov rdx, rcx
	mov rcx, r8
	call _aligned_offset_realloc_core
	mov r14, rax
	test rax, rax
	je .Lab355
	sub rbx, r15
	jbe .Lab355
	mov rdi, r14
	add rdi, r15
	xor esi, esi
	mov rdx, rbx
	call memset
.Lab355:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _recalloc, . - _recalloc
.endif

// Returns the size of a block.
.ifndef FROM_C__msize
	.section .text._msize,"ax",@progbits
	.globl _msize
	.type _msize,@function
_msize:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Lab372
	mov rax, qword ptr [rdi - 16]
	jmp .Lab379
.Lab372:
	mov rax, -1
.Lab379:
	pop rbp
	ret
	.size _msize, . - _msize
.endif

// Returns the block if it is already large enough.
.ifndef FROM_C__expand
	.section .text._expand,"ax",@progbits
	.globl _expand
	.type _expand,@function
_expand:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .Lab38e
	cmp qword ptr [rdi - 16], rsi
	cmovae rax, rdi
.Lab38e:
	pop rbp
	ret
	.size _expand, . - _expand
.endif

// Allocates an aligned block.
.ifndef FROM_C__aligned_malloc
	.section .text._aligned_malloc,"ax",@progbits
	.globl _aligned_malloc
	.type _aligned_malloc,@function
_aligned_malloc:
	push rbp
	mov rbp, rsp
	xor edx, edx
	pop rbp
	jmp _aligned_offset_malloc_core
	.size _aligned_malloc, . - _aligned_malloc
.endif

// Resizes an aligned block.
.ifndef FROM_C__aligned_realloc
	.section .text._aligned_realloc,"ax",@progbits
	.globl _aligned_realloc
	.type _aligned_realloc,@function
_aligned_realloc:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
	pop rbp
	jmp _aligned_offset_realloc_core
	.size _aligned_realloc, . - _aligned_realloc
.endif

// Frees an aligned block.
.ifndef FROM_C__aligned_free
	.section .text._aligned_free,"ax",@progbits
	.globl _aligned_free
	.type _aligned_free,@function
_aligned_free:
	push rbp
	mov rbp, rsp
	xor r8d, r8d
	pop rbp
	jmp inside_ab2dc
	.size _aligned_free, . - _aligned_free
.endif

// Allocates an aligned block with an offset.
.ifndef FROM_C__aligned_offset_malloc
	.section .text._aligned_offset_malloc,"ax",@progbits
	.globl _aligned_offset_malloc
	.type _aligned_offset_malloc,@function
_aligned_offset_malloc:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp _aligned_offset_malloc_core
	.size _aligned_offset_malloc, . - _aligned_offset_malloc
.endif

// Resizes an aligned block with an offset.
.ifndef FROM_C__aligned_offset_realloc
	.section .text._aligned_offset_realloc,"ax",@progbits
	.globl _aligned_offset_realloc
	.type _aligned_offset_realloc,@function
_aligned_offset_realloc:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp _aligned_offset_realloc_core
	.size _aligned_offset_realloc, . - _aligned_offset_realloc
.endif

// Unsure: second small routine like the aligned free.
.ifndef FROM_C__aligned_free_alias
	.section .text._aligned_free_alias,"ax",@progbits
	.globl _aligned_free_alias
	.type _aligned_free_alias,@function
_aligned_free_alias:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp inside_ab2dc
	.size _aligned_free_alias, . - _aligned_free_alias
.endif

// Reports that the heap is fine.
.ifndef FROM_C__heapchk
	.section .text._heapchk,"ax",@progbits
	.globl _heapchk
	.type _heapchk,@function
_heapchk:
	push rbp
	mov rbp, rsp
	mov eax, 4294967294
	pop rbp
	ret
	.size _heapchk, . - _heapchk
.endif

// Reports the end of the heap.
.ifndef FROM_C__heapwalk
	.section .text._heapwalk,"ax",@progbits
	.globl _heapwalk
	.type _heapwalk,@function
_heapwalk:
	push rbp
	mov rbp, rsp
	mov eax, 4294967291
	pop rbp
	ret
	.size _heapwalk, . - _heapwalk
.endif

// Unsure: heap routine that returns 1.
.ifndef FROM_C__heapmin
	.section .text._heapmin,"ax",@progbits
	.globl _heapmin
	.type _heapmin,@function
_heapmin:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size _heapmin, . - _heapmin
.endif

// Returns the process heap.
.ifndef FROM_C__get_heap_handle
	.section .text._get_heap_handle,"ax",@progbits
	.globl _get_heap_handle
	.type _get_heap_handle,@function
_get_heap_handle:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rdi, [rip + aGetprocessheap]
	call find_builtin_windows_function
	call rax
	add rsp, 32
	pop rbp
	ret
	.size _get_heap_handle, . - _get_heap_handle
.endif

// Sets the new mode and returns the old one.
.ifndef FROM_C__set_new_mode
	.section .text._set_new_mode,"ax",@progbits
	.globl _set_new_mode
	.type _set_new_mode,@function
_set_new_mode:
	cmp edi, 1
	.byte 0x77,0x0d
	mov eax, dword ptr [rip + c_runtime_int_3c4ac0]
	mov dword ptr [rip + c_runtime_int_3c4ac0], edi
	ret
	.size _set_new_mode, . - _set_new_mode
.endif

// Returns minus one for a wrong new mode.
.ifndef FROM_C_refuse_bad_new_mode
	.section .text.refuse_bad_new_mode,"ax",@progbits
	.globl refuse_bad_new_mode
	.type refuse_bad_new_mode,@function
refuse_bad_new_mode:
	push rbp
	mov rbp, rsp
	mov edi, 22
	call set_errno_value
	mov eax, 4294967295
	pop rbp
	ret
	.size refuse_bad_new_mode, . - refuse_bad_new_mode
.endif

// Returns the new mode.
.ifndef FROM_C__query_new_mode
	.section .text._query_new_mode,"ax",@progbits
	.globl _query_new_mode
	.type _query_new_mode,@function
_query_new_mode:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + c_runtime_int_3c4ac0]
	pop rbp
	ret
	.size _query_new_mode, . - _query_new_mode
.endif

// Installs the new handler.
.ifndef FROM_C__set_new_handler
	.section .text._set_new_handler,"ax",@progbits
	.globl _set_new_handler
	.type _set_new_handler,@function
_set_new_handler:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + c_runtime_long_3c4ac8]
	mov qword ptr [rip + c_runtime_long_3c4ac8], rdi
	pop rbp
	ret
	.size _set_new_handler, . - _set_new_handler
.endif

// Returns the new handler.
.ifndef FROM_C__query_new_handler
	.section .text._query_new_handler,"ax",@progbits
	.globl _query_new_handler
	.type _query_new_handler,@function
_query_new_handler:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + c_runtime_long_3c4ac8]
	pop rbp
	ret
	.size _query_new_handler, . - _query_new_handler
.endif

// Creates a thread with CreateThread and sets errno on failure.
.ifndef FROM_C__beginthreadex
	.section .text._beginthreadex,"ax",@progbits
	.globl _beginthreadex
	.type _beginthreadex,@function
_beginthreadex:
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
	mov qword ptr [rbp - 48], rcx
	mov r12, rdx
	mov r13d, esi
	mov r15, rdi
	lea rdi, [rip + aCreatethread]
	call find_builtin_windows_function
	mov edx, r13d
	mov qword ptr [rsp + 40], rbx
	mov dword ptr [rsp + 32], r14d
	mov rcx, r15
	mov r8, r12
	mov r9, qword ptr [rbp - 48]
	call rax
	mov rbx, rax
	test rax, rax
	jne .Lab4db
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], 11
.Lab4db:
	mov rax, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size _beginthreadex, . - _beginthreadex
.endif

// Starts a thread through a wrapper that receives function and argument.
.ifndef FROM_C__beginthread
	.section .text._beginthread,"ax",@progbits
	.globl _beginthread
	.type _beginthread,@function
_beginthread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, rdx
	mov r15d, esi
	mov r13, rdi
	mov edi, 24
	mov esi, 16
	xor edx, edx
	call _aligned_offset_malloc_core
	mov rbx, -1
	test rax, rax
	je .Lab564
	mov r14, rax
	mov qword ptr [rax], r13
	mov qword ptr [rax + 8], r12
	mov qword ptr [rax + 16], 0
	lea rdx, [rip + run_beginthread_entry]
	xor edi, edi
	mov esi, r15d
	mov rcx, rax
	xor r8d, r8d
	xor r9d, r9d
	call _beginthreadex
	test rax, rax
	je .Lab55b
	mov qword ptr [r14 + 16], rax
	mov rbx, rax
	jmp .Lab564
.Lab55b:
	mov rdi, qword ptr [r14 - 8]
	call free
.Lab564:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size _beginthread, . - _beginthread
.endif

// Closes the thread handle and calls the thread function.
.ifndef FROM_C_run_beginthread_entry
	.section .text.run_beginthread_entry,"ax",@progbits
	.globl run_beginthread_entry
	.type run_beginthread_entry,@function
run_beginthread_entry:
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
	mov rdi, qword ptr [rcx - 8]
	mov r15, qword ptr [rcx]
	mov rbx, qword ptr [rcx + 8]
	mov r14, qword ptr [rcx + 16]
	call free
	lea rdi, [rip + aClosehandle]
	call find_builtin_windows_function
	mov rcx, r14
	call rax
	mov rcx, rbx
	call r15
	xor eax, eax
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
	.size run_beginthread_entry, . - run_beginthread_entry
.endif

// Ends the thread with an exit code.
.ifndef FROM_C__endthreadex
	.section .text._endthreadex,"ax",@progbits
	.globl _endthreadex
	.type _endthreadex,@function
_endthreadex:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	lea rdi, [rip + aExitthread]
	call find_builtin_windows_function
	mov ecx, ebx
	call rax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size _endthreadex, . - _endthreadex
.endif

// Ends the thread with code zero.
.ifndef FROM_C__endthread
	.section .text._endthread,"ax",@progbits
	.globl _endthread
	.type _endthread,@function
_endthread:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rdi, [rip + aExitthread]
	call find_builtin_windows_function
	xor ecx, ecx
	call rax
	add rsp, 32
	pop rbp
	ret
	.size _endthread, . - _endthread
.endif

// Sleeps for the given time.
.ifndef FROM_C__sleep
	.section .text._sleep,"ax",@progbits
	.globl _sleep
	.type _sleep,@function
_sleep:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	lea rdi, [rip + aSleep]
	call find_builtin_windows_function
	mov ecx, ebx
	call rax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size _sleep, . - _sleep
.endif

// Sets the thread's random seed.
.ifndef FROM_C_srand
	.section .text.srand,"ax",@progbits
	.globl srand
	.type srand,@function
srand:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	dec ebx
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx + 156], ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size srand, . - srand
.endif

// Returns the next pseudo random number.
.ifndef FROM_C_rand
	.section .text.rand,"ax",@progbits
	.globl rand
	.type rand,@function
rand:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea r14, [rip + c_runtime_data_3c00c0]
	imul r15d, dword ptr [rax + r14 + 156], 214013
	lea ebx, [r15 + 2745024]
	add r15d, 2745023
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	mov dword ptr [rax + r14 + 156], r15d
	shr ebx, 16
	and ebx, 32767
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size rand, . - rand
.endif

// Fills a value with system random bytes through ProcessPrng.
.ifndef FROM_C_rand_s
	.section .text.rand_s,"ax",@progbits
	.globl rand_s
	.type rand_s,@function
rand_s:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3c4e48], 0
	je .Lab799
.Lab76a:
	test rbx, rbx
	je .Lab781
	mov edx, 4
	mov rcx, rbx
	call qword ptr [rip + c_runtime_long_3c4e40]
	xor ebx, ebx
	jmp .Lab790
.Lab781:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Lab790:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop rbp
	ret
.Lab799:
	lea rdi, [rip + aProcessprng]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3c4e40], rax
	mov byte ptr [rip + c_runtime_byte_3c4e48], 1
	jmp .Lab76a
	.size rand_s, . - rand_s
.endif

// Returns the pointer to argc.
.ifndef FROM_C___p___argc
	.section .text.__p___argc,"ax",@progbits
	.globl __p___argc
	.type __p___argc,@function
__p___argc:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_int_1ef910]
	pop rbp
	ret
	.size __p___argc, . - __p___argc
.endif

// Returns the pointer to argv.
.ifndef FROM_C___p___argv
	.section .text.__p___argv,"ax",@progbits
	.globl __p___argv
	.type __p___argv,@function
__p___argv:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1ef918]
	pop rbp
	ret
	.size __p___argv, . - __p___argv
.endif

// Returns the pointer to the wide argv.
.ifndef FROM_C___p___wargv
	.section .text.__p___wargv,"ax",@progbits
	.globl __p___wargv
	.type __p___wargv,@function
__p___wargv:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1ef920]
	pop rbp
	ret
	.size __p___wargv, . - __p___wargv
.endif

// Returns the pointer to the environment array.
.ifndef FROM_C___p__environ
	.section .text.__p__environ,"ax",@progbits
	.globl __p__environ
	.type __p__environ,@function
__p__environ:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1ef928]
	pop rbp
	ret
	.size __p__environ, . - __p__environ
.endif

// Returns the pointer to the wide environment array.
.ifndef FROM_C___p__wenviron
	.section .text.__p__wenviron,"ax",@progbits
	.globl __p__wenviron
	.type __p__wenviron,@function
__p__wenviron:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1ef930]
	pop rbp
	ret
	.size __p__wenviron, . - __p__wenviron
.endif

// Unsure: returns the pointer to a runtime mode variable.
.ifndef FROM_C___p__commode
	.section .text.__p__commode,"ax",@progbits
	.globl __p__commode
	.type __p__commode,@function
__p__commode:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_data_3c4ad0]
	pop rbp
	ret
	.size __p__commode, . - __p__commode
.endif

// Returns the text game.exe as the narrow command line.
.ifndef FROM_C__get_narrow_winmain_command_line
	.section .text._get_narrow_winmain_command_line,"ax",@progbits
	.globl _get_narrow_winmain_command_line
	.type _get_narrow_winmain_command_line,@function
_get_narrow_winmain_command_line:
	push rbp
	mov rbp, rsp
	lea rax, [rip + aGameExe_0]
	pop rbp
	ret
	.size _get_narrow_winmain_command_line, . - _get_narrow_winmain_command_line
.endif

// Returns the text game.exe as the wide command line.
.ifndef FROM_C__get_wide_winmain_command_line
	.section .text._get_wide_winmain_command_line,"ax",@progbits
	.globl _get_wide_winmain_command_line
	.type _get_wide_winmain_command_line,@function
_get_wide_winmain_command_line:
	push rbp
	mov rbp, rsp
	lea rax, [rip + aGameExe_1]
	pop rbp
	ret
	.size _get_wide_winmain_command_line, . - _get_wide_winmain_command_line
.endif

// Returns argc, argv and the narrow environment.
.ifndef FROM_C___getmainargs
	.section .text.__getmainargs,"ax",@progbits
	.globl __getmainargs
	.type __getmainargs,@function
__getmainargs:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdx
	mov eax, dword ptr [rip + c_runtime_int_1ef910]
	mov dword ptr [rdi], eax
	lea rax, [rip + c_runtime_pointer_1efb00]
	mov qword ptr [rsi], rax
	lea rdi, [rip + aGetInitialNarr]
	call find_builtin_windows_function
	call rax
	mov qword ptr [rbx], rax
	xor eax, eax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size __getmainargs, . - __getmainargs
.endif

// Returns argc, argv and the wide environment.
.ifndef FROM_C___wgetmainargs
	.section .text.__wgetmainargs,"ax",@progbits
	.globl __wgetmainargs
	.type __wgetmainargs,@function
__wgetmainargs:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdx
	mov eax, dword ptr [rip + c_runtime_int_1ef910]
	mov dword ptr [rdi], eax
	lea rax, [rip + c_runtime_pointer_1efb10]
	mov qword ptr [rsi], rax
	lea rdi, [rip + aGetInitialWide]
	call find_builtin_windows_function
	call rax
	mov qword ptr [rbx], rax
	xor eax, eax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size __wgetmainargs, . - __wgetmainargs
.endif

// Unsure: writes null through the output pointer and returns zero.
.ifndef FROM_C_return_cleared_pointer_value
	.section .text.return_cleared_pointer_value,"ax",@progbits
	.globl return_cleared_pointer_value
	.type return_cleared_pointer_value,@function
return_cleared_pointer_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	xorps xmm0, xmm0
	lea r14, [rbp - 32]
	movaps xmmword ptr [r14], xmm0
	mov rdi, r14
	xor esi, esi
	call snprintf_import
	imul rcx, qword ptr [r14], 1000000
	mov eax, dword ptr [r14 + 8]
	add rax, rcx
	movabs rcx, 4835703278458516699
	imul rcx
	mov rax, rdx
	mov rcx, rdx
	shr rcx, 63
	sar rax, 18
	add rax, rcx
	test rbx, rbx
	je .Lab8e4
	mov qword ptr [rbx], rax
.Lab8e4:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size return_cleared_pointer_value, . - return_cleared_pointer_value
.endif

// Unsure: writes zero through the output pointer and returns zero.
.ifndef FROM_C_return_cleared_integer_value
	.section .text.return_cleared_integer_value,"ax",@progbits
	.globl return_cleared_integer_value
	.type return_cleared_integer_value,@function
return_cleared_integer_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	xorps xmm0, xmm0
	lea r14, [rbp - 32]
	movaps xmmword ptr [r14], xmm0
	mov rdi, r14
	xor esi, esi
	call snprintf_import
	imul rcx, qword ptr [r14], 1000000
	mov eax, dword ptr [r14 + 8]
	add rax, rcx
	movabs rcx, 4835703278458516699
	imul rcx
	mov rax, rdx
	mov rcx, rdx
	shr rcx, 63
	shr rax, 18
	add eax, ecx
	test rbx, rbx
	je .Lab942
	mov dword ptr [rbx], eax
.Lab942:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size return_cleared_integer_value, . - return_cleared_integer_value
.endif

// Returns the time since the first call.
.ifndef FROM_C_clock
	.section .text.clock,"ax",@progbits
	.globl clock
	.type clock,@function
clock:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + c_runtime_byte_3c4e50], 0
	je .Lab965
.Lab958:
	call get_mod_tick_count
	sub eax, dword ptr [rip + c_runtime_int_3c4e4c]
	pop rbp
	ret
.Lab965:
	call get_mod_tick_count
	mov dword ptr [rip + c_runtime_int_3c4e4c], eax
	mov byte ptr [rip + c_runtime_byte_3c4e50], 1
	jmp .Lab958
	.size clock, . - clock
.endif

// Returns the difference of two times as a double.
.ifndef FROM_C_difftime
	.section .text.difftime,"ax",@progbits
	.globl difftime
	.type difftime,@function
difftime:
	push rbp
	mov rbp, rsp
	sub rdi, rsi
	cvtsi2sd xmm0, rdi
	pop rbp
	ret
	.size difftime, . - difftime
.endif

// Returns the difference of two 32-bit times as a double.
.ifndef FROM_C__difftime32
	.section .text._difftime32,"ax",@progbits
	.globl _difftime32
	.type _difftime32,@function
_difftime32:
	push rbp
	mov rbp, rsp
	sub edi, esi
	cvtsi2sd xmm0, edi
	pop rbp
	ret
	.size _difftime32, . - _difftime32
.endif

// Converts a 64-bit time into a time record.
.ifndef FROM_C__gmtime64_s
	.section .text._gmtime64_s,"ax",@progbits
	.globl _gmtime64_s
	.type _gmtime64_s,@function
_gmtime64_s:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	test rdi, rdi
	je .Lab9d5
	test rsi, rsi
	je .Lab9d5
	mov rbx, rdi
	mov rsi, qword ptr [rsi]
	lea r14, [rbp - 52]
	mov rdi, r14
	call convert_seconds_to_calendar
	mov eax, dword ptr [r14 + 32]
	mov dword ptr [rbx + 32], eax
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 16]
	movups xmmword ptr [rbx + 16], xmm1
	movups xmmword ptr [rbx], xmm0
	xor ebx, ebx
	jmp .Lab9e4
.Lab9d5:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Lab9e4:
	mov eax, ebx
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size _gmtime64_s, . - _gmtime64_s
.endif

// Splits seconds since 1970 into date and time fields.
.ifndef FROM_C_convert_seconds_to_calendar
	.section .text.convert_seconds_to_calendar,"ax",@progbits
	.globl convert_seconds_to_calendar
	.type convert_seconds_to_calendar,@function
convert_seconds_to_calendar:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	movabs rcx, 1749024623285053783
	mov rax, rsi
	imul rcx
	mov rcx, rdx
	mov r8, rdi
	mov rax, rdx
	shr rax, 63
	sar rcx, 13
	add rcx, rax
	imul rax, rcx, 86400
	sub rsi, rax
	lea ebx, [rsi + 86400]
	test esi, esi
	cmovns ebx, esi
	sar rsi, 31
	lea rax, [rsi + rcx]
	mov qword ptr [rbp - 64], rax
	lea rdi, [rsi + rcx]
	add rdi, 719468
	cmp rax, -719468
	lea rax, [rsi + rcx + 573372]
	cmovge rax, rdi
	movabs rdx, 4137408090565272301
	imul rdx
	mov r9, rdx
	mov rax, rdx
	shr rax, 63
	shr r9, 15
	add r9d, eax
	imul eax, r9d, 4294821199
	add edi, eax
	movsxd rdi, edi
	imul rdx, rdi, 1282606671
	shr rdx, 32
	sub edx, edi
	mov eax, edx
	shr eax, 31
	sar edx, 10
	add edx, eax
	add edx, edi
	imul rax, rdi, -441679365
	shr rax, 32
	add eax, edi
	mov r10d, eax
	shr r10d, 31
	sar eax, 15
	add eax, r10d
	add eax, edx
	imul rdx, rdi, 441679365
	shr rdx, 32
	sub edx, edi
	mov r10d, edx
	shr r10d, 31
	sar edx, 17
	add edx, r10d
	lea r10d, [rax + rdx]
	movsxd r10, r10d
	imul r14, r10, -1282606671
	shr r14, 32
	add r14d, r10d
	mov r11d, r14d
	shr r11d, 31
	sar r14d, 8
	add r14d, r11d
	imul r15, r10, 1282606671
	shr r15, 32
	sub r15d, r10d
	mov r11d, r15d
	shr r11d, 31
	sar r15d, 10
	add r15d, r11d
	imul r11, r10, 120494425
	mov r10, r11
	shr r10, 63
	shr r11, 32
	sar r11d, 10
	add r11d, r10d
	imul r10d, r14d, 4294966931
	mov qword ptr [rbp - 56], r10
	add r11d, edi
	add r11d, r15d
	lea r15d, [r11 + r10]
	lea edi, [r15 + 4*r15]
	add edi, 2
	movsxd rdi, edi
	imul rdi, rdi, -701792041
	shr rdi, 32
	lea r10d, [r15 + 4*r15]
	lea r12d, [rdi + r10]
	add r12d, 2
	mov r13d, r12d
	shr r13d, 31
	sar r12d, 7
	test r14b, 3
	sete r10b
	imul edi, r14d, 3264175145
	add edi, 85899344
	ror edi, 2
	cmp edi, 42949673
	lea eax, [rax + rdx + 364]
	setae dil
	and dil, r10b
	cmp eax, 729
	setb byte ptr [rbp - 41]
	mov eax, 2290649225
	imul rax, rbx
	shr rax, 37
	mov edx, 2443359173
	imul rdx, rbx
	imul r10d, eax, 60
	sub ebx, r10d
	mov dword ptr [r8], ebx
	mov r10d, 65535
	mov ebx, eax
	and ebx, r10d
	imul ebx, ebx, 34953
	shr ebx, 21
	imul ebx, ebx, 60
	sub eax, ebx
	and eax, r10d
	mov dword ptr [r8 + 4], eax
	shr rdx, 43
	mov dword ptr [r8 + 8], edx
	lea eax, [r12 + r13]
	imul eax, eax, 153
	add eax, 2
	cdqe
	imul rbx, rax, -1717986919
	mov rax, rbx
	shr rax, 63
	shr rbx, 32
	sar ebx
	add ebx, eax
	lea rax, [rsi + rcx]
	add rax, 4
	movabs rcx, 5270498306774157605
	imul rcx
	imul eax, r9d, 400
	add eax, r14d
	mov rcx, rdx
	shr rcx, 63
	sar rdx
	add rdx, rcx
	lea rcx, [8*rdx]
	sub rdx, rcx
	mov r9b, byte ptr [rbp - 41]
	or r9b, dil
	mov rcx, qword ptr [rbp - 64]
	add rdx, rcx
	add rdx, 4
	lea ecx, [rdx + 7]
	cmp rdx, -7
	cmovb ecx, edx
	lea edx, [r15 + rbx + 1]
	mov dword ptr [r8 + 12], edx
	lea edx, [r12 + r13]
	add edx, 2
	lea esi, [r12 + r13]
	add esi, -10
	xor edi, edi
	cmp r15d, 306
	cmovl esi, edx
	mov dword ptr [r8 + 16], esi
	setge dil
	lea eax, [rdi + rax - 1900]
	mov dword ptr [r8 + 20], eax
	movzx eax, r9b
	lea eax, [rax + r15 + 59]
	mov rdx, qword ptr [rbp - 56]
	lea edx, [rdx + r11 - 306]
	cmovl edx, eax
	mov dword ptr [r8 + 24], ecx
	mov dword ptr [r8 + 28], edx
	mov dword ptr [r8 + 32], 0
	mov rax, r8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size convert_seconds_to_calendar, . - convert_seconds_to_calendar
.endif

// Converts a 32-bit time into a time record.
.ifndef FROM_C__gmtime32_s
	.section .text._gmtime32_s,"ax",@progbits
	.globl _gmtime32_s
	.type _gmtime32_s,@function
_gmtime32_s:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	test rdi, rdi
	je .Labd13
	test rsi, rsi
	je .Labd13
	mov rbx, rdi
	movsxd rsi, dword ptr [rsi]
	lea r14, [rbp - 52]
	mov rdi, r14
	call convert_seconds_to_calendar
	mov eax, dword ptr [r14 + 32]
	mov dword ptr [rbx + 32], eax
	movups xmm0, xmmword ptr [r14]
	movups xmm1, xmmword ptr [r14 + 16]
	movups xmmword ptr [rbx + 16], xmm1
	movups xmmword ptr [rbx], xmm0
	xor ebx, ebx
	jmp .Labd22
.Labd13:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Labd22:
	mov eax, ebx
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size _gmtime32_s, . - _gmtime32_s
.endif

// Returns a time record for a 64-bit time pointer.
.ifndef FROM_C__gmtime64
	.section .text._gmtime64,"ax",@progbits
	.globl _gmtime64
	.type _gmtime64,@function
_gmtime64:
	test rdi, rdi
	.byte 0x74,0x7c
	.size _gmtime64, . - _gmtime64
.endif

// Converts a 64-bit time into the thread's time record.
.ifndef FROM_C_fill_thread_time_record64
	.section .text.fill_thread_time_record64,"ax",@progbits
	.globl fill_thread_time_record64
	.type fill_thread_time_record64,@function
fill_thread_time_record64:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rsi, qword ptr [rdi]
	lea rbx, [rbp - 52]
	mov rdi, rbx
	call convert_seconds_to_calendar
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea r14, [rip + c_runtime_data_3c00c0]
	movups xmm0, xmmword ptr [rbx]
	movups xmm1, xmmword ptr [rbx + 16]
	movups xmmword ptr [rax + r14 + 24], xmm0
	movups xmmword ptr [rax + r14 + 40], xmm1
	mov ecx, dword ptr [rbx + 32]
	mov dword ptr [rax + r14 + 56], ecx
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	add rax, r14
	add rax, 24
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_abdae
inside_abdae:
	xor eax, eax
	ret
	.size fill_thread_time_record64, . - fill_thread_time_record64
.endif

// Returns a time record for a 32-bit time pointer.
.ifndef FROM_C__gmtime32
	.section .text._gmtime32,"ax",@progbits
	.globl _gmtime32
	.type _gmtime32,@function
_gmtime32:
	test rdi, rdi
	.byte 0x74,0x7c
	.size _gmtime32, . - _gmtime32
.endif

// Converts a 32-bit time into the thread's time record.
.ifndef FROM_C_fill_thread_time_record32
	.section .text.fill_thread_time_record32,"ax",@progbits
	.globl fill_thread_time_record32
	.type fill_thread_time_record32,@function
fill_thread_time_record32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	movsxd rsi, dword ptr [rdi]
	lea rbx, [rbp - 52]
	mov rdi, rbx
	call convert_seconds_to_calendar
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea r14, [rip + c_runtime_data_3c00c0]
	movups xmm0, xmmword ptr [rbx]
	movups xmm1, xmmword ptr [rbx + 16]
	movups xmmword ptr [rax + r14 + 24], xmm0
	movups xmmword ptr [rax + r14 + 40], xmm1
	mov ecx, dword ptr [rbx + 32]
	mov dword ptr [rax + r14 + 56], ecx
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	add rax, r14
	add rax, 24
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_abe32
inside_abe32:
	xor eax, eax
	ret
	.size fill_thread_time_record32, . - fill_thread_time_record32
.endif

// Turns a time record into seconds and normalizes its fields.
.ifndef FROM_C__mktime64
	.section .text._mktime64,"ax",@progbits
	.globl _mktime64
	.type _mktime64,@function
_mktime64:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_abe3f
inside_abe3f:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rdi
	movsxd rcx, dword ptr [rdi + 20]
	movsxd rax, dword ptr [rdi + 16]
	imul rdx, rax, 715827883
	mov rsi, rdx
	shr rsi, 63
	sar rdx, 33
	add edx, esi
	movsxd rdx, edx
	add rcx, rdx
	shl edx, 2
	lea edx, [rdx + 2*rdx]
	sub eax, edx
	mov edx, eax
	sar edx, 31
	movsxd rdi, edx
	add rdi, rcx
	lea esi, [rax + 12]
	test eax, eax
	cmovns esi, eax
	xor eax, eax
	cmp esi, 2
	setl al
	sub rdi, rax
	lea rax, [rdi + 1900]
	lea rcx, [rdi + 1501]
	test rax, rax
	cmovns rcx, rax
	movabs rdx, -6640827866535438581
	mov rax, rcx
	imul rdx
	add rdx, rcx
	mov rax, rdx
	shr rax, 63
	sar rdx, 8
	add rdx, rax
	imul rax, rdx, -400
	lea rcx, [rax + rdi]
	add rcx, 1900
	imul r9, rdx, 146097
	imul r8, rcx, 365
	add rdi, rax
	add rdi, 1903
	test rcx, rcx
	cmovns rdi, rcx
	sar rdi, 2
	movabs rdx, 6640827866535438581
	mov rax, rcx
	imul rdx
	sub rdx, rcx
	mov rax, rdx
	shr rax, 63
	sar rdx, 6
	add rdx, rax
	mov eax, esi
	add eax, 10
	mov ecx, 2863311531
	imul rcx, rax
	shr rcx, 35
	shl ecx, 2
	lea eax, [rcx + 2*rcx]
	neg eax
	add eax, esi
	add eax, 10
	imul eax, eax, 153
	add eax, 2
	movzx eax, ax
	imul eax, eax, 13108
	shr eax, 16
	movsxd rcx, dword ptr [rbx + 12]
	add rcx, r9
	add rcx, rax
	add rcx, r8
	add rcx, rdi
	add rcx, rdx
	imul rax, rcx, 86400
	movsxd rcx, dword ptr [rbx + 8]
	imul rcx, rcx, 3600
	movsxd rdx, dword ptr [rbx + 4]
	imul rdx, rdx, 60
	add rdx, rcx
	movsxd rcx, dword ptr [rbx]
	add rcx, rdx
	movabs r14, -62162121600
	add r14, rcx
	add r14, rax
	lea r15, [rbp - 60]
	mov rdi, r15
	mov rsi, r14
	call convert_seconds_to_calendar
	mov eax, dword ptr [r15 + 32]
	mov dword ptr [rbx + 32], eax
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 16]
	movups xmmword ptr [rbx + 16], xmm1
	movups xmmword ptr [rbx], xmm0
	mov rax, r14
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _mktime64, . - _mktime64
.endif

// Unsure: small routine that leads into the time record conversion.
.ifndef FROM_C__mktime32
	.section .text._mktime32,"ax",@progbits
	.globl _mktime32
	.type _mktime32,@function
_mktime32:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp inside_abe3f
	.size _mktime32, . - _mktime32
.endif

// Formats a time with a wide format by way of UTF-8.
.ifndef FROM_C_wcsftime
	.section .text.wcsftime,"ax",@progbits
	.globl wcsftime
	.type wcsftime,@function
wcsftime:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 768
	test rdi, rdi
	je .Lac037
	mov r14, rsi
	test rsi, rsi
	je .Lac037
	test rdx, rdx
	je .Lac037
	mov r15, rcx
	mov rbx, rdi
	mov rsi, -1
.Lac00c:
	cmp word ptr [rdx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lac00c
	lea rax, [rbp - 288]
	mov ecx, 256
	mov rdi, rdx
	mov rdx, rax
	call convert_utf16_to_utf8_a7116
	cmp rax, 256
	jb .Lac053
.Lac037:
	mov edi, 22
	call set_errno_value
.Lac041:
	xor eax, eax
.Lac043:
	add rsp, 768
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lac053:
	lea r12, [rbp - 800]
	lea rdx, [rbp - 288]
	mov esi, 512
	mov rdi, r12
	mov rcx, r15
	call format_time_into_buffer
	mov rdi, r12
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call convert_utf8_to_utf16_a81b7
	cmp rax, r14
	jb .Lac043
	mov word ptr [rbx], 0
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], 34
	jmp .Lac041
	.size wcsftime, . - wcsftime
.endif

// Formats a time record as a date line in the thread's buffer.
.ifndef FROM_C_asctime
	.section .text.asctime,"ax",@progbits
	.globl asctime
	.type asctime,@function
asctime:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea r14, [rip + c_runtime_data_3c00c0]
	lea rsi, [rax + r14]
	add rsi, 60
	lea rdi, [rip + aABDHMSY]
	mov edx, 32
	mov rcx, rbx
	call strftime
	test eax, eax
	je .Lac101
	xor eax, eax
	jmp .Lac120
.Lac101:
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	add rax, r14
	add rax, 60
.Lac120:
	pop rbx
	pop r14
	pop rbp
	ret
	.size asctime, . - asctime
.endif

// Formats a time record as a date line into a given buffer.
.ifndef FROM_C_asctime_s
	.section .text.asctime_s,"ax",@progbits
	.globl asctime_s
	.type asctime_s,@function
asctime_s:
	push rbp
	mov rbp, rsp
	mov rcx, rdx
	mov rdx, rsi
	mov rsi, rdi
	lea rdi, [rip + aABDHMSY]
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size asctime_s, . - asctime_s
.endif

// Formats a time record into a narrow buffer.
.ifndef FROM_C_strftime
	.section .text.strftime,"ax",@progbits
	.globl strftime
	.type strftime,@function
strftime:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	test rsi, rsi
	je .Lac1bf
	mov r14, rdx
	test rdx, rdx
	je .Lac1bf
	test rcx, rcx
	je .Lac1bf
	mov rbx, rsi
	mov rdx, rdi
	lea r15, [rbp - 96]
	mov esi, 64
	mov rdi, r15
	call format_time_into_buffer
	mov rdi, r15
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call copy_utf8_text_bounded
	xor r15d, r15d
	cmp rax, r14
	jb .Lac1cf
	mov byte ptr [rbx], 0
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], 34
	mov r15d, 34
	jmp .Lac1cf
.Lac1bf:
	mov r15d, 22
	mov edi, 22
	call set_errno_value
.Lac1cf:
	mov eax, r15d
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size strftime, . - strftime
.endif

// Formats a time record as a wide date line in the thread's buffer.
.ifndef FROM_C__wasctime
	.section .text._wasctime,"ax",@progbits
	.globl _wasctime
	.type _wasctime,@function
_wasctime:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea r14, [rip + c_runtime_data_3c00c0]
	lea rsi, [rax + r14]
	add rsi, 92
	lea rdi, [rip + aABDHMSY]
	mov edx, 32
	mov rcx, rbx
	call format_time_wide
	test eax, eax
	je .Lac22a
	xor eax, eax
	jmp .Lac249
.Lac22a:
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	add rax, r14
	add rax, 92
.Lac249:
	pop rbx
	pop r14
	pop rbp
	ret
	.size _wasctime, . - _wasctime
.endif

// Formats a time record as a wide date line into a given buffer.
.ifndef FROM_C__wasctime_s
	.section .text._wasctime_s,"ax",@progbits
	.globl _wasctime_s
	.type _wasctime_s,@function
_wasctime_s:
	push rbp
	mov rbp, rsp
	mov rcx, rdx
	mov rdx, rsi
	mov rsi, rdi
	lea rdi, [rip + aABDHMSY]
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size _wasctime_s, . - _wasctime_s
.endif

// Formats a time record into a wide buffer.
.ifndef FROM_C_format_time_wide
	.section .text.format_time_wide,"ax",@progbits
	.globl format_time_wide
	.type format_time_wide,@function
format_time_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	test rsi, rsi
	je .Lac2ea
	mov r14, rdx
	test rdx, rdx
	je .Lac2ea
	test rcx, rcx
	je .Lac2ea
	mov rbx, rsi
	mov rdx, rdi
	lea r15, [rbp - 96]
	mov esi, 64
	mov rdi, r15
	call format_time_into_buffer
	mov rdi, r15
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call convert_utf8_to_utf16_a81b7
	xor r15d, r15d
	cmp rax, r14
	jb .Lac2fa
	mov word ptr [rbx], 0
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], 34
	mov r15d, 34
	jmp .Lac2fa
.Lac2ea:
	mov r15d, 22
	mov edi, 22
	call set_errno_value
.Lac2fa:
	mov eax, r15d
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size format_time_wide, . - format_time_wide
.endif

// Checks the pointer and returns the date line of a time.
.ifndef FROM_C__ctime64
	.section .text._ctime64,"ax",@progbits
	.globl _ctime64
	.type _ctime64,@function
_ctime64:
	test rdi, rdi
	.byte 0x74,0x12
	.size _ctime64, . - _ctime64
.endif

// Converts a 64-bit time and formats it as a date line.
.ifndef FROM_C_ctime_text_from_time64
	.section .text.ctime_text_from_time64,"ax",@progbits
	.globl ctime_text_from_time64
	.type ctime_text_from_time64,@function
ctime_text_from_time64:
	push rbp
	mov rbp, rsp
	call _gmtime64
	mov rdi, rax
	pop rbp
	jmp asctime
	.globl inside_ac31f
inside_ac31f:
	xor eax, eax
	ret
	.size ctime_text_from_time64, . - ctime_text_from_time64
.endif

// Checks the pointer and returns the date line of a 32-bit time.
.ifndef FROM_C__ctime32
	.section .text._ctime32,"ax",@progbits
	.globl _ctime32
	.type _ctime32,@function
_ctime32:
	test rdi, rdi
	.byte 0x74,0x12
	.size _ctime32, . - _ctime32
.endif

// Converts a 32-bit time and formats it as a date line.
.ifndef FROM_C_ctime_text_from_time32
	.section .text.ctime_text_from_time32,"ax",@progbits
	.globl ctime_text_from_time32
	.type ctime_text_from_time32,@function
ctime_text_from_time32:
	push rbp
	mov rbp, rsp
	call _gmtime32
	mov rdi, rax
	pop rbp
	jmp asctime
	.globl inside_ac339
inside_ac339:
	xor eax, eax
	ret
	.size ctime_text_from_time32, . - ctime_text_from_time32
.endif

// Checks the pointer and returns the wide date line of a time.
.ifndef FROM_C__wctime64
	.section .text._wctime64,"ax",@progbits
	.globl _wctime64
	.type _wctime64,@function
_wctime64:
	test rdi, rdi
	.byte 0x74,0x12
	.size _wctime64, . - _wctime64
.endif

// Converts a 64-bit time and formats it as a wide date line.
.ifndef FROM_C_wctime_text_from_time64
	.section .text.wctime_text_from_time64,"ax",@progbits
	.globl wctime_text_from_time64
	.type wctime_text_from_time64,@function
wctime_text_from_time64:
	push rbp
	mov rbp, rsp
	call _gmtime64
	mov rdi, rax
	pop rbp
	jmp _wasctime
	.globl inside_ac353
inside_ac353:
	xor eax, eax
	ret
	.size wctime_text_from_time64, . - wctime_text_from_time64
.endif

// Checks the pointer and returns the wide date line of a 32-bit time.
.ifndef FROM_C__wctime32
	.section .text._wctime32,"ax",@progbits
	.globl _wctime32
	.type _wctime32,@function
_wctime32:
	test rdi, rdi
	.byte 0x74,0x12
	.size _wctime32, . - _wctime32
.endif

// Converts a 32-bit time and formats it as a wide date line.
.ifndef FROM_C_wctime_text_from_time32
	.section .text.wctime_text_from_time32,"ax",@progbits
	.globl wctime_text_from_time32
	.type wctime_text_from_time32,@function
wctime_text_from_time32:
	push rbp
	mov rbp, rsp
	call _gmtime32
	mov rdi, rax
	pop rbp
	jmp _wasctime
	.globl inside_ac36d
inside_ac36d:
	xor eax, eax
	ret
	.size wctime_text_from_time32, . - wctime_text_from_time32
.endif

// Checks the time pointer of a secure date line call.
.ifndef FROM_C__ctime64_s
	.section .text._ctime64_s,"ax",@progbits
	.globl _ctime64_s
	.type _ctime64_s,@function
_ctime64_s:
	test rdx, rdx
	.byte 0x74,0x2e
	.size _ctime64_s, . - _ctime64_s
.endif

// Writes the date line of a 64-bit time into a buffer.
.ifndef FROM_C_format_ctime64_into_buffer
	.section .text.format_ctime64_into_buffer,"ax",@progbits
	.globl format_ctime64_into_buffer
	.type format_ctime64_into_buffer,@function
format_ctime64_into_buffer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, rdx
	call _gmtime64
	lea rdi, [rip + aABDHMSY]
	mov rsi, r14
	mov rdx, rbx
	mov rcx, rax
	pop rbx
	pop r14
	pop rbp
	jmp strftime
	.globl inside_ac3a3
inside_ac3a3:
	mov edi, 22
	jmp set_errno_value
	.size format_ctime64_into_buffer, . - format_ctime64_into_buffer
.endif

// Checks the 32-bit time pointer of a secure date line call.
.ifndef FROM_C__ctime32_s
	.section .text._ctime32_s,"ax",@progbits
	.globl _ctime32_s
	.type _ctime32_s,@function
_ctime32_s:
	test rdx, rdx
	.byte 0x74,0x2e
	.size _ctime32_s, . - _ctime32_s
.endif

// Writes the date line of a 32-bit time into a buffer.
.ifndef FROM_C_format_ctime32_into_buffer
	.section .text.format_ctime32_into_buffer,"ax",@progbits
	.globl format_ctime32_into_buffer
	.type format_ctime32_into_buffer,@function
format_ctime32_into_buffer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, rdx
	call _gmtime32
	lea rdi, [rip + aABDHMSY]
	mov rsi, r14
	mov rdx, rbx
	mov rcx, rax
	pop rbx
	pop r14
	pop rbp
	jmp strftime
	.globl inside_ac3e0
inside_ac3e0:
	mov edi, 22
	jmp set_errno_value
	.size format_ctime32_into_buffer, . - format_ctime32_into_buffer
.endif

// Checks the time pointer of a secure wide date line call.
.ifndef FROM_C__wctime64_s
	.section .text._wctime64_s,"ax",@progbits
	.globl _wctime64_s
	.type _wctime64_s,@function
_wctime64_s:
	test rdx, rdx
	.byte 0x74,0x2e
	.size _wctime64_s, . - _wctime64_s
.endif

// Writes the wide date line of a 64-bit time into a buffer.
.ifndef FROM_C_format_wctime64_into_buffer
	.section .text.format_wctime64_into_buffer,"ax",@progbits
	.globl format_wctime64_into_buffer
	.type format_wctime64_into_buffer,@function
format_wctime64_into_buffer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, rdx
	call _gmtime64
	lea rdi, [rip + aABDHMSY]
	mov rsi, r14
	mov rdx, rbx
	mov rcx, rax
	pop rbx
	pop r14
	pop rbp
	jmp format_time_wide
	.globl inside_ac41d
inside_ac41d:
	mov edi, 22
	jmp set_errno_value
	.size format_wctime64_into_buffer, . - format_wctime64_into_buffer
.endif

// Checks the 32-bit time pointer of a secure wide date line call.
.ifndef FROM_C__wctime32_s
	.section .text._wctime32_s,"ax",@progbits
	.globl _wctime32_s
	.type _wctime32_s,@function
_wctime32_s:
	test rdx, rdx
	.byte 0x74,0x2e
	.size _wctime32_s, . - _wctime32_s
.endif

// Writes the wide date line of a 32-bit time into a buffer.
.ifndef FROM_C_format_wctime32_into_buffer
	.section .text.format_wctime32_into_buffer,"ax",@progbits
	.globl format_wctime32_into_buffer
	.type format_wctime32_into_buffer,@function
format_wctime32_into_buffer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov rdi, rdx
	call _gmtime32
	lea rdi, [rip + aABDHMSY]
	mov rsi, r14
	mov rdx, rbx
	mov rcx, rax
	pop rbx
	pop r14
	pop rbp
	jmp format_time_wide
	.globl inside_ac45a
inside_ac45a:
	mov edi, 22
	jmp set_errno_value
	.size format_wctime32_into_buffer, . - format_wctime32_into_buffer
.endif

// Writes the date as month/day/year into a buffer.
.ifndef FROM_C__strdate_s
	.section .text._strdate_s,"ax",@progbits
	.globl _strdate_s
	.type _strdate_s,@function
_strdate_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rsi
	mov r14, rdi
	xorps xmm0, xmm0
	lea r15, [rbp - 64]
	movaps xmmword ptr [r15], xmm0
	mov rdi, r15
	xor esi, esi
	call snprintf_import
	imul rcx, qword ptr [r15], 1000000
	mov eax, dword ptr [r15 + 8]
	add rax, rcx
	movabs rcx, 4835703278458516699
	imul rcx
	mov rsi, rdx
	shr rsi, 63
	sar rdx, 18
	add rsi, rdx
	mov rdi, r15
	call convert_seconds_to_calendar
	lea rdi, [rip + aMDY]
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r15
	call strftime
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _strdate_s, . - _strdate_s
.endif

// Writes the date as wide month/day/year text.
.ifndef FROM_C__wstrdate_s
	.section .text._wstrdate_s,"ax",@progbits
	.globl _wstrdate_s
	.type _wstrdate_s,@function
_wstrdate_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rsi
	mov r14, rdi
	xorps xmm0, xmm0
	lea r15, [rbp - 64]
	movaps xmmword ptr [r15], xmm0
	mov rdi, r15
	xor esi, esi
	call snprintf_import
	imul rcx, qword ptr [r15], 1000000
	mov eax, dword ptr [r15 + 8]
	add rax, rcx
	movabs rcx, 4835703278458516699
	imul rcx
	mov rsi, rdx
	shr rsi, 63
	sar rdx, 18
	add rsi, rdx
	mov rdi, r15
	call convert_seconds_to_calendar
	lea rdi, [rip + aMDY]
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r15
	call format_time_wide
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _wstrdate_s, . - _wstrdate_s
.endif

// Writes the time of day into a buffer.
.ifndef FROM_C__strtime_s
	.section .text._strtime_s,"ax",@progbits
	.globl _strtime_s
	.type _strtime_s,@function
_strtime_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rsi
	mov r14, rdi
	xorps xmm0, xmm0
	lea r15, [rbp - 64]
	movaps xmmword ptr [r15], xmm0
	mov rdi, r15
	xor esi, esi
	call snprintf_import
	imul rcx, qword ptr [r15], 1000000
	mov eax, dword ptr [r15 + 8]
	add rax, rcx
	movabs rcx, 4835703278458516699
	imul rcx
	mov rsi, rdx
	shr rsi, 63
	sar rdx, 18
	add rsi, rdx
	mov rdi, r15
	call convert_seconds_to_calendar
	lea rdi, [rip + aHMS]
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r15
	call strftime
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _strtime_s, . - _strtime_s
.endif

// Writes the time of day as wide text.
.ifndef FROM_C__wstrtime_s
	.section .text._wstrtime_s,"ax",@progbits
	.globl _wstrtime_s
	.type _wstrtime_s,@function
_wstrtime_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rsi
	mov r14, rdi
	xorps xmm0, xmm0
	lea r15, [rbp - 64]
	movaps xmmword ptr [r15], xmm0
	mov rdi, r15
	xor esi, esi
	call snprintf_import
	imul rcx, qword ptr [r15], 1000000
	mov eax, dword ptr [r15 + 8]
	add rax, rcx
	movabs rcx, 4835703278458516699
	imul rcx
	mov rsi, rdx
	shr rsi, 63
	sar rdx, 18
	add rsi, rdx
	mov rdi, r15
	call convert_seconds_to_calendar
	lea rdi, [rip + aHMS]
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r15
	call format_time_wide
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _wstrtime_s, . - _wstrtime_s
.endif

// Writes the date into the caller's buffer and returns it.
.ifndef FROM_C__strdate
	.section .text._strdate,"ax",@progbits
	.globl _strdate
	.type _strdate,@function
_strdate:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov esi, 9
	call _strdate_s
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _strdate, . - _strdate
.endif

// Writes the wide date into the caller's buffer and returns it.
.ifndef FROM_C__wstrdate
	.section .text._wstrdate,"ax",@progbits
	.globl _wstrdate
	.type _wstrdate,@function
_wstrdate:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov esi, 9
	call _wstrdate_s
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _wstrdate, . - _wstrdate
.endif

// Writes the time of day into the caller's buffer and returns it.
.ifndef FROM_C__strtime
	.section .text._strtime,"ax",@progbits
	.globl _strtime
	.type _strtime,@function
_strtime:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov esi, 9
	call _strtime_s
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _strtime, . - _strtime
.endif

// Writes the wide time of day into the caller's buffer and returns it.
.ifndef FROM_C__wstrtime
	.section .text._wstrtime,"ax",@progbits
	.globl _wstrtime
	.type _wstrtime,@function
_wstrtime:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov esi, 9
	call _wstrtime_s
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _wstrtime, . - _wstrtime
.endif

// Fills a 64-bit time with milliseconds record.
.ifndef FROM_C__ftime64_s
	.section .text._ftime64_s,"ax",@progbits
	.globl _ftime64_s
	.type _ftime64_s,@function
_ftime64_s:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, rdi
	xorps xmm0, xmm0
	lea rdi, [rbp - 32]
	movaps xmmword ptr [rdi], xmm0
	xor ebx, ebx
	xor esi, esi
	call snprintf_import
	test r14, r14
	je .Lac75e
	mov eax, dword ptr [rbp - 24]
	imul rsi, qword ptr [rbp - 32], 1000000
	add rsi, rax
	movabs rcx, 4835703278458516699
	mov rax, rsi
	imul rcx
	mov rcx, rdx
	mov rax, rdx
	shr rax, 63
	sar rcx, 18
	add rcx, rax
	movabs rdi, 2361183241434822607
	mov rax, rsi
	imul rdi
	mov rsi, rdx
	mov rax, rdx
	shr rax, 63
	sar rsi, 7
	add rsi, rax
	mov rax, rsi
	imul rdi
	mov rax, rdx
	shr rax, 63
	shr edx, 7
	add edx, eax
	imul eax, edx, 1000
	sub esi, eax
	mov qword ptr [r14], rcx
	mov word ptr [r14 + 8], si
	mov dword ptr [r14 + 10], 0
	jmp .Lac76d
.Lac75e:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Lac76d:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size _ftime64_s, . - _ftime64_s
.endif

// Fills a 32-bit time with milliseconds record.
.ifndef FROM_C__ftime32_s
	.section .text._ftime32_s,"ax",@progbits
	.globl _ftime32_s
	.type _ftime32_s,@function
_ftime32_s:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, rdi
	xorps xmm0, xmm0
	lea rdi, [rbp - 32]
	movaps xmmword ptr [rdi], xmm0
	xor ebx, ebx
	xor esi, esi
	call snprintf_import
	test r14, r14
	je .Lac819
	mov eax, dword ptr [rbp - 24]
	imul rsi, qword ptr [rbp - 32], 1000000
	add rsi, rax
	movabs rcx, 4835703278458516699
	mov rax, rsi
	imul rcx
	mov rcx, rdx
	mov rax, rdx
	shr rax, 63
	shr rcx, 18
	add ecx, eax
	movabs rdi, 2361183241434822607
	mov rax, rsi
	imul rdi
	mov rsi, rdx
	mov rax, rdx
	shr rax, 63
	sar rsi, 7
	add rsi, rax
	mov rax, rsi
	imul rdi
	mov rax, rdx
	shr rax, 63
	shr edx, 7
	add edx, eax
	imul eax, edx, 1000
	sub esi, eax
	mov dword ptr [r14], ecx
	mov word ptr [r14 + 4], si
	mov dword ptr [r14 + 6], 0
	jmp .Lac828
.Lac819:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Lac828:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size _ftime32_s, . - _ftime32_s
.endif

// Fills a 64-bit seconds and nanoseconds record for UTC.
.ifndef FROM_C__timespec64_get
	.section .text._timespec64_get,"ax",@progbits
	.globl _timespec64_get
	.type _timespec64_get,@function
_timespec64_get:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r15d, esi
	mov rbx, rdi
	xorps xmm0, xmm0
	lea rdi, [rbp - 48]
	movaps xmmword ptr [rdi], xmm0
	xor r14d, r14d
	xor esi, esi
	call snprintf_import
	test rbx, rbx
	je .Lac8ab
	cmp r15d, 1
	jne .Lac8ab
	mov eax, dword ptr [rbp - 40]
	imul rcx, qword ptr [rbp - 48], 1000000
	add rcx, rax
	movabs rdx, 4835703278458516699
	mov rax, rcx
	imul rdx
	mov rax, rdx
	shr rax, 63
	sar rdx, 18
	add rdx, rax
	imul eax, edx, 1000000
	sub ecx, eax
	imul eax, ecx, 1000
	mov qword ptr [rbx], rdx
	mov dword ptr [rbx + 8], eax
	mov r14d, 1
.Lac8ab:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _timespec64_get, . - _timespec64_get
.endif

// Fills a 32-bit seconds and nanoseconds record for UTC.
.ifndef FROM_C__timespec32_get
	.section .text._timespec32_get,"ax",@progbits
	.globl _timespec32_get
	.type _timespec32_get,@function
_timespec32_get:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r15d, esi
	mov rbx, rdi
	xorps xmm0, xmm0
	lea rdi, [rbp - 48]
	movaps xmmword ptr [rdi], xmm0
	xor r14d, r14d
	xor esi, esi
	call snprintf_import
	test rbx, rbx
	je .Lac92f
	cmp r15d, 1
	jne .Lac92f
	mov eax, dword ptr [rbp - 40]
	imul rcx, qword ptr [rbp - 48], 1000000
	add rcx, rax
	movabs rdx, 4835703278458516699
	mov rax, rcx
	imul rdx
	mov rax, rdx
	shr rax, 63
	shr rdx, 18
	add edx, eax
	imul eax, edx, 1000000
	sub ecx, eax
	imul eax, ecx, 1000
	mov dword ptr [rbx], edx
	mov dword ptr [rbx + 4], eax
	mov r14d, 1
.Lac92f:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _timespec32_get, . - _timespec32_get
.endif

// Unsure: fills a time record from a converted time value.
.ifndef FROM_C__localtime64_s
	.section .text._localtime64_s,"ax",@progbits
	.globl _localtime64_s
	.type _localtime64_s,@function
_localtime64_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rdi
	xorps xmm0, xmm0
	lea r14, [rbp - 64]
	movaps xmmword ptr [r14], xmm0
	mov rdi, r14
	xor esi, esi
	call snprintf_import
	imul rax, qword ptr [r14], 1000000
	mov r14d, dword ptr [r14 + 8]
	add r14, rax
	movabs rcx, 4835703278458516699
	mov rax, r14
	imul rcx
	mov rsi, rdx
	shr rsi, 63
	sar rdx, 18
	add rsi, rdx
	lea r15, [rbp - 64]
	mov rdi, r15
	call convert_seconds_to_calendar
	mov eax, dword ptr [r15 + 32]
	mov dword ptr [rbx + 32], eax
	movups xmm0, xmmword ptr [r15]
	movups xmm1, xmmword ptr [r15 + 16]
	movups xmmword ptr [rbx + 16], xmm1
	movups xmmword ptr [rbx], xmm0
	movabs rsi, 2361183241434822607
	mov rax, r14
	imul rsi
	mov rcx, rdx
	shr rcx, 63
	sar rdx, 7
	add rcx, rdx
	mov rax, rcx
	imul rsi
	mov rax, rdx
	shr rax, 63
	shr rdx, 7
	add edx, eax
	imul eax, edx, 1000
	sub ecx, eax
	mov eax, ecx
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _localtime64_s, . - _localtime64_s
.endif

// Refuses to set the clock with the privilege error.
.ifndef FROM_C__stime
	.section .text._stime,"ax",@progbits
	.globl _stime
	.type _stime,@function
_stime:
	push rbp
	mov rbp, rsp
	mov eax, 1314
	pop rbp
	ret
	.size _stime, . - _stime
.endif

// Copies a time zone name into a buffer and reports the needed size.
.ifndef FROM_C__get_tzname
	.section .text._get_tzname,"ax",@progbits
	.globl _get_tzname
	.type _get_tzname,@function
_get_tzname:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .Laca17
	test rsi, rsi
	jne .Laca2f
	test rdx, rdx
	je .Laca2f
.Laca17:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Laca26:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Laca2f:
	test rdx, rdx
	setne al
	test rsi, rsi
	sete r8b
	cmp ecx, 1
	ja .Laca17
	or r8b, al
	je .Laca17
	xor ebx, ebx
	mov qword ptr [rdi], 4
	test rsi, rsi
	je .Laca26
	cmp rdx, 3
	ja .Laca87
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	shr eax, 2
	and eax, 31
	imul rax, rax, 592
	lea rcx, [rip + c_runtime_data_3c00c0]
	mov dword ptr [rax + rcx], 34
	mov ebx, 34
	jmp .Laca26
.Laca87:
	mov eax, dword ptr [rip + c_runtime_int_1efb20]
	mov dword ptr [rsi], eax
	jmp .Laca26
	.size _get_tzname, . - _get_tzname
.endif

// Returns the pair of time zone names.
.ifndef FROM_C___tzname
	.section .text.__tzname,"ax",@progbits
	.globl __tzname
	.type __tzname,@function
__tzname:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1ef940]
	pop rbp
	ret
	.size __tzname, . - __tzname
.endif

// Unsure: returns the pointer to a time zone variable.
.ifndef FROM_C___p_time_zone_value
	.section .text.__p_time_zone_value,"ax",@progbits
	.globl __p_time_zone_value
	.type __p_time_zone_value,@function
__p_time_zone_value:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_data_3c4ad4]
	pop rbp
	ret
	.size __p_time_zone_value, . - __p_time_zone_value
.endif

// Builds one string with the short and long weekday names.
.ifndef FROM_C__Getdays
	.section .text._Getdays,"ax",@progbits
	.globl _Getdays
	.type _Getdays,@function
_Getdays:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 288
	movups xmm0, xmmword ptr [rip + c_runtime_block_186850]
	lea rbx, [rbp - 64]
	movaps xmmword ptr [rbx + 16], xmm0
	movups xmm0, xmmword ptr [rip + c_runtime_block_186840]
	movaps xmmword ptr [rbx], xmm0
	lea rax, [rbp - 320]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], 200
	xorps xmm0, xmm0
	lea r14, [rbp - 112]
	movaps xmmword ptr [r14 + 16], xmm0
	movaps xmmword ptr [r14], xmm0
	mov dword ptr [r14 + 32], 0
	xor r12d, r12d
	lea r15, [rip + aAA]
.Lacb0a:
	mov dword ptr [rbp - 88], r12d
	mov dword ptr [rbp - 96], r12d
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	call expand_time_format
	inc r12d
	cmp r12d, 7
	jne .Lacb0a
	mov rdi, qword ptr [rbp - 48]
	inc rdi
	mov esi, 16
	xor edx, edx
	call _aligned_offset_malloc_core
	mov rbx, rax
	test rax, rax
	je .Lacb5b
	mov rsi, qword ptr [rbp - 48]
	lea rcx, [rsi + 1]
	lea rdi, [rbp - 320]
	mov rdx, rbx
	call copy_utf8_text_bounded
.Lacb5b:
	mov rax, rbx
	add rsp, 288
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size _Getdays, . - _Getdays
.endif

// Builds one string with the short and long month names.
.ifndef FROM_C__Getmonths
	.section .text._Getmonths,"ax",@progbits
	.globl _Getmonths
	.type _Getmonths,@function
_Getmonths:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 288
	movups xmm0, xmmword ptr [rip + c_runtime_block_186850]
	lea rbx, [rbp - 64]
	movaps xmmword ptr [rbx + 16], xmm0
	movups xmm0, xmmword ptr [rip + c_runtime_block_186840]
	movaps xmmword ptr [rbx], xmm0
	lea rax, [rbp - 320]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], 200
	xorps xmm0, xmm0
	lea r14, [rbp - 112]
	movaps xmmword ptr [r14 + 16], xmm0
	movaps xmmword ptr [r14], xmm0
	mov dword ptr [r14 + 32], 0
	xor r12d, r12d
	lea r15, [rip + aBB]
.Lacbcd:
	mov dword ptr [rbp - 88], r12d
	mov dword ptr [rbp - 96], r12d
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	call expand_time_format
	inc r12d
	cmp r12d, 12
	jne .Lacbcd
	mov rdi, qword ptr [rbp - 48]
	inc rdi
	mov esi, 16
	xor edx, edx
	call _aligned_offset_malloc_core
	mov rbx, rax
	test rax, rax
	je .Lacc1e
	mov rsi, qword ptr [rbp - 48]
	lea rcx, [rsi + 1]
	lea rdi, [rbp - 320]
	mov rdx, rbx
	call copy_utf8_text_bounded
.Lacc1e:
	mov rax, rbx
	add rsp, 288
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size _Getmonths, . - _Getmonths
.endif

// Builds the wide string of weekday names.
.ifndef FROM_C__W_Getdays
	.section .text._W_Getdays,"ax",@progbits
	.globl _W_Getdays
	.type _W_Getdays,@function
_W_Getdays:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 288
	movups xmm0, xmmword ptr [rip + c_runtime_block_186850]
	lea rbx, [rbp - 64]
	movaps xmmword ptr [rbx + 16], xmm0
	movups xmm0, xmmword ptr [rip + c_runtime_block_186840]
	movaps xmmword ptr [rbx], xmm0
	lea rax, [rbp - 320]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], 200
	xorps xmm0, xmm0
	lea r14, [rbp - 112]
	movaps xmmword ptr [r14 + 16], xmm0
	movaps xmmword ptr [r14], xmm0
	mov dword ptr [r14 + 32], 0
	xor r12d, r12d
	lea r15, [rip + aAA]
.Lacc90:
	mov dword ptr [rbp - 88], r12d
	mov dword ptr [rbp - 96], r12d
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	call expand_time_format
	inc r12d
	cmp r12d, 7
	jne .Lacc90
	mov rax, qword ptr [rbp - 48]
	lea rdi, [2*rax + 2]
	mov esi, 16
	xor edx, edx
	call _aligned_offset_malloc_core
	mov rbx, rax
	test rax, rax
	je .Lacce6
	mov rsi, qword ptr [rbp - 48]
	lea rcx, [rsi + 1]
	lea rdi, [rbp - 320]
	mov rdx, rbx
	call convert_utf8_to_utf16_a81b7
.Lacce6:
	mov rax, rbx
	add rsp, 288
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size _W_Getdays, . - _W_Getdays
.endif

// Builds the wide string of month names.
.ifndef FROM_C__W_Getmonths
	.section .text._W_Getmonths,"ax",@progbits
	.globl _W_Getmonths
	.type _W_Getmonths,@function
_W_Getmonths:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 288
	movups xmm0, xmmword ptr [rip + c_runtime_block_186850]
	lea rbx, [rbp - 64]
	movaps xmmword ptr [rbx + 16], xmm0
	movups xmm0, xmmword ptr [rip + c_runtime_block_186840]
	movaps xmmword ptr [rbx], xmm0
	lea rax, [rbp - 320]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], 200
	xorps xmm0, xmm0
	lea r14, [rbp - 112]
	movaps xmmword ptr [r14 + 16], xmm0
	movaps xmmword ptr [r14], xmm0
	mov dword ptr [r14 + 32], 0
	xor r12d, r12d
	lea r15, [rip + aBB]
.Lacd58:
	mov dword ptr [rbp - 88], r12d
	mov dword ptr [rbp - 96], r12d
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	call expand_time_format
	inc r12d
	cmp r12d, 12
	jne .Lacd58
	mov rax, qword ptr [rbp - 48]
	lea rdi, [2*rax + 2]
	mov esi, 16
	xor edx, edx
	call _aligned_offset_malloc_core
	mov rbx, rax
	test rax, rax
	je .Lacdae
	mov rsi, qword ptr [rbp - 48]
	lea rcx, [rsi + 1]
	lea rdi, [rbp - 320]
	mov rdx, rbx
	call convert_utf8_to_utf16_a81b7
.Lacdae:
	mov rax, rbx
	add rsp, 288
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size _W_Getmonths, . - _W_Getmonths
.endif

// Allocates a record of time names.
.ifndef FROM_C__Gettnames
	.section .text._Gettnames,"ax",@progbits
	.globl _Gettnames
	.type _Gettnames,@function
_Gettnames:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, 800
	mov esi, 16
	xor edx, edx
	call _aligned_offset_malloc_core
	mov rbx, rax
	test rax, rax
	je .Lacdef
	mov edx, 800
	mov rdi, rbx
	xor esi, esi
	call memset
.Lacdef:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _Gettnames, . - _Gettnames
.endif

// Writes zero through the pointer.
.ifndef FROM_C__get_daylight
	.section .text._get_daylight,"ax",@progbits
	.globl _get_daylight
	.type _get_daylight,@function
_get_daylight:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .Lace0e
	mov dword ptr [rdi], 0
	xor ebx, ebx
	jmp .Lace1d
.Lace0e:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Lace1d:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _get_daylight, . - _get_daylight
.endif

// Builds the number and money format record of the current locale.
.ifndef FROM_C_localeconv
	.section .text.localeconv,"ax",@progbits
	.globl localeconv
	.type localeconv,@function
localeconv:
	push rbp
	mov rbp, rsp
	cmp word ptr [rip + c_runtime_short_1efbf0], 67
	lea rdx, [rip + data_15b0c2]
	lea rsi, [rip + text_15d5d4]
	mov r9, rsi
	cmove r9, rdx
	lea rdi, [rip + c_runtime_data_15862a]
	mov r8, rdi
	cmove r8, rdx
	lea rax, [rip + data_1a055e]
	lea rcx, [rip + c_runtime_text_1a0648]
	lea r10, [rip + text_15b13b]
	mov qword ptr [rip + c_runtime_long_3c4e58], r10
	mov qword ptr [rip + c_runtime_long_3c4e60], r9
	mov r9, rcx
	cmove r9, rax
	cmp word ptr [rip + c_runtime_short_1efbc0], 67
	mov qword ptr [rip + c_runtime_long_3c4e68], r8
	lea r8, [rip + aUsd]
	cmove r8, rdx
	mov qword ptr [rip + c_runtime_long_3c4e70], r8
	lea r8, [rip + text_15f2bf]
	cmove r8, rdx
	mov qword ptr [rip + c_runtime_long_3c4e78], r8
	cmove r10, rdx
	cmove rsi, rdx
	mov qword ptr [rip + c_runtime_long_3c4e80], r10
	mov qword ptr [rip + c_runtime_long_3c4e88], rsi
	cmove rdi, rdx
	mov qword ptr [rip + c_runtime_long_3c4e90], rdi
	lea rsi, [rip + text_165f38]
	cmove rsi, rdx
	mov qword ptr [rip + c_runtime_long_3c4e98], rdx
	mov qword ptr [rip + c_runtime_long_3c4ea0], rsi
	lea rdx, [rip + c_runtime_data_1a0610]
	mov qword ptr [rip + c_runtime_long_3c4eb0], rdx
	mov qword ptr [rip + c_runtime_long_3c4eb8], r9
	lea rsi, [rip + aUsd_0]
	cmove rsi, rax
	mov qword ptr [rip + c_runtime_long_3c4ec0], rsi
	lea rsi, [rip + c_runtime_text_1a0538]
	cmove rsi, rax
	mov qword ptr [rip + c_runtime_long_3c4ec8], rsi
	cmove rdx, rax
	cmove rcx, rax
	mov qword ptr [rip + c_runtime_long_3c4ed0], rdx
	lea rdx, [rip + c_runtime_text_1a05ce]
	cmove rdx, rax
	mov qword ptr [rip + c_runtime_long_3c4ed8], rcx
	mov qword ptr [rip + c_runtime_long_3c4ee0], rax
	movabs rax, 9187201950435737471
	movabs rcx, 4295033346
	cmove rcx, rax
	mov qword ptr [rip + c_runtime_long_3c4ee8], rdx
	mov qword ptr [rip + c_runtime_long_3c4ea8], rcx
	lea rax, [rip + c_runtime_long_3c4e58]
	pop rbp
	ret
	.size localeconv, . - localeconv
.endif

// Sets or queries the locale of one category or all of them.
.ifndef FROM_C_setlocale
	.section .text.setlocale,"ax",@progbits
	.globl setlocale
	.type setlocale,@function
setlocale:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	cmp edi, 6
	jb .Lacfa7
	mov edi, 22
	call set_errno_value
.Lacf9f:
	xor r15d, r15d
	jmp .Lad0c8
.Lacfa7:
	mov r14, rsi
	mov r15d, edi
	test rsi, rsi
	je .Lad0dd
	lea rsi, [rip + c_runtime_data_1efb30]
	lea rdi, [rbp - 384]
	mov edx, 288
	call memcpy_import
	mov ebx, r15d
	test r15d, r15d
	mov dword ptr [rbp - 44], r15d
	jne .Lacffb
	lea rsi, [rip + aLc]
	mov edx, 3
	mov rdi, r14
	call strncmp
	mov ebx, 5
	test eax, eax
	je .Lad0f6
.Lacffb:
	cmp r15d, 1
	mov eax, r15d
	adc eax, 0
	lea rcx, [rax + 2*rax]
	mov r13d, eax
	dec r13d
	shl rcx, 4
	lea r12, [rcx + rbp]
	add r12, -384
	xor r15d, r15d
.Lad021:
	mov rdi, r14
	mov rsi, r12
	call parse_locale_name
	test al, al
	je .Lad0c8
	inc r13d
	add r12, 48
	cmp ebx, r13d
	jg .Lad021
.Lad040:
	lea rdi, [rip + c_runtime_data_1efb30]
	lea rsi, [rbp - 384]
	mov edx, 288
	call memcpy_import
	mov r13d, 1
	lea r14, [rip + c_runtime_data_3c4f50]
	lea r15, [rip + c_runtime_data_1efb60]
	xor ebx, ebx
	lea r12, [rip + c_runtime_data_3c5130]
.Lad075:
	mov rdi, r15
	call strlen
	mov ecx, 48
	mov rdi, r15
	mov rsi, rax
	mov rdx, r14
	call convert_utf8_to_utf16_a81b7
	mov rdi, r15
	lea rsi, [rip + aC]
	call strcmp
	test eax, eax
	mov rax, r14
	cmove rax, rbx
	mov qword ptr [r12 + 8*r13], rax
	inc r13
	add r14, 96
	add r15, 48
	cmp r13, 6
	jne .Lad075
	mov edi, dword ptr [rbp - 44]
	call build_locale_name_string
	mov r15, rax
.Lad0c8:
	mov rax, r15
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lad0dd:
	mov edi, r15d
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp build_locale_name_string
.Lad0f6:
	xor r15d, r15d
	xor r13d, r13d
.Lad0fc:
	mov rdi, r14
	mov esi, 61
	call strchr
	test rax, rax
	je .Lacf9f
	mov r14, rax
	inc r14
	mov rdi, r14
	lea rsi, [rip + text_15e3f3]
	call count_leading_delimiter_chars
	mov r12, rax
	add rax, -48
	cmp rax, -48
	jbe .Lacf9f
	lea rbx, [rbp - 96]
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r12
	call memcpy_import
	mov byte ptr [rbp + r12 - 96], 0
	lea rax, [rbp - 336]
	lea rsi, [rax + r13]
	mov rdi, rbx
	call parse_locale_name
	test al, al
	je .Lad0c8
	add r14, r12
	add r13, 48
	cmp r13, 240
	jne .Lad0fc
	jmp .Lad040
	.size setlocale, . - setlocale
.endif

// Returns a category's locale name or joins all categories into one string.
.ifndef FROM_C_build_locale_name_string
	.section .text.build_locale_name_string,"ax",@progbits
	.globl build_locale_name_string
	.type build_locale_name_string,@function
build_locale_name_string:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test edi, edi
	je .Lad1ab
	mov eax, edi
	lea rax, [rax + 2*rax]
	shl rax, 4
	lea r14, [rip + c_runtime_data_1efb30]
	add r14, rax
	jmp .Lad26c
.Lad1ab:
	mov cl, 1
	mov r14d, 2
	lea r15, [rip + c_runtime_data_1efb30]
	lea rbx, [rip + c_runtime_data_1efb60]
.Lad1c1:
	test cl, 1
	je .Lad1e9
	lea rsi, [r14 + 2*r14]
	shl rsi, 4
	add rsi, r15
	mov rdi, rbx
	call strcmp
	test eax, eax
	sete cl
	inc r14
	cmp r14, 6
	jne .Lad1c1
	jmp .Lad1f6
.Lad1e9:
	inc r14
	xor ecx, ecx
	cmp r14, 6
	jne .Lad1c1
	jmp .Lad1fe
.Lad1f6:
	test eax, eax
	je .Lad27e
.Lad1fe:
	mov r12d, 1
	lea r13, [rip + c_runtime_data_1bba38]
	lea r14, [rip + c_runtime_data_3c5160]
	xor r15d, r15d
.Lad215:
	lea rdi, [r14 + r15]
	mov esi, 300
	sub rsi, r15
	cmp r12, 2
	lea rcx, [rip + data_15b0c2]
	lea rax, [rip + text_15e3f3]
	cmovae rcx, rax
	movsxd r8, dword ptr [r13]
	lea rax, [rip + c_runtime_data_1bba38]
	add r8, rax
	lea rdx, [rip + aSSS_3]
	mov r9, rbx
	xor eax, eax
	call measure_text_length_import
	cdqe
	add r15, rax
	inc r12
	add r13, 4
	add rbx, 48
	cmp r12, 6
	jne .Lad215
.Lad26c:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lad27e:
	lea r14, [rip + c_runtime_data_1efb60]
	jmp .Lad26c
	.size build_locale_name_string, . - build_locale_name_string
.endif

// Recognizes a locale name and picks the C or UTF-8 code page.
.ifndef FROM_C_parse_locale_name
	.section .text.parse_locale_name,"ax",@progbits
	.globl parse_locale_name
	.type parse_locale_name,@function
parse_locale_name:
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
	mov esi, 46
	call strchr
	mov r12, rax
	test rax, rax
	je .Lad2b5
	mov r15, r12
	sub r15, r14
	jmp .Lad2c0
.Lad2b5:
	mov rdi, r14
	call strlen
	mov r15, rax
.Lad2c0:
	lea rsi, [rip + aC]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .Lad3be
	lea rsi, [rip + aPosix]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .Lad3be
	test r12, r12
	je .Lad365
	lea rsi, [rip + aUtf8]
	mov rdi, r12
	call strstr
	test eax, eax
	je .Lad365
	lea rsi, [rip + aUtf8_0]
	mov rdi, r12
	call strstr
	test eax, eax
	je .Lad365
	lea rsi, [rip + a65001]
	mov rdi, r12
	call strstr
	test eax, eax
	je .Lad365
	lea rsi, [rip + aAcp]
	mov rdi, r12
	call strstr
	test eax, eax
	je .Lad365
	lea rsi, [rip + aOcp]
	mov rdi, r12
	call strstr
	test eax, eax
	je .Lad365
	lea rsi, [rip + a1252]
	mov rdi, r12
	call strcmp
	test eax, eax
	jne .Lad3d9
.Lad365:
	mov qword ptr [rbp - 48], rbx
	test r15, r15
	sete al
	xor r13d, r13d
	lea rbx, [rip + c_runtime_pointer_1efc50]
.Lad379:
	test al, 1
	mov al, 1
	jne .Lad3a4
	mov r12, qword ptr [r13 + rbx]
	mov rdi, r12
	call strlen
	cmp rax, r15
	jne .Lad3b0
	mov rdi, r12
	mov rsi, r14
	mov rdx, r15
	call strcasecmp
	test eax, eax
	sete al
.Lad3a4:
	add r13, 8
	cmp r13, 56
	jne .Lad379
	jmp .Lad3c7
.Lad3b0:
	add r13, 8
	xor eax, eax
	cmp r13, 56
	jne .Lad379
	jmp .Lad3db
.Lad3be:
	mov word ptr [rbx], 67
.Lad3c3:
	mov al, 1
	jmp .Lad3db
.Lad3c7:
	test al, al
	je .Lad3d9
	mov rdi, r14
	call strlen
	cmp rax, 47
	jbe .Lad3ea
.Lad3d9:
	xor eax, eax
.Lad3db:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lad3ea:
	lea rsi, [rip + aEnglishUnitedS]
	test r15, r15
	je .Lad421
	cmp r15, 21
	mov rbx, qword ptr [rbp - 48]
	je .Lad425
	lea rsi, [rip + aEnglish]
	mov rdi, r14
	mov rdx, r15
	call strcasecmp
	test eax, eax
	lea rsi, [rip + aEnglishUnitedS]
	cmovne rsi, r14
	jmp .Lad425
.Lad421:
	mov rbx, qword ptr [rbp - 48]
.Lad425:
	mov rdi, rbx
	call copy_string_bounded_import
	jmp .Lad3c3
	.size parse_locale_name, . - parse_locale_name
.endif

// Wide form of setlocale.
.ifndef FROM_C__wsetlocale
	.section .text._wsetlocale,"ax",@progbits
	.globl _wsetlocale
	.type _wsetlocale,@function
_wsetlocale:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 304
	mov ebx, edi
	test rsi, rsi
	je .Lad473
	mov rax, -1
.Lad44b:
	cmp word ptr [rsi + 2*rax + 2], 0
	lea rax, [rax + 1]
	jne .Lad44b
	lea r14, [rbp - 320]
	mov ecx, 300
	mov rdi, rsi
	mov rsi, rax
	mov rdx, r14
	call convert_utf16_to_utf8_a7116
	jmp .Lad476
.Lad473:
	xor r14d, r14d
.Lad476:
	mov edi, ebx
	mov rsi, r14
	call setlocale
	test rax, rax
	je .Lad4ac
	mov r14, rax
	mov rdi, rax
	call strlen
	lea rbx, [rip + c_runtime_data_3c5290]
	mov ecx, 300
	mov rdi, r14
	mov rsi, rax
	mov rdx, rbx
	call convert_utf8_to_utf16_a81b7
	jmp .Lad4ae
.Lad4ac:
	xor ebx, ebx
.Lad4ae:
	mov rax, rbx
	add rsp, 304
	pop rbx
	pop r14
	pop rbp
	ret
	.size _wsetlocale, . - _wsetlocale
.endif

// Sets the per thread locale switch and returns the old value.
.ifndef FROM_C__configthreadlocale
	.section .text._configthreadlocale,"ax",@progbits
	.globl _configthreadlocale
	.type _configthreadlocale,@function
_configthreadlocale:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + c_runtime_int_1efc88]
	lea ecx, [rdi - 1]
	cmp ecx, 1
	ja .Lad4d7
	mov dword ptr [rip + c_runtime_int_1efc88], edi
	jmp .Lad4df
.Lad4d7:
	xor ecx, ecx
	neg edi
	sbb ecx, ecx
	or eax, ecx
.Lad4df:
	pop rbp
	ret
	.size _configthreadlocale, . - _configthreadlocale
.endif

// Checks the name and creates a locale object.
.ifndef FROM_C__create_locale
	.section .text._create_locale,"ax",@progbits
	.globl _create_locale
	.type _create_locale,@function
_create_locale:
	test rsi, rsi
	.byte 0x74,0x5d
	mov rax, -1
.Lad4ed:
	cmp byte ptr [rsi + rax + 1], 0
	lea rax, [rax + 1]
	jne .Lad4ed
	.size _create_locale, . - _create_locale
.endif

// Returns the shared locale object if the narrow name is valid.
.ifndef FROM_C_make_locale_from_name
	.section .text.make_locale_from_name,"ax",@progbits
	.globl make_locale_from_name
	.type make_locale_from_name,@function
make_locale_from_name:
	push rbp
	mov rbp, rsp
	sub rsp, 160
	lea rdx, [rbp - 160]
	mov ecx, 100
	mov rdi, rsi
	mov rsi, rax
	call copy_utf8_text_bounded
	cmp rax, 99
	ja .Lad546
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 48]
	call parse_locale_name
	mov ecx, eax
	lea rdx, [rip + c_runtime_data_3c54f0]
	xor eax, eax
	test cl, cl
	cmovne rax, rdx
	jmp .Lad548
	.globl inside_ad543
inside_ad543:
	xor eax, eax
	ret
.Lad546:
	xor eax, eax
.Lad548:
	add rsp, 160
	pop rbp
	ret
	.size make_locale_from_name, . - make_locale_from_name
.endif

// Checks the wide name and creates a locale object.
.ifndef FROM_C__wcreate_locale
	.section .text._wcreate_locale,"ax",@progbits
	.globl _wcreate_locale
	.type _wcreate_locale,@function
_wcreate_locale:
	test rsi, rsi
	.byte 0x74,0x5e
	mov rax, -1
.Lad55d:
	cmp word ptr [rsi + 2*rax + 2], 0
	lea rax, [rax + 1]
	jne .Lad55d
	.size _wcreate_locale, . - _wcreate_locale
.endif

// Returns the shared locale object if the wide name is valid.
.ifndef FROM_C_make_locale_from_wide_name
	.section .text.make_locale_from_wide_name,"ax",@progbits
	.globl make_locale_from_wide_name
	.type make_locale_from_wide_name,@function
make_locale_from_wide_name:
	push rbp
	mov rbp, rsp
	sub rsp, 160
	lea rdx, [rbp - 160]
	mov ecx, 100
	mov rdi, rsi
	mov rsi, rax
	call convert_utf16_to_utf8_a7116
	cmp rax, 99
	ja .Lad5b7
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 48]
	call parse_locale_name
	mov ecx, eax
	lea rdx, [rip + c_runtime_data_3c54f0]
	xor eax, eax
	test cl, cl
	cmovne rax, rdx
	jmp .Lad5b9
	.globl inside_ad5b4
inside_ad5b4:
	xor eax, eax
	ret
.Lad5b7:
	xor eax, eax
.Lad5b9:
	add rsp, 160
	pop rbp
	ret
	.size make_locale_from_wide_name, . - make_locale_from_wide_name
.endif

// Returns the shared locale object.
.ifndef FROM_C__get_current_locale
	.section .text._get_current_locale,"ax",@progbits
	.globl _get_current_locale
	.type _get_current_locale,@function
_get_current_locale:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_data_3c54f0]
	pop rbp
	ret
	.size _get_current_locale, . - _get_current_locale
.endif

// Returns the longest character length of the locale.
.ifndef FROM_C____mb_cur_max_func
	.section .text.___mb_cur_max_func,"ax",@progbits
	.globl ___mb_cur_max_func
	.type ___mb_cur_max_func,@function
___mb_cur_max_func:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + c_runtime_int_1ef938]
	pop rbp
	ret
	.size ___mb_cur_max_func, . - ___mb_cur_max_func
.endif

// Returns the code page 65001.
.ifndef FROM_C____lc_codepage_func
	.section .text.___lc_codepage_func,"ax",@progbits
	.globl ___lc_codepage_func
	.type ___lc_codepage_func,@function
___lc_codepage_func:
	push rbp
	mov rbp, rsp
	mov eax, 65001
	pop rbp
	ret
	.size ___lc_codepage_func, . - ___lc_codepage_func
.endif

// Returns zero as the collate code page.
.ifndef FROM_C____lc_collate_cp_func
	.section .text.___lc_collate_cp_func,"ax",@progbits
	.globl ___lc_collate_cp_func
	.type ___lc_collate_cp_func,@function
___lc_collate_cp_func:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size ___lc_collate_cp_func, . - ___lc_collate_cp_func
.endif

// Accepts default and UTF-8 code pages only.
.ifndef FROM_C__setmbcp
	.section .text._setmbcp,"ax",@progbits
	.globl _setmbcp
	.type _setmbcp,@function
_setmbcp:
	xor eax, eax
	lea ecx, [rdi + 4]
	cmp ecx, 5
	jae .Lad5f9
.Lad5f8:
	ret
.Lad5f9:
	cmp edi, 65001
	je .Lad5f8
	.size _setmbcp, . - _setmbcp
.endif

// Returns minus one for another code page.
.ifndef FROM_C_refuse_bad_code_page
	.section .text.refuse_bad_code_page,"ax",@progbits
	.globl refuse_bad_code_page
	.type refuse_bad_code_page,@function
refuse_bad_code_page:
	push rbp
	mov rbp, rsp
	mov edi, 22
	call set_errno_value
	mov eax, 4294967295
	pop rbp
	ret
	.size refuse_bad_code_page, . - refuse_bad_code_page
.endif

// Unsure: returns the pointer to a runtime table.
.ifndef FROM_C_get_locale_table_pointer
	.section .text.get_locale_table_pointer,"ax",@progbits
	.globl get_locale_table_pointer
	.type get_locale_table_pointer,@function
get_locale_table_pointer:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_data_3c5130]
	pop rbp
	ret
	.size get_locale_table_pointer, . - get_locale_table_pointer
.endif

// Returns the pointer to the narrow program path.
.ifndef FROM_C___p__pgmptr
	.section .text.__p__pgmptr,"ax",@progbits
	.globl __p__pgmptr
	.type __p__pgmptr,@function
__p__pgmptr:
	push rbp
	mov rbp, rsp
	call ensure_program_path_built
	lea rax, [rip + c_runtime_pointer_1ef950]
	pop rbp
	ret
	.size __p__pgmptr, . - __p__pgmptr
.endif

// Builds the program path once.
.ifndef FROM_C_ensure_program_path_built
	.section .text.ensure_program_path_built,"ax",@progbits
	.globl ensure_program_path_built
	.type ensure_program_path_built,@function
ensure_program_path_built:
	cmp byte ptr [rip + c_runtime_byte_3c5500], 0
	.byte 0x74,0x01
	ret
	.size ensure_program_path_built, . - ensure_program_path_built
.endif

// Joins the GoodLoader folder and game.exe and makes the wide copy.
.ifndef FROM_C_build_program_path
	.section .text.build_program_path,"ax",@progbits
	.globl build_program_path
	.type build_program_path,@function
build_program_path:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rip + c_runtime_byte_3c5500]
	lea rdx, [rip + aSS_1]
	lea rcx, [rip + aCGoodloader_2]
	lea r8, [rip + aGameExe_0]
	mov esi, 80
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	mov rdi, rbx
	call strlen
	lea rdx, [rip + c_runtime_data_3c5550]
	mov ecx, 80
	mov rdi, rbx
	mov rsi, rax
	add rsp, 8
	pop rbx
	pop rbp
	jmp convert_utf8_to_utf16_a81b7
	.size build_program_path, . - build_program_path
.endif

// Returns the pointer to the wide program path.
.ifndef FROM_C___p__wpgmptr
	.section .text.__p__wpgmptr,"ax",@progbits
	.globl __p__wpgmptr
	.type __p__wpgmptr,@function
__p__wpgmptr:
	push rbp
	mov rbp, rsp
	call ensure_program_path_built
	lea rax, [rip + c_runtime_pointer_1ef958]
	pop rbp
	ret
	.size __p__wpgmptr, . - __p__wpgmptr
.endif

// Writes the narrow program path to the output.
.ifndef FROM_C__get_pgmptr
	.section .text._get_pgmptr,"ax",@progbits
	.globl _get_pgmptr
	.type _get_pgmptr,@function
_get_pgmptr:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .Lad6c8
	mov rbx, rdi
	call ensure_program_path_built
	mov rax, qword ptr [rip + c_runtime_pointer_1ef950]
	mov qword ptr [rbx], rax
	xor ebx, ebx
	jmp .Lad6d7
.Lad6c8:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Lad6d7:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _get_pgmptr, . - _get_pgmptr
.endif

// Writes the wide program path to the output.
.ifndef FROM_C__get_wpgmptr
	.section .text._get_wpgmptr,"ax",@progbits
	.globl _get_wpgmptr
	.type _get_wpgmptr,@function
_get_wpgmptr:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .Lad701
	mov rbx, rdi
	call ensure_program_path_built
	mov rax, qword ptr [rip + c_runtime_pointer_1ef958]
	mov qword ptr [rbx], rax
	xor ebx, ebx
	jmp .Lad710
.Lad701:
	mov ebx, 22
	mov edi, 22
	call set_errno_value
.Lad710:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _get_wpgmptr, . - _get_wpgmptr
.endif

// Switches the %n output on or off and returns the old state.
.ifndef FROM_C__set_printf_count_output
	.section .text._set_printf_count_output,"ax",@progbits
	.globl _set_printf_count_output
	.type _set_printf_count_output,@function
_set_printf_count_output:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + c_runtime_byte_3c00b0]
	test edi, edi
	setne byte ptr [rip + c_runtime_byte_3c00b0]
	pop rbp
	ret
	.size _set_printf_count_output, . - _set_printf_count_output
.endif

// Returns whether %n output is on.
.ifndef FROM_C__get_printf_count_output
	.section .text._get_printf_count_output,"ax",@progbits
	.globl _get_printf_count_output
	.type _get_printf_count_output,@function
_get_printf_count_output:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + c_runtime_byte_3c00b0]
	pop rbp
	ret
	.size _get_printf_count_output, . - _get_printf_count_output
.endif

// Calls Beep.
.ifndef FROM_C__beep
	.section .text._beep,"ax",@progbits
	.globl _beep
	.type _beep,@function
_beep:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov ebx, esi
	mov r14d, edi
	lea rdi, [rip + aBeep]
	call find_builtin_windows_function
	mov ecx, r14d
	mov edx, ebx
	call rax
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size _beep, . - _beep
.endif

// Calls SetErrorMode.
.ifndef FROM_C__seterrormode
	.section .text._seterrormode,"ax",@progbits
	.globl _seterrormode
	.type _seterrormode,@function
_seterrormode:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	lea rdi, [rip + aSeterrormode]
	call find_builtin_windows_function
	mov ecx, ebx
	call rax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size _seterrormode, . - _seterrormode
.endif

// Loads a library with LoadLibraryA.
.ifndef FROM_C__loaddll
	.section .text._loaddll,"ax",@progbits
	.globl _loaddll
	.type _loaddll,@function
_loaddll:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rdi, [rip + aLoadlibrarya]
	call find_builtin_windows_function
	mov rcx, rbx
	call rax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size _loaddll, . - _loaddll
.endif

// Frees a library and returns whether it failed.
.ifndef FROM_C__unloaddll
	.section .text._unloaddll,"ax",@progbits
	.globl _unloaddll
	.type _unloaddll,@function
_unloaddll:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rdi, [rip + aFreelibrary]
	call find_builtin_windows_function
	mov rcx, rbx
	call rax
	xor ecx, ecx
	test eax, eax
	sete cl
	mov eax, ecx
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size _unloaddll, . - _unloaddll
.endif

// Looks up a function by name or number with GetProcAddress.
.ifndef FROM_C__getdllprocaddr
	.section .text._getdllprocaddr,"ax",@progbits
	.globl _getdllprocaddr
	.type _getdllprocaddr,@function
_getdllprocaddr:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	lea rdi, [rip + aGetprocaddress]
	call find_builtin_windows_function
	test r14, r14
	cmovne rbx, r14
	mov rcx, r15
	mov rdx, rbx
	call rax
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _getdllprocaddr, . - _getdllprocaddr
.endif

// Returns a table of names used by the function lookup.
.ifndef FROM_C_get_multibyte_export_table
	.section .text.get_multibyte_export_table,"ax",@progbits
	.globl get_multibyte_export_table
	.type get_multibyte_export_table,@function
get_multibyte_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1efc90]
	pop rbp
	ret
	int3
	lea rax, [rip + mbrtowc]
	jmp inside_434d7
	lea rax, [rip + mbrtoc32]
	jmp inside_434d7
	lea rax, [rip + mbrlen]
	jmp inside_434d7
	.size get_multibyte_export_table, . - get_multibyte_export_table
.endif

// Converts one wide character to bytes.
.ifndef FROM_C_wcrtomb
	.section .text.wcrtomb,"ax",@progbits
	.globl wcrtomb
	.type wcrtomb,@function
wcrtomb:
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
	movzx esi, dx
	mov rdi, rcx
	mov rdx, r8
	call c16rtomb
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
	lea rax, [rip + inside_ae7bf]
	jmp inside_434d7
	.size wcrtomb, . - wcrtomb
.endif

// Converts one wide character into a sized buffer.
.ifndef FROM_C_wcrtomb_s
	.section .text.wcrtomb_s,"ax",@progbits
	.globl wcrtomb_s
	.type wcrtomb_s,@function
wcrtomb_s:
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
	mov r14, r8
	mov rbx, rdx
	mov r15, rcx
	mov rdx, qword ptr [rbp + 48]
	test rbx, rbx
	lea rdi, [rbp - 212]
	cmove rdi, rbx
	movzx esi, r9w
	call c16rtomb
	test r15, r15
	je .Lada8f
	mov qword ptr [r15], rax
.Lada8f:
	cmp rax, -1
	je .Ladab9
	xor r15d, r15d
	test rbx, rbx
	je .Ladad5
	cmp rax, r14
	jbe .Ladac3
	test r14, r14
	je .Ladaaa
	mov byte ptr [rbx], 0
.Ladaaa:
	mov edi, 34
	call set_errno_value
	mov r15d, eax
	jmp .Ladad5
.Ladab9:
	call _errno
	mov r15d, dword ptr [rax]
	jmp .Ladad5
.Ladac3:
	lea rsi, [rbp - 212]
	mov rdi, rbx
	mov rdx, rax
	call memcpy_import
.Ladad5:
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + mbsrtowcs]
	jmp inside_434d7
	lea rax, [rip + wcsrtombs]
	jmp inside_434d7
	lea rax, [rip + mbsrtowcs_s]
	jmp inside_434d7
	lea rax, [rip + wcsrtombs_s]
	jmp inside_434d7
	lea rax, [rip + _mbsinc]
	jmp inside_434d7
	lea rax, [rip + _mbsdec]
	jmp inside_434d7
	lea rax, [rip + _mbsnextc]
	jmp inside_434d7
	lea rax, [rip + _mbsninc]
	jmp inside_434d7
	lea rax, [rip + _mbsnbcnt]
	jmp inside_434d7
	lea rax, [rip + _wcsncnt]
	jmp inside_434d7
	lea rax, [rip + _mbstrnlen]
	jmp inside_434d7
	lea rax, [rip + _mbsspnp]
	jmp inside_434d7
	lea rax, [rip + _mbccpy]
	jmp inside_434d7
	lea rax, [rip + _mbccpy_s]
	jmp inside_434d7
	.size wcrtomb_s, . - wcrtomb_s
.endif

// Returns minus one for a control byte.
.ifndef FROM_C__mbbtype
	.section .text._mbbtype,"ax",@progbits
	.globl _mbbtype
	.type _mbbtype,@function
_mbbtype:
	push rbp
	mov rbp, rsp
	cmp cl, 32
	setb al
	cmp cl, 127
	sete cl
	or cl, al
	movzx eax, cl
	neg eax
	pop rbp
	ret
	int3
	lea rax, [rip + _mbsbtype]
	jmp inside_434d7
	lea rax, [rip + _mbctolower]
	jmp inside_434d7
	lea rax, [rip + _mbctoupper]
	jmp inside_434d7
	lea rax, [rip + _mbctohira]
	jmp inside_434d7
	lea rax, [rip + _ismbblead]
	jmp inside_434d7
	lea rax, [rip + __p__mbctype]
	jmp inside_434d7
	lea rax, [rip + __p__mbcasemap]
	jmp inside_434d7
	.size _mbbtype, . - _mbbtype
.endif

// Looks up the mask of a character class name.
.ifndef FROM_C_wctype
	.section .text.wctype,"ax",@progbits
	.globl wctype
	.type wctype,@function
wctype:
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
	mov rbx, rcx
	mov r14d, 8
	lea r15, [rip + c_runtime_pointer_1f0230]
.Ladc9f:
	mov rdi, qword ptr [r14 + r15 - 8]
	mov rsi, rbx
	call strcmp
	test eax, eax
	je .Ladcc1
	add r14, 16
	cmp r14, 200
	jne .Ladc9f
	xor eax, eax
	jmp .Ladcc6
.Ladcc1:
	movzx eax, word ptr [r14 + r15]
.Ladcc6:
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
	.size wctype, . - wctype
.endif

// Looks up a character mapping by name.
.ifndef FROM_C_wctrans
	.section .text.wctrans,"ax",@progbits
	.globl wctrans
	.type wctrans,@function
wctrans:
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
	mov rbx, rcx
	lea rsi, [rip + aTolower]
	mov rdi, rcx
	call strcmp
	test eax, eax
	je .Ladd90
	lea rsi, [rip + aToupper]
	mov rdi, rbx
	call strcmp
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	sete al
	jmp .Ladd94
.Ladd90:
	mov ax, 2
.Ladd94:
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
	.size wctrans, . - wctrans
.endif

// Applies towlower or towupper by mapping number.
.ifndef FROM_C_towctrans
	.section .text.towctrans,"ax",@progbits
	.globl towctrans
	.type towctrans,@function
towctrans:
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
	mov r14d, edx
	mov ebx, ecx
	cmp byte ptr [rip + c_runtime_byte_3c5838], 0
	je .Ladea5
.Lade36:
	cmp byte ptr [rip + c_runtime_byte_3c5848], 1
	jne .Ladec4
	mov rax, qword ptr [rip + c_runtime_long_3c5840]
.Lade4a:
	cmp r14w, 1
	je .Lade58
	mov rax, qword ptr [rip + c_runtime_long_3c5830]
.Lade58:
	mov ecx, ebx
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
	jmp rax
.Ladea5:
	lea rdi, [rip + aTowlower]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3c5830], rax
	mov byte ptr [rip + c_runtime_byte_3c5838], 1
	jmp .Lade36
.Ladec4:
	lea rdi, [rip + aTowupper]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3c5840], rax
	mov byte ptr [rip + c_runtime_byte_3c5848], 1
	jmp .Lade4a
	int3
	lea rax, [rip + __toascii]
	jmp inside_434d7
	.size towctrans, . - towctrans
.endif

// Tests for an ASCII wide character.
.ifndef FROM_C_iswascii
	.section .text.iswascii,"ax",@progbits
	.globl iswascii
	.type iswascii,@function
iswascii:
	push rbp
	mov rbp, rsp
	movzx ecx, cx
	xor eax, eax
	cmp ecx, 128
	setb al
	pop rbp
	ret
	lea rax, [rip + __iscsym]
	jmp inside_434d7
	lea rax, [rip + __iscsymf]
	jmp inside_434d7
	.size iswascii, . - iswascii
.endif

// Tests for a wide identifier character.
.ifndef FROM_C___iswcsym
	.section .text.__iswcsym,"ax",@progbits
	.globl __iswcsym
	.type __iswcsym,@function
__iswcsym:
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
	mov ebx, ecx
	cmp byte ptr [rip + c_runtime_byte_3c5858], 1
	jne .Ladfd9
	mov rax, qword ptr [rip + c_runtime_long_3c5850]
.Ladf78:
	mov ecx, ebx
	mov dx, 263
	call rax
	test eax, eax
	setne al
	cmp bx, 95
	sete cl
	or cl, al
	movzx eax, cl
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
.Ladfd9:
	lea rdi, [rip + aIswctype]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3c5850], rax
	mov byte ptr [rip + c_runtime_byte_3c5858], 1
	jmp .Ladf78
	int3
	.size __iswcsym, . - __iswcsym
.endif

// Tests for a wide character that may start an identifier.
.ifndef FROM_C___iswcsymf
	.section .text.__iswcsymf,"ax",@progbits
	.globl __iswcsymf
	.type __iswcsymf,@function
__iswcsymf:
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
	mov ebx, ecx
	cmp byte ptr [rip + c_runtime_byte_3c5868], 1
	jne .Lae0b3
	mov rax, qword ptr [rip + c_runtime_long_3c5860]
.Lae052:
	mov ecx, ebx
	mov dx, 259
	call rax
	test eax, eax
	setne al
	cmp bx, 95
	sete cl
	or cl, al
	movzx eax, cl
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
.Lae0b3:
	lea rdi, [rip + aIswctype]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3c5860], rax
	mov byte ptr [rip + c_runtime_byte_3c5868], 1
	jmp .Lae052
	int3
	.size __iswcsymf, . - __iswcsymf
.endif

// Converts a number to digits in the thread's buffer.
.ifndef FROM_C__ecvt
	.section .text._ecvt,"ax",@progbits
	.globl _ecvt
	.type _ecvt,@function
_ecvt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 176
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
	mov r15, r8
	mov r12d, edx
	movsd qword ptr [rbp - 216], xmm0
	call _errno
	lea rdi, [rax + 185]
	xor ebx, ebx
	mov esi, 400
	movsd xmm0, qword ptr [rbp - 216]
	mov edx, r12d
	mov rcx, r15
	mov r8, r14
	xor r9d, r9d
	call convert_number_to_digits
	test eax, eax
	jne .Lae173
	call _errno
	mov rbx, rax
	add rbx, 185
.Lae173:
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
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size _ecvt, . - _ecvt
.endif

// Converts a number to fixed digits in the thread's buffer.
.ifndef FROM_C__fcvt
	.section .text._fcvt,"ax",@progbits
	.globl _fcvt
	.type _fcvt,@function
_fcvt:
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
	mov rbx, r9
	mov r14, r8
	mov r15d, edx
	movsd qword ptr [rbp - 216], xmm0
	call _errno
	lea rdi, [rax + 185]
	mov esi, 400
	movsd xmm0, qword ptr [rbp - 216]
	mov edx, r15d
	mov rcx, r14
	mov r8, rbx
	mov r9d, 1
	call convert_number_to_digits
	test eax, eax
	je .Lae25f
	xor eax, eax
	jmp .Lae26a
.Lae25f:
	call _errno
	add rax, 185
.Lae26a:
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
	int3
	.size _fcvt, . - _fcvt
.endif

// Formats a number with given precision into a buffer.
.ifndef FROM_C__gcvt
	.section .text._gcvt,"ax",@progbits
	.globl _gcvt
	.type _gcvt,@function
_gcvt:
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
	mov esi, 400
	mov rdi, r8
	call format_general_number
	xor ecx, ecx
	test eax, eax
	cmove rcx, rbx
	mov rax, rcx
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
	int3
	.size _gcvt, . - _gcvt
.endif

// Converts a number to digits into a sized buffer.
.ifndef FROM_C__ecvt_s
	.section .text._ecvt_s,"ax",@progbits
	.globl _ecvt_s
	.type _ecvt_s,@function
_ecvt_s:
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
	mov r8, qword ptr [rbp + 56]
	mov rdi, rcx
	mov rsi, rdx
	mov edx, r9d
	mov rcx, rax
	xor r9d, r9d
	call convert_number_to_digits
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
	.size _ecvt_s, . - _ecvt_s
.endif

// Converts a number to fixed digits into a sized buffer.
.ifndef FROM_C__fcvt_s
	.section .text._fcvt_s,"ax",@progbits
	.globl _fcvt_s
	.type _fcvt_s,@function
_fcvt_s:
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
	mov r8, qword ptr [rbp + 56]
	mov rdi, rcx
	mov rsi, rdx
	mov edx, r9d
	mov rcx, rax
	mov r9d, 1
	call convert_number_to_digits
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
	.size _fcvt_s, . - _fcvt_s
.endif

// Formats a number into a sized buffer.
.ifndef FROM_C__gcvt_s
	.section .text._gcvt_s,"ax",@progbits
	.globl _gcvt_s
	.type _gcvt_s,@function
_gcvt_s:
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
	mov rdi, rcx
	mov rsi, rdx
	mov edx, r9d
	call format_general_number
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
	lea rax, [rip + _atodbl]
	jmp inside_434d7
	lea rax, [rip + _atoflt]
	jmp inside_434d7
	lea rax, [rip + _atoldbl]
	jmp inside_434d7
	lea rax, [rip + _memccpy]
	jmp inside_434d7
	lea rax, [rip + _swab]
	jmp inside_434d7
	lea rax, [rip + memcpy_s]
	jmp inside_434d7
	lea rax, [rip + _strnset]
	jmp inside_434d7
	lea rax, [rip + _wcsnset]
	jmp inside_434d7
	lea rax, [rip + _strset_s]
	jmp inside_434d7
	lea rax, [rip + _wcsset_s]
	jmp inside_434d7
	lea rax, [rip + _strnset_s]
	jmp inside_434d7
	lea rax, [rip + _wcsnset_s]
	jmp inside_434d7
	lea rax, [rip + _lfind]
	jmp inside_434d7
	lea rax, [rip + _lsearch]
	jmp inside_434d7
	lea rax, [rip + _lfind_s]
	jmp inside_434d7
	lea rax, [rip + _lsearch_s]
	jmp inside_434d7
	.size _gcvt_s, . - _gcvt_s
.endif

// Converts one UTF-8 character to UTF-16, returning surrogates over two calls.
.ifndef FROM_C_mbrtowc
	.section .text.mbrtowc,"ax",@progbits
	.globl mbrtowc
	.type mbrtowc,@function
mbrtowc:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	test rcx, rcx
	lea r14, [rip + c_runtime_data_3c5800]
	cmovne r14, rcx
	test rsi, rsi
	je .Lae694
	mov rbx, rdi
	cmp word ptr [r14 + 6], -1
	je .Lae69f
	lea rdi, [rbp - 20]
	mov rcx, r14
	call decode_utf8_restartable
	cmp rax, -3
	ja .Lae6b9
	mov ecx, dword ptr [rbp - 20]
	cmp ecx, 65536
	jb .Lae682
	mov edx, ecx
	and edx, 1023
	or edx, 56320
	mov dword ptr [r14], edx
	mov dword ptr [r14 + 4], 4294901760
	shr ecx, 10
	add ecx, 55232
.Lae682:
	test rbx, rbx
	je .Lae68a
	mov word ptr [rbx], cx
.Lae68a:
	xor edx, edx
	test ecx, ecx
	cmove rax, rdx
	jmp .Lae6b9
.Lae694:
	mov qword ptr [r14], 0
	xor eax, eax
	jmp .Lae6b9
.Lae69f:
	test rbx, rbx
	je .Lae6ab
	movzx eax, word ptr [r14]
	mov word ptr [rbx], ax
.Lae6ab:
	mov qword ptr [r14], 0
	mov rax, -3
.Lae6b9:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size mbrtowc, . - mbrtowc
.endif

// Converts one UTF-8 character to a code point.
.ifndef FROM_C_mbrtoc32
	.section .text.mbrtoc32,"ax",@progbits
	.globl mbrtoc32
	.type mbrtoc32,@function
mbrtoc32:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rcx
	test rcx, rcx
	lea rcx, [rip + c_runtime_data_3c5808]
	cmovne rcx, rax
	test rsi, rsi
	je .Lae704
	mov rbx, rdi
	lea rdi, [rbp - 12]
	call decode_utf8_restartable
	cmp rax, -3
	ja .Lae70d
	mov ecx, dword ptr [rbp - 12]
	test rbx, rbx
	je .Lae6fa
	mov dword ptr [rbx], ecx
.Lae6fa:
	xor edx, edx
	test ecx, ecx
	cmove rax, rdx
	jmp .Lae70d
.Lae704:
	mov qword ptr [rcx], 0
	xor eax, eax
.Lae70d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size mbrtoc32, . - mbrtoc32
.endif

// Returns the byte length of the next character.
.ifndef FROM_C_mbrlen
	.section .text.mbrlen,"ax",@progbits
	.globl mbrlen
	.type mbrlen,@function
mbrlen:
	push rbp
	mov rbp, rsp
	mov rax, rsi
	mov rsi, rdi
	test rdx, rdx
	lea rcx, [rip + c_runtime_data_3c5810]
	cmovne rcx, rdx
	xor edi, edi
	mov rdx, rax
	pop rbp
	jmp mbrtowc
	.size mbrlen, . - mbrlen
.endif

// Converts one UTF-16 unit to UTF-8, joining surrogate pairs.
.ifndef FROM_C_c16rtomb
	.section .text.c16rtomb,"ax",@progbits
	.globl c16rtomb
	.type c16rtomb,@function
c16rtomb:
	mov rax, rdx
	test rdx, rdx
	lea rdx, [rip + c_runtime_data_3c5818]
	cmovne rdx, rax
	test rdi, rdi
	je .Lae77c
	movzx eax, si
	mov ecx, eax
	and ecx, 64512
	cmp ecx, 56320
	sete r8b
	mov esi, dword ptr [rdx]
	test esi, esi
	sete r9b
	xor r9b, r8b
	.byte 0x74,0x1a
	cmp ecx, 55296
	.byte 0x75,0x30
	mov dword ptr [rdx], eax
	xor eax, eax
	ret
.Lae77c:
	mov qword ptr [rdx], 0
	mov eax, 1
	ret
	.size c16rtomb, . - c16rtomb
.endif

// Clears the state and returns the conversion error.
.ifndef FROM_C_fail_incomplete_surrogate
	.section .text.fail_incomplete_surrogate,"ax",@progbits
	.globl fail_incomplete_surrogate
	.type fail_incomplete_surrogate,@function
fail_incomplete_surrogate:
	push rbp
	mov rbp, rsp
	mov qword ptr [rdx], 0
	mov edi, 42
	call set_errno_value
	mov rax, -1
	pop rbp
	ret
	.globl inside_ae7a7
inside_ae7a7:
	shl esi, 10
	cmp ecx, 56320
	lea esi, [rax + rsi - 56613888]
	cmovne esi, eax
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_ae7bf
inside_ae7bf:
	test rdx, rdx
	je .Lae7cb
	mov qword ptr [rdx], 0
.Lae7cb:
	mov eax, 1
	test rdi, rdi
	je do_nothing_after_encoding
	cmp esi, 1114111
	.byte 0x77,0x19
	mov ecx, esi
	and ecx, 2095104
	cmp ecx, 55296
	.byte 0x74,0x09
	cmp esi, 127
	.byte 0x77,0x1b
	mov byte ptr [rdi], sil
	ret
	.size fail_incomplete_surrogate, . - fail_incomplete_surrogate
.endif

// Returns minus one.
.ifndef FROM_C_return_encoding_error
	.section .text.return_encoding_error,"ax",@progbits
	.globl return_encoding_error
	.type return_encoding_error,@function
return_encoding_error:
	push rbp
	mov rbp, rsp
	mov edi, 42
	call set_errno_value
	mov rax, -1
	pop rbp
	ret
	.globl inside_ae811
inside_ae811:
	cmp esi, 65536
	mov ecx, 3
	sbb ecx, 0
	cmp esi, 2048
	mov eax, 1
	cmovae eax, ecx
	mov edx, 32640
	mov ecx, eax
	shr edx, cl
	lea ecx, [rax + rax]
	lea ecx, [rcx + 2*rcx]
	mov r8d, esi
	shr r8d, cl
	or r8d, edx
	mov byte ptr [rdi], r8b
	lea rcx, [rax - 1]
	movq xmm0, rcx
	pshufd xmm2, xmm0, 68
	movd xmm0, eax
	pshufd xmm0, xmm0, 0
	pxor xmm2, xmmword ptr [rip + block_16c1e0]
	pshufd xmm1, xmm2, 160
	movdqa xmm3, xmmword ptr [rip + c_runtime_block_16bcb0]
	pshufd xmm5, xmm3, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm2, xmm2, 245
	pshufd xmm4, xmm3, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	pshuflw xmm6, xmm4, 232
	pcmpeqd xmm5, xmm5
	pxor xmm6, xmm5
	packssdw xmm6, xmm6
	movdqa xmm3, xmmword ptr [rip + c_runtime_block_16bcc0]
	paddd xmm3, xmm0
	movd ecx, xmm6
	test cl, 1
	je .Lae8cb
	movd ecx, xmm3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 1], dl
.Lae8cb:
	packssdw xmm4, xmm4
	pxor xmm4, xmm5
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 1
	test cl, 1
	je .Lae8fe
	pextrd ecx, xmm3, 1
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 2], dl
.Lae8fe:
	movdqa xmm4, xmmword ptr [rip + c_runtime_block_16bd70]
	pshufd xmm5, xmm4, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm4, xmm4, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	packssdw xmm6, xmm4
	pcmpeqd xmm5, xmm5
	pxor xmm6, xmm5
	packssdw xmm6, xmm6
	packsswb xmm6, xmm6
	pextrb ecx, xmm6, 2
	test cl, 1
	je .Lae953
	pextrd ecx, xmm3, 2
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 3], dl
.Lae953:
	pshufhw xmm4, xmm4, 132
	pxor xmm4, xmm5
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 3
	test cl, 1
	je .Lae987
	pextrd ecx, xmm3, 3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 4], dl
.Lae987:
	movdqa xmm3, xmmword ptr [rip + c_runtime_block_16b5e0]
	paddd xmm3, xmm0
	movdqa xmm4, xmmword ptr [rip + c_runtime_block_16c2c0]
	pshufd xmm5, xmm4, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm4, xmm4, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	pshuflw xmm6, xmm4, 232
	pcmpeqd xmm5, xmm5
	pxor xmm6, xmm5
	packssdw xmm6, xmm6
	packsswb xmm6, xmm6
	pextrb ecx, xmm6, 4
	test cl, 1
	je .Lae9e7
	movd ecx, xmm3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 5], dl
.Lae9e7:
	packssdw xmm4, xmm4
	pxor xmm4, xmm5
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 5
	test cl, 1
	je .Laea1a
	pextrd ecx, xmm3, 1
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 6], dl
.Laea1a:
	movdqa xmm4, xmmword ptr [rip + c_runtime_block_16bef0]
	pshufd xmm5, xmm4, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm4, xmm4, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	packssdw xmm6, xmm4
	pcmpeqd xmm5, xmm5
	pxor xmm6, xmm5
	packssdw xmm6, xmm6
	packsswb xmm6, xmm6
	pextrb ecx, xmm6, 6
	test cl, 1
	je .Laea6f
	pextrd ecx, xmm3, 2
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 7], dl
.Laea6f:
	pshufhw xmm4, xmm4, 132
	pxor xmm4, xmm5
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 7
	test cl, 1
	je .Laeaa3
	pextrd ecx, xmm3, 3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 8], dl
.Laeaa3:
	movdqa xmm3, xmmword ptr [rip + c_runtime_block_16c0c0]
	paddd xmm3, xmm0
	movdqa xmm4, xmmword ptr [rip + c_runtime_block_16b500]
	pshufd xmm5, xmm4, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm4, xmm4, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	pshuflw xmm6, xmm4, 232
	pcmpeqd xmm5, xmm5
	pxor xmm6, xmm5
	packssdw xmm6, xmm6
	packsswb xmm6, xmm6
	pextrb ecx, xmm6, 8
	test cl, 1
	je .Laeb03
	movd ecx, xmm3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 9], dl
.Laeb03:
	packssdw xmm4, xmm4
	pxor xmm4, xmm5
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 9
	test cl, 1
	je .Laeb36
	pextrd ecx, xmm3, 1
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 10], dl
.Laeb36:
	movdqa xmm4, xmmword ptr [rip + c_runtime_block_16bd00]
	pshufd xmm5, xmm4, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm4, xmm4, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	packssdw xmm6, xmm4
	pcmpeqd xmm5, xmm5
	pxor xmm6, xmm5
	packssdw xmm6, xmm6
	packsswb xmm6, xmm6
	pextrb ecx, xmm6, 10
	test cl, 1
	je .Laeb8b
	pextrd ecx, xmm3, 2
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 11], dl
.Laeb8b:
	pshufhw xmm4, xmm4, 132
	pxor xmm4, xmm5
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 11
	test cl, 1
	je .Laebbf
	pextrd ecx, xmm3, 3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 12], dl
.Laebbf:
	paddd xmm0, xmmword ptr [rip + c_runtime_block_16b800]
	movdqa xmm3, xmmword ptr [rip + c_runtime_block_16b440]
	pshufd xmm4, xmm3, 160
	pcmpgtd xmm4, xmm1
	pshufd xmm3, xmm3, 245
	pcmpeqd xmm3, xmm2
	pand xmm3, xmm4
	pshuflw xmm5, xmm3, 232
	pcmpeqd xmm4, xmm4
	pxor xmm5, xmm4
	packssdw xmm5, xmm5
	packsswb xmm5, xmm5
	pextrb ecx, xmm5, 12
	test cl, 1
	je .Laec1b
	movd ecx, xmm0
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 13], dl
.Laec1b:
	packssdw xmm3, xmm3
	pxor xmm3, xmm4
	packssdw xmm3, xmm3
	packsswb xmm3, xmm3
	pextrb ecx, xmm3, 13
	test cl, 1
	je .Laec4e
	pextrd ecx, xmm0, 1
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 14], dl
.Laec4e:
	inc eax
	movdqa xmm3, xmmword ptr [rip + c_runtime_block_16be30]
	pshufd xmm4, xmm3, 160
	pcmpgtd xmm4, xmm1
	pshufd xmm1, xmm3, 245
	pcmpeqd xmm1, xmm2
	pand xmm1, xmm4
	packssdw xmm3, xmm1
	pcmpeqd xmm2, xmm2
	pxor xmm3, xmm2
	packssdw xmm3, xmm3
	packsswb xmm3, xmm3
	pextrb ecx, xmm3, 14
	test cl, 1
	je .Laeca5
	pextrd ecx, xmm0, 2
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, esi
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rdi + 15], dl
.Laeca5:
	pshufhw xmm1, xmm1, 132
	pxor xmm1, xmm2
	packssdw xmm1, xmm1
	packsswb xmm1, xmm1
	pextrb ecx, xmm1, 15
	test cl, 1
	.byte 0x74,0x19
	pextrd ecx, xmm0, 3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	shr esi, cl
	and sil, 63
	or sil, -128
	mov byte ptr [rdi + 16], sil
	.size return_encoding_error, . - return_encoding_error
.endif

// Unsure: empty routine called while encoding.
.ifndef FROM_C_do_nothing_after_encoding
	.section .text.do_nothing_after_encoding,"ax",@progbits
	.globl do_nothing_after_encoding
	.type do_nothing_after_encoding,@function
do_nothing_after_encoding:
	ret
	.size do_nothing_after_encoding, . - do_nothing_after_encoding
.endif

// Converts a multibyte string to wide text with restartable state.
.ifndef FROM_C_mbsrtowcs
	.section .text.mbsrtowcs,"ax",@progbits
	.globl mbsrtowcs
	.type mbsrtowcs,@function
mbsrtowcs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, rdx
	mov r12, rdi
	test rcx, rcx
	lea rbx, [rip + c_runtime_data_3c5820]
	cmovne rbx, rcx
	mov qword ptr [rbp - 56], rsi
	mov r15, qword ptr [rsi]
	test rdi, rdi
	je .Laed16
	test r13, r13
	jne .Laed16
	xor r14d, r14d
	jmp .Laed74
.Laed16:
	xor r14d, r14d
.Laed19:
	mov edx, 4
	lea rdi, [rbp - 42]
	mov rsi, r15
	mov rcx, rbx
	call mbrtowc
	cmp rax, -2
	jae .Laed5e
	test r12, r12
	je .Laed41
	movzx ecx, word ptr [rbp - 42]
	mov word ptr [r12 + 2*r14], cx
.Laed41:
	cmp rax, -3
	je .Laed4f
	test rax, rax
	je .Laed6c
	add r15, rax
.Laed4f:
	inc r14
	test r12, r12
	je .Laed19
	cmp r14, r13
	jb .Laed19
	jmp .Laed74
.Laed5e:
	mov r14, -1
	test r12, r12
	jne .Laed74
	jmp .Laed7b
.Laed6c:
	test r12, r12
	je .Laed7b
	xor r15d, r15d
.Laed74:
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax], r15
.Laed7b:
	mov rax, r14
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size mbsrtowcs, . - mbsrtowcs
.endif

// Converts a wide string to multibyte text with restartable state.
.ifndef FROM_C_wcsrtombs
	.section .text.wcsrtombs,"ax",@progbits
	.globl wcsrtombs
	.type wcsrtombs,@function
wcsrtombs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 56], rdx
	test rcx, rcx
	lea r14, [rip + c_runtime_data_3c5828]
	cmovne r14, rcx
	mov rbx, rdi
	mov qword ptr [rbp - 72], rsi
	mov r12, qword ptr [rsi]
	mov r15, qword ptr [r14]
	movzx esi, word ptr [r12]
	lea rdi, [rbp - 44]
	mov rdx, r14
	call c16rtomb
	cmp rax, -1
	je .Laede7
	test rbx, rbx
	mov rcx, rbx
	je .Laedef
	cmp rax, qword ptr [rbp - 56]
	jbe .Laedef
	xor r13d, r13d
	jmp .Laee63
.Laede7:
	mov rax, rbx
	jmp .Laee6f
.Laedef:
	lea r8, [rbp - 44]
	xor ebx, ebx
	mov rdx, rax
	mov qword ptr [rbp - 64], rcx
.Laedfc:
	mov r13, rax
	test rcx, rcx
	je .Laee1e
	lea rdi, [rcx + rbx]
	mov rsi, r8
	call memcpy_import
	lea r8, [rbp - 44]
	cmp word ptr [r12], 0
	jne .Laee26
	jmp .Laee94
.Laee1e:
	cmp word ptr [r12], 0
	je .Laee82
.Laee26:
	mov r15, qword ptr [r14]
	movzx esi, word ptr [r12 + 2]
	add r12, 2
	mov rdi, r8
	mov rdx, r14
	call c16rtomb
	cmp rax, -1
	je .Laee6b
	mov rdx, rax
	add rax, r13
	mov rbx, r13
	mov rcx, qword ptr [rbp - 64]
	test rcx, rcx
	lea r8, [rbp - 44]
	je .Laedfc
	mov rbx, r13
	cmp rax, qword ptr [rbp - 56]
	jbe .Laedfc
.Laee63:
	mov qword ptr [r14], r15
	mov rbx, r13
	jmp .Laee7b
.Laee6b:
	mov rax, qword ptr [rbp - 64]
.Laee6f:
	mov rbx, -1
	test rax, rax
	je .Laee82
.Laee7b:
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rax], r12
.Laee82:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Laee94:
	xor r12d, r12d
	jmp .Laee7b
	.size wcsrtombs, . - wcsrtombs
.endif

// Converts to wide text with a sized buffer and checks.
.ifndef FROM_C_mbsrtowcs_s
	.section .text.mbsrtowcs_s,"ax",@progbits
	.globl mbsrtowcs_s
	.type mbsrtowcs_s,@function
mbsrtowcs_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, r8
	mov r14, rcx
	mov r15, rdx
	mov r12, rsi
	mov rbx, rdi
	test rdi, rdi
	je .Laeec5
	mov qword ptr [rbx], 0
.Laeec5:
	test r14, r14
	je .Laeef0
	mov rax, qword ptr [r14]
	test rax, rax
	je .Laeef0
	test r12, r12
	sete cl
	test r15, r15
	setne dl
	xor dl, cl
	je .Laeef0
	mov qword ptr [rbp - 48], rax
	test r9, r9
	je .Laef08
	mov rax, qword ptr [r9]
	jmp .Laef0a
.Laeef0:
	mov edi, 22
.Laeef5:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Laef08:
	xor eax, eax
.Laef0a:
	mov qword ptr [rbp - 56], rax
	test r12, r12
	je .Laef5e
	cmp r13, r15
	mov rdx, r15
	cmovb rdx, r13
	lea rsi, [rbp - 48]
	mov rdi, r12
	mov rcx, r9
	call mbsrtowcs
	cmp rax, -1
	je .Laef7a
	mov rcx, qword ptr [rbp - 48]
	cmp rax, r15
	jne .Laef8b
	test rcx, rcx
	je .Laef8b
	lea rax, [r15 - 1]
	xor edx, edx
	cmp r13, -1
	cmove rdx, rax
	mov word ptr [r12 + 2*rdx], 0
	je .Laefb5
	mov edi, 34
	jmp .Laeef5
.Laef5e:
	xor r13d, r13d
	lea rsi, [rbp - 48]
	lea rcx, [rbp - 56]
	xor edi, edi
	xor edx, edx
	call mbsrtowcs
	cmp rax, -1
	jne .Laef98
	jmp .Laef81
.Laef7a:
	mov word ptr [r12], 0
.Laef81:
	call _errno
	mov r13d, dword ptr [rax]
	jmp .Laefa3
.Laef8b:
	xor r13d, r13d
	mov word ptr [r12 + 2*rax], 0
	mov qword ptr [r14], rcx
.Laef98:
	test rbx, rbx
	je .Laefa3
	inc rax
	mov qword ptr [rbx], rax
.Laefa3:
	mov eax, r13d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Laefb5:
	mov qword ptr [r14], rcx
	mov r13d, 80
	test rbx, rbx
	je .Laefa3
	mov qword ptr [rbx], r15
	jmp .Laefa3
	.size mbsrtowcs_s, . - mbsrtowcs_s
.endif

// Converts to multibyte text with a sized buffer and checks.
.ifndef FROM_C_wcsrtombs_s
	.section .text.wcsrtombs_s,"ax",@progbits
	.globl wcsrtombs_s
	.type wcsrtombs_s,@function
wcsrtombs_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, r8
	mov r14, rcx
	mov r15, rdx
	mov r12, rsi
	mov rbx, rdi
	test rdi, rdi
	je .Laeff4
	mov qword ptr [rbx], 0
.Laeff4:
	test r14, r14
	je .Laf01f
	mov rax, qword ptr [r14]
	test rax, rax
	je .Laf01f
	test r12, r12
	sete cl
	test r15, r15
	setne dl
	xor dl, cl
	je .Laf01f
	mov qword ptr [rbp - 48], rax
	test r9, r9
	je .Laf037
	mov rax, qword ptr [r9]
	jmp .Laf039
.Laf01f:
	mov edi, 22
.Laf024:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Laf037:
	xor eax, eax
.Laf039:
	mov qword ptr [rbp - 56], rax
	test r12, r12
	je .Laf08b
	cmp r13, r15
	mov rdx, r15
	cmovb rdx, r13
	lea rsi, [rbp - 48]
	mov rdi, r12
	mov rcx, r9
	call wcsrtombs
	cmp rax, -1
	je .Laf0a7
	mov rcx, qword ptr [rbp - 48]
	cmp rax, r15
	jne .Laf0b6
	test rcx, rcx
	je .Laf0b6
	lea rax, [r15 - 1]
	xor edx, edx
	cmp r13, -1
	cmove rdx, rax
	mov byte ptr [r12 + rdx], 0
	je .Laf0de
	mov edi, 34
	jmp .Laf024
.Laf08b:
	xor r13d, r13d
	lea rsi, [rbp - 48]
	lea rcx, [rbp - 56]
	xor edi, edi
	xor edx, edx
	call wcsrtombs
	cmp rax, -1
	jne .Laf0c1
	jmp .Laf0ac
.Laf0a7:
	mov byte ptr [r12], 0
.Laf0ac:
	call _errno
	mov r13d, dword ptr [rax]
	jmp .Laf0cc
.Laf0b6:
	xor r13d, r13d
	mov byte ptr [r12 + rax], 0
	mov qword ptr [r14], rcx
.Laf0c1:
	test rbx, rbx
	je .Laf0cc
	inc rax
	mov qword ptr [rbx], rax
.Laf0cc:
	mov eax, r13d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Laf0de:
	mov qword ptr [r14], rcx
	mov r13d, 80
	test rbx, rbx
	je .Laf0cc
	mov qword ptr [rbx], r15
	jmp .Laf0cc
	.size wcsrtombs_s, . - wcsrtombs_s
.endif

// Returns the next byte position.
.ifndef FROM_C__mbsinc
	.section .text._mbsinc,"ax",@progbits
	.globl _mbsinc
	.type _mbsinc,@function
_mbsinc:
	push rbp
	mov rbp, rsp
	lea rax, [rdi + 1]
	pop rbp
	ret
	.size _mbsinc, . - _mbsinc
.endif

// Returns the previous byte position or null.
.ifndef FROM_C__mbsdec
	.section .text._mbsdec,"ax",@progbits
	.globl _mbsdec
	.type _mbsdec,@function
_mbsdec:
	push rbp
	mov rbp, rsp
	lea rcx, [rsi - 1]
	xor eax, eax
	cmp rsi, rdi
	cmova rax, rcx
	pop rbp
	ret
	.size _mbsdec, . - _mbsdec
.endif

// Returns the byte at the pointer.
.ifndef FROM_C__mbsnextc
	.section .text._mbsnextc,"ax",@progbits
	.globl _mbsnextc
	.type _mbsnextc,@function
_mbsnextc:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rdi]
	pop rbp
	ret
	.size _mbsnextc, . - _mbsnextc
.endif

// Advances up to a count of bytes without passing the end.
.ifndef FROM_C__mbsninc
	.section .text._mbsninc,"ax",@progbits
	.globl _mbsninc
	.type _mbsninc,@function
_mbsninc:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Laf140
	mov rax, rdi
	xor ecx, ecx
	test rsi, rsi
	je .Laf13b
.Laf12a:
	cmp byte ptr [rax + rcx], 0
	je .Laf13b
	inc rcx
	cmp rsi, rcx
	jne .Laf12a
	mov rcx, rsi
.Laf13b:
	add rax, rcx
	jmp .Laf142
.Laf140:
	xor eax, eax
.Laf142:
	pop rbp
	ret
	.size _mbsninc, . - _mbsninc
.endif

// Counts bytes up to a limit.
.ifndef FROM_C__mbsnbcnt
	.section .text._mbsnbcnt,"ax",@progbits
	.globl _mbsnbcnt
	.type _mbsnbcnt,@function
_mbsnbcnt:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .Laf167
	test rsi, rsi
	je .Laf167
	xor eax, eax
.Laf156:
	cmp byte ptr [rdi + rax], 0
	je .Laf167
	inc rax
	cmp rsi, rax
	jne .Laf156
	mov rax, rsi
.Laf167:
	pop rbp
	ret
	.size _mbsnbcnt, . - _mbsnbcnt
.endif

// Counts wide characters up to a limit.
.ifndef FROM_C__wcsncnt
	.section .text._wcsncnt,"ax",@progbits
	.globl _wcsncnt
	.type _wcsncnt,@function
_wcsncnt:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .Laf18d
	test rsi, rsi
	je .Laf18d
	xor eax, eax
.Laf17b:
	cmp word ptr [rdi + 2*rax], 0
	je .Laf18d
	inc rax
	cmp rsi, rax
	jne .Laf17b
	mov rax, rsi
.Laf18d:
	pop rbp
	ret
	.size _wcsncnt, . - _wcsncnt
.endif

// Counts UTF-8 characters within a byte limit.
.ifndef FROM_C__mbstrnlen
	.section .text._mbstrnlen,"ax",@progbits
	.globl _mbstrnlen
	.type _mbstrnlen,@function
_mbstrnlen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov qword ptr [rbp - 40], 0
	xor r15d, r15d
	test rdi, rdi
	je .Laf1f0
	test rsi, rsi
	je .Laf1f0
	mov rbx, rdi
	xor r14d, r14d
.Laf1b9:
	cmp byte ptr [rbx + r14], 0
	je .Laf1cd
	inc r14
	cmp rsi, r14
	jne .Laf1b9
	mov r14, rsi
	jmp .Laf1d2
.Laf1cd:
	test r14, r14
	je .Laf200
.Laf1d2:
	xor r15d, r15d
	lea r12, [rbp - 40]
.Laf1d9:
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r12
	call decode_utf8_character
	inc r15
	cmp qword ptr [rbp - 40], r14
	jb .Laf1d9
.Laf1f0:
	mov rax, r15
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Laf200:
	xor r15d, r15d
	jmp .Laf1f0
	.size _mbstrnlen, . - _mbstrnlen
.endif

// Returns the first character not in the set.
.ifndef FROM_C__mbsspnp
	.section .text._mbsspnp,"ax",@progbits
	.globl _mbsspnp
	.type _mbsspnp,@function
_mbsspnp:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov al, byte ptr [rdi]
	test al, al
	je .Laf232
	mov r14, rsi
	mov rbx, rdi
.Laf218:
	movsx esi, al
	mov rdi, r14
	call strchr
	test rax, rax
	je .Laf234
	mov al, byte ptr [rbx + 1]
	inc rbx
	test al, al
	jne .Laf218
.Laf232:
	xor ebx, ebx
.Laf234:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size _mbsspnp, . - _mbsspnp
.endif

// Copies one byte character.
.ifndef FROM_C__mbccpy
	.section .text._mbccpy,"ax",@progbits
	.globl _mbccpy
	.type _mbccpy,@function
_mbccpy:
	push rbp
	mov rbp, rsp
	mov al, byte ptr [rsi]
	mov byte ptr [rdi], al
	pop rbp
	ret
	.size _mbccpy, . - _mbccpy
.endif

// Copies one byte character with checks.
.ifndef FROM_C__mbccpy_s
	.section .text._mbccpy_s,"ax",@progbits
	.globl _mbccpy_s
	.type _mbccpy_s,@function
_mbccpy_s:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Laf26c
	test rsi, rsi
	je .Laf26c
	test rcx, rcx
	je .Laf26c
	mov al, byte ptr [rcx]
	mov byte ptr [rdi], al
	test rdx, rdx
	je .Laf268
	mov dword ptr [rdx], 1
.Laf268:
	xor eax, eax
	pop rbp
	ret
.Laf26c:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size _mbccpy_s, . - _mbccpy_s
.endif

// Returns whether the byte at a position is a control byte.
.ifndef FROM_C__mbsbtype
	.section .text._mbsbtype,"ax",@progbits
	.globl _mbsbtype
	.type _mbsbtype,@function
_mbsbtype:
	push rbp
	mov rbp, rsp
	mov rcx, rsi
	mov eax, 4294967295
	inc rcx
	je .Laf2b8
	lea r8, [rsi + 1]
	xor edx, edx
.Laf28e:
	cmp byte ptr [rdi + rdx], 0
	je .Laf29f
	inc rdx
	cmp r8, rdx
	jne .Laf28e
	mov rdx, rcx
.Laf29f:
	cmp rdx, rsi
	jbe .Laf2b8
	mov al, byte ptr [rdi + rsi]
	cmp al, 32
	setb cl
	cmp al, 127
	sete al
	or al, cl
	movzx eax, al
	neg eax
.Laf2b8:
	pop rbp
	ret
	.size _mbsbtype, . - _mbsbtype
.endif

// Lowers an ASCII letter.
.ifndef FROM_C__mbctolower
	.section .text._mbctolower,"ax",@progbits
	.globl _mbctolower
	.type _mbctolower,@function
_mbctolower:
	push rbp
	mov rbp, rsp
	lea ecx, [rdi - 65]
	lea eax, [rdi + 32]
	cmp ecx, 26
	cmovae eax, edi
	pop rbp
	ret
	.size _mbctolower, . - _mbctolower
.endif

// Uppers an ASCII letter.
.ifndef FROM_C__mbctoupper
	.section .text._mbctoupper,"ax",@progbits
	.globl _mbctoupper
	.type _mbctoupper,@function
_mbctoupper:
	push rbp
	mov rbp, rsp
	lea ecx, [rdi - 97]
	lea eax, [rdi - 32]
	cmp ecx, 26
	cmovae eax, edi
	pop rbp
	ret
	.size _mbctoupper, . - _mbctoupper
.endif

// Returns the character unchanged.
.ifndef FROM_C__mbctohira
	.section .text._mbctohira,"ax",@progbits
	.globl _mbctohira
	.type _mbctohira,@function
_mbctohira:
	push rbp
	mov rbp, rsp
	mov eax, edi
	pop rbp
	ret
	.size _mbctohira, . - _mbctohira
.endif

// Reports that a byte is never a lead byte.
.ifndef FROM_C__ismbblead
	.section .text._ismbblead,"ax",@progbits
	.globl _ismbblead
	.type _ismbblead,@function
_ismbblead:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size _ismbblead, . - _ismbblead
.endif

// Returns the pointer to the byte type table.
.ifndef FROM_C___p__mbctype
	.section .text.__p__mbctype,"ax",@progbits
	.globl __p__mbctype
	.type __p__mbctype,@function
__p__mbctype:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1f0220]
	pop rbp
	ret
	.size __p__mbctype, . - __p__mbctype
.endif

// Returns the pointer to the byte case table.
.ifndef FROM_C___p__mbcasemap
	.section .text.__p__mbcasemap,"ax",@progbits
	.globl __p__mbcasemap
	.type __p__mbcasemap,@function
__p__mbcasemap:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1f0228]
	pop rbp
	ret
	.size __p__mbcasemap, . - __p__mbcasemap
.endif

// Keeps the low seven bits.
.ifndef FROM_C___toascii
	.section .text.__toascii,"ax",@progbits
	.globl __toascii
	.type __toascii,@function
__toascii:
	push rbp
	mov rbp, rsp
	mov eax, edi
	and eax, 127
	pop rbp
	ret
	.size __toascii, . - __toascii
.endif

// Tests for an identifier character.
.ifndef FROM_C___iscsym
	.section .text.__iscsym,"ax",@progbits
	.globl __iscsym
	.type __iscsym,@function
__iscsym:
	push rbp
	mov rbp, rsp
	mov eax, edi
	or eax, 32
	add eax, -97
	cmp eax, 26
	setb al
	cmp edi, 95
	sete cl
	add edi, -48
	cmp edi, 10
	setb dl
	or dl, cl
	or dl, al
	movzx eax, dl
	pop rbp
	ret
	.size __iscsym, . - __iscsym
.endif

// Tests for a character that may start an identifier.
.ifndef FROM_C___iscsymf
	.section .text.__iscsymf,"ax",@progbits
	.globl __iscsymf
	.type __iscsymf,@function
__iscsymf:
	push rbp
	mov rbp, rsp
	mov eax, edi
	or eax, 32
	add eax, -97
	cmp eax, 26
	setb al
	cmp edi, 95
	sete cl
	or cl, al
	movzx eax, cl
	pop rbp
	ret
	.size __iscsymf, . - __iscsymf
.endif

// Produces digit string, exponent and sign for the ecvt and fcvt family.
.ifndef FROM_C_convert_number_to_digits
	.section .text.convert_number_to_digits,"ax",@progbits
	.globl convert_number_to_digits
	.type convert_number_to_digits,@function
convert_number_to_digits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 840
	test rdi, rdi
	je .Laf3eb
	mov r13, rsi
	test rsi, rsi
	je .Laf3eb
	mov r12, rcx
	test rcx, rcx
	je .Laf3eb
	test r8, r8
	je .Laf3eb
	mov r14d, r9d
	movapd xmm1, xmm0
	mov rbx, rdi
	xor ecx, ecx
	movmskpd edi, xmm0
	and edi, 1
	test edx, edx
	mov eax, 0
	cmovg eax, edx
	mov esi, 340
	cmp eax, esi
	cmovae eax, esi
	mov byte ptr [rbx], 0
	mov dword ptr [r12], ecx
	mov dword ptr [r8], edi
	movapd xmm0, xmmword ptr [rip + block_16b0e0]
	movapd xmmword ptr [rbp - 64], xmm1
	andpd xmm0, xmm1
	test r14b, r14b
	mov dword ptr [rbp - 44], edx
	je .Laf406
	lea rdx, [rip + c_runtime_text_15a208]
	lea rdi, [rbp - 480]
	mov esi, 400
	mov ecx, eax
	jmp .Laf420
.Laf3eb:
	mov edi, 22
.Laf3f0:
	add rsp, 840
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Laf406:
	dec eax
	test edx, edx
	cmovg ecx, eax
	lea rdx, [rip + aE]
	lea rdi, [rbp - 480]
	mov esi, 400
.Laf420:
	mov al, 1
	call measure_text_length_import
	mov r15b, byte ptr [rbp - 480]
	lea eax, [r15 - 58]
	cmp al, -11
	ja .Laf483
	movapd xmm0, xmmword ptr [rbp - 64]
	ucomisd xmm0, xmm0
	mov dword ptr [r12], 1
	lea rax, [rip + a1Qnan]
	lea rcx, [rip + a1Inf]
	cmovp rcx, rax
	lea rdx, [rip + aS_5]
	xor r14d, r14d
	mov rdi, rbx
	mov rsi, r13
	xor eax, eax
	call measure_text_length_import
	cmp eax, r13d
	jl .Laf5c4
	mov edi, 34
	jmp .Laf3f0
.Laf483:
	mov qword ptr [rbp - 72], r13
	lea r13, [rbp - 480]
	mov rdi, r13
	mov esi, 101
	call strchr
	cmp r13, rax
	je .Laf4dd
	lea rcx, [rbp - 479]
	xor r13d, r13d
	movapd xmm1, xmmword ptr [rbp - 64]
.Laf4af:
	cmp r15b, 46
	jne .Laf4c0
	test r14b, r14b
	je .Laf4cb
	mov dword ptr [r12], r13d
	jmp .Laf4cb
.Laf4c0:
	mov byte ptr [rbp + r13 - 880], r15b
	inc r13
.Laf4cb:
	cmp rcx, rax
	je .Laf4e5
	mov r15b, byte ptr [rcx]
	inc rcx
	test r15b, r15b
	jne .Laf4af
	jmp .Laf4e5
.Laf4dd:
	xor r13d, r13d
	movapd xmm1, xmmword ptr [rbp - 64]
.Laf4e5:
	test r14b, r14b
	je .Laf54b
	lea rdi, [rbp - 480]
	mov esi, 46
	call strchr
	test rax, rax
	mov r14d, dword ptr [rbp - 44]
	jne .Laf508
	mov dword ptr [r12], r13d
.Laf508:
	xor eax, eax
	test r13, r13
	movapd xmm1, xmmword ptr [rbp - 64]
	je .Laf55f
	xor ecx, ecx
	xorpd xmm0, xmm0
.Laf51a:
	cmp byte ptr [rbp + rcx - 880], 48
	jne .Laf561
	ucomisd xmm1, xmm0
	mov edx, dword ptr [r12]
	jne .Laf538
	jp .Laf538
	movsxd rsi, edx
	cmp rcx, rsi
	jae .Laf561
.Laf538:
	inc rcx
	dec edx
	mov dword ptr [r12], edx
	cmp r13, rcx
	jne .Laf51a
	mov rcx, r13
	jmp .Laf561
.Laf54b:
	xorpd xmm0, xmm0
	ucomisd xmm1, xmm0
	mov r14d, dword ptr [rbp - 44]
	jne .Laf572
	jp .Laf572
	xor eax, eax
	jmp .Laf57f
.Laf55f:
	xor ecx, ecx
.Laf561:
	xorpd xmm0, xmm0
	ucomisd xmm1, xmm0
	mov rdx, r13
	jne .Laf587
	jnp .Laf583
	jmp .Laf587
.Laf572:
	inc rax
	mov rdi, rax
	call forward_to_libc_1a8
	inc eax
.Laf57f:
	xor edx, edx
	xor ecx, ecx
.Laf583:
	mov dword ptr [r12], eax
.Laf587:
	test r14d, r14d
	cmovle r13, rdx
	sub r13, rcx
	cmp r13, qword ptr [rbp - 72]
	jae .Laf5b7
	lea rsi, [rcx + rbp]
	add rsi, -880
	mov rdi, rbx
	mov rdx, r13
	call memcpy_import
	mov byte ptr [rbx + r13], 0
	xor r14d, r14d
	jmp .Laf5c4
.Laf5b7:
	mov edi, 34
	call set_errno_value
	mov r14d, eax
.Laf5c4:
	mov eax, r14d
	add rsp, 840
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size convert_number_to_digits, . - convert_number_to_digits
.endif

// Formats a number in general form, keeping a decimal point.
.ifndef FROM_C_format_general_number
	.section .text.format_general_number,"ax",@progbits
	.globl format_general_number
	.type format_general_number,@function
format_general_number:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	test rdi, rdi
	je .Laf6e2
	mov r14, rsi
	test rsi, rsi
	je .Laf6e2
	mov rbx, rdi
	mov eax, 340
	cmp edx, eax
	cmovl eax, edx
	cmp eax, 2
	mov ecx, 1
	cmovge ecx, eax
	lea rdx, [rip + aG]
	lea r15, [rbp - 448]
	mov esi, 400
	mov rdi, r15
	mov al, 1
	call measure_text_length_import
	mov r13d, eax
	lea rsi, [rip + aEn]
	mov rdi, r15
	call find_first_delimiter_char
	test rax, rax
	je .Laf6fd
	lea r12, [rbp - 448]
	mov rdi, r12
	mov esi, 101
	call strchr
	test rax, rax
	je .Laf70d
	mov r15, rax
	lea rdi, [rax + 1]
	call forward_to_libc_1a8
	mov r13d, eax
	mov rdi, r12
	mov r12, r15
	sub r12, rdi
	mov esi, 46
	mov rdx, r12
	call snprintf
	mov esi, 400
	sub rsi, r12
	test rax, rax
	lea rax, [rip + text_15b13b]
	lea rcx, [rip + data_15b0c2]
	cmove rcx, rax
	mov eax, r13d
	shr eax, 31
	lea r8d, [2*rax + 43]
	mov r9d, r13d
	neg r9d
	cmovs r9d, r13d
	lea rdx, [rip + aSeC03d]
	mov rdi, r15
	xor eax, eax
	call measure_text_length_import
	mov r13d, eax
	add r13d, r12d
	jmp .Laf70d
.Laf6e2:
	mov edi, 22
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Laf6fd:
	movsxd rax, r13d
	inc r13d
	mov word ptr [rbp + rax - 448], 46
.Laf70d:
	movsxd rdx, r13d
	cmp rdx, r14
	jae .Laf72b
	inc rdx
	lea rsi, [rbp - 448]
	mov rdi, rbx
	call memcpy_import
	xor eax, eax
	jmp .Laf738
.Laf72b:
	mov byte ptr [rbx], 0
	mov edi, 34
	call set_errno_value
.Laf738:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size format_general_number, . - format_general_number
.endif

// Parses a double with strtod and reports overflow or underflow.
.ifndef FROM_C__atodbl
	.section .text._atodbl,"ax",@progbits
	.globl _atodbl
	.type _atodbl,@function
_atodbl:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3c5878], 0
	je .Laf7d0
.Laf768:
	call _errno
	mov r15d, dword ptr [rax]
	call _errno
	xor r12d, r12d
	mov dword ptr [rax], r12d
	mov rcx, r14
	xor edx, edx
	call qword ptr [rip + c_runtime_long_3c5870]
	movaps xmmword ptr [rbp - 48], xmm0
	call _errno
	mov r14d, dword ptr [rax]
	call _errno
	mov dword ptr [rax], r15d
	movapd xmm0, xmmword ptr [rbp - 48]
	movsd qword ptr [rbx], xmm0
	andpd xmm0, xmmword ptr [rip + block_16b0e0]
	ucomisd xmm0, qword ptr [rip + long_16d0d0]
	mov eax, 0
	adc eax, 3
	cmp r14d, 34
	cmovne eax, r12d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Laf7d0:
	lea rdi, [rip + aStrtod]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3c5870], rax
	mov byte ptr [rip + c_runtime_byte_3c5878], 1
	jmp .Laf768
	.size _atodbl, . - _atodbl
.endif

// Parses a float with strtod and reports range errors.
.ifndef FROM_C__atoflt
	.section .text._atoflt,"ax",@progbits
	.globl _atoflt
	.type _atoflt,@function
_atoflt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3c5888], 0
	je .Laf88f
.Laf80f:
	call _errno
	mov r15d, dword ptr [rax]
	call _errno
	mov dword ptr [rax], 0
	mov rcx, r14
	xor edx, edx
	call qword ptr [rip + c_runtime_long_3c5880]
	movaps xmmword ptr [rbp - 48], xmm0
	call _errno
	mov r14d, dword ptr [rax]
	call _errno
	mov dword ptr [rax], r15d
	movaps xmm1, xmmword ptr [rbp - 48]
	xorps xmm0, xmm0
	cvtsd2ss xmm0, xmm1
	movss dword ptr [rbx], xmm0
	andps xmm1, xmmword ptr [rip + block_16b0e0]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	xor eax, eax
	cmp r14d, 34
	sete al
	shl eax, 2
	ucomiss xmm0, dword ptr [rip + int_16c7dc]
	mov ecx, 3
	cmovae eax, ecx
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	cmovae eax, ecx
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Laf88f:
	lea rdi, [rip + aStrtod]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3c5880], rax
	mov byte ptr [rip + c_runtime_byte_3c5888], 1
	jmp .Laf80f
	.size _atoflt, . - _atoflt
.endif

// Parses a long double with strtod and reports range errors.
.ifndef FROM_C__atoldbl
	.section .text._atoldbl,"ax",@progbits
	.globl _atoldbl
	.type _atoldbl,@function
_atoldbl:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3c5898], 0
	je .Laf93a
.Laf8cc:
	call _errno
	mov r12d, dword ptr [rax]
	call _errno
	xor r15d, r15d
	mov dword ptr [rax], r15d
	mov rcx, r14
	xor edx, edx
	call qword ptr [rip + c_runtime_long_3c5890]
	movaps xmmword ptr [rbp - 64], xmm0
	call _errno
	mov r14d, dword ptr [rax]
	call _errno
	mov dword ptr [rax], r12d
	movapd xmm0, xmmword ptr [rbp - 64]
	movsd qword ptr [rbp - 40], xmm0
	andpd xmm0, xmmword ptr [rip + block_16b0e0]
	fld qword ptr [rbp - 40]
	ucomisd xmm0, qword ptr [rip + long_16d0d0]
	fstp tbyte ptr [rbx]
	mov eax, 0
	adc eax, 3
	cmp r14d, 34
	cmovne eax, r15d
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Laf93a:
	lea rdi, [rip + aStrtod]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3c5890], rax
	mov byte ptr [rip + c_runtime_byte_3c5898], 1
	jmp .Laf8cc
	.size _atoldbl, . - _atoldbl
.endif

// Copies bytes up to and including a given byte.
.ifndef FROM_C__memccpy
	.section .text._memccpy,"ax",@progbits
	.globl _memccpy
	.type _memccpy,@function
_memccpy:
	push rbp
	mov rbp, rsp
	test ecx, ecx
	je .Laf97f
	mov ecx, ecx
	xor eax, eax
	xor r8d, r8d
.Laf968:
	mov r9b, byte ptr [rsi + r8]
	mov byte ptr [rdi + r8], r9b
	cmp r9b, dl
	je .Laf983
	inc r8
	cmp ecx, r8d
	jne .Laf968
	jmp .Laf98a
.Laf97f:
	xor eax, eax
	jmp .Laf98a
.Laf983:
	lea rax, [rdi + r8]
	inc rax
.Laf98a:
	pop rbp
	ret
	.size _memccpy, . - _memccpy
.endif

// Swaps each pair of bytes while copying.
.ifndef FROM_C__swab
	.section .text._swab,"ax",@progbits
	.globl _swab
	.type _swab,@function
_swab:
	push rbp
	mov rbp, rsp
	cmp edx, 2
	jl .Laf9b2
	add edx, 2
	xor eax, eax
.Laf99a:
	movzx ecx, word ptr [rdi + rax]
	rol cx, 8
	mov word ptr [rsi + rax], cx
	add rax, 2
	add edx, -2
	cmp edx, 3
	ja .Laf99a
.Laf9b2:
	pop rbp
	ret
	.size _swab, . - _swab
.endif

// Checks sizes before copying a block.
.ifndef FROM_C_memcpy_s
	.section .text.memcpy_s,"ax",@progbits
	.globl memcpy_s
	.type memcpy_s,@function
memcpy_s:
	test rcx, rcx
	.byte 0x74,0x36
	test rdi, rdi
	je .Laf9d2
	test rdx, rdx
	je .Laf9d2
	cmp rcx, rsi
	.byte 0x76,0x14
	mov edi, 34
	jmp set_errno_value
.Laf9d2:
	mov edi, 22
	jmp set_errno_value
	.size memcpy_s, . - memcpy_s
.endif

// Copies the block and returns success.
.ifndef FROM_C_copy_checked_memory
	.section .text.copy_checked_memory,"ax",@progbits
	.globl copy_checked_memory
	.type copy_checked_memory,@function
copy_checked_memory:
	push rbp
	mov rbp, rsp
	add rcx, rcx
	mov rsi, rdx
	mov rdx, rcx
	call memmove
	pop rbp
	.globl inside_af9ef
inside_af9ef:
	xor eax, eax
	ret
	.size copy_checked_memory, . - copy_checked_memory
.endif

// Sets up to a count of characters of a string.
.ifndef FROM_C__strnset
	.section .text._strnset,"ax",@progbits
	.globl _strnset
	.type _strnset,@function
_strnset:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	test rdx, rdx
	je .Lafa12
	xor ecx, ecx
.Lafa00:
	cmp byte ptr [rax + rcx], 0
	je .Lafa12
	mov byte ptr [rax + rcx], sil
	inc rcx
	cmp rdx, rcx
	jne .Lafa00
.Lafa12:
	pop rbp
	ret
	.size _strnset, . - _strnset
.endif

// Sets up to a count of characters of a wide string.
.ifndef FROM_C__wcsnset
	.section .text._wcsnset,"ax",@progbits
	.globl _wcsnset
	.type _wcsnset,@function
_wcsnset:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	test rdx, rdx
	je .Lafa35
	xor ecx, ecx
.Lafa22:
	cmp word ptr [rax + 2*rcx], 0
	je .Lafa35
	mov word ptr [rax + 2*rcx], si
	inc rcx
	cmp rdx, rcx
	jne .Lafa22
.Lafa35:
	pop rbp
	ret
	.size _wcsnset, . - _wcsnset
.endif

// Fills a terminated string with one byte after checking it.
.ifndef FROM_C__strset_s
	.section .text._strset_s,"ax",@progbits
	.globl _strset_s
	.type _strset_s,@function
_strset_s:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Lafa73
	xor eax, eax
	test rsi, rsi
	je .Lafa57
.Lafa47:
	cmp byte ptr [rdi + rax], 0
	je .Lafa57
	inc rax
	cmp rsi, rax
	jne .Lafa47
	jmp .Lafa73
.Lafa57:
	cmp rax, rsi
	jae .Lafa73
	xor eax, eax
.Lafa5e:
	cmp byte ptr [rdi + rax], 0
	je .Lafa6f
	mov byte ptr [rdi + rax], dl
	inc rax
	cmp rsi, rax
	jne .Lafa5e
.Lafa6f:
	xor eax, eax
	pop rbp
	ret
.Lafa73:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size _strset_s, . - _strset_s
.endif

// Fills a terminated wide string with one character after checking it.
.ifndef FROM_C__wcsset_s
	.section .text._wcsset_s,"ax",@progbits
	.globl _wcsset_s
	.type _wcsset_s,@function
_wcsset_s:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Lafabd
	xor eax, eax
	test rsi, rsi
	je .Lafa9f
.Lafa8e:
	cmp word ptr [rdi + 2*rax], 0
	je .Lafa9f
	inc rax
	cmp rsi, rax
	jne .Lafa8e
	jmp .Lafabd
.Lafa9f:
	cmp rax, rsi
	jae .Lafabd
	xor eax, eax
.Lafaa6:
	cmp word ptr [rdi + 2*rax], 0
	je .Lafab9
	mov word ptr [rdi + 2*rax], dx
	inc rax
	cmp rsi, rax
	jne .Lafaa6
.Lafab9:
	xor eax, eax
	pop rbp
	ret
.Lafabd:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size _wcsset_s, . - _wcsset_s
.endif

// Sets a limited number of characters with checks.
.ifndef FROM_C__strnset_s
	.section .text._strnset_s,"ax",@progbits
	.globl _strnset_s
	.type _strnset_s,@function
_strnset_s:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Lafb09
	xor eax, eax
	test rsi, rsi
	je .Lafae8
.Lafad8:
	cmp byte ptr [rdi + rax], 0
	je .Lafae8
	inc rax
	cmp rsi, rax
	jne .Lafad8
	jmp .Lafb09
.Lafae8:
	cmp rax, rsi
	jae .Lafb09
	test rcx, rcx
	je .Lafb05
	xor eax, eax
.Lafaf4:
	cmp byte ptr [rdi + rax], 0
	je .Lafb05
	mov byte ptr [rdi + rax], dl
	inc rax
	cmp rcx, rax
	jne .Lafaf4
.Lafb05:
	xor eax, eax
	pop rbp
	ret
.Lafb09:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size _strnset_s, . - _strnset_s
.endif

// Sets a limited number of wide characters with checks.
.ifndef FROM_C__wcsnset_s
	.section .text._wcsnset_s,"ax",@progbits
	.globl _wcsnset_s
	.type _wcsnset_s,@function
_wcsnset_s:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Lafb58
	xor eax, eax
	test rsi, rsi
	je .Lafb35
.Lafb24:
	cmp word ptr [rdi + 2*rax], 0
	je .Lafb35
	inc rax
	cmp rsi, rax
	jne .Lafb24
	jmp .Lafb58
.Lafb35:
	cmp rax, rsi
	jae .Lafb58
	test rcx, rcx
	je .Lafb54
	xor eax, eax
.Lafb41:
	cmp word ptr [rdi + 2*rax], 0
	je .Lafb54
	mov word ptr [rdi + 2*rax], dx
	inc rax
	cmp rcx, rax
	jne .Lafb41
.Lafb54:
	xor eax, eax
	pop rbp
	ret
.Lafb58:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size _wcsnset_s, . - _wcsnset_s
.endif

// Searches an array item by item.
.ifndef FROM_C__lfind
	.section .text._lfind,"ax",@progbits
	.globl _lfind
	.type _lfind,@function
_lfind:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov ecx, ecx
	lea rax, [rbp - 24]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], 0
	mov byte ptr [rax + 16], 0
	mov r8, rax
	xor r9d, r9d
	call linear_search_array
	add rsp, 32
	pop rbp
	ret
	.size _lfind, . - _lfind
.endif

// Linear search that can append the key when it is missing.
.ifndef FROM_C_linear_search_array
	.section .text.linear_search_array,"ax",@progbits
	.globl linear_search_array
	.type linear_search_array,@function
linear_search_array:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	test rdi, rdi
	je .Lafc06
	mov r15, rdx
	test rdx, rdx
	je .Lafc06
	mov r14, rcx
	test rcx, rcx
	je .Lafc06
	mov r13, r8
	cmp qword ptr [r8], 0
	je .Lafc06
	mov r12d, r9d
	mov rbx, rsi
	mov rsi, rdi
	cmp dword ptr [r15], 0
	je .Lafc24
	xor edi, edi
.Lafbd1:
	cmp byte ptr [r13 + 16], 0
	mov rax, qword ptr [r13]
	je .Lafbea
	mov rcx, qword ptr [r13 + 8]
	mov rdx, rsi
	mov r8, rbx
	call rax
	jmp .Lafbf2
.Lafbea:
	mov rcx, rsi
	mov rdx, rbx
	call rax
.Lafbf2:
	test eax, eax
	je .Lafc12
	inc edi
	add rbx, r14
	mov eax, dword ptr [r15]
	cmp edi, eax
	jb .Lafbd1
	inc eax
	jmp .Lafc29
.Lafc06:
	mov edi, 22
	call set_errno_value
.Lafc10:
	xor ebx, ebx
.Lafc12:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lafc24:
	mov eax, 1
.Lafc29:
	test r12b, r12b
	je .Lafc10
	mov dword ptr [r15], eax
	mov rdi, rbx
	mov rdx, r14
	call memcpy_import
	jmp .Lafc12
	.size linear_search_array, . - linear_search_array
.endif

// Searches an array and appends the key when missing.
.ifndef FROM_C__lsearch
	.section .text._lsearch,"ax",@progbits
	.globl _lsearch
	.type _lsearch,@function
_lsearch:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov ecx, ecx
	lea rax, [rbp - 24]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], 0
	mov byte ptr [rax + 16], 0
	mov r8, rax
	mov r9d, 1
	call linear_search_array
	add rsp, 32
	pop rbp
	ret
	.size _lsearch, . - _lsearch
.endif

// Linear search with a context argument.
.ifndef FROM_C__lfind_s
	.section .text._lfind_s,"ax",@progbits
	.globl _lfind_s
	.type _lfind_s,@function
_lfind_s:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rax, [rbp - 24]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	mov byte ptr [rax + 16], 1
	mov r8, rax
	xor r9d, r9d
	call linear_search_array
	add rsp, 32
	pop rbp
	ret
	.size _lfind_s, . - _lfind_s
.endif

// Linear search with context that appends the key when missing.
.ifndef FROM_C__lsearch_s
	.section .text._lsearch_s,"ax",@progbits
	.globl _lsearch_s
	.type _lsearch_s,@function
_lsearch_s:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rax, [rbp - 24]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	mov byte ptr [rax + 16], 1
	mov r8, rax
	mov r9d, 1
	call linear_search_array
	add rsp, 32
	pop rbp
	ret
	.size _lsearch_s, . - _lsearch_s
.endif

// Returns a table of names used by the function lookup.
.ifndef FROM_C_get_string_export_table
	.section .text.get_string_export_table,"ax",@progbits
	.globl get_string_export_table
	.type get_string_export_table,@function
get_string_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1f02f0]
	pop rbp
	ret
	.size get_string_export_table, . - get_string_export_table
.endif

// Tests for a wide letter.
.ifndef FROM_C_iswalpha
	.section .text.iswalpha,"ax",@progbits
	.globl iswalpha
	.type iswalpha,@function
iswalpha:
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
	movzx edi, cx
	mov esi, 259
	call classify_wide_character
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
	.size iswalpha, . - iswalpha
.endif

// Tests for a wide upper case letter.
.ifndef FROM_C_iswupper
	.section .text.iswupper,"ax",@progbits
	.globl iswupper
	.type iswupper,@function
iswupper:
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
	movzx edi, cx
	mov esi, 1
	call classify_wide_character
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
	.size iswupper, . - iswupper
.endif

// Tests for a wide lower case letter.
.ifndef FROM_C_iswlower
	.section .text.iswlower,"ax",@progbits
	.globl iswlower
	.type iswlower,@function
iswlower:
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
	movzx edi, cx
	mov esi, 2
	call classify_wide_character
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
	.size iswlower, . - iswlower
.endif

// Tests for a wide digit.
.ifndef FROM_C_iswdigit
	.section .text.iswdigit,"ax",@progbits
	.globl iswdigit
	.type iswdigit,@function
iswdigit:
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
	movzx edi, cx
	mov esi, 4
	call classify_wide_character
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
	.size iswdigit, . - iswdigit
.endif

// Tests for a wide hex digit.
.ifndef FROM_C_iswxdigit
	.section .text.iswxdigit,"ax",@progbits
	.globl iswxdigit
	.type iswxdigit,@function
iswxdigit:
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
	movzx edi, cx
	mov esi, 128
	call classify_wide_character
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
	.size iswxdigit, . - iswxdigit
.endif

// Tests for wide white space.
.ifndef FROM_C_iswspace
	.section .text.iswspace,"ax",@progbits
	.globl iswspace
	.type iswspace,@function
iswspace:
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
	movzx edi, cx
	mov esi, 8
	call classify_wide_character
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
	.size iswspace, . - iswspace
.endif

// Tests for wide punctuation.
.ifndef FROM_C_iswpunct
	.section .text.iswpunct,"ax",@progbits
	.globl iswpunct
	.type iswpunct,@function
iswpunct:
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
	movzx edi, cx
	mov esi, 16
	call classify_wide_character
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
	.size iswpunct, . - iswpunct
.endif

// Tests for a wide letter or digit.
.ifndef FROM_C_iswalnum
	.section .text.iswalnum,"ax",@progbits
	.globl iswalnum
	.type iswalnum,@function
iswalnum:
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
	movzx edi, cx
	mov esi, 263
	call classify_wide_character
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
	cmp cx, 9
	.byte 0x75,0x03
	xor eax, eax
	ret
	.size iswalnum, . - iswalnum
.endif

// Tests for a printable wide character.
.ifndef FROM_C_iswprint
	.section .text.iswprint,"ax",@progbits
	.globl iswprint
	.type iswprint,@function
iswprint:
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
	movzx edi, cx
	mov esi, 343
	call classify_wide_character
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
	.size iswprint, . - iswprint
.endif

// Tests for a visible wide character.
.ifndef FROM_C_iswgraph
	.section .text.iswgraph,"ax",@progbits
	.globl iswgraph
	.type iswgraph,@function
iswgraph:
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
	movzx edi, cx
	mov esi, 279
	call classify_wide_character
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
	.size iswgraph, . - iswgraph
.endif

// Tests for a wide control character.
.ifndef FROM_C_iswcntrl
	.section .text.iswcntrl,"ax",@progbits
	.globl iswcntrl
	.type iswcntrl,@function
iswcntrl:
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
	movzx edi, cx
	mov esi, 32
	call classify_wide_character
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
	.size iswcntrl, . - iswcntrl
.endif

// Tests for a wide blank.
.ifndef FROM_C_iswblank
	.section .text.iswblank,"ax",@progbits
	.globl iswblank
	.type iswblank,@function
iswblank:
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
	movzx edi, cx
	mov esi, 64
	call classify_wide_character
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
	.size iswblank, . - iswblank
.endif

// Tests a wide character against a class mask.
.ifndef FROM_C_iswctype
	.section .text.iswctype,"ax",@progbits
	.globl iswctype
	.type iswctype,@function
iswctype:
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
	movzx edi, cx
	movzx esi, dx
	call classify_wide_character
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
	lea rax, [rip + tolower]
	jmp inside_434d7
	lea rax, [rip + toupper]
	jmp inside_434d7
	.size iswctype, . - iswctype
.endif

// Lowers a wide character.
.ifndef FROM_C_towlower
	.section .text.towlower,"ax",@progbits
	.globl towlower
	.type towlower,@function
towlower:
	push rbp
	mov rbp, rsp
	mov eax, ecx
	movzx ecx, cx
	lea edx, [rcx - 65]
	cmp edx, 26
	jb .Lb6a2a
	cmp ecx, 215
	je .Lb6a2d
	add ecx, 4294967104
	cmp ecx, 30
	ja .Lb6a2d
.Lb6a2a:
	add eax, 32
.Lb6a2d:
	pop rbp
	ret
	int3
	.size towlower, . - towlower
.endif

// Uppers a wide character.
.ifndef FROM_C_towupper
	.section .text.towupper,"ax",@progbits
	.globl towupper
	.type towupper,@function
towupper:
	push rbp
	mov rbp, rsp
	mov eax, ecx
	movzx ecx, cx
	lea edx, [rcx - 97]
	cmp edx, 26
	jb .Lb6a54
	cmp ecx, 247
	je .Lb6a57
	add ecx, 4294967072
	cmp ecx, 30
	ja .Lb6a57
.Lb6a54:
	add eax, -32
.Lb6a57:
	pop rbp
	ret
	int3
	lea rax, [rip + __pctype_func]
	jmp inside_434d7
	lea rax, [rip + mbstowcs]
	jmp inside_434d7
	lea rax, [rip + wcstombs]
	jmp inside_434d7
	lea rax, [rip + mbstowcs_s]
	jmp inside_434d7
	lea rax, [rip + wcstombs_s]
	jmp inside_434d7
	lea rax, [rip + mbtowc]
	jmp inside_434d7
	.size towupper, . - towupper
.endif

// Converts one wide character to bytes.
.ifndef FROM_C_wctomb
	.section .text.wctomb,"ax",@progbits
	.globl wctomb
	.type wctomb,@function
wctomb:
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
	test rcx, rcx
	je .Lb6b31
	mov rbx, rcx
	lea rdi, [rbp - 210]
	mov word ptr [rdi], dx
	lea r15, [rbp - 218]
	mov esi, 1
	mov ecx, 8
	mov rdx, r15
	call convert_utf16_to_utf8_a7116
	mov r14, rax
	mov rdi, rbx
	mov rsi, r15
	mov rdx, rax
	call memcpy_import
	jmp .Lb6b34
.Lb6b31:
	xor r14d, r14d
.Lb6b34:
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size wctomb, . - wctomb
.endif

// Converts one wide character into a sized buffer.
.ifndef FROM_C_wctomb_s
	.section .text.wctomb_s,"ax",@progbits
	.globl wctomb_s
	.type wctomb_s,@function
wctomb_s:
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
	mov r14, r8
	mov rbx, rdx
	mov r15, rcx
	lea rdi, [rbp - 210]
	mov word ptr [rdi], r9w
	lea rdx, [rbp - 218]
	mov esi, 1
	mov ecx, 8
	call convert_utf16_to_utf8_a7116
	test r15, r15
	je .Lb6c11
	xor ecx, ecx
	test rbx, rbx
	cmovne ecx, eax
	mov dword ptr [r15], ecx
.Lb6c11:
	test rbx, rbx
	je .Lb6c2a
	cmp rax, r14
	jbe .Lb6c2a
	mov edi, 34
	call set_errno_value
	mov r14d, eax
	jmp .Lb6c44
.Lb6c2a:
	xor r14d, r14d
	test rbx, rbx
	je .Lb6c44
	lea rsi, [rbp - 218]
	mov rdi, rbx
	mov rdx, rax
	call memcpy_import
.Lb6c44:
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	lea rax, [rip + mblen]
	jmp inside_434d7
	lea rax, [rip + _mbstrlen]
	jmp inside_434d7
	lea rax, [rip + btowc]
	jmp inside_434d7
	.size wctomb_s, . - wctomb_s
.endif

// Returns the single byte form or minus one.
.ifndef FROM_C_wctob
	.section .text.wctob,"ax",@progbits
	.globl wctob
	.type wctob,@function
wctob:
	push rbp
	mov rbp, rsp
	movzx ecx, cx
	cmp cx, 127
	mov eax, 4294967295
	cmovbe eax, ecx
	pop rbp
	ret
	int3
	lea rax, [rip + _splitpath]
	jmp inside_434d7
	lea rax, [rip + _wsplitpath]
	jmp inside_434d7
	.size wctob, . - wctob
.endif

// Splits a path into parts in sized buffers.
.ifndef FROM_C__splitpath_s
	.section .text._splitpath_s,"ax",@progbits
	.globl _splitpath_s
	.type _splitpath_s,@function
_splitpath_s:
	lea rax, [rip + split_narrow_path]
	jmp call_function_with_windows_args
	.size _splitpath_s, . - _splitpath_s
.endif

// Wide form of _splitpath_s.
.ifndef FROM_C__wsplitpath_s
	.section .text._wsplitpath_s,"ax",@progbits
	.globl _wsplitpath_s
	.type _wsplitpath_s,@function
_wsplitpath_s:
	lea rax, [rip + split_wide_path]
	jmp call_function_with_windows_args
	lea rax, [rip + _makepath_s]
	jmp inside_434d7
	lea rax, [rip + _wmakepath_s]
	jmp inside_434d7
	lea rax, [rip + inside_b8b8d]
	jmp inside_434d7
	lea rax, [rip + inside_b8cb5]
	jmp inside_434d7
	lea rax, [rip + qsort]
	jmp inside_434d7
	lea rax, [rip + qsort_s]
	jmp inside_434d7
	lea rax, [rip + bsearch]
	jmp inside_434d7
	lea rax, [rip + bsearch_s]
	jmp inside_434d7
	.size _wsplitpath_s, . - _wsplitpath_s
.endif

// Unsure: passes to a shared memory routine.
.ifndef FROM_C_memcmp_b6d60
	.section .text.memcmp_b6d60,"ax",@progbits
	.globl memcmp_b6d60
	.type memcmp_b6d60,@function
memcmp_b6d60:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp snprintf
	.size memcmp_b6d60, . - memcmp_b6d60
.endif

// Compares bytes ignoring case.
.ifndef FROM_C__memicmp
	.section .text._memicmp,"ax",@progbits
	.globl _memicmp
	.type _memicmp,@function
_memicmp:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .Lb6dac
	xor ecx, ecx
.Lb6d75:
	movzx r8d, byte ptr [rdi + rcx]
	lea r9d, [r8 - 65]
	lea eax, [r8 + 32]
	cmp r9d, 26
	cmovae eax, r8d
	movzx r8d, byte ptr [rsi + rcx]
	lea r9d, [r8 - 65]
	lea r10d, [r8 + 32]
	cmp r9d, 26
	cmovae r10d, r8d
	sub eax, r10d
	jne .Lb6dae
	inc rcx
	cmp rdx, rcx
	jne .Lb6d75
.Lb6dac:
	xor eax, eax
.Lb6dae:
	pop rbp
	ret
	.size _memicmp, . - _memicmp
.endif

// Checks sizes before moving a block.
.ifndef FROM_C_memmove_s
	.section .text.memmove_s,"ax",@progbits
	.globl memmove_s
	.type memmove_s,@function
memmove_s:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rcx, rcx
	je .Lb6ddd
	test rdi, rdi
	je .Lb6de6
	mov rax, rsi
	test rdx, rdx
	je .Lb6ded
	mov ebx, 34
	cmp rcx, rax
	ja .Lb6df2
	mov rsi, rdx
	mov rdx, rcx
	call memcpy_import
.Lb6ddd:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lb6de6:
	mov edi, 22
	jmp .Lb6dfe
.Lb6ded:
	mov ebx, 22
.Lb6df2:
	xor esi, esi
	mov rdx, rax
	call memset
	mov edi, ebx
.Lb6dfe:
	add rsp, 8
	pop rbx
	pop rbp
	jmp set_errno_value
	.size memmove_s, . - memmove_s
.endif

// Checks sizes before moving wide characters.
.ifndef FROM_C_wmemmove_s
	.section .text.wmemmove_s,"ax",@progbits
	.globl wmemmove_s
	.type wmemmove_s,@function
wmemmove_s:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rcx, rcx
	je .Lb6e39
	test rdi, rdi
	je .Lb6e42
	mov rax, rsi
	test rdx, rdx
	je .Lb6e49
	mov ebx, 34
	cmp rcx, rax
	ja .Lb6e4e
	add rcx, rcx
	mov rsi, rdx
	mov rdx, rcx
	call memcpy_import
.Lb6e39:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lb6e42:
	mov edi, 22
	jmp .Lb6e5d
.Lb6e49:
	mov ebx, 22
.Lb6e4e:
	add rax, rax
	xor esi, esi
	mov rdx, rax
	call memset
	mov edi, ebx
.Lb6e5d:
	add rsp, 8
	pop rbx
	pop rbp
	jmp set_errno_value
	.size wmemmove_s, . - wmemmove_s
.endif

// Checks sizes before copying wide characters.
.ifndef FROM_C_wmemcpy_s
	.section .text.wmemcpy_s,"ax",@progbits
	.globl wmemcpy_s
	.type wmemcpy_s,@function
wmemcpy_s:
	test rcx, rcx
	.byte 0x74,0x33
	test rdi, rdi
	je .Lb6e86
	test rdx, rdx
	je .Lb6e86
	cmp rcx, rsi
	.byte 0x76,0x14
	mov edi, 34
	jmp set_errno_value
.Lb6e86:
	mov edi, 22
	jmp set_errno_value
	.size wmemcpy_s, . - wmemcpy_s
.endif

// Copies the wide block and returns success.
.ifndef FROM_C_copy_checked_wide_memory
	.section .text.copy_checked_wide_memory,"ax",@progbits
	.globl copy_checked_wide_memory
	.type copy_checked_wide_memory,@function
copy_checked_wide_memory:
	push rbp
	mov rbp, rsp
	mov rsi, rdx
	mov rdx, rcx
	call memmove
	pop rbp
	.globl inside_b6ea0
inside_b6ea0:
	xor eax, eax
	ret
	.size copy_checked_wide_memory, . - copy_checked_wide_memory
.endif

// Length of a string.
.ifndef FROM_C_strlen_b6ea3
	.section .text.strlen_b6ea3,"ax",@progbits
	.globl strlen_b6ea3
	.type strlen_b6ea3,@function
strlen_b6ea3:
	push rbp
	mov rbp, rsp
	mov rax, -1
.Lb6eae:
	cmp byte ptr [rdi + rax + 1], 0
	lea rax, [rax + 1]
	jne .Lb6eae
	pop rbp
	ret
	.size strlen_b6ea3, . - strlen_b6ea3
.endif

// Length of a wide string.
.ifndef FROM_C_wcslen
	.section .text.wcslen,"ax",@progbits
	.globl wcslen
	.type wcslen,@function
wcslen:
	push rbp
	mov rbp, rsp
	mov rax, -1
.Lb6ec6:
	cmp word ptr [rdi + 2*rax + 2], 0
	lea rax, [rax + 1]
	jne .Lb6ec6
	pop rbp
	ret
	.size wcslen, . - wcslen
.endif

// String length with a limit.
.ifndef FROM_C_strnlen
	.section .text.strnlen,"ax",@progbits
	.globl strnlen
	.type strnlen,@function
strnlen:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .Lb6ef7
	test rsi, rsi
	je .Lb6ef7
	xor eax, eax
.Lb6ee6:
	cmp byte ptr [rdi + rax], 0
	je .Lb6ef7
	inc rax
	cmp rsi, rax
	jne .Lb6ee6
	mov rax, rsi
.Lb6ef7:
	pop rbp
	ret
	.size strnlen, . - strnlen
.endif

// Wide string length with a limit.
.ifndef FROM_C_wcsnlen
	.section .text.wcsnlen,"ax",@progbits
	.globl wcsnlen
	.type wcsnlen,@function
wcsnlen:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .Lb6f1d
	test rsi, rsi
	je .Lb6f1d
	xor eax, eax
.Lb6f0b:
	cmp word ptr [rdi + 2*rax], 0
	je .Lb6f1d
	inc rax
	cmp rsi, rax
	jne .Lb6f0b
	mov rax, rsi
.Lb6f1d:
	pop rbp
	ret
	.size wcsnlen, . - wcsnlen
.endif

// Compares two strings.
.ifndef FROM_C_strcmp_b6f1f
	.section .text.strcmp_b6f1f,"ax",@progbits
	.globl strcmp_b6f1f
	.type strcmp_b6f1f,@function
strcmp_b6f1f:
	push rbp
	mov rbp, rsp
	mov ecx, 1
.Lb6f28:
	movzx eax, byte ptr [rdi + rcx - 1]
	mov dl, byte ptr [rsi + rcx - 1]
	test eax, eax
	je .Lb6f42
	cmp al, dl
	jne .Lb6f42
	inc rcx
	jne .Lb6f28
	xor eax, eax
	jmp .Lb6f47
.Lb6f42:
	movzx ecx, dl
	sub eax, ecx
.Lb6f47:
	pop rbp
	ret
	.size strcmp_b6f1f, . - strcmp_b6f1f
.endif

// Compares strings up to a count.
.ifndef FROM_C_strncmp_b6f49
	.section .text.strncmp_b6f49,"ax",@progbits
	.globl strncmp_b6f49
	.type strncmp_b6f49,@function
strncmp_b6f49:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .Lb6f6d
	xor ecx, ecx
.Lb6f54:
	movzx eax, byte ptr [rdi + rcx]
	mov r8b, byte ptr [rsi + rcx]
	test eax, eax
	je .Lb6f71
	cmp al, r8b
	jne .Lb6f71
	inc rcx
	cmp rdx, rcx
	jne .Lb6f54
.Lb6f6d:
	xor eax, eax
	jmp .Lb6f77
.Lb6f71:
	movzx ecx, r8b
	sub eax, ecx
.Lb6f77:
	pop rbp
	ret
	.size strncmp_b6f49, . - strncmp_b6f49
.endif

// Compares two wide strings.
.ifndef FROM_C_wcscmp
	.section .text.wcscmp,"ax",@progbits
	.globl wcscmp
	.type wcscmp,@function
wcscmp:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
.Lb6f7f:
	movzx eax, word ptr [rdi + 2*rcx]
	movzx edx, word ptr [rsi + 2*rcx]
	test eax, eax
	je .Lb6f9d
	cmp ax, dx
	jne .Lb6f9d
	inc rcx
	cmp rcx, -1
	jne .Lb6f7f
	xor eax, eax
	jmp .Lb6fa2
.Lb6f9d:
	movzx ecx, dx
	sub eax, ecx
.Lb6fa2:
	pop rbp
	ret
	.size wcscmp, . - wcscmp
.endif

// Compares wide strings up to a count.
.ifndef FROM_C_wcsncmp
	.section .text.wcsncmp,"ax",@progbits
	.globl wcsncmp
	.type wcsncmp,@function
wcsncmp:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .Lb6fca
	xor ecx, ecx
.Lb6faf:
	movzx eax, word ptr [rdi + 2*rcx]
	movzx r8d, word ptr [rsi + 2*rcx]
	test eax, eax
	je .Lb6fce
	cmp ax, r8w
	jne .Lb6fce
	inc rcx
	cmp rdx, rcx
	jne .Lb6faf
.Lb6fca:
	xor eax, eax
	jmp .Lb6fd4
.Lb6fce:
	movzx ecx, r8w
	sub eax, ecx
.Lb6fd4:
	pop rbp
	ret
	.size wcsncmp, . - wcsncmp
.endif

// Compares strings ignoring case.
.ifndef FROM_C__stricmp
	.section .text._stricmp,"ax",@progbits
	.globl _stricmp
	.type _stricmp,@function
_stricmp:
	push rbp
	mov rbp, rsp
	mov ecx, 1
.Lb6fdf:
	movzx r8d, byte ptr [rdi + rcx - 1]
	lea edx, [r8 - 65]
	lea eax, [r8 + 32]
	cmp edx, 26
	cmovae eax, r8d
	movzx r9d, byte ptr [rsi + rcx - 1]
	lea r10d, [r9 - 65]
	lea edx, [r9 + 32]
	cmp r10d, 26
	cmovae edx, r9d
	test r8d, r8d
	je .Lb701c
	cmp eax, edx
	jne .Lb701c
	inc rcx
	jne .Lb6fdf
	xor eax, eax
	jmp .Lb701e
.Lb701c:
	sub eax, edx
.Lb701e:
	pop rbp
	ret
	.size _stricmp, . - _stricmp
.endif

// Compares strings ignoring case up to a count.
.ifndef FROM_C__strnicmp
	.section .text._strnicmp,"ax",@progbits
	.globl _strnicmp
	.type _strnicmp,@function
_strnicmp:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .Lb7067
	xor ecx, ecx
.Lb702b:
	movzx r9d, byte ptr [rdi + rcx]
	lea r8d, [r9 - 65]
	lea eax, [r9 + 32]
	cmp r8d, 26
	cmovae eax, r9d
	movzx r10d, byte ptr [rsi + rcx]
	lea r11d, [r10 - 65]
	lea r8d, [r10 + 32]
	cmp r11d, 26
	cmovae r8d, r10d
	test r9d, r9d
	je .Lb706b
	cmp eax, r8d
	jne .Lb706b
	inc rcx
	cmp rdx, rcx
	jne .Lb702b
.Lb7067:
	xor eax, eax
	jmp .Lb706e
.Lb706b:
	sub eax, r8d
.Lb706e:
	pop rbp
	ret
	.size _strnicmp, . - _strnicmp
.endif

// Compares wide strings ignoring case.
.ifndef FROM_C__wcsicmp
	.section .text._wcsicmp,"ax",@progbits
	.globl _wcsicmp
	.type _wcsicmp,@function
_wcsicmp:
	push rbp
	mov rbp, rsp
	mov rdx, -1
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b7081
inside_b7081:
	test rdx, rdx
	je .Lb70fb
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor r8d, r8d
.Lb7090:
	movzx eax, word ptr [rdi + 2*r8]
	lea r9d, [rax - 65]
	cmp r9d, 26
	jb .Lb70b7
	mov r11d, eax
	cmp eax, 215
	je .Lb70bb
	lea ecx, [rax - 192]
	mov r11d, eax
	cmp ecx, 30
	ja .Lb70bb
.Lb70b7:
	lea r11d, [rax + 32]
.Lb70bb:
	movzx ecx, word ptr [rsi + 2*r8]
	lea r10d, [rcx - 65]
	cmp r10d, 26
	jb .Lb70e3
	mov ebx, ecx
	cmp ecx, 215
	je .Lb70e6
	lea r14d, [rcx - 192]
	mov ebx, ecx
	cmp r14d, 30
	ja .Lb70e6
.Lb70e3:
	lea ebx, [rcx + 32]
.Lb70e6:
	test eax, eax
	je .Lb70fe
	cmp r11d, ebx
	jne .Lb70fe
	inc r8
	cmp rdx, r8
	jne .Lb7090
	xor eax, eax
	jmp .Lb7137
.Lb70fb:
	xor eax, eax
	ret
.Lb70fe:
	cmp r9d, 26
	jb .Lb7116
	cmp eax, 215
	je .Lb7119
	lea edx, [rax - 192]
	cmp edx, 30
	ja .Lb7119
.Lb7116:
	add eax, 32
.Lb7119:
	cmp r10d, 26
	jb .Lb7132
	cmp ecx, 215
	je .Lb7135
	lea edx, [rcx - 192]
	cmp edx, 30
	ja .Lb7135
.Lb7132:
	add ecx, 32
.Lb7135:
	sub eax, ecx
.Lb7137:
	pop rbx
	pop r14
	pop rbp
	ret
	.size _wcsicmp, . - _wcsicmp
.endif

// Copies a string.
.ifndef FROM_C_strcpy
	.section .text.strcpy,"ax",@progbits
	.globl strcpy
	.type strcpy,@function
strcpy:
	push rbp
	mov rbp, rsp
	xor edx, edx
.Lb7142:
	cmp byte ptr [rsi + rdx], 0
	lea rdx, [rdx + 1]
	jne .Lb7142
	pop rbp
	jmp memmove
	.size strcpy, . - strcpy
.endif

// Copies a wide string.
.ifndef FROM_C_wcscpy
	.section .text.wcscpy,"ax",@progbits
	.globl wcscpy
	.type wcscpy,@function
wcscpy:
	push rbp
	mov rbp, rsp
	xor edx, edx
.Lb7158:
	cmp word ptr [rsi + rdx], 0
	lea rdx, [rdx + 2]
	jne .Lb7158
	pop rbp
	jmp memmove
	.size wcscpy, . - wcscpy
.endif

// Copies up to a count and pads with zeros.
.ifndef FROM_C_strncpy_b7169
	.section .text.strncpy_b7169,"ax",@progbits
	.globl strncpy_b7169
	.type strncpy_b7169,@function
strncpy_b7169:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov rbx, rdi
	xor r15d, r15d
	test rdx, rdx
	je .Lb7193
.Lb7181:
	cmp byte ptr [rsi + r15], 0
	je .Lb7193
	inc r15
	cmp r14, r15
	jne .Lb7181
	mov r15, r14
.Lb7193:
	mov rdi, rbx
	mov rdx, r15
	call memmove
	lea rdi, [rbx + r15]
	sub r14, r15
	xor esi, esi
	mov rdx, r14
	call memset
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size strncpy_b7169, . - strncpy_b7169
.endif

// Wide form of strncpy.
.ifndef FROM_C_wcsncpy
	.section .text.wcsncpy,"ax",@progbits
	.globl wcsncpy
	.type wcsncpy,@function
wcsncpy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdx
	mov rbx, rdi
	xor r15d, r15d
	test rdx, rdx
	je .Lb71e8
.Lb71d5:
	cmp word ptr [rsi + 2*r15], 0
	je .Lb71e8
	inc r15
	cmp r14, r15
	jne .Lb71d5
	mov r15, r14
.Lb71e8:
	lea rdx, [r15 + r15]
	mov rdi, rbx
	call memmove
	lea rdi, [rbx + 2*r15]
	sub r14, r15
	add r14, r14
	xor esi, esi
	mov rdx, r14
	call memset
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size wcsncpy, . - wcsncpy
.endif

// Appends a string.
.ifndef FROM_C_strcat
	.section .text.strcat,"ax",@progbits
	.globl strcat
	.type strcat,@function
strcat:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
.Lb721f:
	cmp byte ptr [rdi], 0
	lea rdi, [rdi + 1]
	jne .Lb721f
	xor edx, edx
.Lb722a:
	cmp byte ptr [rsi + rdx], 0
	lea rdx, [rdx + 1]
	jne .Lb722a
	dec rdi
	call memmove
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size strcat, . - strcat
.endif

// Appends a wide string.
.ifndef FROM_C_wcscat
	.section .text.wcscat,"ax",@progbits
	.globl wcscat
	.type wcscat,@function
wcscat:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
.Lb724f:
	cmp word ptr [rdi], 0
	lea rdi, [rdi + 2]
	jne .Lb724f
	xor edx, edx
.Lb725b:
	cmp word ptr [rsi + rdx], 0
	lea rdx, [rdx + 2]
	jne .Lb725b
	add rdi, -2
	call memmove
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size wcscat, . - wcscat
.endif

// Appends up to a count.
.ifndef FROM_C_strncat
	.section .text.strncat,"ax",@progbits
	.globl strncat
	.type strncat,@function
strncat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r15, rdi
.Lb7289:
	cmp byte ptr [r15], 0
	lea r15, [r15 + 1]
	jne .Lb7289
	xor r14d, r14d
	test rdx, rdx
	je .Lb72ad
.Lb729b:
	cmp byte ptr [rsi + r14], 0
	je .Lb72ad
	inc r14
	cmp rdx, r14
	jne .Lb729b
	mov r14, rdx
.Lb72ad:
	lea rdi, [r15 - 1]
	mov rdx, r14
	call memmove
	mov byte ptr [r15 + r14 - 1], 0
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size strncat, . - strncat
.endif

// Appends up to a count of wide characters.
.ifndef FROM_C_wcsncat
	.section .text.wcsncat,"ax",@progbits
	.globl wcsncat
	.type wcsncat,@function
wcsncat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	lea r14, [rdi - 2]
.Lb72de:
	cmp word ptr [r14 + 2], 0
	lea r14, [r14 + 2]
	jne .Lb72de
	xor r15d, r15d
	test rdx, rdx
	je .Lb7305
.Lb72f2:
	cmp word ptr [rsi + 2*r15], 0
	je .Lb7305
	inc r15
	cmp rdx, r15
	jne .Lb72f2
	mov r15, rdx
.Lb7305:
	lea rdx, [r15 + r15]
	mov rdi, r14
	call memmove
	mov word ptr [r14 + 2*r15], 0
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size wcsncat, . - wcsncat
.endif

// Copies the sort form if it fits and returns its length.
.ifndef FROM_C_strxfrm
	.section .text.strxfrm,"ax",@progbits
	.globl strxfrm
	.type strxfrm,@function
strxfrm:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, -1
.Lb7333:
	cmp byte ptr [rsi + rbx + 1], 0
	lea rbx, [rbx + 1]
	jne .Lb7333
	cmp rbx, rdx
	jae .Lb7354
	xor edx, edx
.Lb7345:
	cmp byte ptr [rsi + rdx], 0
	lea rdx, [rdx + 1]
	jne .Lb7345
	call memmove
.Lb7354:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size strxfrm, . - strxfrm
.endif

// Wide form of strxfrm.
.ifndef FROM_C_wcsxfrm
	.section .text.wcsxfrm,"ax",@progbits
	.globl wcsxfrm
	.type wcsxfrm,@function
wcsxfrm:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, -1
.Lb736b:
	cmp word ptr [rsi + 2*rbx + 2], 0
	lea rbx, [rbx + 1]
	jne .Lb736b
	cmp rbx, rdx
	jae .Lb738e
	xor edx, edx
.Lb737e:
	cmp word ptr [rsi + rdx], 0
	lea rdx, [rdx + 2]
	jne .Lb737e
	call memmove
.Lb738e:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size wcsxfrm, . - wcsxfrm
.endif

// Copies a string with size checks.
.ifndef FROM_C_strcpy_s
	.section .text.strcpy_s,"ax",@progbits
	.globl strcpy_s
	.type strcpy_s,@function
strcpy_s:
	push rbp
	mov rbp, rsp
	mov rcx, -2
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b73a9
inside_b73a9:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Lb73f5
	test rsi, rsi
	je .Lb73f5
	mov rbx, rdi
	test rdx, rdx
	je .Lb73f2
	xor eax, eax
	test rcx, rcx
	je .Lb73dd
.Lb73cc:
	cmp byte ptr [rdx + rax], 0
	je .Lb73dd
	inc rax
	cmp rcx, rax
	jne .Lb73cc
	mov rax, rcx
.Lb73dd:
	cmp rcx, -1
	je .Lb7409
	cmp rax, rsi
	jb .Lb7409
	mov byte ptr [rbx], 0
	mov edi, 34
	jmp .Lb73fa
.Lb73f2:
	mov byte ptr [rbx], 0
.Lb73f5:
	mov edi, 22
.Lb73fa:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lb7409:
	lea r14, [rsi - 1]
	xor ecx, ecx
	cmp rax, rsi
	mov r15d, 80
	cmovb r15d, ecx
	cmovb r14, rax
	mov rdi, rbx
	mov rsi, rdx
	mov rdx, r14
	call memmove
	mov byte ptr [rbx + r14], 0
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size strcpy_s, . - strcpy_s
.endif

// Copies a wide string with size checks.
.ifndef FROM_C_wcscpy_s
	.section .text.wcscpy_s,"ax",@progbits
	.globl wcscpy_s
	.type wcscpy_s,@function
wcscpy_s:
	push rbp
	mov rbp, rsp
	mov rcx, -2
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b7452
inside_b7452:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Lb74a3
	test rsi, rsi
	je .Lb74a3
	mov rbx, rdi
	test rdx, rdx
	je .Lb749e
	xor eax, eax
	test rcx, rcx
	je .Lb7487
.Lb7475:
	cmp word ptr [rdx + 2*rax], 0
	je .Lb7487
	inc rax
	cmp rcx, rax
	jne .Lb7475
	mov rax, rcx
.Lb7487:
	cmp rcx, -1
	je .Lb74b7
	cmp rax, rsi
	jb .Lb74b7
	mov word ptr [rbx], 0
	mov edi, 34
	jmp .Lb74a8
.Lb749e:
	mov word ptr [rbx], 0
.Lb74a3:
	mov edi, 22
.Lb74a8:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lb74b7:
	xor ecx, ecx
	cmp rax, rsi
	mov r14d, 80
	cmovb r14d, ecx
	lea r15, [rsi - 1]
	cmovb r15, rax
	lea rax, [r15 + r15]
	mov rdi, rbx
	mov rsi, rdx
	mov rdx, rax
	call memmove
	mov word ptr [rbx + 2*r15], 0
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size wcscpy_s, . - wcscpy_s
.endif

// Appends a string with size checks.
.ifndef FROM_C_strcat_s
	.section .text.strcat_s,"ax",@progbits
	.globl strcat_s
	.type strcat_s,@function
strcat_s:
	push rbp
	mov rbp, rsp
	mov rcx, -2
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b7506
inside_b7506:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Lb757d
	test rsi, rsi
	je .Lb757d
	mov rbx, rdi
	mov rax, rsi
	neg rax
	xor r14d, r14d
.Lb7526:
	cmp byte ptr [rbx + r14], 0
	je .Lb753a
	inc r14
	mov rdi, rax
	add rdi, r14
	jne .Lb7526
	jmp .Lb757a
.Lb753a:
	test rdx, rdx
	je .Lb757a
	mov rax, r14
	sub rax, rsi
	je .Lb757a
	xor eax, eax
	test rcx, rcx
	je .Lb755f
.Lb754e:
	cmp byte ptr [rdx + rax], 0
	je .Lb755f
	inc rax
	cmp rcx, rax
	jne .Lb754e
	mov rax, rcx
.Lb755f:
	mov rdi, rsi
	sub rdi, r14
	cmp rcx, -1
	je .Lb7591
	cmp rax, rdi
	jb .Lb7591
	mov byte ptr [rbx], 0
	mov edi, 34
	jmp .Lb7582
.Lb757a:
	mov byte ptr [rbx], 0
.Lb757d:
	mov edi, 22
.Lb7582:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lb7591:
	add rbx, r14
	not r14
	add r14, rsi
	xor ecx, ecx
	cmp rax, rdi
	mov r15d, 80
	cmovb r15d, ecx
	cmovb r14, rax
	mov rdi, rbx
	mov rsi, rdx
	mov rdx, r14
	call memmove
	mov byte ptr [r14 + rbx], 0
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size strcat_s, . - strcat_s
.endif

// Appends a wide string with size checks.
.ifndef FROM_C_wcscat_s
	.section .text.wcscat_s,"ax",@progbits
	.globl wcscat_s
	.type wcscat_s,@function
wcscat_s:
	push rbp
	mov rbp, rsp
	mov rcx, -2
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b75df
inside_b75df:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Lb7659
	test rsi, rsi
	je .Lb7659
	mov rax, rsi
	neg rax
	xor r15d, r15d
.Lb75fc:
	cmp word ptr [rdi + 2*r15], 0
	je .Lb7611
	inc r15
	mov r8, rax
	add r8, r15
	jne .Lb75fc
	jmp .Lb7654
.Lb7611:
	test rdx, rdx
	je .Lb7654
	mov rax, r15
	sub rax, rsi
	je .Lb7654
	xor eax, eax
	test rcx, rcx
	je .Lb7637
.Lb7625:
	cmp word ptr [rdx + 2*rax], 0
	je .Lb7637
	inc rax
	cmp rcx, rax
	jne .Lb7625
	mov rax, rcx
.Lb7637:
	mov r8, rsi
	sub r8, r15
	cmp rcx, -1
	je .Lb766d
	cmp rax, r8
	jb .Lb766d
	mov word ptr [rdi], 0
	mov edi, 34
	jmp .Lb765e
.Lb7654:
	mov word ptr [rdi], 0
.Lb7659:
	mov edi, 22
.Lb765e:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lb766d:
	lea rbx, [rdi + 2*r15]
	not r15
	add r15, rsi
	xor ecx, ecx
	cmp rax, r8
	mov r14d, 80
	cmovb r14d, ecx
	cmovb r15, rax
	lea rax, [r15 + r15]
	mov rdi, rbx
	mov rsi, rdx
	mov rdx, rax
	call memmove
	mov word ptr [rbx + 2*r15], 0
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size wcscat_s, . - wcscat_s
.endif

// Finds a character in a string.
.ifndef FROM_C_strchr_b76b1
	.section .text.strchr_b76b1,"ax",@progbits
	.globl strchr_b76b1
	.type strchr_b76b1,@function
strchr_b76b1:
	mov rax, rdi
	mov cl, byte ptr [rdi]
	cmp cl, sil
	.byte 0x74,0x18
	.size strchr_b76b1, . - strchr_b76b1
.endif

// Loop part of strchr.
.ifndef FROM_C_scan_for_character
	.section .text.scan_for_character,"ax",@progbits
	.globl scan_for_character
	.type scan_for_character,@function
scan_for_character:
	push rbp
	mov rbp, rsp
.Lb76bf:
	test cl, cl
	je .Lb76d0
	mov cl, byte ptr [rax + 1]
	inc rax
	cmp cl, sil
	jne .Lb76bf
	jmp .Lb76d2
.Lb76d0:
	xor eax, eax
.Lb76d2:
	pop rbp
	.globl inside_b76d3
inside_b76d3:
	ret
	.size scan_for_character, . - scan_for_character
.endif

// Finds a wide character.
.ifndef FROM_C_wcschr
	.section .text.wcschr,"ax",@progbits
	.globl wcschr
	.type wcschr,@function
wcschr:
	mov rax, rdi
	movzx ecx, word ptr [rdi]
	cmp cx, si
	.byte 0x74,0x1b
	.size wcschr, . - wcschr
.endif

// Loop part of wcschr.
.ifndef FROM_C_scan_for_wide_character
	.section .text.scan_for_wide_character,"ax",@progbits
	.globl scan_for_wide_character
	.type scan_for_wide_character,@function
scan_for_wide_character:
	push rbp
	mov rbp, rsp
.Lb76e3:
	test cx, cx
	je .Lb76f7
	movzx ecx, word ptr [rax + 2]
	add rax, 2
	cmp cx, si
	jne .Lb76e3
	jmp .Lb76f9
.Lb76f7:
	xor eax, eax
.Lb76f9:
	pop rbp
	.globl inside_b76fa
inside_b76fa:
	ret
	.size scan_for_wide_character, . - scan_for_wide_character
.endif

// Finds the last occurrence of a character.
.ifndef FROM_C_strrchr_b76fb
	.section .text.strrchr_b76fb,"ax",@progbits
	.globl strrchr_b76fb
	.type strrchr_b76fb,@function
strrchr_b76fb:
	push rbp
	mov rbp, rsp
	xor eax, eax
.Lb7701:
	mov cl, byte ptr [rdi]
	cmp cl, sil
	cmove rax, rdi
	inc rdi
	test cl, cl
	jne .Lb7701
	pop rbp
	ret
	.size strrchr_b76fb, . - strrchr_b76fb
.endif

// Finds the last occurrence of a wide character.
.ifndef FROM_C_wcsrchr
	.section .text.wcsrchr,"ax",@progbits
	.globl wcsrchr
	.type wcsrchr,@function
wcsrchr:
	push rbp
	mov rbp, rsp
	xor eax, eax
.Lb7719:
	movzx ecx, word ptr [rdi]
	cmp cx, si
	cmove rax, rdi
	add rdi, 2
	test cx, cx
	jne .Lb7719
	pop rbp
	ret
	.size wcsrchr, . - wcsrchr
.endif

// Finds a string inside another.
.ifndef FROM_C_strstr_b772e
	.section .text.strstr_b772e,"ax",@progbits
	.globl strstr_b772e
	.type strstr_b772e,@function
strstr_b772e:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	xor ecx, ecx
.Lb7737:
	cmp byte ptr [rsi + rcx], 0
	lea rcx, [rcx + 1]
	jne .Lb7737
	mov dl, byte ptr [rax]
	test dl, dl
	setne dil
	cmp rcx, 1
	je .Lb778c
	test dl, dl
	je .Lb778c
.Lb7753:
	mov edx, 1
.Lb7758:
	mov dil, byte ptr [rax + rdx - 1]
	mov r8b, byte ptr [rsi + rdx - 1]
	test dil, dil
	je .Lb7776
	cmp dil, r8b
	jne .Lb7776
	inc rdx
	cmp rcx, rdx
	jne .Lb7758
	jmp .Lb77a0
.Lb7776:
	cmp dil, r8b
	je .Lb77a0
	lea rdx, [rax + 1]
	cmp byte ptr [rax + 1], 0
	mov rax, rdx
	jne .Lb7753
	xor edi, edi
	jmp .Lb778f
.Lb778c:
	mov rdx, rax
.Lb778f:
	xor eax, eax
	test dil, dil
	cmovne rax, rdx
	cmp rcx, 1
	cmove rax, rdx
.Lb77a0:
	pop rbp
	ret
	.size strstr_b772e, . - strstr_b772e
.endif

// Finds a wide string inside another.
.ifndef FROM_C_wcsstr
	.section .text.wcsstr,"ax",@progbits
	.globl wcsstr
	.type wcsstr,@function
wcsstr:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	xor ecx, ecx
.Lb77ab:
	cmp word ptr [rsi + 2*rcx], 0
	lea rcx, [rcx + 1]
	jne .Lb77ab
	movzx edx, word ptr [rax]
	test dx, dx
	setne dil
	cmp rcx, 1
	je .Lb7808
	test dx, dx
	je .Lb7808
.Lb77cb:
	mov edx, 1
.Lb77d0:
	movzx edi, word ptr [rax + 2*rdx - 2]
	movzx r8d, word ptr [rsi + 2*rdx - 2]
	test di, di
	je .Lb77f0
	cmp di, r8w
	jne .Lb77f0
	inc rdx
	cmp rcx, rdx
	jne .Lb77d0
	jmp .Lb781c
.Lb77f0:
	cmp di, r8w
	je .Lb781c
	lea rdx, [rax + 2]
	cmp word ptr [rax + 2], 0
	mov rax, rdx
	jne .Lb77cb
	xor edi, edi
	jmp .Lb780b
.Lb7808:
	mov rdx, rax
.Lb780b:
	xor eax, eax
	test dil, dil
	cmovne rax, rdx
	cmp rcx, 1
	cmove rax, rdx
.Lb781c:
	pop rbp
	ret
	.size wcsstr, . - wcsstr
.endif

// Finds the first character from a set.
.ifndef FROM_C_strpbrk
	.section .text.strpbrk,"ax",@progbits
	.globl strpbrk
	.type strpbrk,@function
strpbrk:
	mov al, byte ptr [rdi]
	test al, al
	.byte 0x74,0x35
	.size strpbrk, . - strpbrk
.endif

// Loop part of strpbrk.
.ifndef FROM_C_scan_for_set_character
	.section .text.scan_for_set_character,"ax",@progbits
	.globl scan_for_set_character
	.type scan_for_set_character,@function
scan_for_set_character:
	push rbp
	mov rbp, rsp
	mov dl, byte ptr [rsi]
	inc rsi
	xor ecx, ecx
.Lb782f:
	cmp dl, al
	je .Lb7856
	mov r8, rsi
	mov r9d, edx
.Lb7839:
	test r9b, r9b
	je .Lb784b
	mov r9b, byte ptr [r8]
	inc r8
	cmp r9b, al
	jne .Lb7839
	jmp .Lb7856
.Lb784b:
	mov al, byte ptr [rdi + rcx + 1]
	inc rcx
	test al, al
	jne .Lb782f
.Lb7856:
	pop rbp
	jmp .Lb785b
	.globl inside_b7859
inside_b7859:
	xor ecx, ecx
.Lb785b:
	xor eax, eax
	cmp byte ptr [rdi + rcx], 0
	lea rcx, [rdi + rcx]
	cmovne rax, rcx
	ret
	.size scan_for_set_character, . - scan_for_set_character
.endif

// Length of the leading run of characters from a set.
.ifndef FROM_C_strspn
	.section .text.strspn,"ax",@progbits
	.globl strspn
	.type strspn,@function
strspn:
	mov cl, byte ptr [rdi]
	test cl, cl
	.byte 0x74,0x34
	.size strspn, . - strspn
.endif

// Loop part of strspn.
.ifndef FROM_C_count_leading_set_characters
	.section .text.count_leading_set_characters,"ax",@progbits
	.globl count_leading_set_characters
	.type count_leading_set_characters,@function
count_leading_set_characters:
	push rbp
	mov rbp, rsp
	mov dl, byte ptr [rsi]
	inc rsi
	xor eax, eax
.Lb787b:
	cmp dl, cl
	je .Lb78a2
	mov r8, rsi
	mov r9d, edx
.Lb7885:
	test r9b, r9b
	je .Lb7897
	mov r9b, byte ptr [r8]
	inc r8
	cmp r9b, cl
	jne .Lb7885
	jmp .Lb78a2
.Lb7897:
	mov cl, byte ptr [rdi + rax + 1]
	inc rax
	test cl, cl
	jne .Lb787b
.Lb78a2:
	pop rbp
	ret
	.globl inside_b78a4
inside_b78a4:
	xor eax, eax
	ret
	.globl inside_b78a7
inside_b78a7:
	movzx ecx, word ptr [rdi]
	test cx, cx
	.byte 0x74,0x3e
	.size count_leading_set_characters, . - count_leading_set_characters
.endif

// Finds the first wide character from a set.
.ifndef FROM_C_wcspbrk
	.section .text.wcspbrk,"ax",@progbits
	.globl wcspbrk
	.type wcspbrk,@function
wcspbrk:
	push rbp
	mov rbp, rsp
	movzx edx, word ptr [rsi]
	add rsi, 2
	xor eax, eax
.Lb78bc:
	cmp dx, cx
	je .Lb78ea
	mov r8, rsi
	mov r9d, edx
.Lb78c7:
	test r9w, r9w
	je .Lb78dd
	movzx r9d, word ptr [r8]
	add r8, 2
	cmp r9w, cx
	jne .Lb78c7
	jmp .Lb78ea
.Lb78dd:
	movzx ecx, word ptr [rdi + 2*rax + 2]
	inc rax
	test cx, cx
	jne .Lb78bc
.Lb78ea:
	pop rbp
	jmp .Lb78ef
	.globl inside_b78ed
inside_b78ed:
	xor eax, eax
.Lb78ef:
	lea rcx, [rdi + 2*rax]
	xor eax, eax
	cmp word ptr [rcx], 0
	cmovne rax, rcx
	ret
	.size wcspbrk, . - wcspbrk
.endif

// Wide form of strspn.
.ifndef FROM_C_wcsspn
	.section .text.wcsspn,"ax",@progbits
	.globl wcsspn
	.type wcsspn,@function
wcsspn:
	movzx ecx, word ptr [rdi]
	test cx, cx
	.byte 0x74,0x3d
	.size wcsspn, . - wcsspn
.endif

// Loop part of wcsspn.
.ifndef FROM_C_count_leading_wide_set_characters
	.section .text.count_leading_wide_set_characters,"ax",@progbits
	.globl count_leading_wide_set_characters
	.type count_leading_wide_set_characters,@function
count_leading_wide_set_characters:
	push rbp
	mov rbp, rsp
	movzx edx, word ptr [rsi]
	add rsi, 2
	xor eax, eax
.Lb7913:
	cmp dx, cx
	je .Lb7941
	mov r8, rsi
	mov r9d, edx
.Lb791e:
	test r9w, r9w
	je .Lb7934
	movzx r9d, word ptr [r8]
	add r8, 2
	cmp r9w, cx
	jne .Lb791e
	jmp .Lb7941
.Lb7934:
	movzx ecx, word ptr [rdi + 2*rax + 2]
	inc rax
	test cx, cx
	jne .Lb7913
.Lb7941:
	pop rbp
	ret
	.globl inside_b7943
inside_b7943:
	xor eax, eax
	ret
	.globl inside_b7946
inside_b7946:
	mov cl, byte ptr [rdi]
	test cl, cl
	.byte 0x74,0x32
	.size count_leading_wide_set_characters, . - count_leading_wide_set_characters
.endif

// Length of the leading run without characters from a set.
.ifndef FROM_C_strcspn
	.section .text.strcspn,"ax",@progbits
	.globl strcspn
	.type strcspn,@function
strcspn:
	push rbp
	mov rbp, rsp
	mov dl, byte ptr [rsi]
	inc rsi
	xor eax, eax
.Lb7957:
	cmp dl, cl
	je .Lb7971
	mov r8, rsi
	mov r9d, edx
.Lb7961:
	test r9b, r9b
	je .Lb797c
	mov r9b, byte ptr [r8]
	inc r8
	cmp r9b, cl
	jne .Lb7961
.Lb7971:
	mov cl, byte ptr [rdi + rax + 1]
	inc rax
	test cl, cl
	jne .Lb7957
.Lb797c:
	pop rbp
	ret
	.globl inside_b797e
inside_b797e:
	xor eax, eax
	ret
	.globl inside_b7981
inside_b7981:
	movzx ecx, word ptr [rdi]
	test cx, cx
	.byte 0x74,0x3b
	.size strcspn, . - strcspn
.endif

// Wide form of strcspn.
.ifndef FROM_C_wcscspn
	.section .text.wcscspn,"ax",@progbits
	.globl wcscspn
	.type wcscspn,@function
wcscspn:
	push rbp
	mov rbp, rsp
	movzx edx, word ptr [rsi]
	add rsi, 2
	xor eax, eax
.Lb7996:
	cmp dx, cx
	je .Lb79b5
	mov r8, rsi
	mov r9d, edx
.Lb79a1:
	test r9w, r9w
	je .Lb79c2
	movzx r9d, word ptr [r8]
	add r8, 2
	cmp r9w, cx
	jne .Lb79a1
.Lb79b5:
	movzx ecx, word ptr [rdi + 2*rax + 2]
	inc rax
	test cx, cx
	jne .Lb7996
.Lb79c2:
	pop rbp
	ret
	.globl inside_b79c4
inside_b79c4:
	xor eax, eax
	ret
	.size wcscspn, . - wcscspn
.endif

// Splits a string into tokens, keeping the position per thread.
.ifndef FROM_C_strtok
	.section .text.strtok,"ax",@progbits
	.globl strtok
	.type strtok,@function
strtok:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call _errno
	lea rdx, [rax + 8]
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b79ec
inside_b79ec:
	mov rax, rdi
	test rdi, rdi
	jne .Lb7a00
	mov rax, qword ptr [rdx]
	test rax, rax
	je .Lb7a94
.Lb7a00:
	push rbp
	mov rbp, rsp
	mov cl, byte ptr [rax]
	test cl, cl
	je .Lb7a73
	mov r8b, byte ptr [rsi]
	lea r9, [rsi + 1]
	xor edi, edi
.Lb7a13:
	cmp r8b, cl
	je .Lb7a2e
	mov r10, r9
	mov r11d, r8d
.Lb7a1e:
	test r11b, r11b
	je .Lb7a3b
	mov r11b, byte ptr [r10]
	inc r10
	cmp r11b, cl
	jne .Lb7a1e
.Lb7a2e:
	mov cl, byte ptr [rax + rdi + 1]
	inc rdi
	test cl, cl
	jne .Lb7a13
	jmp .Lb7a75
.Lb7a3b:
	add rax, rdi
	mov r8b, byte ptr [rsi]
	inc rsi
	xor edi, edi
.Lb7a46:
	cmp r8b, cl
	je .Lb7a6e
	mov r9, rsi
	mov r10d, r8d
.Lb7a51:
	test r10b, r10b
	je .Lb7a63
	mov r10b, byte ptr [r9]
	inc r9
	cmp r10b, cl
	jne .Lb7a51
	jmp .Lb7a6e
.Lb7a63:
	mov cl, byte ptr [rax + rdi + 1]
	inc rdi
	test cl, cl
	jne .Lb7a46
.Lb7a6e:
	mov rcx, rax
	jmp .Lb7a7f
.Lb7a73:
	xor edi, edi
.Lb7a75:
	mov rcx, rax
	add rcx, rdi
	xor eax, eax
	xor edi, edi
.Lb7a7f:
	lea rsi, [rcx + rdi]
	cmp byte ptr [rcx + rdi], 0
	je .Lb7a8f
	mov byte ptr [rsi], 0
	inc rsi
.Lb7a8f:
	mov qword ptr [rdx], rsi
	pop rbp
	ret
.Lb7a94:
	xor eax, eax
	ret
	.size strtok, . - strtok
.endif

// Splits a wide string into tokens.
.ifndef FROM_C_wcstok
	.section .text.wcstok,"ax",@progbits
	.globl wcstok
	.type wcstok,@function
wcstok:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	test rdx, rdx
	jne .Lb7ab5
	call _errno
	mov rdx, rax
	add rdx, 16
.Lb7ab5:
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b7ac4
inside_b7ac4:
	test rdi, rdi
	jne .Lb7ad5
	mov rdi, qword ptr [rdx]
	test rdi, rdi
	je .Lb7b7e
.Lb7ad5:
	push rbp
	mov rbp, rsp
	movzx ecx, word ptr [rdi]
	test cx, cx
	je .Lb7b5c
	movzx r8d, word ptr [rsi]
	lea r9, [rsi + 2]
	xor eax, eax
.Lb7aeb:
	cmp r8w, cx
	je .Lb7b0b
	mov r10, r9
	mov r11d, r8d
.Lb7af7:
	test r11w, r11w
	je .Lb7b1a
	movzx r11d, word ptr [r10]
	add r10, 2
	cmp r11w, cx
	jne .Lb7af7
.Lb7b0b:
	movzx ecx, word ptr [rdi + 2*rax + 2]
	inc rax
	test cx, cx
	jne .Lb7aeb
	jmp .Lb7b5e
.Lb7b1a:
	lea rax, [rdi + 2*rax]
	movzx r8d, word ptr [rsi]
	add rsi, 2
	xor edi, edi
.Lb7b28:
	cmp r8w, cx
	je .Lb7b57
	mov r9, rsi
	mov r10d, r8d
.Lb7b34:
	test r10w, r10w
	je .Lb7b4a
	movzx r10d, word ptr [r9]
	add r9, 2
	cmp r10w, cx
	jne .Lb7b34
	jmp .Lb7b57
.Lb7b4a:
	movzx ecx, word ptr [rax + 2*rdi + 2]
	inc rdi
	test cx, cx
	jne .Lb7b28
.Lb7b57:
	mov rcx, rax
	jmp .Lb7b66
.Lb7b5c:
	xor eax, eax
.Lb7b5e:
	lea rcx, [rdi + 2*rax]
	xor eax, eax
	xor edi, edi
.Lb7b66:
	lea rcx, [rcx + 2*rdi]
	cmp word ptr [rcx], 0
	je .Lb7b79
	mov word ptr [rcx], 0
	add rcx, 2
.Lb7b79:
	mov qword ptr [rdx], rcx
	pop rbp
	ret
.Lb7b7e:
	xor eax, eax
	ret
	.size wcstok, . - wcstok
.endif

// Duplicates a string.
.ifndef FROM_C__strdup
	.section .text._strdup,"ax",@progbits
	.globl _strdup
	.type _strdup,@function
_strdup:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Lb7bc1
	mov rbx, rdi
	xor r15d, r15d
.Lb7b96:
	cmp byte ptr [rbx + r15], 0
	lea r15, [r15 + 1]
	jne .Lb7b96
	mov rdi, r15
	call malloc_a8935
	test rax, rax
	je .Lb7bc1
	mov r14, rax
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r15
	call memcpy_import
	jmp .Lb7bc4
.Lb7bc1:
	xor r14d, r14d
.Lb7bc4:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _strdup, . - _strdup
.endif

// Duplicates a wide string.
.ifndef FROM_C__wcsdup
	.section .text._wcsdup,"ax",@progbits
	.globl _wcsdup
	.type _wcsdup,@function
_wcsdup:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Lb7c13
	mov rbx, rdi
	xor r15d, r15d
.Lb7be7:
	cmp word ptr [rbx + r15], 0
	lea r15, [r15 + 2]
	jne .Lb7be7
	mov rdi, r15
	call malloc_a8935
	test rax, rax
	je .Lb7c13
	mov r14, rax
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r15
	call memcpy_import
	jmp .Lb7c16
.Lb7c13:
	xor r14d, r14d
.Lb7c16:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _wcsdup, . - _wcsdup
.endif

// Lowers a string in place.
.ifndef FROM_C__strlwr
	.section .text._strlwr,"ax",@progbits
	.globl _strlwr
	.type _strlwr,@function
_strlwr:
	mov rax, rdi
	mov dl, byte ptr [rdi]
	test dl, dl
	.byte 0x74,0x29
	.size _strlwr, . - _strlwr
.endif

// Loop part of _strlwr.
.ifndef FROM_C_lower_string_loop
	.section .text.lower_string_loop,"ax",@progbits
	.globl lower_string_loop
	.type lower_string_loop,@function
lower_string_loop:
	push rbp
	mov rbp, rsp
	lea rcx, [rax + 1]
.Lb7c35:
	movzx edx, dl
	lea esi, [rdx - 65]
	lea edi, [rdx + 32]
	cmp esi, 26
	movzx esi, dil
	cmovae esi, edx
	mov byte ptr [rcx - 1], sil
	mov dl, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .Lb7c35
	pop rbp
	.globl inside_b7c56
inside_b7c56:
	ret
	.size lower_string_loop, . - lower_string_loop
.endif

// Lowers a wide string in place.
.ifndef FROM_C__wcslwr
	.section .text._wcslwr,"ax",@progbits
	.globl _wcslwr
	.type _wcslwr,@function
_wcslwr:
	mov rax, rdi
	movzx ecx, word ptr [rdi]
	test cx, cx
	.byte 0x74,0x3a
	.size _wcslwr, . - _wcslwr
.endif

// Loop part of _wcslwr.
.ifndef FROM_C_lower_wide_string_loop
	.section .text.lower_wide_string_loop,"ax",@progbits
	.globl lower_wide_string_loop
	.type lower_wide_string_loop,@function
lower_wide_string_loop:
	push rbp
	mov rbp, rsp
	lea rdx, [rax + 2]
.Lb7c6a:
	movzx esi, cx
	lea edi, [rsi - 65]
	cmp edi, 26
	jb .Lb7c88
	cmp esi, 215
	je .Lb7c8b
	add esi, 4294967104
	cmp esi, 30
	ja .Lb7c8b
.Lb7c88:
	add ecx, 32
.Lb7c8b:
	mov word ptr [rdx - 2], cx
	movzx ecx, word ptr [rdx]
	add rdx, 2
	test cx, cx
	jne .Lb7c6a
	pop rbp
	.globl inside_b7c9c
inside_b7c9c:
	ret
	.size lower_wide_string_loop, . - lower_wide_string_loop
.endif

// Uppers a string in place.
.ifndef FROM_C__strupr
	.section .text._strupr,"ax",@progbits
	.globl _strupr
	.type _strupr,@function
_strupr:
	mov rax, rdi
	mov dl, byte ptr [rdi]
	test dl, dl
	.byte 0x74,0x29
	.size _strupr, . - _strupr
.endif

// Loop part of _strupr.
.ifndef FROM_C_upper_string_loop
	.section .text.upper_string_loop,"ax",@progbits
	.globl upper_string_loop
	.type upper_string_loop,@function
upper_string_loop:
	push rbp
	mov rbp, rsp
	lea rcx, [rax + 1]
.Lb7cae:
	movzx edx, dl
	lea esi, [rdx - 97]
	lea edi, [rdx - 32]
	cmp esi, 26
	movzx esi, dil
	cmovae esi, edx
	mov byte ptr [rcx - 1], sil
	mov dl, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .Lb7cae
	pop rbp
	.globl inside_b7ccf
inside_b7ccf:
	ret
	.size upper_string_loop, . - upper_string_loop
.endif

// Uppers a wide string in place.
.ifndef FROM_C__wcsupr
	.section .text._wcsupr,"ax",@progbits
	.globl _wcsupr
	.type _wcsupr,@function
_wcsupr:
	mov rax, rdi
	movzx ecx, word ptr [rdi]
	test cx, cx
	je .Lb7d15
	push rbp
	mov rbp, rsp
	lea rdx, [rax + 2]
.Lb7ce3:
	movzx esi, cx
	lea edi, [rsi - 97]
	cmp edi, 26
	jb .Lb7d01
	cmp esi, 247
	je .Lb7d04
	add esi, 4294967072
	cmp esi, 30
	ja .Lb7d04
.Lb7d01:
	add ecx, -32
.Lb7d04:
	mov word ptr [rdx - 2], cx
	movzx ecx, word ptr [rdx]
	add rdx, 2
	test cx, cx
	jne .Lb7ce3
	pop rbp
.Lb7d15:
	ret
	.size _wcsupr, . - _wcsupr
.endif

// Lowers a string after checking its buffer.
.ifndef FROM_C__strlwr_s
	.section .text._strlwr_s,"ax",@progbits
	.globl _strlwr_s
	.type _strlwr_s,@function
_strlwr_s:
	test rdi, rdi
	.byte 0x74,0x4b
	xor eax, eax
	test rsi, rsi
	je .Lb7d32
.Lb7d22:
	cmp byte ptr [rdi + rax], 0
	je .Lb7d32
	inc rax
	cmp rsi, rax
	jne .Lb7d22
	.byte 0xeb,0x34
.Lb7d32:
	cmp rax, rsi
	.byte 0x73,0x2f
	mov al, byte ptr [rdi]
	test al, al
	.byte 0x74,0x26
	.size _strlwr_s, . - _strlwr_s
.endif

// Loop part of _strlwr_s.
.ifndef FROM_C_lower_checked_string_loop
	.section .text.lower_checked_string_loop,"ax",@progbits
	.globl lower_checked_string_loop
	.type lower_checked_string_loop,@function
lower_checked_string_loop:
	push rbp
	mov rbp, rsp
	inc rdi
.Lb7d44:
	movzx eax, al
	lea ecx, [rax - 65]
	lea edx, [rax + 32]
	cmp ecx, 26
	movzx ecx, dl
	cmovae ecx, eax
	mov byte ptr [rdi - 1], cl
	mov al, byte ptr [rdi]
	inc rdi
	test al, al
	jne .Lb7d44
	pop rbp
	.globl inside_b7d63
inside_b7d63:
	xor eax, eax
	ret
	.globl inside_b7d66
inside_b7d66:
	mov edi, 22
	jmp set_errno_value
	.size lower_checked_string_loop, . - lower_checked_string_loop
.endif

// Lowers a wide string after checking its buffer.
.ifndef FROM_C__wcslwr_s
	.section .text._wcslwr_s,"ax",@progbits
	.globl _wcslwr_s
	.type _wcslwr_s,@function
_wcslwr_s:
	test rdi, rdi
	.byte 0x74,0x2a
	xor eax, eax
	test rsi, rsi
	je .Lb7d8d
.Lb7d7c:
	cmp word ptr [rdi + 2*rax], 0
	je .Lb7d8d
	inc rax
	cmp rsi, rax
	jne .Lb7d7c
	.byte 0xeb,0x12
.Lb7d8d:
	cmp rax, rsi
	.byte 0x73,0x0d
	.size _wcslwr_s, . - _wcslwr_s
.endif

// Runs the wide lowering and returns success.
.ifndef FROM_C_finish_wide_lowering
	.section .text.finish_wide_lowering,"ax",@progbits
	.globl finish_wide_lowering
	.type finish_wide_lowering,@function
finish_wide_lowering:
	push rbp
	mov rbp, rsp
	call _wcslwr
	xor eax, eax
	pop rbp
	ret
	.globl inside_b7d9f
inside_b7d9f:
	mov edi, 22
	jmp set_errno_value
	.size finish_wide_lowering, . - finish_wide_lowering
.endif

// Uppers a string after checking its buffer.
.ifndef FROM_C__strupr_s
	.section .text._strupr_s,"ax",@progbits
	.globl _strupr_s
	.type _strupr_s,@function
_strupr_s:
	test rdi, rdi
	.byte 0x74,0x4b
	xor eax, eax
	test rsi, rsi
	je .Lb7dc5
.Lb7db5:
	cmp byte ptr [rdi + rax], 0
	je .Lb7dc5
	inc rax
	cmp rsi, rax
	jne .Lb7db5
	.byte 0xeb,0x34
.Lb7dc5:
	cmp rax, rsi
	.byte 0x73,0x2f
	mov al, byte ptr [rdi]
	test al, al
	.byte 0x74,0x26
	.size _strupr_s, . - _strupr_s
.endif

// Loop part of _strupr_s.
.ifndef FROM_C_upper_checked_string_loop
	.section .text.upper_checked_string_loop,"ax",@progbits
	.globl upper_checked_string_loop
	.type upper_checked_string_loop,@function
upper_checked_string_loop:
	push rbp
	mov rbp, rsp
	inc rdi
.Lb7dd7:
	movzx eax, al
	lea ecx, [rax - 97]
	lea edx, [rax - 32]
	cmp ecx, 26
	movzx ecx, dl
	cmovae ecx, eax
	mov byte ptr [rdi - 1], cl
	mov al, byte ptr [rdi]
	inc rdi
	test al, al
	jne .Lb7dd7
	pop rbp
	.globl inside_b7df6
inside_b7df6:
	xor eax, eax
	ret
	.globl inside_b7df9
inside_b7df9:
	mov edi, 22
	jmp set_errno_value
	.size upper_checked_string_loop, . - upper_checked_string_loop
.endif

// Uppers a wide string after checking its buffer.
.ifndef FROM_C__wcsupr_s
	.section .text._wcsupr_s,"ax",@progbits
	.globl _wcsupr_s
	.type _wcsupr_s,@function
_wcsupr_s:
	test rdi, rdi
	.byte 0x74,0x2a
	xor eax, eax
	test rsi, rsi
	je .Lb7e20
.Lb7e0f:
	cmp word ptr [rdi + 2*rax], 0
	je .Lb7e20
	inc rax
	cmp rsi, rax
	jne .Lb7e0f
	.byte 0xeb,0x12
.Lb7e20:
	cmp rax, rsi
	.byte 0x73,0x0d
	.size _wcsupr_s, . - _wcsupr_s
.endif

// Runs the wide uppering and returns success.
.ifndef FROM_C_finish_wide_uppering
	.section .text.finish_wide_uppering,"ax",@progbits
	.globl finish_wide_uppering
	.type finish_wide_uppering,@function
finish_wide_uppering:
	push rbp
	mov rbp, rsp
	call _wcsupr
	xor eax, eax
	pop rbp
	ret
	.globl inside_b7e32
inside_b7e32:
	mov edi, 22
	jmp set_errno_value
	.size finish_wide_uppering, . - finish_wide_uppering
.endif

// Reverses a string in place.
.ifndef FROM_C__strrev
	.section .text._strrev,"ax",@progbits
	.globl _strrev
	.type _strrev,@function
_strrev:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rcx, -1
.Lb7e4a:
	cmp byte ptr [rax + rcx + 1], 0
	lea rcx, [rcx + 1]
	jne .Lb7e4a
	cmp rcx, 2
	jb .Lb7e84
	dec rcx
	mov edx, 1
.Lb7e63:
	mov sil, byte ptr [rax + rdx - 1]
	mov dil, byte ptr [rax + rcx]
	mov byte ptr [rax + rdx - 1], dil
	mov byte ptr [rax + rcx], sil
	inc rdx
	lea rsi, [rcx - 1]
	cmp rdx, rcx
	mov rcx, rsi
	jb .Lb7e63
.Lb7e84:
	pop rbp
	ret
	.size _strrev, . - _strrev
.endif

// Reverses a wide string in place.
.ifndef FROM_C__wcsrev
	.section .text._wcsrev,"ax",@progbits
	.globl _wcsrev
	.type _wcsrev,@function
_wcsrev:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rcx, -1
.Lb7e94:
	cmp word ptr [rax + 2*rcx + 2], 0
	lea rcx, [rcx + 1]
	jne .Lb7e94
	cmp rcx, 2
	jb .Lb7ecf
	dec rcx
	mov edx, 1
.Lb7eae:
	movzx esi, word ptr [rax + 2*rdx - 2]
	movzx edi, word ptr [rax + 2*rcx]
	mov word ptr [rax + 2*rdx - 2], di
	mov word ptr [rax + 2*rcx], si
	inc rdx
	lea rsi, [rcx - 1]
	cmp rdx, rcx
	mov rcx, rsi
	jb .Lb7eae
.Lb7ecf:
	pop rbp
	ret
	.size _wcsrev, . - _wcsrev
.endif

// Fills a string with one character.
.ifndef FROM_C__strset
	.section .text._strset,"ax",@progbits
	.globl _strset
	.type _strset,@function
_strset:
	mov rax, rdi
	cmp byte ptr [rdi], 0
	.byte 0x74,0x16
	.size _strset, . - _strset
.endif

// Loop part of _strset.
.ifndef FROM_C_fill_string_loop
	.section .text.fill_string_loop,"ax",@progbits
	.globl fill_string_loop
	.type fill_string_loop,@function
fill_string_loop:
	push rbp
	mov rbp, rsp
	lea rcx, [rax + 1]
.Lb7ee1:
	mov byte ptr [rcx - 1], sil
	cmp byte ptr [rcx], 0
	lea rcx, [rcx + 1]
	jne .Lb7ee1
	pop rbp
	.globl inside_b7eef
inside_b7eef:
	ret
	.size fill_string_loop, . - fill_string_loop
.endif

// Fills a wide string with one character.
.ifndef FROM_C__wcsset
	.section .text._wcsset,"ax",@progbits
	.globl _wcsset
	.type _wcsset,@function
_wcsset:
	mov rax, rdi
	cmp word ptr [rdi], 0
	.byte 0x74,0x17
	.size _wcsset, . - _wcsset
.endif

// Loop part of _wcsset.
.ifndef FROM_C_fill_wide_string_loop
	.section .text.fill_wide_string_loop,"ax",@progbits
	.globl fill_wide_string_loop
	.type fill_wide_string_loop,@function
fill_wide_string_loop:
	push rbp
	mov rbp, rsp
	lea rcx, [rax + 2]
.Lb7f01:
	mov word ptr [rcx - 2], si
	cmp word ptr [rcx], 0
	lea rcx, [rcx + 2]
	jne .Lb7f01
	pop rbp
	.globl inside_b7f10
inside_b7f10:
	ret
	.size fill_wide_string_loop, . - fill_wide_string_loop
.endif

// Tests for a letter.
.ifndef FROM_C_isalpha
	.section .text.isalpha,"ax",@progbits
	.globl isalpha
	.type isalpha,@function
isalpha:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb7f33
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 259
.Lb7f33:
	pop rbp
	ret
	.size isalpha, . - isalpha
.endif

// Tests a character against a class mask.
.ifndef FROM_C__isctype
	.section .text._isctype,"ax",@progbits
	.globl _isctype
	.type _isctype,@function
_isctype:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb7f54
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, esi
.Lb7f54:
	pop rbp
	ret
	.size _isctype, . - _isctype
.endif

// Tests for an upper case letter.
.ifndef FROM_C_isupper
	.section .text.isupper,"ax",@progbits
	.globl isupper
	.type isupper,@function
isupper:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb7f76
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 1
.Lb7f76:
	pop rbp
	ret
	.size isupper, . - isupper
.endif

// Tests for a lower case letter.
.ifndef FROM_C_islower
	.section .text.islower,"ax",@progbits
	.globl islower
	.type islower,@function
islower:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb7f98
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 2
.Lb7f98:
	pop rbp
	ret
	.size islower, . - islower
.endif

// Tests for a digit.
.ifndef FROM_C_isdigit
	.section .text.isdigit,"ax",@progbits
	.globl isdigit
	.type isdigit,@function
isdigit:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb7fba
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 4
.Lb7fba:
	pop rbp
	ret
	.size isdigit, . - isdigit
.endif

// Tests for a hex digit.
.ifndef FROM_C_isxdigit
	.section .text.isxdigit,"ax",@progbits
	.globl isxdigit
	.type isxdigit,@function
isxdigit:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb7fde
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 128
.Lb7fde:
	pop rbp
	ret
	.size isxdigit, . - isxdigit
.endif

// Tests for white space.
.ifndef FROM_C_isspace
	.section .text.isspace,"ax",@progbits
	.globl isspace
	.type isspace,@function
isspace:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb8000
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 8
.Lb8000:
	pop rbp
	ret
	.size isspace, . - isspace
.endif

// Tests for punctuation.
.ifndef FROM_C_ispunct
	.section .text.ispunct,"ax",@progbits
	.globl ispunct
	.type ispunct,@function
ispunct:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb8022
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 16
.Lb8022:
	pop rbp
	ret
	.size ispunct, . - ispunct
.endif

// Tests for a letter or digit.
.ifndef FROM_C_isalnum
	.section .text.isalnum,"ax",@progbits
	.globl isalnum
	.type isalnum,@function
isalnum:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb8046
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 263
.Lb8046:
	pop rbp
	ret
	.size isalnum, . - isalnum
.endif

// Tests for a printable character.
.ifndef FROM_C_isprint
	.section .text.isprint,"ax",@progbits
	.globl isprint
	.type isprint,@function
isprint:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edi, 9
	je .Lb806f
	inc edi
	cmp edi, 256
	ja .Lb806f
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 343
.Lb806f:
	pop rbp
	ret
	.size isprint, . - isprint
.endif

// Tests for a visible character.
.ifndef FROM_C_isgraph
	.section .text.isgraph,"ax",@progbits
	.globl isgraph
	.type isgraph,@function
isgraph:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb8093
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 279
.Lb8093:
	pop rbp
	ret
	.size isgraph, . - isgraph
.endif

// Tests for a control character.
.ifndef FROM_C_iscntrl
	.section .text.iscntrl,"ax",@progbits
	.globl iscntrl
	.type iscntrl,@function
iscntrl:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb80b5
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 32
.Lb80b5:
	pop rbp
	ret
	.size iscntrl, . - iscntrl
.endif

// Tests for a blank.
.ifndef FROM_C_isblank
	.section .text.isblank,"ax",@progbits
	.globl isblank
	.type isblank,@function
isblank:
	push rbp
	mov rbp, rsp
	inc edi
	xor eax, eax
	cmp edi, 256
	ja .Lb80d7
	mov eax, edi
	lea rcx, [rip + c_runtime_data_1bbae0]
	movzx eax, word ptr [rcx + 2*rax]
	and eax, 64
.Lb80d7:
	pop rbp
	ret
	.size isblank, . - isblank
.endif

// Tests for an ASCII value.
.ifndef FROM_C_isascii
	.section .text.isascii,"ax",@progbits
	.globl isascii
	.type isascii,@function
isascii:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edi, 128
	setb al
	pop rbp
	ret
	.size isascii, . - isascii
.endif

// Returns class bits of a wide character, covering ASCII and Latin-1.
.ifndef FROM_C_classify_wide_character
	.section .text.classify_wide_character,"ax",@progbits
	.globl classify_wide_character
	.type classify_wide_character,@function
classify_wide_character:
	push rbp
	mov rbp, rsp
	mov eax, esi
	cmp edi, 12288
	je .Lb8100
	cmp edi, 160
	jne .Lb8105
.Lb8100:
	and eax, 72
.Lb8103:
	pop rbp
	ret
.Lb8105:
	movzx esi, di
	cmp esi, 191
	ja .Lb8123
	mov ecx, edi
	lea rdx, [rip + c_runtime_data_1bbae0]
	and ax, word ptr [rdx + 2*rcx + 2]
	movzx eax, ax
	jmp .Lb8103
.Lb8123:
	movzx edx, ax
	mov ecx, edx
	and ecx, 256
	lea eax, [rdi - 65]
	cmp eax, 26
	jb .Lb8149
	cmp esi, 215
	je .Lb8150
	lea eax, [rdi - 223]
	cmp eax, -31
	jb .Lb8150
.Lb8149:
	and edx, 1
	mov eax, edx
	jmp .Lb817a
.Lb8150:
	lea eax, [rdi - 97]
	cmp eax, 26
	jb .Lb816d
	cmp esi, 247
	je .Lb817e
	lea eax, [rdi - 224]
	mov esi, edi
	cmp eax, 30
	ja .Lb8170
.Lb816d:
	lea esi, [rdi - 32]
.Lb8170:
	and edx, 2
	xor eax, eax
	cmp esi, edi
	cmovne eax, edx
.Lb817a:
	or eax, ecx
	jmp .Lb8103
.Lb817e:
	mov esi, edi
	jmp .Lb8170
	.size classify_wide_character, . - classify_wide_character
.endif

// Lowers an ASCII letter.
.ifndef FROM_C_tolower
	.section .text.tolower,"ax",@progbits
	.globl tolower
	.type tolower,@function
tolower:
	push rbp
	mov rbp, rsp
	lea ecx, [rdi - 65]
	lea eax, [rdi + 32]
	cmp ecx, 26
	cmovae eax, edi
	pop rbp
	ret
	.size tolower, . - tolower
.endif

// Uppers an ASCII letter.
.ifndef FROM_C_toupper
	.section .text.toupper,"ax",@progbits
	.globl toupper
	.type toupper,@function
toupper:
	push rbp
	mov rbp, rsp
	lea ecx, [rdi - 97]
	lea eax, [rdi - 32]
	cmp ecx, 26
	cmovae eax, edi
	pop rbp
	ret
	.size toupper, . - toupper
.endif

// Returns the character class table.
.ifndef FROM_C___pctype_func
	.section .text.__pctype_func,"ax",@progbits
	.globl __pctype_func
	.type __pctype_func,@function
__pctype_func:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + c_runtime_pointer_1f1cc0]
	pop rbp
	ret
	.size __pctype_func, . - __pctype_func
.endif

// Converts a multibyte string to wide text.
.ifndef FROM_C_mbstowcs
	.section .text.mbstowcs,"ax",@progbits
	.globl mbstowcs
	.type mbstowcs,@function
mbstowcs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rsi, rsi
	je .Lb8271
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	mov r12, -1
.Lb81da:
	cmp byte ptr [r15 + r12 + 1], 0
	lea r12, [r12 + 1]
	jne .Lb81da
	test r14, r14
	je .Lb828a
	mov qword ptr [rbp - 48], 0
	xor r13d, r13d
	test rbx, rbx
	setne al
	je .Lb825d
	test r12, r12
	je .Lb825d
	xor r13d, r13d
.Lb820b:
	mov rdi, r15
	mov rsi, r12
	lea rdx, [rbp - 48]
	call decode_utf8_character
	cmp eax, 65536
	jb .Lb8242
	lea ecx, [rax + 67043328]
	shr ecx, 10
	add ecx, 4294957056
	mov word ptr [r14 + 2*r13], cx
	inc r13
	and eax, 1023
	or eax, 56320
.Lb8242:
	cmp r13, rbx
	jae .Lb824c
	mov word ptr [r14 + 2*r13], ax
.Lb824c:
	inc r13
	cmp r13, rbx
	setb al
	jae .Lb825d
	cmp qword ptr [rbp - 48], r12
	jb .Lb820b
.Lb825d:
	test al, al
	je .Lb8268
	mov word ptr [r14 + 2*r13], 0
.Lb8268:
	cmp r13, rbx
	cmovb rbx, r13
	jmp .Lb8278
.Lb8271:
	mov rbx, -1
.Lb8278:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb828a:
	mov rdi, r15
	mov rsi, r12
	xor edx, edx
	xor ecx, ecx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp convert_utf8_to_utf16_a81b7
	.size mbstowcs, . - mbstowcs
.endif

// Converts a wide string to multibyte text.
.ifndef FROM_C_wcstombs
	.section .text.wcstombs,"ax",@progbits
	.globl wcstombs
	.type wcstombs,@function
wcstombs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rsi, rsi
	je .Lb83af
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	mov r12, -1
.Lb82ce:
	cmp word ptr [r15 + 2*r12 + 2], 0
	lea r12, [r12 + 1]
	jne .Lb82ce
	test r14, r14
	je .Lb83c8
	mov qword ptr [rbp - 48], 0
	test rbx, rbx
	setne al
	xor r13d, r13d
	test r12, r12
	je .Lb839d
	test rbx, rbx
	je .Lb839d
	xor r13d, r13d
.Lb830b:
	mov rdi, r15
	mov rsi, r12
	lea rdx, [rbp - 48]
	call decode_utf16_character
	cmp eax, 127
	ja .Lb8328
	mov byte ptr [r14 + r13], al
	inc r13
	jmp .Lb8388
.Lb8328:
	cmp eax, 65536
	mov edx, 3
	sbb edx, 0
	cmp eax, 2048
	mov ecx, 1
	cmovb edx, ecx
	mov esi, 32640
	mov ecx, edx
	shr esi, cl
	lea edi, [rdx + rdx]
	lea ecx, [rdi + 2*rdi]
	mov r8d, eax
	shr r8d, cl
	or r8d, esi
	mov byte ptr [r14 + r13], r8b
	inc r13
	lea ecx, [rdi + 2*rdi]
	add ecx, -6
.Lb8367:
	cmp r13, rbx
	jae .Lb837c
	mov esi, eax
	shr esi, cl
	and sil, 63
	or sil, -128
	mov byte ptr [r14 + r13], sil
.Lb837c:
	dec edx
	inc r13
	add ecx, -6
	test edx, edx
	jne .Lb8367
.Lb8388:
	cmp r13, rbx
	setb al
	cmp qword ptr [rbp - 48], r12
	jae .Lb839d
	cmp r13, rbx
	jb .Lb830b
.Lb839d:
	test al, al
	je .Lb83a6
	mov byte ptr [r14 + r13], 0
.Lb83a6:
	cmp r13, rbx
	cmovb rbx, r13
	jmp .Lb83b6
.Lb83af:
	mov rbx, -1
.Lb83b6:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb83c8:
	mov rdi, r15
	mov rsi, r12
	xor edx, edx
	xor ecx, ecx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp convert_utf16_to_utf8_a7116
	.size wcstombs, . - wcstombs
.endif

// Converts to wide text with size checks.
.ifndef FROM_C_mbstowcs_s
	.section .text.mbstowcs_s,"ax",@progbits
	.globl mbstowcs_s
	.type mbstowcs_s,@function
mbstowcs_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, r8
	mov r12, rcx
	mov r15, rsi
	mov r14, rdi
	test rdi, rdi
	je .Lb840e
	mov qword ptr [r14], 0
.Lb840e:
	test r12, r12
	je .Lb841d
	test r15, r15
	je .Lb8435
	test rdx, rdx
	jne .Lb8435
.Lb841d:
	mov edi, 22
.Lb8422:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lb8435:
	cmp rbx, -1
	mov qword ptr [rbp - 56], rdx
	je .Lb845b
	xor r13d, r13d
	test rbx, rbx
	je .Lb8471
.Lb8447:
	cmp byte ptr [r12 + r13], 0
	je .Lb8471
	inc r13
	cmp rbx, r13
	jne .Lb8447
	mov r13, rbx
	jmp .Lb8471
.Lb845b:
	mov rax, -1
.Lb8462:
	lea r13, [rax + 1]
	cmp byte ptr [r12 + rax + 1], 0
	mov rax, r13
	jne .Lb8462
.Lb8471:
	xor eax, eax
	mov qword ptr [rbp - 48], rax
	mov rdi, r12
	mov rsi, r13
	xor edx, edx
	xor ecx, ecx
	call convert_utf8_to_utf16_a81b7
	test r14, r14
	je .Lb8492
	lea rcx, [rax + 1]
	mov qword ptr [r14], rcx
.Lb8492:
	test r15, r15
	mov rdx, qword ptr [rbp - 56]
	je .Lb84f7
	cmp rbx, -1
	je .Lb84b6
	cmp rax, rdx
	jb .Lb84b6
	mov word ptr [r15], 0
	mov edi, 34
	jmp .Lb8422
.Lb84b6:
	lea rcx, [rax + 1]
	cmp rax, rdx
	cmovae rcx, rdx
	mov rdi, r12
	mov rsi, r13
	mov rbx, rax
	mov rdx, r15
	call convert_utf8_to_utf16_a81b7
	mov rdx, rbx
	mov rcx, qword ptr [rbp - 56]
	test r14, r14
	je .Lb84e6
	cmp rdx, rcx
	jb .Lb84e6
	mov qword ptr [r14], rcx
.Lb84e6:
	xor eax, eax
	cmp rdx, rcx
	mov ecx, 80
	cmovb ecx, eax
	mov qword ptr [rbp - 48], rcx
.Lb84f7:
	mov rax, qword ptr [rbp - 48]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size mbstowcs_s, . - mbstowcs_s
.endif

// Converts to multibyte text with size checks.
.ifndef FROM_C_wcstombs_s
	.section .text.wcstombs_s,"ax",@progbits
	.globl wcstombs_s
	.type wcstombs_s,@function
wcstombs_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, rcx
	mov r15, rsi
	mov r14, rdi
	test rdi, rdi
	je .Lb8530
	mov qword ptr [r14], 0
.Lb8530:
	test r12, r12
	je .Lb853f
	test r15, r15
	je .Lb8557
	test rdx, rdx
	jne .Lb8557
.Lb853f:
	mov edi, 22
.Lb8544:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lb8557:
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 56], rdx
	mov rbx, -1
.Lb8566:
	cmp word ptr [r12 + 2*rbx + 2], 0
	lea rbx, [rbx + 1]
	jne .Lb8566
	xor eax, eax
	mov qword ptr [rbp - 48], rax
	mov rdi, r12
	mov rsi, rbx
	xor edx, edx
	xor ecx, ecx
	call convert_utf16_to_utf8_a7116
	mov r13, rax
	mov rcx, qword ptr [rbp - 64]
	cmp rax, rcx
	cmovae r13, rcx
	test r14, r14
	je .Lb85a2
	lea rax, [r13 + 1]
	mov qword ptr [r14], rax
.Lb85a2:
	test r15, r15
	mov rax, qword ptr [rbp - 56]
	je .Lb85fc
	cmp rcx, -1
	je .Lb85c1
	cmp r13, rax
	jb .Lb85c1
	mov byte ptr [r15], 0
	mov edi, 34
	jmp .Lb8544
.Lb85c1:
	lea rcx, [r13 + 1]
	cmp r13, rax
	cmovae rcx, rax
	mov rdi, r12
	mov rsi, rbx
	mov rdx, r15
	call convert_utf16_to_utf8_a7116
	mov rcx, qword ptr [rbp - 56]
	test r14, r14
	je .Lb85eb
	cmp r13, rcx
	jb .Lb85eb
	mov qword ptr [r14], rcx
.Lb85eb:
	xor eax, eax
	cmp r13, rcx
	mov ecx, 80
	cmovb ecx, eax
	mov qword ptr [rbp - 48], rcx
.Lb85fc:
	mov rax, qword ptr [rbp - 48]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size wcstombs_s, . - wcstombs_s
.endif

// Converts one multibyte character to a wide character.
.ifndef FROM_C_mbtowc
	.section .text.mbtowc,"ax",@progbits
	.globl mbtowc
	.type mbtowc,@function
mbtowc:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b8619
inside_b8619:
	xor eax, eax
	test rsi, rsi
	je .Lb869a
	test rdx, rdx
	je .Lb869a
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, rsi
	mov rbx, rdi
	mov qword ptr [rbp - 24], 0
	cmp rdx, 4
	mov eax, 4
	cmovb rax, rdx
	xor esi, esi
.Lb864d:
	cmp byte ptr [r14 + rsi], 0
	je .Lb865f
	inc rsi
	cmp rax, rsi
	jne .Lb864d
	mov rsi, rax
.Lb865f:
	lea rdx, [rbp - 24]
	mov rdi, r14
	call decode_utf8_character
	cmp byte ptr [r14], 0
	jne .Lb8679
	mov qword ptr [rbp - 24], 0
.Lb8679:
	test rbx, rbx
	je .Lb868e
	cmp eax, 65536
	mov ecx, 65533
	cmovb ecx, eax
	mov word ptr [rbx], cx
.Lb868e:
	mov rax, qword ptr [rbp - 24]
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.Lb869a:
	ret
	.size mbtowc, . - mbtowc
.endif

// Unsure: small wrapper beside mbtowc, probably the character length.
.ifndef FROM_C_mblen
	.section .text.mblen,"ax",@progbits
	.globl mblen
	.type mblen,@function
mblen:
	push rbp
	mov rbp, rsp
	mov rdx, rsi
	mov rsi, rdi
	xor edi, edi
	pop rbp
	jmp inside_b8619
	.size mblen, . - mblen
.endif

// Counts the UTF-16 length of a multibyte string.
.ifndef FROM_C__mbstrlen
	.section .text._mbstrlen,"ax",@progbits
	.globl _mbstrlen
	.type _mbstrlen,@function
_mbstrlen:
	push rbp
	mov rbp, rsp
	mov rsi, -1
.Lb86b8:
	cmp byte ptr [rdi + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lb86b8
	xor edx, edx
	xor ecx, ecx
	pop rbp
	jmp convert_utf8_to_utf16_a81b7
	.size _mbstrlen, . - _mbstrlen
.endif

// Widens an ASCII byte or returns the error value.
.ifndef FROM_C_btowc
	.section .text.btowc,"ax",@progbits
	.globl btowc
	.type btowc,@function
btowc:
	push rbp
	mov rbp, rsp
	cmp edi, 127
	mov eax, 65535
	cmovbe eax, edi
	pop rbp
	ret
	.size btowc, . - btowc
.endif

// Splits a path with the standard buffer sizes.
.ifndef FROM_C__splitpath
	.section .text._splitpath,"ax",@progbits
	.globl _splitpath
	.type _splitpath,@function
_splitpath:
	push rbp
	mov rbp, rsp
	mov rax, r8
	mov r9, rcx
	mov rcx, rdx
	sub rsp, 8
	mov r10d, 256
	mov edx, 3
	mov r8d, 256
	push r10
	push rax
	push r10
	call split_narrow_path
	add rsp, 32
	pop rbp
	ret
	.size _splitpath, . - _splitpath
.endif

// Splits a path into drive, folder, name and extension.
.ifndef FROM_C_split_narrow_path
	.section .text.split_narrow_path,"ax",@progbits
	.globl split_narrow_path
	.type split_narrow_path,@function
split_narrow_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 56], r8
	test rdi, rdi
	je .Lb8862
	mov r10, rdi
	cmp byte ptr [rdi], 0
	mov rbx, rdi
	je .Lb8747
	xor eax, eax
	cmp byte ptr [r10 + 1], 58
	sete al
	lea rbx, [r10 + 2*rax]
.Lb8747:
	mov r12, qword ptr [rbp + 32]
	mov rax, qword ptr [rbp + 24]
	mov qword ptr [rbp - 104], rax
	mov r8, qword ptr [rbp + 16]
	xor eax, eax
	mov r15, rbx
	mov r11, rbx
.Lb875f:
	movzx edi, byte ptr [r11]
	cmp edi, 46
	jle .Lb877a
	cmp edi, 47
	je .Lb8772
	cmp edi, 92
	jne .Lb8785
.Lb8772:
	lea r15, [r11 + 1]
	xor eax, eax
	jmp .Lb8785
.Lb877a:
	jne .Lb8781
	mov rax, r11
	jmp .Lb8785
.Lb8781:
	test edi, edi
	je .Lb878a
.Lb8785:
	inc r11
	jmp .Lb875f
.Lb878a:
	lea r13, [r15 - 1]
	mov r14, r13
.Lb8791:
	inc r14
	cmp byte ptr [r13 + 1], 0
	lea r13, [r13 + 1]
	jne .Lb8791
	test rax, rax
	cmovne r13, rax
	mov r11b, 1
	test rsi, rsi
	mov qword ptr [rbp - 72], r12
	mov qword ptr [rbp - 64], r8
	je .Lb880e
	test rdx, rdx
	je .Lb880e
	mov rdi, rsi
	mov rax, rbx
	sub rax, r10
	xor r12d, r12d
	cmp rax, rdx
	setb dl
	mov dword ptr [rbp - 44], edx
	cmovb r12, rax
	mov rsi, r10
	mov rdx, r12
	mov qword ptr [rbp - 96], r9
	mov qword ptr [rbp - 88], rbx
	mov rbx, rcx
	mov qword ptr [rbp - 80], rdi
	call memcpy_import
	mov r11d, dword ptr [rbp - 44]
	mov r8, qword ptr [rbp - 64]
	mov rcx, rbx
	mov rbx, qword ptr [rbp - 88]
	mov r9, qword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 80]
	mov byte ptr [rax + r12], 0
	mov r12, qword ptr [rbp - 72]
.Lb880e:
	test rcx, rcx
	je .Lb886c
	cmp qword ptr [rbp - 56], 0
	je .Lb886c
	mov rax, r15
	sub rax, rbx
	xor r12d, r12d
	cmp rax, qword ptr [rbp - 56]
	movzx r11d, r11b
	cmovae r11d, r12d
	mov dword ptr [rbp - 44], r11d
	cmovb r12, rax
	mov rdi, rcx
	mov rsi, rbx
	mov rdx, r12
	mov rbx, r9
	mov qword ptr [rbp - 56], rcx
	call memcpy_import
	mov r8, qword ptr [rbp - 64]
	mov r9, rbx
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rax + r12], 0
	mov r12, qword ptr [rbp - 72]
	jmp .Lb8870
.Lb8862:
	mov edi, 22
	jmp .Lb8906
.Lb886c:
	mov dword ptr [rbp - 44], r11d
.Lb8870:
	test r9, r9
	je .Lb88ab
	test r8, r8
	je .Lb88ab
	mov rax, r13
	sub rax, r15
	xor ebx, ebx
	cmp rax, r8
	mov ecx, dword ptr [rbp - 44]
	movzx ecx, cl
	cmovae ecx, ebx
	mov dword ptr [rbp - 44], ecx
	cmovb rbx, rax
	mov rdi, r9
	mov rsi, r15
	mov rdx, rbx
	mov r15, r9
	call memcpy_import
	mov byte ptr [r15 + rbx], 0
.Lb88ab:
	mov r15, qword ptr [rbp - 104]
	test r15, r15
	je .Lb88ea
	test r12, r12
	je .Lb88ea
	sub r14, r13
	xor ebx, ebx
	cmp r14, r12
	cmovb rbx, r14
	mov rdi, r15
	mov rsi, r13
	mov rdx, rbx
	call memcpy_import
	mov byte ptr [r15 + rbx], 0
	mov edi, 34
	cmp r14, r12
	jae .Lb8906
	cmp byte ptr [rbp - 44], 0
	jne .Lb88f0
	jmp .Lb8906
.Lb88ea:
	cmp byte ptr [rbp - 44], 0
	je .Lb8901
.Lb88f0:
	xor eax, eax
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb8901:
	mov edi, 34
.Lb8906:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
	.size split_narrow_path, . - split_narrow_path
.endif

// Wide form of _splitpath.
.ifndef FROM_C__wsplitpath
	.section .text._wsplitpath,"ax",@progbits
	.globl _wsplitpath
	.type _wsplitpath,@function
_wsplitpath:
	push rbp
	mov rbp, rsp
	mov rax, r8
	mov r9, rcx
	mov rcx, rdx
	sub rsp, 8
	mov r10d, 256
	mov edx, 3
	mov r8d, 256
	push r10
	push rax
	push r10
	call split_wide_path
	add rsp, 32
	pop rbp
	ret
	.size _wsplitpath, . - _wsplitpath
.endif

// Splits a wide path into its parts.
.ifndef FROM_C_split_wide_path
	.section .text.split_wide_path,"ax",@progbits
	.globl split_wide_path
	.type split_wide_path,@function
split_wide_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 56], r8
	test rdi, rdi
	je .Lb8aa6
	mov r10, rdi
	cmp word ptr [rdi], 0
	mov r13, rdi
	je .Lb8984
	xor eax, eax
	cmp word ptr [r10 + 2], 58
	sete al
	lea r13, [r10 + 4*rax]
.Lb8984:
	mov rax, qword ptr [rbp + 32]
	mov qword ptr [rbp - 104], rax
	mov rax, qword ptr [rbp + 24]
	mov qword ptr [rbp - 72], rax
	mov r8, qword ptr [rbp + 16]
	xor eax, eax
	mov r15, r13
	mov r11, r13
.Lb89a0:
	movzx edi, word ptr [r11]
	cmp edi, 46
	jle .Lb89bb
	cmp edi, 47
	je .Lb89b3
	cmp edi, 92
	jne .Lb89c6
.Lb89b3:
	lea r15, [r11 + 2]
	xor eax, eax
	jmp .Lb89c6
.Lb89bb:
	jne .Lb89c2
	mov rax, r11
	jmp .Lb89c6
.Lb89c2:
	test edi, edi
	je .Lb89cc
.Lb89c6:
	add r11, 2
	jmp .Lb89a0
.Lb89cc:
	lea r12, [r15 - 2]
	mov rbx, r12
.Lb89d3:
	add rbx, 2
	cmp word ptr [r12 + 2], 0
	lea r12, [r12 + 2]
	jne .Lb89d3
	test rax, rax
	cmovne r12, rax
	mov dil, 1
	test rsi, rsi
	mov qword ptr [rbp - 64], r8
	je .Lb8a51
	test rdx, rdx
	je .Lb8a51
	mov rax, r13
	sub rax, r10
	sar rax
	mov rdi, rsi
	mov qword ptr [rbp - 80], rsi
	xor r14d, r14d
	cmp rax, rdx
	setb dl
	mov dword ptr [rbp - 44], edx
	cmovb r14, rax
	lea rdx, [r14 + r14]
	mov rsi, r10
	mov qword ptr [rbp - 96], r9
	mov qword ptr [rbp - 88], r13
	mov r13, rcx
	call memcpy_import
	mov edi, dword ptr [rbp - 44]
	mov r8, qword ptr [rbp - 64]
	mov rcx, r13
	mov r13, qword ptr [rbp - 88]
	mov r9, qword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 80]
	mov word ptr [rax + 2*r14], 0
.Lb8a51:
	test rcx, rcx
	je .Lb8ab0
	cmp qword ptr [rbp - 56], 0
	je .Lb8ab0
	mov rax, r15
	sub rax, r13
	sar rax
	xor r14d, r14d
	cmp rax, qword ptr [rbp - 56]
	movzx edi, dil
	cmovae edi, r14d
	mov dword ptr [rbp - 44], edi
	cmovb r14, rax
	lea rdx, [r14 + r14]
	mov rdi, rcx
	mov rsi, r13
	mov r13, r9
	mov qword ptr [rbp - 56], rcx
	call memcpy_import
	mov r8, qword ptr [rbp - 64]
	mov r9, r13
	mov rax, qword ptr [rbp - 56]
	mov word ptr [rax + 2*r14], 0
	jmp .Lb8ab3
.Lb8aa6:
	mov edi, 22
	jmp .Lb8b5f
.Lb8ab0:
	mov dword ptr [rbp - 44], edi
.Lb8ab3:
	test r9, r9
	je .Lb8af6
	test r8, r8
	je .Lb8af6
	mov rax, r12
	sub rax, r15
	sar rax
	xor r14d, r14d
	cmp rax, r8
	mov ecx, dword ptr [rbp - 44]
	movzx ecx, cl
	cmovae ecx, r14d
	mov dword ptr [rbp - 44], ecx
	cmovb r14, rax
	lea rdx, [r14 + r14]
	mov rdi, r9
	mov rsi, r15
	mov r15, r9
	call memcpy_import
	mov word ptr [r15 + 2*r14], 0
.Lb8af6:
	cmp qword ptr [rbp - 72], 0
	mov r15, qword ptr [rbp - 104]
	je .Lb8b43
	test r15, r15
	je .Lb8b43
	sub rbx, r12
	sar rbx
	xor r14d, r14d
	cmp rbx, r15
	cmovb r14, rbx
	lea rdx, [r14 + r14]
	mov r13, qword ptr [rbp - 72]
	mov rdi, r13
	mov rsi, r12
	call memcpy_import
	mov word ptr [r13 + 2*r14], 0
	mov edi, 34
	cmp rbx, r15
	jae .Lb8b5f
	cmp byte ptr [rbp - 44], 0
	jne .Lb8b49
	jmp .Lb8b5f
.Lb8b43:
	cmp byte ptr [rbp - 44], 0
	je .Lb8b5a
.Lb8b49:
	xor eax, eax
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb8b5a:
	mov edi, 34
.Lb8b5f:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
	.size split_wide_path, . - split_wide_path
.endif

// Builds a path from drive, folder, name and extension.
.ifndef FROM_C__makepath_s
	.section .text._makepath_s,"ax",@progbits
	.globl _makepath_s
	.type _makepath_s,@function
_makepath_s:
	push rbp
	mov rbp, rsp
	mov r9, r8
	mov r8, rcx
	mov rcx, rdx
	mov rdx, rsi
	mov esi, 260
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b8b8d
inside_b8b8d:
	test rdi, rdi
	je .Lb8bb5
	test rsi, rsi
	je .Lb8bb5
	test rdx, rdx
	je .Lb8bbf
	mov al, byte ptr [rdx]
	test al, al
	je .Lb8bbf
	mov byte ptr [rdi], al
	mov eax, 2
	cmp rsi, 2
	jb .Lb8bc1
	mov byte ptr [rdi + 1], 58
	jmp .Lb8bc1
.Lb8bb5:
	mov edi, 22
	jmp set_errno_value
.Lb8bbf:
	xor eax, eax
.Lb8bc1:
	push rbp
	mov rbp, rsp
	test rcx, rcx
	je .Lb8c1f
	mov r10b, byte ptr [rcx]
	test r10b, r10b
	je .Lb8c1f
	lea rdx, [rcx + 1]
.Lb8bd6:
	cmp rax, rsi
	jae .Lb8bdf
	mov byte ptr [rdi + rax], r10b
.Lb8bdf:
	inc rax
	mov r10b, byte ptr [rdx]
	inc rdx
	test r10b, r10b
	jne .Lb8bd6
	cmp byte ptr [rcx], 0
	je .Lb8c1f
	mov rdx, rcx
.Lb8bf5:
	cmp byte ptr [rdx], 0
	lea rdx, [rdx + 1]
	jne .Lb8bf5
	cmp byte ptr [rdx - 2], 92
	je .Lb8c1f
.Lb8c04:
	cmp byte ptr [rcx], 0
	lea rcx, [rcx + 1]
	jne .Lb8c04
	cmp byte ptr [rcx - 2], 47
	je .Lb8c1f
	cmp rax, rsi
	jae .Lb8c1c
	mov byte ptr [rdi + rax], 92
.Lb8c1c:
	inc rax
.Lb8c1f:
	test r8, r8
	je .Lb8c43
	mov cl, byte ptr [r8]
	test cl, cl
	je .Lb8c43
	inc r8
.Lb8c2e:
	cmp rax, rsi
	jae .Lb8c36
	mov byte ptr [rdi + rax], cl
.Lb8c36:
	inc rax
	mov cl, byte ptr [r8]
	inc r8
	test cl, cl
	jne .Lb8c2e
.Lb8c43:
	test r9, r9
	je .Lb8c80
	movzx ecx, byte ptr [r9]
	test ecx, ecx
	je .Lb8c64
	cmp ecx, 46
	je .Lb8c64
	cmp rax, rsi
	jae .Lb8c61
	mov byte ptr [rdi + rax], 46
	mov cl, byte ptr [r9]
.Lb8c61:
	inc rax
.Lb8c64:
	test cl, cl
	je .Lb8c80
	inc r9
.Lb8c6b:
	cmp rax, rsi
	jae .Lb8c73
	mov byte ptr [rdi + rax], cl
.Lb8c73:
	inc rax
	mov cl, byte ptr [r9]
	inc r9
	test cl, cl
	jne .Lb8c6b
.Lb8c80:
	cmp rax, rsi
	pop rbp
	jae .Lb8c8d
	mov byte ptr [rdi + rax], 0
	xor eax, eax
	ret
.Lb8c8d:
	mov byte ptr [rdi], 0
	mov edi, 34
	jmp set_errno_value
	.size _makepath_s, . - _makepath_s
.endif

// Builds a wide path from its parts.
.ifndef FROM_C__wmakepath_s
	.section .text._wmakepath_s,"ax",@progbits
	.globl _wmakepath_s
	.type _wmakepath_s,@function
_wmakepath_s:
	push rbp
	mov rbp, rsp
	mov r9, r8
	mov r8, rcx
	mov rcx, rdx
	mov rdx, rsi
	mov esi, 260
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_b8cb5
inside_b8cb5:
	test rdi, rdi
	je .Lb8ce2
	test rsi, rsi
	je .Lb8ce2
	test rdx, rdx
	je .Lb8cec
	movzx eax, word ptr [rdx]
	test ax, ax
	je .Lb8cec
	mov word ptr [rdi], ax
	mov eax, 2
	cmp rsi, 2
	jb .Lb8cee
	mov word ptr [rdi + 2], 58
	jmp .Lb8cee
.Lb8ce2:
	mov edi, 22
	jmp set_errno_value
.Lb8cec:
	xor eax, eax
.Lb8cee:
	push rbp
	mov rbp, rsp
	test rcx, rcx
	je .Lb8d59
	movzx r10d, word ptr [rcx]
	test r10w, r10w
	je .Lb8d59
	lea rdx, [rcx + 2]
.Lb8d05:
	cmp rax, rsi
	jae .Lb8d0f
	mov word ptr [rdi + 2*rax], r10w
.Lb8d0f:
	inc rax
	movzx r10d, word ptr [rdx]
	add rdx, 2
	test r10w, r10w
	jne .Lb8d05
	cmp word ptr [rcx], 0
	je .Lb8d59
	mov rdx, rcx
.Lb8d29:
	cmp word ptr [rdx], 0
	lea rdx, [rdx + 2]
	jne .Lb8d29
	cmp word ptr [rdx - 4], 92
	je .Lb8d59
.Lb8d3a:
	cmp word ptr [rcx], 0
	lea rcx, [rcx + 2]
	jne .Lb8d3a
	cmp word ptr [rcx - 4], 47
	je .Lb8d59
	cmp rax, rsi
	jae .Lb8d56
	mov word ptr [rdi + 2*rax], 92
.Lb8d56:
	inc rax
.Lb8d59:
	test r8, r8
	je .Lb8d84
	movzx ecx, word ptr [r8]
	test cx, cx
	je .Lb8d84
	add r8, 2
.Lb8d6b:
	cmp rax, rsi
	jae .Lb8d74
	mov word ptr [rdi + 2*rax], cx
.Lb8d74:
	inc rax
	movzx ecx, word ptr [r8]
	add r8, 2
	test cx, cx
	jne .Lb8d6b
.Lb8d84:
	test r9, r9
	je .Lb8dca
	movzx ecx, word ptr [r9]
	test ecx, ecx
	je .Lb8da8
	cmp ecx, 46
	je .Lb8da8
	cmp rax, rsi
	jae .Lb8da5
	mov word ptr [rdi + 2*rax], 46
	movzx ecx, word ptr [r9]
.Lb8da5:
	inc rax
.Lb8da8:
	test cx, cx
	je .Lb8dca
	add r9, 2
.Lb8db1:
	cmp rax, rsi
	jae .Lb8dba
	mov word ptr [rdi + 2*rax], cx
.Lb8dba:
	inc rax
	movzx ecx, word ptr [r9]
	add r9, 2
	test cx, cx
	jne .Lb8db1
.Lb8dca:
	cmp rax, rsi
	pop rbp
	jae .Lb8dd9
	mov word ptr [rdi + 2*rax], 0
	xor eax, eax
	ret
.Lb8dd9:
	mov word ptr [rdi], 0
	mov edi, 34
	jmp set_errno_value
	.size _wmakepath_s, . - _wmakepath_s
.endif

// Sorts an array.
.ifndef FROM_C_qsort
	.section .text.qsort,"ax",@progbits
	.globl qsort
	.type qsort,@function
qsort:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rax, [rbp - 24]
	mov qword ptr [rax], rcx
	mov qword ptr [rax + 8], 0
	mov byte ptr [rax + 16], 0
	mov rcx, rax
	call heap_sort_array
	add rsp, 32
	pop rbp
	ret
	.size qsort, . - qsort
.endif

// Sorts an array with a heap sort.
.ifndef FROM_C_heap_sort_array
	.section .text.heap_sort_array,"ax",@progbits
	.globl heap_sort_array
	.type heap_sort_array,@function
heap_sort_array:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .Lb8ec3
	mov r14, rdx
	test rdx, rdx
	je .Lb8ec3
	mov rbx, rcx
	cmp qword ptr [rcx], 0
	je .Lb8ec3
	mov r15, rsi
	cmp rsi, 2
	jb .Lb8eb4
	mov r12, rdi
	mov r13, r15
	shr r13
	dec r13
.Lb8e56:
	mov rdi, r12
	mov rsi, r13
	mov rdx, r15
	mov rcx, r14
	mov r8, rbx
	call sift_heap_item_down
	add r13, -1
	jb .Lb8e56
	lea r13, [r15 - 1]
	imul r13, r14
.Lb8e78:
	dec r15
	lea rax, [r12 + r13]
	xor ecx, ecx
.Lb8e81:
	mov dl, byte ptr [r12 + rcx]
	mov sil, byte ptr [rax + rcx]
	mov byte ptr [r12 + rcx], sil
	mov byte ptr [rax + rcx], dl
	inc rcx
	cmp r14, rcx
	jne .Lb8e81
	mov rdi, r12
	xor esi, esi
	mov rdx, r15
	mov rcx, r14
	mov r8, rbx
	call sift_heap_item_down
	sub r13, r14
	cmp r15, 1
	ja .Lb8e78
.Lb8eb4:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb8ec3:
	mov edi, 22
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
	.size heap_sort_array, . - heap_sort_array
.endif

// Moves one heap item down to its place.
.ifndef FROM_C_sift_heap_item_down
	.section .text.sift_heap_item_down,"ax",@progbits
	.globl sift_heap_item_down
	.type sift_heap_item_down,@function
sift_heap_item_down:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	lea r12, [2*rsi + 1]
	mov qword ptr [rbp - 48], rdx
	cmp r12, rdx
	jae .Lb8fb6
	mov rbx, r8
	mov r14, rcx
	lea r15, [rsi + rsi]
.Lb8f0b:
	add r15, 2
	cmp r15, qword ptr [rbp - 48]
	jae .Lb8f48
	mov rdx, r12
	imul rdx, r14
	add rdx, rdi
	mov r8, r15
	imul r8, r14
	add r8, rdi
	cmp byte ptr [rbx + 16], 0
	mov rax, qword ptr [rbx]
	je .Lb8f3a
	mov rcx, qword ptr [rbx + 8]
	call rax
	jmp .Lb8f42
.Lb8f3a:
	mov rcx, rdx
	mov rdx, r8
	call rax
.Lb8f42:
	test eax, eax
	cmovs r12, r15
.Lb8f48:
	mov r13, r12
	imul rsi, r14
	add rsi, rdi
	imul r12, r14
	add r12, rdi
	cmp byte ptr [rbx + 16], 0
	mov rax, qword ptr [rbx]
	je .Lb8f70
	mov rcx, qword ptr [rbx + 8]
	mov rdx, rsi
	mov r8, r12
	call rax
	jmp .Lb8f78
.Lb8f70:
	mov rcx, rsi
	mov rdx, r12
	call rax
.Lb8f78:
	test eax, eax
	jns .Lb8fb6
	test r14, r14
	je .Lb8f99
	xor eax, eax
.Lb8f83:
	mov cl, byte ptr [rsi + rax]
	mov dl, byte ptr [r12 + rax]
	mov byte ptr [rsi + rax], dl
	mov byte ptr [r12 + rax], cl
	inc rax
	cmp r14, rax
	jne .Lb8f83
.Lb8f99:
	lea r15, [2*r13]
	lea r12, [2*r13 + 1]
	mov rsi, r13
	cmp r12, qword ptr [rbp - 48]
	jb .Lb8f0b
.Lb8fb6:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sift_heap_item_down, . - sift_heap_item_down
.endif

// Sorts an array with a context argument.
.ifndef FROM_C_qsort_s
	.section .text.qsort_s,"ax",@progbits
	.globl qsort_s
	.type qsort_s,@function
qsort_s:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rax, [rbp - 24]
	mov qword ptr [rax], rcx
	mov qword ptr [rax + 8], r8
	mov byte ptr [rax + 16], 1
	mov rcx, rax
	call heap_sort_array
	add rsp, 32
	pop rbp
	ret
	.size qsort_s, . - qsort_s
.endif

// Binary search in a sorted array.
.ifndef FROM_C_bsearch
	.section .text.bsearch,"ax",@progbits
	.globl bsearch
	.type bsearch,@function
bsearch:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rax, [rbp - 24]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], 0
	mov byte ptr [rax + 16], 0
	mov r8, rax
	call binary_search_array
	add rsp, 32
	pop rbp
	ret
	.size bsearch, . - bsearch
.endif

// Shared binary search loop.
.ifndef FROM_C_binary_search_array
	.section .text.binary_search_array,"ax",@progbits
	.globl binary_search_array
	.type binary_search_array,@function
binary_search_array:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test rdx, rdx
	je .Lb9080
	mov rbx, r8
	mov r14, rcx
	mov r15, rdx
.Lb9030:
	mov r12, r15
	shr r12
	imul r12, r14
	add r12, rsi
	cmp byte ptr [rbx + 16], 0
	mov rax, qword ptr [rbx]
	je .Lb9054
	mov rcx, qword ptr [rbx + 8]
	mov rdx, rdi
	mov r8, r12
	call rax
	jmp .Lb905c
.Lb9054:
	mov rcx, rdi
	mov rdx, r12
	call rax
.Lb905c:
	test eax, eax
	je .Lb9083
	add r12, r14
	xor ecx, ecx
	test eax, eax
	setg cl
	cmovg rsi, r12
	sub r15, rcx
	mov rax, r15
	shr rax
	cmp r15, 1
	mov r15, rax
	ja .Lb9030
.Lb9080:
	xor r12d, r12d
.Lb9083:
	mov rax, r12
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size binary_search_array, . - binary_search_array
.endif

// Binary search with a context argument.
.ifndef FROM_C_bsearch_s
	.section .text.bsearch_s,"ax",@progbits
	.globl bsearch_s
	.type bsearch_s,@function
bsearch_s:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rax, [rbp - 24]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	mov byte ptr [rax + 16], 1
	mov r8, rax
	call binary_search_array
	add rsp, 32
	pop rbp
	ret
	.size bsearch_s, . - bsearch_s
.endif

// Returns the pointer to the narrow environment variable.
.ifndef FROM_C_get_environ_variable_pointer
	.section .text.get_environ_variable_pointer,"ax",@progbits
	.globl get_environ_variable_pointer
	.type get_environ_variable_pointer,@function
get_environ_variable_pointer:
	push rbp
	mov rbp, rsp
	call get_environment_array
	lea rax, [rip + long_3d7a20]
	pop rbp
	ret
	.size get_environ_variable_pointer, . - get_environ_variable_pointer
.endif

// Returns the pointer to the wide environment variable.
.ifndef FROM_C_get_wenviron_variable_pointer
	.section .text.get_wenviron_variable_pointer,"ax",@progbits
	.globl get_wenviron_variable_pointer
	.type get_wenviron_variable_pointer,@function
get_wenviron_variable_pointer:
	push rbp
	mov rbp, rsp
	call get_environment_array
	lea rax, [rip + long_3d7a30]
	pop rbp
	ret
	.size get_wenviron_variable_pointer, . - get_wenviron_variable_pointer
.endif

// Returns the narrow environment array.
.ifndef FROM_C_get_narrow_environment
	.section .text.get_narrow_environment,"ax",@progbits
	.globl get_narrow_environment
	.type get_narrow_environment,@function
get_narrow_environment:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp get_environment_array
	.size get_narrow_environment, . - get_narrow_environment
.endif

// Returns the wide environment array.
.ifndef FROM_C_get_wide_environment
	.section .text.get_wide_environment,"ax",@progbits
	.globl get_wide_environment
	.type get_wide_environment,@function
get_wide_environment:
	push rbp
	mov rbp, rsp
	call get_environment_array
	mov rax, qword ptr [rip + long_3d7a30]
	pop rbp
	ret
	.size get_wide_environment, . - get_wide_environment
.endif

// Returns a variable's value.
.ifndef FROM_C_getenv
	.section .text.getenv,"ax",@progbits
	.globl getenv
	.type getenv,@function
getenv:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp find_environment_value
	.size getenv, . - getenv
.endif

// Returns a variable's wide value.
.ifndef FROM_C__wgetenv
	.section .text._wgetenv,"ax",@progbits
	.globl _wgetenv
	.type _wgetenv,@function
_wgetenv:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 608
	mov r14, rdi
	lea rbx, [rbp - 640]
	mov rdi, rbx
	mov rsi, r14
	call copy_wide_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	call find_environment_value
	test rax, rax
	je .Lbacda
	mov r12, qword ptr [rip + long_3d7a30]
	mov r15, qword ptr [rbp - 40]
	mov rdi, r15
	call strlen
	mov rdi, r15
	mov rsi, rax
	call find_environment_index
	cdqe
	mov r15, qword ptr [r12 + 8*rax]
.Lbacc9:
	add r15, 2
	cmp word ptr [r14], 0
	lea r14, [r14 + 2]
	jne .Lbacc9
	jmp .Lbacdd
.Lbacda:
	xor r15d, r15d
.Lbacdd:
	mov rdi, qword ptr [rbp - 40]
	cmp rdi, rbx
	je .Lbaceb
	call free_a8957
.Lbaceb:
	mov rax, r15
	add rsp, 608
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size _wgetenv, . - _wgetenv
.endif

// Copies a variable's value with size checks.
.ifndef FROM_C_getenv_s
	.section .text.getenv_s,"ax",@progbits
	.globl getenv_s
	.type getenv_s,@function
getenv_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	test rdi, rdi
	je .Lbad9d
	mov r14, rdx
	mov r15, rsi
	test rsi, rsi
	sete al
	test rdx, rdx
	setne dl
	xor dl, al
	je .Lbad9d
	mov r12, rdi
	lea rbx, [rbp - 648]
	mov rdi, rbx
	mov rsi, rcx
	call copy_narrow_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	call find_environment_value
	mov rbx, rax
	test r15, r15
	je .Lbad5e
	mov byte ptr [r15], 0
.Lbad5e:
	test rbx, rbx
	je .Lbadb8
	mov rdi, rbx
	call strlen
	xor r13d, r13d
	mov rdi, rbx
	mov rsi, rax
	xor edx, edx
	xor ecx, ecx
	call copy_utf8_text_bounded
	inc rax
	mov qword ptr [r12], rax
	test r14, r14
	je .Lbadde
	cmp rax, r14
	jbe .Lbadc5
	mov edi, 34
	call set_errno_value
	mov r13d, eax
	jmp .Lbadde
.Lbad9d:
	mov edi, 22
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lbadb8:
	mov qword ptr [r12], 0
	xor r13d, r13d
	jmp .Lbadde
.Lbadc5:
	mov rdi, rbx
	call strlen
	mov rdi, rbx
	mov rsi, rax
	mov rdx, r15
	mov rcx, r14
	call copy_utf8_text_bounded
.Lbadde:
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rbp - 648]
	cmp rdi, rax
	je .Lbadf3
	call free_a8957
.Lbadf3:
	mov eax, r13d
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size getenv_s, . - getenv_s
.endif

// Wide form of getenv_s.
.ifndef FROM_C__wgetenv_s
	.section .text._wgetenv_s,"ax",@progbits
	.globl _wgetenv_s
	.type _wgetenv_s,@function
_wgetenv_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	test rdi, rdi
	je .Lbaea9
	mov r14, rdx
	mov r15, rsi
	test rsi, rsi
	sete al
	test rdx, rdx
	setne dl
	xor dl, al
	je .Lbaea9
	mov r12, rdi
	lea rbx, [rbp - 648]
	mov rdi, rbx
	mov rsi, rcx
	call copy_wide_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	call find_environment_value
	mov rbx, rax
	test r15, r15
	je .Lbae6a
	mov word ptr [r15], 0
.Lbae6a:
	test rbx, rbx
	je .Lbaec4
	mov rdi, rbx
	call strlen
	xor r13d, r13d
	mov rdi, rbx
	mov rsi, rax
	xor edx, edx
	xor ecx, ecx
	call convert_utf8_to_utf16_a81b7
	inc rax
	mov qword ptr [r12], rax
	test r14, r14
	je .Lbaeea
	cmp rax, r14
	jbe .Lbaed1
	mov edi, 34
	call set_errno_value
	mov r13d, eax
	jmp .Lbaeea
.Lbaea9:
	mov edi, 22
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lbaec4:
	mov qword ptr [r12], 0
	xor r13d, r13d
	jmp .Lbaeea
.Lbaed1:
	mov rdi, rbx
	call strlen
	mov rdi, rbx
	mov rsi, rax
	mov rdx, r15
	mov rcx, r14
	call convert_utf8_to_utf16_a81b7
.Lbaeea:
	mov rdi, qword ptr [rbp - 48]
	lea rax, [rbp - 648]
	cmp rdi, rax
	je .Lbaeff
	call free_a8957
.Lbaeff:
	mov eax, r13d
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size _wgetenv_s, . - _wgetenv_s
.endif

// Checks the arguments of an environment value copy.
.ifndef FROM_C__dupenv_s
	.section .text._dupenv_s,"ax",@progbits
	.globl _dupenv_s
	.type _dupenv_s,@function
_dupenv_s:
	test rdi, rdi
	.byte 0x74,0x64
	test rdx, rdx
	.byte 0x74,0x5f
	.size _dupenv_s, . - _dupenv_s
.endif

// Returns an allocated copy of a variable's value.
.ifndef FROM_C_duplicate_environment_value
	.section .text.duplicate_environment_value,"ax",@progbits
	.globl duplicate_environment_value
	.type duplicate_environment_value,@function
duplicate_environment_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	mov r12, rsi
	mov r14, rdi
	lea rbx, [rbp - 648]
	mov rdi, rbx
	mov rsi, rdx
	call copy_narrow_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	call find_environment_value
	mov r15, rax
	test rax, rax
	je .Lbaf87
	mov rdi, r15
	call strlen
	mov rdi, r15
	mov rsi, rax
	xor edx, edx
	xor ecx, ecx
	call copy_utf8_text_bounded
	mov r13, rax
	inc r13
	jmp .Lbaf8a
	.globl inside_baf7d
inside_baf7d:
	mov edi, 22
	jmp set_errno_value
.Lbaf87:
	xor r13d, r13d
.Lbaf8a:
	test r12, r12
	je .Lbaf93
	mov qword ptr [r12], r13
.Lbaf93:
	xor r12d, r12d
	mov qword ptr [r14], 0
	test r15, r15
	je .Lbafdd
	mov rdi, r13
	call malloc_a8935
	mov qword ptr [r14], rax
	test rax, rax
	je .Lbafd7
	mov rbx, rax
	mov rdi, r15
	call strlen
	mov rdi, r15
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r13
	call copy_utf8_text_bounded
	lea rbx, [rbp - 648]
	jmp .Lbafdd
.Lbafd7:
	mov r12d, 12
.Lbafdd:
	mov rdi, qword ptr [rbp - 48]
	cmp rdi, rbx
	je .Lbafeb
	call free_a8957
.Lbafeb:
	mov eax, r12d
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size duplicate_environment_value, . - duplicate_environment_value
.endif

// Checks the arguments of a wide environment value copy.
.ifndef FROM_C__wdupenv_s
	.section .text._wdupenv_s,"ax",@progbits
	.globl _wdupenv_s
	.type _wdupenv_s,@function
_wdupenv_s:
	test rdi, rdi
	.byte 0x74,0x64
	test rdx, rdx
	.byte 0x74,0x5f
	.size _wdupenv_s, . - _wdupenv_s
.endif

// Returns an allocated copy of a variable's wide value.
.ifndef FROM_C_duplicate_wide_environment_value
	.section .text.duplicate_wide_environment_value,"ax",@progbits
	.globl duplicate_wide_environment_value
	.type duplicate_wide_environment_value,@function
duplicate_wide_environment_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	mov r12, rsi
	mov r14, rdi
	lea rbx, [rbp - 648]
	mov rdi, rbx
	mov rsi, rdx
	call copy_wide_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	call find_environment_value
	mov r15, rax
	test rax, rax
	je .Lbb073
	mov rdi, r15
	call strlen
	mov rdi, r15
	mov rsi, rax
	xor edx, edx
	xor ecx, ecx
	call convert_utf8_to_utf16_a81b7
	mov r13, rax
	inc r13
	jmp .Lbb076
	.globl inside_bb069
inside_bb069:
	mov edi, 22
	jmp set_errno_value
.Lbb073:
	xor r13d, r13d
.Lbb076:
	test r12, r12
	je .Lbb07f
	mov qword ptr [r12], r13
.Lbb07f:
	xor r12d, r12d
	mov qword ptr [r14], 0
	test r15, r15
	je .Lbb0ce
	lea rdi, [2*r13]
	call malloc_a8935
	mov qword ptr [r14], rax
	test rax, rax
	je .Lbb0c8
	mov rbx, rax
	mov rdi, r15
	call strlen
	mov rdi, r15
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r13
	call convert_utf8_to_utf16_a81b7
	lea rbx, [rbp - 648]
	jmp .Lbb0ce
.Lbb0c8:
	mov r12d, 12
.Lbb0ce:
	mov rdi, qword ptr [rbp - 48]
	cmp rdi, rbx
	je .Lbb0dc
	call free_a8957
.Lbb0dc:
	mov eax, r12d
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size duplicate_wide_environment_value, . - duplicate_wide_environment_value
.endif

// Sets a variable from a name=value string.
.ifndef FROM_C__putenv
	.section .text._putenv,"ax",@progbits
	.globl _putenv
	.type _putenv,@function
_putenv:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 608
	mov rsi, rdi
	lea rbx, [rbp - 624]
	mov rdi, rbx
	call copy_narrow_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	test rdi, rdi
	je .Lbb15a
	cmp byte ptr [rdi], 0
	je .Lbb15a
	inc rdi
	mov esi, 61
	call strchr
	test rax, rax
	je .Lbb15a
	mov byte ptr [rax], 0
	mov rcx, rax
	inc rcx
	xor r14d, r14d
	cmp byte ptr [rax + 1], 0
	mov rdi, qword ptr [rbp - 24]
	mov esi, 0
	cmovne rsi, rcx
	call set_environment_value
	test al, al
	jne .Lbb16a
.Lbb15a:
	mov edi, 22
	call set_errno_value
	mov r14d, 4294967295
.Lbb16a:
	mov rdi, qword ptr [rbp - 24]
	cmp rdi, rbx
	je .Lbb178
	call free_a8957
.Lbb178:
	mov eax, r14d
	add rsp, 608
	pop rbx
	pop r14
	pop rbp
	ret
	.size _putenv, . - _putenv
.endif

// Wide form of _putenv.
.ifndef FROM_C__wputenv
	.section .text._wputenv,"ax",@progbits
	.globl _wputenv
	.type _wputenv,@function
_wputenv:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 608
	mov rsi, rdi
	lea rbx, [rbp - 624]
	mov rdi, rbx
	call copy_wide_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	test rdi, rdi
	je .Lbb1f0
	cmp byte ptr [rdi], 0
	je .Lbb1f0
	inc rdi
	mov esi, 61
	call strchr
	test rax, rax
	je .Lbb1f0
	mov byte ptr [rax], 0
	mov rcx, rax
	inc rcx
	xor r14d, r14d
	cmp byte ptr [rax + 1], 0
	mov rdi, qword ptr [rbp - 24]
	mov esi, 0
	cmovne rsi, rcx
	call set_environment_value
	test al, al
	jne .Lbb200
.Lbb1f0:
	mov edi, 22
	call set_errno_value
	mov r14d, 4294967295
.Lbb200:
	mov rdi, qword ptr [rbp - 24]
	cmp rdi, rbx
	je .Lbb20e
	call free_a8957
.Lbb20e:
	mov eax, r14d
	add rsp, 608
	pop rbx
	pop r14
	pop rbp
	ret
	.size _wputenv, . - _wputenv
.endif

// Sets a variable from name and value.
.ifndef FROM_C__putenv_s
	.section .text._putenv_s,"ax",@progbits
	.globl _putenv_s
	.type _putenv_s,@function
_putenv_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1224
	mov r15, rsi
	mov rsi, rdi
	lea rbx, [rbp - 1240]
	mov rdi, rbx
	call copy_narrow_argument_to_utf8
	lea r14, [rbp - 632]
	mov rdi, r14
	mov rsi, r15
	call copy_narrow_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	test rdi, rdi
	je .Lbb281
	mov rax, qword ptr [rbp - 32]
	test rax, rax
	je .Lbb281
	xor r15d, r15d
	cmp byte ptr [rax], 0
	mov esi, 0
	cmovne rsi, rax
	call set_environment_value
	test al, al
	jne .Lbb28e
.Lbb281:
	mov edi, 22
	call set_errno_value
	mov r15d, eax
.Lbb28e:
	mov rdi, qword ptr [rbp - 32]
	cmp rdi, r14
	je .Lbb29c
	call free_a8957
.Lbb29c:
	mov rdi, qword ptr [rbp - 640]
	cmp rdi, rbx
	je .Lbb2ad
	call free_a8957
.Lbb2ad:
	mov eax, r15d
	add rsp, 1224
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _putenv_s, . - _putenv_s
.endif

// Wide form of _putenv_s.
.ifndef FROM_C__wputenv_s
	.section .text._wputenv_s,"ax",@progbits
	.globl _wputenv_s
	.type _wputenv_s,@function
_wputenv_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1224
	mov r15, rsi
	mov rsi, rdi
	lea rbx, [rbp - 1240]
	mov rdi, rbx
	call copy_wide_argument_to_utf8
	lea r14, [rbp - 632]
	mov rdi, r14
	mov rsi, r15
	call copy_wide_argument_to_utf8
	mov rdi, qword ptr [rbx + 600]
	test rdi, rdi
	je .Lbb322
	mov rax, qword ptr [rbp - 32]
	test rax, rax
	je .Lbb322
	xor r15d, r15d
	cmp byte ptr [rax], 0
	mov esi, 0
	cmovne rsi, rax
	call set_environment_value
	test al, al
	jne .Lbb32f
.Lbb322:
	mov edi, 22
	call set_errno_value
	mov r15d, eax
.Lbb32f:
	mov rdi, qword ptr [rbp - 32]
	cmp rdi, r14
	je .Lbb33d
	call free_a8957
.Lbb33d:
	mov rdi, qword ptr [rbp - 640]
	cmp rdi, rbx
	je .Lbb34e
	call free_a8957
.Lbb34e:
	mov eax, r15d
	add rsp, 1224
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _wputenv_s, . - _wputenv_s
.endif

// Searches for a file along the folders of a variable.
.ifndef FROM_C__searchenv_s
	.section .text._searchenv_s,"ax",@progbits
	.globl _searchenv_s
	.type _searchenv_s,@function
_searchenv_s:
	push rbp
	mov rbp, rsp
	mov ecx, 260
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_bb36e
inside_bb36e:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2904
	test rdi, rdi
	je .Lbb543
	mov rbx, rsi
	test rsi, rsi
	je .Lbb543
	mov r12, rdx
	test rdx, rdx
	je .Lbb543
	test rcx, rcx
	je .Lbb543
	mov rsi, rdi
	mov qword ptr [rbp - 56], rcx
	lea r14, [rbp - 768]
	mov rdi, r14
	call copy_narrow_argument_to_utf8
	lea r15, [rbp - 1904]
	mov rdi, r15
	mov rsi, rbx
	call copy_narrow_argument_to_utf8
	mov rdi, qword ptr [r15 + 600]
	call find_environment_value
	mov byte ptr [r12], 0
	cmp qword ptr [r14 + 600], 0
	je .Lbb55e
	mov qword ptr [rbp - 48], r12
	lea r15, [rip + data_15b0c2]
.Lbb3fe:
	mov qword ptr [rbp - 64], rax
	mov rdi, r15
	mov esi, 59
	call strchr
	mov r14, rax
	test rax, rax
	je .Lbb41f
	mov r12, r14
	sub r12, r15
	jmp .Lbb42a
.Lbb41f:
	mov rdi, r15
	call strlen
	mov r12, rax
.Lbb42a:
	test r12, r12
	je .Lbb444
	mov al, byte ptr [r12 + r15 - 1]
	cmp al, 92
	setne cl
	cmp al, 47
	setne r13b
	and r13b, cl
	jmp .Lbb447
.Lbb444:
	xor r13d, r13d
.Lbb447:
	mov rbx, qword ptr [rbp - 168]
	mov rdi, rbx
	call strlen
	add rax, r12
	inc rax
	cmp rax, 519
	ja .Lbb4e2
	lea rdi, [rbp - 1296]
	mov rsi, r15
	mov rdx, r12
	call memcpy_import
	lea rax, [r12 + rbp]
	add rax, -1296
	mov byte ptr [rax], 92
	movzx edi, r13b
	add rdi, rax
	mov rsi, rbx
	call copy_string_bounded_import
	lea rbx, [rbp - 1296]
	mov rdi, rbx
	call strlen
	mov ecx, 520
	mov rdi, rbx
	mov rsi, rax
	lea rbx, [rbp - 2944]
	mov rdx, rbx
	call convert_utf8_to_utf16_a81b7
	mov rdi, rbx
	lea rbx, [rbp - 160]
	mov rsi, rbx
	call resolve_windows_path
	test al, al
	je .Lbb4e2
	mov rdi, rbx
	call get_host_path_attributes
	cmp eax, -1
	jne .Lbb5a0
.Lbb4e2:
	mov rax, qword ptr [rbp - 64]
	test rax, rax
	sete cl
	cmp byte ptr [r15], 0
	setne dl
	mov esi, 0
	cmovne rsi, rax
	or dl, cl
	lea r15, [r14 + 1]
	test r14, r14
	cmove r15, r14
	test dl, dl
	cmove r15, rax
	mov rax, rsi
	cmp dl, 1
	jne .Lbb3fe
	mov rax, rsi
	test r14, r14
	jne .Lbb3fe
	mov edi, 2
.Lbb52c:
	call set_errno_value
	mov ebx, eax
.Lbb533:
	lea r14, [rbp - 768]
	lea r15, [rbp - 1904]
	jmp .Lbb56a
.Lbb543:
	mov edi, 22
	add rsp, 2904
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lbb55e:
	mov edi, 22
	call set_errno_value
	mov ebx, eax
.Lbb56a:
	mov rdi, qword ptr [rbp - 1304]
	cmp rdi, r15
	je .Lbb57b
	call free_a8957
.Lbb57b:
	mov rdi, qword ptr [rbp - 168]
	cmp rdi, r14
	je .Lbb58c
	call free_a8957
.Lbb58c:
	mov eax, ebx
	add rsp, 2904
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbb5a0:
	lea rbx, [rbp - 1296]
	mov rdi, rbx
	call strlen
	mov rdi, rbx
	mov rsi, rax
	mov r14, qword ptr [rbp - 48]
	mov rdx, r14
	mov r15, qword ptr [rbp - 56]
	mov rcx, r15
	call copy_utf8_text_bounded
	xor ebx, ebx
	cmp rax, r15
	jb .Lbb533
	mov byte ptr [r14], 0
	mov edi, 34
	jmp .Lbb52c
	.size _searchenv_s, . - _searchenv_s
.endif

// Wide form of _searchenv_s.
.ifndef FROM_C__wsearchenv_s
	.section .text._wsearchenv_s,"ax",@progbits
	.globl _wsearchenv_s
	.type _wsearchenv_s,@function
_wsearchenv_s:
	push rbp
	mov rbp, rsp
	mov ecx, 260
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_bb5f0
inside_bb5f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2904
	test rdi, rdi
	je .Lbb7c7
	mov rbx, rsi
	test rsi, rsi
	je .Lbb7c7
	mov r12, rdx
	test rdx, rdx
	je .Lbb7c7
	test rcx, rcx
	je .Lbb7c7
	mov rsi, rdi
	mov qword ptr [rbp - 56], rcx
	lea r14, [rbp - 768]
	mov rdi, r14
	call copy_wide_argument_to_utf8
	lea r15, [rbp - 1904]
	mov rdi, r15
	mov rsi, rbx
	call copy_wide_argument_to_utf8
	mov rdi, qword ptr [r15 + 600]
	call find_environment_value
	mov word ptr [r12], 0
	cmp qword ptr [r14 + 600], 0
	je .Lbb7e2
	mov qword ptr [rbp - 48], r12
	lea r15, [rip + data_15b0c2]
.Lbb682:
	mov qword ptr [rbp - 64], rax
	mov rdi, r15
	mov esi, 59
	call strchr
	mov r14, rax
	test rax, rax
	je .Lbb6a3
	mov r12, r14
	sub r12, r15
	jmp .Lbb6ae
.Lbb6a3:
	mov rdi, r15
	call strlen
	mov r12, rax
.Lbb6ae:
	test r12, r12
	je .Lbb6c8
	mov al, byte ptr [r12 + r15 - 1]
	cmp al, 92
	setne cl
	cmp al, 47
	setne r13b
	and r13b, cl
	jmp .Lbb6cb
.Lbb6c8:
	xor r13d, r13d
.Lbb6cb:
	mov rbx, qword ptr [rbp - 168]
	mov rdi, rbx
	call strlen
	add rax, r12
	inc rax
	cmp rax, 519
	ja .Lbb766
	lea rdi, [rbp - 1296]
	mov rsi, r15
	mov rdx, r12
	call memcpy_import
	lea rax, [r12 + rbp]
	add rax, -1296
	mov byte ptr [rax], 92
	movzx edi, r13b
	add rdi, rax
	mov rsi, rbx
	call copy_string_bounded_import
	lea rbx, [rbp - 1296]
	mov rdi, rbx
	call strlen
	mov ecx, 520
	mov rdi, rbx
	mov rsi, rax
	lea rbx, [rbp - 2944]
	mov rdx, rbx
	call convert_utf8_to_utf16_a81b7
	mov rdi, rbx
	lea rbx, [rbp - 160]
	mov rsi, rbx
	call resolve_windows_path
	test al, al
	je .Lbb766
	mov rdi, rbx
	call get_host_path_attributes
	cmp eax, -1
	jne .Lbb824
.Lbb766:
	mov rax, qword ptr [rbp - 64]
	test rax, rax
	sete cl
	cmp byte ptr [r15], 0
	setne dl
	mov esi, 0
	cmovne rsi, rax
	or dl, cl
	lea r15, [r14 + 1]
	test r14, r14
	cmove r15, r14
	test dl, dl
	cmove r15, rax
	mov rax, rsi
	cmp dl, 1
	jne .Lbb682
	mov rax, rsi
	test r14, r14
	jne .Lbb682
	mov edi, 2
.Lbb7b0:
	call set_errno_value
	mov ebx, eax
.Lbb7b7:
	lea r14, [rbp - 768]
	lea r15, [rbp - 1904]
	jmp .Lbb7ee
.Lbb7c7:
	mov edi, 22
	add rsp, 2904
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lbb7e2:
	mov edi, 22
	call set_errno_value
	mov ebx, eax
.Lbb7ee:
	mov rdi, qword ptr [rbp - 1304]
	cmp rdi, r15
	je .Lbb7ff
	call free_a8957
.Lbb7ff:
	mov rdi, qword ptr [rbp - 168]
	cmp rdi, r14
	je .Lbb810
	call free_a8957
.Lbb810:
	mov eax, ebx
	add rsp, 2904
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lbb824:
	lea rbx, [rbp - 1296]
	mov rdi, rbx
	call strlen
	mov rdi, rbx
	mov rsi, rax
	mov r14, qword ptr [rbp - 48]
	mov rdx, r14
	mov r15, qword ptr [rbp - 56]
	mov rcx, r15
	call convert_utf8_to_utf16_a81b7
	xor ebx, ebx
	cmp rax, r15
	jb .Lbb7b7
	mov word ptr [r14], 0
	mov edi, 34
	jmp .Lbb7b0
	.size _wsearchenv_s, . - _wsearchenv_s
.endif

// Returns the table of exported C runtime functions.
.ifndef FROM_C_get_c_runtime_export_table
	.section .text.get_c_runtime_export_table,"ax",@progbits
	.globl get_c_runtime_export_table
	.type get_c_runtime_export_table,@function
get_c_runtime_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1f5070]
	pop rbp
	ret
	int3
	.size get_c_runtime_export_table, . - get_c_runtime_export_table
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C_sprintf
	.section .text.sprintf,"ax",@progbits
	.globl sprintf
	.type sprintf,@function
sprintf:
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
	mov rax, rdx
	lea r10, [rbp + 32]
	mov qword ptr [r10], r8
	mov qword ptr [r10 + 8], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r10
	sete dil
	shl edi, 4
	or rdi, 4
	movabs rdx, 4611686018427387903
	mov rsi, rcx
	mov rcx, rax
	mov r8, r10
	call format_into_narrow_buffer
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
	.size sprintf, . - sprintf
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__sprintf_l
	.section .text._sprintf_l,"ax",@progbits
	.globl _sprintf_l
	.type _sprintf_l,@function
_sprintf_l:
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
	mov rax, rdx
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r8
	sete dil
	shl edi, 4
	or rdi, 4
	movabs rdx, 4611686018427387903
	mov rsi, rcx
	mov rcx, rax
	call format_into_narrow_buffer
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
	int3
	.size _sprintf_l, . - _sprintf_l
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C_vsprintf
	.section .text.vsprintf,"ax",@progbits
	.globl vsprintf
	.type vsprintf,@function
vsprintf:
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
	mov rax, rdx
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	movabs rdx, 4611686018427387903
	mov rsi, rcx
	mov rcx, rax
	call format_into_narrow_buffer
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
	.size vsprintf, . - vsprintf
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__vsprintf_l
	.section .text._vsprintf_l,"ax",@progbits
	.globl _vsprintf_l
	.type _vsprintf_l,@function
_vsprintf_l:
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
	mov r8, r9
	mov rax, rdx
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	movabs rdx, 4611686018427387903
	mov rsi, rcx
	mov rcx, rax
	call format_into_narrow_buffer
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
	.size _vsprintf_l, . - _vsprintf_l
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C_swprintf
	.section .text.swprintf,"ax",@progbits
	.globl swprintf
	.type swprintf,@function
swprintf:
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
	mov rax, rdx
	lea r10, [rbp + 32]
	mov qword ptr [r10], r8
	mov qword ptr [r10 + 8], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r10
	sete dil
	shl edi, 4
	or rdi, 4
	movabs rdx, 4611686018427387903
	mov rsi, rcx
	mov rcx, rax
	mov r8, r10
	call format_into_wide_buffer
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
	.size swprintf, . - swprintf
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__swprintf_l
	.section .text._swprintf_l,"ax",@progbits
	.globl _swprintf_l
	.type _swprintf_l,@function
_swprintf_l:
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
	mov rax, rdx
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r8
	sete dil
	shl edi, 4
	or rdi, 4
	movabs rdx, 4611686018427387903
	mov rsi, rcx
	mov rcx, rax
	call format_into_wide_buffer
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
	int3
	.size _swprintf_l, . - _swprintf_l
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C_vswprintf
	.section .text.vswprintf,"ax",@progbits
	.globl vswprintf
	.type vswprintf,@function
vswprintf:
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
	mov rax, rdx
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	movabs rdx, 4611686018427387903
	mov rsi, rcx
	mov rcx, rax
	call format_into_wide_buffer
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
	.size vswprintf, . - vswprintf
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__vswprintf_l
	.section .text._vswprintf_l,"ax",@progbits
	.globl _vswprintf_l
	.type _vswprintf_l,@function
_vswprintf_l:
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
	mov r8, r9
	mov rax, rdx
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	movabs rdx, 4611686018427387903
	mov rsi, rcx
	mov rcx, rax
	call format_into_wide_buffer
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
	.size _vswprintf_l, . - _vswprintf_l
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__snprintf
	.section .text._snprintf,"ax",@progbits
	.globl _snprintf
	.type _snprintf,@function
_snprintf:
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
	mov rax, r8
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r8
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rax
	call format_into_narrow_buffer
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
	int3
	.size _snprintf, . - _snprintf
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__snprintf_l
	.section .text._snprintf_l,"ax",@progbits
	.globl _snprintf_l
	.type _snprintf_l,@function
_snprintf_l:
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
	mov rax, r8
	lea r8, [rbp + 48]
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r8
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rax
	call format_into_narrow_buffer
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
	.size _snprintf_l, . - _snprintf_l
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C_vsnprintf
	.section .text.vsnprintf,"ax",@progbits
	.globl vsnprintf
	.type vsnprintf,@function
vsnprintf:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	mov r8, r9
	call format_into_narrow_buffer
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
	.size vsnprintf, . - vsnprintf
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__vsnprintf_l
	.section .text._vsnprintf_l,"ax",@progbits
	.globl _vsnprintf_l
	.type _vsnprintf_l,@function
_vsnprintf_l:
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
	mov rax, r8
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r8, qword ptr [rbp + 48]
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rax
	call format_into_narrow_buffer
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
	.size _vsnprintf_l, . - _vsnprintf_l
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__snwprintf
	.section .text._snwprintf,"ax",@progbits
	.globl _snwprintf
	.type _snwprintf,@function
_snwprintf:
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
	mov rax, r8
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r8
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rax
	call format_into_wide_buffer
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
	int3
	.size _snwprintf, . - _snwprintf
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__snwprintf_l
	.section .text._snwprintf_l,"ax",@progbits
	.globl _snwprintf_l
	.type _snwprintf_l,@function
_snwprintf_l:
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
	mov rax, r8
	lea r8, [rbp + 48]
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r8
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rax
	call format_into_wide_buffer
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
	.size _snwprintf_l, . - _snwprintf_l
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__vsnwprintf
	.section .text._vsnwprintf,"ax",@progbits
	.globl _vsnwprintf
	.type _vsnwprintf,@function
_vsnwprintf:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	mov r8, r9
	call format_into_wide_buffer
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
	.size _vsnwprintf, . - _vsnwprintf
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__vsnwprintf_l
	.section .text._vsnwprintf_l,"ax",@progbits
	.globl _vsnwprintf_l
	.type _vsnwprintf_l,@function
_vsnwprintf_l:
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
	mov rax, r8
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r8, qword ptr [rbp + 48]
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rax
	call format_into_wide_buffer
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
	.size _vsnwprintf_l, . - _vsnwprintf_l
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C_sprintf_s
	.section .text.sprintf_s,"ax",@progbits
	.globl sprintf_s
	.type sprintf_s,@function
sprintf_s:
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
	lea rax, [rbp + 40]
	mov qword ptr [rax], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rdx
	mov r9, rax
	call format_into_checked_narrow_buffer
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
	int3
	.size sprintf_s, . - sprintf_s
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__sprintf_s_l
	.section .text._sprintf_s_l,"ax",@progbits
	.globl _sprintf_s_l
	.type _sprintf_s_l,@function
_sprintf_s_l:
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
	lea r9, [rbp + 48]
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r9
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rdx
	call format_into_checked_narrow_buffer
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
	int3
	.size _sprintf_s_l, . - _sprintf_s_l
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C_vsprintf_s
	.section .text.vsprintf_s,"ax",@progbits
	.globl vsprintf_s
	.type vsprintf_s,@function
vsprintf_s:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rdx
	call format_into_checked_narrow_buffer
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
	.size vsprintf_s, . - vsprintf_s
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__vsprintf_s_l
	.section .text._vsprintf_s_l,"ax",@progbits
	.globl _vsprintf_s_l
	.type _vsprintf_s_l,@function
_vsprintf_s_l:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r9, qword ptr [rbp + 48]
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rdx
	call format_into_checked_narrow_buffer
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
	.size _vsprintf_s_l, . - _vsprintf_s_l
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C_swprintf_s
	.section .text.swprintf_s,"ax",@progbits
	.globl swprintf_s
	.type swprintf_s,@function
swprintf_s:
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
	lea rax, [rbp + 40]
	mov qword ptr [rax], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rdx
	mov r9, rax
	call format_into_checked_wide_buffer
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
	int3
	.size swprintf_s, . - swprintf_s
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__swprintf_s_l
	.section .text._swprintf_s_l,"ax",@progbits
	.globl _swprintf_s_l
	.type _swprintf_s_l,@function
_swprintf_s_l:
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
	lea r9, [rbp + 48]
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r9
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rdx
	call format_into_checked_wide_buffer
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
	int3
	.size _swprintf_s_l, . - _swprintf_s_l
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C_vswprintf_s
	.section .text.vswprintf_s,"ax",@progbits
	.globl vswprintf_s
	.type vswprintf_s,@function
vswprintf_s:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rdx
	call format_into_checked_wide_buffer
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
	.size vswprintf_s, . - vswprintf_s
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__vswprintf_s_l
	.section .text._vswprintf_s_l,"ax",@progbits
	.globl _vswprintf_s_l
	.type _vswprintf_s_l,@function
_vswprintf_s_l:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r9, qword ptr [rbp + 48]
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rdx
	call format_into_checked_wide_buffer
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
	.size _vswprintf_s_l, . - _vswprintf_s_l
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__snprintf_c
	.section .text._snprintf_c,"ax",@progbits
	.globl _snprintf_c
	.type _snprintf_c,@function
_snprintf_c:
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
	lea rax, [rbp + 40]
	mov qword ptr [rax], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, -1
	mov r9, rax
	call format_into_checked_narrow_buffer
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
	int3
	.size _snprintf_c, . - _snprintf_c
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__snprintf_c_l
	.section .text._snprintf_c_l,"ax",@progbits
	.globl _snprintf_c_l
	.type _snprintf_c_l,@function
_snprintf_c_l:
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
	lea r9, [rbp + 48]
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r9
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, -1
	call format_into_checked_narrow_buffer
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
	int3
	.size _snprintf_c_l, . - _snprintf_c_l
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__vsnprintf_c
	.section .text._vsnprintf_c,"ax",@progbits
	.globl _vsnprintf_c
	.type _vsnprintf_c,@function
_vsnprintf_c:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, -1
	call format_into_checked_narrow_buffer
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
	.size _vsnprintf_c, . - _vsnprintf_c
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__vsnprintf_c_l
	.section .text._vsnprintf_c_l,"ax",@progbits
	.globl _vsnprintf_c_l
	.type _vsnprintf_c_l,@function
_vsnprintf_c_l:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r9, qword ptr [rbp + 48]
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, -1
	call format_into_checked_narrow_buffer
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
	.size _vsnprintf_c_l, . - _vsnprintf_c_l
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__swprintf_c
	.section .text._swprintf_c,"ax",@progbits
	.globl _swprintf_c
	.type _swprintf_c,@function
_swprintf_c:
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
	lea rax, [rbp + 40]
	mov qword ptr [rax], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, -1
	mov r9, rax
	call format_into_checked_wide_buffer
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
	int3
	.size _swprintf_c, . - _swprintf_c
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__swprintf_c_l
	.section .text._swprintf_c_l,"ax",@progbits
	.globl _swprintf_c_l
	.type _swprintf_c_l,@function
_swprintf_c_l:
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
	lea r9, [rbp + 48]
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r9
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, -1
	call format_into_checked_wide_buffer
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
	int3
	.size _swprintf_c_l, . - _swprintf_c_l
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__vswprintf_c
	.section .text._vswprintf_c,"ax",@progbits
	.globl _vswprintf_c
	.type _vswprintf_c,@function
_vswprintf_c:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, -1
	call format_into_checked_wide_buffer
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
	.size _vswprintf_c, . - _vswprintf_c
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__vswprintf_c_l
	.section .text._vswprintf_c_l,"ax",@progbits
	.globl _vswprintf_c_l
	.type _vswprintf_c_l,@function
_vswprintf_c_l:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r9, qword ptr [rbp + 48]
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, -1
	call format_into_checked_wide_buffer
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
	.size _vswprintf_c_l, . - _vswprintf_c_l
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__snprintf_s
	.section .text._snprintf_s,"ax",@progbits
	.globl _snprintf_s
	.type _snprintf_s,@function
_snprintf_s:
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
	mov rax, r9
	lea r9, [rbp + 48]
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r9
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	mov r8, rax
	call format_into_checked_narrow_buffer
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
	int3
	.size _snprintf_s, . - _snprintf_s
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__snprintf_s_l
	.section .text._snprintf_s_l,"ax",@progbits
	.globl _snprintf_s_l
	.type _snprintf_s_l,@function
_snprintf_s_l:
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
	mov rax, r9
	lea r9, [rbp + 56]
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r9
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	mov r8, rax
	call format_into_checked_narrow_buffer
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
	int3
	.size _snprintf_s_l, . - _snprintf_s_l
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__vsnprintf_s
	.section .text._vsnprintf_s,"ax",@progbits
	.globl _vsnprintf_s
	.type _vsnprintf_s,@function
_vsnprintf_s:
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
	mov rax, r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r9, qword ptr [rbp + 48]
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	mov r8, rax
	call format_into_checked_narrow_buffer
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
	.size _vsnprintf_s, . - _vsnprintf_s
.endif

// Formats narrow text into a caller buffer.
.ifndef FROM_C__vsnprintf_s_l
	.section .text._vsnprintf_s_l,"ax",@progbits
	.globl _vsnprintf_s_l
	.type _vsnprintf_s_l,@function
_vsnprintf_s_l:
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
	mov rax, r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r9, qword ptr [rbp + 56]
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	mov r8, rax
	call format_into_checked_narrow_buffer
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
	.size _vsnprintf_s_l, . - _vsnprintf_s_l
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__snwprintf_s
	.section .text._snwprintf_s,"ax",@progbits
	.globl _snwprintf_s
	.type _snwprintf_s,@function
_snwprintf_s:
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
	mov rax, r9
	lea r9, [rbp + 48]
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r9
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	mov r8, rax
	call format_into_checked_wide_buffer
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
	int3
	.size _snwprintf_s, . - _snwprintf_s
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__snwprintf_s_l
	.section .text._snwprintf_s_l,"ax",@progbits
	.globl _snwprintf_s_l
	.type _snwprintf_s_l,@function
_snwprintf_s_l:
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
	mov rax, r9
	lea r9, [rbp + 56]
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], r9
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	mov r8, rax
	call format_into_checked_wide_buffer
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
	int3
	.size _snwprintf_s_l, . - _snwprintf_s_l
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__vsnwprintf_s
	.section .text._vsnwprintf_s,"ax",@progbits
	.globl _vsnwprintf_s
	.type _vsnwprintf_s,@function
_vsnwprintf_s:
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
	mov rax, r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r9, qword ptr [rbp + 48]
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	mov r8, rax
	call format_into_checked_wide_buffer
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
	.size _vsnwprintf_s, . - _vsnwprintf_s
.endif

// Formats wide text into a caller buffer.
.ifndef FROM_C__vsnwprintf_s_l
	.section .text._vsnwprintf_s_l,"ax",@progbits
	.globl _vsnwprintf_s_l
	.type _vsnwprintf_s_l,@function
_vsnwprintf_s_l:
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
	mov rax, r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r9, qword ptr [rbp + 56]
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	mov r8, rax
	call format_into_checked_wide_buffer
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
	.size _vsnwprintf_s_l, . - _vsnwprintf_s_l
.endif

// Prints narrow formatted text to the console.
.ifndef FROM_C__scprintf
	.section .text._scprintf,"ax",@progbits
	.globl _scprintf
	.type _scprintf,@function
_scprintf:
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
	lea rax, [rbp + 24]
	mov qword ptr [rax], rdx
	mov qword ptr [rax + 8], r8
	mov qword ptr [rax + 16], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	xor esi, esi
	xor edx, edx
	mov r8, rax
	call format_into_narrow_buffer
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
	int3
	.size _scprintf, . - _scprintf
.endif

// Prints narrow formatted text to the console.
.ifndef FROM_C__scprintf_l
	.section .text._scprintf_l,"ax",@progbits
	.globl _scprintf_l
	.type _scprintf_l,@function
_scprintf_l:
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
	lea rax, [rbp + 32]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	xor esi, esi
	xor edx, edx
	mov r8, rax
	call format_into_narrow_buffer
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
	int3
	.size _scprintf_l, . - _scprintf_l
.endif

// Prints narrow formatted text to the console.
.ifndef FROM_C__vscprintf
	.section .text._vscprintf,"ax",@progbits
	.globl _vscprintf
	.type _vscprintf,@function
_vscprintf:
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
	mov r8, rdx
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	xor esi, esi
	xor edx, edx
	call format_into_narrow_buffer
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
	.size _vscprintf, . - _vscprintf
.endif

// Prints narrow formatted text to the console.
.ifndef FROM_C__vscprintf_l
	.section .text._vscprintf_l,"ax",@progbits
	.globl _vscprintf_l
	.type _vscprintf_l,@function
_vscprintf_l:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	xor esi, esi
	xor edx, edx
	call format_into_narrow_buffer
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
	.size _vscprintf_l, . - _vscprintf_l
.endif

// Prints wide formatted text to the console.
.ifndef FROM_C__scwprintf
	.section .text._scwprintf,"ax",@progbits
	.globl _scwprintf
	.type _scwprintf,@function
_scwprintf:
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
	lea rax, [rbp + 24]
	mov qword ptr [rax], rdx
	mov qword ptr [rax + 8], r8
	mov qword ptr [rax + 16], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	xor esi, esi
	xor edx, edx
	mov r8, rax
	call format_into_wide_buffer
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
	int3
	.size _scwprintf, . - _scwprintf
.endif

// Prints wide formatted text to the console.
.ifndef FROM_C__scwprintf_l
	.section .text._scwprintf_l,"ax",@progbits
	.globl _scwprintf_l
	.type _scwprintf_l,@function
_scwprintf_l:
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
	lea rax, [rbp + 32]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	xor esi, esi
	xor edx, edx
	mov r8, rax
	call format_into_wide_buffer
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
	int3
	.size _scwprintf_l, . - _scwprintf_l
.endif

// Prints wide formatted text to the console.
.ifndef FROM_C__vscwprintf
	.section .text._vscwprintf,"ax",@progbits
	.globl _vscwprintf
	.type _vscwprintf,@function
_vscwprintf:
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
	mov r8, rdx
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	xor esi, esi
	xor edx, edx
	call format_into_wide_buffer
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
	.size _vscwprintf, . - _vscwprintf
.endif

// Prints wide formatted text to the console.
.ifndef FROM_C__vscwprintf_l
	.section .text._vscwprintf_l,"ax",@progbits
	.globl _vscwprintf_l
	.type _vscwprintf_l,@function
_vscwprintf_l:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	xor esi, esi
	xor edx, edx
	call format_into_wide_buffer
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
	.size _vscwprintf_l, . - _vscwprintf_l
.endif

// Writes narrow formatted text to standard output.
.ifndef FROM_C_printf
	.section .text.printf,"ax",@progbits
	.globl printf
	.type printf,@function
printf:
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
	mov rbx, rcx
	lea r14, [rbp + 24]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], r8
	mov qword ptr [r14 + 16], r9
	xor r15d, r15d
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 216], r14
	sete r15b
	shl r15d, 4
	or r15, 4
	mov edi, 1
	call __acrt_iob_func
	mov rdi, r15
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call print_formatted_to_stream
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
	int3
	.size printf, . - printf
.endif

// Writes narrow formatted text to standard output.
.ifndef FROM_C__printf_l
	.section .text._printf_l,"ax",@progbits
	.globl _printf_l
	.type _printf_l,@function
_printf_l:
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
	mov rbx, rcx
	lea r14, [rbp + 32]
	mov qword ptr [r14], r8
	mov qword ptr [r14 + 8], r9
	xor r15d, r15d
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 216], r14
	sete r15b
	shl r15d, 4
	or r15, 4
	mov edi, 1
	call __acrt_iob_func
	mov rdi, r15
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call print_formatted_to_stream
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
	int3
	.size _printf_l, . - _printf_l
.endif

// Writes narrow formatted text to standard output.
.ifndef FROM_C_vprintf
	.section .text.vprintf,"ax",@progbits
	.globl vprintf
	.type vprintf,@function
vprintf:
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
	mov rbx, rdx
	xor r14d, r14d
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r15, rcx
	sete r14b
	shl r14d, 4
	or r14, 4
	mov edi, 1
	call __acrt_iob_func
	mov rdi, r14
	mov rsi, rax
	mov rdx, r15
	mov rcx, rbx
	call print_formatted_to_stream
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
	.size vprintf, . - vprintf
.endif

// Writes narrow formatted text to standard output.
.ifndef FROM_C__vprintf_l
	.section .text._vprintf_l,"ax",@progbits
	.globl _vprintf_l
	.type _vprintf_l,@function
_vprintf_l:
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
	xor r14d, r14d
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r15, rcx
	sete r14b
	shl r14d, 4
	or r14, 4
	mov edi, 1
	call __acrt_iob_func
	mov rdi, r14
	mov rsi, rax
	mov rdx, r15
	mov rcx, rbx
	call print_formatted_to_stream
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
	.size _vprintf_l, . - _vprintf_l
.endif

// Writes wide formatted text to standard output.
.ifndef FROM_C_wprintf
	.section .text.wprintf,"ax",@progbits
	.globl wprintf
	.type wprintf,@function
wprintf:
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
	mov rbx, rcx
	lea r14, [rbp + 24]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], r8
	mov qword ptr [r14 + 16], r9
	xor r15d, r15d
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 216], r14
	sete r15b
	shl r15d, 4
	or r15, 4
	mov edi, 1
	call __acrt_iob_func
	mov rdi, r15
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call print_formatted_to_stream_wide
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
	int3
	.size wprintf, . - wprintf
.endif

// Writes wide formatted text to standard output.
.ifndef FROM_C__wprintf_l
	.section .text._wprintf_l,"ax",@progbits
	.globl _wprintf_l
	.type _wprintf_l,@function
_wprintf_l:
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
	mov rbx, rcx
	lea r14, [rbp + 32]
	mov qword ptr [r14], r8
	mov qword ptr [r14 + 8], r9
	xor r15d, r15d
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 216], r14
	sete r15b
	shl r15d, 4
	or r15, 4
	mov edi, 1
	call __acrt_iob_func
	mov rdi, r15
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call print_formatted_to_stream_wide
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
	int3
	.size _wprintf_l, . - _wprintf_l
.endif

// Writes wide formatted text to standard output.
.ifndef FROM_C_vwprintf
	.section .text.vwprintf,"ax",@progbits
	.globl vwprintf
	.type vwprintf,@function
vwprintf:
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
	mov rbx, rdx
	xor r14d, r14d
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r15, rcx
	sete r14b
	shl r14d, 4
	or r14, 4
	mov edi, 1
	call __acrt_iob_func
	mov rdi, r14
	mov rsi, rax
	mov rdx, r15
	mov rcx, rbx
	call print_formatted_to_stream_wide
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
	.size vwprintf, . - vwprintf
.endif

// Writes wide formatted text to standard output.
.ifndef FROM_C__vwprintf_l
	.section .text._vwprintf_l,"ax",@progbits
	.globl _vwprintf_l
	.type _vwprintf_l,@function
_vwprintf_l:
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
	xor r14d, r14d
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov r15, rcx
	sete r14b
	shl r14d, 4
	or r14, 4
	mov edi, 1
	call __acrt_iob_func
	mov rdi, r14
	mov rsi, rax
	mov rdx, r15
	mov rcx, rbx
	call print_formatted_to_stream_wide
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
	.size _vwprintf_l, . - _vwprintf_l
.endif

// Writes narrow formatted text to a file.
.ifndef FROM_C_fprintf
	.section .text.fprintf,"ax",@progbits
	.globl fprintf
	.type fprintf,@function
fprintf:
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
	lea rax, [rbp + 32]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rax
	call print_formatted_to_stream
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
	.size fprintf, . - fprintf
.endif

// Writes narrow formatted text to a file.
.ifndef FROM_C__fprintf_l
	.section .text._fprintf_l,"ax",@progbits
	.globl _fprintf_l
	.type _fprintf_l,@function
_fprintf_l:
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
	lea rax, [rbp + 40]
	mov qword ptr [rax], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rax
	call print_formatted_to_stream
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
	.size _fprintf_l, . - _fprintf_l
.endif

// Writes narrow formatted text to a file.
.ifndef FROM_C_vfprintf
	.section .text.vfprintf,"ax",@progbits
	.globl vfprintf
	.type vfprintf,@function
vfprintf:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	call print_formatted_to_stream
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
	.size vfprintf, . - vfprintf
.endif

// Writes narrow formatted text to a file.
.ifndef FROM_C__vfprintf_l
	.section .text._vfprintf_l,"ax",@progbits
	.globl _vfprintf_l
	.type _vfprintf_l,@function
_vfprintf_l:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r9
	call print_formatted_to_stream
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
	.size _vfprintf_l, . - _vfprintf_l
.endif

// Writes wide formatted text to a file.
.ifndef FROM_C_fwprintf
	.section .text.fwprintf,"ax",@progbits
	.globl fwprintf
	.type fwprintf,@function
fwprintf:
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
	lea rax, [rbp + 32]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rax
	call print_formatted_to_stream_wide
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
	.size fwprintf, . - fwprintf
.endif

// Writes wide formatted text to a file.
.ifndef FROM_C__fwprintf_l
	.section .text._fwprintf_l,"ax",@progbits
	.globl _fwprintf_l
	.type _fwprintf_l,@function
_fwprintf_l:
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
	lea rax, [rbp + 40]
	mov qword ptr [rax], r9
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	mov qword ptr [rbp - 184], rax
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, rax
	call print_formatted_to_stream_wide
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
	.size _fwprintf_l, . - _fwprintf_l
.endif

// Writes wide formatted text to a file.
.ifndef FROM_C_vfwprintf
	.section .text.vfwprintf,"ax",@progbits
	.globl vfwprintf
	.type vfwprintf,@function
vfwprintf:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r8
	call print_formatted_to_stream_wide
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
	.size vfwprintf, . - vfwprintf
.endif

// Writes wide formatted text to a file.
.ifndef FROM_C__vfwprintf_l
	.section .text._vfwprintf_l,"ax",@progbits
	.globl _vfwprintf_l
	.type _vfwprintf_l,@function
_vfwprintf_l:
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
	xor edi, edi
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete dil
	shl edi, 4
	or rdi, 4
	mov rsi, rcx
	mov rcx, r9
	call print_formatted_to_stream_wide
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
	.size _vfwprintf_l, . - _vfwprintf_l
.endif

// Prints narrow formatted text to the console.
.ifndef FROM_C__cprintf_d6c24
	.section .text._cprintf_d6c24,"ax",@progbits
	.globl _cprintf_d6c24
	.type _cprintf_d6c24,@function
_cprintf_d6c24:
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
	lea rsi, [rbp + 24]
	mov qword ptr [rsi], rdx
	mov qword ptr [rsi + 8], r8
	mov qword ptr [rsi + 16], r9
	mov qword ptr [rbp - 184], rsi
	mov rdi, rcx
	call print_console_narrow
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
	.size _cprintf_d6c24, . - _cprintf_d6c24
.endif

// Prints narrow formatted text to the console.
.ifndef FROM_C__cprintf_l
	.section .text._cprintf_l,"ax",@progbits
	.globl _cprintf_l
	.type _cprintf_l,@function
_cprintf_l:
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
	lea rsi, [rbp + 32]
	mov qword ptr [rsi], r8
	mov qword ptr [rsi + 8], r9
	mov qword ptr [rbp - 184], rsi
	mov rdi, rcx
	call print_console_narrow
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
	.size _cprintf_l, . - _cprintf_l
.endif

// Prints narrow formatted text to the console.
.ifndef FROM_C__vcprintf
	.section .text._vcprintf,"ax",@progbits
	.globl _vcprintf
	.type _vcprintf,@function
_vcprintf:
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
	call print_console_narrow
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
	.size _vcprintf, . - _vcprintf
.endif

// Prints narrow formatted text to the console.
.ifndef FROM_C__vcprintf_l
	.section .text._vcprintf_l,"ax",@progbits
	.globl _vcprintf_l
	.type _vcprintf_l,@function
_vcprintf_l:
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
	mov rsi, r8
	mov rdi, rcx
	call print_console_narrow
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
	.size _vcprintf_l, . - _vcprintf_l
.endif

// Prints wide formatted text to the console.
.ifndef FROM_C__cwprintf_d6e9c
	.section .text._cwprintf_d6e9c,"ax",@progbits
	.globl _cwprintf_d6e9c
	.type _cwprintf_d6e9c,@function
_cwprintf_d6e9c:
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
	lea rsi, [rbp + 24]
	mov qword ptr [rsi], rdx
	mov qword ptr [rsi + 8], r8
	mov qword ptr [rsi + 16], r9
	mov qword ptr [rbp - 184], rsi
	mov rdi, rcx
	call print_console_wide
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
	.size _cwprintf_d6e9c, . - _cwprintf_d6e9c
.endif

// Prints wide formatted text to the console.
.ifndef FROM_C__cwprintf_l
	.section .text._cwprintf_l,"ax",@progbits
	.globl _cwprintf_l
	.type _cwprintf_l,@function
_cwprintf_l:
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
	lea rsi, [rbp + 32]
	mov qword ptr [rsi], r8
	mov qword ptr [rsi + 8], r9
	mov qword ptr [rbp - 184], rsi
	mov rdi, rcx
	call print_console_wide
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
	.size _cwprintf_l, . - _cwprintf_l
.endif

// Prints wide formatted text to the console.
.ifndef FROM_C__vcwprintf
	.section .text._vcwprintf,"ax",@progbits
	.globl _vcwprintf
	.type _vcwprintf,@function
_vcwprintf:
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
	call print_console_wide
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
	.size _vcwprintf, . - _vcwprintf
.endif

// Prints wide formatted text to the console.
.ifndef FROM_C__vcwprintf_l
	.section .text._vcwprintf_l,"ax",@progbits
	.globl _vcwprintf_l
	.type _vcwprintf_l,@function
_vcwprintf_l:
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
	mov rsi, r8
	mov rdi, rcx
	call print_console_wide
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
	.size _vcwprintf_l, . - _vcwprintf_l
.endif

// Reads values from a narrow string by a format, through the common scanner.
.ifndef FROM_C_sscanf
	.section .text.sscanf,"ax",@progbits
	.globl sscanf
	.type sscanf,@function
sscanf:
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
	mov rax, rdx
	lea r10, [rbp + 32]
	mov qword ptr [r10], r8
	mov qword ptr [r10 + 8], r9
	mov qword ptr [rbp - 184], r10
	movabs rdx, 4611686018427387903
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	mov r8, r10
	xor r9d, r9d
	call scan_formatted_input_narrow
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
	int3
	.size sscanf, . - sscanf
.endif

// Reads values from a narrow string by a format, through the common scanner.
.ifndef FROM_C__sscanf_l
	.section .text._sscanf_l,"ax",@progbits
	.globl _sscanf_l
	.type _sscanf_l,@function
_sscanf_l:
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
	mov rax, rdx
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	mov qword ptr [rbp - 184], r8
	movabs rdx, 4611686018427387903
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_narrow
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
	.size _sscanf_l, . - _sscanf_l
.endif

// Reads values from a wide string by a format, through the common scanner.
.ifndef FROM_C_swscanf
	.section .text.swscanf,"ax",@progbits
	.globl swscanf
	.type swscanf,@function
swscanf:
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
	mov rax, rdx
	lea r10, [rbp + 32]
	mov qword ptr [r10], r8
	mov qword ptr [r10 + 8], r9
	mov qword ptr [rbp - 184], r10
	movabs rdx, 4611686018427387903
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	mov r8, r10
	xor r9d, r9d
	call scan_formatted_input_wide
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
	int3
	.size swscanf, . - swscanf
.endif

// Reads values from a wide string by a format, through the common scanner.
.ifndef FROM_C__swscanf_l
	.section .text._swscanf_l,"ax",@progbits
	.globl _swscanf_l
	.type _swscanf_l,@function
_swscanf_l:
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
	mov rax, rdx
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	mov qword ptr [rbp - 184], r8
	movabs rdx, 4611686018427387903
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_wide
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
	.size _swscanf_l, . - _swscanf_l
.endif

// Reads values from a narrow string by a format, through the common scanner.
.ifndef FROM_C_sscanf_s
	.section .text.sscanf_s,"ax",@progbits
	.globl sscanf_s
	.type sscanf_s,@function
sscanf_s:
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
	mov rax, rdx
	lea r10, [rbp + 32]
	mov qword ptr [r10], r8
	mov qword ptr [r10 + 8], r9
	mov qword ptr [rbp - 184], r10
	movabs rdx, 4611686018427387903
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	mov r8, r10
	xor r9d, r9d
	call scan_formatted_input_narrow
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
	int3
	.size sscanf_s, . - sscanf_s
.endif

// Reads values from a narrow string by a format, through the common scanner.
.ifndef FROM_C__sscanf_s_l
	.section .text._sscanf_s_l,"ax",@progbits
	.globl _sscanf_s_l
	.type _sscanf_s_l,@function
_sscanf_s_l:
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
	mov rax, rdx
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	mov qword ptr [rbp - 184], r8
	movabs rdx, 4611686018427387903
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_narrow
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
	.size _sscanf_s_l, . - _sscanf_s_l
.endif

// Reads values from a wide string by a format, through the common scanner.
.ifndef FROM_C_swscanf_s
	.section .text.swscanf_s,"ax",@progbits
	.globl swscanf_s
	.type swscanf_s,@function
swscanf_s:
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
	mov rax, rdx
	lea r10, [rbp + 32]
	mov qword ptr [r10], r8
	mov qword ptr [r10 + 8], r9
	mov qword ptr [rbp - 184], r10
	movabs rdx, 4611686018427387903
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	mov r8, r10
	xor r9d, r9d
	call scan_formatted_input_wide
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
	int3
	.size swscanf_s, . - swscanf_s
.endif

// Reads values from a wide string by a format, through the common scanner.
.ifndef FROM_C__swscanf_s_l
	.section .text._swscanf_s_l,"ax",@progbits
	.globl _swscanf_s_l
	.type _swscanf_s_l,@function
_swscanf_s_l:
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
	mov rax, rdx
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	mov qword ptr [rbp - 184], r8
	movabs rdx, 4611686018427387903
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_wide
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
	.size _swscanf_s_l, . - _swscanf_s_l
.endif

// Reads values from a narrow string by a format, through the common scanner.
.ifndef FROM_C__snscanf
	.section .text._snscanf,"ax",@progbits
	.globl _snscanf
	.type _snscanf,@function
_snscanf:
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
	mov rax, r8
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	mov qword ptr [rbp - 184], r8
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_narrow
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
	.size _snscanf, . - _snscanf
.endif

// Reads values from a narrow string by a format, through the common scanner.
.ifndef FROM_C__snscanf_l
	.section .text._snscanf_l,"ax",@progbits
	.globl _snscanf_l
	.type _snscanf_l,@function
_snscanf_l:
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
	mov rax, r8
	lea r8, [rbp + 48]
	mov qword ptr [rbp - 184], r8
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_narrow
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
	int3
	.size _snscanf_l, . - _snscanf_l
.endif

// Reads values from a wide string by a format, through the common scanner.
.ifndef FROM_C__snwscanf
	.section .text._snwscanf,"ax",@progbits
	.globl _snwscanf
	.type _snwscanf,@function
_snwscanf:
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
	mov rax, r8
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	mov qword ptr [rbp - 184], r8
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_wide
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
	.size _snwscanf, . - _snwscanf
.endif

// Reads values from a wide string by a format, through the common scanner.
.ifndef FROM_C__snwscanf_l
	.section .text._snwscanf_l,"ax",@progbits
	.globl _snwscanf_l
	.type _snwscanf_l,@function
_snwscanf_l:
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
	mov rax, r8
	lea r8, [rbp + 48]
	mov qword ptr [rbp - 184], r8
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_wide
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
	int3
	.size _snwscanf_l, . - _snwscanf_l
.endif

// Reads values from a narrow string by a format, through the common scanner.
.ifndef FROM_C__snscanf_s
	.section .text._snscanf_s,"ax",@progbits
	.globl _snscanf_s
	.type _snscanf_s,@function
_snscanf_s:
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
	mov rax, r8
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	mov qword ptr [rbp - 184], r8
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_narrow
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
	.size _snscanf_s, . - _snscanf_s
.endif

// Reads values from a narrow string by a format, through the common scanner.
.ifndef FROM_C__snscanf_s_l
	.section .text._snscanf_s_l,"ax",@progbits
	.globl _snscanf_s_l
	.type _snscanf_s_l,@function
_snscanf_s_l:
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
	mov rax, r8
	lea r8, [rbp + 48]
	mov qword ptr [rbp - 184], r8
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_narrow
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
	int3
	.size _snscanf_s_l, . - _snscanf_s_l
.endif

// Reads values from a wide string by a format, through the common scanner.
.ifndef FROM_C__snwscanf_s
	.section .text._snwscanf_s,"ax",@progbits
	.globl _snwscanf_s
	.type _snwscanf_s,@function
_snwscanf_s:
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
	mov rax, r8
	lea r8, [rbp + 40]
	mov qword ptr [r8], r9
	mov qword ptr [rbp - 184], r8
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_wide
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
	.size _snwscanf_s, . - _snwscanf_s
.endif

// Reads values from a wide string by a format, through the common scanner.
.ifndef FROM_C__snwscanf_s_l
	.section .text._snwscanf_s_l,"ax",@progbits
	.globl _snwscanf_s_l
	.type _snwscanf_s_l,@function
_snwscanf_s_l:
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
	mov rax, r8
	lea r8, [rbp + 48]
	mov qword ptr [rbp - 184], r8
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	xor r9d, r9d
	call scan_formatted_input_wide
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
	int3
	.size _snwscanf_s_l, . - _snwscanf_s_l
.endif

// Reads formatted values from a file with a narrow format.
.ifndef FROM_C_fscanf
	.section .text.fscanf,"ax",@progbits
	.globl fscanf
	.type fscanf,@function
fscanf:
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
	lea rax, [rbp + 32]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	mov qword ptr [rbp - 184], rax
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	call scan_formatted_from_stream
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
	.size fscanf, . - fscanf
.endif

// Reads formatted values from a file with a narrow format.
.ifndef FROM_C__fscanf_l
	.section .text._fscanf_l,"ax",@progbits
	.globl _fscanf_l
	.type _fscanf_l,@function
_fscanf_l:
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
	lea rax, [rbp + 40]
	mov qword ptr [rax], r9
	mov qword ptr [rbp - 184], rax
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	call scan_formatted_from_stream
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
	.size _fscanf_l, . - _fscanf_l
.endif

// Reads formatted values from a file with a wide format.
.ifndef FROM_C_fwscanf
	.section .text.fwscanf,"ax",@progbits
	.globl fwscanf
	.type fwscanf,@function
fwscanf:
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
	lea rax, [rbp + 32]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	mov qword ptr [rbp - 184], rax
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	call scan_formatted_from_stream_wide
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
	.size fwscanf, . - fwscanf
.endif

// Reads formatted values from a file with a wide format.
.ifndef FROM_C__fwscanf_l
	.section .text._fwscanf_l,"ax",@progbits
	.globl _fwscanf_l
	.type _fwscanf_l,@function
_fwscanf_l:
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
	lea rax, [rbp + 40]
	mov qword ptr [rax], r9
	mov qword ptr [rbp - 184], rax
	mov edi, 2
	mov rsi, rcx
	mov rcx, rax
	call scan_formatted_from_stream_wide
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
	.size _fwscanf_l, . - _fwscanf_l
.endif

// Reads formatted values from a file with a narrow format.
.ifndef FROM_C_fscanf_s
	.section .text.fscanf_s,"ax",@progbits
	.globl fscanf_s
	.type fscanf_s,@function
fscanf_s:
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
	lea rax, [rbp + 32]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	mov qword ptr [rbp - 184], rax
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	call scan_formatted_from_stream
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
	.size fscanf_s, . - fscanf_s
.endif

// Reads formatted values from a file with a narrow format.
.ifndef FROM_C__fscanf_s_l
	.section .text._fscanf_s_l,"ax",@progbits
	.globl _fscanf_s_l
	.type _fscanf_s_l,@function
_fscanf_s_l:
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
	lea rax, [rbp + 40]
	mov qword ptr [rax], r9
	mov qword ptr [rbp - 184], rax
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	call scan_formatted_from_stream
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
	.size _fscanf_s_l, . - _fscanf_s_l
.endif

// Reads formatted values from a file with a wide format.
.ifndef FROM_C_fwscanf_s
	.section .text.fwscanf_s,"ax",@progbits
	.globl fwscanf_s
	.type fwscanf_s,@function
fwscanf_s:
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
	lea rax, [rbp + 32]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	mov qword ptr [rbp - 184], rax
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	call scan_formatted_from_stream_wide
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
	.size fwscanf_s, . - fwscanf_s
.endif

// Reads formatted values from a file with a wide format.
.ifndef FROM_C__fwscanf_s_l
	.section .text._fwscanf_s_l,"ax",@progbits
	.globl _fwscanf_s_l
	.type _fwscanf_s_l,@function
_fwscanf_s_l:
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
	lea rax, [rbp + 40]
	mov qword ptr [rax], r9
	mov qword ptr [rbp - 184], rax
	mov edi, 3
	mov rsi, rcx
	mov rcx, rax
	call scan_formatted_from_stream_wide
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
	.size _fwscanf_s_l, . - _fwscanf_s_l
.endif

// Reads formatted values from standard input with a narrow format.
.ifndef FROM_C_scanf
	.section .text.scanf,"ax",@progbits
	.globl scanf
	.type scanf,@function
scanf:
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
	mov rbx, rcx
	lea r14, [rbp + 24]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], r8
	mov qword ptr [r14 + 16], r9
	mov qword ptr [rbp - 200], r14
	xor edi, edi
	call __acrt_iob_func
	mov edi, 2
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call scan_formatted_from_stream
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
	int3
	.size scanf, . - scanf
.endif

// Reads formatted values from standard input with a narrow format.
.ifndef FROM_C__scanf_l
	.section .text._scanf_l,"ax",@progbits
	.globl _scanf_l
	.type _scanf_l,@function
_scanf_l:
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
	mov rbx, rcx
	lea r14, [rbp + 32]
	mov qword ptr [r14], r8
	mov qword ptr [r14 + 8], r9
	mov qword ptr [rbp - 200], r14
	xor edi, edi
	call __acrt_iob_func
	mov edi, 2
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call scan_formatted_from_stream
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
	int3
	.size _scanf_l, . - _scanf_l
.endif

// Reads formatted values from standard input with a wide format.
.ifndef FROM_C_wscanf
	.section .text.wscanf,"ax",@progbits
	.globl wscanf
	.type wscanf,@function
wscanf:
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
	mov rbx, rcx
	lea r14, [rbp + 24]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], r8
	mov qword ptr [r14 + 16], r9
	mov qword ptr [rbp - 200], r14
	xor edi, edi
	call __acrt_iob_func
	mov edi, 2
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call scan_formatted_from_stream_wide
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
	int3
	.size wscanf, . - wscanf
.endif

// Reads formatted values from standard input with a wide format.
.ifndef FROM_C__wscanf_l
	.section .text._wscanf_l,"ax",@progbits
	.globl _wscanf_l
	.type _wscanf_l,@function
_wscanf_l:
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
	mov rbx, rcx
	lea r14, [rbp + 32]
	mov qword ptr [r14], r8
	mov qword ptr [r14 + 8], r9
	mov qword ptr [rbp - 200], r14
	xor edi, edi
	call __acrt_iob_func
	mov edi, 2
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call scan_formatted_from_stream_wide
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
	int3
	.size _wscanf_l, . - _wscanf_l
.endif

// Reads formatted values from standard input with a narrow format.
.ifndef FROM_C_scanf_s
	.section .text.scanf_s,"ax",@progbits
	.globl scanf_s
	.type scanf_s,@function
scanf_s:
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
	mov rbx, rcx
	lea r14, [rbp + 24]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], r8
	mov qword ptr [r14 + 16], r9
	mov qword ptr [rbp - 200], r14
	xor edi, edi
	call __acrt_iob_func
	mov edi, 3
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call scan_formatted_from_stream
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
	int3
	.size scanf_s, . - scanf_s
.endif

// Reads formatted values from standard input with a narrow format.
.ifndef FROM_C__scanf_s_l
	.section .text._scanf_s_l,"ax",@progbits
	.globl _scanf_s_l
	.type _scanf_s_l,@function
_scanf_s_l:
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
	mov rbx, rcx
	lea r14, [rbp + 32]
	mov qword ptr [r14], r8
	mov qword ptr [r14 + 8], r9
	mov qword ptr [rbp - 200], r14
	xor edi, edi
	call __acrt_iob_func
	mov edi, 3
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call scan_formatted_from_stream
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
	int3
	.size _scanf_s_l, . - _scanf_s_l
.endif

// Reads formatted values from standard input with a wide format.
.ifndef FROM_C_wscanf_s
	.section .text.wscanf_s,"ax",@progbits
	.globl wscanf_s
	.type wscanf_s,@function
wscanf_s:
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
	mov rbx, rcx
	lea r14, [rbp + 24]
	mov qword ptr [r14], rdx
	mov qword ptr [r14 + 8], r8
	mov qword ptr [r14 + 16], r9
	mov qword ptr [rbp - 200], r14
	xor edi, edi
	call __acrt_iob_func
	mov edi, 3
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call scan_formatted_from_stream_wide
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
	int3
	.size wscanf_s, . - wscanf_s
.endif

// Reads formatted values from standard input with a wide format.
.ifndef FROM_C__wscanf_s_l
	.section .text._wscanf_s_l,"ax",@progbits
	.globl _wscanf_s_l
	.type _wscanf_s_l,@function
_wscanf_s_l:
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
	mov rbx, rcx
	lea r14, [rbp + 32]
	mov qword ptr [r14], r8
	mov qword ptr [r14 + 8], r9
	mov qword ptr [rbp - 200], r14
	xor edi, edi
	call __acrt_iob_func
	mov edi, 3
	mov rsi, rax
	mov rdx, rbx
	mov rcx, r14
	call scan_formatted_from_stream_wide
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
	int3
	.size _wscanf_s_l, . - _wscanf_s_l
.endif

// Console narrow scan: looks up _getch and returns what it gives.
.ifndef FROM_C__cscanf
	.section .text._cscanf,"ax",@progbits
	.globl _cscanf
	.type _cscanf,@function
_cscanf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 208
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
	lea rax, [rbp + 24]
	mov qword ptr [rax], rdx
	mov qword ptr [rax + 8], r8
	mov qword ptr [rax + 16], r9
	mov qword ptr [rbp - 184], rax
	lea rdi, [rip + aGetch]
	call find_builtin_windows_function
	call rax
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
	add rsp, 208
	pop rdi
	pop rsi
	pop rbp
	ret
	.size _cscanf, . - _cscanf
.endif

// Console narrow scan: looks up _getch and returns what it gives.
.ifndef FROM_C__cscanf_l
	.section .text._cscanf_l,"ax",@progbits
	.globl _cscanf_l
	.type _cscanf_l,@function
_cscanf_l:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 208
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
	lea rax, [rbp + 32]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	mov qword ptr [rbp - 184], rax
	lea rdi, [rip + aGetch]
	call find_builtin_windows_function
	call rax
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
	add rsp, 208
	pop rdi
	pop rsi
	pop rbp
	ret
	.size _cscanf_l, . - _cscanf_l
.endif

// Console wide scan: looks up _getch and returns what it gives.
.ifndef FROM_C__cwscanf
	.section .text._cwscanf,"ax",@progbits
	.globl _cwscanf
	.type _cwscanf,@function
_cwscanf:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 208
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
	lea rax, [rbp + 24]
	mov qword ptr [rax], rdx
	mov qword ptr [rax + 8], r8
	mov qword ptr [rax + 16], r9
	mov qword ptr [rbp - 184], rax
	lea rdi, [rip + aGetch]
	call find_builtin_windows_function
	call rax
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
	add rsp, 208
	pop rdi
	pop rsi
	pop rbp
	ret
	.size _cwscanf, . - _cwscanf
.endif

// Console wide scan: looks up _getch and returns what it gives.
.ifndef FROM_C__cwscanf_l
	.section .text._cwscanf_l,"ax",@progbits
	.globl _cwscanf_l
	.type _cwscanf_l,@function
_cwscanf_l:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 208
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
	lea rax, [rbp + 32]
	mov qword ptr [rax], r8
	mov qword ptr [rax + 8], r9
	mov qword ptr [rbp - 184], rax
	lea rdi, [rip + aGetch]
	call find_builtin_windows_function
	call rax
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
	add rsp, 208
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + return_zero_runtime_stub]
	jmp inside_434d7
	lea rax, [rip + exit_on_runtime_error]
	jmp inside_434d7
	lea rax, [rip + set_printf_count_output]
	jmp inside_434d7
	lea rax, [rip + get_printf_count_output]
	jmp inside_434d7
	lea rax, [rip + get_environ_checked]
	jmp inside_434d7
	lea rax, [rip + get_wenviron_checked]
	jmp inside_434d7
	lea rax, [rip + get_windows_platform_value]
	jmp inside_434d7
	lea rax, [rip + get_windows_major_version]
	jmp inside_434d7
	lea rax, [rip + get_windows_minor_version]
	jmp inside_434d7
	lea rax, [rip + get_stored_runtime_value]
	jmp inside_434d7
	lea rax, [rip + return_true_runtime_stub]
	jmp inside_434d7
	lea rax, [rip + return_minus_one_runtime_stub]
	jmp inside_434d7
	lea rax, [rip + get_runtime_static_pointer]
	jmp inside_434d7
	.size _cwscanf_l, . - _cwscanf_l
.endif

// Sends narrow console formatting to the common console print function.
.ifndef FROM_C_print_console_narrow
	.section .text.print_console_narrow,"ax",@progbits
	.globl print_console_narrow
	.type print_console_narrow,@function
print_console_narrow:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e1b20], 1
	jne .Ld8b81
	mov rax, qword ptr [rip + c_runtime_long_3e1b18]
.Ld8b59:
	xor ecx, ecx
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete cl
	shl ecx, 4
	or rcx, 4
	mov rdx, r14
	xor r8d, r8d
	mov r9, rbx
	call rax
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.Ld8b81:
	lea rdi, [rip + aConioCommonVcp]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e1b18], rax
	mov byte ptr [rip + c_runtime_byte_3e1b20], 1
	jmp .Ld8b59
	.size print_console_narrow, . - print_console_narrow
.endif

// Sends wide console formatting to the common console print function.
.ifndef FROM_C_print_console_wide
	.section .text.print_console_wide,"ax",@progbits
	.globl print_console_wide
	.type print_console_wide,@function
print_console_wide:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e1b30], 1
	jne .Ld8be6
	mov rax, qword ptr [rip + c_runtime_long_3e1b28]
.Ld8bbe:
	xor ecx, ecx
	cmp qword ptr [rip + c_runtime_long_3e1b10], 0
	sete cl
	shl ecx, 4
	or rcx, 4
	mov rdx, r14
	xor r8d, r8d
	mov r9, rbx
	call rax
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.Ld8be6:
	lea rdi, [rip + aConioCommonVcw]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e1b28], rax
	mov byte ptr [rip + c_runtime_byte_3e1b30], 1
	jmp .Ld8bbe
	.size print_console_wide, . - print_console_wide
.endif

// Stub that returns zero.
.ifndef FROM_C_return_zero_runtime_stub
	.section .text.return_zero_runtime_stub,"ax",@progbits
	.globl return_zero_runtime_stub
	.type return_zero_runtime_stub,@function
return_zero_runtime_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_runtime_stub, . - return_zero_runtime_stub
.endif

// Logs a runtime error number from the mod and closes the game.
.ifndef FROM_C_exit_on_runtime_error
	.section .text.exit_on_runtime_error,"ax",@progbits
	.globl exit_on_runtime_error
	.type exit_on_runtime_error,@function
exit_on_runtime_error:
	push rbp
	mov rbp, rsp
	mov esi, edi
	lea rdi, [rip + aTheModStopsIts_0]
	xor eax, eax
	call write_log_line_cc1cc
	ud2
	.size exit_on_runtime_error, . - exit_on_runtime_error
.endif

// Turns the count output format on or off and returns the old value.
.ifndef FROM_C_set_printf_count_output
	.section .text.set_printf_count_output,"ax",@progbits
	.globl set_printf_count_output
	.type set_printf_count_output,@function
set_printf_count_output:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + c_runtime_long_3e1b10]
	and edi, 1
	mov qword ptr [rip + c_runtime_long_3e1b10], rdi
	pop rbp
	ret
	.size set_printf_count_output, . - set_printf_count_output
.endif

// Returns whether the count output format is on.
.ifndef FROM_C_get_printf_count_output
	.section .text.get_printf_count_output,"ax",@progbits
	.globl get_printf_count_output
	.type get_printf_count_output,@function
get_printf_count_output:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + c_runtime_long_3e1b10]
	pop rbp
	ret
	.size get_printf_count_output, . - get_printf_count_output
.endif

// Returns the environment pointer, or an invalid argument error for null.
.ifndef FROM_C_get_environ_checked
	.section .text.get_environ_checked,"ax",@progbits
	.globl get_environ_checked
	.type get_environ_checked,@function
get_environ_checked:
	test rdi, rdi
	.byte 0x74,0x29
	.size get_environ_checked, . - get_environ_checked
.endif

// Stores the current narrow environment pointer.
.ifndef FROM_C_get_environ_pointer
	.section .text.get_environ_pointer,"ax",@progbits
	.globl get_environ_pointer
	.type get_environ_pointer,@function
get_environ_pointer:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rdi, [rip + aPEnviron]
	call find_builtin_windows_function
	call rax
	mov rax, qword ptr [rax]
	mov qword ptr [rbx], rax
	xor eax, eax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.globl inside_d8c70
inside_d8c70:
	mov edi, 22
	jmp set_errno_value
	.size get_environ_pointer, . - get_environ_pointer
.endif

// Returns the wide environment pointer, or an invalid argument error for null.
.ifndef FROM_C_get_wenviron_checked
	.section .text.get_wenviron_checked,"ax",@progbits
	.globl get_wenviron_checked
	.type get_wenviron_checked,@function
get_wenviron_checked:
	test rdi, rdi
	.byte 0x74,0x29
	.size get_wenviron_checked, . - get_wenviron_checked
.endif

// Stores the current wide environment pointer.
.ifndef FROM_C_get_wenviron_pointer
	.section .text.get_wenviron_pointer,"ax",@progbits
	.globl get_wenviron_pointer
	.type get_wenviron_pointer,@function
get_wenviron_pointer:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rdi, [rip + aPWenviron]
	call find_builtin_windows_function
	call rax
	mov rax, qword ptr [rax]
	mov qword ptr [rbx], rax
	xor eax, eax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.globl inside_d8ca8
inside_d8ca8:
	mov edi, 22
	jmp set_errno_value
	.size get_wenviron_pointer, . - get_wenviron_pointer
.endif

// Unsure: writes a fixed version value to the caller.
.ifndef FROM_C_get_windows_platform_value
	.section .text.get_windows_platform_value,"ax",@progbits
	.globl get_windows_platform_value
	.type get_windows_platform_value,@function
get_windows_platform_value:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Ld8cc7
	mov eax, dword ptr [rip + c_runtime_int_1f5e6c]
	mov dword ptr [rdi], eax
	xor eax, eax
	pop rbp
	ret
.Ld8cc7:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size get_windows_platform_value, . - get_windows_platform_value
.endif

// Unsure: writes a second fixed version value to the caller.
.ifndef FROM_C_get_windows_major_version
	.section .text.get_windows_major_version,"ax",@progbits
	.globl get_windows_major_version
	.type get_windows_major_version,@function
get_windows_major_version:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Ld8ce7
	mov eax, dword ptr [rip + c_runtime_int_1f5e68]
	mov dword ptr [rdi], eax
	xor eax, eax
	pop rbp
	ret
.Ld8ce7:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size get_windows_major_version, . - get_windows_major_version
.endif

// Unsure: writes a third fixed version value to the caller.
.ifndef FROM_C_get_windows_minor_version
	.section .text.get_windows_minor_version,"ax",@progbits
	.globl get_windows_minor_version
	.type get_windows_minor_version,@function
get_windows_minor_version:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Ld8d07
	mov eax, dword ptr [rip + c_runtime_int_1f5e64]
	mov dword ptr [rdi], eax
	xor eax, eax
	pop rbp
	ret
.Ld8d07:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size get_windows_minor_version, . - get_windows_minor_version
.endif

// Unsure: writes a stored runtime number to the caller.
.ifndef FROM_C_get_stored_runtime_value
	.section .text.get_stored_runtime_value,"ax",@progbits
	.globl get_stored_runtime_value
	.type get_stored_runtime_value,@function
get_stored_runtime_value:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Ld8d27
	mov eax, dword ptr [rip + c_runtime_int_3e1af0]
	mov dword ptr [rdi], eax
	xor eax, eax
	pop rbp
	ret
.Ld8d27:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size get_stored_runtime_value, . - get_stored_runtime_value
.endif

// Stub that returns one.
.ifndef FROM_C_return_true_runtime_stub
	.section .text.return_true_runtime_stub,"ax",@progbits
	.globl return_true_runtime_stub
	.type return_true_runtime_stub,@function
return_true_runtime_stub:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size return_true_runtime_stub, . - return_true_runtime_stub
.endif

// Stub that returns -1.
.ifndef FROM_C_return_minus_one_runtime_stub
	.section .text.return_minus_one_runtime_stub,"ax",@progbits
	.globl return_minus_one_runtime_stub
	.type return_minus_one_runtime_stub,@function
return_minus_one_runtime_stub:
	push rbp
	mov rbp, rsp
	mov eax, 4294967295
	pop rbp
	ret
	.size return_minus_one_runtime_stub, . - return_minus_one_runtime_stub
.endif

// Unsure: returns the address of a fixed runtime variable.
.ifndef FROM_C_get_runtime_static_pointer
	.section .text.get_runtime_static_pointer,"ax",@progbits
	.globl get_runtime_static_pointer
	.type get_runtime_static_pointer,@function
get_runtime_static_pointer:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_data_3e1b00]
	pop rbp
	ret
	.size get_runtime_static_pointer, . - get_runtime_static_pointer
.endif

// Refuses to run a narrow command line and returns -1.
.ifndef FROM_C_refuse_system_command
	.section .text.refuse_system_command,"ax",@progbits
	.globl refuse_system_command
	.type refuse_system_command,@function
refuse_system_command:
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
	mov rdx, qword ptr [rbp + 8]
	mov rdi, rcx
	mov rsi, rcx
	call log_refused_program_start
	mov eax, 4294967295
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
	.globl inside_dbfb6
inside_dbfb6:
	xor eax, eax
	ret
	test rcx, rcx
	je inside_dc060
	.size refuse_system_command, . - refuse_system_command
.endif

// Refuses to run a wide command line and returns -1.
.ifndef FROM_C_refuse_system_command_wide
	.section .text.refuse_system_command_wide,"ax",@progbits
	.globl refuse_system_command_wide
	.type refuse_system_command_wide,@function
refuse_system_command_wide:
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
	mov rdx, qword ptr [rbp + 8]
	mov rdi, rcx
	mov rsi, rcx
	call log_refused_program_start_wide
	mov eax, 4294967295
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
	.globl inside_dc060
inside_dc060:
	xor eax, eax
	ret
	.size refuse_system_command_wide, . - refuse_system_command_wide
.endif

// Refuses to run a piped command and logs it.
.ifndef FROM_C__popen
	.section .text._popen,"ax",@progbits
	.globl _popen
	.type _popen,@function
_popen:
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
	mov rdx, qword ptr [rbp + 8]
	mov rdi, rcx
	mov rsi, rcx
	call log_refused_program_start
	xor eax, eax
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
	.size _popen, . - _popen
.endif

// Refuses to run a wide piped command and logs it.
.ifndef FROM_C__wpopen
	.section .text._wpopen,"ax",@progbits
	.globl _wpopen
	.type _wpopen,@function
_wpopen:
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
	mov rdx, qword ptr [rbp + 8]
	mov rdi, rcx
	mov rsi, rcx
	call log_refused_program_start_wide
	xor eax, eax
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
	.size _wpopen, . - _wpopen
.endif

// Refuses to start a program and returns -1.
.ifndef FROM_C__spawnl
	.section .text._spawnl,"ax",@progbits
	.globl _spawnl
	.type _spawnl,@function
_spawnl:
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
	mov rdx, qword ptr [rbp + 8]
	mov rsi, rdi
	call log_refused_program_start
	mov rax, -1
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
	.size _spawnl, . - _spawnl
.endif

// Refuses to start a program and returns -1.
.ifndef FROM_C__wspawnl
	.section .text._wspawnl,"ax",@progbits
	.globl _wspawnl
	.type _wspawnl,@function
_wspawnl:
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
	mov rdx, qword ptr [rbp + 8]
	mov rsi, rdi
	call log_refused_program_start_wide
	mov rax, -1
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
	.size _wspawnl, . - _wspawnl
.endif

// Refuses to replace the process with a program.
.ifndef FROM_C__execl
	.section .text._execl,"ax",@progbits
	.globl _execl
	.type _execl,@function
_execl:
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
	mov rdx, qword ptr [rbp + 8]
	mov rdi, rcx
	mov rsi, rcx
	call log_refused_program_start
	mov rax, -1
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
	.size _execl, . - _execl
.endif

// Refuses to replace the process with a wide-named program.
.ifndef FROM_C__wexecl
	.section .text._wexecl,"ax",@progbits
	.globl _wexecl
	.type _wexecl,@function
_wexecl:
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
	mov rdx, qword ptr [rbp + 8]
	mov rdi, rcx
	mov rsi, rcx
	call log_refused_program_start_wide
	mov rax, -1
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
	lea rax, [rip + fail_network_call]
	jmp inside_434d7
	mov rcx, rdx
	test r8, r8
	.byte 0x74,0x07
	mov qword ptr [r8], 0
	.size _wexecl, . - _wexecl
.endif

// Formats a printf format string into a narrow output buffer.
.ifndef FROM_C_format_printf_narrow
	.section .text.format_printf_narrow,"ax",@progbits
	.globl format_printf_narrow
	.type format_printf_narrow,@function
format_printf_narrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 904
	mov qword ptr [rbp - 128], rcx
	mov r10, rsi
	mov r14, rdi
	lea r12, [rbp - 48]
	mov qword ptr [r12], rsi
	lea rax, [rbp - 64]
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rax], rdx
	mov qword ptr [rbp - 56], rdi
.Le2d97:
	mov r9, r10
	movzx ecx, byte ptr [r10]
	cmp ecx, 37
	je .Le2dcb
	test ecx, ecx
	je .Le35f0
	xor eax, eax
.Le2dad:
	test cl, cl
	je .Le2f7f
	movzx ecx, cl
	cmp ecx, 37
	je .Le2f7f
	mov cl, byte ptr [r9 + rax + 1]
	inc rax
	jmp .Le2dad
.Le2dcb:
	mov qword ptr [rbp - 136], r9
	lea rax, [r9 + 1]
	mov qword ptr [rbp - 48], rax
	mov rdi, r12
	mov rsi, qword ptr [rbp - 112]
	lea rdx, [rbp - 64]
	call read_positional_index_narrow
	xor ebx, ebx
	mov rax, qword ptr [rbp - 48]
	xor r15d, r15d
	xor edx, edx
	xor r12d, r12d
	xor r14d, r14d
.Le2dfb:
	movzx ecx, byte ptr [rax]
	cmp ecx, 42
	jle .Le2e17
	cmp ecx, 48
	je .Le2e2e
	cmp ecx, 45
	je .Le2e26
	cmp ecx, 43
	jne .Le2e36
	mov r15b, 1
	jmp .Le2e31
.Le2e17:
	cmp ecx, 32
	je .Le2e2a
	cmp ecx, 35
	jne .Le2e36
	mov r12b, 1
	jmp .Le2e31
.Le2e26:
	mov bl, 1
	jmp .Le2e31
.Le2e2a:
	mov dl, 1
	jmp .Le2e31
.Le2e2e:
	mov r14b, 1
.Le2e31:
	inc rax
	jmp .Le2dfb
.Le2e36:
	mov dword ptr [rbp - 116], edx
	mov qword ptr [rbp - 48], rax
	lea rdi, [rbp - 48]
	mov rsi, qword ptr [rbp - 112]
	lea rdx, [rbp - 64]
	call read_width_or_precision_narrow
	mov edx, eax
	mov rcx, qword ptr [rbp - 48]
	mov eax, 4294967295
	cmp byte ptr [rcx], 46
	jne .Le2e7c
	inc rcx
	mov qword ptr [rbp - 48], rcx
	lea rdi, [rbp - 48]
	mov rsi, qword ptr [rbp - 112]
	mov r13d, edx
	lea rdx, [rbp - 64]
	call read_width_or_precision_narrow
	mov edx, r13d
.Le2e7c:
	mov dword ptr [rbp - 120], eax
	mov r13d, edx
	neg r13d
	cmovs r13d, edx
	test edx, edx
	movzx ebx, bl
	mov eax, 1
	cmovs ebx, eax
	lea rdi, [rbp - 48]
	call read_length_modifier_narrow
	mov r8d, dword ptr [rbp - 120]
	mov byte ptr [rbp - 100], bl
	mov byte ptr [rbp - 99], r15b
	mov r11d, dword ptr [rbp - 116]
	mov byte ptr [rbp - 98], r11b
	mov byte ptr [rbp - 97], r12b
	mov byte ptr [rbp - 96], r14b
	lea rcx, [rbp - 95]
	mov word ptr [rcx], 0
	mov byte ptr [rcx + 2], 0
	mov dword ptr [rbp - 92], r13d
	mov dword ptr [rbp - 88], r8d
	mov dword ptr [rbp - 84], eax
	mov r10, qword ptr [rbp - 48]
	movzx edi, byte ptr [r10]
	test edi, edi
	je .Le35f0
	inc r10
	mov qword ptr [rbp - 48], r10
	cmp edi, 82
	jle .Le2fbf
	mov ecx, edi
	add ecx, -83
	cmp ecx, 37
	ja .Le33c5
	lea rdx, [rip + jpt_E2F0E]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rcx + 8]
	mov qword ptr [rbp - 64], rdx
	mov rsi, qword ptr [rcx]
	cmp eax, 2
	je .Le340f
	cmp eax, 3
	je .Le2f3c
	cmp eax, 5
	je .Le2f3c
	cmp dil, 83
	jne .Le340f
.Le2f3c:
	test rsi, rsi
	mov r14, qword ptr [rbp - 56]
	lea r12, [rbp - 48]
	je .Le34f1
	test r8d, r8d
	js .Le357f
	je .Le359a
	mov eax, r8d
	xor edx, edx
.Le2f61:
	cmp word ptr [rsi + 2*rdx], 0
	je .Le35a1
	inc rdx
	cmp rax, rdx
	jne .Le2f61
	mov rbx, r10
	mov rdx, rax
	jmp .Le35a4
.Le2f7f:
	lea r10, [r9 + rax]
	mov qword ptr [rbp - 48], r10
	test rax, rax
	je .Le2d97
	mov rcx, qword ptr [r14 + 16]
	xor edx, edx
.Le2f96:
	cmp rcx, qword ptr [r14 + 8]
	jae .Le2fab
	mov sil, byte ptr [r9 + rdx]
	mov rdi, qword ptr [r14]
	mov byte ptr [rdi + rcx], sil
	mov rcx, qword ptr [r14 + 16]
.Le2fab:
	inc rdx
	inc rcx
	mov qword ptr [r14 + 16], rcx
	cmp rax, rdx
	jne .Le2f96
	jmp .Le2d97
.Le2fbf:
	cmp edi, 68
	jg .Le3061
	cmp edi, 37
	je .Le339c
	cmp edi, 65
	je .Le306f
	cmp edi, 67
	jne .Le33c5
	mov r15, r10
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rcx + 8]
	mov qword ptr [rbp - 64], rdx
	mov rcx, qword ptr [rcx]
	mov word ptr [rbp - 80], cx
	mov byte ptr [rbp - 68], cl
	mov byte ptr [rbp - 944], bl
	mov dword ptr [rbp - 943], 0
	mov dword ptr [rbp - 936], r13d
	mov dword ptr [rbp - 932], 4294967295
	mov dword ptr [rbp - 928], eax
	cmp eax, 2
	je .Le341b
	cmp eax, 3
	je .Le3040
	cmp eax, 5
	je .Le3040
	cmp dil, 67
	jne .Le341b
.Le3040:
	mov edx, 1
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	lea rsi, [rbp - 80]
	lea rcx, [rbp - 944]
	call write_wide_argument_to_narrow
	jmp .Le3437
.Le3061:
	mov eax, edi
	add eax, -69
	cmp eax, 3
	jae .Le33c5
.Le306f:
	mov rax, qword ptr [rbp - 64]
	lea rcx, [rax + 8]
	mov qword ptr [rbp - 64], rcx
	mov dword ptr [rbp - 72], 0
	mov qword ptr [rbp - 80], 37
	test bl, bl
	je .Le3099
	mov byte ptr [rbp - 79], 45
	mov ecx, 2
	jmp .Le309e
.Le3099:
	mov ecx, 1
.Le309e:
	test r15b, r15b
	je .Le30ab
	mov byte ptr [rbp + rcx - 80], 43
	inc rcx
.Le30ab:
	test r11b, r11b
	je .Le30b8
	mov byte ptr [rbp + rcx - 80], 32
	inc rcx
.Le30b8:
	test r12b, r12b
	je .Le30c5
	mov byte ptr [rbp + rcx - 80], 35
	inc rcx
.Le30c5:
	lea r12, [rbp - 48]
	mov rbx, r10
	test r14b, r14b
	je .Le30d9
	mov byte ptr [rbp + rcx - 80], 48
	inc rcx
.Le30d9:
	mov r14, qword ptr [rbp - 56]
	mov byte ptr [rbp + rcx - 78], 42
	mov word ptr [rbp + rcx - 80], 11818
	mov r15d, edi
	mov byte ptr [rbp + rcx - 77], dil
	mov byte ptr [rbp + rcx - 76], 0
	mov ecx, 400
	cmp r13d, ecx
	cmovge r13d, ecx
	movsd xmm0, qword ptr [rax]
	mov eax, 340
	cmp r8d, eax
	cmovge r8d, eax
	mov esi, 800
	lea rdi, [rbp - 944]
	lea rdx, [rbp - 80]
	mov ecx, r13d
	mov al, 1
	call measure_text_length_import
	mov dword ptr [rbp - 68], eax
	test eax, eax
	mov r10, rbx
	js .Le2d97
	cmp eax, 799
	jb .Le3154
	mov dword ptr [rbp - 68], 798
	mov byte ptr [rbp - 146], 0
	mov eax, 798
.Le3154:
	test byte ptr [rbp - 128], 16
	je .Le3181
	and r15b, -33
	cmp r15b, 65
	je .Le3181
	lea rdi, [rbp - 944]
	lea rsi, [rbp - 68]
	lea rdx, [rbp - 100]
	mov rbx, r10
	call apply_alternate_float_form
	mov r10, rbx
	mov eax, dword ptr [rbp - 68]
.Le3181:
	test eax, eax
	je .Le2d97
	cdqe
	mov rcx, qword ptr [r14 + 16]
	xor edx, edx
.Le3191:
	cmp rcx, qword ptr [r14 + 8]
	jae .Le31aa
	mov sil, byte ptr [rbp + rdx - 944]
	mov rdi, qword ptr [r14]
	mov byte ptr [rdi + rcx], sil
	mov rcx, qword ptr [r14 + 16]
.Le31aa:
	inc rdx
	inc rcx
	mov qword ptr [r14 + 16], rcx
	cmp rax, rdx
	jne .Le3191
	jmp .Le2d97
	mov rdx, qword ptr [rbp - 64]
	lea rcx, [rdx + 8]
	mov qword ptr [rbp - 64], rcx
	cmp eax, 1
	je .Le3443
	xor ecx, ecx
	cmp eax, 4
	je .Le3448
	cmp eax, 2
	sete cl
	shl ecx, 4
	or rcx, 32
	jmp .Le3448
	mov rdx, qword ptr [rbp - 64]
	lea rcx, [rdx + 8]
	mov qword ptr [rbp - 64], rcx
	mov rbx, r10
	cmp eax, 1
	je .Le349b
	xor ecx, ecx
	cmp eax, 4
	je .Le34a0
	cmp eax, 2
	sete cl
	shl ecx, 4
	or rcx, 32
	jmp .Le34a0
	lea rcx, [rip + c_runtime_byte_3c00b0]
	cmp byte ptr [rcx], 0
	mov rbx, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 56]
	lea r12, [rbp - 48]
	je .Le35cc
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	je .Le35cc
	mov rcx, qword ptr [r14 + 16]
	mov qword ptr [rbp - 944], rcx
	mov r15, r10
	cmp eax, 1
	je .Le35b8
	mov edx, 8
	cmp eax, 4
	je .Le35bd
	xor ecx, ecx
	cmp eax, 2
	setne cl
	lea rdx, [2*rcx + 2]
	jmp .Le35bd
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rcx + 8]
	mov qword ptr [rbp - 64], rdx
	mov rsi, qword ptr [rcx]
	mov byte ptr [rbp - 944], bl
	mov dword ptr [rbp - 943], 0
	mov dword ptr [rbp - 936], r13d
	mov dword ptr [rbp - 932], 16
	mov dword ptr [rbp - 928], eax
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	lea rdx, [rip + data_15b0c2]
	mov ecx, 16
	mov rbx, r10
	mov r8d, 1
	lea r9, [rbp - 944]
	call format_integer_narrow
	jmp .Le34e5
	mov rdx, qword ptr [rbp - 64]
	lea rcx, [rdx + 8]
	mov qword ptr [rbp - 64], rcx
	mov rbx, r10
	cmp eax, 1
	je .Le351f
	xor ecx, ecx
	cmp eax, 4
	je .Le3524
	cmp eax, 2
	sete cl
	shl ecx, 4
	or rcx, 32
	jmp .Le3524
	mov rdx, qword ptr [rbp - 64]
	lea rcx, [rdx + 8]
	mov qword ptr [rbp - 64], rcx
	mov rbx, r10
	cmp eax, 1
	je .Le3546
	xor ecx, ecx
	cmp eax, 4
	je .Le354b
	cmp eax, 2
	sete cl
	shl ecx, 4
	or rcx, 32
	jmp .Le354b
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rcx + 8]
	mov qword ptr [rbp - 64], rdx
	mov rcx, qword ptr [rcx]
	test rcx, rcx
	je .Le34d0
	mov rsi, qword ptr [rcx + 8]
	test rsi, rsi
	je .Le34d0
	mov rbx, r10
	cmp eax, 5
	mov r14, qword ptr [rbp - 56]
	lea r12, [rbp - 48]
	je .Le3392
	cmp eax, 3
	jne .Le35d9
.Le3392:
	movzx edx, word ptr [rcx]
	shr edx
	jmp .Le35a4
.Le339c:
	mov r14, qword ptr [rbp - 56]
	mov rax, qword ptr [r14 + 16]
	cmp rax, qword ptr [r14 + 8]
	jae .Le33b5
	mov rcx, qword ptr [r14]
	mov byte ptr [rcx + rax], 37
	mov rax, qword ptr [r14 + 16]
.Le33b5:
	lea r12, [rbp - 48]
	inc rax
	mov qword ptr [r14 + 16], rax
	jmp .Le2d97
.Le33c5:
	mov rax, r10
	mov r9, qword ptr [rbp - 136]
	sub rax, r9
	je .Le350f
	mov r14, qword ptr [rbp - 56]
	mov rcx, qword ptr [r14 + 16]
	xor edx, edx
	lea r12, [rbp - 48]
.Le33e6:
	cmp rcx, qword ptr [r14 + 8]
	jae .Le33fb
	mov sil, byte ptr [r9 + rdx]
	mov rdi, qword ptr [r14]
	mov byte ptr [rdi + rcx], sil
	mov rcx, qword ptr [r14 + 16]
.Le33fb:
	inc rdx
	inc rcx
	mov qword ptr [r14 + 16], rcx
	cmp rax, rdx
	jne .Le33e6
	jmp .Le2d97
.Le340f:
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	jmp .Le34d9
.Le341b:
	mov edx, 1
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	lea rsi, [rbp - 68]
	lea rcx, [rbp - 944]
	call write_padded_text_narrow
.Le3437:
	lea r12, [rbp - 48]
	mov r10, r15
	jmp .Le2d97
.Le3443:
	mov ecx, 56
.Le3448:
	mov r14, qword ptr [rbp - 56]
	lea r12, [rbp - 48]
	mov rbx, r10
	mov rax, qword ptr [rdx]
	shl rax, cl
	sar rax, cl
	mov rsi, rax
	neg rsi
	cmovs rsi, rax
	lea rdx, [rip + text_165f38]
	test rax, rax
	js .Le3493
	lea rdx, [rip + text_158c61]
	test r15b, r15b
	jne .Le3493
	test r11b, r11b
	lea rdx, [rip + text_1583d9]
	lea rax, [rip + data_15b0c2]
	cmove rdx, rax
.Le3493:
	mov rdi, r14
	jmp .Le353f
.Le349b:
	mov ecx, 56
.Le34a0:
	mov r14, qword ptr [rbp - 56]
	lea r12, [rbp - 48]
	mov rsi, qword ptr [rdx]
	shl rsi, cl
	shr rsi, cl
	xor r8d, r8d
	cmp dil, 88
	sete r8b
	mov rdi, r14
	lea rdx, [rip + data_15b0c2]
	mov ecx, 16
	jmp .Le356e
.Le34d0:
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	xor esi, esi
.Le34d9:
	lea rdx, [rbp - 100]
	mov rbx, r10
	call write_string_argument_narrow
.Le34e5:
	mov r10, rbx
	lea r12, [rbp - 48]
	jmp .Le2d97
.Le34f1:
	mov rdi, r14
	lea rsi, [rip + aNull_0]
	lea rdx, [rbp - 100]
	mov rbx, r10
	call write_string_argument_narrow
	mov r10, rbx
	jmp .Le2d97
.Le350f:
	mov r10, r9
	mov r14, qword ptr [rbp - 56]
	lea r12, [rbp - 48]
	jmp .Le2d97
.Le351f:
	mov ecx, 56
.Le3524:
	mov r14, qword ptr [rbp - 56]
	lea r12, [rbp - 48]
	mov rsi, qword ptr [rdx]
	shl rsi, cl
	shr rsi, cl
	mov rdi, r14
	lea rdx, [rip + data_15b0c2]
.Le353f:
	mov ecx, 10
	jmp .Le356b
.Le3546:
	mov ecx, 56
.Le354b:
	mov r14, qword ptr [rbp - 56]
	lea r12, [rbp - 48]
	mov rsi, qword ptr [rdx]
	shl rsi, cl
	shr rsi, cl
	mov rdi, r14
	lea rdx, [rip + data_15b0c2]
	mov ecx, 8
.Le356b:
	xor r8d, r8d
.Le356e:
	lea r9, [rbp - 100]
	call format_integer_narrow
	mov r10, rbx
	jmp .Le2d97
.Le357f:
	mov rbx, r10
	mov rax, -1
.Le3589:
	lea rdx, [rax + 1]
	cmp word ptr [rsi + 2*rax + 2], 0
	mov rax, rdx
	jne .Le3589
	jmp .Le35a4
.Le359a:
	mov rbx, r10
	xor edx, edx
	jmp .Le35a4
.Le35a1:
	mov rbx, r10
.Le35a4:
	mov rdi, r14
	lea rcx, [rbp - 100]
	call write_wide_argument_to_narrow
	mov r10, rbx
	jmp .Le2d97
.Le35b8:
	mov edx, 1
.Le35bd:
	lea rsi, [rbp - 944]
	call memcpy_import
	mov r10, r15
.Le35cc:
	add rbx, 8
	mov qword ptr [rbp - 64], rbx
	jmp .Le2d97
.Le35d9:
	movzx edx, word ptr [rcx]
	mov rdi, r14
	lea rcx, [rbp - 100]
	call write_padded_text_narrow
	mov r10, rbx
	jmp .Le2d97
.Le35f0:
	add rsp, 904
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size format_printf_narrow, . - format_printf_narrow
.endif

// Writes an integer with flags, width and precision into narrow output.
.ifndef FROM_C_format_integer_narrow
	.section .text.format_integer_narrow,"ax",@progbits
	.globl format_integer_narrow
	.type format_integer_narrow,@function
format_integer_narrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, r9
	mov rbx, rdi
	mov r12b, byte ptr [rdx]
	mov byte ptr [rbp - 43], r12b
	mov word ptr [rbp - 42], 0
	mov r13d, dword ptr [r9 + 12]
	lea rax, [rip + a0123456789abcd_0]
	lea r9, [rip + a0123456789abcd]
	test r8d, r8d
	cmovne r9, rax
	test rsi, rsi
	jne .Le364e
	test r13d, r13d
	jne .Le364e
	xor r15d, r15d
	jmp .Le3673
.Le364e:
	mov r10d, ecx
	xor r15d, r15d
	mov rdi, rsi
.Le3657:
	mov rax, rdi
	xor edx, edx
	div r10
	mov dl, byte ptr [r9 + rdx]
	mov byte ptr [rbp + r15 - 80], dl
	inc r15
	cmp rdi, r10
	mov rdi, rax
	jae .Le3657
.Le3673:
	mov al, byte ptr [r14 + 3]
	test rsi, rsi
	je .Le369e
	cmp ecx, 16
	jne .Le369e
	test al, al
	je .Le369e
	mov byte ptr [rbp - 43], 48
	xor r8b, 1
	shl r8b, 5
	or r8b, 88
	mov byte ptr [rbp - 42], r8b
	mov r12b, 48
	jmp .Le36c0
.Le369e:
	test rsi, rsi
	je .Le36c0
	cmp ecx, 8
	jne .Le36c0
	test al, al
	je .Le36c0
	cmp r13d, r15d
	jg .Le36c0
	mov eax, r15d
	lea ecx, [r15 + 1]
	mov byte ptr [rbp + rax - 80], 48
	mov r15d, ecx
.Le36c0:
	lea rdi, [rbp - 43]
	call strlen
	xor ecx, ecx
	mov edx, r13d
	sub edx, r15d
	cmovle edx, ecx
	add eax, r15d
	cmp byte ptr [r14 + 4], 0
	mov sil, byte ptr [r14]
	mov ecx, dword ptr [r14 + 8]
	je .Le36fc
	test sil, sil
	jne .Le36fc
	test r13d, r13d
	jns .Le36fc
	mov esi, ecx
	sub esi, eax
	cmovg edx, esi
	add eax, edx
	sub ecx, eax
	jmp .Le3705
.Le36fc:
	add eax, edx
	sub ecx, eax
	test sil, sil
	jne .Le3733
.Le3705:
	test ecx, ecx
	jle .Le3733
	mov eax, ecx
	mov rsi, qword ptr [rbx + 16]
	inc rax
.Le3712:
	cmp rsi, qword ptr [rbx + 8]
	jae .Le3723
	mov rdi, qword ptr [rbx]
	mov byte ptr [rdi + rsi], 32
	mov rsi, qword ptr [rbx + 16]
.Le3723:
	inc rsi
	mov qword ptr [rbx + 16], rsi
	dec rax
	cmp rax, 1
	jg .Le3712
.Le3733:
	test r12b, r12b
	je .Le3763
	mov rsi, qword ptr [rbx + 16]
	lea rax, [rbp - 42]
.Le3740:
	cmp rsi, qword ptr [rbx + 8]
	jae .Le3751
	mov rdi, qword ptr [rbx]
	mov byte ptr [rdi + rsi], r12b
	mov rsi, qword ptr [rbx + 16]
.Le3751:
	inc rsi
	mov qword ptr [rbx + 16], rsi
	mov r12b, byte ptr [rax]
	inc rax
	test r12b, r12b
	jne .Le3740
.Le3763:
	test edx, edx
	jle .Le3791
	mov eax, edx
	mov rdx, qword ptr [rbx + 16]
	inc rax
.Le3770:
	cmp rdx, qword ptr [rbx + 8]
	jae .Le3781
	mov rsi, qword ptr [rbx]
	mov byte ptr [rsi + rdx], 48
	mov rdx, qword ptr [rbx + 16]
.Le3781:
	inc rdx
	mov qword ptr [rbx + 16], rdx
	dec rax
	cmp rax, 1
	jg .Le3770
.Le3791:
	test r15d, r15d
	je .Le37ca
	movsxd rax, r15d
	mov rdx, qword ptr [rbx + 16]
	dec rax
.Le37a0:
	cmp rdx, qword ptr [rbx + 8]
	jae .Le37b6
	mov sil, byte ptr [rbp + rax - 80]
	mov rdi, qword ptr [rbx]
	mov byte ptr [rdi + rdx], sil
	mov rdx, qword ptr [rbx + 16]
.Le37b6:
	inc rdx
	mov qword ptr [rbx + 16], rdx
	mov rsi, rax
	dec rsi
	test eax, eax
	mov rax, rsi
	jne .Le37a0
.Le37ca:
	cmp byte ptr [r14], 0
	je .Le37fe
	test ecx, ecx
	jle .Le37fe
	mov eax, ecx
	mov rcx, qword ptr [rbx + 16]
	inc rax
.Le37dd:
	cmp rcx, qword ptr [rbx + 8]
	jae .Le37ee
	mov rdx, qword ptr [rbx]
	mov byte ptr [rdx + rcx], 32
	mov rcx, qword ptr [rbx + 16]
.Le37ee:
	inc rcx
	mov qword ptr [rbx + 16], rcx
	dec rax
	cmp rax, 1
	jg .Le37dd
.Le37fe:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size format_integer_narrow, . - format_integer_narrow
.endif

// Writes a wide string argument as narrow text with padding.
.ifndef FROM_C_write_wide_argument_to_narrow
	.section .text.write_wide_argument_to_narrow,"ax",@progbits
	.globl write_wide_argument_to_narrow
	.type write_wide_argument_to_narrow,@function
write_wide_argument_to_narrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rax, rcx
	mov ecx, dword ptr [rcx + 12]
	xor r11d, r11d
	xor r9d, r9d
.Le3824:
	mov r8, r9
	mov r10, r11
	cmp r9, rdx
	jae .Le38c3
	lea r9, [r8 + 1]
	movzx r11d, word ptr [rsi + 2*r8]
	cmp r9, rdx
	je .Le387d
	lea ebx, [r11 - 56320]
	cmp ebx, 4294966272
	jb .Le387d
	movzx ebx, word ptr [rsi + 2*r8 + 2]
	mov r14d, ebx
	and r14d, 64512
	cmp r14d, 56320
	jne .Le388a
	shl r11d, 10
	lea r9, [r8 + 2]
	add r11d, ebx
	add r11d, 4238353408
	jmp .Le388a
.Le387d:
	cmp r11w, 127
	ja .Le388a
	lea r11, [r10 + 1]
	jmp .Le38b2
.Le388a:
	cmp r11d, 65536
	mov ebx, 2
	sbb rbx, 0
	cmp r11d, 2048
	mov r11d, 0
	cmovae r11, rbx
	add r11, r10
	add r11, 2
.Le38b2:
	test ecx, ecx
	js .Le3824
	cmp r11, rcx
	jbe .Le3824
.Le38c3:
	movsxd r9, dword ptr [rax + 8]
	sub r9, r10
	cmp byte ptr [rax], 0
	jne .Le3906
	test r9, r9
	jle .Le3906
	mov cl, byte ptr [rax + 4]
	shl cl, 4
	or cl, 32
	mov r10, qword ptr [rdi + 16]
	lea rdx, [r9 + 1]
.Le38e5:
	cmp r10, qword ptr [rdi + 8]
	jae .Le38f6
	mov r11, qword ptr [rdi]
	mov byte ptr [r11 + r10], cl
	mov r10, qword ptr [rdi + 16]
.Le38f6:
	inc r10
	mov qword ptr [rdi + 16], r10
	dec rdx
	cmp rdx, 1
	jg .Le38e5
.Le3906:
	test r8, r8
	je .Le3a1c
	xor ecx, ecx
	mov r10d, 1
.Le3917:
	lea r11, [rcx + 1]
	movzx ebx, word ptr [rsi + 2*rcx]
	cmp r11, r8
	je .Le395e
	lea edx, [rbx - 56320]
	cmp edx, 4294966272
	jb .Le395e
	movzx edx, word ptr [rsi + 2*rcx + 2]
	mov r14d, edx
	and r14d, 64512
	cmp r14d, 56320
	jne .Le3984
	shl ebx, 10
	add rcx, 2
	add ebx, edx
	add ebx, 4238353408
	mov r11, rcx
	jmp .Le3984
.Le395e:
	cmp bx, 127
	ja .Le3984
	mov rcx, qword ptr [rdi + 16]
	cmp rcx, qword ptr [rdi + 8]
	jae .Le3978
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], bl
	mov rcx, qword ptr [rdi + 16]
.Le3978:
	inc rcx
	mov qword ptr [rdi + 16], rcx
	jmp .Le3a10
.Le3984:
	cmp ebx, 65536
	mov edx, 3
	sbb edx, 0
	cmp ebx, 2048
	cmovb edx, r10d
	mov r14, qword ptr [rdi + 16]
	cmp r14, qword ptr [rdi + 8]
	jae .Le39cb
	mov r15d, 32640
	mov ecx, edx
	shr r15d, cl
	lea ecx, [rdx + rdx]
	lea ecx, [rcx + 2*rcx]
	mov r12d, ebx
	shr r12d, cl
	or r12d, r15d
	mov rcx, qword ptr [rdi]
	mov byte ptr [rcx + r14], r12b
	mov r14, qword ptr [rdi + 16]
.Le39cb:
	inc r14
	mov qword ptr [rdi + 16], r14
	mov r15d, edx
	inc r15d
	lea ecx, [rdx + 2*rdx]
	lea ecx, [2*rcx - 6]
.Le39e2:
	cmp r14, qword ptr [rdi + 8]
	jae .Le39fd
	mov edx, ebx
	shr edx, cl
	and dl, 63
	or dl, -128
	mov r12, qword ptr [rdi]
	mov byte ptr [r12 + r14], dl
	mov r14, qword ptr [rdi + 16]
.Le39fd:
	inc r14
	mov qword ptr [rdi + 16], r14
	dec r15d
	add ecx, -6
	cmp r15d, 1
	ja .Le39e2
.Le3a10:
	mov rcx, r11
	cmp r11, r8
	jb .Le3917
.Le3a1c:
	cmp byte ptr [rax], 0
	je .Le3a4e
	test r9, r9
	jle .Le3a4e
	mov rax, qword ptr [rdi + 16]
	inc r9
.Le3a2d:
	cmp rax, qword ptr [rdi + 8]
	jae .Le3a3e
	mov rcx, qword ptr [rdi]
	mov byte ptr [rcx + rax], 32
	mov rax, qword ptr [rdi + 16]
.Le3a3e:
	inc rax
	mov qword ptr [rdi + 16], rax
	dec r9
	cmp r9, 1
	jg .Le3a2d
.Le3a4e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size write_wide_argument_to_narrow, . - write_wide_argument_to_narrow
.endif

// Copies narrow text into the output with width padding.
.ifndef FROM_C_write_padded_text_narrow
	.section .text.write_padded_text_narrow,"ax",@progbits
	.globl write_padded_text_narrow
	.type write_padded_text_narrow,@function
write_padded_text_narrow:
	push rbp
	mov rbp, rsp
	movsxd rax, dword ptr [rcx + 8]
	sub rax, rdx
	cmp byte ptr [rcx], 0
	jne .Le3aa1
	test rax, rax
	jle .Le3aa1
	mov r8b, byte ptr [rcx + 4]
	shl r8b, 4
	or r8b, 32
	mov r10, qword ptr [rdi + 16]
	lea r9, [rax + 1]
.Le3a80:
	cmp r10, qword ptr [rdi + 8]
	jae .Le3a91
	mov r11, qword ptr [rdi]
	mov byte ptr [r11 + r10], r8b
	mov r10, qword ptr [rdi + 16]
.Le3a91:
	inc r10
	mov qword ptr [rdi + 16], r10
	dec r9
	cmp r9, 1
	jg .Le3a80
.Le3aa1:
	test rdx, rdx
	je .Le3ad1
	mov r8, qword ptr [rdi + 16]
	xor r9d, r9d
.Le3aad:
	cmp r8, qword ptr [rdi + 8]
	jae .Le3ac2
	mov r10b, byte ptr [rsi + r9]
	mov r11, qword ptr [rdi]
	mov byte ptr [r11 + r8], r10b
	mov r8, qword ptr [rdi + 16]
.Le3ac2:
	inc r9
	inc r8
	mov qword ptr [rdi + 16], r8
	cmp rdx, r9
	jne .Le3aad
.Le3ad1:
	cmp byte ptr [rcx], 0
	je .Le3b03
	test rax, rax
	jle .Le3b03
	mov rcx, qword ptr [rdi + 16]
	inc rax
.Le3ae2:
	cmp rcx, qword ptr [rdi + 8]
	jae .Le3af3
	mov rdx, qword ptr [rdi]
	mov byte ptr [rdx + rcx], 32
	mov rcx, qword ptr [rdi + 16]
.Le3af3:
	inc rcx
	mov qword ptr [rdi + 16], rcx
	dec rax
	cmp rax, 1
	jg .Le3ae2
.Le3b03:
	pop rbp
	ret
	.size write_padded_text_narrow, . - write_padded_text_narrow
.endif

// Writes a narrow string argument, using a null marker and precision.
.ifndef FROM_C_write_string_argument_narrow
	.section .text.write_string_argument_narrow,"ax",@progbits
	.globl write_string_argument_narrow
	.type write_string_argument_narrow,@function
write_string_argument_narrow:
	push rbp
	mov rbp, rsp
	mov rcx, rdx
	mov rax, rsi
	lea rdx, [rip + aNull_0]
.Le3b16:
	mov rsi, rax
	mov rax, rdx
	test rsi, rsi
	je .Le3b16
	mov eax, dword ptr [rcx + 12]
	test eax, eax
	js .Le3b42
	xor edx, edx
	test rax, rax
	je .Le3b57
.Le3b2f:
	cmp byte ptr [rsi + rdx], 0
	je .Le3b57
	inc rdx
	cmp rax, rdx
	jne .Le3b2f
	mov rdx, rax
	jmp .Le3b57
.Le3b42:
	mov rax, -1
.Le3b49:
	lea rdx, [rax + 1]
	cmp byte ptr [rsi + rax + 1], 0
	mov rax, rdx
	jne .Le3b49
.Le3b57:
	pop rbp
	jmp write_padded_text_narrow
	.size write_string_argument_narrow, . - write_string_argument_narrow
.endif

// Formats a wide printf format string into a wide output buffer.
.ifndef FROM_C_format_printf_wide
	.section .text.format_printf_wide,"ax",@progbits
	.globl format_printf_wide
	.type format_printf_wide,@function
format_printf_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 904
	mov qword ptr [rbp - 112], rcx
	mov r14, rdi
	lea rax, [rbp - 64]
	mov qword ptr [rbp - 120], rdx
	mov qword ptr [rax], rdx
	lea rbx, [rbp - 48]
	mov qword ptr [rbp - 56], rdi
.Le3b8b:
	movzx ecx, word ptr [rsi]
	cmp ecx, 37
	je .Le3bbd
	test ecx, ecx
	je .Le43e9
	xor eax, eax
.Le3b9d:
	test cx, cx
	je .Le3d86
	movzx ecx, cx
	cmp ecx, 37
	je .Le3d86
	movzx ecx, word ptr [rsi + rax + 2]
	add rax, 2
	jmp .Le3b9d
.Le3bbd:
	mov qword ptr [rbp - 136], rsi
	lea rax, [rsi + 2]
	mov qword ptr [rbp - 48], rax
	mov rdi, rbx
	mov rsi, qword ptr [rbp - 120]
	lea rdx, [rbp - 64]
	call read_positional_index_wide
	xor r13d, r13d
	mov rax, qword ptr [rbp - 48]
	xor r12d, r12d
	xor edx, edx
	xor ebx, ebx
	xor r14d, r14d
.Le3bed:
	movzx ecx, word ptr [rax]
	cmp ecx, 42
	jle .Le3c09
	cmp ecx, 48
	je .Le3c20
	cmp ecx, 45
	je .Le3c17
	cmp ecx, 43
	jne .Le3c29
	mov r12b, 1
	jmp .Le3c23
.Le3c09:
	cmp ecx, 32
	je .Le3c1c
	cmp ecx, 35
	jne .Le3c29
	mov bl, 1
	jmp .Le3c23
.Le3c17:
	mov r13b, 1
	jmp .Le3c23
.Le3c1c:
	mov dl, 1
	jmp .Le3c23
.Le3c20:
	mov r14b, 1
.Le3c23:
	add rax, 2
	jmp .Le3bed
.Le3c29:
	mov dword ptr [rbp - 124], edx
	mov qword ptr [rbp - 48], rax
	lea rdi, [rbp - 48]
	mov rsi, qword ptr [rbp - 120]
	lea rdx, [rbp - 64]
	call read_width_or_precision_wide
	mov edx, eax
	mov rcx, qword ptr [rbp - 48]
	mov eax, 4294967295
	cmp word ptr [rcx], 46
	jne .Le3c71
	add rcx, 2
	mov qword ptr [rbp - 48], rcx
	lea rdi, [rbp - 48]
	mov rsi, qword ptr [rbp - 120]
	mov r15d, edx
	lea rdx, [rbp - 64]
	call read_width_or_precision_wide
	mov edx, r15d
.Le3c71:
	mov dword ptr [rbp - 128], eax
	mov r15d, edx
	neg r15d
	cmovs r15d, edx
	test edx, edx
	movzx r13d, r13b
	mov eax, 1
	cmovs r13d, eax
	lea rdi, [rbp - 48]
	call read_length_modifier_wide
	mov r8d, dword ptr [rbp - 128]
	mov byte ptr [rbp - 100], r13b
	mov byte ptr [rbp - 99], r12b
	mov r11d, dword ptr [rbp - 124]
	mov byte ptr [rbp - 98], r11b
	mov byte ptr [rbp - 97], bl
	mov byte ptr [rbp - 96], r14b
	lea rcx, [rbp - 95]
	mov word ptr [rcx], 0
	mov byte ptr [rcx + 2], 0
	mov dword ptr [rbp - 92], r15d
	mov dword ptr [rbp - 88], r8d
	mov dword ptr [rbp - 84], eax
	mov r9, qword ptr [rbp - 48]
	movzx edi, word ptr [r9]
	test edi, edi
	je .Le43e9
	mov r10d, r15d
	add r9, 2
	mov qword ptr [rbp - 48], r9
	cmp edi, 82
	jle .Le3dd6
	lea ecx, [rdi - 83]
	cmp ecx, 37
	ja .Le41b5
	lea rdx, [rip + jpt_E3D07]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rcx + 8]
	mov qword ptr [rbp - 64], rdx
	mov rsi, qword ptr [rcx]
	cmp eax, 2
	je .Le420b
	cmp eax, 3
	je .Le3d43
	cmp eax, 5
	je .Le3d43
	mov rax, qword ptr [rbp - 112]
	and eax, 4
	shr eax, 2
	cmp edi, 83
	sete cl
	cmp al, cl
	je .Le420b
.Le3d43:
	test rsi, rsi
	mov r14, qword ptr [rbp - 56]
	lea rbx, [rbp - 48]
	je .Le42f9
	test r8d, r8d
	js .Le437a
	je .Le4395
	mov eax, r8d
	xor edx, edx
.Le3d68:
	cmp word ptr [rsi + 2*rdx], 0
	je .Le439c
	inc rdx
	cmp rax, rdx
	jne .Le3d68
	mov r15, r9
	mov rdx, rax
	jmp .Le439f
.Le3d86:
	lea rcx, [rsi + rax]
	mov qword ptr [rbp - 48], rcx
	test rax, rax
	je .Le3b8b
	sar rax
	mov r10, qword ptr [r14 + 8]
	mov rdx, qword ptr [r14 + 16]
	lea rdi, [rdx + rdx]
	add rdi, qword ptr [r14]
	xor r8d, r8d
.Le3dac:
	lea r9, [rdx + r8]
	cmp r9, r10
	jae .Le3dbf
	movzx r9d, word ptr [rsi + 2*r8]
	mov word ptr [rdi + 2*r8], r9w
.Le3dbf:
	inc r8
	cmp rax, r8
	jne .Le3dac
	add rdx, r8
	mov qword ptr [r14 + 16], rdx
	mov rsi, rcx
	jmp .Le3b8b
.Le3dd6:
	cmp edi, 68
	jg .Le3e87
	cmp edi, 37
	je .Le418e
	cmp edi, 65
	je .Le3e93
	cmp edi, 67
	jne .Le41b5
	mov r15, r9
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rcx + 8]
	mov qword ptr [rbp - 64], rdx
	mov rcx, qword ptr [rcx]
	mov word ptr [rbp - 80], cx
	mov byte ptr [rbp - 68], cl
	mov byte ptr [rbp - 944], r13b
	mov dword ptr [rbp - 943], 0
	mov dword ptr [rbp - 936], r10d
	mov dword ptr [rbp - 932], 4294967295
	mov dword ptr [rbp - 928], eax
	cmp eax, 2
	je .Le4217
	cmp eax, 3
	je .Le3e66
	cmp eax, 5
	je .Le3e66
	mov rax, qword ptr [rbp - 112]
	and eax, 4
	shr eax, 2
	cmp edi, 67
	sete cl
	cmp al, cl
	je .Le4217
.Le3e66:
	mov edx, 1
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	lea rsi, [rbp - 80]
	lea rcx, [rbp - 944]
	call write_padded_text_wide
	jmp .Le4233
.Le3e87:
	lea eax, [rdi - 69]
	cmp eax, 3
	jae .Le41b5
.Le3e93:
	mov rax, qword ptr [rbp - 64]
	lea rcx, [rax + 8]
	mov qword ptr [rbp - 64], rcx
	mov dword ptr [rbp - 72], 0
	mov qword ptr [rbp - 80], 37
	test r13b, r13b
	je .Le3ebe
	mov byte ptr [rbp - 79], 45
	mov ecx, 2
	jmp .Le3ec3
.Le3ebe:
	mov ecx, 1
.Le3ec3:
	test r12b, r12b
	je .Le3ed0
	mov byte ptr [rbp + rcx - 80], 43
	inc rcx
.Le3ed0:
	test r11b, r11b
	je .Le3edd
	mov byte ptr [rbp + rcx - 80], 32
	inc rcx
.Le3edd:
	test bl, bl
	je .Le3ee9
	mov byte ptr [rbp + rcx - 80], 35
	inc rcx
.Le3ee9:
	lea rbx, [rbp - 48]
	mov r15, r9
	test r14b, r14b
	je .Le3efd
	mov byte ptr [rbp + rcx - 80], 48
	inc rcx
.Le3efd:
	mov r14, qword ptr [rbp - 56]
	mov byte ptr [rbp + rcx - 78], 42
	mov word ptr [rbp + rcx - 80], 11818
	mov r12, rdi
	mov byte ptr [rbp + rcx - 77], dil
	mov byte ptr [rbp + rcx - 76], 0
	mov ecx, 400
	cmp r10d, ecx
	cmovge r10d, ecx
	movsd xmm0, qword ptr [rax]
	mov eax, 340
	cmp r8d, eax
	cmovge r8d, eax
	mov esi, 800
	lea rdi, [rbp - 944]
	lea rdx, [rbp - 80]
	mov ecx, r10d
	mov al, 1
	call measure_text_length_import
	mov dword ptr [rbp - 68], eax
	test eax, eax
	js .Le43ab
	cmp eax, 799
	jb .Le3f75
	mov dword ptr [rbp - 68], 798
	mov byte ptr [rbp - 146], 0
	mov eax, 798
.Le3f75:
	test byte ptr [rbp - 112], 16
	je .Le3f9c
	and r12b, -33
	cmp r12b, 65
	je .Le3f9c
	lea rdi, [rbp - 944]
	lea rsi, [rbp - 68]
	lea rdx, [rbp - 100]
	call apply_alternate_float_form
	mov eax, dword ptr [rbp - 68]
.Le3f9c:
	movsxd rdx, eax
	mov rdi, r14
	lea rsi, [rbp - 944]
	call append_utf8_as_wide
	jmp .Le43ab
	mov rdx, qword ptr [rbp - 64]
	lea rcx, [rdx + 8]
	mov qword ptr [rbp - 64], rcx
	cmp eax, 1
	je .Le423c
	xor ecx, ecx
	cmp eax, 4
	je .Le4241
	cmp eax, 2
	sete cl
	shl ecx, 4
	or rcx, 32
	jmp .Le4241
	mov rdx, qword ptr [rbp - 64]
	lea rcx, [rdx + 8]
	mov qword ptr [rbp - 64], rcx
	mov r15, r9
	cmp eax, 1
	je .Le42a8
	xor ecx, ecx
	cmp eax, 4
	je .Le42ad
	cmp eax, 2
	sete cl
	shl ecx, 4
	or rcx, 32
	jmp .Le42ad
	lea rcx, [rip + c_runtime_byte_3c00b0]
	cmp byte ptr [rcx], 0
	mov rbx, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 56]
	je .Le43ca
	mov rdi, qword ptr [rbx]
	test rdi, rdi
	je .Le43ca
	mov rcx, qword ptr [r14 + 16]
	mov qword ptr [rbp - 944], rcx
	mov r15, r9
	cmp eax, 1
	je .Le43b6
	mov edx, 8
	cmp eax, 4
	je .Le43bb
	xor ecx, ecx
	cmp eax, 2
	setne cl
	lea rdx, [2*rcx + 2]
	jmp .Le43bb
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rcx + 8]
	mov qword ptr [rbp - 64], rdx
	mov rsi, qword ptr [rcx]
	mov byte ptr [rbp - 944], r13b
	mov dword ptr [rbp - 943], 0
	mov dword ptr [rbp - 936], r10d
	mov dword ptr [rbp - 932], 16
	mov dword ptr [rbp - 928], eax
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	lea rdx, [rip + data_15b0c2]
	mov ecx, 16
	mov r8d, 1
	mov rbx, r9
	lea r9, [rbp - 944]
	call format_integer_wide
	jmp .Le42f1
	mov rdx, qword ptr [rbp - 64]
	lea rcx, [rdx + 8]
	mov qword ptr [rbp - 64], rcx
	mov r15, r9
	cmp eax, 1
	je .Le4320
	xor ecx, ecx
	cmp eax, 4
	je .Le4325
	cmp eax, 2
	sete cl
	shl ecx, 4
	or rcx, 32
	jmp .Le4325
	mov rdx, qword ptr [rbp - 64]
	lea rcx, [rdx + 8]
	mov qword ptr [rbp - 64], rcx
	mov r15, r9
	cmp eax, 1
	je .Le4347
	xor ecx, ecx
	cmp eax, 4
	je .Le434c
	cmp eax, 2
	sete cl
	shl ecx, 4
	or rcx, 32
	jmp .Le434c
	mov rcx, qword ptr [rbp - 64]
	lea rdx, [rcx + 8]
	mov qword ptr [rbp - 64], rdx
	mov rcx, qword ptr [rcx]
	test rcx, rcx
	je .Le42dc
	mov rsi, qword ptr [rcx + 8]
	test rsi, rsi
	je .Le42dc
	mov r15, r9
	cmp eax, 5
	mov r14, qword ptr [rbp - 56]
	lea rbx, [rbp - 48]
	je .Le4184
	cmp eax, 3
	jne .Le43d8
.Le4184:
	movzx edx, word ptr [rcx]
	shr edx
	jmp .Le439f
.Le418e:
	mov r14, qword ptr [rbp - 56]
	mov rax, qword ptr [r14 + 16]
	cmp rax, qword ptr [r14 + 8]
	lea rbx, [rbp - 48]
	jae .Le41a9
	mov rcx, qword ptr [r14]
	mov word ptr [rcx + 2*rax], 37
.Le41a9:
	inc rax
	mov qword ptr [r14 + 16], rax
	jmp .Le43ae
.Le41b5:
	mov rax, r9
	mov r10, qword ptr [rbp - 136]
	sub rax, r10
	je .Le4314
	sar rax
	mov r14, qword ptr [rbp - 56]
	mov rdx, qword ptr [r14 + 8]
	mov rcx, qword ptr [r14 + 16]
	lea rsi, [rcx + rcx]
	add rsi, qword ptr [r14]
	xor edi, edi
	lea rbx, [rbp - 48]
.Le41e4:
	lea r8, [rcx + rdi]
	cmp r8, rdx
	jae .Le41f7
	movzx r8d, word ptr [r10 + 2*rdi]
	mov word ptr [rsi + 2*rdi], r8w
.Le41f7:
	inc rdi
	cmp rax, rdi
	jne .Le41e4
	add rcx, rdi
	mov qword ptr [r14 + 16], rcx
	jmp .Le43ae
.Le420b:
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	jmp .Le42e5
.Le4217:
	mov edx, 1
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	lea rsi, [rbp - 68]
	lea rcx, [rbp - 944]
	call write_utf8_argument_to_wide
.Le4233:
	lea rbx, [rbp - 48]
	jmp .Le43ab
.Le423c:
	mov ecx, 56
.Le4241:
	mov r14, qword ptr [rbp - 56]
	lea rbx, [rbp - 48]
	mov r13, r9
	mov rax, qword ptr [rdx]
	shl rax, cl
	sar rax, cl
	mov rsi, rax
	neg rsi
	cmovs rsi, rax
	lea rdx, [rip + text_165f38]
	test rax, rax
	js .Le428c
	lea rdx, [rip + text_158c61]
	test r12b, r12b
	jne .Le428c
	test r11b, r11b
	lea rdx, [rip + text_1583d9]
	lea rax, [rip + data_15b0c2]
	cmove rdx, rax
.Le428c:
	mov rdi, r14
	mov ecx, 10
	xor r8d, r8d
	lea r9, [rbp - 100]
	call format_integer_wide
	mov r9, r13
	jmp .Le43ae
.Le42a8:
	mov ecx, 56
.Le42ad:
	mov r14, qword ptr [rbp - 56]
	lea rbx, [rbp - 48]
	mov rsi, qword ptr [rdx]
	shl rsi, cl
	shr rsi, cl
	xor r8d, r8d
	cmp edi, 88
	sete r8b
	mov rdi, r14
	lea rdx, [rip + data_15b0c2]
	mov ecx, 16
	jmp .Le436f
.Le42dc:
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	xor esi, esi
.Le42e5:
	lea rdx, [rbp - 100]
	mov rbx, r9
	call write_string_argument_wide
.Le42f1:
	mov r9, rbx
	jmp .Le43d2
.Le42f9:
	mov rdi, r14
	lea rsi, [rip + aNull_0]
	lea rdx, [rbp - 100]
	mov r15, r9
	call write_string_argument_wide
	jmp .Le43ab
.Le4314:
	mov r9, r10
	mov r14, qword ptr [rbp - 56]
	jmp .Le43d2
.Le4320:
	mov ecx, 56
.Le4325:
	mov r14, qword ptr [rbp - 56]
	lea rbx, [rbp - 48]
	mov rsi, qword ptr [rdx]
	shl rsi, cl
	shr rsi, cl
	mov rdi, r14
	lea rdx, [rip + data_15b0c2]
	mov ecx, 10
	jmp .Le436c
.Le4347:
	mov ecx, 56
.Le434c:
	mov r14, qword ptr [rbp - 56]
	lea rbx, [rbp - 48]
	mov rsi, qword ptr [rdx]
	shl rsi, cl
	shr rsi, cl
	mov rdi, r14
	lea rdx, [rip + data_15b0c2]
	mov ecx, 8
.Le436c:
	xor r8d, r8d
.Le436f:
	lea r9, [rbp - 100]
	call format_integer_wide
	jmp .Le43ab
.Le437a:
	mov r15, r9
	mov rax, -1
.Le4384:
	lea rdx, [rax + 1]
	cmp word ptr [rsi + 2*rax + 2], 0
	mov rax, rdx
	jne .Le4384
	jmp .Le439f
.Le4395:
	mov r15, r9
	xor edx, edx
	jmp .Le439f
.Le439c:
	mov r15, r9
.Le439f:
	mov rdi, r14
	lea rcx, [rbp - 100]
	call write_padded_text_wide
.Le43ab:
	mov r9, r15
.Le43ae:
	mov rsi, r9
	jmp .Le3b8b
.Le43b6:
	mov edx, 1
.Le43bb:
	lea rsi, [rbp - 944]
	call memcpy_import
	mov r9, r15
.Le43ca:
	add rbx, 8
	mov qword ptr [rbp - 64], rbx
.Le43d2:
	lea rbx, [rbp - 48]
	jmp .Le43ae
.Le43d8:
	movzx edx, word ptr [rcx]
	mov rdi, r14
	lea rcx, [rbp - 100]
	call write_utf8_argument_to_wide
	jmp .Le43ab
.Le43e9:
	add rsp, 904
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size format_printf_wide, . - format_printf_wide
.endif

// Writes an integer with flags, width and precision into wide output.
.ifndef FROM_C_format_integer_wide
	.section .text.format_integer_wide,"ax",@progbits
	.globl format_integer_wide
	.type format_integer_wide,@function
format_integer_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, r9
	mov rbx, rdi
	mov r12b, byte ptr [rdx]
	mov byte ptr [rbp - 43], r12b
	mov word ptr [rbp - 42], 0
	mov r13d, dword ptr [r9 + 12]
	lea rax, [rip + a0123456789abcd_0]
	lea r9, [rip + a0123456789abcd]
	test r8d, r8d
	cmovne r9, rax
	test rsi, rsi
	jne .Le4447
	test r13d, r13d
	jne .Le4447
	xor r15d, r15d
	jmp .Le446c
.Le4447:
	mov r10d, ecx
	xor r15d, r15d
	mov rdi, rsi
.Le4450:
	mov rax, rdi
	xor edx, edx
	div r10
	mov dl, byte ptr [r9 + rdx]
	mov byte ptr [rbp + r15 - 80], dl
	inc r15
	cmp rdi, r10
	mov rdi, rax
	jae .Le4450
.Le446c:
	mov al, byte ptr [r14 + 3]
	test rsi, rsi
	je .Le4497
	cmp ecx, 16
	jne .Le4497
	test al, al
	je .Le4497
	mov byte ptr [rbp - 43], 48
	xor r8b, 1
	shl r8b, 5
	or r8b, 88
	mov byte ptr [rbp - 42], r8b
	mov r12b, 48
	jmp .Le44b9
.Le4497:
	test rsi, rsi
	je .Le44b9
	cmp ecx, 8
	jne .Le44b9
	test al, al
	je .Le44b9
	cmp r13d, r15d
	jg .Le44b9
	mov eax, r15d
	lea ecx, [r15 + 1]
	mov byte ptr [rbp + rax - 80], 48
	mov r15d, ecx
.Le44b9:
	lea rdi, [rbp - 43]
	call strlen
	xor ecx, ecx
	mov esi, r13d
	sub esi, r15d
	cmovle esi, ecx
	add eax, r15d
	cmp byte ptr [r14 + 4], 0
	mov dl, byte ptr [r14]
	mov ecx, dword ptr [r14 + 8]
	je .Le44f4
	test dl, dl
	jne .Le44f4
	test r13d, r13d
	jns .Le44f4
	mov edi, ecx
	sub edi, eax
	cmovg esi, edi
	add eax, esi
	sub ecx, eax
	jmp .Le44fc
.Le44f4:
	add eax, esi
	sub ecx, eax
	test dl, dl
	jne .Le452c
.Le44fc:
	test ecx, ecx
	jle .Le452c
	mov eax, ecx
	mov rdi, qword ptr [rbx]
	mov r9, qword ptr [rbx + 8]
	mov r8, qword ptr [rbx + 16]
	inc rax
.Le4510:
	cmp r8, r9
	jae .Le451c
	mov word ptr [rdi + 2*r8], 32
.Le451c:
	inc r8
	dec rax
	cmp rax, 1
	jg .Le4510
	mov qword ptr [rbx + 16], r8
.Le452c:
	test r12b, r12b
	je .Le4560
	mov rax, qword ptr [rbx]
	mov r8, qword ptr [rbx + 8]
	mov rdi, qword ptr [rbx + 16]
	lea r9, [rbp - 42]
.Le4540:
	cmp rdi, r8
	jae .Le454e
	movzx r10d, r12b
	mov word ptr [rax + 2*rdi], r10w
.Le454e:
	inc rdi
	mov r12b, byte ptr [r9]
	inc r9
	test r12b, r12b
	jne .Le4540
	mov qword ptr [rbx + 16], rdi
.Le4560:
	test esi, esi
	jle .Le458f
	mov eax, esi
	mov rsi, qword ptr [rbx]
	mov r8, qword ptr [rbx + 8]
	mov rdi, qword ptr [rbx + 16]
	inc rax
.Le4574:
	cmp rdi, r8
	jae .Le457f
	mov word ptr [rsi + 2*rdi], 48
.Le457f:
	inc rdi
	dec rax
	cmp rax, 1
	jg .Le4574
	mov qword ptr [rbx + 16], rdi
.Le458f:
	test r15d, r15d
	je .Le45ca
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rbx + 8]
	mov rsi, qword ptr [rbx + 16]
	movsxd r8, r15d
	dec r8
.Le45a5:
	cmp rsi, rdi
	jae .Le45b5
	movzx r9d, byte ptr [rbp + r8 - 80]
	mov word ptr [rax + 2*rsi], r9w
.Le45b5:
	inc rsi
	mov r9, r8
	dec r9
	test r8d, r8d
	mov r8, r9
	jne .Le45a5
	mov qword ptr [rbx + 16], rsi
.Le45ca:
	test dl, dl
	je .Le45fd
	test ecx, ecx
	jle .Le45fd
	mov eax, ecx
	mov rcx, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 8]
	mov rdx, qword ptr [rbx + 16]
	inc rax
.Le45e2:
	cmp rdx, rsi
	jae .Le45ed
	mov word ptr [rcx + 2*rdx], 32
.Le45ed:
	inc rdx
	dec rax
	cmp rax, 1
	jg .Le45e2
	mov qword ptr [rbx + 16], rdx
.Le45fd:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size format_integer_wide, . - format_integer_wide
.endif

// Copies text into wide output with width padding.
.ifndef FROM_C_write_padded_text_wide
	.section .text.write_padded_text_wide,"ax",@progbits
	.globl write_padded_text_wide
	.type write_padded_text_wide,@function
write_padded_text_wide:
	push rbp
	mov rbp, rsp
	push rbx
	movsxd rax, dword ptr [rcx + 8]
	sub rax, rdx
	mov r8b, byte ptr [rcx]
	test r8b, r8b
	jne .Le4658
	test rax, rax
	jle .Le4658
	movzx ecx, byte ptr [rcx + 4]
	shl ecx, 4
	or ecx, 32
	mov r9, qword ptr [rdi]
	mov r11, qword ptr [rdi + 8]
	mov r10, qword ptr [rdi + 16]
	lea rbx, [rax + 1]
.Le463e:
	cmp r10, r11
	jae .Le4648
	mov word ptr [r9 + 2*r10], cx
.Le4648:
	inc r10
	dec rbx
	cmp rbx, 1
	jg .Le463e
	mov qword ptr [rdi + 16], r10
.Le4658:
	test rdx, rdx
	je .Le4691
	mov r9, qword ptr [rdi + 8]
	mov rcx, qword ptr [rdi + 16]
	lea r10, [rcx + rcx]
	add r10, qword ptr [rdi]
	xor r11d, r11d
.Le466f:
	lea rbx, [rcx + r11]
	cmp rbx, r9
	jae .Le4682
	movzx ebx, word ptr [rsi + 2*r11]
	mov word ptr [r10 + 2*r11], bx
.Le4682:
	inc r11
	cmp rdx, r11
	jne .Le466f
	add rcx, r11
	mov qword ptr [rdi + 16], rcx
.Le4691:
	test r8b, r8b
	je .Le46c4
	test rax, rax
	jle .Le46c4
	mov rcx, qword ptr [rdi]
	mov rsi, qword ptr [rdi + 8]
	mov rdx, qword ptr [rdi + 16]
	inc rax
.Le46a9:
	cmp rdx, rsi
	jae .Le46b4
	mov word ptr [rcx + 2*rdx], 32
.Le46b4:
	inc rdx
	dec rax
	cmp rax, 1
	jg .Le46a9
	mov qword ptr [rdi + 16], rdx
.Le46c4:
	pop rbx
	pop rbp
	ret
	.size write_padded_text_wide, . - write_padded_text_wide
.endif

// Writes a UTF-8 string as wide text with precision and padding.
.ifndef FROM_C_write_utf8_argument_to_wide
	.section .text.write_utf8_argument_to_wide,"ax",@progbits
	.globl write_utf8_argument_to_wide
	.type write_utf8_argument_to_wide,@function
write_utf8_argument_to_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rsi
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 48], 0
	test rdx, rdx
	mov qword ptr [rbp - 56], rcx
	je .Le4724
	mov r13, rdx
	mov ebx, dword ptr [rcx + 12]
	lea rdx, [rbp - 48]
	mov rdi, r15
	mov rsi, r13
	call decode_utf8_character
	cmp eax, 65536
	mov eax, 1
	sbb rax, -1
	test ebx, ebx
	js .Le47f5
	cmp rax, rbx
	jbe .Le47f5
.Le4724:
	xor r14d, r14d
	xor r12d, r12d
.Le472a:
	mov rax, qword ptr [rbp - 56]
	movsxd r13, dword ptr [rax + 8]
	sub r13, r14
	mov r14, rax
	cmp byte ptr [rax], 0
	mov rbx, qword ptr [rbp - 64]
	jne .Le4779
	test r13, r13
	jle .Le4779
	movzx eax, byte ptr [r14 + 4]
	shl eax, 4
	or eax, 32
	mov rcx, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 8]
	mov rdx, qword ptr [rbx + 16]
	lea rdi, [r13 + 1]
.Le4760:
	cmp rdx, rsi
	jae .Le4769
	mov word ptr [rcx + 2*rdx], ax
.Le4769:
	inc rdx
	dec rdi
	cmp rdi, 1
	jg .Le4760
	mov qword ptr [rbx + 16], rdx
.Le4779:
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r12
	call append_utf8_as_wide
	cmp byte ptr [r14], 0
	je .Le47bb
	test r13, r13
	jle .Le47bb
	mov rax, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 8]
	mov rcx, qword ptr [rbx + 16]
	inc r13
.Le47a0:
	cmp rcx, rdx
	jae .Le47ab
	mov word ptr [rax + 2*rcx], 32
.Le47ab:
	inc rcx
	dec r13
	cmp r13, 1
	jg .Le47a0
	mov qword ptr [rbx + 16], rcx
.Le47bb:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le47ca:
	lea rdx, [rbp - 48]
	mov rdi, r15
	mov rsi, r13
	call decode_utf8_character
	cmp eax, 65536
	mov rax, r14
	sbb rax, -1
	inc rax
	test ebx, ebx
	js .Le47f5
	cmp rax, rbx
	ja .Le472a
.Le47f5:
	mov r14, rax
	mov r12, qword ptr [rbp - 48]
	cmp r12, r13
	jb .Le47ca
	jmp .Le472a
	.size write_utf8_argument_to_wide, . - write_utf8_argument_to_wide
.endif

// Writes a narrow string argument into wide output, with a null marker.
.ifndef FROM_C_write_string_argument_wide
	.section .text.write_string_argument_wide,"ax",@progbits
	.globl write_string_argument_wide
	.type write_string_argument_wide,@function
write_string_argument_wide:
	push rbp
	mov rbp, rsp
	mov rcx, rdx
	mov rax, rsi
	lea rdx, [rip + aNull_0]
.Le4817:
	mov rsi, rax
	mov rax, rdx
	test rsi, rsi
	je .Le4817
	mov eax, dword ptr [rcx + 12]
	test eax, eax
	js .Le4843
	xor edx, edx
	test rax, rax
	je .Le4858
.Le4830:
	cmp byte ptr [rsi + rdx], 0
	je .Le4858
	inc rdx
	cmp rax, rdx
	jne .Le4830
	mov rdx, rax
	jmp .Le4858
.Le4843:
	mov rax, -1
.Le484a:
	lea rdx, [rax + 1]
	cmp byte ptr [rsi + rax + 1], 0
	mov rax, rdx
	jne .Le484a
.Le4858:
	pop rbp
	jmp write_utf8_argument_to_wide
	.size write_string_argument_wide, . - write_string_argument_wide
.endif

// Runs the narrow formatter on a sized buffer and terminates it.
.ifndef FROM_C_format_into_narrow_buffer
	.section .text.format_into_narrow_buffer,"ax",@progbits
	.globl format_into_narrow_buffer
	.type format_into_narrow_buffer,@function
format_into_narrow_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test rcx, rcx
	je .Le4885
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	test rsi, rsi
	jne .Le48a1
	test rbx, rbx
	je .Le48a1
.Le4885:
	mov edi, 22
	call set_errno_value
	mov eax, 4294967295
.Le4894:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le48a1:
	lea r12, [rbp - 56]
	mov qword ptr [r12], r15
	mov qword ptr [r12 + 8], rbx
	mov qword ptr [r12 + 16], 0
	mov rdi, r12
	mov rsi, rcx
	mov rdx, r8
	mov rcx, r14
	call format_printf_narrow
	mov rcx, qword ptr [r12 + 16]
	mov eax, 4294967295
	cmp rcx, 2147483647
	ja .Le4894
	test r15, r15
	je .Le48f0
	cmp rcx, rbx
	jae .Le48f4
	mov byte ptr [r15 + rcx], 0
	and r14d, 2
	jmp .Le490b
.Le48f0:
	mov eax, ecx
	jmp .Le4894
.Le48f4:
	and r14, 2
	je .Le490b
	test rbx, rbx
	je .Le490b
	mov byte ptr [r15 + rbx - 1], 0
	mov r14d, 1
.Le490b:
	cmp rcx, rbx
	cmovbe eax, ecx
	test r14, r14
	cmovne eax, ecx
	jmp .Le4894
	.size format_into_narrow_buffer, . - format_into_narrow_buffer
.endif

// Runs the wide formatter on a sized buffer and terminates it.
.ifndef FROM_C_format_into_wide_buffer
	.section .text.format_into_wide_buffer,"ax",@progbits
	.globl format_into_wide_buffer
	.type format_into_wide_buffer,@function
format_into_wide_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test rcx, rcx
	je .Le4943
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	test rsi, rsi
	jne .Le495f
	test rbx, rbx
	je .Le495f
.Le4943:
	mov edi, 22
	call set_errno_value
	mov eax, 4294967295
.Le4952:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le495f:
	lea r12, [rbp - 56]
	mov qword ptr [r12], r15
	mov qword ptr [r12 + 8], rbx
	mov qword ptr [r12 + 16], 0
	mov rdi, r12
	mov rsi, rcx
	mov rdx, r8
	mov rcx, r14
	call format_printf_wide
	mov rcx, qword ptr [r12 + 16]
	mov eax, 4294967295
	cmp rcx, 2147483647
	ja .Le4952
	test r15, r15
	je .Le49b0
	cmp rcx, rbx
	jae .Le49b4
	mov word ptr [r15 + 2*rcx], 0
	and r14d, 2
	jmp .Le49cd
.Le49b0:
	mov eax, ecx
	jmp .Le4952
.Le49b4:
	and r14, 2
	je .Le49cd
	test rbx, rbx
	je .Le49cd
	mov word ptr [r15 + 2*rbx - 2], 0
	mov r14d, 1
.Le49cd:
	cmp rcx, rbx
	cmovbe eax, ecx
	test r14, r14
	cmovne eax, ecx
	jmp .Le4952
	.size format_into_wide_buffer, . - format_into_wide_buffer
.endif

// Formats with a count limit and reports range errors, narrow.
.ifndef FROM_C_format_into_checked_narrow_buffer
	.section .text.format_into_checked_narrow_buffer,"ax",@progbits
	.globl format_into_checked_narrow_buffer
	.type format_into_checked_narrow_buffer,@function
format_into_checked_narrow_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test rdx, rdx
	je .Le4a41
	mov rbx, rsi
	test rsi, rsi
	je .Le4a41
	test r8, r8
	je .Le4a41
	mov r14, rcx
	mov r15, rdx
	mov rcx, rdi
	lea r12, [rbp - 56]
	mov qword ptr [r12], rbx
	mov qword ptr [r12 + 8], rdx
	mov qword ptr [r12 + 16], 0
	mov rdi, r12
	mov rsi, r8
	mov rdx, r9
	call format_printf_narrow
	mov rax, qword ptr [r12 + 16]
	cmp rax, r15
	jae .Le4a5d
	cmp rax, r14
	ja .Le4a5d
	mov byte ptr [rbx + rax], 0
	jmp .Le4a50
.Le4a41:
	mov edi, 22
.Le4a46:
	call set_errno_value
.Le4a4b:
	mov eax, 4294967295
.Le4a50:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le4a5d:
	cmp r14, -1
	je .Le4a72
	cmp r14, r15
	jb .Le4a72
	mov byte ptr [rbx], 0
	mov edi, 34
	jmp .Le4a46
.Le4a72:
	lea rax, [r15 - 1]
	cmp r14, r15
	cmovb rax, r14
	mov byte ptr [rbx + rax], 0
	jmp .Le4a4b
	.size format_into_checked_narrow_buffer, . - format_into_checked_narrow_buffer
.endif

// Formats with a count limit and reports range errors, wide.
.ifndef FROM_C_format_into_checked_wide_buffer
	.section .text.format_into_checked_wide_buffer,"ax",@progbits
	.globl format_into_checked_wide_buffer
	.type format_into_checked_wide_buffer,@function
format_into_checked_wide_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	test rdx, rdx
	je .Le4ae8
	mov rbx, rsi
	test rsi, rsi
	je .Le4ae8
	test r8, r8
	je .Le4ae8
	mov r14, rcx
	mov r15, rdx
	mov rcx, rdi
	lea r12, [rbp - 56]
	mov qword ptr [r12], rbx
	mov qword ptr [r12 + 8], rdx
	mov qword ptr [r12 + 16], 0
	mov rdi, r12
	mov rsi, r8
	mov rdx, r9
	call format_printf_wide
	mov rax, qword ptr [r12 + 16]
	cmp rax, r15
	jae .Le4b04
	cmp rax, r14
	ja .Le4b04
	mov word ptr [rbx + 2*rax], 0
	jmp .Le4af7
.Le4ae8:
	mov edi, 22
.Le4aed:
	call set_errno_value
.Le4af2:
	mov eax, 4294967295
.Le4af7:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le4b04:
	cmp r14, -1
	je .Le4b1b
	cmp r14, r15
	jb .Le4b1b
	mov word ptr [rbx], 0
	mov edi, 34
	jmp .Le4aed
.Le4b1b:
	lea rax, [r15 - 1]
	cmp r14, r15
	cmovb rax, r14
	mov word ptr [rbx + 2*rax], 0
	jmp .Le4af2
	.size format_into_checked_wide_buffer, . - format_into_checked_wide_buffer
.endif

// Reads values from narrow text by a scanf format.
.ifndef FROM_C_scan_formatted_input_narrow
	.section .text.scan_formatted_input_narrow,"ax",@progbits
	.globl scan_formatted_input_narrow
	.type scan_formatted_input_narrow,@function
scan_formatted_input_narrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov qword ptr [rbp - 104], rcx
	test rsi, rsi
	je .Le5372
	mov r13, rcx
	test rcx, rcx
	je .Le5372
	mov r14, rdx
	mov r12, rsi
	lea rax, [rbp - 184]
	mov qword ptr [rax], rsi
	mov qword ptr [rax + 8], rdx
	mov qword ptr [rax + 16], 0
	xor r15d, r15d
	mov al, 1
	mov dword ptr [rbp - 84], eax
	xor r10d, r10d
.Le4b82:
	mov al, byte ptr [r13]
	movzx ecx, al
	cmp ecx, 31
	jg .Le4bc2
	lea edx, [rcx - 9]
	cmp edx, 5
	jae .Le4c03
.Le4b96:
	cmp r15, r14
	jae .Le4c31
.Le4b9f:
	movzx eax, byte ptr [r12 + r15]
	lea ecx, [rax - 9]
	cmp ecx, 5
	jae .Le4bb6
.Le4bac:
	inc r15
	cmp r14, r15
	jne .Le4b9f
	jmp .Le4bbd
.Le4bb6:
	cmp eax, 32
	je .Le4bac
	jmp .Le4c31
.Le4bbd:
	mov r15, r14
	jmp .Le4c31
.Le4bc2:
	cmp ecx, 37
	je .Le4bce
	cmp ecx, 32
	je .Le4b96
	jmp .Le4c0b
.Le4bce:
	lea rcx, [r13 + 1]
	mov bl, byte ptr [r13 + 1]
	cmp bl, 37
	jne .Le4c39
	mov al, 37
	cmp r15, r14
	jae .Le4c0e
.Le4be2:
	movzx edx, byte ptr [r12 + r15]
	lea esi, [rdx - 9]
	cmp esi, 5
	jae .Le4bfc
.Le4bef:
	inc r15
	cmp r14, r15
	jne .Le4be2
	jmp .Le5384
.Le4bfc:
	cmp edx, 32
	je .Le4bef
	jmp .Le4c0e
.Le4c03:
	test ecx, ecx
	je .Le53d2
.Le4c0b:
	mov rcx, r13
.Le4c0e:
	cmp r15, r14
	jae .Le53b9
	mov dl, byte ptr [r12 + r15]
	test dl, dl
	je .Le53bd
	cmp dl, al
	jne .Le53bd
	inc r15
	mov r13, rcx
.Le4c31:
	inc r13
	jmp .Le4b82
.Le4c39:
	mov qword ptr [rbp - 168], r15
	xor edx, edx
	cmp bl, 42
	sete dl
	lea rax, [rcx + rdx]
	mov qword ptr [rbp - 104], rax
	mov al, byte ptr [rcx + rdx]
	lea ecx, [rax - 48]
	cmp cl, 9
	mov dword ptr [rbp - 48], r10d
	mov qword ptr [rbp - 64], r9
	mov qword ptr [rbp - 96], r8
	mov qword ptr [rbp - 120], rdi
	ja .Le4c95
	lea rcx, [rdx + r13]
	add rcx, 2
	xor esi, esi
.Le4c75:
	lea rdx, [rsi + 4*rsi]
	add al, -48
	movzx eax, al
	lea rsi, [rax + 2*rdx]
	mov qword ptr [rbp - 104], rcx
	mov al, byte ptr [rcx]
	lea edx, [rax - 48]
	inc rcx
	cmp dl, 10
	jb .Le4c75
	jmp .Le4c97
.Le4c95:
	xor esi, esi
.Le4c97:
	mov qword ptr [rbp - 136], rsi
	lea rdi, [rbp - 104]
	call read_length_modifier_narrow
	mov r13, qword ptr [rbp - 104]
	movzx edx, byte ptr [r13]
	test edx, edx
	mov r10d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 120]
	je .Le53d2
	mov esi, eax
	inc r13
	mov qword ptr [rbp - 104], r13
	cmp bl, 42
	jne .Le4cde
	xor eax, eax
	mov qword ptr [rbp - 72], rax
	jmp .Le4ce9
.Le4cde:
	mov rax, qword ptr [r8]
	mov qword ptr [rbp - 72], rax
	add r8, 8
.Le4ce9:
	lea eax, [rdx - 67]
	rol eax, 29
	cmp eax, 6
	ja .Le4d29
	mov ecx, 93
	bt ecx, eax
	jae .Le4d29
	mov rcx, qword ptr [rbp - 72]
	test rcx, rcx
	setne bl
	mov r11, -1
	mov al, 1
	test dil, 1
	je .Le4d3a
	test rcx, rcx
	je .Le4d3a
	mov r11d, dword ptr [r8]
	add r8, 8
	mov bl, 1
	mov al, 1
	jmp .Le4d3a
.Le4d29:
	cmp qword ptr [rbp - 72], 0
	setne bl
	mov r11, -1
	xor eax, eax
.Le4d3a:
	cmp edx, 110
	jne .Le4da3
	test bl, bl
	je .Le4b82
	mov qword ptr [rbp - 336], r15
	cmp esi, 1
	mov qword ptr [rbp - 96], r8
	mov ebx, r10d
	je .Le4d7a
	mov edx, 8
	cmp esi, 4
	mov rdi, qword ptr [rbp - 72]
	je .Le4d83
	xor eax, eax
	cmp esi, 2
	setne al
	lea rdx, [2*rax + 2]
	jmp .Le4d83
.Le4d7a:
	mov edx, 1
	mov rdi, qword ptr [rbp - 72]
.Le4d83:
	lea rsi, [rbp - 336]
	call memcpy_import
	mov r10d, ebx
	mov r9, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 120]
	jmp .Le4b82
.Le4da3:
	mov dword ptr [rbp - 80], esi
	cmp edx, 67
	mov qword ptr [rbp - 112], rdx
	je .Le4db8
	cmp edx, 99
	jne .Le4e8f
.Le4db8:
	cmp edx, 99
	sete cl
	cmp edx, 67
	sete sil
	mov dword ptr [rbp - 52], esi
	or cl, sil
	cmp edx, 91
	sete byte ptr [rbp - 42]
.Le4dd2:
	cmp r15, r14
	jae .Le53dc
	cmp byte ptr [r12 + r15], 0
	je .Le53dc
	movzx esi, cl
	mov rcx, rsi
	mov qword ptr [rbp - 200], rsi
	lea rcx, [rsi - 1]
	or rcx, 1
	mov rsi, qword ptr [rbp - 136]
	test rsi, rsi
	cmovne rcx, rsi
	mov qword ptr [rbp - 128], rcx
	test al, al
	mov qword ptr [rbp - 96], r8
	mov byte ptr [rbp - 41], bl
	je .Le4e47
	mov qword ptr [rbp - 192], r11
	mov eax, dword ptr [rbp - 80]
	cmp eax, 2
	je .Le4fa7
	cmp eax, 3
	mov r11, qword ptr [rbp - 72]
	je .Le4e3d
	cmp eax, 5
	jne .Le4fb4
.Le4e3d:
	mov al, 1
	mov dword ptr [rbp - 52], eax
	jmp .Le4fc2
.Le4e47:
	mov rbx, rdx
	mov edx, 8
	lea rdi, [rip + aDiuoxxp]
	mov esi, ebx
	call snprintf
	test rax, rax
	je .Le4ed9
	cmp ebx, 105
	je .Le526b
	mov rcx, rbx
	cmp ecx, 111
	lea rdi, [rbp - 184]
	lea rbx, [rbp - 336]
	jne .Le527d
	mov esi, 8
	jmp .Le5293
.Le4e8f:
	sete cl
	cmp edx, 67
	sete sil
	mov dword ptr [rbp - 52], esi
	or cl, sil
	cmp edx, 91
	sete byte ptr [rbp - 42]
	je .Le4dd2
	cmp r15, r14
	jae .Le530b
.Le4eb5:
	movzx edx, byte ptr [r12 + r15]
	lea esi, [rdx - 9]
	cmp esi, 5
	jae .Le4ecf
.Le4ec2:
	inc r15
	cmp r14, r15
	jne .Le4eb5
	jmp .Le5304
.Le4ecf:
	cmp edx, 32
	je .Le4ec2
	jmp .Le5307
.Le4ed9:
	mov edx, 9
	lea rdi, [rip + aEeffggaa]
	mov esi, ebx
	call snprintf
	test rax, rax
	je .Le5454
	add r12, r15
	mov rdx, qword ptr [rbp - 128]
	cmp rdx, 127
	mov eax, 127
	cmovae rdx, rax
	xor eax, eax
.Le4f0b:
	lea rcx, [r15 + rax]
	cmp rcx, r14
	jae .Le4f33
	cmp byte ptr [r12 + rax], 33
	jb .Le4f33
	mov cl, byte ptr [r12 + rax]
	cmp cl, 126
	ja .Le4f33
	mov byte ptr [rbp + rax - 336], cl
	inc rax
	cmp rax, rdx
	jb .Le4f0b
.Le4f33:
	mov byte ptr [rbp + rax - 336], 0
	lea rbx, [rbp - 336]
	mov rdi, rbx
	lea rsi, [rbp - 144]
	call import_thunk_libc_600
	mov rax, qword ptr [rbp - 144]
	cmp rax, rbx
	je .Le5454
	sub r15, rbx
	add r15, rax
	mov qword ptr [rbp - 168], r15
	mov cl, byte ptr [rbp - 41]
	test cl, cl
	mov r10d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 120]
	mov rax, qword ptr [rbp - 72]
	mov edx, dword ptr [rbp - 80]
	je .Le533a
	cmp edx, 6
	je .Le4f9e
	cmp edx, 3
	jne .Le5368
.Le4f9e:
	movsd qword ptr [rax], xmm0
	jmp .Le533a
.Le4fa7:
	mov dword ptr [rbp - 52], 0
	mov r11, qword ptr [rbp - 72]
	jmp .Le4fc2
.Le4fb4:
	cmp edx, 83
	sete al
	mov ecx, dword ptr [rbp - 52]
	or cl, al
	mov dword ptr [rbp - 52], ecx
.Le4fc2:
	cmp byte ptr [rbp - 42], 0
	je .Le5004
	xor eax, eax
	cmp byte ptr [r13], 94
	sete al
	lea rcx, [rax + r13]
	xor esi, esi
	mov qword ptr [rbp - 152], rax
	cmp byte ptr [r13 + rax], 93
	sete sil
	mov qword ptr [rbp - 160], rcx
	add rsi, rcx
.Le4ff3:
	movzx eax, byte ptr [rsi]
	test eax, eax
	je .Le5019
	cmp eax, 93
	je .Le5019
	inc rsi
	jmp .Le4ff3
.Le5004:
	xor eax, eax
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 160], r13
	mov rsi, r13
	jmp .Le5022
.Le5019:
	cmp al, 1
	mov r13, rsi
	sbb r13, -1
.Le5022:
	mov qword ptr [rbp - 104], r13
	neg qword ptr [rbp - 200]
	xor ecx, ecx
	xor ebx, ebx
	mov qword ptr [rbp - 136], rsi
.Le5038:
	cmp r15, r14
	jae .Le5224
	movzx eax, byte ptr [r12 + r15]
	test eax, eax
	je .Le5224
	mov qword ptr [rbp - 80], rcx
	mov ecx, edx
	or ecx, 32
	cmp ecx, 99
	jne .Le50c4
.Le505c:
	mov dword ptr [rbp - 336], eax
	cmp byte ptr [rbp - 52], 0
	je .Le50b6
	mov qword ptr [rbp - 144], r15
	mov rdi, r12
	mov rsi, r14
	lea rdx, [rbp - 144]
	call decode_utf8_character
	cmp eax, 65536
	jb .Le5145
	lea ecx, [rax + 67043328]
	shr ecx, 10
	add ecx, 4294957056
	mov word ptr [rbp - 208], cx
	and eax, 1023
	or eax, 56320
	mov ecx, 1
	jmp .Le5147
.Le50b6:
	lea rax, [r15 + 1]
	mov ecx, 1
	jmp .Le5185
.Le50c4:
	cmp byte ptr [rbp - 42], 0
	je .Le51fb
	cmp qword ptr [rbp - 160], rsi
	jae .Le5133
	mov rcx, qword ptr [rbp - 160]
.Le50de:
	lea rdx, [rcx + 2]
	cmp rdx, rsi
	jae .Le5114
	mov sil, byte ptr [rcx]
	cmp byte ptr [rcx + 1], 45
	jne .Le5117
	movzx ecx, sil
	mov esi, eax
	sub esi, ecx
	movzx r11d, byte ptr [rdx]
	sub r11d, ecx
	mov rcx, rdx
	cmp esi, r11d
	mov r11, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 112]
	ja .Le5124
	jmp .Le520e
.Le5114:
	mov sil, byte ptr [rcx]
.Le5117:
	cmp sil, al
	mov rdx, qword ptr [rbp - 112]
	je .Le520e
.Le5124:
	inc rcx
	mov rsi, qword ptr [rbp - 136]
	cmp rcx, rsi
	jb .Le50de
.Le5133:
	cmp byte ptr [rbp - 152], 0
	jne .Le505c
	jmp .Le521b
.Le5145:
	xor ecx, ecx
.Le5147:
	mov word ptr [rbp + 2*rcx - 208], ax
	inc ecx
	xor eax, eax
	mov r10d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 120]
	mov r11, qword ptr [rbp - 72]
.Le5167:
	movzx edx, word ptr [rbp + 2*rax - 208]
	mov dword ptr [rbp + 4*rax - 336], edx
	inc rax
	cmp rcx, rax
	jne .Le5167
	mov rax, qword ptr [rbp - 144]
.Le5185:
	mov qword ptr [rbp - 168], rax
	cmp byte ptr [rbp - 41], 0
	je .Le51d7
	mov ecx, ecx
	mov rdx, qword ptr [rbp - 200]
	add rdx, rbx
	add rdx, rcx
	cmp rdx, qword ptr [rbp - 192]
	jae .Le53ef
	shl ecx, 2
	xor edx, edx
.Le51b3:
	mov esi, dword ptr [rbp + rdx - 336]
	cmp byte ptr [rbp - 52], 0
	je .Le51c7
	mov word ptr [r11 + 2*rbx], si
	jmp .Le51cb
.Le51c7:
	mov byte ptr [r11 + rbx], sil
.Le51cb:
	add rdx, 4
	inc rbx
	cmp rcx, rdx
	jne .Le51b3
.Le51d7:
	mov rcx, qword ptr [rbp - 80]
	sub rcx, r15
	add rcx, rax
	mov r15, rax
	cmp rcx, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 136]
	jb .Le5038
	jmp .Le5227
.Le51fb:
	cmp eax, 32
	je .Le521b
	lea ecx, [rax - 14]
	cmp ecx, -6
	jbe .Le505c
	jmp .Le521b
.Le520e:
	cmp byte ptr [rbp - 152], 0
	je .Le505c
.Le521b:
	mov rax, r15
	mov rcx, qword ptr [rbp - 80]
	jmp .Le5227
.Le5224:
	mov rax, r15
.Le5227:
	test rcx, rcx
	je .Le5407
	or edx, 32
	cmp edx, 99
	jne .Le5242
	cmp rcx, qword ptr [rbp - 128]
	jb .Le5407
.Le5242:
	cmp byte ptr [rbp - 41], 0
	je .Le5337
	cmp edx, 99
	je .Le5337
	cmp byte ptr [rbp - 52], 0
	je .Le5361
	mov word ptr [r11 + 2*rbx], 0
	jmp .Le5337
.Le526b:
	xor esi, esi
	lea rdi, [rbp - 184]
	lea rbx, [rbp - 336]
	jmp .Le5293
.Le527d:
	cmp ecx, 117
	mov esi, 16
	mov eax, 10
	cmove esi, eax
	cmp ecx, 100
	cmove esi, eax
.Le5293:
	mov rdx, qword ptr [rbp - 128]
	call scan_integer_narrow
	test dl, 1
	je .Le5464
	cmp byte ptr [rbp - 41], 0
	mov r10d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 120]
	mov rsi, qword ptr [rbp - 72]
	je .Le5337
	mov rcx, rax
	neg rcx
	bt edx, 8
	cmovae rcx, rax
	cmp dword ptr [rbp - 112], 112
	mov eax, 4
	mov edi, dword ptr [rbp - 80]
	cmove edi, eax
	mov qword ptr [rbp - 336], rcx
	cmp edi, 1
	je .Le5317
	mov edx, 8
	cmp edi, 4
	je .Le531c
	xor eax, eax
	cmp edi, 2
	setne al
	lea rdx, [2*rax + 2]
	jmp .Le531c
.Le5304:
	mov r15, r14
.Le5307:
	mov rdx, qword ptr [rbp - 112]
.Le530b:
	mov qword ptr [rbp - 168], r15
	jmp .Le4dd2
.Le5317:
	mov edx, 1
.Le531c:
	mov rdi, rsi
	mov rsi, rbx
	call memcpy_import
	mov r10d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 120]
.Le5337:
	mov cl, byte ptr [rbp - 41]
.Le533a:
	movzx eax, cl
	add r10d, eax
	mov r15, qword ptr [rbp - 168]
	mov r12, qword ptr [rbp - 184]
	mov r14, qword ptr [rbp - 176]
	mov dword ptr [rbp - 84], 0
	jmp .Le4b82
.Le5361:
	mov byte ptr [r11 + rbx], 0
	jmp .Le5337
.Le5368:
	cvtsd2ss xmm0, xmm0
	movss dword ptr [rax], xmm0
	jmp .Le533a
.Le5372:
	mov edi, 22
	call set_errno_value
	mov r10d, 4294967295
	jmp .Le53a4
.Le5384:
	mov al, 1
	mov r15, r14
.Le5389:
	test r9, r9
	je .Le5391
	mov qword ptr [r9], r15
.Le5391:
	test byte ptr [rbp - 84], 1
	mov ecx, 4294967295
	cmove ecx, r10d
	test al, al
	cmovne r10d, ecx
.Le53a4:
	mov eax, r10d
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le53b9:
	mov al, 1
	jmp .Le5389
.Le53bd:
	mov qword ptr [rbp - 104], rcx
	mov qword ptr [rbp - 168], r15
	cmp byte ptr [r12 + r15], 0
	sete al
	jmp .Le5389
.Le53d2:
	test r9, r9
	je .Le53a4
	mov qword ptr [r9], r15
	jmp .Le53a4
.Le53dc:
	test r9, r9
	je .Le53e4
	mov qword ptr [r9], r15
.Le53e4:
	test byte ptr [rbp - 84], 1
	mov eax, 4294967295
	jmp .Le5436
.Le53ef:
	cmp qword ptr [rbp - 192], 0
	je .Le5443
	cmp byte ptr [rbp - 52], 0
	je .Le543f
	mov word ptr [r11], 0
	jmp .Le5443
.Le5407:
	mov rdx, rcx
	mov cl, 1
	cmp rax, r14
	jae .Le5419
	cmp byte ptr [r12 + rax], 0
	sete cl
.Le5419:
	test r9, r9
	je .Le5421
	mov qword ptr [r9], rax
.Le5421:
	xor eax, eax
	cmp rdx, 1
	sbb eax, eax
	or eax, r10d
	test byte ptr [rbp - 84], 1
	cmove eax, r10d
	test cl, cl
.Le5436:
	cmovne r10d, eax
	jmp .Le53a4
.Le543f:
	mov byte ptr [r11], 0
.Le5443:
	test r9, r9
	je .Le53a4
	mov qword ptr [r9], rax
	jmp .Le53a4
.Le5454:
	cmp qword ptr [rbp - 64], 0
	je .Le5479
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rax], r15
	jmp .Le5479
.Le5464:
	cmp qword ptr [rbp - 64], 0
	je .Le5479
	mov rax, qword ptr [rbp - 168]
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rcx], rax
.Le5479:
	mov r10d, dword ptr [rbp - 48]
	jmp .Le53a4
	.size scan_formatted_input_narrow, . - scan_formatted_input_narrow
.endif

// Reads the size modifier of a narrow format specifier.
.ifndef FROM_C_read_length_modifier_narrow
	.section .text.read_length_modifier_narrow,"ax",@progbits
	.globl read_length_modifier_narrow
	.type read_length_modifier_narrow,@function
read_length_modifier_narrow:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rdi]
	movzx edx, byte ptr [rcx]
	xor eax, eax
	cmp edx, 107
	jg .Le54b3
	cmp edx, 103
	jg .Le54c7
	cmp edx, 73
	je .Le54e7
	cmp edx, 76
	jne .Le554f
	inc rcx
	mov eax, 6
	jmp .Le5549
.Le54b3:
	cmp edx, 118
	jg .Le54d3
	cmp edx, 108
	je .Le550c
	cmp edx, 116
	je .Le54dd
	jmp .Le554f
.Le54c7:
	cmp edx, 104
	je .Le5524
	cmp edx, 106
	je .Le54dd
	jmp .Le554f
.Le54d3:
	cmp edx, 119
	je .Le5541
	cmp edx, 122
	jne .Le554f
.Le54dd:
	inc rcx
.Le54e0:
	mov eax, 4
	jmp .Le5549
.Le54e7:
	lea rdx, [rcx + 1]
	movzx esi, byte ptr [rcx + 1]
	cmp esi, 51
	je .Le5551
	mov eax, 4
	cmp esi, 54
	jne .Le554c
	lea rsi, [rcx + 3]
	cmp byte ptr [rcx + 2], 52
	cmove rdx, rsi
	jmp .Le554c
.Le550c:
	lea rax, [rcx + 1]
	mov qword ptr [rdi], rax
	mov eax, 3
	cmp byte ptr [rcx + 1], 108
	jne .Le554f
	add rcx, 2
	jmp .Le54e0
.Le5524:
	lea rax, [rcx + 1]
	mov qword ptr [rdi], rax
	mov eax, 2
	cmp byte ptr [rcx + 1], 104
	jne .Le554f
	add rcx, 2
	mov eax, 1
	jmp .Le5549
.Le5541:
	inc rcx
	mov eax, 5
.Le5549:
	mov rdx, rcx
.Le554c:
	mov qword ptr [rdi], rdx
.Le554f:
	pop rbp
	ret
.Le5551:
	lea rsi, [rcx + 3]
	xor eax, eax
	cmp byte ptr [rcx + 2], 50
	setne al
	cmove rdx, rsi
	shl eax, 2
	jmp .Le554c
	.size read_length_modifier_narrow, . - read_length_modifier_narrow
.endif

// Reads an integer field from narrow input.
.ifndef FROM_C_scan_integer_narrow
	.section .text.scan_integer_narrow,"ax",@progbits
	.globl scan_integer_narrow
	.type scan_integer_narrow,@function
scan_integer_narrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	mov r9, qword ptr [rdi]
	mov rax, qword ptr [rdi + 8]
	mov r8, qword ptr [rdi + 16]
	mov rcx, rax
	sub rcx, r8
	lea r10, [r8 + rdx]
	cmp rcx, rdx
	cmovbe r10, rax
	cmp r8, r10
	jae .Le5670
	movzx eax, byte ptr [r9 + r8]
	cmp eax, 45
	je .Le5674
	cmp eax, 43
	jne .Le5670
	xor ecx, ecx
	jmp .Le5679
.Le5670:
	xor ecx, ecx
	jmp .Le567c
.Le5674:
	mov ecx, 256
.Le5679:
	inc r8
.Le567c:
	test esi, 4294967279
	jne .Le5713
	mov rax, r10
	sub rax, r8
	ja .Le569c
	test esi, esi
	mov eax, 10
	cmove esi, eax
	jmp .Le5713
.Le569c:
	cmp byte ptr [r9 + r8], 48
	jne .Le56e5
	cmp rax, 3
	jb .Le56e5
	mov al, byte ptr [r9 + r8 + 1]
	and al, -33
	cmp al, 88
	jne .Le56e5
	movsx eax, byte ptr [r9 + r8 + 2]
	lea edx, [rax - 48]
	cmp dl, 9
	ja .Le56c7
	add eax, -48
	jmp .Le56d5
.Le56c7:
	or eax, 32
	lea edx, [rax - 97]
	cmp edx, 25
	ja .Le56e5
	add eax, -87
.Le56d5:
	cmp eax, 15
	ja .Le56e5
	add r8, 2
	mov esi, 16
	jmp .Le5713
.Le56e5:
	mov eax, 10
	test esi, esi
	cmove esi, eax
	jne .Le5713
	cmp r10, r8
	jbe .Le5713
	mov al, byte ptr [r9 + r8]
	test al, al
	je .Le570e
	xor edx, edx
	cmp al, 48
	setne dl
	lea esi, [2*rdx + 8]
	jmp .Le5713
.Le570e:
	mov esi, 10
.Le5713:
	cmp r8, r10
	jae .Le578e
	mov r11d, esi
	xor eax, eax
	mov ebx, 99
.Le5722:
	movzx edx, byte ptr [r9 + r8]
	test edx, edx
	je .Le5790
	lea r15d, [rdx - 48]
	cmp r15d, 10
	jb .Le5749
	or edx, 32
	lea r14d, [rdx - 97]
	add edx, -87
	cmp r14d, 26
	cmovae edx, ebx
	mov r15d, edx
.Le5749:
	cmp r15d, esi
	jae .Le5790
	mov r14d, 65536
	bt ecx, 16
	jb .Le5774
	mul r11
	jo .Le5774
	mov edx, r15d
	xor r14d, r14d
	add rax, rdx
	setb r14b
	and r14d, 1
	shl r14d, 16
.Le5774:
	and rcx, -16711936
	inc r8
	add rcx, r14
	inc rcx
	cmp r8, r10
	jb .Le5722
	mov r8, r10
	jmp .Le5790
.Le578e:
	xor eax, eax
.Le5790:
	test cl, 1
	je .Le5799
	mov qword ptr [rdi + 16], r8
.Le5799:
	mov rdx, rcx
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size scan_integer_narrow, . - scan_integer_narrow
.endif

// Reads values from wide text by a scanf format.
.ifndef FROM_C_scan_formatted_input_wide
	.section .text.scan_formatted_input_wide,"ax",@progbits
	.globl scan_formatted_input_wide
	.type scan_formatted_input_wide,@function
scan_formatted_input_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	test rsi, rsi
	je .Le656d
	mov r13, rcx
	test rcx, rcx
	je .Le656d
	mov r14, rdx
	mov r15, rsi
	lea rax, [rbp - 176]
	mov qword ptr [rax], rsi
	mov qword ptr [rax + 8], rdx
	xor r12d, r12d
	mov al, 1
	mov dword ptr [rbp - 128], eax
	lea r11, [rbp - 80]
	movdqa xmm0, xmmword ptr [rip + c_runtime_block_16bcb0]
	pshufd xmm7, xmm0, 160
	pshufd xmm8, xmm0, 245
	xor r10d, r10d
.Le5802:
	movzx eax, word ptr [r13]
	movzx ecx, ax
	cmp ecx, 31
	jg .Le5843
	lea edx, [rcx - 9]
	cmp edx, 5
	jae .Le5888
.Le5817:
	cmp r12, r14
	jae .Le58b3
.Le5820:
	movzx eax, word ptr [r15 + 2*r12]
	lea ecx, [rax - 9]
	cmp ecx, 5
	jae .Le5837
.Le582d:
	inc r12
	cmp r14, r12
	jne .Le5820
	jmp .Le583e
.Le5837:
	cmp eax, 32
	je .Le582d
	jmp .Le58b3
.Le583e:
	mov r12, r14
	jmp .Le58b3
.Le5843:
	cmp ecx, 37
	je .Le584f
	cmp ecx, 32
	je .Le5817
	jmp .Le5890
.Le584f:
	movzx ebx, word ptr [r13 + 2]
	add r13, 2
	cmp bx, 37
	jne .Le58bc
	mov ax, 37
	cmp r12, r14
	jae .Le5890
.Le5867:
	movzx ecx, word ptr [r15 + 2*r12]
	lea edx, [rcx - 9]
	cmp edx, 5
	jae .Le5881
.Le5874:
	inc r12
	cmp r14, r12
	jne .Le5867
	jmp .Le657f
.Le5881:
	cmp ecx, 32
	je .Le5874
	jmp .Le5890
.Le5888:
	test ecx, ecx
	je .Le65c0
.Le5890:
	cmp r12, r14
	jae .Le65b4
	movzx ecx, word ptr [r15 + 2*r12]
	test cx, cx
	je .Le65b8
	cmp cx, ax
	jne .Le65b8
	inc r12
.Le58b3:
	add r13, 2
	jmp .Le5802
.Le58bc:
	mov qword ptr [rbp - 160], r12
	xor eax, eax
	cmp bx, 42
	sete al
	lea rax, [2*rax]
	add rax, r13
	movzx ecx, word ptr [rax]
	lea edx, [rcx - 48]
	cmp dx, 9
	mov dword ptr [rbp - 48], r10d
	mov qword ptr [rbp - 72], r9
	mov qword ptr [rbp - 96], r8
	mov qword ptr [rbp - 104], rdi
	movdqa xmmword ptr [rbp - 208], xmm7
	movdqa xmmword ptr [rbp - 192], xmm8
	ja .Le5926
	xor esi, esi
.Le5906:
	lea rdx, [rsi + 4*rsi]
	and ecx, 15
	lea rsi, [rcx + 2*rdx]
	movzx ecx, word ptr [rax + 2]
	add rax, 2
	mov edx, ecx
	add edx, -48
	cmp dx, 10
	jb .Le5906
	jmp .Le5928
.Le5926:
	xor esi, esi
.Le5928:
	mov qword ptr [rbp - 136], rsi
	mov qword ptr [rbp - 80], rax
	mov rdi, r11
	call read_length_modifier_wide
	lea r11, [rbp - 80]
	mov dword ptr [rbp - 88], eax
	mov r13, qword ptr [rbp - 80]
	movzx ecx, word ptr [r13]
	test ecx, ecx
	mov r10d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 104]
	lea rsi, [rbp - 352]
	movdqa xmm6, xmmword ptr [rip + block_16c1e0]
	movdqa xmm7, xmmword ptr [rbp - 208]
	movdqa xmm8, xmmword ptr [rbp - 192]
	pcmpeqd xmm9, xmm9
	movdqa xmm10, xmmword ptr [rip + c_runtime_block_16b800]
	movdqa xmm11, xmmword ptr [rip + c_runtime_block_16c0c0]
	movdqa xmm12, xmmword ptr [rip + c_runtime_block_16b5e0]
	movdqa xmm13, xmmword ptr [rip + c_runtime_block_16bcc0]
	movdqa xmm14, xmmword ptr [rip + c_runtime_block_16bd70]
	movdqa xmm15, xmmword ptr [rip + c_runtime_block_16c2c0]
	je .Le65c0
	add r13, 2
	mov qword ptr [rbp - 80], r13
	cmp bx, 42
	jne .Le59d0
	xor edx, edx
	jmp .Le59d7
.Le59d0:
	mov rdx, qword ptr [r8]
	add r8, 8
.Le59d7:
	lea eax, [rcx - 67]
	rol eax, 29
	cmp eax, 6
	mov qword ptr [rbp - 112], rcx
	ja .Le5a26
	mov ecx, 93
	bt ecx, eax
	mov rcx, qword ptr [rbp - 112]
	jae .Le5a26
	test rdx, rdx
	setne bl
	mov qword ptr [rbp - 144], -1
	mov al, 1
	test dil, 1
	je .Le5a39
	test rdx, rdx
	je .Le5a39
	mov eax, dword ptr [r8]
	mov qword ptr [rbp - 144], rax
	add r8, 8
	mov bl, 1
	mov al, 1
	jmp .Le5a39
.Le5a26:
	test rdx, rdx
	setne bl
	mov qword ptr [rbp - 144], -1
	xor eax, eax
.Le5a39:
	cmp ecx, 110
	jne .Le5ab5
	test bl, bl
	je .Le5802
	mov rcx, rdx
	mov qword ptr [rbp - 352], r12
	mov r11d, dword ptr [rbp - 88]
	cmp r11d, 1
	mov qword ptr [rbp - 96], r8
	mov ebx, r10d
	je .Le5a7f
	mov edx, 8
	cmp r11d, 4
	je .Le5a84
	xor eax, eax
	cmp r11d, 2
	setne al
	lea rdx, [2*rax + 2]
	jmp .Le5a84
.Le5a7f:
	mov edx, 1
.Le5a84:
	mov rdi, rcx
	call memcpy_import
	mov r10d, ebx
	mov r9, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 104]
	lea r11, [rbp - 80]
	movdqa xmm7, xmmword ptr [rbp - 208]
	movdqa xmm8, xmmword ptr [rbp - 192]
	jmp .Le5802
.Le5ab5:
	cmp ecx, 67
	mov byte ptr [rbp - 41], bl
	je .Le5ac6
	cmp ecx, 99
	jne .Le5b91
.Le5ac6:
	cmp ecx, 99
	mov rsi, rcx
	sete cl
	cmp esi, 67
	sete r11b
	mov dword ptr [rbp - 116], r11d
	or cl, r11b
	cmp esi, 91
	sete byte ptr [rbp - 49]
.Le5ae4:
	mov r11d, dword ptr [rbp - 88]
.Le5ae8:
	cmp r12, r14
	jae .Le65ca
	cmp word ptr [r15 + 2*r12], 0
	je .Le65ca
	movzx esi, cl
	mov rcx, rsi
	mov qword ptr [rbp - 216], rsi
	lea rcx, [rsi - 1]
	or rcx, 1
	mov rsi, qword ptr [rbp - 136]
	test rsi, rsi
	cmovne rcx, rsi
	mov qword ptr [rbp - 136], rcx
	test al, al
	mov qword ptr [rbp - 96], r8
	je .Le5b55
	cmp r11d, 2
	mov rcx, qword ptr [rbp - 112]
	je .Le5cca
	cmp r11d, 3
	je .Le5b4d
	cmp r11d, 5
	jne .Le5cce
.Le5b4d:
	mov sil, 1
	jmp .Le5ce8
.Le5b55:
	mov qword ptr [rbp - 128], rdx
	mov edx, 8
	lea rdi, [rip + aDiuoxxp]
	mov rbx, qword ptr [rbp - 112]
	mov esi, ebx
	call snprintf
	test rax, rax
	je .Le5be4
	cmp ebx, 105
	je .Le641d
	cmp ebx, 111
	jne .Le6421
	mov esi, 8
	jmp .Le6437
.Le5b91:
	mov rsi, rcx
	sete cl
	cmp esi, 67
	sete r11b
	mov dword ptr [rbp - 116], r11d
	or cl, r11b
	cmp esi, 91
	sete byte ptr [rbp - 49]
	je .Le5ae4
	cmp r12, r14
	jae .Le64db
	mov rbx, rdx
.Le5bbe:
	movzx r11d, word ptr [r15 + 2*r12]
	lea edx, [r11 - 9]
	cmp edx, 5
	jae .Le5bd9
.Le5bcc:
	inc r12
	cmp r14, r12
	jne .Le5bbe
	jmp .Le64d2
.Le5bd9:
	cmp r11d, 32
	je .Le5bcc
	jmp .Le64d5
.Le5be4:
	mov edx, 9
	lea rdi, [rip + aEeffggaa]
	mov esi, ebx
	call snprintf
	test rax, rax
	je .Le6649
	lea rcx, [r15 + 2*r12]
	mov rsi, qword ptr [rbp - 136]
	cmp rsi, 127
	mov eax, 127
	cmovae rsi, rax
	xor eax, eax
	lea rdi, [rbp - 352]
.Le5c21:
	lea rdx, [r12 + rax]
	cmp rdx, r14
	jae .Le5c4a
	cmp word ptr [rcx + 2*rax], 33
	jb .Le5c4a
	movzx edx, word ptr [rcx + 2*rax]
	cmp dx, 126
	ja .Le5c4a
	mov byte ptr [rbp + rax - 352], dl
	inc rax
	cmp rax, rsi
	jb .Le5c21
.Le5c4a:
	mov byte ptr [rbp + rax - 352], 0
	lea rsi, [rbp - 64]
	call import_thunk_libc_600
	lea rbx, [rbp - 352]
	mov rax, qword ptr [rbp - 64]
	cmp rax, rbx
	je .Le6649
	sub r12, rbx
	add r12, rax
	mov qword ptr [rbp - 160], r12
	mov bl, byte ptr [rbp - 41]
	test bl, bl
	mov r10d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 104]
	lea r11, [rbp - 80]
	movdqa xmm7, xmmword ptr [rbp - 208]
	movdqa xmm8, xmmword ptr [rbp - 192]
	mov rax, qword ptr [rbp - 128]
	je .Le6532
	mov ecx, dword ptr [rbp - 88]
	cmp ecx, 6
	je .Le5cc1
	cmp ecx, 3
	jne .Le6563
.Le5cc1:
	movsd qword ptr [rax], xmm0
	jmp .Le6532
.Le5cca:
	xor esi, esi
	jmp .Le5ce8
.Le5cce:
	mov eax, edi
	and eax, 2
	shr eax
	cmp ecx, 83
	sete cl
	mov esi, dword ptr [rbp - 116]
	or sil, cl
	mov rcx, qword ptr [rbp - 112]
	xor sil, al
.Le5ce8:
	cmp byte ptr [rbp - 49], 0
	je .Le5d2f
	xor eax, eax
	cmp word ptr [r13], 94
	sete al
	mov qword ptr [rbp - 152], rax
	lea rcx, [2*rax]
	add rcx, r13
	xor eax, eax
	cmp word ptr [rcx], 93
	sete al
	mov qword ptr [rbp - 88], rcx
	lea r10, [rcx + 2*rax]
.Le5d1c:
	movzx eax, word ptr [r10]
	test eax, eax
	je .Le5d41
	cmp eax, 93
	je .Le5d41
	add r10, 2
	jmp .Le5d1c
.Le5d2f:
	xor eax, eax
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 88], r13
	mov r10, r13
	jmp .Le5d51
.Le5d41:
	xor ecx, ecx
	test ax, ax
	setne cl
	lea r13, [r10 + 2*rcx]
	mov rcx, qword ptr [rbp - 112]
.Le5d51:
	mov qword ptr [rbp - 80], r13
	neg qword ptr [rbp - 216]
	xor r9d, r9d
	xor r11d, r11d
	mov dword ptr [rbp - 116], esi
.Le5d65:
	cmp r12, r14
	jae .Le63cf
	movzx r8d, word ptr [r15 + 2*r12]
	test r8d, r8d
	je .Le63cf
	mov eax, ecx
	or eax, 32
	cmp eax, 99
	jne .Le5df4
.Le5d86:
	lea rdi, [r12 + 1]
	mov dword ptr [rbp - 352], r8d
	mov eax, 1
	test sil, sil
	jne .Le6347
	cmp rdi, r14
	je .Le5e67
	lea eax, [r8 - 56320]
	cmp eax, 4294966272
	jb .Le5e67
	mov rsi, rdx
	movzx eax, word ptr [r15 + 2*r12 + 2]
	mov ecx, eax
	and ecx, 64512
	mov ebx, r8d
	shl ebx, 10
	lea rdx, [r12 + 2]
	cmp ecx, 56320
	cmove rdi, rdx
	lea eax, [rbx + rax - 56613888]
	cmovne eax, r8d
	mov r8d, eax
	jmp .Le5e7f
.Le5df4:
	cmp byte ptr [rbp - 49], 0
	je .Le63ad
	cmp qword ptr [rbp - 88], r10
	jae .Le5e55
	mov rax, qword ptr [rbp - 88]
.Le5e08:
	lea rcx, [rax + 4]
	cmp rcx, r10
	jae .Le5e3b
	movzx edi, word ptr [rax]
	cmp word ptr [rax + 2], 45
	jne .Le5e3e
	movzx eax, di
	mov edi, r8d
	sub edi, eax
	movzx ebx, word ptr [rcx]
	sub ebx, eax
	mov rax, rcx
	cmp edi, ebx
	mov bl, byte ptr [rbp - 41]
	mov rcx, qword ptr [rbp - 112]
	ja .Le5e4c
	jmp .Le63c2
.Le5e3b:
	movzx edi, word ptr [rax]
.Le5e3e:
	cmp di, r8w
	mov rcx, qword ptr [rbp - 112]
	je .Le63c2
.Le5e4c:
	add rax, 2
	cmp rax, r10
	jb .Le5e08
.Le5e55:
	cmp byte ptr [rbp - 152], 0
	jne .Le5d86
	jmp .Le63cf
.Le5e67:
	mov rsi, rdx
	cmp r8w, 127
	ja .Le5e7f
	mov byte ptr [rbp - 64], r8b
	mov eax, 1
	jmp .Le6326
.Le5e7f:
	cmp r8d, 65536
	mov eax, 3
	sbb eax, 0
	cmp r8d, 2048
	mov ecx, 1
	cmovb eax, ecx
	mov edx, 32640
	mov ecx, eax
	shr edx, cl
	lea ecx, [rax + rax]
	lea ecx, [rcx + 2*rcx]
	mov ebx, r8d
	shr ebx, cl
	or ebx, edx
	mov byte ptr [rbp - 64], bl
	lea rcx, [rax - 1]
	movq xmm0, rcx
	pshufd xmm2, xmm0, 68
	pxor xmm2, xmm6
	movd xmm0, eax
	pshufd xmm0, xmm0, 0
	pshufd xmm1, xmm2, 160
	movdqa xmm3, xmm7
	pcmpgtd xmm3, xmm1
	pshufd xmm2, xmm2, 245
	movdqa xmm4, xmm8
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm3
	pshuflw xmm5, xmm4, 232
	pxor xmm5, xmm9
	packssdw xmm5, xmm5
	movdqa xmm3, xmm0
	paddd xmm3, xmm13
	movd ecx, xmm5
	test cl, 1
	je .Le5f27
	movd ecx, xmm3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 63], dl
.Le5f27:
	packssdw xmm4, xmm4
	pxor xmm4, xmm9
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 1
	test cl, 1
	mov bl, byte ptr [rbp - 41]
	je .Le5f5f
	pextrd ecx, xmm3, 1
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 62], dl
.Le5f5f:
	pshufd xmm5, xmm14, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm4, xmm14, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	packssdw xmm5, xmm4
	pxor xmm5, xmm9
	packssdw xmm5, xmm5
	packsswb xmm5, xmm5
	pextrb ecx, xmm5, 2
	test cl, 1
	je .Le5fac
	pextrd ecx, xmm3, 2
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 61], dl
.Le5fac:
	pshufhw xmm4, xmm4, 132
	pxor xmm4, xmm9
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 3
	test cl, 1
	je .Le5fe2
	pextrd ecx, xmm3, 3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 60], dl
.Le5fe2:
	movdqa xmm3, xmm0
	paddd xmm3, xmm12
	pshufd xmm5, xmm15, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm4, xmm15, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	pshuflw xmm5, xmm4, 232
	pxor xmm5, xmm9
	packssdw xmm5, xmm5
	packsswb xmm5, xmm5
	pextrb ecx, xmm5, 4
	test cl, 1
	je .Le6037
	movd ecx, xmm3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 59], dl
.Le6037:
	packssdw xmm4, xmm4
	pxor xmm4, xmm9
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 5
	test cl, 1
	je .Le606c
	pextrd ecx, xmm3, 1
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 58], dl
.Le606c:
	movdqa xmm4, xmmword ptr [rip + c_runtime_block_16bef0]
	pshufd xmm5, xmm4, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm4, xmm4, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	packssdw xmm5, xmm4
	pxor xmm5, xmm9
	packssdw xmm5, xmm5
	packsswb xmm5, xmm5
	pextrb ecx, xmm5, 6
	test cl, 1
	je .Le60bf
	pextrd ecx, xmm3, 2
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 57], dl
.Le60bf:
	pshufhw xmm4, xmm4, 132
	pxor xmm4, xmm9
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 7
	test cl, 1
	je .Le60f5
	pextrd ecx, xmm3, 3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 56], dl
.Le60f5:
	movdqa xmm3, xmm0
	paddd xmm3, xmm11
	movdqa xmm4, xmmword ptr [rip + c_runtime_block_16b500]
	pshufd xmm5, xmm4, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm4, xmm4, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	pshuflw xmm5, xmm4, 232
	pxor xmm5, xmm9
	packssdw xmm5, xmm5
	packsswb xmm5, xmm5
	pextrb ecx, xmm5, 8
	test cl, 1
	je .Le6150
	movd ecx, xmm3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 55], dl
.Le6150:
	packssdw xmm4, xmm4
	pxor xmm4, xmm9
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 9
	test cl, 1
	je .Le6185
	pextrd ecx, xmm3, 1
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 54], dl
.Le6185:
	movdqa xmm4, xmmword ptr [rip + c_runtime_block_16bd00]
	pshufd xmm5, xmm4, 160
	pcmpgtd xmm5, xmm1
	pshufd xmm4, xmm4, 245
	pcmpeqd xmm4, xmm2
	pand xmm4, xmm5
	packssdw xmm5, xmm4
	pxor xmm5, xmm9
	packssdw xmm5, xmm5
	packsswb xmm5, xmm5
	pextrb ecx, xmm5, 10
	test cl, 1
	je .Le61d8
	pextrd ecx, xmm3, 2
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 53], dl
.Le61d8:
	pshufhw xmm4, xmm4, 132
	pxor xmm4, xmm9
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 11
	test cl, 1
	movdqa xmm5, xmmword ptr [rip + c_runtime_block_16b440]
	je .Le6216
	pextrd ecx, xmm3, 3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 52], dl
.Le6216:
	paddd xmm0, xmm10
	pshufd xmm4, xmm5, 160
	pcmpgtd xmm4, xmm1
	pshufd xmm3, xmm5, 245
	pcmpeqd xmm3, xmm2
	pand xmm3, xmm4
	pshuflw xmm4, xmm3, 232
	pxor xmm4, xmm9
	packssdw xmm4, xmm4
	packsswb xmm4, xmm4
	pextrb ecx, xmm4, 12
	test cl, 1
	je .Le6265
	movd ecx, xmm0
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 51], dl
.Le6265:
	packssdw xmm3, xmm3
	pxor xmm3, xmm9
	packssdw xmm3, xmm3
	packsswb xmm3, xmm3
	pextrb ecx, xmm3, 13
	test cl, 1
	movdqa xmm4, xmmword ptr [rip + c_runtime_block_16be30]
	je .Le62a2
	pextrd ecx, xmm0, 1
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 50], dl
.Le62a2:
	pshufd xmm3, xmm4, 160
	pcmpgtd xmm3, xmm1
	pshufd xmm1, xmm4, 245
	pcmpeqd xmm1, xmm2
	pand xmm1, xmm3
	packssdw xmm2, xmm1
	pxor xmm2, xmm9
	packssdw xmm2, xmm2
	packsswb xmm2, xmm2
	pextrb ecx, xmm2, 14
	test cl, 1
	je .Le62ed
	pextrd ecx, xmm0, 2
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	mov edx, r8d
	shr edx, cl
	and dl, 63
	or dl, -128
	mov byte ptr [rbp - 49], dl
.Le62ed:
	inc eax
	pshufhw xmm1, xmm1, 132
	pxor xmm1, xmm9
	packssdw xmm1, xmm1
	packsswb xmm1, xmm1
	pextrb ecx, xmm1, 15
	test cl, 1
	je .Le6326
	pextrd ecx, xmm0, 3
	add ecx, ecx
	lea ecx, [rcx + 2*rcx]
	shr r8d, cl
	and r8b, 63
	or r8b, -128
	mov byte ptr [rbp - 48], r8b
.Le6326:
	mov ecx, eax
	xor r8d, r8d
.Le632b:
	movzx edx, byte ptr [rbp + r8 - 64]
	mov dword ptr [rbp + 4*r8 - 352], edx
	inc r8
	cmp rcx, r8
	jne .Le632b
	mov rdx, rsi
	mov esi, dword ptr [rbp - 116]
.Le6347:
	test bl, bl
	je .Le6391
	mov eax, eax
	mov rcx, qword ptr [rbp - 216]
	add rcx, r11
	add rcx, rax
	cmp rcx, qword ptr [rbp - 144]
	jae .Le65e1
	shl rax, 2
	xor ecx, ecx
.Le636d:
	mov r8d, dword ptr [rbp + rcx - 352]
	test sil, sil
	je .Le6381
	mov word ptr [rdx + 2*r11], r8w
	jmp .Le6385
.Le6381:
	mov byte ptr [rdx + r11], r8b
.Le6385:
	add rcx, 4
	inc r11
	cmp rax, rcx
	jne .Le636d
.Le6391:
	sub r9, r12
	add r9, rdi
	mov r12, rdi
	cmp r9, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 112]
	jb .Le5d65
	jmp .Le63d2
.Le63ad:
	cmp r8d, 32
	je .Le63cf
	lea eax, [r8 - 14]
	cmp eax, -6
	jbe .Le5d86
	jmp .Le63cf
.Le63c2:
	cmp byte ptr [rbp - 152], 0
	je .Le5d86
.Le63cf:
	mov rdi, r12
.Le63d2:
	mov qword ptr [rbp - 160], rdi
	test r9, r9
	je .Le65ff
	or ecx, 32
	cmp ecx, 99
	jne .Le63f7
	cmp r9, qword ptr [rbp - 136]
	jb .Le65ff
.Le63f7:
	test bl, bl
	je .Le6404
	cmp ecx, 99
	jne .Le64eb
.Le6404:
	mov r10d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 104]
	lea r11, [rbp - 80]
	jmp .Le6532
.Le641d:
	xor esi, esi
	jmp .Le6437
.Le6421:
	cmp ebx, 117
	mov esi, 16
	mov eax, 10
	cmove esi, eax
	cmp ebx, 100
	cmove esi, eax
.Le6437:
	lea rdi, [rbp - 176]
	mov rdx, qword ptr [rbp - 136]
	call scan_integer_wide
	test dl, 1
	je .Le6659
	cmp byte ptr [rbp - 41], 0
	mov r10d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 104]
	lea r11, [rbp - 80]
	lea rsi, [rbp - 352]
	movdqa xmm7, xmmword ptr [rbp - 208]
	movdqa xmm8, xmmword ptr [rbp - 192]
	je .Le64cd
	mov rcx, rax
	neg rcx
	bt edx, 8
	cmovae rcx, rax
	cmp dword ptr [rbp - 112], 112
	mov eax, 4
	mov edi, dword ptr [rbp - 88]
	cmove edi, eax
	mov qword ptr [rbp - 352], rcx
	cmp edi, 1
	je .Le64fc
	mov edx, 8
	cmp edi, 4
	mov bl, byte ptr [rbp - 41]
	je .Le6504
	xor eax, eax
	cmp edi, 2
	setne al
	lea rdx, [2*rax + 2]
	jmp .Le6504
.Le64cd:
	mov bl, byte ptr [rbp - 41]
	jmp .Le6532
.Le64d2:
	mov r12, r14
.Le64d5:
	mov rdx, rbx
	mov bl, byte ptr [rbp - 41]
.Le64db:
	mov r11d, dword ptr [rbp - 88]
	mov qword ptr [rbp - 160], r12
	jmp .Le5ae8
.Le64eb:
	test sil, sil
	je .Le6559
	mov word ptr [rdx + 2*r11], 0
	jmp .Le6404
.Le64fc:
	mov edx, 1
	mov bl, byte ptr [rbp - 41]
.Le6504:
	mov rdi, qword ptr [rbp - 128]
	call memcpy_import
	mov r10d, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 104]
	lea r11, [rbp - 80]
	movdqa xmm7, xmmword ptr [rbp - 208]
	movdqa xmm8, xmmword ptr [rbp - 192]
.Le6532:
	movzx eax, bl
	add r10d, eax
	mov r12, qword ptr [rbp - 160]
	mov r15, qword ptr [rbp - 176]
	mov r14, qword ptr [rbp - 168]
	mov dword ptr [rbp - 128], 0
	jmp .Le5802
.Le6559:
	mov byte ptr [rdx + r11], 0
	jmp .Le6404
.Le6563:
	cvtsd2ss xmm0, xmm0
	movss dword ptr [rax], xmm0
	jmp .Le6532
.Le656d:
	mov edi, 22
	call set_errno_value
	mov r10d, 4294967295
	jmp .Le659f
.Le657f:
	mov al, 1
	mov r12, r14
.Le6584:
	test r9, r9
	je .Le658c
	mov qword ptr [r9], r12
.Le658c:
	test byte ptr [rbp - 128], 1
	mov ecx, 4294967295
.Le6595:
	cmove ecx, r10d
	test al, al
	cmovne r10d, ecx
.Le659f:
	mov eax, r10d
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le65b4:
	mov al, 1
	jmp .Le6584
.Le65b8:
	test cx, cx
	sete al
	jmp .Le6584
.Le65c0:
	test r9, r9
	je .Le659f
	mov qword ptr [r9], r12
	jmp .Le659f
.Le65ca:
	test r9, r9
	je .Le65d2
	mov qword ptr [r9], r12
.Le65d2:
	test byte ptr [rbp - 128], 1
	mov eax, 4294967295
	cmovne r10d, eax
	jmp .Le659f
.Le65e1:
	cmp qword ptr [rbp - 144], 0
	mov r10d, dword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 72]
	je .Le6638
	test sil, sil
	je .Le6635
	mov word ptr [rdx], 0
	jmp .Le6638
.Le65ff:
	mov al, 1
	cmp rdi, r14
	jae .Le660f
	cmp word ptr [r15 + 2*rdi], 0
	sete al
.Le660f:
	cmp qword ptr [rbp - 72], 0
	je .Le661d
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rcx], rdi
.Le661d:
	xor ecx, ecx
	cmp r9, 1
	sbb ecx, ecx
	mov r10d, dword ptr [rbp - 48]
	or ecx, r10d
	test byte ptr [rbp - 128], 1
	jmp .Le6595
.Le6635:
	mov byte ptr [rdx], 0
.Le6638:
	test rax, rax
	je .Le659f
	mov qword ptr [rax], rdi
	jmp .Le659f
.Le6649:
	cmp qword ptr [rbp - 72], 0
	je .Le666e
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rax], r12
	jmp .Le666e
.Le6659:
	cmp qword ptr [rbp - 72], 0
	je .Le666e
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rcx], rax
.Le666e:
	mov r10d, dword ptr [rbp - 48]
	jmp .Le659f
	.size scan_formatted_input_wide, . - scan_formatted_input_wide
.endif

// Reads the size modifier of a wide format specifier.
.ifndef FROM_C_read_length_modifier_wide
	.section .text.read_length_modifier_wide,"ax",@progbits
	.globl read_length_modifier_wide
	.type read_length_modifier_wide,@function
read_length_modifier_wide:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rdi]
	movzx edx, word ptr [rcx]
	xor eax, eax
	cmp edx, 107
	jg .Le66a9
	cmp edx, 103
	jg .Le66bd
	cmp edx, 73
	je .Le66e1
	cmp edx, 76
	jne .Le674d
	add rcx, 2
	mov eax, 6
	jmp .Le6747
.Le66a9:
	cmp edx, 118
	jg .Le66cc
	cmp edx, 108
	je .Le6707
	cmp edx, 116
	je .Le66d6
	jmp .Le674d
.Le66bd:
	cmp edx, 104
	je .Le6720
	cmp edx, 106
	je .Le66d6
	jmp .Le674d
.Le66cc:
	cmp edx, 119
	je .Le673e
	cmp edx, 122
	jne .Le674d
.Le66d6:
	add rcx, 2
.Le66da:
	mov eax, 4
	jmp .Le6747
.Le66e1:
	lea rdx, [rcx + 2]
	movzx esi, word ptr [rcx + 2]
	cmp esi, 51
	je .Le674f
	mov eax, 4
	cmp esi, 54
	jne .Le674a
	lea rsi, [rcx + 6]
	cmp word ptr [rcx + 4], 52
	cmove rdx, rsi
	jmp .Le674a
.Le6707:
	lea rax, [rcx + 2]
	mov qword ptr [rdi], rax
	mov eax, 3
	cmp word ptr [rcx + 2], 108
	jne .Le674d
	add rcx, 4
	jmp .Le66da
.Le6720:
	lea rax, [rcx + 2]
	mov qword ptr [rdi], rax
	mov eax, 2
	cmp word ptr [rcx + 2], 104
	jne .Le674d
	add rcx, 4
	mov eax, 1
	jmp .Le6747
.Le673e:
	add rcx, 2
	mov eax, 5
.Le6747:
	mov rdx, rcx
.Le674a:
	mov qword ptr [rdi], rdx
.Le674d:
	pop rbp
	ret
.Le674f:
	lea rsi, [rcx + 6]
	xor eax, eax
	cmp word ptr [rcx + 4], 50
	setne al
	cmove rdx, rsi
	shl eax, 2
	jmp .Le674a
	.size read_length_modifier_wide, . - read_length_modifier_wide
.endif

// Reads an integer field from wide input.
.ifndef FROM_C_scan_integer_wide
	.section .text.scan_integer_wide,"ax",@progbits
	.globl scan_integer_wide
	.type scan_integer_wide,@function
scan_integer_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	mov r9, qword ptr [rdi]
	mov rax, qword ptr [rdi + 8]
	mov r8, qword ptr [rdi + 16]
	mov rcx, rax
	sub rcx, r8
	lea r10, [r8 + rdx]
	cmp rcx, rdx
	cmovbe r10, rax
	cmp r8, r10
	jae .Le67f0
	movzx eax, word ptr [r9 + 2*r8]
	cmp eax, 45
	je .Le67f4
	cmp eax, 43
	jne .Le67f0
	xor ecx, ecx
	jmp .Le67f9
.Le67f0:
	xor ecx, ecx
	jmp .Le67fc
.Le67f4:
	mov ecx, 256
.Le67f9:
	inc r8
.Le67fc:
	test esi, 4294967279
	jne .Le689a
	mov rax, r10
	sub rax, r8
	ja .Le681c
	test esi, esi
	mov eax, 10
	cmove esi, eax
	jmp .Le689a
.Le681c:
	cmp word ptr [r9 + 2*r8], 48
	jne .Le6868
	cmp rax, 3
	jb .Le6868
	movzx eax, word ptr [r9 + 2*r8 + 2]
	and eax, -33
	cmp ax, 88
	jne .Le6868
	movzx eax, word ptr [r9 + 2*r8 + 4]
	lea edx, [rax - 48]
	cmp dx, 9
	jbe .Le6858
	or eax, 32
	lea edx, [rax - 97]
	cmp edx, 25
	ja .Le6868
	add eax, -87
	mov edx, eax
.Le6858:
	cmp edx, 15
	ja .Le6868
	add r8, 2
	mov esi, 16
	jmp .Le689a
.Le6868:
	mov eax, 10
	test esi, esi
	cmove esi, eax
	jne .Le689a
	cmp r10, r8
	jbe .Le689a
	movzx eax, word ptr [r9 + 2*r8]
	test ax, ax
	je .Le6895
	xor edx, edx
	cmp ax, 48
	setne dl
	lea esi, [2*rdx + 8]
	jmp .Le689a
.Le6895:
	mov esi, 10
.Le689a:
	cmp r8, r10
	jae .Le6915
	mov r11d, esi
	xor eax, eax
	mov ebx, 99
.Le68a9:
	movzx edx, word ptr [r9 + 2*r8]
	test edx, edx
	je .Le6917
	lea r15d, [rdx - 48]
	cmp r15d, 10
	jb .Le68d0
	or edx, 32
	lea r14d, [rdx - 97]
	add edx, -87
	cmp r14d, 26
	cmovae edx, ebx
	mov r15d, edx
.Le68d0:
	cmp r15d, esi
	jae .Le6917
	mov r14d, 65536
	bt ecx, 16
	jb .Le68fb
	mul r11
	jo .Le68fb
	mov edx, r15d
	xor r14d, r14d
	add rax, rdx
	setb r14b
	and r14d, 1
	shl r14d, 16
.Le68fb:
	and rcx, -16711936
	inc r8
	add rcx, r14
	inc rcx
	cmp r8, r10
	jb .Le68a9
	mov r8, r10
	jmp .Le6917
.Le6915:
	xor eax, eax
.Le6917:
	test cl, 1
	je .Le6920
	mov qword ptr [rdi + 16], r8
.Le6920:
	mov rdx, rcx
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size scan_integer_wide, . - scan_integer_wide
.endif

// Returns the table of formatting functions.
.ifndef FROM_C_get_format_export_table
	.section .text.get_format_export_table,"ax",@progbits
	.globl get_format_export_table
	.type get_format_export_table,@function
get_format_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1f7a50]
	pop rbp
	ret
	int3
	lea rax, [rip + __stdio_common_vsprintf]
	jmp inside_434d7
	lea rax, [rip + __stdio_common_vswprintf]
	jmp inside_434d7
	lea rax, [rip + __stdio_common_vsprintf_s]
	jmp inside_434d7
	lea rax, [rip + __stdio_common_vswprintf_s]
	jmp inside_434d7
	.size get_format_export_table, . - get_format_export_table
.endif

// Forwards to the shared narrow formatting routine.
.ifndef FROM_C___stdio_common_vsnprintf_s
	.section .text.__stdio_common_vsnprintf_s,"ax",@progbits
	.globl __stdio_common_vsnprintf_s
	.type __stdio_common_vsnprintf_s,@function
__stdio_common_vsnprintf_s:
	lea rax, [rip + format_narrow_with_count_limit]
	jmp call_function_with_windows_args
	.size __stdio_common_vsnprintf_s, . - __stdio_common_vsnprintf_s
.endif

// Forwards to the shared wide formatting routine.
.ifndef FROM_C___stdio_common_vsnwprintf_s
	.section .text.__stdio_common_vsnwprintf_s,"ax",@progbits
	.globl __stdio_common_vsnwprintf_s
	.type __stdio_common_vsnwprintf_s,@function
__stdio_common_vsnwprintf_s:
	lea rax, [rip + format_wide_with_count_limit]
	jmp call_function_with_windows_args
	lea rax, [rip + __stdio_common_vsscanf]
	jmp inside_434d7
	lea rax, [rip + __stdio_common_vswscanf]
	jmp inside_434d7
	lea rax, [rip + strtol]
	jmp inside_434d7
	lea rax, [rip + wcstol]
	jmp inside_434d7
	lea rax, [rip + strtoul]
	jmp inside_434d7
	lea rax, [rip + wcstoul]
	jmp inside_434d7
	lea rax, [rip + strtoll]
	jmp inside_434d7
	lea rax, [rip + wcstoll]
	jmp inside_434d7
	lea rax, [rip + strtoull]
	jmp inside_434d7
	lea rax, [rip + wcstoull]
	jmp inside_434d7
	lea rax, [rip + atoi]
	jmp inside_434d7
	lea rax, [rip + _wtoi]
	jmp inside_434d7
	lea rax, [rip + _atoi64]
	jmp inside_434d7
	lea rax, [rip + _wtoi64]
	jmp inside_434d7
	lea rax, [rip + parse_floating_number]
	jmp inside_434d7
	lea rax, [rip + wcstod]
	jmp inside_434d7
	lea rax, [rip + parse_text_to_float]
	jmp inside_434d7
	lea rax, [rip + wcstof]
	jmp inside_434d7
	lea rax, [rip + parse_text_to_double]
	jmp inside_434d7
	lea rax, [rip + parse_wide_text_to_double]
	jmp inside_434d7
	lea rax, [rip + convert_int_to_narrow_digits]
	jmp inside_434d7
	lea rax, [rip + convert_int_to_wide_digits]
	jmp inside_434d7
	lea rax, [rip + _ultoa]
	jmp inside_434d7
	lea rax, [rip + _ultow]
	jmp inside_434d7
	lea rax, [rip + convert_int64_to_narrow_digits]
	jmp inside_434d7
	lea rax, [rip + convert_int64_to_wide_digits]
	jmp inside_434d7
	lea rax, [rip + _ui64toa]
	jmp inside_434d7
	lea rax, [rip + _ui64tow]
	jmp inside_434d7
	lea rax, [rip + _itoa_s]
	jmp inside_434d7
	lea rax, [rip + _itow_s]
	jmp inside_434d7
	lea rax, [rip + _ultoa_s]
	jmp inside_434d7
	lea rax, [rip + _ultow_s]
	jmp inside_434d7
	lea rax, [rip + _i64toa_s]
	jmp inside_434d7
	lea rax, [rip + _i64tow_s]
	jmp inside_434d7
	lea rax, [rip + _ui64toa_s]
	jmp inside_434d7
	lea rax, [rip + _ui64tow_s]
	jmp inside_434d7
	.size __stdio_common_vsnwprintf_s, . - __stdio_common_vsnwprintf_s
.endif

// Formats narrow text into a buffer, ignoring the locale.
.ifndef FROM_C___stdio_common_vsprintf
	.section .text.__stdio_common_vsprintf,"ax",@progbits
	.globl __stdio_common_vsprintf
	.type __stdio_common_vsprintf,@function
__stdio_common_vsprintf:
	push rbp
	mov rbp, rsp
	mov r8, r9
	pop rbp
	jmp format_into_narrow_buffer
	.size __stdio_common_vsprintf, . - __stdio_common_vsprintf
.endif

// Formats wide text into a buffer, ignoring the locale.
.ifndef FROM_C___stdio_common_vswprintf
	.section .text.__stdio_common_vswprintf,"ax",@progbits
	.globl __stdio_common_vswprintf
	.type __stdio_common_vswprintf,@function
__stdio_common_vswprintf:
	push rbp
	mov rbp, rsp
	mov r8, r9
	pop rbp
	jmp format_into_wide_buffer
	.size __stdio_common_vswprintf, . - __stdio_common_vswprintf
.endif

// Checked narrow formatting into a sized buffer.
.ifndef FROM_C___stdio_common_vsprintf_s
	.section .text.__stdio_common_vsprintf_s,"ax",@progbits
	.globl __stdio_common_vsprintf_s
	.type __stdio_common_vsprintf_s,@function
__stdio_common_vsprintf_s:
	push rbp
	mov rbp, rsp
	mov r8, rcx
	mov rcx, rdx
	pop rbp
	jmp format_into_checked_narrow_buffer
	.size __stdio_common_vsprintf_s, . - __stdio_common_vsprintf_s
.endif

// Checked wide formatting into a sized buffer.
.ifndef FROM_C___stdio_common_vswprintf_s
	.section .text.__stdio_common_vswprintf_s,"ax",@progbits
	.globl __stdio_common_vswprintf_s
	.type __stdio_common_vswprintf_s,@function
__stdio_common_vswprintf_s:
	push rbp
	mov rbp, rsp
	mov r8, rcx
	mov rcx, rdx
	pop rbp
	jmp format_into_checked_wide_buffer
	.size __stdio_common_vswprintf_s, . - __stdio_common_vswprintf_s
.endif

// Checked narrow formatting with a maximum count.
.ifndef FROM_C_format_narrow_with_count_limit
	.section .text.format_narrow_with_count_limit,"ax",@progbits
	.globl format_narrow_with_count_limit
	.type format_narrow_with_count_limit,@function
format_narrow_with_count_limit:
	push rbp
	mov rbp, rsp
	mov r9, qword ptr [rbp + 16]
	pop rbp
	jmp format_into_checked_narrow_buffer
	.size format_narrow_with_count_limit, . - format_narrow_with_count_limit
.endif

// Checked wide formatting with a maximum count.
.ifndef FROM_C_format_wide_with_count_limit
	.section .text.format_wide_with_count_limit,"ax",@progbits
	.globl format_wide_with_count_limit
	.type format_wide_with_count_limit,@function
format_wide_with_count_limit:
	push rbp
	mov rbp, rsp
	mov r9, qword ptr [rbp + 16]
	pop rbp
	jmp format_into_checked_wide_buffer
	.size format_wide_with_count_limit, . - format_wide_with_count_limit
.endif

// Scans values from narrow text.
.ifndef FROM_C___stdio_common_vsscanf
	.section .text.__stdio_common_vsscanf,"ax",@progbits
	.globl __stdio_common_vsscanf
	.type __stdio_common_vsscanf,@function
__stdio_common_vsscanf:
	push rbp
	mov rbp, rsp
	mov r8, r9
	xor r9d, r9d
	pop rbp
	jmp scan_formatted_input_narrow
	.size __stdio_common_vsscanf, . - __stdio_common_vsscanf
.endif

// Scans values from wide text.
.ifndef FROM_C___stdio_common_vswscanf
	.section .text.__stdio_common_vswscanf,"ax",@progbits
	.globl __stdio_common_vswscanf
	.type __stdio_common_vswscanf,@function
__stdio_common_vswscanf:
	push rbp
	mov rbp, rsp
	mov r8, r9
	xor r9d, r9d
	pop rbp
	jmp scan_formatted_input_wide
	.size __stdio_common_vswscanf, . - __stdio_common_vswscanf
.endif

// Converts narrow text in a base to a signed 32 bit number.
.ifndef FROM_C_strtol
	.section .text.strtol,"ax",@progbits
	.globl strtol
	.type strtol,@function
strtol:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	cmp edx, 36
	jg .Le6bf7
	cmp edx, 1
	je .Le6bf7
	mov r14, rdi
	test rdi, rdi
	je .Le6bf7
	test edx, edx
	js .Le6bf7
	mov rbx, rsi
	mov qword ptr [rbp - 40], r14
	mov qword ptr [rbp - 32], -1
	xor eax, eax
.Le6bd8:
	movzx ecx, byte ptr [r14 + rax]
	lea esi, [rcx - 9]
	cmp esi, 5
	jae .Le6bf0
.Le6be5:
	inc rax
	cmp rax, -1
	jne .Le6bd8
	jmp .Le6c05
.Le6bf0:
	cmp ecx, 32
	je .Le6be5
	jmp .Le6c0c
.Le6bf7:
	mov edi, 22
	call set_errno_value
	xor ecx, ecx
	jmp .Le6c83
.Le6c05:
	mov rax, -1
.Le6c0c:
	lea rdi, [rbp - 40]
	mov qword ptr [rdi + 16], rax
	mov esi, edx
	mov rdx, -1
	call scan_integer_narrow
	test rbx, rbx
	je .Le6c39
	mov ecx, edx
	and ecx, 1
	neg rcx
	and rcx, qword ptr [rbp - 24]
	add r14, rcx
	mov qword ptr [rbx], r14
.Le6c39:
	mov ebx, edx
	and ebx, 256
	mov r14d, ebx
	shr r14d, 8
	bt edx, 16
	jb .Le6c66
	lea rcx, [r14 + 2147483647]
	cmp rax, rcx
	ja .Le6c66
	mov ecx, eax
	neg ecx
	test rbx, rbx
	cmove ecx, eax
	jmp .Le6c83
.Le6c66:
	mov edi, 34
	call set_errno_value
	xor r14d, 2147483649
	test rbx, rbx
	mov ecx, 2147483647
	cmovne ecx, r14d
.Le6c83:
	mov eax, ecx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size strtol, . - strtol
.endif

// Converts wide text in a base to a signed 32 bit number.
.ifndef FROM_C_wcstol
	.section .text.wcstol,"ax",@progbits
	.globl wcstol
	.type wcstol,@function
wcstol:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	cmp edx, 36
	jg .Le6cdf
	cmp edx, 1
	je .Le6cdf
	mov r14, rdi
	test rdi, rdi
	je .Le6cdf
	test edx, edx
	js .Le6cdf
	mov rbx, rsi
	mov qword ptr [rbp - 40], r14
	mov qword ptr [rbp - 32], -1
	xor eax, eax
.Le6cc0:
	movzx ecx, word ptr [r14 + 2*rax]
	lea esi, [rcx - 9]
	cmp esi, 5
	jae .Le6cd8
.Le6ccd:
	inc rax
	cmp rax, -1
	jne .Le6cc0
	jmp .Le6ced
.Le6cd8:
	cmp ecx, 32
	je .Le6ccd
	jmp .Le6cf4
.Le6cdf:
	mov edi, 22
	call set_errno_value
	xor ecx, ecx
	jmp .Le6d6c
.Le6ced:
	mov rax, -1
.Le6cf4:
	lea rdi, [rbp - 40]
	mov qword ptr [rdi + 16], rax
	mov esi, edx
	mov rdx, -1
	call scan_integer_wide
	test rbx, rbx
	je .Le6d22
	mov ecx, edx
	and ecx, 1
	neg rcx
	and rcx, qword ptr [rbp - 24]
	lea rcx, [r14 + 2*rcx]
	mov qword ptr [rbx], rcx
.Le6d22:
	mov ebx, edx
	and ebx, 256
	mov r14d, ebx
	shr r14d, 8
	bt edx, 16
	jb .Le6d4f
	lea rcx, [r14 + 2147483647]
	cmp rax, rcx
	ja .Le6d4f
	mov ecx, eax
	neg ecx
	test rbx, rbx
	cmove ecx, eax
	jmp .Le6d6c
.Le6d4f:
	mov edi, 34
	call set_errno_value
	xor r14d, 2147483649
	test rbx, rbx
	mov ecx, 2147483647
	cmovne ecx, r14d
.Le6d6c:
	mov eax, ecx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size wcstol, . - wcstol
.endif

// Converts narrow text to an unsigned 32 bit number.
.ifndef FROM_C_strtoul
	.section .text.strtoul,"ax",@progbits
	.globl strtoul
	.type strtoul,@function
strtoul:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	cmp edx, 36
	jg .Le6dc8
	cmp edx, 1
	je .Le6dc8
	mov r14, rdi
	test rdi, rdi
	je .Le6dc8
	test edx, edx
	js .Le6dc8
	mov rbx, rsi
	mov qword ptr [rbp - 40], r14
	mov qword ptr [rbp - 32], -1
	xor eax, eax
.Le6da9:
	movzx ecx, byte ptr [r14 + rax]
	lea esi, [rcx - 9]
	cmp esi, 5
	jae .Le6dc1
.Le6db6:
	inc rax
	cmp rax, -1
	jne .Le6da9
	jmp .Le6dd6
.Le6dc1:
	cmp ecx, 32
	je .Le6db6
	jmp .Le6ddd
.Le6dc8:
	mov edi, 22
	call set_errno_value
	xor ecx, ecx
	jmp .Le6e35
.Le6dd6:
	mov rax, -1
.Le6ddd:
	lea rdi, [rbp - 40]
	mov qword ptr [rdi + 16], rax
	mov esi, edx
	mov rdx, -1
	call scan_integer_narrow
	test rbx, rbx
	je .Le6e0a
	mov ecx, edx
	and ecx, 1
	neg rcx
	and rcx, qword ptr [rbp - 24]
	add r14, rcx
	mov qword ptr [rbx], r14
.Le6e0a:
	bt edx, 16
	jb .Le6e26
	mov rcx, rax
	shr rcx, 32
	jne .Le6e26
	mov ecx, eax
	neg ecx
	bt edx, 8
	cmovae ecx, eax
	jmp .Le6e35
.Le6e26:
	mov edi, 34
	call set_errno_value
	mov ecx, 4294967295
.Le6e35:
	mov eax, ecx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size strtoul, . - strtoul
.endif

// Converts wide text to an unsigned 32 bit number.
.ifndef FROM_C_wcstoul
	.section .text.wcstoul,"ax",@progbits
	.globl wcstoul
	.type wcstoul,@function
wcstoul:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	cmp edx, 36
	jg .Le6e91
	cmp edx, 1
	je .Le6e91
	mov r14, rdi
	test rdi, rdi
	je .Le6e91
	test edx, edx
	js .Le6e91
	mov rbx, rsi
	mov qword ptr [rbp - 40], r14
	mov qword ptr [rbp - 32], -1
	xor eax, eax
.Le6e72:
	movzx ecx, word ptr [r14 + 2*rax]
	lea esi, [rcx - 9]
	cmp esi, 5
	jae .Le6e8a
.Le6e7f:
	inc rax
	cmp rax, -1
	jne .Le6e72
	jmp .Le6e9f
.Le6e8a:
	cmp ecx, 32
	je .Le6e7f
	jmp .Le6ea6
.Le6e91:
	mov edi, 22
	call set_errno_value
	xor ecx, ecx
	jmp .Le6eff
.Le6e9f:
	mov rax, -1
.Le6ea6:
	lea rdi, [rbp - 40]
	mov qword ptr [rdi + 16], rax
	mov esi, edx
	mov rdx, -1
	call scan_integer_wide
	test rbx, rbx
	je .Le6ed4
	mov ecx, edx
	and ecx, 1
	neg rcx
	and rcx, qword ptr [rbp - 24]
	lea rcx, [r14 + 2*rcx]
	mov qword ptr [rbx], rcx
.Le6ed4:
	bt edx, 16
	jb .Le6ef0
	mov rcx, rax
	shr rcx, 32
	jne .Le6ef0
	mov ecx, eax
	neg ecx
	bt edx, 8
	cmovae ecx, eax
	jmp .Le6eff
.Le6ef0:
	mov edi, 34
	call set_errno_value
	mov ecx, 4294967295
.Le6eff:
	mov eax, ecx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size wcstoul, . - wcstoul
.endif

// Converts narrow text to a signed 64 bit number.
.ifndef FROM_C_strtoll
	.section .text.strtoll,"ax",@progbits
	.globl strtoll
	.type strtoll,@function
strtoll:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	cmp edx, 36
	jg .Le6f5d
	cmp edx, 1
	je .Le6f5d
	mov r14, rdi
	test rdi, rdi
	je .Le6f5d
	test edx, edx
	js .Le6f5d
	mov rbx, rsi
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 40], -1
	xor eax, eax
.Le6f3e:
	movzx ecx, byte ptr [r14 + rax]
	lea esi, [rcx - 9]
	cmp esi, 5
	jae .Le6f56
.Le6f4b:
	inc rax
	cmp rax, -1
	jne .Le6f3e
	jmp .Le6f6e
.Le6f56:
	cmp ecx, 32
	je .Le6f4b
	jmp .Le6f75
.Le6f5d:
	mov edi, 22
	call set_errno_value
	xor ecx, ecx
	jmp .Le6ff4
.Le6f6e:
	mov rax, -1
.Le6f75:
	lea rdi, [rbp - 48]
	mov qword ptr [rdi + 16], rax
	mov esi, edx
	mov rdx, -1
	call scan_integer_narrow
	test rbx, rbx
	je .Le6fa2
	mov ecx, edx
	and ecx, 1
	neg rcx
	and rcx, qword ptr [rbp - 32]
	add r14, rcx
	mov qword ptr [rbx], r14
.Le6fa2:
	movabs rbx, 9223372036854775807
	mov r14d, edx
	and r14d, 256
	mov r15d, r14d
	shr r15d, 8
	bt edx, 16
	jb .Le6fdb
	lea rcx, [r15 + rbx]
	cmp rax, rcx
	ja .Le6fdb
	mov rcx, rax
	neg rcx
	test r14, r14
	cmove rcx, rax
	jmp .Le6ff4
.Le6fdb:
	mov edi, 34
	call set_errno_value
	neg r15
	test r14, r14
	lea rcx, [rbx + r15 + 2]
	cmove rcx, rbx
.Le6ff4:
	mov rax, rcx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size strtoll, . - strtoll
.endif

// Converts wide text to a signed 64 bit number.
.ifndef FROM_C_wcstoll
	.section .text.wcstoll,"ax",@progbits
	.globl wcstoll
	.type wcstoll,@function
wcstoll:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	cmp edx, 36
	jg .Le7055
	cmp edx, 1
	je .Le7055
	mov r14, rdi
	test rdi, rdi
	je .Le7055
	test edx, edx
	js .Le7055
	mov rbx, rsi
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 40], -1
	xor eax, eax
.Le7036:
	movzx ecx, word ptr [r14 + 2*rax]
	lea esi, [rcx - 9]
	cmp esi, 5
	jae .Le704e
.Le7043:
	inc rax
	cmp rax, -1
	jne .Le7036
	jmp .Le7066
.Le704e:
	cmp ecx, 32
	je .Le7043
	jmp .Le706d
.Le7055:
	mov edi, 22
	call set_errno_value
	xor ecx, ecx
	jmp .Le70ed
.Le7066:
	mov rax, -1
.Le706d:
	lea rdi, [rbp - 48]
	mov qword ptr [rdi + 16], rax
	mov esi, edx
	mov rdx, -1
	call scan_integer_wide
	test rbx, rbx
	je .Le709b
	mov ecx, edx
	and ecx, 1
	neg rcx
	and rcx, qword ptr [rbp - 32]
	lea rcx, [r14 + 2*rcx]
	mov qword ptr [rbx], rcx
.Le709b:
	movabs rbx, 9223372036854775807
	mov r14d, edx
	and r14d, 256
	mov r15d, r14d
	shr r15d, 8
	bt edx, 16
	jb .Le70d4
	lea rcx, [r15 + rbx]
	cmp rax, rcx
	ja .Le70d4
	mov rcx, rax
	neg rcx
	test r14, r14
	cmove rcx, rax
	jmp .Le70ed
.Le70d4:
	mov edi, 34
	call set_errno_value
	neg r15
	test r14, r14
	lea rcx, [rbx + r15 + 2]
	cmove rcx, rbx
.Le70ed:
	mov rax, rcx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size wcstoll, . - wcstoll
.endif

// Converts narrow text to an unsigned 64 bit number.
.ifndef FROM_C_strtoull
	.section .text.strtoull,"ax",@progbits
	.globl strtoull
	.type strtoull,@function
strtoull:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	cmp edx, 36
	jg .Le714c
	cmp edx, 1
	je .Le714c
	mov r14, rdi
	test rdi, rdi
	je .Le714c
	test edx, edx
	js .Le714c
	mov rbx, rsi
	mov qword ptr [rbp - 40], r14
	mov qword ptr [rbp - 32], -1
	xor eax, eax
.Le712d:
	movzx ecx, byte ptr [r14 + rax]
	lea esi, [rcx - 9]
	cmp esi, 5
	jae .Le7145
.Le713a:
	inc rax
	cmp rax, -1
	jne .Le712d
	jmp .Le715a
.Le7145:
	cmp ecx, 32
	je .Le713a
	jmp .Le7161
.Le714c:
	mov edi, 22
	call set_errno_value
	xor ecx, ecx
	jmp .Le71b5
.Le715a:
	mov rax, -1
.Le7161:
	lea rdi, [rbp - 40]
	mov qword ptr [rdi + 16], rax
	mov esi, edx
	mov rdx, -1
	call scan_integer_narrow
	test rbx, rbx
	je .Le718e
	mov ecx, edx
	and ecx, 1
	neg rcx
	and rcx, qword ptr [rbp - 24]
	add r14, rcx
	mov qword ptr [rbx], r14
.Le718e:
	bt edx, 16
	jb .Le71a4
	mov rcx, rax
	neg rcx
	bt edx, 8
	cmovae rcx, rax
	jmp .Le71b5
.Le71a4:
	mov edi, 34
	call set_errno_value
	mov rcx, -1
.Le71b5:
	mov rax, rcx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size strtoull, . - strtoull
.endif

// Converts wide text to an unsigned 64 bit number.
.ifndef FROM_C_wcstoull
	.section .text.wcstoull,"ax",@progbits
	.globl wcstoull
	.type wcstoull,@function
wcstoull:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	cmp edx, 36
	jg .Le7212
	cmp edx, 1
	je .Le7212
	mov r14, rdi
	test rdi, rdi
	je .Le7212
	test edx, edx
	js .Le7212
	mov rbx, rsi
	mov qword ptr [rbp - 40], r14
	mov qword ptr [rbp - 32], -1
	xor eax, eax
.Le71f3:
	movzx ecx, word ptr [r14 + 2*rax]
	lea esi, [rcx - 9]
	cmp esi, 5
	jae .Le720b
.Le7200:
	inc rax
	cmp rax, -1
	jne .Le71f3
	jmp .Le7220
.Le720b:
	cmp ecx, 32
	je .Le7200
	jmp .Le7227
.Le7212:
	mov edi, 22
	call set_errno_value
	xor ecx, ecx
	jmp .Le727c
.Le7220:
	mov rax, -1
.Le7227:
	lea rdi, [rbp - 40]
	mov qword ptr [rdi + 16], rax
	mov esi, edx
	mov rdx, -1
	call scan_integer_wide
	test rbx, rbx
	je .Le7255
	mov ecx, edx
	and ecx, 1
	neg rcx
	and rcx, qword ptr [rbp - 24]
	lea rcx, [r14 + 2*rcx]
	mov qword ptr [rbx], rcx
.Le7255:
	bt edx, 16
	jb .Le726b
	mov rcx, rax
	neg rcx
	bt edx, 8
	cmovae rcx, rax
	jmp .Le727c
.Le726b:
	mov edi, 34
	call set_errno_value
	mov rcx, -1
.Le727c:
	mov rax, rcx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size wcstoull, . - wcstoull
.endif

// Converts narrow decimal text to an int.
.ifndef FROM_C_atoi
	.section .text.atoi,"ax",@progbits
	.globl atoi
	.type atoi,@function
atoi:
	push rbp
	mov rbp, rsp
	xor esi, esi
	mov edx, 10
	pop rbp
	jmp strtol
	.size atoi, . - atoi
.endif

// Converts wide decimal text to an int.
.ifndef FROM_C__wtoi
	.section .text._wtoi,"ax",@progbits
	.globl _wtoi
	.type _wtoi,@function
_wtoi:
	push rbp
	mov rbp, rsp
	xor esi, esi
	mov edx, 10
	pop rbp
	jmp wcstol
	.size _wtoi, . - _wtoi
.endif

// Converts narrow decimal text to a 64 bit number.
.ifndef FROM_C__atoi64
	.section .text._atoi64,"ax",@progbits
	.globl _atoi64
	.type _atoi64,@function
_atoi64:
	push rbp
	mov rbp, rsp
	xor esi, esi
	mov edx, 10
	pop rbp
	jmp strtoll
	.size _atoi64, . - _atoi64
.endif

// Converts wide decimal text to a 64 bit number.
.ifndef FROM_C__wtoi64
	.section .text._wtoi64,"ax",@progbits
	.globl _wtoi64
	.type _wtoi64,@function
_wtoi64:
	push rbp
	mov rbp, rsp
	xor esi, esi
	mov edx, 10
	pop rbp
	jmp wcstoll
	.size _wtoi64, . - _wtoi64
.endif

// Reads a floating point number from narrow text.
.ifndef FROM_C_parse_floating_number
	.section .text.parse_floating_number,"ax",@progbits
	.globl parse_floating_number
	.type parse_floating_number,@function
parse_floating_number:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call import_thunk_libc_600
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_e72e8
inside_e72e8:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	movabs rax, 43984760094208
.Le72fa:
	movzx ecx, byte ptr [rdi]
	cmp rcx, 48
	ja .Le7331
	bt rax, rcx
	jae .Le730e
	inc rdi
	jmp .Le72fa
.Le730e:
	cmp rcx, 48
	jne .Le7331
	mov al, byte ptr [rdi + 1]
	and al, -33
	xor ecx, ecx
	cmp al, 88
	sete cl
	mov edx, 16
	mov eax, 10
	cmove eax, edx
	add ecx, ecx
	jmp .Le7338
.Le7331:
	mov eax, 10
	xor ecx, ecx
.Le7338:
	add rdi, rcx
	xor edx, edx
	mov ecx, 99
.Le7342:
	movsx esi, byte ptr [rdi]
	cmp esi, 46
	je .Le7376
	lea r8d, [rsi - 48]
	cmp r8b, 9
	ja .Le735a
	lea r8d, [rsi - 48]
	jmp .Le7371
.Le735a:
	mov r8d, esi
	or r8d, 32
	lea r9d, [r8 - 97]
	add r8d, -87
	cmp r9d, 26
	cmovae r8d, ecx
.Le7371:
	cmp r8d, eax
	jae .Le7392
.Le7376:
	mov r8b, 1
	test dl, 1
	jne .Le738a
	add sil, -46
	test sil, -3
	setne r8b
.Le738a:
	inc rdi
	mov edx, r8d
	jmp .Le7342
.Le7392:
	test dl, 1
	je .Le73cf
	movq rax, xmm0
	btr rax, 63
	movabs rcx, 9218868437227405312
	cmp rax, rcx
	setne cl
	test rax, rax
	setne al
	test al, cl
	jne .Le73cf
	mov edi, 34
	movq qword ptr [rbp - 8], xmm0
	call set_errno_value
	movq xmm0, qword ptr [rbp - 8]
.Le73cf:
	add rsp, 16
	pop rbp
	ret
	.size parse_floating_number, . - parse_floating_number
.endif

// Narrows wide text, parses a floating number and returns the end.
.ifndef FROM_C_wcstod
	.section .text.wcstod,"ax",@progbits
	.globl wcstod
	.type wcstod,@function
wcstod:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_e73df
inside_e73df:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1224
	mov rbx, rsi
	mov r14, rdi
	movzx eax, word ptr [rdi]
	lea ecx, [rax - 1]
	cmp cx, 126
	ja .Le742c
	xor edx, edx
.Le7403:
	cmp rdx, 1199
	je .Le7430
	lea rcx, [rdx + 1]
	mov byte ptr [rbp + rdx - 1248], al
	movzx eax, word ptr [r14 + 2*rdx + 2]
	mov esi, eax
	dec esi
	mov rdx, rcx
	cmp si, 127
	jb .Le7403
	jmp .Le7435
.Le742c:
	xor ecx, ecx
	jmp .Le7435
.Le7430:
	mov ecx, 1199
.Le7435:
	mov byte ptr [rbp + rcx - 1248], 0
	lea r15, [rbp - 1248]
	lea rsi, [rbp - 40]
	mov rdi, r15
	call import_thunk_libc_600
	movsd qword ptr [rbp - 32], xmm0
	mov rdi, r15
	call inside_e72e8
	test rbx, rbx
	je .Le7470
	mov rax, qword ptr [rbp - 40]
	sub rax, r15
	lea rax, [r14 + 2*rax]
	mov qword ptr [rbx], rax
.Le7470:
	movsd xmm0, qword ptr [rbp - 32]
	add rsp, 1224
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size wcstod, . - wcstod
.endif

// Unsure: parses text and returns a float.
.ifndef FROM_C_parse_text_to_float
	.section .text.parse_text_to_float,"ax",@progbits
	.globl parse_text_to_float
	.type parse_text_to_float,@function
parse_text_to_float:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call import_thunk_libc_5f8
	movss dword ptr [rbp - 12], xmm0
	cvtss2sd xmm0, xmm0
	mov rdi, rbx
	call inside_e72e8
	movss xmm0, dword ptr [rbp - 12]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size parse_text_to_float, . - parse_text_to_float
.endif

// Unsure: parses a number as float and checks its range.
.ifndef FROM_C_wcstof
	.section .text.wcstof,"ax",@progbits
	.globl wcstof
	.type wcstof,@function
wcstof:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	call inside_e73df
	cvtsd2ss xmm2, xmm0
	movaps xmm1, xmmword ptr [rip + block_16bde0]
	andps xmm1, xmm2
	ucomiss xmm1, dword ptr [rip + int_16c7dc]
	jae .Le74e3
	xorps xmm1, xmm1
	ucomisd xmm0, xmm1
	je .Le74f5
	xorps xmm0, xmm0
	ucomiss xmm2, xmm0
	jne .Le74f5
.Le74e3:
	mov edi, 34
	movaps xmmword ptr [rbp - 16], xmm2
	call set_errno_value
	movaps xmm2, xmmword ptr [rbp - 16]
.Le74f5:
	movaps xmm0, xmm2
	add rsp, 16
	pop rbp
	ret
	.size wcstof, . - wcstof
.endif

// Unsure: small wrapper around the number parser.
.ifndef FROM_C_parse_text_to_double
	.section .text.parse_text_to_double,"ax",@progbits
	.globl parse_text_to_double
	.type parse_text_to_double,@function
parse_text_to_double:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	xor esi, esi
	call import_thunk_libc_600
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp inside_e72e8
	.size parse_text_to_double, . - parse_text_to_double
.endif

// Unsure: small wrapper around the wide number parser.
.ifndef FROM_C_parse_wide_text_to_double
	.section .text.parse_wide_text_to_double,"ax",@progbits
	.globl parse_wide_text_to_double
	.type parse_wide_text_to_double,@function
parse_wide_text_to_double:
	push rbp
	mov rbp, rsp
	xor esi, esi
	pop rbp
	jmp inside_e73df
	.size parse_wide_text_to_double, . - parse_wide_text_to_double
.endif

// Writes a signed 32 bit number in any base as narrow text.
.ifndef FROM_C_convert_int_to_narrow_digits
	.section .text.convert_int_to_narrow_digits,"ax",@progbits
	.globl convert_int_to_narrow_digits
	.type convert_int_to_narrow_digits,@function
convert_int_to_narrow_digits:
	push rbp
	mov rbp, rsp
	cmp edx, 10
	sete al
	test edi, edi
	sets r8b
	and r8b, al
	movsxd rax, edi
	mov ecx, eax
	neg rax
	test r8b, r8b
	cmovne rcx, rax
	mov r9d, edx
	xor edi, edi
	lea r10, [rip + a0123456789abcd_1]
.Le7556:
	mov rax, rcx
	xor edx, edx
	div r9
	mov dl, byte ptr [rdx + r10]
	mov byte ptr [rbp + rdi - 80], dl
	inc rdi
	cmp rcx, r9
	mov rcx, rax
	jae .Le7556
	test r8b, r8b
	je .Le7580
	mov eax, edi
	inc rdi
	mov byte ptr [rbp + rax - 80], 45
.Le7580:
	movsxd rax, edi
	mov rcx, rsi
.Le7586:
	mov dl, byte ptr [rbp + rax - 81]
	mov byte ptr [rcx], dl
	inc rcx
	dec rax
	jne .Le7586
	mov byte ptr [rcx], 0
	mov rax, rsi
	pop rbp
	ret
	.size convert_int_to_narrow_digits, . - convert_int_to_narrow_digits
.endif

// Writes a signed 32 bit number in any base as wide text.
.ifndef FROM_C_convert_int_to_wide_digits
	.section .text.convert_int_to_wide_digits,"ax",@progbits
	.globl convert_int_to_wide_digits
	.type convert_int_to_wide_digits,@function
convert_int_to_wide_digits:
	push rbp
	mov rbp, rsp
	cmp edx, 10
	sete al
	test edi, edi
	sets r8b
	and r8b, al
	movsxd rax, edi
	mov ecx, eax
	neg rax
	test r8b, r8b
	cmovne rcx, rax
	mov r9d, edx
	xor edi, edi
	lea r10, [rip + a0123456789abcd_1]
.Le75ca:
	mov rax, rcx
	xor edx, edx
	div r9
	mov dl, byte ptr [rdx + r10]
	mov byte ptr [rbp + rdi - 80], dl
	inc rdi
	cmp rcx, r9
	mov rcx, rax
	jae .Le75ca
	test r8b, r8b
	je .Le75f4
	mov eax, edi
	inc rdi
	mov byte ptr [rbp + rax - 80], 45
.Le75f4:
	movsxd rax, edi
	mov rcx, rsi
.Le75fa:
	movsx edx, byte ptr [rbp + rax - 81]
	mov word ptr [rcx], dx
	add rcx, 2
	dec rax
	jne .Le75fa
	mov word ptr [rcx], 0
	mov rax, rsi
	pop rbp
	ret
	.size convert_int_to_wide_digits, . - convert_int_to_wide_digits
.endif

// Writes an unsigned 32 bit number as narrow text.
.ifndef FROM_C__ultoa
	.section .text._ultoa,"ax",@progbits
	.globl _ultoa
	.type _ultoa,@function
_ultoa:
	push rbp
	mov rbp, rsp
	mov ecx, edi
	mov r8d, edx
	xor edi, edi
	lea r9, [rip + a0123456789abcd_1]
.Le7627:
	mov rax, rcx
	xor edx, edx
	div r8
	mov dl, byte ptr [rdx + r9]
	mov byte ptr [rbp + rdi - 80], dl
	inc rdi
	cmp rcx, r8
	mov rcx, rax
	jae .Le7627
	movsxd rax, edi
	dec rax
	mov rcx, rsi
	mov rdx, rax
.Le764e:
	mov dil, byte ptr [rbp + rax - 80]
	mov byte ptr [rcx], dil
	inc rcx
	dec rdx
	test eax, eax
	mov rax, rdx
	jne .Le764e
	mov byte ptr [rcx], 0
	mov rax, rsi
	pop rbp
	ret
	.size _ultoa, . - _ultoa
.endif

// Writes an unsigned 32 bit number as wide text.
.ifndef FROM_C__ultow
	.section .text._ultow,"ax",@progbits
	.globl _ultow
	.type _ultow,@function
_ultow:
	push rbp
	mov rbp, rsp
	mov ecx, edi
	mov r8d, edx
	xor edi, edi
	lea r9, [rip + a0123456789abcd_1]
.Le767d:
	mov rax, rcx
	xor edx, edx
	div r8
	mov dl, byte ptr [rdx + r9]
	mov byte ptr [rbp + rdi - 80], dl
	inc rdi
	cmp rcx, r8
	mov rcx, rax
	jae .Le767d
	movsxd rax, edi
	dec rax
	mov rcx, rsi
	mov rdx, rax
.Le76a4:
	movsx edi, byte ptr [rbp + rax - 80]
	mov word ptr [rcx], di
	add rcx, 2
	dec rdx
	test eax, eax
	mov rax, rdx
	jne .Le76a4
	mov word ptr [rcx], 0
	mov rax, rsi
	pop rbp
	ret
	.size _ultow, . - _ultow
.endif

// Writes a signed 64 bit number as narrow text.
.ifndef FROM_C_convert_int64_to_narrow_digits
	.section .text.convert_int64_to_narrow_digits,"ax",@progbits
	.globl convert_int64_to_narrow_digits
	.type convert_int64_to_narrow_digits,@function
convert_int64_to_narrow_digits:
	push rbp
	mov rbp, rsp
	cmp edx, 10
	sete al
	test rdi, rdi
	sets r8b
	and r8b, al
	mov rcx, rdi
	neg rcx
	test r8b, r8b
	cmove rcx, rdi
	mov r9d, edx
	xor edi, edi
	lea r10, [rip + a0123456789abcd_1]
.Le76f1:
	mov rax, rcx
	xor edx, edx
	div r9
	mov dl, byte ptr [rdx + r10]
	mov byte ptr [rbp + rdi - 80], dl
	inc rdi
	cmp rcx, r9
	mov rcx, rax
	jae .Le76f1
	test r8b, r8b
	je .Le771b
	mov eax, edi
	inc rdi
	mov byte ptr [rbp + rax - 80], 45
.Le771b:
	movsxd rax, edi
	mov rcx, rsi
.Le7721:
	mov dl, byte ptr [rbp + rax - 81]
	mov byte ptr [rcx], dl
	inc rcx
	dec rax
	jne .Le7721
	mov byte ptr [rcx], 0
	mov rax, rsi
	pop rbp
	ret
	.size convert_int64_to_narrow_digits, . - convert_int64_to_narrow_digits
.endif

// Writes a signed 64 bit number as wide text.
.ifndef FROM_C_convert_int64_to_wide_digits
	.section .text.convert_int64_to_wide_digits,"ax",@progbits
	.globl convert_int64_to_wide_digits
	.type convert_int64_to_wide_digits,@function
convert_int64_to_wide_digits:
	push rbp
	mov rbp, rsp
	cmp edx, 10
	sete al
	test rdi, rdi
	sets r8b
	and r8b, al
	mov rcx, rdi
	neg rcx
	test r8b, r8b
	cmove rcx, rdi
	mov r9d, edx
	xor edi, edi
	lea r10, [rip + a0123456789abcd_1]
.Le7764:
	mov rax, rcx
	xor edx, edx
	div r9
	mov dl, byte ptr [rdx + r10]
	mov byte ptr [rbp + rdi - 80], dl
	inc rdi
	cmp rcx, r9
	mov rcx, rax
	jae .Le7764
	test r8b, r8b
	je .Le778e
	mov eax, edi
	inc rdi
	mov byte ptr [rbp + rax - 80], 45
.Le778e:
	movsxd rax, edi
	mov rcx, rsi
.Le7794:
	movsx edx, byte ptr [rbp + rax - 81]
	mov word ptr [rcx], dx
	add rcx, 2
	dec rax
	jne .Le7794
	mov word ptr [rcx], 0
	mov rax, rsi
	pop rbp
	ret
	.size convert_int64_to_wide_digits, . - convert_int64_to_wide_digits
.endif

// Writes an unsigned 64 bit number as narrow text.
.ifndef FROM_C__ui64toa
	.section .text._ui64toa,"ax",@progbits
	.globl _ui64toa
	.type _ui64toa,@function
_ui64toa:
	push rbp
	mov rbp, rsp
	mov r8d, edx
	xor ecx, ecx
	lea r9, [rip + a0123456789abcd_1]
.Le77bf:
	mov rax, rdi
	xor edx, edx
	div r8
	mov dl, byte ptr [rdx + r9]
	mov byte ptr [rbp + rcx - 80], dl
	inc rcx
	cmp rdi, r8
	mov rdi, rax
	jae .Le77bf
	movsxd rax, ecx
	dec rax
	mov rcx, rsi
	mov rdx, rax
.Le77e6:
	mov dil, byte ptr [rbp + rax - 80]
	mov byte ptr [rcx], dil
	inc rcx
	dec rdx
	test eax, eax
	mov rax, rdx
	jne .Le77e6
	mov byte ptr [rcx], 0
	mov rax, rsi
	pop rbp
	ret
	.size _ui64toa, . - _ui64toa
.endif

// Writes an unsigned 64 bit number as wide text.
.ifndef FROM_C__ui64tow
	.section .text._ui64tow,"ax",@progbits
	.globl _ui64tow
	.type _ui64tow,@function
_ui64tow:
	push rbp
	mov rbp, rsp
	mov r8d, edx
	xor ecx, ecx
	lea r9, [rip + a0123456789abcd_1]
.Le7813:
	mov rax, rdi
	xor edx, edx
	div r8
	mov dl, byte ptr [rdx + r9]
	mov byte ptr [rbp + rcx - 80], dl
	inc rcx
	cmp rdi, r8
	mov rdi, rax
	jae .Le7813
	movsxd rax, ecx
	dec rax
	mov rcx, rsi
	mov rdx, rax
.Le783a:
	movsx edi, byte ptr [rbp + rax - 80]
	mov word ptr [rcx], di
	add rcx, 2
	dec rdx
	test eax, eax
	mov rax, rdx
	jne .Le783a
	mov word ptr [rcx], 0
	mov rax, rsi
	pop rbp
	ret
	.size _ui64tow, . - _ui64tow
.endif

// Checked conversion of an int to narrow text.
.ifndef FROM_C__itoa_s
	.section .text._itoa_s,"ax",@progbits
	.globl _itoa_s
	.type _itoa_s,@function
_itoa_s:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	test rsi, rsi
	je .Le78ae
	mov r14, rdx
	test rdx, rdx
	je .Le78ae
	lea eax, [rcx - 37]
	cmp eax, -36
	jbe .Le78ae
	mov rbx, rsi
	lea rsi, [rbp - 96]
	mov edx, ecx
	call convert_int_to_narrow_digits
	xor edx, edx
.Le788a:
	cmp byte ptr [rbp + rdx - 96], 0
	lea rdx, [rdx + 1]
	jne .Le788a
	lea rax, [rdx - 1]
	cmp rax, r14
	jae .Le78c0
	lea rsi, [rbp - 96]
	mov rdi, rbx
	call memcpy_import
	xor eax, eax
	jmp .Le78cd
.Le78ae:
	mov edi, 22
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	jmp set_errno_value
.Le78c0:
	mov byte ptr [rbx], 0
	mov edi, 34
	call set_errno_value
.Le78cd:
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
	.size _itoa_s, . - _itoa_s
.endif

// Checked conversion of an int to wide text.
.ifndef FROM_C__itow_s
	.section .text._itow_s,"ax",@progbits
	.globl _itow_s
	.type _itow_s,@function
_itow_s:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	test rsi, rsi
	je .Le793d
	mov r14, rdx
	test rdx, rdx
	je .Le793d
	lea eax, [rcx - 37]
	cmp eax, -36
	jbe .Le793d
	mov rbx, rsi
	lea rsi, [rbp - 160]
	mov edx, ecx
	call convert_int_to_wide_digits
	xor ecx, ecx
.Le790c:
	mov rax, rcx
	inc rcx
	cmp word ptr [rbp + 2*rax - 160], 0
	jne .Le790c
	cmp rax, r14
	jae .Le7952
	lea rdx, [2*rax + 2]
	lea rsi, [rbp - 160]
	mov rdi, rbx
	call memcpy_import
	xor eax, eax
	jmp .Le7961
.Le793d:
	mov edi, 22
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	jmp set_errno_value
.Le7952:
	mov word ptr [rbx], 0
	mov edi, 34
	call set_errno_value
.Le7961:
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	ret
	.size _itow_s, . - _itow_s
.endif

// Checked conversion of an unsigned int to narrow text.
.ifndef FROM_C__ultoa_s
	.section .text._ultoa_s,"ax",@progbits
	.globl _ultoa_s
	.type _ultoa_s,@function
_ultoa_s:
	push rbp
	mov rbp, rsp
	sub rsp, 160
	test rsi, rsi
	je .Le7a26
	mov r8, rdx
	test rdx, rdx
	je .Le7a26
	lea eax, [rcx - 37]
	cmp eax, -36
	jbe .Le7a26
	mov edi, edi
	mov r9d, ecx
	xor r10d, r10d
	lea r11, [rip + a0123456789abcd_1]
.Le79a8:
	mov rax, rdi
	xor edx, edx
	div r9
	mov rcx, r10
	mov dl, byte ptr [rdx + r11]
	inc r10
	mov byte ptr [rbp + rcx - 160], dl
	cmp rdi, r9
	mov rdi, rax
	jae .Le79a8
	movsxd rax, r10d
	lea rdx, [rax + rbp]
	add rdx, -161
	mov rax, -1
.Le79de:
	mov dil, byte ptr [rdx]
	mov byte ptr [rbp + rax - 79], dil
	dec rdx
	inc rax
	cmp rcx, rax
	jne .Le79de
	mov byte ptr [rbp + rax - 79], 0
	xor edx, edx
.Le79f8:
	cmp byte ptr [rbp + rdx - 80], 0
	lea rdx, [rdx + 1]
	jne .Le79f8
	lea rax, [rdx - 1]
	cmp rax, r8
	jae .Le7a2d
	lea rax, [rbp - 80]
	mov rdi, rsi
	mov rsi, rax
	call memcpy_import
	xor eax, eax
	add rsp, 160
	pop rbp
	ret
.Le7a26:
	mov edi, 22
	jmp .Le7a35
.Le7a2d:
	mov byte ptr [rsi], 0
	mov edi, 34
.Le7a35:
	add rsp, 160
	pop rbp
	jmp set_errno_value
	.size _ultoa_s, . - _ultoa_s
.endif

// Checked conversion of an unsigned int to wide text.
.ifndef FROM_C__ultow_s
	.section .text._ultow_s,"ax",@progbits
	.globl _ultow_s
	.type _ultow_s,@function
_ultow_s:
	push rbp
	mov rbp, rsp
	sub rsp, 224
	test rsi, rsi
	je .Le7aff
	mov r8, rdx
	test rdx, rdx
	je .Le7aff
	lea eax, [rcx - 37]
	cmp eax, -36
	jbe .Le7aff
	mov edi, edi
	mov r9d, ecx
	xor ecx, ecx
	lea r10, [rip + a0123456789abcd_1]
.Le7a7c:
	mov rax, rdi
	xor edx, edx
	div r9
	mov dl, byte ptr [rdx + r10]
	mov byte ptr [rbp + rcx - 80], dl
	inc rcx
	cmp rdi, r9
	mov rdi, rax
	jae .Le7a7c
	movsxd rax, ecx
	dec rax
	lea rcx, [rbp - 224]
	mov rdx, rax
.Le7aa7:
	movsx edi, byte ptr [rbp + rax - 80]
	mov word ptr [rcx], di
	add rcx, 2
	dec rdx
	test eax, eax
	mov rax, rdx
	jne .Le7aa7
	mov word ptr [rcx], 0
	xor ecx, ecx
.Le7ac4:
	mov rax, rcx
	inc rcx
	cmp word ptr [rbp + 2*rax - 224], 0
	jne .Le7ac4
	cmp rax, r8
	jae .Le7b06
	lea rdx, [2*rax + 2]
	lea rax, [rbp - 224]
	mov rdi, rsi
	mov rsi, rax
	call memcpy_import
	xor eax, eax
	add rsp, 224
	pop rbp
	ret
.Le7aff:
	mov edi, 22
	jmp .Le7b10
.Le7b06:
	mov word ptr [rsi], 0
	mov edi, 34
.Le7b10:
	add rsp, 224
	pop rbp
	jmp set_errno_value
	.size _ultow_s, . - _ultow_s
.endif

// Checked conversion of a 64 bit number to narrow text.
.ifndef FROM_C__i64toa_s
	.section .text._i64toa_s,"ax",@progbits
	.globl _i64toa_s
	.type _i64toa_s,@function
_i64toa_s:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	test rsi, rsi
	je .Le7b71
	mov r14, rdx
	test rdx, rdx
	je .Le7b71
	lea eax, [rcx - 37]
	cmp eax, -36
	jbe .Le7b71
	mov rbx, rsi
	lea rsi, [rbp - 96]
	mov edx, ecx
	call convert_int64_to_narrow_digits
	xor edx, edx
.Le7b4d:
	cmp byte ptr [rbp + rdx - 96], 0
	lea rdx, [rdx + 1]
	jne .Le7b4d
	lea rax, [rdx - 1]
	cmp rax, r14
	jae .Le7b83
	lea rsi, [rbp - 96]
	mov rdi, rbx
	call memcpy_import
	xor eax, eax
	jmp .Le7b90
.Le7b71:
	mov edi, 22
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	jmp set_errno_value
.Le7b83:
	mov byte ptr [rbx], 0
	mov edi, 34
	call set_errno_value
.Le7b90:
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
	.size _i64toa_s, . - _i64toa_s
.endif

// Checked conversion of a 64 bit number to wide text.
.ifndef FROM_C__i64tow_s
	.section .text._i64tow_s,"ax",@progbits
	.globl _i64tow_s
	.type _i64tow_s,@function
_i64tow_s:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	test rsi, rsi
	je .Le7c00
	mov r14, rdx
	test rdx, rdx
	je .Le7c00
	lea eax, [rcx - 37]
	cmp eax, -36
	jbe .Le7c00
	mov rbx, rsi
	lea rsi, [rbp - 160]
	mov edx, ecx
	call convert_int64_to_wide_digits
	xor ecx, ecx
.Le7bcf:
	mov rax, rcx
	inc rcx
	cmp word ptr [rbp + 2*rax - 160], 0
	jne .Le7bcf
	cmp rax, r14
	jae .Le7c15
	lea rdx, [2*rax + 2]
	lea rsi, [rbp - 160]
	mov rdi, rbx
	call memcpy_import
	xor eax, eax
	jmp .Le7c24
.Le7c00:
	mov edi, 22
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	jmp set_errno_value
.Le7c15:
	mov word ptr [rbx], 0
	mov edi, 34
	call set_errno_value
.Le7c24:
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	ret
	.size _i64tow_s, . - _i64tow_s
.endif

// Checked conversion of an unsigned 64 bit number to narrow text.
.ifndef FROM_C__ui64toa_s
	.section .text._ui64toa_s,"ax",@progbits
	.globl _ui64toa_s
	.type _ui64toa_s,@function
_ui64toa_s:
	push rbp
	mov rbp, rsp
	sub rsp, 160
	test rsi, rsi
	je .Le7ce7
	mov r8, rdx
	test rdx, rdx
	je .Le7ce7
	lea eax, [rcx - 37]
	cmp eax, -36
	jbe .Le7ce7
	mov r9d, ecx
	xor r10d, r10d
	lea r11, [rip + a0123456789abcd_1]
.Le7c69:
	mov rax, rdi
	xor edx, edx
	div r9
	mov rcx, r10
	mov dl, byte ptr [rdx + r11]
	inc r10
	mov byte ptr [rbp + rcx - 160], dl
	cmp rdi, r9
	mov rdi, rax
	jae .Le7c69
	movsxd rax, r10d
	lea rdx, [rax + rbp]
	add rdx, -161
	mov rax, -1
.Le7c9f:
	mov dil, byte ptr [rdx]
	mov byte ptr [rbp + rax - 79], dil
	dec rdx
	inc rax
	cmp rcx, rax
	jne .Le7c9f
	mov byte ptr [rbp + rax - 79], 0
	xor edx, edx
.Le7cb9:
	cmp byte ptr [rbp + rdx - 80], 0
	lea rdx, [rdx + 1]
	jne .Le7cb9
	lea rax, [rdx - 1]
	cmp rax, r8
	jae .Le7cee
	lea rax, [rbp - 80]
	mov rdi, rsi
	mov rsi, rax
	call memcpy_import
	xor eax, eax
	add rsp, 160
	pop rbp
	ret
.Le7ce7:
	mov edi, 22
	jmp .Le7cf6
.Le7cee:
	mov byte ptr [rsi], 0
	mov edi, 34
.Le7cf6:
	add rsp, 160
	pop rbp
	jmp set_errno_value
	.size _ui64toa_s, . - _ui64toa_s
.endif

// Checked conversion of an unsigned 64 bit number to wide text.
.ifndef FROM_C__ui64tow_s
	.section .text._ui64tow_s,"ax",@progbits
	.globl _ui64tow_s
	.type _ui64tow_s,@function
_ui64tow_s:
	push rbp
	mov rbp, rsp
	sub rsp, 224
	test rsi, rsi
	je .Le7dbe
	mov r8, rdx
	test rdx, rdx
	je .Le7dbe
	lea eax, [rcx - 37]
	cmp eax, -36
	jbe .Le7dbe
	mov r9d, ecx
	xor ecx, ecx
	lea r10, [rip + a0123456789abcd_1]
.Le7d3b:
	mov rax, rdi
	xor edx, edx
	div r9
	mov dl, byte ptr [rdx + r10]
	mov byte ptr [rbp + rcx - 80], dl
	inc rcx
	cmp rdi, r9
	mov rdi, rax
	jae .Le7d3b
	movsxd rax, ecx
	dec rax
	lea rcx, [rbp - 224]
	mov rdx, rax
.Le7d66:
	movsx edi, byte ptr [rbp + rax - 80]
	mov word ptr [rcx], di
	add rcx, 2
	dec rdx
	test eax, eax
	mov rax, rdx
	jne .Le7d66
	mov word ptr [rcx], 0
	xor ecx, ecx
.Le7d83:
	mov rax, rcx
	inc rcx
	cmp word ptr [rbp + 2*rax - 224], 0
	jne .Le7d83
	cmp rax, r8
	jae .Le7dc5
	lea rdx, [2*rax + 2]
	lea rax, [rbp - 224]
	mov rdi, rsi
	mov rsi, rax
	call memcpy_import
	xor eax, eax
	add rsp, 224
	pop rbp
	ret
.Le7dbe:
	mov edi, 22
	jmp .Le7dcf
.Le7dc5:
	mov word ptr [rsi], 0
	mov edi, 34
.Le7dcf:
	add rsp, 224
	pop rbp
	jmp set_errno_value
	.size _ui64tow_s, . - _ui64tow_s
.endif

// Reads an argument position followed by a dollar sign, narrow.
.ifndef FROM_C_read_positional_index_narrow
	.section .text.read_positional_index_narrow,"ax",@progbits
	.globl read_positional_index_narrow
	.type read_positional_index_narrow,@function
read_positional_index_narrow:
	push rbp
	mov rbp, rsp
	mov r9, qword ptr [rdi]
	mov r8b, byte ptr [r9]
	xor ecx, ecx
	cmp r8b, 48
	jl .Le7e3b
	inc r9
.Le7df1:
	cmp r8b, 57
	ja .Le7e36
	cmp ecx, 99
	ja .Le7e36
	lea eax, [rcx + 4*rcx]
	add r8b, -48
	movzx ecx, r8b
	lea ecx, [rcx + 2*rax]
	mov r8b, byte ptr [r9]
	inc r9
	cmp r8b, 47
	jg .Le7df1
	xor eax, eax
	test ecx, ecx
	je .Le7e44
	cmp r8b, 36
	jne .Le7e44
	mov qword ptr [rdi], r9
	mov eax, ecx
	lea rax, [rsi + 8*rax]
	add rax, -8
	mov qword ptr [rdx], rax
	mov al, 1
	jmp .Le7e44
.Le7e36:
	test ecx, ecx
	setne cl
.Le7e3b:
	cmp r8b, 36
	sete al
	and al, cl
.Le7e44:
	pop rbp
	ret
	.size read_positional_index_narrow, . - read_positional_index_narrow
.endif

// Reads a width or precision given as digits or a star, narrow.
.ifndef FROM_C_read_width_or_precision_narrow
	.section .text.read_width_or_precision_narrow,"ax",@progbits
	.globl read_width_or_precision_narrow
	.type read_width_or_precision_narrow,@function
read_width_or_precision_narrow:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdx
	mov rcx, qword ptr [rdi]
	mov dl, byte ptr [rcx]
	cmp dl, 42
	jne .Le7e79
	lea rdx, [rbp - 16]
	mov qword ptr [rdx], 0
	inc rcx
	mov qword ptr [rdi], rcx
	call read_positional_index_narrow
	test al, al
	je .Le7eb4
	mov rax, qword ptr [rbp - 16]
	jmp .Le7ebe
.Le7e79:
	lea esi, [rdx - 48]
	xor eax, eax
	cmp sil, 9
	ja .Le7ec0
	inc rcx
	xor esi, esi
.Le7e89:
	add dl, -48
	cmp esi, 100000
	lea eax, [rsi + 4*rsi]
	movzx edx, dl
	lea eax, [rdx + 2*rax]
	cmovge eax, esi
	mov qword ptr [rdi], rcx
	mov dl, byte ptr [rcx]
	lea r8d, [rdx - 48]
	inc rcx
	mov esi, eax
	cmp r8b, 10
	jb .Le7e89
	jmp .Le7ec0
.Le7eb4:
	mov rax, qword ptr [rbx]
	lea rcx, [rax + 8]
	mov qword ptr [rbx], rcx
.Le7ebe:
	mov eax, dword ptr [rax]
.Le7ec0:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size read_width_or_precision_narrow, . - read_width_or_precision_narrow
.endif

// Unsure: adjusts the digits of a formatted floating number.
.ifndef FROM_C_apply_alternate_float_form
	.section .text.apply_alternate_float_form,"ax",@progbits
	.globl apply_alternate_float_form
	.type apply_alternate_float_form,@function
apply_alternate_float_form:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdx
	mov r14, rsi
	mov rbx, rdi
	lea r12, [rdi + 2]
.Le7ee2:
	movzx eax, byte ptr [r12 - 2]
	test eax, eax
	je .Le7fe3
	cmp eax, 69
	je .Le7eff
	cmp eax, 101
	je .Le7eff
	inc r12
	jmp .Le7ee2
.Le7eff:
	movsx eax, byte ptr [r12]
	lea ecx, [rax - 48]
	cmp cl, 9
	ja .Le7f11
	add eax, -48
	jmp .Le7f23
.Le7f11:
	or eax, 32
	lea ecx, [rax - 97]
	cmp ecx, 25
	ja .Le7fe3
	add eax, -87
.Le7f23:
	cmp eax, 9
	ja .Le7fe3
	movsx eax, byte ptr [r12 + 1]
	lea ecx, [rax - 48]
	cmp cl, 9
	ja .Le7f3f
	add eax, -48
	jmp .Le7f51
.Le7f3f:
	or eax, 32
	lea ecx, [rax - 97]
	cmp ecx, 25
	ja .Le7fe3
	add eax, -87
.Le7f51:
	cmp eax, 9
	ja .Le7fe3
	movsx eax, byte ptr [r12 + 2]
	lea ecx, [rax - 48]
	cmp cl, 9
	ja .Le7f6d
	add eax, -48
	jmp .Le7f7b
.Le7f6d:
	or eax, 32
	lea ecx, [rax - 97]
	cmp ecx, 25
	ja .Le7f80
	add eax, -87
.Le7f7b:
	cmp eax, 10
	jb .Le7fe3
.Le7f80:
	lea r13, [r12 + 1]
	mov rdi, r12
	call strlen
	lea rdx, [rax + 1]
	mov rdi, r13
	mov rsi, r12
	call memmove
	mov byte ptr [r12], 48
	mov ecx, dword ptr [r14]
	movsxd rax, ecx
	lea rdx, [rax + 1]
	mov dword ptr [r14], edx
	cmp eax, dword ptr [r15 + 8]
	jne .Le7fe3
	cmp byte ptr [rbx], 32
	jne .Le7fd6
	lea rsi, [rbx + 1]
	mov dword ptr [r14], ecx
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp memmove
.Le7fd6:
	cmp byte ptr [rbx + rax], 32
	jne .Le7fe3
	mov dword ptr [r14], eax
	mov byte ptr [rbx + rax], 0
.Le7fe3:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_alternate_float_form, . - apply_alternate_float_form
.endif

// Reads an argument position followed by a dollar sign, wide.
.ifndef FROM_C_read_positional_index_wide
	.section .text.read_positional_index_wide,"ax",@progbits
	.globl read_positional_index_wide
	.type read_positional_index_wide,@function
read_positional_index_wide:
	push rbp
	mov rbp, rsp
	mov r9, qword ptr [rdi]
	movzx r8d, word ptr [r9]
	xor ecx, ecx
	cmp r8w, 48
	jb .Le8058
	add r9, 2
.Le800a:
	cmp r8w, 57
	ja .Le8053
	cmp ecx, 99
	ja .Le8053
	movzx eax, r8w
	lea ecx, [rcx + 4*rcx]
	lea ecx, [rax + 2*rcx]
	add ecx, -48
	movzx r8d, word ptr [r9]
	add r9, 2
	cmp r8w, 47
	ja .Le800a
	xor eax, eax
	test ecx, ecx
	je .Le8062
	cmp r8w, 36
	jne .Le8062
	mov qword ptr [rdi], r9
	mov eax, ecx
	lea rax, [rsi + 8*rax]
	add rax, -8
	mov qword ptr [rdx], rax
	mov al, 1
	jmp .Le8062
.Le8053:
	test ecx, ecx
	setne cl
.Le8058:
	cmp r8w, 36
	sete al
	and al, cl
.Le8062:
	pop rbp
	ret
	.size read_positional_index_wide, . - read_positional_index_wide
.endif

// Reads a width or precision given as digits or a star, wide.
.ifndef FROM_C_read_width_or_precision_wide
	.section .text.read_width_or_precision_wide,"ax",@progbits
	.globl read_width_or_precision_wide
	.type read_width_or_precision_wide,@function
read_width_or_precision_wide:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdx
	mov rcx, qword ptr [rdi]
	movzx edx, word ptr [rcx]
	cmp dx, 42
	jne .Le809a
	lea rdx, [rbp - 16]
	mov qword ptr [rdx], 0
	add rcx, 2
	mov qword ptr [rdi], rcx
	call read_positional_index_wide
	test al, al
	je .Le80d4
	mov rax, qword ptr [rbp - 16]
	jmp .Le80de
.Le809a:
	lea esi, [rdx - 48]
	xor eax, eax
	cmp si, 9
	ja .Le80e0
	xor eax, eax
.Le80a7:
	mov esi, eax
	movzx eax, dx
	cmp esi, 100000
	lea edx, [rsi + 4*rsi]
	lea eax, [rax + 2*rdx - 48]
	cmovge eax, esi
	movzx edx, word ptr [rcx + 2]
	add rcx, 2
	mov esi, edx
	add esi, -48
	cmp si, 10
	jb .Le80a7
	mov qword ptr [rdi], rcx
	jmp .Le80e0
.Le80d4:
	mov rax, qword ptr [rbx]
	lea rcx, [rax + 8]
	mov qword ptr [rbx], rcx
.Le80de:
	mov eax, dword ptr [rax]
.Le80e0:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size read_width_or_precision_wide, . - read_width_or_precision_wide
.endif

// Formats narrow text and writes it to a stream.
.ifndef FROM_C_print_formatted_to_stream
	.section .text.print_formatted_to_stream,"ax",@progbits
	.globl print_formatted_to_stream
	.type print_formatted_to_stream,@function
print_formatted_to_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	test rsi, rsi
	je .Le8250
	mov r12, rdx
	test rdx, rdx
	je .Le8250
	mov r14, rcx
	mov rbx, rsi
	mov r15, rdi
	lea rax, [rbp - 576]
	lea r13, [rbp - 64]
	mov qword ptr [r13], rax
	mov qword ptr [r13 + 8], 512
	mov qword ptr [r13 + 16], 0
	mov rdi, r13
	mov rsi, r12
	mov rdx, rcx
	mov rcx, r15
	call format_printf_narrow
	mov rdx, qword ptr [r13 + 16]
	cmp rdx, qword ptr [r13 + 8]
	jbe .Le8261
	mov rdi, rdx
	call malloc_a8935
	test rax, rax
	je .Le825a
	mov r13, rax
	lea rdi, [rbp - 64]
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rdi], r13
	mov qword ptr [rdi + 8], rax
	mov qword ptr [rdi + 16], 0
	mov rsi, r12
	mov rdx, r14
	mov rcx, r15
	call format_printf_narrow
	lea rax, [rbp - 64]
	mov rdx, qword ptr [rax + 16]
	mov rdi, rbx
	mov rsi, r13
	call write_bytes_to_stream
	mov ebx, eax
	mov rdi, r13
	call free_a8957
	mov eax, 4294967295
	test bl, bl
	jne .Le827b
	jmp .Le827e
.Le8250:
	mov edi, 22
	call set_errno_value
.Le825a:
	mov eax, 4294967295
	jmp .Le827e
.Le8261:
	lea rsi, [rbp - 576]
	mov rdi, rbx
	call write_bytes_to_stream
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .Le827e
.Le827b:
	mov eax, dword ptr [rbp - 48]
.Le827e:
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size print_formatted_to_stream, . - print_formatted_to_stream
.endif

// Writes bytes to a stream and marks it on error.
.ifndef FROM_C_write_bytes_to_stream
	.section .text.write_bytes_to_stream,"ax",@progbits
	.globl write_bytes_to_stream
	.type write_bytes_to_stream,@function
write_bytes_to_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Le82dc
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	cmp qword ptr [rdi + 40], 0
	je .Le82b7
	mov rdi, rbx
	call discard_stream_read_buffer
.Le82b7:
	mov edi, dword ptr [rbx + 28]
	mov rsi, r15
	mov rdx, r14
	call write_to_descriptor
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .Le82e8
	mov rax, qword ptr [rbx + 40]
	test rax, rax
	je .Le82e6
	mov byte ptr [rax + 51], 1
	jmp .Le82e6
.Le82dc:
	mov edi, 22
	call set_errno_value
.Le82e6:
	xor eax, eax
.Le82e8:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size write_bytes_to_stream, . - write_bytes_to_stream
.endif

// Formats wide text and writes it to a stream.
.ifndef FROM_C_print_formatted_to_stream_wide
	.section .text.print_formatted_to_stream_wide,"ax",@progbits
	.globl print_formatted_to_stream_wide
	.type print_formatted_to_stream_wide,@function
print_formatted_to_stream_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	test rsi, rsi
	je .Le83bf
	mov r12, rdx
	test rdx, rdx
	je .Le83bf
	mov r14, rcx
	mov rbx, rsi
	mov r15, rdi
	lea rax, [rbp - 1088]
	lea r13, [rbp - 64]
	mov qword ptr [r13], rax
	mov qword ptr [r13 + 8], 512
	mov qword ptr [r13 + 16], 0
	mov rdi, r13
	mov rsi, r12
	mov rdx, rcx
	mov rcx, r15
	call format_printf_wide
	mov rdx, qword ptr [r13 + 16]
	cmp rdx, qword ptr [r13 + 8]
	jbe .Le83d0
	add rdx, rdx
	mov rdi, rdx
	call malloc_a8935
	test rax, rax
	je .Le83c9
	mov r13, rax
	lea rdi, [rbp - 64]
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rdi], r13
	mov qword ptr [rdi + 8], rax
	mov qword ptr [rdi + 16], 0
	mov rsi, r12
	mov rdx, r14
	mov rcx, r15
	call format_printf_wide
	lea rax, [rbp - 64]
	mov rdx, qword ptr [rax + 16]
	mov rdi, rbx
	mov rsi, r13
	call write_wide_text_to_stream
	mov ebx, eax
	mov rdi, r13
	call free_a8957
	mov eax, 4294967295
	test bl, bl
	jne .Le83ea
	jmp .Le83ed
.Le83bf:
	mov edi, 22
	call set_errno_value
.Le83c9:
	mov eax, 4294967295
	jmp .Le83ed
.Le83d0:
	lea rsi, [rbp - 1088]
	mov rdi, rbx
	call write_wide_text_to_stream
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .Le83ed
.Le83ea:
	mov eax, dword ptr [rbp - 48]
.Le83ed:
	add rsp, 1048
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size print_formatted_to_stream_wide, . - print_formatted_to_stream_wide
.endif

// Converts wide text to narrow and writes it to a stream.
.ifndef FROM_C_write_wide_text_to_stream
	.section .text.write_wide_text_to_stream,"ax",@progbits
	.globl write_wide_text_to_stream
	.type write_wide_text_to_stream,@function
write_wide_text_to_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 520
	mov r14, rdx
	mov r12, rsi
	mov rbx, rdi
	lea rdx, [rbp - 560]
	mov ecx, 512
	mov rdi, rsi
	mov rsi, r14
	call convert_utf16_to_utf8_a7116
	mov r15, rax
	cmp rax, 511
	ja .Le8455
	lea rsi, [rbp - 560]
	mov rdi, rbx
	mov rdx, r15
	call write_bytes_to_stream
	mov r14d, eax
	jmp .Le849f
.Le8455:
	mov r13, rax
	mov qword ptr [rbp - 48], rbx
	inc r13
	mov rdi, r13
	call malloc_a8935
	test rax, rax
	je .Le849c
	mov rbx, rax
	mov rdi, r12
	mov rsi, r14
	mov rdx, rax
	mov rcx, r13
	call convert_utf16_to_utf8_a7116
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rbx
	mov rdx, r15
	call write_bytes_to_stream
	mov r14d, eax
	mov rdi, rbx
	call free_a8957
	jmp .Le849f
.Le849c:
	xor r14d, r14d
.Le849f:
	mov eax, r14d
	add rsp, 520
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_wide_text_to_stream, . - write_wide_text_to_stream
.endif

// Reads a chunk of a stream and scans values by a narrow format.
.ifndef FROM_C_scan_formatted_from_stream
	.section .text.scan_formatted_from_stream,"ax",@progbits
	.globl scan_formatted_from_stream
	.type scan_formatted_from_stream,@function
scan_formatted_from_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 80], rdi
	test rsi, rsi
	je .Le8597
	mov rbx, rsi
	cmp qword ptr [rsi + 40], 0
	je .Le85a3
	mov rdi, rbx
	call get_stream_position
	mov qword ptr [rbp - 72], rax
	mov edi, 12290
	call malloc_a8935
	mov r14, rax
	mov eax, 4294967295
	test r14, r14
	je .Le85b4
	mov qword ptr [rbp - 64], rbx
	mov r15d, 4096
	mov r13, qword ptr [rbp - 64]
.Le851d:
	mov rdi, r13
	mov rsi, r14
	mov rdx, r15
	call read_bytes_from_stream
	mov r12, rax
	mov qword ptr [rbp - 48], 0
	mov rdi, qword ptr [rbp - 80]
	mov rsi, r14
	mov rdx, rax
	mov rcx, qword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 96]
	lea r9, [rbp - 48]
	call scan_formatted_input_narrow
	mov dword ptr [rbp - 52], eax
	mov rbx, qword ptr [rbp - 48]
	mov rdi, r13
	mov rsi, qword ptr [rbp - 72]
	xor edx, edx
	call seek_stream
	cmp r12, r15
	jne .Le85c3
	add rbx, 64
	cmp rbx, r12
	jbe .Le85c3
	mov rdi, r14
	call free_a8957
	shl r15, 2
	lea rdi, [r15 + 2*r15]
	add rdi, 2
	call malloc_a8935
	mov r14, rax
	test rax, rax
	jne .Le851d
	jmp .Le85af
.Le8597:
	mov edi, 22
	call set_errno_value
	jmp .Le85af
.Le85a3:
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call read_bytes_from_stream
.Le85af:
	mov eax, 4294967295
.Le85b4:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le85c3:
	mov rdx, qword ptr [rbp - 48]
	test rdx, rdx
	je .Le85f1
.Le85cc:
	cmp rdx, r15
	cmovae rdx, r15
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r14
	call read_bytes_from_stream
	test rax, rax
	je .Le85f1
	mov rdx, qword ptr [rbp - 48]
	sub rdx, rax
	mov qword ptr [rbp - 48], rdx
	jne .Le85cc
.Le85f1:
	mov rdi, r14
	call free_a8957
	mov eax, dword ptr [rbp - 52]
	jmp .Le85b4
	.size scan_formatted_from_stream, . - scan_formatted_from_stream
.endif

// Reads bytes through the stream buffer, handling text mode.
.ifndef FROM_C_read_bytes_from_stream
	.section .text.read_bytes_from_stream,"ax",@progbits
	.globl read_bytes_from_stream
	.type read_bytes_from_stream,@function
read_bytes_from_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test rdi, rdi
	je .Le87a0
	mov r14, qword ptr [rdi + 40]
	test r14, r14
	je .Le877f
	mov r13, rdx
	mov r12, rsi
	movsxd rax, dword ptr [rdi + 28]
	mov ecx, dword ptr [r14 + 28]
	xor ebx, ebx
	test ecx, ecx
	je .Le865f
	test r13, r13
	je .Le865f
	xor ebx, ebx
.Le8640:
	dec ecx
	mov dword ptr [r14 + 28], ecx
	mov cl, byte ptr [r14 + rcx + 32]
	mov byte ptr [r12 + rbx], cl
	inc rbx
	mov ecx, dword ptr [r14 + 28]
	test ecx, ecx
	je .Le865f
	cmp rbx, r13
	jb .Le8640
.Le865f:
	cmp rbx, r13
	jae .Le87a2
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	lea rdx, [rcx + rax]
	mov qword ptr [rbp - 48], rdx
	add rax, rcx
	add rax, 8
	mov qword ptr [rbp - 56], rax
	lea rax, [r14 + 52]
	mov qword ptr [rbp - 64], rax
.Le868e:
	mov ecx, dword ptr [r14 + 20]
	mov rax, qword ptr [rbp - 56]
	mov al, byte ptr [rax]
	cmp ecx, dword ptr [r14 + 24]
	jne .Le86f6
	test al, al
	jne .Le86dc
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax + 1], 0
	jne .Le86dc
	mov rdx, r13
	sub rdx, rbx
	cmp rdx, 4096
	jb .Le86dc
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax]
	lea rsi, [r12 + rbx]
	call read_from_handle
	test rax, rax
	jle .Le87c7
	add rbx, rax
	jmp .Le8774
.Le86dc:
	mov rdi, r14
	mov rsi, qword ptr [rbp - 48]
	call fill_stream_read_buffer
	test al, al
	je .Le87bb
	mov rax, qword ptr [rbp - 56]
	mov al, byte ptr [rax]
.Le86f6:
	test al, al
	je .Le8746
	mov eax, dword ptr [r14 + 20]
	mov r15b, byte ptr [r14 + rax + 52]
	cmp r15b, 26
	je .Le87b4
	inc eax
	mov dword ptr [r14 + 20], eax
	cmp r15b, 13
	jne .Le873d
	cmp eax, dword ptr [r14 + 24]
	jne .Le8733
	mov rdi, r14
	mov rsi, qword ptr [rbp - 48]
	call fill_stream_read_buffer
	test al, al
	je .Le873d
	mov eax, dword ptr [r14 + 20]
.Le8733:
	mov eax, eax
	cmp byte ptr [r14 + rax + 52], 10
	je .Le8774
.Le873d:
	mov byte ptr [r12 + rbx], r15b
	inc rbx
	jmp .Le8774
.Le8746:
	mov esi, dword ptr [r14 + 20]
	mov eax, dword ptr [r14 + 24]
	sub eax, esi
	mov r15, r13
	sub r15, rbx
	cmp r15, rax
	cmovae r15, rax
	lea rdi, [r12 + rbx]
	add rsi, qword ptr [rbp - 64]
	mov rdx, r15
	call memcpy_import
	add rbx, r15
	add dword ptr [r14 + 20], r15d
.Le8774:
	cmp rbx, r13
	jb .Le868e
	jmp .Le87a2
.Le877f:
	lea rax, [rip + c_runtime_data_1f7e40]
	xor ebx, ebx
	cmp rdi, rax
	jne .Le87a2
	cmp byte ptr [rip + c_runtime_byte_3e3089], 0
	je .Le87a2
	mov edi, 4294967295
	call wait_without_console_input
.Le87a0:
	xor ebx, ebx
.Le87a2:
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le87b4:
	mov byte ptr [r14 + 50], 1
	jmp .Le87a2
.Le87bb:
	mov al, byte ptr [r14 + 51]
	xor al, 1
	mov byte ptr [r14 + 50], al
	jmp .Le87a2
.Le87c7:
	cmp rax, 1
	mov eax, 51
	sbb rax, 0
	mov byte ptr [r14 + rax], 1
	jmp .Le87a2
	.size read_bytes_from_stream, . - read_bytes_from_stream
.endif

// Returns the logical file position of a stream.
.ifndef FROM_C_get_stream_position
	.section .text.get_stream_position,"ax",@progbits
	.globl get_stream_position
	.type get_stream_position,@function
get_stream_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, -1
	cmp qword ptr [rdi + 40], 0
	je .Le886e
	mov r15, rdi
	movsxd rax, dword ptr [rdi + 28]
	shl rax, 4
	lea r12, [rip + c_runtime_long_3e2880]
	mov rdi, qword ptr [rax + r12]
	xor esi, esi
	mov edx, 1
	call set_handle_file_position
	test rax, rax
	js .Le886e
	mov rbx, rax
	mov r14, qword ptr [r15 + 40]
	movsxd rax, dword ptr [r15 + 28]
	shl rax, 4
	cmp byte ptr [rax + r12 + 9], 0
	je .Le8859
	mov eax, dword ptr [r14 + 20]
	mov esi, dword ptr [r14 + 24]
	lea rdi, [r14 + rax]
	add rdi, 52
	sub esi, eax
	xor edx, edx
	xor ecx, ecx
	call convert_utf8_to_utf16_a81b7
	mov ecx, dword ptr [r14 + 28]
	add rcx, rax
	add rcx, rcx
	jmp .Le8868
.Le8859:
	mov eax, dword ptr [r14 + 24]
	sub eax, dword ptr [r14 + 20]
	mov ecx, dword ptr [r14 + 28]
	add rcx, rax
.Le8868:
	sub rbx, rcx
	mov r14, rbx
.Le886e:
	mov rax, r14
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_stream_position, . - get_stream_position
.endif

// Moves a stream position and clears its end mark.
.ifndef FROM_C_seek_stream
	.section .text.seek_stream,"ax",@progbits
	.globl seek_stream
	.type seek_stream,@function
seek_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Le88d0
	mov rbx, rdi
	cmp qword ptr [rdi + 40], 0
	je .Le88d0
	mov r14d, edx
	mov r15, rsi
	mov rdi, rbx
	call discard_stream_read_buffer
	movsxd rax, dword ptr [rbx + 28]
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rdi, qword ptr [rax + rcx]
	mov rsi, r15
	mov edx, r14d
	call set_handle_file_position
	test rax, rax
	js .Le88da
	mov rax, qword ptr [rbx + 40]
	mov byte ptr [rax + 50], 0
	xor eax, eax
	jmp .Le88df
.Le88d0:
	mov edi, 22
	call set_errno_value
.Le88da:
	mov eax, 4294967295
.Le88df:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size seek_stream, . - seek_stream
.endif

// Reads a chunk of a stream and scans values by a wide format.
.ifndef FROM_C_scan_formatted_from_stream_wide
	.section .text.scan_formatted_from_stream_wide,"ax",@progbits
	.globl scan_formatted_from_stream_wide
	.type scan_formatted_from_stream_wide,@function
scan_formatted_from_stream_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 80], rdi
	test rsi, rsi
	je .Le8a02
	mov r12, rsi
	cmp qword ptr [rsi + 40], 0
	je .Le8a0e
	mov rdi, r12
	call get_stream_position
	mov qword ptr [rbp - 72], rax
	mov edi, 12290
	call malloc_a8935
	mov r14, rax
	mov eax, 4294967295
	test r14, r14
	je .Le8a1f
	mov r15d, 4096
	mov qword ptr [rbp - 64], r12
.Le894f:
	mov rdi, r12
	mov rsi, r14
	mov rdx, r15
	call read_bytes_from_stream
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 48], 0
	lea r12, [r14 + r15]
	mov rcx, r15
	or rcx, 1
	mov rdi, r14
	mov rsi, rax
	mov rdx, r12
	call convert_utf8_to_utf16_a81b7
	mov rbx, rax
	mov rdi, qword ptr [rbp - 80]
	mov rsi, r12
	mov rdx, rax
	mov rcx, qword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 96]
	lea r9, [rbp - 48]
	call scan_formatted_input_wide
	mov dword ptr [rbp - 52], eax
	mov r13, qword ptr [rbp - 48]
	mov rdi, r12
	mov r12, qword ptr [rbp - 64]
	mov rsi, r13
	xor edx, edx
	xor ecx, ecx
	call convert_utf16_to_utf8_a7116
	mov qword ptr [rbp - 48], rax
	mov rdi, r12
	mov rsi, qword ptr [rbp - 72]
	xor edx, edx
	call seek_stream
	cmp qword ptr [rbp - 104], r15
	jne .Le8a2e
	add r13, 64
	cmp r13, rbx
	jbe .Le8a2e
	mov rdi, r14
	call free_a8957
	shl r15, 2
	lea rdi, [r15 + 2*r15]
	add rdi, 2
	call malloc_a8935
	mov r14, rax
	test rax, rax
	jne .Le894f
	jmp .Le8a1a
.Le8a02:
	mov edi, 22
	call set_errno_value
	jmp .Le8a1a
.Le8a0e:
	mov rdi, r12
	xor esi, esi
	xor edx, edx
	call read_bytes_from_stream
.Le8a1a:
	mov eax, 4294967295
.Le8a1f:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le8a2e:
	mov rdx, qword ptr [rbp - 48]
	test rdx, rdx
	je .Le8a5b
.Le8a37:
	cmp rdx, r15
	cmovae rdx, r15
	mov rdi, r12
	mov rsi, r14
	call read_bytes_from_stream
	test rax, rax
	je .Le8a5b
	mov rdx, qword ptr [rbp - 48]
	sub rdx, rax
	mov qword ptr [rbp - 48], rdx
	jne .Le8a37
.Le8a5b:
	mov rdi, r14
	call free_a8957
	mov eax, dword ptr [rbp - 52]
	jmp .Le8a1f
	.size scan_formatted_from_stream_wide, . - scan_formatted_from_stream_wide
.endif

// Returns one of the three standard streams.
.ifndef FROM_C___acrt_iob_func
	.section .text.__acrt_iob_func,"ax",@progbits
	.globl __acrt_iob_func
	.type __acrt_iob_func,@function
__acrt_iob_func:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rax, [rax + 2*rax]
	shl rax, 4
	lea rcx, [rip + c_runtime_data_1f7e40]
	add rcx, rax
	xor eax, eax
	cmp edi, 3
	cmovb rax, rcx
	pop rbp
	ret
	.size __acrt_iob_func, . - __acrt_iob_func
.endif

// Returns the table of stream functions.
.ifndef FROM_C_get_stream_export_table
	.section .text.get_stream_export_table,"ax",@progbits
	.globl get_stream_export_table
	.type get_stream_export_table,@function
get_stream_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_pointer_1f7ed0]
	pop rbp
	ret
	.size get_stream_export_table, . - get_stream_export_table
.endif

// Moves the file position of a handle and returns it.
.ifndef FROM_C_set_handle_file_position
	.section .text.set_handle_file_position,"ax",@progbits
	.globl set_handle_file_position
	.type set_handle_file_position,@function
set_handle_file_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3088], 1
	jne .Le8ae8
	mov rax, qword ptr [rip + c_runtime_long_3e3080]
.Le8abd:
	lea r8, [rbp - 32]
	mov rcx, r15
	mov rdx, r14
	mov r9d, ebx
	call rax
	test eax, eax
	je .Le8ad6
	mov rax, qword ptr [rbp - 32]
	jmp .Le8add
.Le8ad6:
	call set_errno_from_last_error
	cdqe
.Le8add:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Le8ae8:
	lea rdi, [rip + aSetfilepointer]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3080], rax
	mov byte ptr [rip + c_runtime_byte_3e3088], 1
	jmp .Le8abd
	.size set_handle_file_position, . - set_handle_file_position
.endif

// Seeks back to the logical position and empties the read buffer.
.ifndef FROM_C_discard_stream_read_buffer
	.section .text.discard_stream_read_buffer,"ax",@progbits
	.globl discard_stream_read_buffer
	.type discard_stream_read_buffer,@function
discard_stream_read_buffer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rdi + 40]
	mov eax, dword ptr [r14 + 24]
	cmp eax, dword ptr [r14 + 20]
	jne .Le8b20
	cmp dword ptr [r14 + 28], 0
	je .Le8b45
.Le8b20:
	movsxd rax, dword ptr [rdi + 28]
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rbx, qword ptr [rax + rcx]
	call get_stream_position
	mov rdi, rbx
	mov rsi, rax
	xor edx, edx
	call set_handle_file_position
.Le8b45:
	mov dword ptr [r14 + 28], 0
	mov qword ptr [r14 + 20], 0
	mov word ptr [r14 + 48], 0
	pop rbx
	pop r14
	pop rbp
	ret
	.size discard_stream_read_buffer, . - discard_stream_read_buffer
.endif

// Reads from a file handle and returns count or error.
.ifndef FROM_C_read_from_handle
	.section .text.read_from_handle,"ax",@progbits
	.globl read_from_handle
	.type read_from_handle,@function
read_from_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r15, rdx
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3098], 1
	jne .Le8bcb
	mov rax, qword ptr [rip + c_runtime_long_3e3090]
.Le8b87:
	lea r9, [rbp - 28]
	mov dword ptr [r9], 0
	mov r8d, 2147483647
	cmp r15, r8
	cmovb r8, r15
	mov qword ptr [rsp + 32], 0
	mov rcx, r14
	mov rdx, rbx
	call rax
	test eax, eax
	je .Le8bb9
	mov eax, dword ptr [rbp - 28]
	jmp .Le8bc0
.Le8bb9:
	call set_errno_from_last_error
	cdqe
.Le8bc0:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Le8bcb:
	lea rdi, [rip + aReadfile]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3090], rax
	mov byte ptr [rip + c_runtime_byte_3e3098], 1
	jmp .Le8b87
	.size read_from_handle, . - read_from_handle
.endif

// Refills the read buffer of a stream and notes errors.
.ifndef FROM_C_fill_stream_read_buffer
	.section .text.fill_stream_read_buffer,"ax",@progbits
	.globl fill_stream_read_buffer
	.type fill_stream_read_buffer,@function
fill_stream_read_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 2056
	mov r15, rsi
	mov rbx, rdi
	cmp byte ptr [rsi + 9], 0
	mov rdi, qword ptr [rsi]
	je .Le8c14
	lea rsi, [rbp - 2080]
	mov edx, 2048
	jmp .Le8c1d
.Le8c14:
	lea rsi, [rbx + 52]
	mov edx, 4096
.Le8c1d:
	call read_from_handle
	mov r14, rax
	cmp rax, 2
	jl .Le8c87
	cmp byte ptr [r15 + 9], 0
	je .Le8c87
	mov esi, 1
	cmp r14, 4
	jb .Le8c6f
	shr r14
	movzx eax, word ptr [rbp + 2*r14 - 2082]
	and eax, 64512
	cmp eax, 55296
	jne .Le8c6c
	dec r14
	mov rdi, qword ptr [r15]
	mov rsi, -2
	mov edx, 1
	call set_handle_file_position
.Le8c6c:
	mov rsi, r14
.Le8c6f:
	lea rdx, [rbx + 52]
	lea rdi, [rbp - 2080]
	mov ecx, 4096
	call convert_utf16_to_utf8_a7116
	mov r14, rax
.Le8c87:
	mov dword ptr [rbx + 20], 0
	xor eax, eax
	test r14, r14
	cmovg rax, r14
	mov dword ptr [rbx + 24], eax
	jns .Le8ca0
	mov byte ptr [rbx + 51], 1
.Le8ca0:
	test r14, r14
	setg al
	add rsp, 2056
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_stream_read_buffer, . - fill_stream_read_buffer
.endif

// Writes data to a file descriptor, handling console and text mode.
.ifndef FROM_C_write_to_descriptor
	.section .text.write_to_descriptor,"ax",@progbits
	.globl write_to_descriptor
	.type write_to_descriptor,@function
write_to_descriptor:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 552
	mov rbx, rdx
	mov r14, rsi
	cmp edi, 2
	ja .Le8d07
	mov ecx, edi
	mov rax, rcx
	shl rax, 4
	lea rdx, [rip + c_runtime_long_3e2880]
	mov rax, qword ptr [rax + rdx]
	test rax, rax
	jne .Le8d2d
	mov r13b, 1
	test edi, edi
	je .Le8ed9
	mov rsi, r14
	mov rdx, rbx
	call write_console_bytes
	jmp .Le8ed9
.Le8d07:
	cmp edi, 127
	ja .Le8e17
	mov ecx, edi
	mov rax, rcx
	shl rax, 4
	lea rdx, [rip + c_runtime_long_3e2880]
	mov rax, qword ptr [rax + rdx]
	test rax, rax
	je .Le8e17
.Le8d2d:
	shl rcx, 4
	lea rdx, [rip + c_runtime_long_3e2880]
	lea rsi, [rdx + rcx]
	mov qword ptr [rbp - 48], rsi
	cmp byte ptr [rcx + rdx + 9], 0
	je .Le8e29
	lea r12, [rbp - 56]
	mov qword ptr [r12], 0
	lea r15, [rcx + rdx]
	add r15, 8
.Le8d5f:
	cmp qword ptr [rbp - 56], rbx
	setae r13b
	jae .Le8ed9
	mov qword ptr [rbp - 64], r13
	xor r13d, r13d
.Le8d74:
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	call decode_utf8_character
	cmp eax, 10
	jne .Le8d9f
	cmp byte ptr [r15], 0
	je .Le8dcd
	mov dword ptr [rbp + 2*r13 - 592], 655373
	add r13, 2
	jmp .Le8dde
.Le8d9f:
	cmp eax, 65536
	jb .Le8dd2
	lea ecx, [rax + 67043328]
	shr ecx, 10
	add ecx, 4294957056
	mov word ptr [rbp + 2*r13 - 592], cx
	inc r13
	and eax, 1023
	or eax, 56320
	jmp .Le8dd2
.Le8dcd:
	mov eax, 10
.Le8dd2:
	mov word ptr [rbp + 2*r13 - 592], ax
	inc r13
.Le8dde:
	cmp qword ptr [rbp - 56], rbx
	jae .Le8ded
	cmp r13, 256
	jb .Le8d74
.Le8ded:
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax]
	add r13, r13
	lea rsi, [rbp - 592]
	mov rdx, r13
	call write_to_handle
	test al, al
	jne .Le8d5f
	mov r13, qword ptr [rbp - 64]
	jmp .Le8ed9
.Le8e17:
	mov edi, 9
	call set_errno_value
	xor r13d, r13d
	jmp .Le8ed9
.Le8e29:
	cmp byte ptr [rcx + rdx + 8], 0
	je .Le8eb4
	test rbx, rbx
	je .Le8ed3
	mov r15, rbx
	neg r15
	mov r13d, 1
	xor r12d, r12d
	xor eax, eax
.Le8e4e:
	mov cl, byte ptr [r14 + r13 - 1]
	cmp cl, 10
	jne .Le8e63
	mov byte ptr [rbp + rax - 592], 13
	inc rax
.Le8e63:
	lea rdx, [rax + 1]
	mov byte ptr [rbp + rax - 592], cl
	cmp r13, rbx
	jae .Le8e7f
	add rax, 3
	cmp rax, 513
	jb .Le8e98
.Le8e7f:
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax]
	lea rsi, [rbp - 592]
	call write_to_handle
	test al, al
	je .Le8ed6
	xor edx, edx
.Le8e98:
	cmp r13, rbx
	setae r12b
	lea rcx, [r15 + r13]
	inc rcx
	inc r13
	mov rax, rdx
	cmp rcx, 1
	jne .Le8e4e
	jmp .Le8ed6
.Le8eb4:
	mov rdi, rax
	mov rsi, r14
	mov rdx, rbx
	add rsp, 552
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x1f,0x00,0x00,0x00
.Le8ed3:
	mov r12b, 1
.Le8ed6:
	mov r13, r12
.Le8ed9:
	and r13b, 1
	mov eax, r13d
	add rsp, 552
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_to_descriptor, . - write_to_descriptor
.endif

// Writes a block to a file handle and reports success.
.ifndef FROM_C_write_to_handle
	.section .text.write_to_handle,"ax",@progbits
	.globl write_to_handle
	.type write_to_handle,@function
write_to_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e30a8], 0
	je .Le8f56
.Le8f11:
	mov sil, 1
	test rbx, rbx
	je .Le8f49
	cmp rbx, 2147483647
	ja .Le8f42
	mov qword ptr [rsp + 32], 0
	lea r9, [rbp - 28]
	mov rcx, r15
	mov rdx, r14
	mov r8d, ebx
	call qword ptr [rip + c_runtime_long_3e30a0]
	test eax, eax
	jne .Le8f49
.Le8f42:
	call set_errno_from_last_error
	xor esi, esi
.Le8f49:
	mov eax, esi
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Le8f56:
	lea rdi, [rip + aWritefile]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e30a0], rax
	mov byte ptr [rip + c_runtime_byte_3e30a8], 1
	jmp .Le8f11
	lea rax, [rip + __acrt_iob_func]
	jmp inside_434d7
	lea rax, [rip + open_stream_narrow]
	jmp inside_434d7
	lea rax, [rip + open_stream_wide]
	jmp inside_434d7
	lea rax, [rip + fopen]
	jmp inside_434d7
	lea rax, [rip + _wfopen]
	jmp inside_434d7
	lea rax, [rip + fopen_s]
	jmp inside_434d7
	lea rax, [rip + _wfopen_s]
	jmp inside_434d7
	lea rax, [rip + freopen]
	jmp inside_434d7
	lea rax, [rip + _wfreopen]
	jmp inside_434d7
	lea rax, [rip + freopen_s]
	jmp inside_434d7
	lea rax, [rip + _wfreopen_s]
	jmp inside_434d7
	lea rax, [rip + _fdopen]
	jmp inside_434d7
	lea rax, [rip + _wfdopen]
	jmp inside_434d7
	lea rax, [rip + fclose]
	jmp inside_434d7
	lea rax, [rip + _fcloseall]
	jmp inside_434d7
	lea rax, [rip + fread]
	jmp inside_434d7
	lea rax, [rip + fread_s]
	jmp inside_434d7
	lea rax, [rip + fwrite]
	jmp inside_434d7
	lea rax, [rip + fgetc]
	jmp inside_434d7
	lea rax, [rip + ungetc]
	jmp inside_434d7
	lea rax, [rip + fputc]
	jmp inside_434d7
	lea rax, [rip + putchar]
	jmp inside_434d7
	lea rax, [rip + getchar]
	jmp inside_434d7
	.size write_to_handle, . - write_to_handle
.endif

// Reads a wide character from standard input.
.ifndef FROM_C_getwchar
	.section .text.getwchar,"ax",@progbits
	.globl getwchar
	.type getwchar,@function
getwchar:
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
	lea rdi, [rip + c_runtime_data_1f7e40]
	call fgetwc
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
	.size getwchar, . - getwchar
.endif

// Writes a wide character to standard output.
.ifndef FROM_C_putwchar
	.section .text.putwchar,"ax",@progbits
	.globl putwchar
	.type putwchar,@function
putwchar:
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
	movzx edi, cx
	lea rsi, [rip + c_runtime_data_1f7e70]
	call fputwc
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
	lea rax, [rip + gets_s]
	jmp inside_434d7
	lea rax, [rip + _getws_s]
	jmp inside_434d7
	lea rax, [rip + inside_eaccb]
	jmp inside_434d7
	lea rax, [rip + inside_ead9a]
	jmp inside_434d7
	lea rax, [rip + _getw]
	jmp inside_434d7
	lea rax, [rip + _putw]
	jmp inside_434d7
	.size putwchar, . - putwchar
.endif

// Reads a wide character from a stream.
.ifndef FROM_C_getwc
	.section .text.getwc,"ax",@progbits
	.globl getwc
	.type getwc,@function
getwc:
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
	call fgetwc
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
	mov ax, 65535
	cmp cx, -1
	je inside_e93db
	.size getwc, . - getwc
.endif

// Returns characters that scanning did not use to the stream.
.ifndef FROM_C_push_back_unscanned_text
	.section .text.push_back_unscanned_text,"ax",@progbits
	.globl push_back_unscanned_text
	.type push_back_unscanned_text,@function
push_back_unscanned_text:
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
	mov r14, rdx
	test rdx, rdx
	je .Le938d
	mov ebx, ecx
	mov rcx, qword ptr [r14 + 40]
	test rcx, rcx
	je .Le938d
	mov eax, ebx
	and eax, 64512
	cmp eax, 56320
	jne .Le931e
	mov word ptr [rcx + 48], bx
	jmp .Le938b
.Le931e:
	lea rdi, [rbp - 218]
	mov word ptr [rdi], bx
	movzx edx, word ptr [rcx + 48]
	mov word ptr [rdi + 2], dx
	movzx eax, ax
	cmp dx, 1
	mov edx, 2
	sbb rdx, 0
	cmp eax, 55296
	mov esi, 1
	cmove rsi, rdx
	mov word ptr [rcx + 48], 0
	lea rdx, [rbp - 213]
	mov ecx, 5
	call convert_utf16_to_utf8_a7116
	mov r15, rax
.Le9368:
	sub r15, 1
	jb .Le938b
	movzx edi, byte ptr [rbp + rax - 214]
	mov rsi, r14
	call ungetc
	mov ecx, eax
	mov rax, r15
	test ecx, ecx
	jns .Le9368
	mov bx, 65535
.Le938b:
	mov eax, ebx
.Le938d:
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
	.globl inside_e93db
inside_e93db:
	ret
	.size push_back_unscanned_text, . - push_back_unscanned_text
.endif

// Writes a wide character to a stream.
.ifndef FROM_C_putwc
	.section .text.putwc,"ax",@progbits
	.globl putwc
	.type putwc,@function
putwc:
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
	movzx edi, cx
	mov rsi, rdx
	call fputwc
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
	lea rax, [rip + fgets]
	jmp inside_434d7
	lea rax, [rip + fgetws]
	jmp inside_434d7
	lea rax, [rip + fputs]
	jmp inside_434d7
	lea rax, [rip + fputws]
	jmp inside_434d7
	lea rax, [rip + puts]
	jmp inside_434d7
	lea rax, [rip + _putws]
	jmp inside_434d7
	lea rax, [rip + fflush]
	jmp inside_434d7
	lea rax, [rip + _flushall]
	jmp inside_434d7
	lea rax, [rip + fseek]
	jmp inside_434d7
	lea rax, [rip + seek_stream]
	jmp inside_434d7
	lea rax, [rip + ftell]
	jmp inside_434d7
	lea rax, [rip + _ftelli64]
	jmp inside_434d7
	lea rax, [rip + fgetpos]
	jmp inside_434d7
	lea rax, [rip + fsetpos]
	jmp inside_434d7
	lea rax, [rip + rewind]
	jmp inside_434d7
	lea rax, [rip + feof]
	jmp inside_434d7
	lea rax, [rip + ferror]
	jmp inside_434d7
	lea rax, [rip + clearerr]
	jmp inside_434d7
	lea rax, [rip + clearerr_s]
	jmp inside_434d7
	lea rax, [rip + setvbuf]
	jmp inside_434d7
	lea rax, [rip + _fileno]
	jmp inside_434d7
	lea rax, [rip + _get_stream_buffer_pointers]
	jmp inside_434d7
	lea rax, [rip + tmpfile]
	jmp inside_434d7
	lea rax, [rip + tmpfile_s]
	jmp inside_434d7
	lea rax, [rip + _rmtmp]
	jmp inside_434d7
	lea rax, [rip + tmpnam]
	jmp inside_434d7
	lea rax, [rip + _wtmpnam]
	jmp inside_434d7
	lea rax, [rip + tmpnam_s]
	jmp inside_434d7
	lea rax, [rip + _wtmpnam_s]
	jmp inside_434d7
	lea rax, [rip + _tempnam]
	jmp inside_434d7
	lea rax, [rip + _wtempnam]
	jmp inside_434d7
	lea rax, [rip + _mktemp]
	jmp inside_434d7
	lea rax, [rip + _wmktemp]
	jmp inside_434d7
	lea rax, [rip + _mktemp_s]
	jmp inside_434d7
	lea rax, [rip + _wmktemp_s]
	jmp inside_434d7
	lea rax, [rip + _getmaxstdio]
	jmp inside_434d7
	lea rax, [rip + _setmaxstdio]
	jmp inside_434d7
	lea rax, [rip + __stdio_common_vfprintf]
	jmp inside_434d7
	lea rax, [rip + __stdio_common_vfwprintf]
	jmp inside_434d7
	lea rax, [rip + __stdio_common_vfscanf]
	jmp inside_434d7
	lea rax, [rip + __stdio_common_vfwscanf]
	jmp inside_434d7
	lea rax, [rip + open_descriptor_narrow]
	jmp inside_434d7
	lea rax, [rip + open_descriptor_wide]
	jmp inside_434d7
	lea rax, [rip + _open]
	jmp inside_434d7
	lea rax, [rip + _wopen]
	jmp inside_434d7
	lea rax, [rip + _open_s]
	jmp inside_434d7
	lea rax, [rip + _wopen_s]
	jmp inside_434d7
	lea rax, [rip + close_descriptor]
	jmp inside_434d7
	lea rax, [rip + _read]
	jmp inside_434d7
	lea rax, [rip + _write]
	jmp inside_434d7
	lea rax, [rip + seek_descriptor]
	jmp inside_434d7
	lea rax, [rip + inside_ec24c]
	jmp inside_434d7
	lea rax, [rip + _lseek]
	jmp inside_434d7
	lea rax, [rip + _lseeki64]
	jmp inside_434d7
	lea rax, [rip + _eof]
	jmp inside_434d7
	lea rax, [rip + _filelength]
	jmp inside_434d7
	lea rax, [rip + _filelengthi64]
	jmp inside_434d7
	lea rax, [rip + _chsize]
	jmp inside_434d7
	lea rax, [rip + _chsize_s]
	jmp inside_434d7
	lea rax, [rip + _commit]
	jmp inside_434d7
	lea rax, [rip + _isatty]
	jmp inside_434d7
	lea rax, [rip + _locking]
	jmp inside_434d7
	lea rax, [rip + _pipe]
	jmp inside_434d7
	lea rax, [rip + _creat]
	jmp inside_434d7
	lea rax, [rip + _wcreat]
	jmp inside_434d7
	lea rax, [rip + _sopen_s]
	jmp inside_434d7
	lea rax, [rip + _wsopen_s]
	jmp inside_434d7
	lea rax, [rip + _setmode]
	jmp inside_434d7
	lea rax, [rip + _set_fmode]
	jmp inside_434d7
	lea rax, [rip + _get_fmode]
	jmp inside_434d7
	lea rax, [rip + __p__fmode]
	jmp inside_434d7
	lea rax, [rip + _get_osfhandle]
	jmp inside_434d7
	lea rax, [rip + _open_osfhandle]
	jmp inside_434d7
	lea rax, [rip + _dup]
	jmp inside_434d7
	lea rax, [rip + _dup2]
	jmp inside_434d7
	lea rax, [rip + _stat64]
	jmp inside_434d7
	lea rax, [rip + _wstat64]
	jmp inside_434d7
	lea rax, [rip + _stat64i32]
	jmp inside_434d7
	lea rax, [rip + _wstat64i32]
	jmp inside_434d7
	lea rax, [rip + _stat32]
	jmp inside_434d7
	lea rax, [rip + _wstat32]
	jmp inside_434d7
	lea rax, [rip + _stat32i64]
	jmp inside_434d7
	lea rax, [rip + _wstat32i64]
	jmp inside_434d7
	lea rax, [rip + _fstat64]
	jmp inside_434d7
	lea rax, [rip + _fstat64i32]
	jmp inside_434d7
	lea rax, [rip + _fstat32]
	jmp inside_434d7
	lea rax, [rip + _fstat32i64]
	jmp inside_434d7
	lea rax, [rip + _access]
	jmp inside_434d7
	lea rax, [rip + _waccess]
	jmp inside_434d7
	lea rax, [rip + _access_s]
	jmp inside_434d7
	lea rax, [rip + _waccess_s]
	jmp inside_434d7
	lea rax, [rip + remove]
	jmp inside_434d7
	lea rax, [rip + _wremove]
	jmp inside_434d7
	lea rax, [rip + rename]
	jmp inside_434d7
	lea rax, [rip + _wrename]
	jmp inside_434d7
	lea rax, [rip + _mkdir]
	jmp inside_434d7
	lea rax, [rip + _wmkdir]
	jmp inside_434d7
	lea rax, [rip + _rmdir]
	jmp inside_434d7
	lea rax, [rip + _wrmdir]
	jmp inside_434d7
	lea rax, [rip + _getcwd]
	jmp inside_434d7
	lea rax, [rip + _wgetcwd]
	jmp inside_434d7
	lea rax, [rip + _chdir]
	jmp inside_434d7
	lea rax, [rip + _wchdir]
	jmp inside_434d7
	lea rax, [rip + _fullpath]
	jmp inside_434d7
	lea rax, [rip + _wfullpath]
	jmp inside_434d7
	lea rax, [rip + _findfirst64]
	jmp inside_434d7
	lea rax, [rip + _wfindfirst64]
	jmp inside_434d7
	lea rax, [rip + _findfirst64i32]
	jmp inside_434d7
	lea rax, [rip + _wfindfirst64i32]
	jmp inside_434d7
	lea rax, [rip + _findfirst32]
	jmp inside_434d7
	lea rax, [rip + _wfindfirst32]
	jmp inside_434d7
	lea rax, [rip + _findfirst32i64]
	jmp inside_434d7
	lea rax, [rip + _wfindfirst32i64]
	jmp inside_434d7
	lea rax, [rip + _findnext64]
	jmp inside_434d7
	lea rax, [rip + _wfindnext64]
	jmp inside_434d7
	lea rax, [rip + _findnext64i32]
	jmp inside_434d7
	lea rax, [rip + _wfindnext64i32]
	jmp inside_434d7
	lea rax, [rip + _findnext32]
	jmp inside_434d7
	lea rax, [rip + _wfindnext32]
	jmp inside_434d7
	lea rax, [rip + _findnext32i64]
	jmp inside_434d7
	lea rax, [rip + _wfindnext32i64]
	jmp inside_434d7
	lea rax, [rip + __iob_func]
	jmp inside_434d7
	lea rax, [rip + _findclose]
	jmp inside_434d7
	lea rax, [rip + _utime64]
	jmp inside_434d7
	lea rax, [rip + _wutime64]
	jmp inside_434d7
	lea rax, [rip + _utime32]
	jmp inside_434d7
	lea rax, [rip + _wutime32]
	jmp inside_434d7
	lea rax, [rip + set_file_times_from_64bit]
	jmp inside_434d7
	lea rax, [rip + set_file_times_from_32bit]
	jmp inside_434d7
	lea rax, [rip + _chmod]
	jmp inside_434d7
	lea rax, [rip + _wchmod]
	jmp inside_434d7
	lea rax, [rip + _umask]
	jmp inside_434d7
	lea rax, [rip + _umask_s]
	jmp inside_434d7
	lea rax, [rip + _chdrive]
	jmp inside_434d7
	lea rax, [rip + _getdrive]
	jmp inside_434d7
	lea rax, [rip + _getdrives]
	jmp inside_434d7
	lea rax, [rip + _getdiskfree]
	jmp inside_434d7
	lea rax, [rip + _getdcwd]
	jmp inside_434d7
	lea rax, [rip + _wgetdcwd]
	jmp inside_434d7
	.size putwc, . - putwc
.endif

// Opens a narrow path with a mode as a stream.
.ifndef FROM_C_open_stream_narrow
	.section .text.open_stream_narrow,"ax",@progbits
	.globl open_stream_narrow
	.type open_stream_narrow,@function
open_stream_narrow:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 1080
	mov rbx, rsi
	mov word ptr [rbp - 1084], 0
	test rdi, rdi
	je .Le9b36
	mov rsi, -1
.Le9b1a:
	cmp byte ptr [rdi + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Le9b1a
	lea rdx, [rbp - 1084]
	mov ecx, 520
	call convert_utf8_to_utf16_a81b7
.Le9b36:
	lea rdi, [rbp - 44]
	mov rsi, rbx
	call copy_open_mode_narrow
	lea rdi, [rbp - 1084]
	call get_console_stream_number
	test eax, eax
	js .Le9b68
	mov eax, eax
	lea rcx, [rax + 2*rax]
	shl rcx, 4
	lea rax, [rip + c_runtime_data_1f7e40]
	add rax, rcx
	jmp .Le9b98
.Le9b68:
	lea rdi, [rbp - 1084]
	lea rsi, [rbp - 44]
	lea rdx, [rbp - 12]
	call open_descriptor_with_mode
	test al, al
	je .Le9b96
	mov ebx, dword ptr [rbp - 12]
	mov edi, ebx
	call create_stream_for_descriptor
	test rax, rax
	jne .Le9b98
	mov edi, ebx
	call close_descriptor
.Le9b96:
	xor eax, eax
.Le9b98:
	add rsp, 1080
	pop rbx
	pop rbp
	ret
	.size open_stream_narrow, . - open_stream_narrow
.endif

// Clears and copies a narrow open mode string.
.ifndef FROM_C_copy_open_mode_narrow
	.section .text.copy_open_mode_narrow,"ax",@progbits
	.globl copy_open_mode_narrow
	.type copy_open_mode_narrow,@function
copy_open_mode_narrow:
	mov byte ptr [rdi], 0
	test rsi, rsi
	.byte 0x74,0x51
	.size copy_open_mode_narrow, . - copy_open_mode_narrow
.endif

// Converts the open mode to wide and skips leading spaces.
.ifndef FROM_C_convert_narrow_open_mode
	.section .text.convert_narrow_open_mode,"ax",@progbits
	.globl convert_narrow_open_mode
	.type convert_narrow_open_mode,@function
convert_narrow_open_mode:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rax, -1
.Le9bbb:
	cmp byte ptr [rsi + rax + 1], 0
	lea rax, [rax + 1]
	jne .Le9bbb
	mov ecx, 32
	mov rdi, rsi
	mov rsi, rax
	mov rdx, rbx
	call copy_utf8_text_bounded
	cmp byte ptr [rbx], 32
	jne .Le9bf7
	lea r14, [rbx + 1]
.Le9be2:
	mov edx, 31
	mov rdi, rbx
	mov rsi, r14
	call memmove
	cmp byte ptr [rbx], 32
	je .Le9be2
.Le9bf7:
	pop rbx
	pop r14
	pop rbp
	.globl inside_e9bfb
inside_e9bfb:
	ret
	.size convert_narrow_open_mode, . - convert_narrow_open_mode
.endif

// Maps CONIN$, CONOUT$, CONERR$ and NUL names to standard stream numbers.
.ifndef FROM_C_get_console_stream_number
	.section .text.get_console_stream_number,"ax",@progbits
	.globl get_console_stream_number
	.type get_console_stream_number,@function
get_console_stream_number:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	lea rsi, [rip + aConin]
	call equals_name_ignoring_case
	xor r14d, r14d
	test al, al
	jne .Le9c5f
	lea rsi, [rip + aNul]
	mov rdi, rbx
	call equals_name_ignoring_case
	test al, al
	jne .Le9c5f
	lea rsi, [rip + aConout]
	mov rdi, rbx
	call equals_name_ignoring_case
	mov r14d, 1
	test al, al
	jne .Le9c5f
	lea rsi, [rip + aConerr]
	mov rdi, rbx
	call equals_name_ignoring_case
	movzx r14d, al
	dec r14d
	or r14d, 2
.Le9c5f:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_console_stream_number, . - get_console_stream_number
.endif

// Parses the open mode and encoding and opens the file descriptor.
.ifndef FROM_C_open_descriptor_with_mode
	.section .text.open_descriptor_with_mode,"ax",@progbits
	.globl open_descriptor_with_mode
	.type open_descriptor_with_mode,@function
open_descriptor_with_mode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 88], rdx
	mov rbx, rsi
	mov qword ptr [rbp - 56], rdi
	xorps xmm0, xmm0
	lea r14, [rbp - 80]
	movaps xmmword ptr [r14], xmm0
	lea rsi, [rip + text_15d5d4]
	mov rdi, rbx
	call count_leading_delimiter_chars
	cmp rax, 15
	mov edx, 15
	cmovb rdx, rax
	mov rdi, r14
	mov rsi, rbx
	call strncpy
	lea rsi, [rip + aCcs]
	mov rdi, rbx
	call import_thunk_libc_1b8
	mov rbx, rax
	mov rdi, r14
	mov esi, 43
	call strchr
	mov r12, rax
	mov rdi, r14
	mov esi, 120
	call strchr
	mov r13, rax
	mov rdi, r14
	mov esi, 98
	call strchr
	test rax, rax
	je .Le9cfe
	xor r15d, r15d
	jmp .Le9d24
.Le9cfe:
	mov r15b, 1
	test rbx, rbx
	jne .Le9d24
	lea rdi, [rbp - 80]
	mov esi, 116
	call strchr
	test rax, rax
	jne .Le9d24
	test byte ptr [rip + c_runtime_byte_3e30ad], -128
	sete r15b
.Le9d24:
	movzx eax, byte ptr [rbp - 80]
	cmp eax, 97
	je .Le9d6e
	cmp eax, 119
	je .Le9d51
	cmp eax, 114
	jne .Le9e0e
	xor ecx, ecx
	test r12, r12
	setne cl
	or ecx, -2
	shl ecx, 30
	mov r12d, 3
	jmp .Le9d80
.Le9d51:
	test r12, r12
	mov edx, 1073741824
	mov ecx, 3221225472
	cmove ecx, edx
	xor r12d, r12d
	cmp r13, 1
	adc r12d, 1
	jmp .Le9d80
.Le9d6e:
	test r12, r12
	mov r12d, 4
	mov ecx, 2147483652
	cmove ecx, r12d
.Le9d80:
	mov r14d, ecx
	or r14d, 2147483648
	cmp al, 97
	cmovne r14d, ecx
	test rbx, rbx
	cmove r14d, ecx
	lea rdi, [rbp - 80]
	mov esi, 68
	call strchr
	xor ecx, ecx
	test rax, rax
	setne cl
	mov rdi, qword ptr [rbp - 56]
	mov esi, r14d
	mov edx, r12d
	call open_file_handle
	test rax, rax
	je .Le9e33
	mov r14, rax
	movzx esi, r15b
	mov rdi, rax
	call assign_descriptor_to_handle
	mov rcx, qword ptr [rbp - 88]
	mov dword ptr [rcx], eax
	test eax, eax
	js .Le9e1a
	test rbx, rbx
	je .Le9f64
	mov r14d, eax
	shl r14, 4
	lea r15, [rip + c_runtime_long_3e2880]
	lea rsi, [rip + aUtf8_1]
	mov rdi, rbx
	call import_thunk_libc_1b8
	test rax, rax
	je .Le9e3a
	mov dword ptr [rbp - 56], 0
	jmp .Le9e52
.Le9e0e:
	mov edi, 22
	call set_errno_value
	jmp .Le9e33
.Le9e1a:
	cmp byte ptr [rip + c_runtime_byte_3e30c8], 1
	jne .Le9fd4
	mov rax, qword ptr [rip + c_runtime_long_3e30c0]
.Le9e2e:
	mov rcx, r14
	call rax
.Le9e33:
	xor eax, eax
	jmp .Le9f66
.Le9e3a:
	lea rsi, [rip + aUtf8_2]
	mov rdi, rbx
	call import_thunk_libc_1b8
	test rax, rax
	sete al
	mov dword ptr [rbp - 56], eax
.Le9e52:
	lea r12, [r15 + r14]
	lea rsi, [rip + aUtf16]
	mov rdi, rbx
	call import_thunk_libc_1b8
	mov r13b, 1
	test rax, rax
	jne .Le9e83
	lea rsi, [rip + aUtf16_0]
	mov rdi, rbx
	call import_thunk_libc_1b8
	test rax, rax
	setne r13b
.Le9e83:
	mov r15b, byte ptr [rbp - 80]
	lea rbx, [rbp - 44]
	mov byte ptr [rbx + 2], 0
	mov word ptr [rbx], 0
	mov rdi, qword ptr [r12]
	xor esi, esi
	xor edx, edx
	call set_handle_file_position
	mov rdi, qword ptr [r12]
	mov edx, 3
	mov rsi, rbx
	call read_from_handle
	cmp rax, 3
	jne .Le9ed6
	movzx eax, word ptr [rbp - 44]
	xor eax, 48111
	movzx ecx, byte ptr [rbp - 42]
	xor ecx, 191
	or cx, ax
	setne bl
	xor bl, 1
	jmp .Le9ee1
.Le9ed6:
	mov rbx, rax
	cmp rax, 1
	jle .Le9f3a
	xor ebx, ebx
.Le9ee1:
	movzx r15d, word ptr [rbp - 44]
	call _errno
	mov dword ptr [rax], 0
	cmp r15d, 65279
	je .Le9f18
	mov eax, ebx
	xor al, 1
	and r13b, al
	lea rax, [rip + c_runtime_long_3e2880]
	mov byte ptr [r14 + rax + 9], r13b
	mov rdi, qword ptr [r12]
	test bl, 1
	jne .Le9f33
	jmp .Le9f5b
.Le9f18:
	lea rax, [rip + c_runtime_long_3e2880]
	mov byte ptr [r14 + rax + 9], 1
	mov rdi, qword ptr [r12]
	mov esi, 2
	test bl, 1
	je .Le9f5d
.Le9f33:
	mov esi, 3
	jmp .Le9f5d
.Le9f3a:
	call _errno
	mov dword ptr [rax], 0
	cmp rbx, 1
	jne .Le9f75
	lea rax, [rip + c_runtime_long_3e2880]
	mov byte ptr [r14 + rax + 9], r13b
	mov rdi, qword ptr [r12]
.Le9f5b:
	xor esi, esi
.Le9f5d:
	xor edx, edx
	call set_handle_file_position
.Le9f64:
	mov al, 1
.Le9f66:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le9f75:
	cmp r15b, 114
	setne al
	mov ecx, dword ptr [rbp - 56]
	and cl, al
	or r13b, cl
	lea rbx, [rip + c_runtime_long_3e2880]
	mov byte ptr [r14 + rbx + 9], r13b
	mov rdi, qword ptr [r12]
	xor esi, esi
	xor edx, edx
	call set_handle_file_position
	cmp r15b, 114
	je .Le9f64
	lea rax, [r14 + rbx]
	add rax, 9
	mov rdi, qword ptr [r12]
	xor edx, edx
	cmp byte ptr [rax], 0
	sete dl
	lea rax, [rip + c_runtime_data_1bc640]
	lea rsi, [rip + c_runtime_data_1bc643]
	cmove rsi, rax
	or rdx, 2
	call write_to_handle
	jmp .Le9f64
.Le9fd4:
	lea rdi, [rip + aClosehandle]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e30c0], rax
	mov byte ptr [rip + c_runtime_byte_3e30c8], 1
	jmp .Le9e2e
	.size open_descriptor_with_mode, . - open_descriptor_with_mode
.endif

// Allocates a stream and its buffer for a descriptor.
.ifndef FROM_C_create_stream_for_descriptor
	.section .text.create_stream_for_descriptor,"ax",@progbits
	.globl create_stream_for_descriptor
	.type create_stream_for_descriptor,@function
create_stream_for_descriptor:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edi
	mov edi, 48
	call malloc_a8935
	test rax, rax
	je .Lea065
	mov rbx, rax
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 32], xmm0
	movups xmmword ptr [rax + 16], xmm0
	movups xmmword ptr [rax], xmm0
	mov edi, 4152
	call malloc_a8935
	test rax, rax
	je .Lea05d
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 32], xmm0
	movups xmmword ptr [rax + 16], xmm0
	mov dword ptr [rax + 48], 0
	mov qword ptr [rax + 8], rbx
	mov rcx, qword ptr [rip + c_runtime_long_3e30d0]
	mov qword ptr [rax], rcx
	mov qword ptr [rip + c_runtime_long_3e30d0], rax
	mov dword ptr [rbx + 28], r14d
	mov qword ptr [rbx + 40], rax
	jmp .Lea067
.Lea05d:
	mov rdi, rbx
	call free_a8957
.Lea065:
	xor ebx, ebx
.Lea067:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size create_stream_for_descriptor, . - create_stream_for_descriptor
.endif

// Closes a file descriptor and frees its table slot.
.ifndef FROM_C_close_descriptor
	.section .text.close_descriptor,"ax",@progbits
	.globl close_descriptor
	.type close_descriptor,@function
close_descriptor:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14d, edi
	cmp edi, 2
	jbe .Lea0ae
	cmp r14d, 127
	ja .Lea0a2
	mov eax, r14d
	mov rcx, rax
	shl rcx, 4
	lea rdx, [rip + c_runtime_long_3e2880]
	mov rbx, qword ptr [rcx + rdx]
	test rbx, rbx
	jne .Lea0c8
.Lea0a2:
	mov edi, 9
	call set_errno_value
	jmp .Lea0fd
.Lea0ae:
	mov eax, r14d
	mov rcx, rax
	shl rcx, 4
	lea rdx, [rip + c_runtime_long_3e2880]
	mov rbx, qword ptr [rcx + rdx]
	test rbx, rbx
	je .Lea0fd
.Lea0c8:
	shl rax, 4
	lea r14, [rip + c_runtime_long_3e2880]
	add r14, rax
	cmp byte ptr [rip + c_runtime_byte_3e30c8], 1
	jne .Lea10f
	mov rax, qword ptr [rip + c_runtime_long_3e30c0]
.Lea0e6:
	mov rcx, rbx
	call rax
	mov qword ptr [r14], 0
	mov word ptr [r14 + 8], 0
	xor eax, eax
	jmp .Lea106
.Lea0fd:
	xor eax, eax
	cmp r14d, 3
	adc eax, -1
.Lea106:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.Lea10f:
	lea rdi, [rip + aClosehandle]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e30c0], rax
	mov byte ptr [rip + c_runtime_byte_3e30c8], 1
	jmp .Lea0e6
	int3
	.size close_descriptor, . - close_descriptor
.endif

// Creates or opens a file and returns zero on failure.
.ifndef FROM_C_open_file_handle
	.section .text.open_file_handle,"ax",@progbits
	.globl open_file_handle
	.type open_file_handle,@function
open_file_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov r12d, ecx
	mov r15d, edx
	mov ebx, esi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e30b8], 1
	jne .Lea1db
	mov rax, qword ptr [rip + c_runtime_long_3e30b0]
.Lea192:
	movzx ecx, r12b
	shl ecx, 26
	or ecx, 128
	mov dword ptr [rsp + 32], r15d
	mov dword ptr [rsp + 40], ecx
	mov qword ptr [rsp + 48], 0
	mov rcx, r14
	mov edx, ebx
	mov r8d, 3
	xor r9d, r9d
	call rax
	cmp rax, -1
	jne .Lea1ce
	call set_errno_from_last_error
	xor eax, eax
.Lea1ce:
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lea1db:
	lea rdi, [rip + aCreatefilew_0]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e30b0], rax
	mov byte ptr [rip + c_runtime_byte_3e30b8], 1
	jmp .Lea192
	.size open_file_handle, . - open_file_handle
.endif

// Stores a handle in a free descriptor slot.
.ifndef FROM_C_assign_descriptor_to_handle
	.section .text.assign_descriptor_to_handle,"ax",@progbits
	.globl assign_descriptor_to_handle
	.type assign_descriptor_to_handle,@function
assign_descriptor_to_handle:
	mov eax, 3
	xor ecx, ecx
	lea rdx, [rip + c_runtime_long_3e2880]
.Lea205:
	cmp qword ptr [rcx + rdx + 48], 0
	.byte 0x74,0x24
	inc eax
	add rcx, 16
	cmp rcx, 2000
	jne .Lea205
	.size assign_descriptor_to_handle, . - assign_descriptor_to_handle
.endif

// Returns minus one when no descriptor slot is free.
.ifndef FROM_C_report_descriptor_table_full
	.section .text.report_descriptor_table_full,"ax",@progbits
	.globl report_descriptor_table_full
	.type report_descriptor_table_full,@function
report_descriptor_table_full:
	push rbp
	mov rbp, rsp
	mov edi, 24
	call set_errno_value
	mov eax, 4294967295
	pop rbp
	ret
	.globl inside_ea231
inside_ea231:
	mov qword ptr [rcx + rdx + 48], rdi
	mov byte ptr [rcx + rdx + 56], sil
	mov byte ptr [rcx + rdx + 57], 0
	ret
	.size report_descriptor_table_full, . - report_descriptor_table_full
.endif

// Opens a wide path with a mode as a stream.
.ifndef FROM_C_open_stream_wide
	.section .text.open_stream_wide,"ax",@progbits
	.globl open_stream_wide
	.type open_stream_wide,@function
open_stream_wide:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 1080
	mov rbx, rsi
	mov word ptr [rbp - 1084], 0
	test rdi, rdi
	je .Lea282
	mov rsi, -1
.Lea265:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lea265
	lea rdx, [rbp - 1084]
	mov ecx, 520
	call inside_a80b3
.Lea282:
	lea rdi, [rbp - 44]
	mov rsi, rbx
	call copy_open_mode_wide
	lea rdi, [rbp - 1084]
	call get_console_stream_number
	test eax, eax
	js .Lea2b4
	mov eax, eax
	lea rcx, [rax + 2*rax]
	shl rcx, 4
	lea rax, [rip + c_runtime_data_1f7e40]
	add rax, rcx
	jmp .Lea2e4
.Lea2b4:
	lea rdi, [rbp - 1084]
	lea rsi, [rbp - 44]
	lea rdx, [rbp - 12]
	call open_descriptor_with_mode
	test al, al
	je .Lea2e2
	mov ebx, dword ptr [rbp - 12]
	mov edi, ebx
	call create_stream_for_descriptor
	test rax, rax
	jne .Lea2e4
	mov edi, ebx
	call close_descriptor
.Lea2e2:
	xor eax, eax
.Lea2e4:
	add rsp, 1080
	pop rbx
	pop rbp
	ret
	.size open_stream_wide, . - open_stream_wide
.endif

// Clears and copies a wide open mode string.
.ifndef FROM_C_copy_open_mode_wide
	.section .text.copy_open_mode_wide,"ax",@progbits
	.globl copy_open_mode_wide
	.type copy_open_mode_wide,@function
copy_open_mode_wide:
	mov byte ptr [rdi], 0
	test rsi, rsi
	.byte 0x74,0x52
	.size copy_open_mode_wide, . - copy_open_mode_wide
.endif

// Converts the wide mode and skips leading spaces.
.ifndef FROM_C_convert_wide_open_mode
	.section .text.convert_wide_open_mode,"ax",@progbits
	.globl convert_wide_open_mode
	.type convert_wide_open_mode,@function
convert_wide_open_mode:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rax, -1
.Lea307:
	cmp word ptr [rsi + 2*rax + 2], 0
	lea rax, [rax + 1]
	jne .Lea307
	mov ecx, 32
	mov rdi, rsi
	mov rsi, rax
	mov rdx, rbx
	call convert_utf16_to_utf8_a7116
	cmp byte ptr [rbx], 32
	jne .Lea344
	lea r14, [rbx + 1]
.Lea32f:
	mov edx, 31
	mov rdi, rbx
	mov rsi, r14
	call memmove
	cmp byte ptr [rbx], 32
	je .Lea32f
.Lea344:
	pop rbx
	pop r14
	pop rbp
	.globl inside_ea348
inside_ea348:
	ret
	.size convert_wide_open_mode, . - convert_wide_open_mode
.endif

// Forwards to the narrow stream opener.
.ifndef FROM_C_fopen
	.section .text.fopen,"ax",@progbits
	.globl fopen
	.type fopen,@function
fopen:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp open_stream_narrow
	.size fopen, . - fopen
.endif

// Forwards to the wide stream opener.
.ifndef FROM_C__wfopen
	.section .text._wfopen,"ax",@progbits
	.globl _wfopen
	.type _wfopen,@function
_wfopen:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp open_stream_wide
	.size _wfopen, . - _wfopen
.endif

// Checks the arguments of a narrow checked open.
.ifndef FROM_C_fopen_s
	.section .text.fopen_s,"ax",@progbits
	.globl fopen_s
	.type fopen_s,@function
fopen_s:
	test rdi, rdi
	.byte 0x74,0x39
	test rsi, rsi
	.byte 0x74,0x34
	test rdx, rdx
	.byte 0x74,0x2f
	.size fopen_s, . - fopen_s
.endif

// Opens a narrow path, stores the stream and returns the error.
.ifndef FROM_C_store_opened_stream_narrow
	.section .text.store_opened_stream_narrow,"ax",@progbits
	.globl store_opened_stream_narrow
	.type store_opened_stream_narrow,@function
store_opened_stream_narrow:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, rsi
	mov rsi, rdx
	call open_stream_narrow
	mov rcx, rax
	mov qword ptr [rbx], rax
	xor eax, eax
	test rcx, rcx
	jne .Lea394
	call _errno
	mov eax, dword ptr [rax]
.Lea394:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_ea39b
inside_ea39b:
	mov edi, 22
	jmp set_errno_value
	.size store_opened_stream_narrow, . - store_opened_stream_narrow
.endif

// Checks the arguments of a wide checked open.
.ifndef FROM_C__wfopen_s
	.section .text._wfopen_s,"ax",@progbits
	.globl _wfopen_s
	.type _wfopen_s,@function
_wfopen_s:
	test rdi, rdi
	.byte 0x74,0x39
	test rsi, rsi
	.byte 0x74,0x34
	test rdx, rdx
	.byte 0x74,0x2f
	.size _wfopen_s, . - _wfopen_s
.endif

// Opens a wide path, stores the stream and returns the error.
.ifndef FROM_C_store_opened_stream_wide
	.section .text.store_opened_stream_wide,"ax",@progbits
	.globl store_opened_stream_wide
	.type store_opened_stream_wide,@function
store_opened_stream_wide:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, rsi
	mov rsi, rdx
	call open_stream_wide
	mov rcx, rax
	mov qword ptr [rbx], rax
	xor eax, eax
	test rcx, rcx
	jne .Lea3dc
	call _errno
	mov eax, dword ptr [rax]
.Lea3dc:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_ea3e3
inside_ea3e3:
	mov edi, 22
	jmp set_errno_value
	.size store_opened_stream_wide, . - store_opened_stream_wide
.endif

// Closes a stream and reopens it on a narrow path.
.ifndef FROM_C_freopen
	.section .text.freopen,"ax",@progbits
	.globl freopen
	.type freopen,@function
freopen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov rbx, rdx
	mov r14, rsi
	mov word ptr [rbp - 1116], 0
	test rdi, rdi
	je .Lea438
	mov rsi, -1
.Lea41c:
	cmp byte ptr [rdi + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lea41c
	lea rdx, [rbp - 1116]
	mov ecx, 520
	call convert_utf8_to_utf16_a81b7
.Lea438:
	test rbx, rbx
	je .Lea527
	mov rdi, rbx
	call close_stream_if_open
	lea rdi, [rbp - 1116]
	call get_console_stream_number
	mov r15d, eax
	lea r12, [rip + c_runtime_data_1f7e40]
	mov r13, rbx
	sub r13, r12
	jb .Lea49a
	lea rax, [rip + c_runtime_pointer_1f7ed0]
	cmp rbx, rax
	jae .Lea49a
	lea rsi, [rip + aNul]
	lea rdi, [rbp - 1116]
	call equals_name_ignoring_case
	xor ecx, ecx
	test al, al
	jne .Lea497
	shr r13, 4
	imul ecx, r13d, 2863311531
.Lea497:
	mov dword ptr [rbx + 28], ecx
.Lea49a:
	cmp rbx, r12
	jne .Lea4b8
	lea rsi, [rip + aConin]
	lea rdi, [rbp - 1116]
	call equals_name_ignoring_case
	mov byte ptr [rip + c_runtime_byte_3e3089], al
.Lea4b8:
	test r15d, r15d
	jns .Lea533
	lea r15, [rbp - 76]
	mov rdi, r15
	mov rsi, r14
	call copy_open_mode_narrow
	lea rdi, [rbp - 1116]
	lea rdx, [rbp - 44]
	mov rsi, r15
	call open_descriptor_with_mode
	test al, al
	je .Lea531
	mov r14d, dword ptr [rbp - 44]
	mov edi, 4152
	call malloc_a8935
	test rax, rax
	je .Lea531
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 32], xmm0
	movups xmmword ptr [rax + 16], xmm0
	mov dword ptr [rax + 48], 0
	mov qword ptr [rax + 8], rbx
	mov rcx, qword ptr [rip + c_runtime_long_3e30d0]
	mov qword ptr [rax], rcx
	mov qword ptr [rip + c_runtime_long_3e30d0], rax
	mov dword ptr [rbx + 28], r14d
	mov qword ptr [rbx + 40], rax
	jmp .Lea533
.Lea527:
	mov edi, 22
	call set_errno_value
.Lea531:
	xor ebx, ebx
.Lea533:
	mov rax, rbx
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size freopen, . - freopen
.endif

// Closes the stream when it has a buffer.
.ifndef FROM_C_close_stream_if_open
	.section .text.close_stream_if_open,"ax",@progbits
	.globl close_stream_if_open
	.type close_stream_if_open,@function
close_stream_if_open:
	cmp qword ptr [rdi + 40], 0
	.byte 0x74,0x4b
	.size close_stream_if_open, . - close_stream_if_open
.endif

// Closes the descriptor and frees the stream buffer.
.ifndef FROM_C_close_stream
	.section .text.close_stream,"ax",@progbits
	.globl close_stream
	.type close_stream,@function
close_stream:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call discard_stream_read_buffer
	mov edi, dword ptr [rbx + 28]
	call close_descriptor
	lea rax, [rip + c_runtime_long_3e30d0]
.Lea56c:
	mov rcx, rax
	mov rax, qword ptr [rax]
	test rax, rax
	je .Lea583
	cmp rax, qword ptr [rbx + 40]
	jne .Lea56c
	mov rax, qword ptr [rax]
	mov qword ptr [rcx], rax
.Lea583:
	mov rdi, qword ptr [rbx + 40]
	call free_a8957
	mov qword ptr [rbx + 40], 0
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_ea59a
inside_ea59a:
	ret
	.size close_stream, . - close_stream
.endif

// Closes a stream and reopens it on a wide path.
.ifndef FROM_C__wfreopen
	.section .text._wfreopen,"ax",@progbits
	.globl _wfreopen
	.type _wfreopen,@function
_wfreopen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov rbx, rdx
	mov r14, rsi
	mov word ptr [rbp - 1116], 0
	test rdi, rdi
	je .Lea5e7
	mov rsi, -1
.Lea5ca:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lea5ca
	lea rdx, [rbp - 1116]
	mov ecx, 520
	call inside_a80b3
.Lea5e7:
	test rbx, rbx
	je .Lea6d6
	mov rdi, rbx
	call close_stream_if_open
	lea rdi, [rbp - 1116]
	call get_console_stream_number
	mov r15d, eax
	lea r12, [rip + c_runtime_data_1f7e40]
	mov r13, rbx
	sub r13, r12
	jb .Lea649
	lea rax, [rip + c_runtime_pointer_1f7ed0]
	cmp rbx, rax
	jae .Lea649
	lea rsi, [rip + aNul]
	lea rdi, [rbp - 1116]
	call equals_name_ignoring_case
	xor ecx, ecx
	test al, al
	jne .Lea646
	shr r13, 4
	imul ecx, r13d, 2863311531
.Lea646:
	mov dword ptr [rbx + 28], ecx
.Lea649:
	cmp rbx, r12
	jne .Lea667
	lea rsi, [rip + aConin]
	lea rdi, [rbp - 1116]
	call equals_name_ignoring_case
	mov byte ptr [rip + c_runtime_byte_3e3089], al
.Lea667:
	test r15d, r15d
	jns .Lea6e2
	lea r15, [rbp - 76]
	mov rdi, r15
	mov rsi, r14
	call copy_open_mode_wide
	lea rdi, [rbp - 1116]
	lea rdx, [rbp - 44]
	mov rsi, r15
	call open_descriptor_with_mode
	test al, al
	je .Lea6e0
	mov r14d, dword ptr [rbp - 44]
	mov edi, 4152
	call malloc_a8935
	test rax, rax
	je .Lea6e0
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 32], xmm0
	movups xmmword ptr [rax + 16], xmm0
	mov dword ptr [rax + 48], 0
	mov qword ptr [rax + 8], rbx
	mov rcx, qword ptr [rip + c_runtime_long_3e30d0]
	mov qword ptr [rax], rcx
	mov qword ptr [rip + c_runtime_long_3e30d0], rax
	mov dword ptr [rbx + 28], r14d
	mov qword ptr [rbx + 40], rax
	jmp .Lea6e2
.Lea6d6:
	mov edi, 22
	call set_errno_value
.Lea6e0:
	xor ebx, ebx
.Lea6e2:
	mov rax, rbx
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size _wfreopen, . - _wfreopen
.endif

// Checks the output pointer of a narrow checked reopen.
.ifndef FROM_C_freopen_s
	.section .text.freopen_s,"ax",@progbits
	.globl freopen_s
	.type freopen_s,@function
freopen_s:
	test rdi, rdi
	.byte 0x74,0x32
	.size freopen_s, . - freopen_s
.endif

// Reopens, stores the stream and returns the error.
.ifndef FROM_C_store_reopened_stream_narrow
	.section .text.store_reopened_stream_narrow,"ax",@progbits
	.globl store_reopened_stream_narrow
	.type store_reopened_stream_narrow,@function
store_reopened_stream_narrow:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, rsi
	mov rsi, rdx
	mov rdx, rcx
	call freopen
	mov rcx, rax
	mov qword ptr [rbx], rax
	xor eax, eax
	test rcx, rcx
	jne .Lea727
	call _errno
	mov eax, dword ptr [rax]
.Lea727:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_ea72e
inside_ea72e:
	mov edi, 22
	jmp set_errno_value
	.size store_reopened_stream_narrow, . - store_reopened_stream_narrow
.endif

// Checks the output pointer of a wide checked reopen.
.ifndef FROM_C__wfreopen_s
	.section .text._wfreopen_s,"ax",@progbits
	.globl _wfreopen_s
	.type _wfreopen_s,@function
_wfreopen_s:
	test rdi, rdi
	.byte 0x74,0x32
	.size _wfreopen_s, . - _wfreopen_s
.endif

// Reopens with a wide path and returns the error.
.ifndef FROM_C_store_reopened_stream_wide
	.section .text.store_reopened_stream_wide,"ax",@progbits
	.globl store_reopened_stream_wide
	.type store_reopened_stream_wide,@function
store_reopened_stream_wide:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, rsi
	mov rsi, rdx
	mov rdx, rcx
	call _wfreopen
	mov rcx, rax
	mov qword ptr [rbx], rax
	xor eax, eax
	test rcx, rcx
	jne .Lea768
	call _errno
	mov eax, dword ptr [rax]
.Lea768:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_ea76f
inside_ea76f:
	mov edi, 22
	jmp set_errno_value
	.size store_reopened_stream_wide, . - store_reopened_stream_wide
.endif

// Makes a stream for a descriptor with a narrow mode.
.ifndef FROM_C__fdopen
	.section .text._fdopen,"ax",@progbits
	.globl _fdopen
	.type _fdopen,@function
_fdopen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov ebx, edi
	cmp edi, 2
	ja .Lea7a5
	mov eax, ebx
	lea rcx, [rax + 2*rax]
	shl rcx, 4
	lea rax, [rip + c_runtime_data_1f7e40]
	add rax, rcx
	jmp .Lea7f8
.Lea7a5:
	cmp ebx, 127
	ja .Lea7ec
	mov r15d, ebx
	shl r15, 4
	lea r12, [rip + c_runtime_long_3e2880]
	cmp qword ptr [r15 + r12], 0
	je .Lea7ec
	lea r14, [rbp - 64]
	mov rdi, r14
	call copy_open_mode_narrow
	mov rdi, r14
	mov esi, 98
	call strchr
	test rax, rax
	je .Lea7e3
	mov byte ptr [r15 + r12 + 8], 0
.Lea7e3:
	mov edi, ebx
	call create_stream_for_descriptor
	jmp .Lea7f8
.Lea7ec:
	mov edi, 9
	call set_errno_value
	xor eax, eax
.Lea7f8:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size _fdopen, . - _fdopen
.endif

// Makes a stream for a descriptor with a wide mode.
.ifndef FROM_C__wfdopen
	.section .text._wfdopen,"ax",@progbits
	.globl _wfdopen
	.type _wfdopen,@function
_wfdopen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov ebx, edi
	cmp edi, 2
	ja .Lea831
	mov eax, ebx
	lea rcx, [rax + 2*rax]
	shl rcx, 4
	lea rax, [rip + c_runtime_data_1f7e40]
	add rax, rcx
	jmp .Lea884
.Lea831:
	cmp ebx, 127
	ja .Lea878
	mov r15d, ebx
	shl r15, 4
	lea r12, [rip + c_runtime_long_3e2880]
	cmp qword ptr [r15 + r12], 0
	je .Lea878
	lea r14, [rbp - 64]
	mov rdi, r14
	call copy_open_mode_wide
	mov rdi, r14
	mov esi, 98
	call strchr
	test rax, rax
	je .Lea86f
	mov byte ptr [r15 + r12 + 8], 0
.Lea86f:
	mov edi, ebx
	call create_stream_for_descriptor
	jmp .Lea884
.Lea878:
	mov edi, 9
	call set_errno_value
	xor eax, eax
.Lea884:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size _wfdopen, . - _wfdopen
.endif

// Closes a stream and frees it unless it is a standard one.
.ifndef FROM_C_fclose
	.section .text.fclose,"ax",@progbits
	.globl fclose
	.type fclose,@function
fclose:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .Lea8c9
	mov r14, rdi
	call close_stream_if_open
	lea rax, [rip + c_runtime_data_1f7e40]
	xor ebx, ebx
	cmp r14, rax
	jb .Lea8bf
	lea rax, [rip + c_runtime_pointer_1f7ed0]
	cmp r14, rax
	jb .Lea8d8
.Lea8bf:
	mov rdi, r14
	call free_a8957
	jmp .Lea8d8
.Lea8c9:
	mov edi, 22
	call set_errno_value
	mov ebx, 4294967295
.Lea8d8:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size fclose, . - fclose
.endif

// Closes all non standard streams and counts them.
.ifndef FROM_C__fcloseall
	.section .text._fcloseall,"ax",@progbits
	.globl _fcloseall
	.type _fcloseall,@function
_fcloseall:
	push rbp
	mov rbp, rsp
	xor edi, edi
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_ea8eb
inside_ea8eb:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rip + c_runtime_long_3e30d0]
	test r15, r15
	je .Lea945
	mov ebx, edi
	xor r14d, r14d
	lea r12, [rip + c_runtime_data_1f7e40]
	lea r13, [rip + c_runtime_pointer_1f7ed0]
.Lea918:
	mov rax, r15
	mov r15, qword ptr [r15]
	mov rdi, qword ptr [rax + 8]
	cmp rdi, r12
	jb .Lea92c
	cmp rdi, r13
	jb .Lea93e
.Lea92c:
	test bl, bl
	je .Lea936
	cmp byte ptr [rax + 16], 0
	je .Lea93e
.Lea936:
	call fclose
	inc r14d
.Lea93e:
	test r15, r15
	jne .Lea918
	jmp .Lea948
.Lea945:
	xor r14d, r14d
.Lea948:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size _fcloseall, . - _fcloseall
.endif

// Reads items from a stream.
.ifndef FROM_C_fread
	.section .text.fread,"ax",@progbits
	.globl fread
	.type fread,@function
fread:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	xor eax, eax
	test rsi, rsi
	je .Lea983
	test rdx, rdx
	je .Lea983
	mov rsi, rdi
	imul rdx, rbx
	mov rdi, rcx
	call read_bytes_from_stream
	xor edx, edx
	div rbx
.Lea983:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size fread, . - fread
.endif

// Checks the item count and forwards the checked read.
.ifndef FROM_C_fread_s
	.section .text.fread_s,"ax",@progbits
	.globl fread_s
	.type fread_s,@function
fread_s:
	test rdx, rdx
	.byte 0x74,0x22
	.size fread_s, . - fread_s
.endif

// Reads items only if they fit in the buffer.
.ifndef FROM_C_read_items_with_limit
	.section .text.read_items_with_limit,"ax",@progbits
	.globl read_items_with_limit
	.type read_items_with_limit,@function
read_items_with_limit:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdx
	mov rax, rsi
	xor edx, edx
	div rbx
	cmp rax, rcx
	jae .Lea9b4
	mov edi, 34
	call set_errno_value
	jmp .Lea9d2
	.globl inside_ea9b1
inside_ea9b1:
	xor eax, eax
	ret
.Lea9b4:
	test rcx, rcx
	je .Lea9d2
	mov rsi, rdi
	imul rcx, rbx
	mov rdi, r8
	mov rdx, rcx
	call read_bytes_from_stream
	xor edx, edx
	div rbx
	jmp .Lea9d4
.Lea9d2:
	xor eax, eax
.Lea9d4:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size read_items_with_limit, . - read_items_with_limit
.endif

// Writes items to a stream.
.ifndef FROM_C_fwrite
	.section .text.fwrite,"ax",@progbits
	.globl fwrite
	.type fwrite,@function
fwrite:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdx
	mov rdx, rsi
	xor eax, eax
	test rsi, rsi
	je .Leaa0c
	test rbx, rbx
	je .Leaa0c
	mov rsi, rdi
	imul rdx, rbx
	mov rdi, rcx
	call write_bytes_to_stream
	mov ecx, eax
	xor eax, eax
	test cl, cl
	cmovne rax, rbx
.Leaa0c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size fwrite, . - fwrite
.endif

// Reads one byte from a stream.
.ifndef FROM_C_fgetc
	.section .text.fgetc,"ax",@progbits
	.globl fgetc
	.type fgetc,@function
fgetc:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 9]
	mov edx, 1
	mov rsi, rbx
	call read_bytes_from_stream
	movzx edx, byte ptr [rbx]
	xor ecx, ecx
	cmp rax, 1
	sbb ecx, ecx
	or ecx, edx
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size fgetc, . - fgetc
.endif

// Pushes one character back onto a stream.
.ifndef FROM_C_ungetc
	.section .text.ungetc,"ax",@progbits
	.globl ungetc
	.type ungetc,@function
ungetc:
	mov eax, 4294967295
	test edi, edi
	js .Leaad7
	test rsi, rsi
	je .Leaad7
	mov rcx, qword ptr [rsi + 40]
	test rcx, rcx
	je .Leaad7
	push rbp
	mov rbp, rsp
	mov r8d, dword ptr [rcx + 28]
	cmp r8, 16
	je .Leaad6
	test r8d, r8d
	jne .Leaac2
	mov eax, dword ptr [rcx + 20]
	test eax, eax
	je .Leaac2
	lea edx, [rax - 1]
	movsx r9d, byte ptr [rcx + rdx + 52]
	movsx r10d, dil
	cmp r10d, r9d
	jne .Leaac2
	cmp edi, 10
	jne .Leaabd
	cmp eax, 1
	je .Leaabd
	movsxd rsi, dword ptr [rsi + 28]
	shl rsi, 4
	lea r8, [rip + c_runtime_long_3e2880]
	cmp byte ptr [rsi + r8 + 8], 0
	je .Leaabd
	lea esi, [rax - 2]
	xor edx, edx
	cmp byte ptr [rcx + rsi + 52], 13
	sete dl
	not edx
	add edx, eax
.Leaabd:
	mov dword ptr [rcx + 20], edx
	jmp .Leaace
.Leaac2:
	lea eax, [r8 + 1]
	mov dword ptr [rcx + 28], eax
	mov byte ptr [rcx + r8 + 32], dil
.Leaace:
	mov byte ptr [rcx + 50], 0
	movzx eax, dil
.Leaad6:
	pop rbp
.Leaad7:
	ret
	.size ungetc, . - ungetc
.endif

// Writes one character to a stream.
.ifndef FROM_C_fputc
	.section .text.fputc,"ax",@progbits
	.globl fputc
	.type fputc,@function
fputc:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 9]
	mov byte ptr [rbx], dil
	mov edx, 1
	mov rdi, rsi
	mov rsi, rbx
	call write_bytes_to_stream
	movzx ecx, byte ptr [rbx]
	test al, al
	mov eax, 4294967295
	cmovne eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size fputc, . - fputc
.endif

// Writes one character to standard output.
.ifndef FROM_C_putchar
	.section .text.putchar,"ax",@progbits
	.globl putchar
	.type putchar,@function
putchar:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 9]
	mov byte ptr [rbx], dil
	lea rdi, [rip + c_runtime_data_1f7e70]
	mov edx, 1
	mov rsi, rbx
	call write_bytes_to_stream
	movzx ecx, byte ptr [rbx]
	test al, al
	mov eax, 4294967295
	cmovne eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size putchar, . - putchar
.endif

// Reads one character from standard input.
.ifndef FROM_C_getchar
	.section .text.getchar,"ax",@progbits
	.globl getchar
	.type getchar,@function
getchar:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdi, [rip + c_runtime_data_1f7e40]
	lea rbx, [rbp - 9]
	mov edx, 1
	mov rsi, rbx
	call read_bytes_from_stream
	movzx edx, byte ptr [rbx]
	xor ecx, ecx
	cmp rax, 1
	sbb ecx, ecx
	or ecx, edx
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size getchar, . - getchar
.endif

// Reads one wide character by decoding UTF-8 from a stream.
.ifndef FROM_C_fgetwc
	.section .text.fgetwc,"ax",@progbits
	.globl fgetwc
	.type fgetwc,@function
fgetwc:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	test rdi, rdi
	je .Leaba2
	mov rcx, qword ptr [rbx + 40]
	test rcx, rcx
	je .Leaba2
	movzx eax, word ptr [rcx + 48]
	test ax, ax
	je .Leaba2
	mov word ptr [rcx + 48], 0
	jmp .Leac29
.Leaba2:
	lea rsi, [rbp - 17]
	mov edx, 1
	mov rdi, rbx
	call read_bytes_from_stream
	test rax, rax
	je .Leac25
	mov al, byte ptr [rbp - 17]
	mov byte ptr [rbp - 21], al
	mov edx, 3
	cmp al, -17
	ja .Leabd7
	mov edx, 2
	cmp al, -33
	ja .Leabd7
	xor edx, edx
	cmp al, -62
	setae dl
.Leabd7:
	lea r14, [rbp - 32]
	mov qword ptr [r14], 0
	lea rsi, [rbp - 20]
	mov rdi, rbx
	call read_bytes_from_stream
	lea rsi, [rax + 1]
	lea rdi, [rbp - 21]
	mov rdx, r14
	call decode_utf8_character
	cmp eax, 65536
	jb .Leac29
	mov ecx, eax
	and ecx, 1023
	or ecx, 56320
	mov rdx, qword ptr [rbx + 40]
	mov word ptr [rdx + 48], cx
	shr eax, 10
	add eax, 4294956992
	jmp .Leac29
.Leac25:
	mov ax, 65535
.Leac29:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size fgetwc, . - fgetwc
.endif

// Writes one wide character, joining surrogate pairs.
.ifndef FROM_C_fputwc
	.section .text.fputwc,"ax",@progbits
	.globl fputwc
	.type fputwc,@function
fputwc:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rsi, rsi
	je .Leaca7
	mov ebx, edi
	mov eax, dword ptr [rsi + 32]
	mov word ptr [rbp - 12], ax
	mov word ptr [rbp - 10], bx
	mov ecx, edi
	and ecx, 64512
	xor edx, edx
	cmp ecx, 55296
	cmove edx, edi
	movzx edx, dx
	mov dword ptr [rsi + 32], edx
	je .Leaca3
	test eax, eax
	sete al
	movzx ecx, cx
	cmp ecx, 56320
	setne cl
	or cl, al
	movzx ecx, cl
	lea rax, [2*rcx - 12]
	add rax, rbp
	mov edx, 2
	sub rdx, rcx
	mov rdi, rsi
	mov rsi, rax
	call write_wide_text_to_stream
	mov ecx, eax
	mov ax, 65535
	test cl, cl
	je .Leacb5
.Leaca3:
	mov eax, ebx
	jmp .Leacb5
.Leaca7:
	mov edi, 22
	call set_errno_value
	mov ax, 65535
.Leacb5:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size fputwc, . - fputwc
.endif

// Reads a line from standard input into a sized buffer.
.ifndef FROM_C_gets_s
	.section .text.gets_s,"ax",@progbits
	.globl gets_s
	.type gets_s,@function
gets_s:
	push rbp
	mov rbp, rsp
	mov esi, 2147483647
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_eaccb
inside_eaccb:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .Lead15
	mov r14, rsi
	test rsi, rsi
	je .Lead15
	mov rbx, rdi
	lea rdi, [rip + c_runtime_data_1f7e40]
	lea rsi, [rbp - 41]
	mov edx, 1
	call read_bytes_from_stream
	test rax, rax
	je .Lead21
	mov cl, byte ptr [rbp - 41]
	cmp cl, 10
	jne .Lead38
	xor r13d, r13d
.Lead0e:
	mov byte ptr [rbx + r13], 0
	jmp .Lead26
.Lead15:
	mov edi, 22
.Lead1a:
	call set_errno_value
	jmp .Lead24
.Lead21:
	mov byte ptr [rbx], 0
.Lead24:
	xor ebx, ebx
.Lead26:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lead38:
	dec r14
	xor r13d, r13d
	lea r15, [rip + c_runtime_data_1f7e40]
	lea r12, [rbp - 41]
.Lead49:
	cmp r14, r13
	je .Lead81
	mov byte ptr [rbx + r13], cl
	inc r13
	mov edx, 1
	mov rdi, r15
	mov rsi, r12
	call read_bytes_from_stream
	test rax, rax
	setne dl
	mov cl, byte ptr [rbp - 41]
	cmp cl, 10
	sete sil
	test rax, rax
	je .Lead0e
	and dl, sil
	je .Lead49
	jmp .Lead0e
.Lead81:
	mov byte ptr [rbx], 0
	mov edi, 34
	jmp .Lead1a
	.size gets_s, . - gets_s
.endif

// Reads a wide line from standard input into a sized buffer.
.ifndef FROM_C__getws_s
	.section .text._getws_s,"ax",@progbits
	.globl _getws_s
	.type _getws_s,@function
_getws_s:
	push rbp
	mov rbp, rsp
	mov esi, 2147483647
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_ead9a
inside_ead9a:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test rdi, rdi
	je .Leadf9
	mov r14, rsi
	test rsi, rsi
	je .Leadf9
	mov rbx, rdi
	lea rdi, [rip + c_runtime_data_1f7e40]
	call fgetwc
	cmp ax, -1
	je .Leae0e
	dec r14
	xor r12d, r12d
	lea r15, [rip + c_runtime_data_1f7e40]
.Leadd4:
	cmp ax, -1
	je .Leae05
	movzx ecx, ax
	cmp ecx, 10
	je .Leae05
	cmp r14, r12
	je .Leae21
	mov word ptr [rbx + 2*r12], ax
	inc r12
	mov rdi, r15
	call fgetwc
	jmp .Leadd4
.Leadf9:
	mov edi, 22
.Leadfe:
	call set_errno_value
	jmp .Leae13
.Leae05:
	mov word ptr [rbx + 2*r12], 0
	jmp .Leae15
.Leae0e:
	mov word ptr [rbx], 0
.Leae13:
	xor ebx, ebx
.Leae15:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Leae21:
	mov word ptr [rbx], 0
	mov edi, 34
	jmp .Leadfe
	.size _getws_s, . - _getws_s
.endif

// Reads a 32 bit value from a stream.
.ifndef FROM_C__getw
	.section .text._getw,"ax",@progbits
	.globl _getw
	.type _getw,@function
_getw:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rsi, [rbp - 4]
	mov edx, 4
	call read_bytes_from_stream
	mov rcx, rax
	mov eax, 4294967295
	cmp rcx, 4
	jne .Leae54
	mov eax, dword ptr [rbp - 4]
.Leae54:
	add rsp, 16
	pop rbp
	ret
	.size _getw, . - _getw
.endif

// Writes a 32 bit value to a stream.
.ifndef FROM_C__putw
	.section .text._putw,"ax",@progbits
	.globl _putw
	.type _putw,@function
_putw:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rsi
	lea rsi, [rbp - 4]
	mov dword ptr [rsi], edi
	mov edx, 4
	mov rdi, rax
	call write_bytes_to_stream
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .Leae86
	mov eax, dword ptr [rbp - 4]
.Leae86:
	add rsp, 16
	pop rbp
	ret
	.size _putw, . - _putw
.endif

// Reads a line from a stream.
.ifndef FROM_C_fgets
	.section .text.fgets,"ax",@progbits
	.globl fgets
	.type fgets,@function
fgets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp esi, 2
	jl .Leaeea
	mov r14, rdx
	mov rbx, rdi
	mov r13d, esi
	xor r12d, r12d
	lea r15, [rbp - 41]
.Leaeaf:
	mov edx, 1
	mov rdi, r14
	mov rsi, r15
	call read_bytes_from_stream
	test rax, rax
	je .Leaedc
	mov al, byte ptr [rbp - 41]
	mov byte ptr [rbx + r12], al
	lea rcx, [r12 + 2]
	inc r12
	cmp rcx, r13
	jae .Leaedc
	cmp al, 10
	jne .Leaeaf
.Leaedc:
	test r12d, r12d
	je .Leaeea
	mov eax, r12d
	mov byte ptr [rbx + rax], 0
	jmp .Leaeec
.Leaeea:
	xor ebx, ebx
.Leaeec:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fgets, . - fgets
.endif

// Reads a wide line from a stream.
.ifndef FROM_C_fgetws
	.section .text.fgetws,"ax",@progbits
	.globl fgetws
	.type fgetws,@function
fgetws:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp esi, 2
	jl .Leaf4f
	mov r14, rdx
	mov rbx, rdi
	mov r12d, esi
	xor r15d, r15d
.Leaf1a:
	mov rdi, r14
	call fgetwc
	cmp ax, -1
	je .Leaf3f
	mov word ptr [rbx + 2*r15], ax
	lea rcx, [r15 + 2]
	inc r15
	cmp rcx, r12
	jae .Leaf3f
	cmp ax, 10
	jne .Leaf1a
.Leaf3f:
	test r15d, r15d
	je .Leaf4f
	mov eax, r15d
	mov word ptr [rbx + 2*rax], 0
	jmp .Leaf51
.Leaf4f:
	xor ebx, ebx
.Leaf51:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size fgetws, . - fgetws
.endif

// Writes a narrow string to a stream.
.ifndef FROM_C_fputs
	.section .text.fputs,"ax",@progbits
	.globl fputs
	.type fputs,@function
fputs:
	mov rax, rsi
	mov rsi, rdi
	mov rdx, -1
.Leaf6a:
	cmp byte ptr [rsi + rdx + 1], 0
	lea rdx, [rdx + 1]
	jne .Leaf6a
	.size fputs, . - fputs
.endif

// Writes bytes and returns zero or minus one.
.ifndef FROM_C_write_string_and_get_status
	.section .text.write_string_and_get_status,"ax",@progbits
	.globl write_string_and_get_status
	.type write_string_and_get_status,@function
write_string_and_get_status:
	push rbp
	mov rbp, rsp
	mov rdi, rax
	call write_bytes_to_stream
	movzx eax, al
	dec eax
	pop rbp
	ret
	.size write_string_and_get_status, . - write_string_and_get_status
.endif

// Writes a wide string to a stream.
.ifndef FROM_C_fputws
	.section .text.fputws,"ax",@progbits
	.globl fputws
	.type fputws,@function
fputws:
	mov rax, rsi
	mov rsi, rdi
	mov rdx, -1
.Leaf95:
	cmp word ptr [rsi + 2*rdx + 2], 0
	lea rdx, [rdx + 1]
	jne .Leaf95
	.size fputws, . - fputws
.endif

// Writes wide text and returns zero or minus one.
.ifndef FROM_C_write_wide_string_and_get_status
	.section .text.write_wide_string_and_get_status,"ax",@progbits
	.globl write_wide_string_and_get_status
	.type write_wide_string_and_get_status,@function
write_wide_string_and_get_status:
	push rbp
	mov rbp, rsp
	mov rdi, rax
	call write_wide_text_to_stream
	movzx eax, al
	dec eax
	pop rbp
	ret
	.size write_wide_string_and_get_status, . - write_wide_string_and_get_status
.endif

// Writes a string and a newline to standard output.
.ifndef FROM_C_puts
	.section .text.puts,"ax",@progbits
	.globl puts
	.type puts,@function
puts:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rsi, rdi
	mov byte ptr [rbp - 1], 10
	mov rdx, -1
.Leafca:
	cmp byte ptr [rsi + rdx + 1], 0
	lea rdx, [rdx + 1]
	jne .Leafca
	lea rdi, [rip + c_runtime_data_1f7e70]
	call write_bytes_to_stream
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .Leb006
	lea rdi, [rip + c_runtime_data_1f7e70]
	lea rsi, [rbp - 1]
	mov edx, 1
	call write_bytes_to_stream
	movzx eax, al
	dec eax
.Leb006:
	add rsp, 16
	pop rbp
	ret
	.size puts, . - puts
.endif

// Writes a wide string and a newline to standard output.
.ifndef FROM_C__putws
	.section .text._putws,"ax",@progbits
	.globl _putws
	.type _putws,@function
_putws:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rsi, rdi
	mov word ptr [rbp - 2], 10
	mov rdx, -1
.Leb024:
	cmp word ptr [rsi + 2*rdx + 2], 0
	lea rdx, [rdx + 1]
	jne .Leb024
	lea rdi, [rip + c_runtime_data_1f7e70]
	call write_wide_text_to_stream
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .Leb061
	lea rdi, [rip + c_runtime_data_1f7e70]
	lea rsi, [rbp - 2]
	mov edx, 1
	call write_wide_text_to_stream
	movzx eax, al
	dec eax
.Leb061:
	add rsp, 16
	pop rbp
	ret
	.size _putws, . - _putws
.endif

// Flushes one stream or all standard streams.
.ifndef FROM_C_fflush
	.section .text.fflush,"ax",@progbits
	.globl fflush
	.type fflush,@function
fflush:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r14, -2
	lea r15, [rip + c_runtime_data_1f7e70]
.Leb082:
	test rbx, rbx
	je .Leb08c
	cmp r15, rbx
	jne .Leb095
.Leb08c:
	lea edi, [r14 + 3]
	call flush_console_line_to_log
.Leb095:
	add r15, 48
	inc r14
	jne .Leb082
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size fflush, . - fflush
.endif

// Flushes all streams and returns their count.
.ifndef FROM_C__flushall
	.section .text._flushall,"ax",@progbits
	.globl _flushall
	.type _flushall,@function
_flushall:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rdx, qword ptr [rip + c_runtime_long_3e30d0]
	mov ebx, 3
	test rdx, rdx
	je .Leb0f6
	lea rax, [rip + c_runtime_data_1f7e40]
	lea rcx, [rip + c_runtime_pointer_1f7ed0]
.Leb0d1:
	mov rsi, qword ptr [rdx + 8]
	mov rdi, qword ptr [rdx]
	cmp rsi, rax
	setb dl
	cmp rsi, rcx
	setae sil
	or sil, dl
	movzx edx, sil
	add ebx, edx
	mov rdx, rdi
	test rdi, rdi
	jne .Leb0d1
.Leb0f6:
	mov r14, -2
.Leb0fd:
	lea edi, [r14 + 3]
	call flush_console_line_to_log
	inc r14
	jne .Leb0fd
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size _flushall, . - _flushall
.endif

// Forwards a 32 bit seek on a stream.
.ifndef FROM_C_fseek
	.section .text.fseek,"ax",@progbits
	.globl fseek
	.type fseek,@function
fseek:
	push rbp
	mov rbp, rsp
	movsxd rsi, esi
	pop rbp
	jmp seek_stream
	.size fseek, . - fseek
.endif

// Returns minus one for no stream, else the position.
.ifndef FROM_C_ftell
	.section .text.ftell,"ax",@progbits
	.globl ftell
	.type ftell,@function
ftell:
	test rdi, rdi
	.byte 0x74,0x1c
	.size ftell, . - ftell
.endif

// Returns the position if it fits in 32 bits.
.ifndef FROM_C_get_position_as_long
	.section .text.get_position_as_long,"ax",@progbits
	.globl get_position_as_long
	.type get_position_as_long,@function
get_position_as_long:
	push rbp
	mov rbp, rsp
	call get_stream_position
	mov rcx, rax
	cmp rax, 2147483647
	mov eax, 4294967295
	cmovle eax, ecx
	pop rbp
	ret
	.globl inside_eb140
inside_eb140:
	mov eax, 4294967295
	ret
	.size get_position_as_long, . - get_position_as_long
.endif

// Returns the 64 bit stream position.
.ifndef FROM_C__ftelli64
	.section .text._ftelli64,"ax",@progbits
	.globl _ftelli64
	.type _ftelli64,@function
_ftelli64:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Leb155
	pop rbp
	jmp get_stream_position
.Leb155:
	mov rax, -1
	pop rbp
	ret
	.size _ftelli64, . - _ftelli64
.endif

// Stores the stream position.
.ifndef FROM_C_fgetpos
	.section .text.fgetpos,"ax",@progbits
	.globl fgetpos
	.type fgetpos,@function
fgetpos:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	test rdi, rdi
	je .Leb173
	call get_stream_position
	jmp .Leb17a
.Leb173:
	mov rax, -1
.Leb17a:
	mov qword ptr [rbx], rax
	sar rax, 63
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size fgetpos, . - fgetpos
.endif

// Seeks to a stored position.
.ifndef FROM_C_fsetpos
	.section .text.fsetpos,"ax",@progbits
	.globl fsetpos
	.type fsetpos,@function
fsetpos:
	push rbp
	mov rbp, rsp
	mov rsi, qword ptr [rsi]
	xor edx, edx
	pop rbp
	jmp seek_stream
	.size fsetpos, . - fsetpos
.endif

// Seeks to the start and clears stream flags.
.ifndef FROM_C_rewind
	.section .text.rewind,"ax",@progbits
	.globl rewind
	.type rewind,@function
rewind:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	xor esi, esi
	xor edx, edx
	call seek_stream
	test rbx, rbx
	je .Leb1bd
	mov rax, qword ptr [rbx + 40]
	test rax, rax
	je .Leb1bd
	mov word ptr [rax + 50], 0
.Leb1bd:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size rewind, . - rewind
.endif

// Clears the flags of a valid stream.
.ifndef FROM_C_clearerr
	.section .text.clearerr,"ax",@progbits
	.globl clearerr
	.type clearerr,@function
clearerr:
	test rdi, rdi
	.byte 0x74,0x14
	mov rax, qword ptr [rdi + 40]
	test rax, rax
	.byte 0x74,0x0b
	.size clearerr, . - clearerr
.endif

// Zeroes the end and error marks.
.ifndef FROM_C_clear_stream_flags
	.section .text.clear_stream_flags,"ax",@progbits
	.globl clear_stream_flags
	.type clear_stream_flags,@function
clear_stream_flags:
	push rbp
	mov rbp, rsp
	mov word ptr [rax + 50], 0
	pop rbp
	.globl inside_eb1dd
inside_eb1dd:
	ret
	.size clear_stream_flags, . - clear_stream_flags
.endif

// Tests a stream for end of file.
.ifndef FROM_C_feof
	.section .text.feof,"ax",@progbits
	.globl feof
	.type feof,@function
feof:
	test rdi, rdi
	.byte 0x74,0x17
	mov rax, qword ptr [rdi + 40]
	test rax, rax
	.byte 0x74,0x12
	.size feof, . - feof
.endif

// Returns the end of file mark.
.ifndef FROM_C_read_stream_end_mark
	.section .text.read_stream_end_mark,"ax",@progbits
	.globl read_stream_end_mark
	.type read_stream_end_mark,@function
read_stream_end_mark:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rax + 50], 0
	setne al
	pop rbp
	jmp .Leb205
	.globl inside_eb1fa
inside_eb1fa:
	xor eax, eax
	jmp .Leb205
	.globl inside_eb1fe
inside_eb1fe:
	cmp dword ptr [rdi + 28], 0
	sete al
.Leb205:
	movzx eax, al
	ret
	.size read_stream_end_mark, . - read_stream_end_mark
.endif

// Tests a stream for errors.
.ifndef FROM_C_ferror
	.section .text.ferror,"ax",@progbits
	.globl ferror
	.type ferror,@function
ferror:
	xor eax, eax
	test rdi, rdi
	.byte 0x74,0x12
	mov rcx, qword ptr [rdi + 40]
	test rcx, rcx
	.byte 0x74,0x09
	.size ferror, . - ferror
.endif

// Returns the error mark byte.
.ifndef FROM_C_read_stream_error_mark
	.section .text.read_stream_error_mark,"ax",@progbits
	.globl read_stream_error_mark
	.type read_stream_error_mark,@function
read_stream_error_mark:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rcx + 51]
	pop rbp
	.globl inside_eb222
inside_eb222:
	ret
	.size read_stream_error_mark, . - read_stream_error_mark
.endif

// Checked clearing of stream flags.
.ifndef FROM_C_clearerr_s
	.section .text.clearerr_s,"ax",@progbits
	.globl clearerr_s
	.type clearerr_s,@function
clearerr_s:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Leb23f
	mov rax, qword ptr [rdi + 40]
	test rax, rax
	je .Leb23b
	mov word ptr [rax + 50], 0
.Leb23b:
	xor eax, eax
	pop rbp
	ret
.Leb23f:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size clearerr_s, . - clearerr_s
.endif

// Unsure: ignores the request and returns success.
.ifndef FROM_C_setvbuf
	.section .text.setvbuf,"ax",@progbits
	.globl setvbuf
	.type setvbuf,@function
setvbuf:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size setvbuf, . - setvbuf
.endif

// Returns the descriptor of a stream.
.ifndef FROM_C__fileno
	.section .text._fileno,"ax",@progbits
	.globl _fileno
	.type _fileno,@function
_fileno:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Leb260
	mov eax, dword ptr [rdi + 28]
	jmp .Leb265
.Leb260:
	mov eax, 4294967295
.Leb265:
	pop rbp
	ret
	.size _fileno, . - _fileno
.endif

// Returns addresses of fields inside a stream.
.ifndef FROM_C__get_stream_buffer_pointers
	.section .text._get_stream_buffer_pointers,"ax",@progbits
	.globl _get_stream_buffer_pointers
	.type _get_stream_buffer_pointers,@function
_get_stream_buffer_pointers:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Leb294
	test rsi, rsi
	je .Leb27c
	lea rax, [rdi + 16]
	mov qword ptr [rsi], rax
.Leb27c:
	test rdx, rdx
	je .Leb284
	mov qword ptr [rdx], rdi
.Leb284:
	test rcx, rcx
	je .Leb290
	add rdi, 8
	mov qword ptr [rcx], rdi
.Leb290:
	xor eax, eax
	pop rbp
	ret
.Leb294:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size _get_stream_buffer_pointers, . - _get_stream_buffer_pointers
.endif

// Creates a temporary stream that is removed on close.
.ifndef FROM_C_tmpfile
	.section .text.tmpfile,"ax",@progbits
	.globl tmpfile
	.type tmpfile,@function
tmpfile:
	push rbp
	mov rbp, rsp
	sub rsp, 528
	lea rdi, [rbp - 528]
	call make_temporary_file_path
	test al, al
	je .Leb2dc
	lea rsi, [rip + aW_0]
	lea rdi, [rbp - 528]
	call open_stream_wide
	test rax, rax
	je .Leb2dc
	mov rcx, qword ptr [rax + 40]
	mov byte ptr [rcx + 16], 1
	jmp .Leb2de
.Leb2dc:
	xor eax, eax
.Leb2de:
	add rsp, 528
	pop rbp
	ret
	.size tmpfile, . - tmpfile
.endif

// Builds a new file name in the temporary folder.
.ifndef FROM_C_make_temporary_file_path
	.section .text.make_temporary_file_path,"ax",@progbits
	.globl make_temporary_file_path
	.type make_temporary_file_path,@function
make_temporary_file_path:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 552
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e30e0], 0
	je .Leb34b
.Leb2ff:
	cmp byte ptr [rip + c_runtime_byte_3e30f0], 0
	je .Leb367
.Leb308:
	lea rdx, [rbp - 528]
	mov ecx, 260
	call qword ptr [rip + c_runtime_long_3e30d8]
	test eax, eax
	je .Leb33f
	lea rdx, [rip + aS_1]
	lea rcx, [rbp - 528]
	xor r8d, r8d
	mov r9, rbx
	call qword ptr [rip + c_runtime_long_3e30e8]
	test eax, eax
	setne al
	jmp .Leb341
.Leb33f:
	xor eax, eax
.Leb341:
	add rsp, 552
	pop rbx
	pop rbp
	ret
.Leb34b:
	lea rdi, [rip + aGettemppathw]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e30d8], rax
	mov byte ptr [rip + c_runtime_byte_3e30e0], 1
	jmp .Leb2ff
.Leb367:
	lea rdi, [rip + aGettempfilenam]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e30e8], rax
	mov byte ptr [rip + c_runtime_byte_3e30f0], 1
	jmp .Leb308
	.size make_temporary_file_path, . - make_temporary_file_path
.endif

// Checks the output pointer of a checked temporary file.
.ifndef FROM_C_tmpfile_s
	.section .text.tmpfile_s,"ax",@progbits
	.globl tmpfile_s
	.type tmpfile_s,@function
tmpfile_s:
	test rdi, rdi
	.byte 0x74,0x29
	.size tmpfile_s, . - tmpfile_s
.endif

// Stores a new temporary stream and returns the error.
.ifndef FROM_C_store_temporary_stream
	.section .text.store_temporary_stream,"ax",@progbits
	.globl store_temporary_stream
	.type store_temporary_stream,@function
store_temporary_stream:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call tmpfile
	mov rcx, rax
	mov qword ptr [rbx], rax
	xor eax, eax
	test rcx, rcx
	jne .Leb3aa
	call _errno
	mov eax, dword ptr [rax]
.Leb3aa:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_eb3b1
inside_eb3b1:
	mov edi, 22
	jmp set_errno_value
	.size store_temporary_stream, . - store_temporary_stream
.endif

// Unsure: small wrapper that closes the open streams.
.ifndef FROM_C__rmtmp
	.section .text._rmtmp,"ax",@progbits
	.globl _rmtmp
	.type _rmtmp,@function
_rmtmp:
	push rbp
	mov rbp, rsp
	mov edi, 1
	pop rbp
	jmp inside_ea8eb
	.size _rmtmp, . - _rmtmp
.endif

// Returns a temporary file name, narrow.
.ifndef FROM_C_tmpnam
	.section .text.tmpnam,"ax",@progbits
	.globl tmpnam
	.type tmpnam,@function
tmpnam:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	lea rbx, [rip + c_runtime_data_3e3100]
	cmovne rbx, rdi
	mov esi, 260
	mov rdi, rbx
	call tmpnam_s
	xor ecx, ecx
	test eax, eax
	cmove rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size tmpnam, . - tmpnam
.endif

// Writes a temporary file name into a sized narrow buffer.
.ifndef FROM_C_tmpnam_s
	.section .text.tmpnam_s,"ax",@progbits
	.globl tmpnam_s
	.type tmpnam_s,@function
tmpnam_s:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 560
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3210], 0
	je .Leb4af
.Leb41e:
	test rbx, rbx
	je .Leb481
	test r14, r14
	je .Leb481
	lea rdi, [rbp - 544]
	call make_temporary_file_path
	test al, al
	je .Leb496
	lea rcx, [rbp - 544]
	call qword ptr [rip + c_runtime_long_3e3208]
	mov rsi, -1
.Leb44c:
	cmp word ptr [rbp + 2*rsi - 542], 0
	lea rsi, [rsi + 1]
	jne .Leb44c
	lea rdi, [rbp - 544]
	mov rdx, rbx
	mov rcx, r14
	call convert_utf16_to_utf8_a7116
	mov rcx, rax
	xor eax, eax
	cmp rcx, r14
	jb .Leb4a3
	mov byte ptr [rbx], 0
	mov edi, 34
	jmp .Leb49e
.Leb481:
	mov edi, 22
	add rsp, 560
	pop rbx
	pop r14
	pop rbp
	jmp set_errno_value
.Leb496:
	mov byte ptr [rbx], 0
	mov edi, 2
.Leb49e:
	call set_errno_value
.Leb4a3:
	add rsp, 560
	pop rbx
	pop r14
	pop rbp
	ret
.Leb4af:
	lea rdi, [rip + aDeletefilew_0]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3208], rax
	mov byte ptr [rip + c_runtime_byte_3e3210], 1
	jmp .Leb41e
	.size tmpnam_s, . - tmpnam_s
.endif

// Returns a temporary file name, wide.
.ifndef FROM_C__wtmpnam
	.section .text._wtmpnam,"ax",@progbits
	.globl _wtmpnam
	.type _wtmpnam,@function
_wtmpnam:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	lea rbx, [rip + c_runtime_data_3e3220]
	cmovne rbx, rdi
	mov esi, 260
	mov rdi, rbx
	call _wtmpnam_s
	xor ecx, ecx
	test eax, eax
	cmove rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _wtmpnam, . - _wtmpnam
.endif

// Writes a temporary file name into a sized wide buffer.
.ifndef FROM_C__wtmpnam_s
	.section .text._wtmpnam_s,"ax",@progbits
	.globl _wtmpnam_s
	.type _wtmpnam_s,@function
_wtmpnam_s:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 560
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3430], 0
	je .Leb5b7
.Leb522:
	test rbx, rbx
	je .Leb587
	test r14, r14
	je .Leb587
	lea rdi, [rbp - 544]
	call make_temporary_file_path
	test al, al
	je .Leb59c
	lea rcx, [rbp - 544]
	call qword ptr [rip + c_runtime_long_3e3428]
	mov rsi, -1
.Leb550:
	cmp word ptr [rbp + 2*rsi - 542], 0
	lea rsi, [rsi + 1]
	jne .Leb550
	lea rdi, [rbp - 544]
	mov rdx, rbx
	mov rcx, r14
	call inside_a80b3
	mov rcx, rax
	xor eax, eax
	cmp rcx, r14
	jb .Leb5ab
	mov word ptr [rbx], 0
	mov edi, 34
	jmp .Leb5a6
.Leb587:
	mov edi, 22
	add rsp, 560
	pop rbx
	pop r14
	pop rbp
	jmp set_errno_value
.Leb59c:
	mov word ptr [rbx], 0
	mov edi, 2
.Leb5a6:
	call set_errno_value
.Leb5ab:
	add rsp, 560
	pop rbx
	pop r14
	pop rbp
	ret
.Leb5b7:
	lea rdi, [rip + aDeletefilew_0]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3428], rax
	mov byte ptr [rip + c_runtime_byte_3e3430], 1
	jmp .Leb522
	.size _wtmpnam_s, . - _wtmpnam_s
.endif

// Makes an unused temporary name from a folder and prefix.
.ifndef FROM_C__tempnam
	.section .text._tempnam,"ax",@progbits
	.globl _tempnam
	.type _tempnam,@function
_tempnam:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2120
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3440], 0
	je .Leb7c5
.Leb5fd:
	cmp byte ptr [rip + c_runtime_byte_3e3450], 0
	je .Leb7e4
.Leb60a:
	lea rdx, [rbp - 1088]
	mov ecx, 260
	call qword ptr [rip + c_runtime_long_3e3438]
	test eax, eax
	jne .Leb66d
	mov word ptr [rbp - 2128], 0
	test r14, r14
	je .Leb655
	mov rsi, -1
.Leb635:
	cmp byte ptr [r14 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Leb635
	lea rdx, [rbp - 2128]
	mov ecx, 520
	mov rdi, r14
	call convert_utf8_to_utf16_a81b7
.Leb655:
	lea rdi, [rbp - 1088]
	lea rsi, [rbp - 2128]
	mov edx, 1040
	call memcpy_import
.Leb66d:
	mov rax, -1
.Leb674:
	cmp word ptr [rbp + 2*rax - 1086], 0
	lea rax, [rax + 1]
	jne .Leb674
	test rax, rax
	je .Leb6a2
	cmp word ptr [rbp + 2*rax - 1090], 92
	je .Leb6a4
	mov word ptr [rbp + 2*rax - 1088], 92
	inc rax
	jmp .Leb6a4
.Leb6a2:
	xor eax, eax
.Leb6a4:
	lea rdi, [rip + data_1a055e]
	test rbx, rbx
	cmovne rdi, rbx
	je .Leb6cb
	mov rcx, -1
.Leb6bb:
	lea rsi, [rcx + 1]
	cmp byte ptr [rbx + rcx + 1], 0
	mov rcx, rsi
	jne .Leb6bb
	jmp .Leb6cd
.Leb6cb:
	xor esi, esi
.Leb6cd:
	lea rbx, [2*rax - 1088]
	add rbx, rbp
	mov ecx, 32
	mov rdx, rbx
	call convert_utf8_to_utf16_a81b7
	lea r14, [rbx + 2*rax]
	mov ebx, 10000
	lea r15, [rip + aU_1]
	lea r12, [rbp - 2128]
	lea r13, [rbp - 1088]
.Leb703:
	mov ecx, dword ptr [rip + c_runtime_int_3e3454]
	inc ecx
	mov dword ptr [rip + c_runtime_int_3e3454], ecx
	mov esi, 16
	mov rdi, r12
	mov rdx, r15
	xor eax, eax
	call measure_text_length_import
	movsxd rsi, eax
	mov ecx, 16
	mov rdi, r12
	mov rdx, r14
	call convert_utf8_to_utf16_a81b7
	mov rcx, r13
	call qword ptr [rip + c_runtime_long_3e3448]
	cmp eax, -1
	je .Leb74c
	dec ebx
	jne .Leb703
	xor ebx, ebx
	jmp .Leb7b0
.Leb74c:
	mov rsi, -1
.Leb753:
	cmp word ptr [rbp + 2*rsi - 1086], 0
	lea rsi, [rsi + 1]
	jne .Leb753
	lea rdi, [rbp - 1088]
	xor edx, edx
	xor ecx, ecx
	call convert_utf16_to_utf8_a7116
	mov r14, rax
	inc r14
	mov rdi, r14
	call malloc_a8935
	mov rbx, rax
	test rax, rax
	je .Leb7b0
	mov rsi, -1
.Leb78f:
	cmp word ptr [rbp + 2*rsi - 1086], 0
	lea rsi, [rsi + 1]
	jne .Leb78f
	lea rdi, [rbp - 1088]
	mov rdx, rbx
	mov rcx, r14
	call convert_utf16_to_utf8_a7116
.Leb7b0:
	mov rax, rbx
	add rsp, 2120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Leb7c5:
	lea rdi, [rip + aGettemppathw]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3438], rax
	mov byte ptr [rip + c_runtime_byte_3e3440], 1
	jmp .Leb5fd
.Leb7e4:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3448], rax
	mov byte ptr [rip + c_runtime_byte_3e3450], 1
	jmp .Leb60a
	.size _tempnam, . - _tempnam
.endif

// Wide form of making an unused temporary name.
.ifndef FROM_C__wtempnam
	.section .text._wtempnam,"ax",@progbits
	.globl _wtempnam
	.type _wtempnam,@function
_wtempnam:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2120
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3460], 0
	je .Leb9f9
.Leb82a:
	cmp byte ptr [rip + c_runtime_byte_3e3470], 0
	je .Leba18
.Leb837:
	lea rdx, [rbp - 1088]
	mov ecx, 260
	call qword ptr [rip + c_runtime_long_3e3458]
	test eax, eax
	jne .Leb89b
	mov word ptr [rbp - 2128], 0
	test r14, r14
	je .Leb883
	mov rsi, -1
.Leb862:
	cmp word ptr [r14 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Leb862
	lea rdx, [rbp - 2128]
	mov ecx, 520
	mov rdi, r14
	call inside_a80b3
.Leb883:
	lea rdi, [rbp - 1088]
	lea rsi, [rbp - 2128]
	mov edx, 1040
	call memcpy_import
.Leb89b:
	mov rax, -1
.Leb8a2:
	cmp word ptr [rbp + 2*rax - 1086], 0
	lea rax, [rax + 1]
	jne .Leb8a2
	test rax, rax
	je .Leb8d0
	cmp word ptr [rbp + 2*rax - 1090], 92
	je .Leb8d2
	mov word ptr [rbp + 2*rax - 1088], 92
	inc rax
	jmp .Leb8d2
.Leb8d0:
	xor eax, eax
.Leb8d2:
	lea rdi, [rip + data_1a055e]
	test rbx, rbx
	cmovne rdi, rbx
	je .Leb8fa
	mov rcx, -1
.Leb8e9:
	lea rsi, [rcx + 1]
	cmp word ptr [rbx + 2*rcx + 2], 0
	mov rcx, rsi
	jne .Leb8e9
	jmp .Leb8fc
.Leb8fa:
	xor esi, esi
.Leb8fc:
	lea rbx, [2*rax - 1088]
	add rbx, rbp
	mov ecx, 32
	mov rdx, rbx
	call inside_a80b3
	lea r14, [rbx + 2*rax]
	mov ebx, 10000
	lea r15, [rip + aU_1]
	lea r12, [rbp - 2128]
	lea r13, [rbp - 1088]
.Leb932:
	mov ecx, dword ptr [rip + c_runtime_int_3e3474]
	inc ecx
	mov dword ptr [rip + c_runtime_int_3e3474], ecx
	mov esi, 16
	mov rdi, r12
	mov rdx, r15
	xor eax, eax
	call measure_text_length_import
	movsxd rsi, eax
	mov ecx, 16
	mov rdi, r12
	mov rdx, r14
	call convert_utf8_to_utf16_a81b7
	mov rcx, r13
	call qword ptr [rip + c_runtime_long_3e3468]
	cmp eax, -1
	je .Leb97b
	dec ebx
	jne .Leb932
	xor ebx, ebx
	jmp .Leb9e4
.Leb97b:
	mov rsi, -1
.Leb982:
	cmp word ptr [rbp + 2*rsi - 1086], 0
	lea rsi, [rsi + 1]
	jne .Leb982
	lea rdi, [rbp - 1088]
	xor edx, edx
	xor ecx, ecx
	call inside_a80b3
	mov r14, rax
	lea rdi, [2*rax + 2]
	call malloc_a8935
	mov rbx, rax
	test rax, rax
	je .Leb9e4
	inc r14
	mov rsi, -1
.Leb9c3:
	cmp word ptr [rbp + 2*rsi - 1086], 0
	lea rsi, [rsi + 1]
	jne .Leb9c3
	lea rdi, [rbp - 1088]
	mov rdx, rbx
	mov rcx, r14
	call inside_a80b3
.Leb9e4:
	mov rax, rbx
	add rsp, 2120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Leb9f9:
	lea rdi, [rip + aGettemppathw]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3458], rax
	mov byte ptr [rip + c_runtime_byte_3e3460], 1
	jmp .Leb82a
.Leba18:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3468], rax
	mov byte ptr [rip + c_runtime_byte_3e3470], 1
	jmp .Leb837
	.size _wtempnam, . - _wtempnam
.endif

// Fills a narrow name template and returns it.
.ifndef FROM_C__mktemp
	.section .text._mktemp,"ax",@progbits
	.globl _mktemp
	.type _mktemp,@function
_mktemp:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov esi, 260
	call _mktemp_s
	xor ecx, ecx
	test eax, eax
	cmove rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _mktemp, . - _mktemp
.endif

// Fills a narrow template using the thread id until no file exists.
.ifndef FROM_C__mktemp_s
	.section .text._mktemp_s,"ax",@progbits
	.globl _mktemp_s
	.type _mktemp_s,@function
_mktemp_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3480], 0
	je .Lebbb4
.Leba83:
	test rbx, rbx
	je .Lebb85
	test r14, r14
	je .Lebb85
	xor r15d, r15d
.Leba98:
	cmp byte ptr [rbx + r15], 0
	je .Lebaac
	inc r15
	cmp r14, r15
	jne .Leba98
	jmp .Lebb85
.Lebaac:
	cmp r15, r14
	jae .Lebb85
	cmp r15, 5
	jbe .Lebb85
	lea rax, [r15 - 6]
.Lebac3:
	cmp byte ptr [rbx + rax], 88
	jne .Lebb82
	inc rax
	cmp rax, r15
	jb .Lebac3
	lea rdi, [rip + aGetcurrentthre]
	call find_builtin_windows_function
	call rax
	cmp r15, 5
	jb .Lebb1e
	lea rcx, [r15 - 5]
	mov edx, 3435973837
	mov rsi, r15
.Lebaf5:
	mov edi, eax
	imul rdi, rdx
	shr rdi, 35
	lea r8d, [rdi + rdi]
	lea r8d, [r8 + 4*r8]
	sub eax, r8d
	or al, 48
	mov byte ptr [rbx + rsi - 1], al
	lea r8, [rsi - 1]
	mov rsi, r8
	mov eax, edi
	cmp r8, rcx
	ja .Lebaf5
.Lebb1e:
	mov r12b, 97
	lea r14, [rbp - 1080]
.Lebb28:
	mov byte ptr [rbx + r15 - 6], r12b
	mov r13, qword ptr [rip + c_runtime_long_3e3478]
	mov word ptr [rbp - 1080], 0
	mov rsi, -1
.Lebb44:
	cmp byte ptr [rbx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lebb44
	mov ecx, 520
	mov rdi, rbx
	mov rdx, r14
	call convert_utf8_to_utf16_a81b7
	mov rcx, r14
	call r13
	cmp eax, -1
	je .Lebba0
	inc r12b
	cmp r12b, 123
	jne .Lebb28
	mov byte ptr [rbx], 0
	mov edi, 17
	call set_errno_value
	jmp .Lebba2
.Lebb82:
	mov byte ptr [rbx], 0
.Lebb85:
	mov edi, 22
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lebba0:
	xor eax, eax
.Lebba2:
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lebbb4:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3478], rax
	mov byte ptr [rip + c_runtime_byte_3e3480], 1
	jmp .Leba83
	.size _mktemp_s, . - _mktemp_s
.endif

// Fills a wide name template and returns it.
.ifndef FROM_C__wmktemp
	.section .text._wmktemp,"ax",@progbits
	.globl _wmktemp
	.type _wmktemp,@function
_wmktemp:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov esi, 260
	call _wmktemp_s
	xor ecx, ecx
	test eax, eax
	cmove rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _wmktemp, . - _wmktemp
.endif

// Fills a wide template using the thread id until no file exists.
.ifndef FROM_C__wmktemp_s
	.section .text._wmktemp_s,"ax",@progbits
	.globl _wmktemp_s
	.type _wmktemp_s,@function
_wmktemp_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3490], 0
	je .Lebd5d
.Lebc1f:
	test rbx, rbx
	je .Lebd2e
	test r14, r14
	je .Lebd2e
	xor r15d, r15d
.Lebc34:
	cmp word ptr [rbx + 2*r15], 0
	je .Lebc49
	inc r15
	cmp r14, r15
	jne .Lebc34
	jmp .Lebd2e
.Lebc49:
	cmp r15, r14
	jae .Lebd2e
	cmp r15, 5
	jbe .Lebd2e
	lea rax, [r15 - 6]
.Lebc60:
	cmp word ptr [rbx + 2*rax], 88
	jne .Lebd29
	inc rax
	cmp rax, r15
	jb .Lebc60
	lea rdi, [rip + aGetcurrentthre]
	call find_builtin_windows_function
	call rax
	cmp r15, 5
	jb .Lebcbe
	lea rcx, [r15 - 5]
	mov edx, 3435973837
	mov rsi, r15
.Lebc93:
	mov edi, eax
	imul rdi, rdx
	shr rdi, 35
	lea r8d, [rdi + rdi]
	lea r8d, [r8 + 4*r8]
	sub eax, r8d
	or eax, 48
	mov word ptr [rbx + 2*rsi - 2], ax
	lea r8, [rsi - 1]
	mov rsi, r8
	mov eax, edi
	cmp r8, rcx
	ja .Lebc93
.Lebcbe:
	mov r12w, 97
	lea r14, [rbp - 1080]
.Lebcca:
	mov word ptr [rbx + 2*r15 - 12], r12w
	mov r13, qword ptr [rip + c_runtime_long_3e3488]
	mov word ptr [rbp - 1080], 0
	mov rsi, -1
.Lebce7:
	cmp word ptr [rbx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lebce7
	mov ecx, 520
	mov rdi, rbx
	mov rdx, r14
	call inside_a80b3
	mov rcx, r14
	call r13
	cmp eax, -1
	je .Lebd49
	inc r12d
	cmp r12w, 123
	jne .Lebcca
	mov word ptr [rbx], 0
	mov edi, 17
	call set_errno_value
	jmp .Lebd4b
.Lebd29:
	mov word ptr [rbx], 0
.Lebd2e:
	mov edi, 22
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_errno_value
.Lebd49:
	xor eax, eax
.Lebd4b:
	add rsp, 1080
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lebd5d:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3488], rax
	mov byte ptr [rip + c_runtime_byte_3e3490], 1
	jmp .Lebc1f
	.size _wmktemp_s, . - _wmktemp_s
.endif

// Returns a stream limit of 512.
.ifndef FROM_C__getmaxstdio
	.section .text._getmaxstdio,"ax",@progbits
	.globl _getmaxstdio
	.type _getmaxstdio,@function
_getmaxstdio:
	push rbp
	mov rbp, rsp
	mov eax, 512
	pop rbp
	ret
	.size _getmaxstdio, . - _getmaxstdio
.endif

// Accepts a stream limit within range.
.ifndef FROM_C__setmaxstdio
	.section .text._setmaxstdio,"ax",@progbits
	.globl _setmaxstdio
	.type _setmaxstdio,@function
_setmaxstdio:
	mov eax, edi
	lea ecx, [rax - 3]
	cmp ecx, 8190
	.byte 0x72,0x14
	.size _setmaxstdio, . - _setmaxstdio
.endif

// Returns minus one.
.ifndef FROM_C_report_bad_stream_limit
	.section .text.report_bad_stream_limit,"ax",@progbits
	.globl report_bad_stream_limit
	.type report_bad_stream_limit,@function
report_bad_stream_limit:
	push rbp
	mov rbp, rsp
	mov edi, 22
	call set_errno_value
	mov eax, 4294967295
	pop rbp
	.globl inside_ebda8
inside_ebda8:
	ret
	.size report_bad_stream_limit, . - report_bad_stream_limit
.endif

// Prints narrow formatted text to a stream.
.ifndef FROM_C___stdio_common_vfprintf
	.section .text.__stdio_common_vfprintf,"ax",@progbits
	.globl __stdio_common_vfprintf
	.type __stdio_common_vfprintf,@function
__stdio_common_vfprintf:
	push rbp
	mov rbp, rsp
	mov rcx, r8
	pop rbp
	jmp print_formatted_to_stream
	.size __stdio_common_vfprintf, . - __stdio_common_vfprintf
.endif

// Prints wide formatted text to a stream.
.ifndef FROM_C___stdio_common_vfwprintf
	.section .text.__stdio_common_vfwprintf,"ax",@progbits
	.globl __stdio_common_vfwprintf
	.type __stdio_common_vfwprintf,@function
__stdio_common_vfwprintf:
	push rbp
	mov rbp, rsp
	mov rcx, r8
	pop rbp
	jmp print_formatted_to_stream_wide
	.size __stdio_common_vfwprintf, . - __stdio_common_vfwprintf
.endif

// Scans a stream by a narrow format.
.ifndef FROM_C___stdio_common_vfscanf
	.section .text.__stdio_common_vfscanf,"ax",@progbits
	.globl __stdio_common_vfscanf
	.type __stdio_common_vfscanf,@function
__stdio_common_vfscanf:
	push rbp
	mov rbp, rsp
	mov rcx, r8
	pop rbp
	jmp scan_formatted_from_stream
	.size __stdio_common_vfscanf, . - __stdio_common_vfscanf
.endif

// Scans a stream by a wide format.
.ifndef FROM_C___stdio_common_vfwscanf
	.section .text.__stdio_common_vfwscanf,"ax",@progbits
	.globl __stdio_common_vfwscanf
	.type __stdio_common_vfwscanf,@function
__stdio_common_vfwscanf:
	push rbp
	mov rbp, rsp
	mov rcx, r8
	pop rbp
	jmp scan_formatted_from_stream_wide
	.size __stdio_common_vfwscanf, . - __stdio_common_vfwscanf
.endif

// Opens a narrow path with open flags and returns a descriptor.
.ifndef FROM_C_open_descriptor_narrow
	.section .text.open_descriptor_narrow,"ax",@progbits
	.globl open_descriptor_narrow
	.type open_descriptor_narrow,@function
open_descriptor_narrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1080
	mov ebx, esi
	mov word ptr [rbp - 1064], 0
	test rdi, rdi
	je .Lebe20
	mov rsi, -1
.Lebe04:
	cmp byte ptr [rdi + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lebe04
	lea rdx, [rbp - 1064]
	mov ecx, 520
	call convert_utf8_to_utf16_a81b7
.Lebe20:
	lea rdi, [rbp - 1064]
	call get_console_stream_number
	mov r15d, eax
	test eax, eax
	js .Lebe44
.Lebe33:
	mov eax, r15d
	add rsp, 1080
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lebe44:
	bt ebx, 8
	jb .Lebe57
	mov edx, ebx
	shr edx, 8
	and edx, 2
	add edx, 3
	jmp .Lebe72
.Lebe57:
	mov edx, 1
	bt ebx, 10
	jb .Lebe72
	xor eax, eax
	bt ebx, 9
	setae al
	lea edx, [2*rax + 2]
.Lebe72:
	test bl, 8
	mov eax, 1073741824
	mov ecx, 4
	cmove ecx, eax
	mov eax, ebx
	and eax, 3
	mov edi, 2147483648
	mov esi, ecx
	or esi, edi
	cmp eax, 2
	cmovne esi, edi
	cmp eax, 1
	cmove esi, ecx
	lea rdi, [rbp - 1064]
	xor ecx, ecx
	call open_file_handle
	test rax, rax
	je .Lebef8
	mov r14, rax
	mov eax, ebx
	shr eax, 14
	and eax, 1
	mov ecx, dword ptr [rip + c_runtime_data_3e30ac]
	or cx, bx
	setns cl
	or cl, al
	movzx esi, cl
	mov rdi, r14
	call assign_descriptor_to_handle
	mov r15d, eax
	test eax, eax
	jns .Lebe33
	cmp byte ptr [rip + c_runtime_byte_3e30c8], 1
	jne .Lebf03
	mov rax, qword ptr [rip + c_runtime_long_3e30c0]
.Lebeee:
	mov rcx, r14
	call rax
	jmp .Lebe33
.Lebef8:
	mov r15d, 4294967295
	jmp .Lebe33
.Lebf03:
	lea rdi, [rip + aClosehandle]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e30c0], rax
	mov byte ptr [rip + c_runtime_byte_3e30c8], 1
	jmp .Lebeee
	.size open_descriptor_narrow, . - open_descriptor_narrow
.endif

// Opens a wide path with open flags and returns a descriptor.
.ifndef FROM_C_open_descriptor_wide
	.section .text.open_descriptor_wide,"ax",@progbits
	.globl open_descriptor_wide
	.type open_descriptor_wide,@function
open_descriptor_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1080
	mov ebx, esi
	mov word ptr [rbp - 1064], 0
	test rdi, rdi
	je .Lebf63
	mov rsi, -1
.Lebf46:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lebf46
	lea rdx, [rbp - 1064]
	mov ecx, 520
	call inside_a80b3
.Lebf63:
	lea rdi, [rbp - 1064]
	call get_console_stream_number
	mov r15d, eax
	test eax, eax
	js .Lebf87
.Lebf76:
	mov eax, r15d
	add rsp, 1080
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lebf87:
	bt ebx, 8
	jb .Lebf9a
	mov edx, ebx
	shr edx, 8
	and edx, 2
	add edx, 3
	jmp .Lebfb5
.Lebf9a:
	mov edx, 1
	bt ebx, 10
	jb .Lebfb5
	xor eax, eax
	bt ebx, 9
	setae al
	lea edx, [2*rax + 2]
.Lebfb5:
	test bl, 8
	mov eax, 1073741824
	mov ecx, 4
	cmove ecx, eax
	mov eax, ebx
	and eax, 3
	mov edi, 2147483648
	mov esi, ecx
	or esi, edi
	cmp eax, 2
	cmovne esi, edi
	cmp eax, 1
	cmove esi, ecx
	lea rdi, [rbp - 1064]
	xor ecx, ecx
	call open_file_handle
	test rax, rax
	je .Lec03b
	mov r14, rax
	mov eax, ebx
	shr eax, 14
	and eax, 1
	mov ecx, dword ptr [rip + c_runtime_data_3e30ac]
	or cx, bx
	setns cl
	or cl, al
	movzx esi, cl
	mov rdi, r14
	call assign_descriptor_to_handle
	mov r15d, eax
	test eax, eax
	jns .Lebf76
	cmp byte ptr [rip + c_runtime_byte_3e30c8], 1
	jne .Lec046
	mov rax, qword ptr [rip + c_runtime_long_3e30c0]
.Lec031:
	mov rcx, r14
	call rax
	jmp .Lebf76
.Lec03b:
	mov r15d, 4294967295
	jmp .Lebf76
.Lec046:
	lea rdi, [rip + aClosehandle]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e30c0], rax
	mov byte ptr [rip + c_runtime_byte_3e30c8], 1
	jmp .Lec031
	.size open_descriptor_wide, . - open_descriptor_wide
.endif

// Forwards to the narrow descriptor opener.
.ifndef FROM_C__open
	.section .text._open,"ax",@progbits
	.globl _open
	.type _open,@function
_open:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp open_descriptor_narrow
	.size _open, . - _open
.endif

// Forwards to the wide descriptor opener.
.ifndef FROM_C__wopen
	.section .text._wopen,"ax",@progbits
	.globl _wopen
	.type _wopen,@function
_wopen:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp open_descriptor_wide
	.size _wopen, . - _wopen
.endif

// Checked narrow open that stores the descriptor.
.ifndef FROM_C__open_s
	.section .text._open_s,"ax",@progbits
	.globl _open_s
	.type _open_s,@function
_open_s:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, rsi
	mov esi, edx
	call open_descriptor_narrow
	mov ecx, eax
	mov dword ptr [rbx], eax
	xor eax, eax
	test ecx, ecx
	jns .Lec09a
	call _errno
	mov eax, dword ptr [rax]
.Lec09a:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _open_s, . - _open_s
.endif

// Checked wide open that stores the descriptor.
.ifndef FROM_C__wopen_s
	.section .text._wopen_s,"ax",@progbits
	.globl _wopen_s
	.type _wopen_s,@function
_wopen_s:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, rsi
	mov esi, edx
	call open_descriptor_wide
	mov ecx, eax
	mov dword ptr [rbx], eax
	xor eax, eax
	test ecx, ecx
	jns .Lec0c5
	call _errno
	mov eax, dword ptr [rax]
.Lec0c5:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _wopen_s, . - _wopen_s
.endif

// Reads from a descriptor and converts line ends in text mode.
.ifndef FROM_C__read
	.section .text._read,"ax",@progbits
	.globl _read
	.type _read,@function
_read:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	test edi, edi
	jne .Lec0f5
	xor r14d, r14d
	cmp qword ptr [rip + c_runtime_long_3e2880], 0
	je .Lec1fe
.Lec0f5:
	cmp edi, 127
	ja .Lec1ee
	mov r15d, edi
	shl r15, 4
	lea rax, [rip + c_runtime_long_3e2880]
	mov qword ptr [rbp - 56], rax
	mov rdi, qword ptr [r15 + rax]
	test rdi, rdi
	je .Lec1ee
	mov edx, edx
	mov rsi, rbx
	call read_from_handle
	mov r12, rax
	test rax, rax
	jle .Lec210
	lea rax, [rip + c_runtime_long_3e2880]
	cmp byte ptr [r15 + rax + 8], 0
	mov r14, r12
	je .Lec1fe
	add qword ptr [rbp - 56], r15
	mov r15, r12
	neg r15
	mov r13d, 1
	xor r14d, r14d
.Lec15c:
	mov al, byte ptr [rbx + r13 - 1]
	cmp al, 26
	je .Lec1fe
	cmp r13, r12
	jge .Lec174
	mov cl, byte ptr [rbx + r13]
	jmp .Lec176
.Lec174:
	xor ecx, ecx
.Lec176:
	mov rdx, r15
	mov byte ptr [rbp - 41], cl
	add rdx, r13
	jne .Lec1c3
	cmp al, 13
	jne .Lec1c3
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax]
	mov edx, 1
	lea rsi, [rbp - 41]
	call read_from_handle
	mov cl, byte ptr [rbp - 41]
	cmp rax, 1
	jne .Lec1c3
	cmp cl, 10
	je .Lec215
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax]
	mov rsi, -1
	mov edx, 1
	call set_handle_file_position
	mov cl, byte ptr [rbp - 41]
.Lec1c3:
	mov al, byte ptr [rbx + r13 - 1]
	cmp al, 13
	jne .Lec1d1
	cmp cl, 10
	je .Lec1d8
.Lec1d1:
	mov byte ptr [rbx + r14], al
	inc r14
.Lec1d8:
	lea rax, [r15 + r13]
	inc rax
	inc r13
	cmp rax, 1
	jne .Lec15c
	jmp .Lec1fe
.Lec1ee:
	mov edi, 9
	call set_errno_value
	mov r14d, 4294967295
.Lec1fe:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lec210:
	mov r14, r12
	jmp .Lec1fe
.Lec215:
	mov byte ptr [rbx + r14], 10
	inc r14
	jmp .Lec1fe
	.size _read, . - _read
.endif

// Writes to a descriptor and returns the count.
.ifndef FROM_C__write
	.section .text._write,"ax",@progbits
	.globl _write
	.type _write,@function
_write:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edx
	mov edx, edx
	call write_to_descriptor
	test al, al
	mov eax, 4294967295
	cmovne eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _write, . - _write
.endif

// Moves the position of a descriptor.
.ifndef FROM_C_seek_descriptor
	.section .text.seek_descriptor,"ax",@progbits
	.globl seek_descriptor
	.type seek_descriptor,@function
seek_descriptor:
	push rbp
	mov rbp, rsp
	movsxd rsi, esi
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_ec24c
inside_ec24c:
	cmp edi, 127
	ja .Lec26b
	mov eax, edi
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rdi, qword ptr [rax + rcx]
	test rdi, rdi
	jne set_handle_file_position
.Lec26b:
	push rbp
	mov rbp, rsp
	mov edi, 9
	call set_errno_value
	mov rax, -1
	pop rbp
	ret
	.size seek_descriptor, . - seek_descriptor
.endif

// Small wrapper that seeks a descriptor.
.ifndef FROM_C__lseek
	.section .text._lseek,"ax",@progbits
	.globl _lseek
	.type _lseek,@function
_lseek:
	push rbp
	mov rbp, rsp
	xor esi, esi
	mov edx, 1
	pop rbp
	.byte 0xe9,0xb9,0xff,0xff,0xff
	.size _lseek, . - _lseek
.endif

// Small wrapper that seeks a descriptor with 64 bits.
.ifndef FROM_C__lseeki64
	.section .text._lseeki64,"ax",@progbits
	.globl _lseeki64
	.type _lseeki64,@function
_lseeki64:
	push rbp
	mov rbp, rsp
	xor esi, esi
	mov edx, 1
	pop rbp
	.byte 0xe9,0xa8,0xff,0xff,0xff
	.size _lseeki64, . - _lseeki64
.endif

// Tests whether the position is at the file length.
.ifndef FROM_C__eof
	.section .text._eof,"ax",@progbits
	.globl _eof
	.type _eof,@function
_eof:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	xor esi, esi
	mov edx, 1
	call inside_ec24c
	mov r14, rax
	mov edi, ebx
	call _filelengthi64
	xor ecx, ecx
	cmp r14, rax
	setge cl
	mov eax, ecx
	pop rbx
	pop r14
	pop rbp
	ret
	.size _eof, . - _eof
.endif

// Returns the size of an open file.
.ifndef FROM_C__filelengthi64
	.section .text._filelengthi64,"ax",@progbits
	.globl _filelengthi64
	.type _filelengthi64,@function
_filelengthi64:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	cmp byte ptr [rip + c_runtime_byte_3e34a0], 0
	je .Lec335
.Lec2e6:
	cmp ebx, 127
	ja .Lec31d
	mov eax, ebx
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rcx, qword ptr [rax + rcx]
	test rcx, rcx
	je .Lec31d
	lea rsi, [rbp - 16]
	mov rdx, rsi
	call qword ptr [rip + c_runtime_long_3e3498]
	mov ecx, eax
	xor eax, eax
	cmp ecx, 1
	sbb rax, rax
	or rax, qword ptr [rsi]
	jmp .Lec32e
.Lec31d:
	mov edi, 9
	call set_errno_value
	mov rax, -1
.Lec32e:
	add rsp, 40
	pop rbx
	pop rbp
	ret
.Lec335:
	lea rdi, [rip + aGetfilesizeex]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3498], rax
	mov byte ptr [rip + c_runtime_byte_3e34a0], 1
	jmp .Lec2e6
	.size _filelengthi64, . - _filelengthi64
.endif

// Forwards to the file size query.
.ifndef FROM_C__filelength
	.section .text._filelength,"ax",@progbits
	.globl _filelength
	.type _filelength,@function
_filelength:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp _filelengthi64
	.size _filelength, . - _filelength
.endif

// Changes a file size and returns zero or minus one.
.ifndef FROM_C__chsize
	.section .text._chsize,"ax",@progbits
	.globl _chsize
	.type _chsize,@function
_chsize:
	push rbp
	mov rbp, rsp
	movsxd rsi, esi
	call _chsize_s
	xor ecx, ecx
	neg eax
	sbb ecx, ecx
	mov eax, ecx
	pop rbp
	ret
	.size _chsize, . - _chsize
.endif

// Sets the end of a file at a new length and restores the position.
.ifndef FROM_C__chsize_s
	.section .text._chsize_s,"ax",@progbits
	.globl _chsize_s
	.type _chsize_s,@function
_chsize_s:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r15, rsi
	mov ebx, edi
	cmp byte ptr [rip + c_runtime_byte_3e34b0], 0
	je .Lec407
.Lec38c:
	mov edi, ebx
	xor esi, esi
	mov edx, 1
	call inside_ec24c
	test rax, rax
	js .Lec3f1
	mov r14, rax
	mov edi, ebx
	mov rsi, r15
	xor edx, edx
	call inside_ec24c
	test rax, rax
	js .Lec3f1
	movsxd rax, ebx
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rcx, qword ptr [rax + rcx]
	call qword ptr [rip + c_runtime_long_3e34a8]
	test eax, eax
	je .Lec3e0
	xor r15d, r15d
	mov edi, ebx
	mov rsi, r14
	xor edx, edx
	call inside_ec24c
	jmp .Lec3f9
.Lec3e0:
	call set_errno_from_last_error
	mov edi, ebx
	mov rsi, r14
	xor edx, edx
	call inside_ec24c
.Lec3f1:
	call _errno
	mov r15d, dword ptr [rax]
.Lec3f9:
	mov eax, r15d
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lec407:
	lea rdi, [rip + aSetendoffile]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e34a8], rax
	mov byte ptr [rip + c_runtime_byte_3e34b0], 1
	jmp .Lec38c
	.size _chsize_s, . - _chsize_s
.endif

// Flushes a descriptor to disk.
.ifndef FROM_C__commit
	.section .text._commit,"ax",@progbits
	.globl _commit
	.type _commit,@function
_commit:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	cmp byte ptr [rip + c_runtime_byte_3e34c0], 0
	je .Lec47c
.Lec43a:
	cmp ebx, 127
	ja .Lec466
	mov eax, ebx
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rcx, qword ptr [rax + rcx]
	test rcx, rcx
	je .Lec466
	call qword ptr [rip + c_runtime_long_3e34b8]
	mov ecx, eax
	xor eax, eax
	cmp ecx, 1
	sbb eax, eax
	jmp .Lec475
.Lec466:
	mov edi, 9
	call set_errno_value
	mov eax, 4294967295
.Lec475:
	add rsp, 40
	pop rbx
	pop rbp
	ret
.Lec47c:
	lea rdi, [rip + aFlushfilebuffe]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e34b8], rax
	mov byte ptr [rip + c_runtime_byte_3e34c0], 1
	jmp .Lec43a
	.size _commit, . - _commit
.endif

// Reports whether a descriptor is a character device.
.ifndef FROM_C__isatty
	.section .text._isatty,"ax",@progbits
	.globl _isatty
	.type _isatty,@function
_isatty:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	cmp byte ptr [rip + c_runtime_byte_3e34d0], 0
	je .Lec4d8
.Lec4ac:
	mov edi, ebx
	call _get_osfhandle
	mov rcx, rax
	xor eax, eax
	cmp rcx, -3
	ja .Lec4d1
	call qword ptr [rip + c_runtime_long_3e34c8]
	mov ecx, eax
	xor eax, eax
	cmp ecx, 2
	sete al
	shl eax, 6
.Lec4d1:
	add rsp, 40
	pop rbx
	pop rbp
	ret
.Lec4d8:
	lea rdi, [rip + aGetfiletype]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e34c8], rax
	mov byte ptr [rip + c_runtime_byte_3e34d0], 1
	jmp .Lec4ac
	.size _isatty, . - _isatty
.endif

// Returns the system handle of a descriptor.
.ifndef FROM_C__get_osfhandle
	.section .text._get_osfhandle,"ax",@progbits
	.globl _get_osfhandle
	.type _get_osfhandle,@function
_get_osfhandle:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov ebx, edi
	cmp edi, 2
	ja .Lec546
	mov eax, ebx
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rax, qword ptr [rax + rcx]
	test rax, rax
	jne .Lec572
	cmp byte ptr [rip + c_runtime_byte_3e34e0], 1
	jne .Lec579
	mov rax, qword ptr [rip + c_runtime_long_3e34d8]
.Lec52a:
	mov ecx, 4294967286
	sub ecx, ebx
	call rax
	mov rcx, rax
	test rax, rax
	mov rax, -2
	cmovne rax, rcx
	jmp .Lec572
.Lec546:
	cmp ebx, 127
	ja .Lec561
	mov eax, ebx
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rax, qword ptr [rax + rcx]
	test rax, rax
	jne .Lec572
.Lec561:
	mov edi, 9
	call set_errno_value
	mov rax, -1
.Lec572:
	add rsp, 40
	pop rbx
	pop rbp
	ret
.Lec579:
	lea rdi, [rip + aGetstdhandle]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e34d8], rax
	mov byte ptr [rip + c_runtime_byte_3e34e0], 1
	jmp .Lec52a
	.size _get_osfhandle, . - _get_osfhandle
.endif

// Locks or unlocks bytes from the current position.
.ifndef FROM_C__locking
	.section .text._locking,"ax",@progbits
	.globl _locking
	.type _locking,@function
_locking:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov r14d, edx
	mov ebx, esi
	mov r15d, edi
	cmp byte ptr [rip + c_runtime_byte_3e34f0], 0
	je .Lec64b
.Lec5b9:
	cmp byte ptr [rip + c_runtime_byte_3e3500], 0
	je .Lec66a
.Lec5c6:
	xor r12d, r12d
	mov edi, r15d
	xor esi, esi
	mov edx, 1
	call inside_ec24c
	test rax, rax
	js .Lec635
	mov r8, rax
	shr r8, 32
	test ebx, ebx
	lea rcx, [rip + c_runtime_long_3e34e8]
	lea rsi, [rip + c_runtime_long_3e34f8]
	cmovne rsi, rcx
	movsxd rcx, r15d
	shl rcx, 4
	lea rdx, [rip + c_runtime_long_3e2880]
	mov rcx, qword ptr [rcx + rdx]
	mov dword ptr [rsp + 32], 0
	mov edx, eax
	mov r9d, r14d
	call qword ptr [rsi]
	test eax, eax
	jne .Lec63b
	and ebx, -3
	cmp ebx, 1
	mov eax, 36
	mov edi, 13
	cmove edi, eax
	call set_errno_value
.Lec635:
	mov r12d, 4294967295
.Lec63b:
	mov eax, r12d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lec64b:
	lea rdi, [rip + aLockfile]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e34e8], rax
	mov byte ptr [rip + c_runtime_byte_3e34f0], 1
	jmp .Lec5b9
.Lec66a:
	lea rdi, [rip + aUnlockfile]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e34f8], rax
	mov byte ptr [rip + c_runtime_byte_3e3500], 1
	jmp .Lec5c6
	.size _locking, . - _locking
.endif

// Creates a pipe and returns two descriptors.
.ifndef FROM_C__pipe
	.section .text._pipe,"ax",@progbits
	.globl _pipe
	.type _pipe,@function
_pipe:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov r15d, edx
	mov r12d, esi
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3510], 0
	je .Lec71e
.Lec6aa:
	test rbx, rbx
	je .Lec6f4
	lea rdx, [rbp - 40]
	xor r14d, r14d
	lea rcx, [rbp - 48]
	xor r8d, r8d
	mov r9d, r12d
	call qword ptr [rip + c_runtime_long_3e3508]
	test eax, eax
	je .Lec706
	xor r12d, r12d
	test r15w, r15w
	setns r12b
	mov rdi, qword ptr [rbp - 48]
	mov esi, r12d
	call assign_descriptor_to_handle
	mov dword ptr [rbx], eax
	mov rdi, qword ptr [rbp - 40]
	mov esi, r12d
	call assign_descriptor_to_handle
	mov dword ptr [rbx + 4], eax
	jmp .Lec70e
.Lec6f4:
	mov edi, 22
	call set_errno_value
	mov r14d, 4294967295
	jmp .Lec70e
.Lec706:
	call set_errno_from_last_error
	mov r14d, eax
.Lec70e:
	mov eax, r14d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lec71e:
	lea rdi, [rip + aCreatepipe]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3508], rax
	mov byte ptr [rip + c_runtime_byte_3e3510], 1
	jmp .Lec6aa
	.size _pipe, . - _pipe
.endif

// Creates a narrow named file for reading and writing.
.ifndef FROM_C__creat
	.section .text._creat,"ax",@progbits
	.globl _creat
	.type _creat,@function
_creat:
	push rbp
	mov rbp, rsp
	movzx esi, word ptr [rip + c_runtime_data_3e30ac]
	shr esi
	and esi, 16384
	add esi, 17154
	pop rbp
	jmp open_descriptor_narrow
	.size _creat, . - _creat
.endif

// Creates a wide named file for reading and writing.
.ifndef FROM_C__wcreat
	.section .text._wcreat,"ax",@progbits
	.globl _wcreat
	.type _wcreat,@function
_wcreat:
	push rbp
	mov rbp, rsp
	movzx esi, word ptr [rip + c_runtime_data_3e30ac]
	shr esi
	and esi, 16384
	add esi, 17154
	pop rbp
	jmp open_descriptor_wide
	.size _wcreat, . - _wcreat
.endif

// Checked shared open with a narrow path.
.ifndef FROM_C__sopen_s
	.section .text._sopen_s,"ax",@progbits
	.globl _sopen_s
	.type _sopen_s,@function
_sopen_s:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, r8
	call open_descriptor_narrow
	mov ecx, eax
	mov dword ptr [rbx], eax
	xor eax, eax
	test ecx, ecx
	jns .Lec79a
	call _errno
	mov eax, dword ptr [rax]
.Lec79a:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _sopen_s, . - _sopen_s
.endif

// Checked shared open with a wide path.
.ifndef FROM_C__wsopen_s
	.section .text._wsopen_s,"ax",@progbits
	.globl _wsopen_s
	.type _wsopen_s,@function
_wsopen_s:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, r8
	call open_descriptor_wide
	mov ecx, eax
	mov dword ptr [rbx], eax
	xor eax, eax
	test ecx, ecx
	jns .Lec7c0
	call _errno
	mov eax, dword ptr [rax]
.Lec7c0:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size _wsopen_s, . - _wsopen_s
.endif

// Switches text or binary mode of a descriptor.
.ifndef FROM_C__setmode
	.section .text._setmode,"ax",@progbits
	.globl _setmode
	.type _setmode,@function
_setmode:
	push rbp
	mov rbp, rsp
	test esi, 507904
	je .Lec7f6
	cmp edi, 2
	ja .Lec7fd
	mov ecx, edi
	mov rax, rcx
	shl rax, 4
	lea rdx, [rip + c_runtime_long_3e2880]
	cmp qword ptr [rax + rdx], 0
	jne .Lec819
	mov eax, 16384
	jmp .Lec86a
.Lec7f6:
	mov edi, 22
	jmp .Lec860
.Lec7fd:
	cmp edi, 127
	ja .Lec85b
	mov ecx, edi
	mov rax, rcx
	shl rax, 4
	lea rdx, [rip + c_runtime_long_3e2880]
	cmp qword ptr [rax + rdx], 0
	je .Lec85b
.Lec819:
	shl rcx, 4
	lea rdi, [rip + c_runtime_long_3e2880]
	lea rdx, [rcx + rdi]
	add rdx, 9
	mov eax, 131072
	cmp byte ptr [rdx], 0
	jne .Lec848
	xor eax, eax
	cmp byte ptr [rcx + rdi + 8], 0
	sete al
	shl eax, 14
	add eax, 16384
.Lec848:
	test si, si
	setns byte ptr [rcx + rdi + 8]
	test esi, 196608
	setne byte ptr [rdx]
	jmp .Lec86a
.Lec85b:
	mov edi, 9
.Lec860:
	call set_errno_value
	mov eax, 4294967295
.Lec86a:
	pop rbp
	ret
	.size _setmode, . - _setmode
.endif

// Stores the default file mode.
.ifndef FROM_C__set_fmode
	.section .text._set_fmode,"ax",@progbits
	.globl _set_fmode
	.type _set_fmode,@function
_set_fmode:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + c_runtime_data_3e30ac], edi
	xor eax, eax
	pop rbp
	ret
	.size _set_fmode, . - _set_fmode
.endif

// Returns the default file mode.
.ifndef FROM_C__get_fmode
	.section .text._get_fmode,"ax",@progbits
	.globl _get_fmode
	.type _get_fmode,@function
_get_fmode:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + c_runtime_data_3e30ac]
	mov dword ptr [rdi], eax
	xor eax, eax
	pop rbp
	ret
	.size _get_fmode, . - _get_fmode
.endif

// Returns the address of the default file mode.
.ifndef FROM_C___p__fmode
	.section .text.__p__fmode,"ax",@progbits
	.globl __p__fmode
	.type __p__fmode,@function
__p__fmode:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_data_3e30ac]
	pop rbp
	ret
	.size __p__fmode, . - __p__fmode
.endif

// Gives an existing handle a descriptor.
.ifndef FROM_C__open_osfhandle
	.section .text._open_osfhandle,"ax",@progbits
	.globl _open_osfhandle
	.type _open_osfhandle,@function
_open_osfhandle:
	push rbp
	mov rbp, rsp
	shr esi, 14
	and esi, 1
	pop rbp
	jmp assign_descriptor_to_handle
	.size _open_osfhandle, . - _open_osfhandle
.endif

// Duplicates a descriptor.
.ifndef FROM_C__dup
	.section .text._dup,"ax",@progbits
	.globl _dup
	.type _dup,@function
_dup:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov ebx, edi
	cmp byte ptr [rip + c_runtime_byte_3e3520], 0
	je .Lec92a
.Lec8bb:
	cmp ebx, 3
	jb .Lec921
	cmp ebx, 127
	ja .Lec912
	mov esi, ebx
	shl rsi, 4
	lea rbx, [rip + c_runtime_long_3e2880]
	mov rdx, qword ptr [rsi + rbx]
	test rdx, rdx
	je .Lec912
	xor eax, eax
	mov dword ptr [rsp + 40], eax
	mov dword ptr [rsp + 32], eax
	mov dword ptr [rsp + 48], 2
	lea r9, [rbp - 16]
	xor ecx, ecx
	xor r8d, r8d
	call qword ptr [rip + c_runtime_long_3e3518]
	test eax, eax
	je .Lec91c
	mov rdi, qword ptr [rbp - 16]
	movzx esi, byte ptr [rsi + rbx + 8]
	call assign_descriptor_to_handle
	mov ebx, eax
	jmp .Lec921
.Lec912:
	mov edi, 9
	call set_errno_value
.Lec91c:
	mov ebx, 4294967295
.Lec921:
	mov eax, ebx
	add rsp, 72
	pop rbx
	pop rbp
	ret
.Lec92a:
	lea rdi, [rip + aDuplicatehandl]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3518], rax
	mov byte ptr [rip + c_runtime_byte_3e3520], 1
	jmp .Lec8bb
	.size _dup, . - _dup
.endif

// Duplicates a descriptor onto a chosen number.
.ifndef FROM_C__dup2
	.section .text._dup2,"ax",@progbits
	.globl _dup2
	.type _dup2,@function
_dup2:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ebx, esi
	mov r15d, edi
	cmp byte ptr [rip + c_runtime_byte_3e3530], 0
	je .Leca5c
.Lec96c:
	cmp ebx, 128
	jb .Lec989
.Lec974:
	mov edi, 9
	call set_errno_value
.Lec97e:
	mov r14d, 4294967295
	jmp .Leca4a
.Lec989:
	xor r14d, r14d
	cmp r15d, ebx
	je .Leca4a
	cmp r15d, 2
	ja .Lec9c1
	mov esi, r15d
	mov rax, rsi
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rdx, qword ptr [rax + rcx]
	test rdx, rdx
	jne .Lec9e1
	mov edi, ebx
	call close_descriptor
	jmp .Leca4a
.Lec9c1:
	cmp r15d, 127
	ja .Lec974
	mov esi, r15d
	mov rax, rsi
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rdx, qword ptr [rax + rcx]
	test rdx, rdx
	je .Lec974
.Lec9e1:
	xor eax, eax
	mov dword ptr [rsp + 40], eax
	mov dword ptr [rsp + 32], eax
	mov dword ptr [rsp + 48], 2
	lea r9, [rbp - 48]
	xor ecx, ecx
	xor r8d, r8d
	call qword ptr [rip + c_runtime_long_3e3528]
	test eax, eax
	je .Lec97e
	mov r14, qword ptr [rbp - 48]
	shl rsi, 4
	lea rax, [rip + c_runtime_long_3e2880]
	mov r15b, byte ptr [rsi + rax + 8]
	mov r12b, byte ptr [rsi + rax + 9]
	mov ecx, ebx
	shl rcx, 4
	lea r13, [rax + rcx]
	cmp qword ptr [rcx + rax], 0
	je .Leca3b
	mov edi, ebx
	call close_descriptor
.Leca3b:
	mov qword ptr [r13], r14
	mov byte ptr [r13 + 8], r15b
	mov byte ptr [r13 + 9], r12b
	xor r14d, r14d
.Leca4a:
	mov eax, r14d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Leca5c:
	lea rdi, [rip + aDuplicatehandl]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3528], rax
	mov byte ptr [rip + c_runtime_byte_3e3530], 1
	jmp .Lec96c
	.size _dup2, . - _dup2
.endif

// Fills 64 bit file status for a narrow path.
.ifndef FROM_C__stat64
	.section .text._stat64,"ax",@progbits
	.globl _stat64
	.type _stat64,@function
_stat64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1112
	mov rbx, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3540], 1
	jne .Lecb9b
	mov r14, qword ptr [rip + c_runtime_long_3e3538]
.Lecaa5:
	mov word ptr [rbp - 1100], 0
	test r15, r15
	je .Lecada
	mov rsi, -1
.Lecaba:
	cmp byte ptr [r15 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lecaba
	lea rdx, [rbp - 1100]
	mov ecx, 520
	mov rdi, r15
	call convert_utf8_to_utf16_a81b7
.Lecada:
	lea rcx, [rbp - 1100]
	xor esi, esi
	lea r8, [rbp - 60]
	xor edx, edx
	call r14
	test eax, eax
	je .Lecb84
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 4], xmm0
	mov dword ptr [rbx + 20], 0
	test byte ptr [rbp - 60], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 32]
	mov ecx, dword ptr [rbp - 28]
	shl rax, 32
	or rcx, rax
	mov qword ptr [rbx + 24], rcx
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	movabs rdi, -11644473600
	add rdx, rdi
	mov qword ptr [rbx + 32], rdx
	mov rax, rcx
	mul qword ptr [rbp - 40]
	shr rdx, 23
	add rdx, rdi
	mov qword ptr [rbx + 40], rdx
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	add rdx, rdi
	mov qword ptr [rbx + 48], rdx
	jmp .Lecb8b
.Lecb84:
	call set_errno_from_last_error
	mov esi, eax
.Lecb8b:
	mov eax, esi
	add rsp, 1112
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lecb9b:
	lea rdi, [rip + aGetfileattribu_1]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3538], rax
	mov byte ptr [rip + c_runtime_byte_3e3540], 1
	jmp .Lecaa5
	.size _stat64, . - _stat64
.endif

// Fills 64 bit file status for a wide path.
.ifndef FROM_C__wstat64
	.section .text._wstat64,"ax",@progbits
	.globl _wstat64
	.type _wstat64,@function
_wstat64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1112
	mov rbx, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3550], 1
	jne .Leccde
	mov r14, qword ptr [rip + c_runtime_long_3e3548]
.Lecbe7:
	mov word ptr [rbp - 1100], 0
	test r15, r15
	je .Lecc1d
	mov rsi, -1
.Lecbfc:
	cmp word ptr [r15 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lecbfc
	lea rdx, [rbp - 1100]
	mov ecx, 520
	mov rdi, r15
	call inside_a80b3
.Lecc1d:
	lea rcx, [rbp - 1100]
	xor esi, esi
	lea r8, [rbp - 60]
	xor edx, edx
	call r14
	test eax, eax
	je .Leccc7
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 4], xmm0
	mov dword ptr [rbx + 20], 0
	test byte ptr [rbp - 60], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 32]
	mov ecx, dword ptr [rbp - 28]
	shl rax, 32
	or rcx, rax
	mov qword ptr [rbx + 24], rcx
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	movabs rdi, -11644473600
	add rdx, rdi
	mov qword ptr [rbx + 32], rdx
	mov rax, rcx
	mul qword ptr [rbp - 40]
	shr rdx, 23
	add rdx, rdi
	mov qword ptr [rbx + 40], rdx
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	add rdx, rdi
	mov qword ptr [rbx + 48], rdx
	jmp .Leccce
.Leccc7:
	call set_errno_from_last_error
	mov esi, eax
.Leccce:
	mov eax, esi
	add rsp, 1112
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Leccde:
	lea rdi, [rip + aGetfileattribu_1]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3548], rax
	mov byte ptr [rip + c_runtime_byte_3e3550], 1
	jmp .Lecbe7
	.size _wstat64, . - _wstat64
.endif

// File status with 64 bit times and 32 bit size, narrow.
.ifndef FROM_C__stat64i32
	.section .text._stat64i32,"ax",@progbits
	.globl _stat64i32
	.type _stat64i32,@function
_stat64i32:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1112
	mov rbx, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3560], 1
	jne .Lece16
	mov r14, qword ptr [rip + c_runtime_long_3e3558]
.Lecd2a:
	mov word ptr [rbp - 1100], 0
	test r15, r15
	je .Lecd5f
	mov rsi, -1
.Lecd3f:
	cmp byte ptr [r15 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lecd3f
	lea rdx, [rbp - 1100]
	mov ecx, 520
	mov rdi, r15
	call convert_utf8_to_utf16_a81b7
.Lecd5f:
	lea rcx, [rbp - 1100]
	xor esi, esi
	lea r8, [rbp - 60]
	xor edx, edx
	call r14
	test eax, eax
	je .Lecdff
	mov dword ptr [rbx + 12], 0
	mov qword ptr [rbx + 4], 0
	test byte ptr [rbp - 60], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 28]
	mov dword ptr [rbx + 20], eax
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	movabs rdi, -11644473600
	add rdx, rdi
	mov qword ptr [rbx + 24], rdx
	mov rax, rcx
	mul qword ptr [rbp - 40]
	shr rdx, 23
	add rdx, rdi
	mov qword ptr [rbx + 32], rdx
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	add rdx, rdi
	mov qword ptr [rbx + 40], rdx
	jmp .Lece06
.Lecdff:
	call set_errno_from_last_error
	mov esi, eax
.Lece06:
	mov eax, esi
	add rsp, 1112
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lece16:
	lea rdi, [rip + aGetfileattribu_1]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3558], rax
	mov byte ptr [rip + c_runtime_byte_3e3560], 1
	jmp .Lecd2a
	.size _stat64i32, . - _stat64i32
.endif

// File status with 64 bit times and 32 bit size, wide.
.ifndef FROM_C__wstat64i32
	.section .text._wstat64i32,"ax",@progbits
	.globl _wstat64i32
	.type _wstat64i32,@function
_wstat64i32:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1112
	mov rbx, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3570], 1
	jne .Lecf4f
	mov r14, qword ptr [rip + c_runtime_long_3e3568]
.Lece62:
	mov word ptr [rbp - 1100], 0
	test r15, r15
	je .Lece98
	mov rsi, -1
.Lece77:
	cmp word ptr [r15 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lece77
	lea rdx, [rbp - 1100]
	mov ecx, 520
	mov rdi, r15
	call inside_a80b3
.Lece98:
	lea rcx, [rbp - 1100]
	xor esi, esi
	lea r8, [rbp - 60]
	xor edx, edx
	call r14
	test eax, eax
	je .Lecf38
	mov dword ptr [rbx + 12], 0
	mov qword ptr [rbx + 4], 0
	test byte ptr [rbp - 60], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 28]
	mov dword ptr [rbx + 20], eax
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	movabs rdi, -11644473600
	add rdx, rdi
	mov qword ptr [rbx + 24], rdx
	mov rax, rcx
	mul qword ptr [rbp - 40]
	shr rdx, 23
	add rdx, rdi
	mov qword ptr [rbx + 32], rdx
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	add rdx, rdi
	mov qword ptr [rbx + 40], rdx
	jmp .Lecf3f
.Lecf38:
	call set_errno_from_last_error
	mov esi, eax
.Lecf3f:
	mov eax, esi
	add rsp, 1112
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lecf4f:
	lea rdi, [rip + aGetfileattribu_1]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3568], rax
	mov byte ptr [rip + c_runtime_byte_3e3570], 1
	jmp .Lece62
	.size _wstat64i32, . - _wstat64i32
.endif

// File status with 32 bit times and size, narrow.
.ifndef FROM_C__stat32
	.section .text._stat32,"ax",@progbits
	.globl _stat32
	.type _stat32,@function
_stat32:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1112
	mov rbx, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3580], 1
	jne .Led078
	mov r14, qword ptr [rip + c_runtime_long_3e3578]
.Lecf9b:
	mov word ptr [rbp - 1100], 0
	test r15, r15
	je .Lecfd0
	mov rsi, -1
.Lecfb0:
	cmp byte ptr [r15 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lecfb0
	lea rdx, [rbp - 1100]
	mov ecx, 520
	mov rdi, r15
	call convert_utf8_to_utf16_a81b7
.Lecfd0:
	lea rcx, [rbp - 1100]
	xor esi, esi
	lea r8, [rbp - 60]
	xor edx, edx
	call r14
	test eax, eax
	je .Led061
	mov dword ptr [rbx + 12], 0
	mov qword ptr [rbx + 4], 0
	test byte ptr [rbp - 60], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 28]
	mov dword ptr [rbx + 20], eax
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	mov edi, 1240428288
	add edx, edi
	mov dword ptr [rbx + 24], edx
	mov rax, rcx
	mul qword ptr [rbp - 40]
	shr rdx, 23
	add edx, edi
	mov dword ptr [rbx + 28], edx
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	add edx, edi
	mov dword ptr [rbx + 32], edx
	jmp .Led068
.Led061:
	call set_errno_from_last_error
	mov esi, eax
.Led068:
	mov eax, esi
	add rsp, 1112
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Led078:
	lea rdi, [rip + aGetfileattribu_1]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3578], rax
	mov byte ptr [rip + c_runtime_byte_3e3580], 1
	jmp .Lecf9b
	.size _stat32, . - _stat32
.endif

// File status with 32 bit times and size, wide.
.ifndef FROM_C__wstat32
	.section .text._wstat32,"ax",@progbits
	.globl _wstat32
	.type _wstat32,@function
_wstat32:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1112
	mov rbx, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3590], 1
	jne .Led1a2
	mov r14, qword ptr [rip + c_runtime_long_3e3588]
.Led0c4:
	mov word ptr [rbp - 1100], 0
	test r15, r15
	je .Led0fa
	mov rsi, -1
.Led0d9:
	cmp word ptr [r15 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Led0d9
	lea rdx, [rbp - 1100]
	mov ecx, 520
	mov rdi, r15
	call inside_a80b3
.Led0fa:
	lea rcx, [rbp - 1100]
	xor esi, esi
	lea r8, [rbp - 60]
	xor edx, edx
	call r14
	test eax, eax
	je .Led18b
	mov dword ptr [rbx + 12], 0
	mov qword ptr [rbx + 4], 0
	test byte ptr [rbp - 60], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 28]
	mov dword ptr [rbx + 20], eax
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	mov edi, 1240428288
	add edx, edi
	mov dword ptr [rbx + 24], edx
	mov rax, rcx
	mul qword ptr [rbp - 40]
	shr rdx, 23
	add edx, edi
	mov dword ptr [rbx + 28], edx
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	add edx, edi
	mov dword ptr [rbx + 32], edx
	jmp .Led192
.Led18b:
	call set_errno_from_last_error
	mov esi, eax
.Led192:
	mov eax, esi
	add rsp, 1112
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Led1a2:
	lea rdi, [rip + aGetfileattribu_1]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3588], rax
	mov byte ptr [rip + c_runtime_byte_3e3590], 1
	jmp .Led0c4
	.size _wstat32, . - _wstat32
.endif

// File status with 32 bit times and 64 bit size, narrow.
.ifndef FROM_C__stat32i64
	.section .text._stat32i64,"ax",@progbits
	.globl _stat32i64
	.type _stat32i64,@function
_stat32i64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1112
	mov rbx, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e35a0], 1
	jne .Led2da
	mov r14, qword ptr [rip + c_runtime_long_3e3598]
.Led1ee:
	mov word ptr [rbp - 1100], 0
	test r15, r15
	je .Led223
	mov rsi, -1
.Led203:
	cmp byte ptr [r15 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Led203
	lea rdx, [rbp - 1100]
	mov ecx, 520
	mov rdi, r15
	call convert_utf8_to_utf16_a81b7
.Led223:
	lea rcx, [rbp - 1100]
	xor esi, esi
	lea r8, [rbp - 60]
	xor edx, edx
	call r14
	test eax, eax
	je .Led2c3
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 20], xmm0
	movups xmmword ptr [rbx + 4], xmm0
	test byte ptr [rbp - 60], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 32]
	mov ecx, dword ptr [rbp - 28]
	shl rax, 32
	or rcx, rax
	mov qword ptr [rbx + 24], rcx
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	mov edi, 1240428288
	add edx, edi
	mov dword ptr [rbx + 32], edx
	mov rax, rcx
	mul qword ptr [rbp - 40]
	shr rdx, 23
	add edx, edi
	mov dword ptr [rbx + 36], edx
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	add edx, edi
	mov dword ptr [rbx + 40], edx
	jmp .Led2ca
.Led2c3:
	call set_errno_from_last_error
	mov esi, eax
.Led2ca:
	mov eax, esi
	add rsp, 1112
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Led2da:
	lea rdi, [rip + aGetfileattribu_1]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3598], rax
	mov byte ptr [rip + c_runtime_byte_3e35a0], 1
	jmp .Led1ee
	.size _stat32i64, . - _stat32i64
.endif

// File status with 32 bit times and 64 bit size, wide.
.ifndef FROM_C__wstat32i64
	.section .text._wstat32i64,"ax",@progbits
	.globl _wstat32i64
	.type _wstat32i64,@function
_wstat32i64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1112
	mov rbx, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e35b0], 1
	jne .Led413
	mov r14, qword ptr [rip + c_runtime_long_3e35a8]
.Led326:
	mov word ptr [rbp - 1100], 0
	test r15, r15
	je .Led35c
	mov rsi, -1
.Led33b:
	cmp word ptr [r15 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Led33b
	lea rdx, [rbp - 1100]
	mov ecx, 520
	mov rdi, r15
	call inside_a80b3
.Led35c:
	lea rcx, [rbp - 1100]
	xor esi, esi
	lea r8, [rbp - 60]
	xor edx, edx
	call r14
	test eax, eax
	je .Led3fc
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 20], xmm0
	movups xmmword ptr [rbx + 4], xmm0
	test byte ptr [rbp - 60], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 32]
	mov ecx, dword ptr [rbp - 28]
	shl rax, 32
	or rcx, rax
	mov qword ptr [rbx + 24], rcx
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	mov edi, 1240428288
	add edx, edi
	mov dword ptr [rbx + 32], edx
	mov rax, rcx
	mul qword ptr [rbp - 40]
	shr rdx, 23
	add edx, edi
	mov dword ptr [rbx + 36], edx
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	add edx, edi
	mov dword ptr [rbx + 40], edx
	jmp .Led403
.Led3fc:
	call set_errno_from_last_error
	mov esi, eax
.Led403:
	mov eax, esi
	add rsp, 1112
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Led413:
	lea rdi, [rip + aGetfileattribu_1]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e35a8], rax
	mov byte ptr [rip + c_runtime_byte_3e35b0], 1
	jmp .Led326
	.size _wstat32i64, . - _wstat32i64
.endif

// Fills 64 bit file status for a descriptor.
.ifndef FROM_C__fstat64
	.section .text._fstat64,"ax",@progbits
	.globl _fstat64
	.type _fstat64,@function
_fstat64:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	mov rbx, rsi
	mov r14d, edi
	cmp byte ptr [rip + c_runtime_byte_3e35c0], 0
	je .Led53b
.Led453:
	cmp r14d, 127
	ja .Led51c
	mov eax, r14d
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rcx, qword ptr [rax + rcx]
	test rcx, rcx
	je .Led51c
	lea rdx, [rbp - 68]
	call qword ptr [rip + c_runtime_long_3e35b8]
	test eax, eax
	je .Led534
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 4], xmm0
	mov dword ptr [rbx + 20], 0
	test byte ptr [rbp - 68], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 36]
	mov ecx, dword ptr [rbp - 32]
	shl rax, 32
	or rcx, rax
	mov qword ptr [rbx + 24], rcx
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	movabs rsi, -11644473600
	add rdx, rsi
	mov qword ptr [rbx + 32], rdx
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [rbx + 40], rdx
	mov rax, rcx
	mul qword ptr [rbp - 64]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [rbx + 48], rdx
	xor eax, eax
	jmp .Led52b
.Led51c:
	mov edi, 9
	call set_errno_value
	mov eax, 4294967295
.Led52b:
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
.Led534:
	call set_errno_from_last_error
	jmp .Led52b
.Led53b:
	lea rdi, [rip + aGetfileinforma]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e35b8], rax
	mov byte ptr [rip + c_runtime_byte_3e35c0], 1
	jmp .Led453
	.size _fstat64, . - _fstat64
.endif

// Descriptor status with 64 bit times and 32 bit size.
.ifndef FROM_C__fstat64i32
	.section .text._fstat64i32,"ax",@progbits
	.globl _fstat64i32
	.type _fstat64i32,@function
_fstat64i32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	mov rbx, rsi
	mov r14d, edi
	cmp byte ptr [rip + c_runtime_byte_3e35d0], 0
	je .Led656
.Led578:
	cmp r14d, 127
	ja .Led637
	mov eax, r14d
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rcx, qword ptr [rax + rcx]
	test rcx, rcx
	je .Led637
	lea rdx, [rbp - 68]
	call qword ptr [rip + c_runtime_long_3e35c8]
	test eax, eax
	je .Led64f
	mov dword ptr [rbx + 12], 0
	mov qword ptr [rbx + 4], 0
	test byte ptr [rbp - 68], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 32]
	mov dword ptr [rbx + 20], eax
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	movabs rsi, -11644473600
	add rdx, rsi
	mov qword ptr [rbx + 24], rdx
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [rbx + 32], rdx
	mov rax, rcx
	mul qword ptr [rbp - 64]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [rbx + 40], rdx
	xor eax, eax
	jmp .Led646
.Led637:
	mov edi, 9
	call set_errno_value
	mov eax, 4294967295
.Led646:
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
.Led64f:
	call set_errno_from_last_error
	jmp .Led646
.Led656:
	lea rdi, [rip + aGetfileinforma]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e35c8], rax
	mov byte ptr [rip + c_runtime_byte_3e35d0], 1
	jmp .Led578
	.size _fstat64i32, . - _fstat64i32
.endif

// Descriptor status with 32 bit times and size.
.ifndef FROM_C__fstat32
	.section .text._fstat32,"ax",@progbits
	.globl _fstat32
	.type _fstat32,@function
_fstat32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	mov rbx, rsi
	mov r14d, edi
	cmp byte ptr [rip + c_runtime_byte_3e35e0], 0
	je .Led766
.Led693:
	cmp r14d, 127
	ja .Led747
	mov eax, r14d
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rcx, qword ptr [rax + rcx]
	test rcx, rcx
	je .Led747
	lea rdx, [rbp - 68]
	call qword ptr [rip + c_runtime_long_3e35d8]
	test eax, eax
	je .Led75f
	mov dword ptr [rbx + 12], 0
	mov qword ptr [rbx + 4], 0
	test byte ptr [rbp - 68], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 32]
	mov dword ptr [rbx + 20], eax
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	mov esi, 1240428288
	add edx, esi
	mov dword ptr [rbx + 24], edx
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	add edx, esi
	mov dword ptr [rbx + 28], edx
	mov rax, rcx
	mul qword ptr [rbp - 64]
	shr rdx, 23
	add edx, esi
	mov dword ptr [rbx + 32], edx
	xor eax, eax
	jmp .Led756
.Led747:
	mov edi, 9
	call set_errno_value
	mov eax, 4294967295
.Led756:
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
.Led75f:
	call set_errno_from_last_error
	jmp .Led756
.Led766:
	lea rdi, [rip + aGetfileinforma]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e35d8], rax
	mov byte ptr [rip + c_runtime_byte_3e35e0], 1
	jmp .Led693
	.size _fstat32, . - _fstat32
.endif

// Descriptor status with 32 bit times and 64 bit size.
.ifndef FROM_C__fstat32i64
	.section .text._fstat32i64,"ax",@progbits
	.globl _fstat32i64
	.type _fstat32i64,@function
_fstat32i64:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	mov rbx, rsi
	mov r14d, edi
	cmp byte ptr [rip + c_runtime_byte_3e35f0], 0
	je .Led881
.Led7a3:
	cmp r14d, 127
	ja .Led862
	mov eax, r14d
	shl rax, 4
	lea rcx, [rip + c_runtime_long_3e2880]
	mov rcx, qword ptr [rax + rcx]
	test rcx, rcx
	je .Led862
	lea rdx, [rbp - 68]
	call qword ptr [rip + c_runtime_long_3e35e8]
	test eax, eax
	je .Led87a
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 20], xmm0
	movups xmmword ptr [rbx + 4], xmm0
	test byte ptr [rbp - 68], 16
	mov eax, 33206
	mov ecx, 16895
	cmove ecx, eax
	mov word ptr [rbx + 6], cx
	mov word ptr [rbx + 8], 1
	mov eax, 2
	mov dword ptr [rbx + 16], eax
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rbp - 36]
	mov ecx, dword ptr [rbp - 32]
	shl rax, 32
	or rcx, rax
	mov qword ptr [rbx + 24], rcx
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rbp - 56]
	shr rdx, 23
	mov esi, 1240428288
	add edx, esi
	mov dword ptr [rbx + 32], edx
	mov rax, rcx
	mul qword ptr [rbp - 48]
	shr rdx, 23
	add edx, esi
	mov dword ptr [rbx + 36], edx
	mov rax, rcx
	mul qword ptr [rbp - 64]
	shr rdx, 23
	add edx, esi
	mov dword ptr [rbx + 40], edx
	xor eax, eax
	jmp .Led871
.Led862:
	mov edi, 9
	call set_errno_value
	mov eax, 4294967295
.Led871:
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
.Led87a:
	call set_errno_from_last_error
	jmp .Led871
.Led881:
	lea rdi, [rip + aGetfileinforma]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e35e8], rax
	mov byte ptr [rip + c_runtime_byte_3e35f0], 1
	jmp .Led7a3
	.size _fstat32i64, . - _fstat32i64
.endif

// Checks that a narrow path exists.
.ifndef FROM_C__access
	.section .text._access,"ax",@progbits
	.globl _access
	.type _access,@function
_access:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3600], 1
	jne .Led919
	mov r14, qword ptr [rip + c_runtime_long_3e35f8]
.Led8c1:
	mov word ptr [rbp - 1056], 0
	test rbx, rbx
	je .Led8f5
	mov rsi, -1
.Led8d6:
	cmp byte ptr [rbx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Led8d6
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, rbx
	call convert_utf8_to_utf16_a81b7
.Led8f5:
	lea rcx, [rbp - 1056]
	call r14
	mov ecx, eax
	xor eax, eax
	cmp ecx, -1
	jne .Led90d
	call set_errno_from_last_error
.Led90d:
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Led919:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e35f8], rax
	mov byte ptr [rip + c_runtime_byte_3e3600], 1
	jmp .Led8c1
	.size _access, . - _access
.endif

// Checks that a wide path exists.
.ifndef FROM_C__waccess
	.section .text._waccess,"ax",@progbits
	.globl _waccess
	.type _waccess,@function
_waccess:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3610], 1
	jne .Led9b2
	mov r14, qword ptr [rip + c_runtime_long_3e3608]
.Led959:
	mov word ptr [rbp - 1056], 0
	test rbx, rbx
	je .Led98e
	mov rsi, -1
.Led96e:
	cmp word ptr [rbx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Led96e
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, rbx
	call inside_a80b3
.Led98e:
	lea rcx, [rbp - 1056]
	call r14
	mov ecx, eax
	xor eax, eax
	cmp ecx, -1
	jne .Led9a6
	call set_errno_from_last_error
.Led9a6:
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Led9b2:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3608], rax
	mov byte ptr [rip + c_runtime_byte_3e3610], 1
	jmp .Led959
	.size _waccess, . - _waccess
.endif

// Narrow existence check returning the error code.
.ifndef FROM_C__access_s
	.section .text._access_s,"ax",@progbits
	.globl _access_s
	.type _access_s,@function
_access_s:
	push rbp
	mov rbp, rsp
	call _access
	test eax, eax
	je .Led9e7
	call _errno
	mov eax, dword ptr [rax]
	jmp .Led9e9
.Led9e7:
	xor eax, eax
.Led9e9:
	pop rbp
	ret
	.size _access_s, . - _access_s
.endif

// Wide existence check returning the error code.
.ifndef FROM_C__waccess_s
	.section .text._waccess_s,"ax",@progbits
	.globl _waccess_s
	.type _waccess_s,@function
_waccess_s:
	push rbp
	mov rbp, rsp
	call _waccess
	test eax, eax
	je .Leda01
	call _errno
	mov eax, dword ptr [rax]
	jmp .Leda03
.Leda01:
	xor eax, eax
.Leda03:
	pop rbp
	ret
	.size _waccess_s, . - _waccess_s
.endif

// Deletes a file given by a narrow path.
.ifndef FROM_C_remove
	.section .text.remove,"ax",@progbits
	.globl remove
	.type remove,@function
remove:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3620], 1
	jne .Leda7d
	mov r14, qword ptr [rip + c_runtime_long_3e3618]
.Leda26:
	mov word ptr [rbp - 1056], 0
	test rbx, rbx
	je .Leda5a
	mov rsi, -1
.Leda3b:
	cmp byte ptr [rbx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Leda3b
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, rbx
	call convert_utf8_to_utf16_a81b7
.Leda5a:
	lea rcx, [rbp - 1056]
	call r14
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .Leda71
	call set_errno_from_last_error
.Leda71:
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Leda7d:
	lea rdi, [rip + aDeletefilew_0]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3618], rax
	mov byte ptr [rip + c_runtime_byte_3e3620], 1
	jmp .Leda26
	.size remove, . - remove
.endif

// Deletes a file given by a wide path.
.ifndef FROM_C__wremove
	.section .text._wremove,"ax",@progbits
	.globl _wremove
	.type _wremove,@function
_wremove:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3630], 1
	jne .Ledb15
	mov r14, qword ptr [rip + c_runtime_long_3e3628]
.Ledabd:
	mov word ptr [rbp - 1056], 0
	test rbx, rbx
	je .Ledaf2
	mov rsi, -1
.Ledad2:
	cmp word ptr [rbx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Ledad2
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, rbx
	call inside_a80b3
.Ledaf2:
	lea rcx, [rbp - 1056]
	call r14
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .Ledb09
	call set_errno_from_last_error
.Ledb09:
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Ledb15:
	lea rdi, [rip + aDeletefilew_0]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3628], rax
	mov byte ptr [rip + c_runtime_byte_3e3630], 1
	jmp .Ledabd
	.size _wremove, . - _wremove
.endif

// Moves a file, narrow paths.
.ifndef FROM_C_rename
	.section .text.rename,"ax",@progbits
	.globl rename
	.type rename,@function
rename:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 2120
	mov rbx, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3640], 1
	jne .Ledbf9
	mov r14, qword ptr [rip + c_runtime_long_3e3638]
.Ledb5e:
	mov word ptr [rbp - 2104], 0
	test r15, r15
	je .Ledb93
	mov rsi, -1
.Ledb73:
	cmp byte ptr [r15 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Ledb73
	lea rdx, [rbp - 2104]
	mov ecx, 520
	mov rdi, r15
	call convert_utf8_to_utf16_a81b7
.Ledb93:
	mov word ptr [rbp - 1064], 0
	test rbx, rbx
	je .Ledbc7
	mov rsi, -1
.Ledba8:
	cmp byte ptr [rbx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Ledba8
	lea rdx, [rbp - 1064]
	mov ecx, 520
	mov rdi, rbx
	call convert_utf8_to_utf16_a81b7
.Ledbc7:
	lea rcx, [rbp - 2104]
	lea rdx, [rbp - 1064]
	mov r8d, 2
	call r14
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .Ledbeb
	call set_errno_from_last_error
.Ledbeb:
	add rsp, 2120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Ledbf9:
	lea rdi, [rip + aMovefileexw_0]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3638], rax
	mov byte ptr [rip + c_runtime_byte_3e3640], 1
	jmp .Ledb5e
	.size rename, . - rename
.endif

// Moves a file, wide paths.
.ifndef FROM_C__wrename
	.section .text._wrename,"ax",@progbits
	.globl _wrename
	.type _wrename,@function
_wrename:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 2120
	mov rbx, rsi
	mov r15, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3650], 1
	jne .Ledce2
	mov r14, qword ptr [rip + c_runtime_long_3e3648]
.Ledc45:
	mov word ptr [rbp - 2104], 0
	test r15, r15
	je .Ledc7b
	mov rsi, -1
.Ledc5a:
	cmp word ptr [r15 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Ledc5a
	lea rdx, [rbp - 2104]
	mov ecx, 520
	mov rdi, r15
	call inside_a80b3
.Ledc7b:
	mov word ptr [rbp - 1064], 0
	test rbx, rbx
	je .Ledcb0
	mov rsi, -1
.Ledc90:
	cmp word ptr [rbx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Ledc90
	lea rdx, [rbp - 1064]
	mov ecx, 520
	mov rdi, rbx
	call inside_a80b3
.Ledcb0:
	lea rcx, [rbp - 2104]
	lea rdx, [rbp - 1064]
	mov r8d, 2
	call r14
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .Ledcd4
	call set_errno_from_last_error
.Ledcd4:
	add rsp, 2120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Ledce2:
	lea rdi, [rip + aMovefileexw_0]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3648], rax
	mov byte ptr [rip + c_runtime_byte_3e3650], 1
	jmp .Ledc45
	.size _wrename, . - _wrename
.endif

// Creates a folder, narrow path.
.ifndef FROM_C__mkdir
	.section .text._mkdir,"ax",@progbits
	.globl _mkdir
	.type _mkdir,@function
_mkdir:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3660], 1
	jne .Ledd80
	mov rbx, qword ptr [rip + c_runtime_long_3e3658]
.Ledd25:
	mov word ptr [rbp - 1056], 0
	test r14, r14
	je .Ledd5a
	mov rsi, -1
.Ledd3a:
	cmp byte ptr [r14 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Ledd3a
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, r14
	call convert_utf8_to_utf16_a81b7
.Ledd5a:
	xor esi, esi
	lea rcx, [rbp - 1056]
	xor edx, edx
	call rbx
	test eax, eax
	jne .Ledd72
	call set_errno_from_last_error
	mov esi, eax
.Ledd72:
	mov eax, esi
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Ledd80:
	lea rdi, [rip + aCreatedirector_1]
	call find_builtin_windows_function
	mov rbx, rax
	mov qword ptr [rip + c_runtime_long_3e3658], rax
	mov byte ptr [rip + c_runtime_byte_3e3660], 1
	jmp .Ledd25
	.size _mkdir, . - _mkdir
.endif

// Creates a folder, wide path.
.ifndef FROM_C__wmkdir
	.section .text._wmkdir,"ax",@progbits
	.globl _wmkdir
	.type _wmkdir,@function
_wmkdir:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3670], 1
	jne .Lede1c
	mov rbx, qword ptr [rip + c_runtime_long_3e3668]
.Leddc0:
	mov word ptr [rbp - 1056], 0
	test r14, r14
	je .Leddf6
	mov rsi, -1
.Leddd5:
	cmp word ptr [r14 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Leddd5
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, r14
	call inside_a80b3
.Leddf6:
	xor esi, esi
	lea rcx, [rbp - 1056]
	xor edx, edx
	call rbx
	test eax, eax
	jne .Lede0e
	call set_errno_from_last_error
	mov esi, eax
.Lede0e:
	mov eax, esi
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Lede1c:
	lea rdi, [rip + aCreatedirector_1]
	call find_builtin_windows_function
	mov rbx, rax
	mov qword ptr [rip + c_runtime_long_3e3668], rax
	mov byte ptr [rip + c_runtime_byte_3e3670], 1
	jmp .Leddc0
	.size _wmkdir, . - _wmkdir
.endif

// Removes a folder, narrow path.
.ifndef FROM_C__rmdir
	.section .text._rmdir,"ax",@progbits
	.globl _rmdir
	.type _rmdir,@function
_rmdir:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3680], 1
	jne .Ledeb3
	mov r14, qword ptr [rip + c_runtime_long_3e3678]
.Lede5c:
	mov word ptr [rbp - 1056], 0
	test rbx, rbx
	je .Lede90
	mov rsi, -1
.Lede71:
	cmp byte ptr [rbx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lede71
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, rbx
	call convert_utf8_to_utf16_a81b7
.Lede90:
	lea rcx, [rbp - 1056]
	call r14
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .Ledea7
	call set_errno_from_last_error
.Ledea7:
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Ledeb3:
	lea rdi, [rip + aRemovedirector_0]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3678], rax
	mov byte ptr [rip + c_runtime_byte_3e3680], 1
	jmp .Lede5c
	.size _rmdir, . - _rmdir
.endif

// Removes a folder, wide path.
.ifndef FROM_C__wrmdir
	.section .text._wrmdir,"ax",@progbits
	.globl _wrmdir
	.type _wrmdir,@function
_wrmdir:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3690], 1
	jne .Ledf4b
	mov r14, qword ptr [rip + c_runtime_long_3e3688]
.Ledef3:
	mov word ptr [rbp - 1056], 0
	test rbx, rbx
	je .Ledf28
	mov rsi, -1
.Ledf08:
	cmp word ptr [rbx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Ledf08
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, rbx
	call inside_a80b3
.Ledf28:
	lea rcx, [rbp - 1056]
	call r14
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .Ledf3f
	call set_errno_from_last_error
.Ledf3f:
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Ledf4b:
	lea rdi, [rip + aRemovedirector_0]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3688], rax
	mov byte ptr [rip + c_runtime_byte_3e3690], 1
	jmp .Ledef3
	.size _wrmdir, . - _wrmdir
.endif

// Returns the current folder as narrow text.
.ifndef FROM_C__getcwd
	.section .text._getcwd,"ax",@progbits
	.globl _getcwd
	.type _getcwd,@function
_getcwd:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 560
	mov r14d, esi
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e36a0], 1
	jne .Ledfbe
	mov rax, qword ptr [rip + c_runtime_long_3e3698]
.Ledf8e:
	lea rdi, [rbp - 544]
	mov ecx, 260
	mov rdx, rdi
	call rax
	mov esi, eax
	xor ecx, ecx
	test r14d, r14d
	cmovg ecx, r14d
	mov rdx, rbx
	call return_path_as_narrow
	add rsp, 560
	pop rbx
	pop r14
	pop rbp
	ret
.Ledfbe:
	lea rdi, [rip + aGetcurrentdire]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3698], rax
	mov byte ptr [rip + c_runtime_byte_3e36a0], 1
	jmp .Ledf8e
	.size _getcwd, . - _getcwd
.endif

// Converts a wide path into the given or a new narrow buffer.
.ifndef FROM_C_return_path_as_narrow
	.section .text.return_path_as_narrow,"ax",@progbits
	.globl return_path_as_narrow
	.type return_path_as_narrow,@function
return_path_as_narrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rcx
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	xor edx, edx
	xor ecx, ecx
	call convert_utf16_to_utf8_a7116
	mov r12, rax
	inc r12
	test rbx, rbx
	je .Lee01b
	cmp r12, r13
	jbe .Lee01b
	mov edi, 34
	call set_errno_value
.Lee017:
	xor ebx, ebx
	jmp .Lee048
.Lee01b:
	test rbx, rbx
	jne .Lee037
	cmp r12, r13
	cmova r13, r12
	mov rdi, r13
	call malloc_a8935
	mov rbx, rax
	test rax, rax
	je .Lee017
.Lee037:
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r12
	call convert_utf16_to_utf8_a7116
.Lee048:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size return_path_as_narrow, . - return_path_as_narrow
.endif

// Returns the current folder as wide text.
.ifndef FROM_C__wgetcwd
	.section .text._wgetcwd,"ax",@progbits
	.globl _wgetcwd
	.type _wgetcwd,@function
_wgetcwd:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 560
	mov r14d, esi
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e36b0], 1
	jne .Lee0ae
	mov rax, qword ptr [rip + c_runtime_long_3e36a8]
.Lee07e:
	lea rdi, [rbp - 544]
	mov ecx, 260
	mov rdx, rdi
	call rax
	mov esi, eax
	xor ecx, ecx
	test r14d, r14d
	cmovg ecx, r14d
	mov rdx, rbx
	call return_path_as_wide
	add rsp, 560
	pop rbx
	pop r14
	pop rbp
	ret
.Lee0ae:
	lea rdi, [rip + aGetcurrentdire]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e36a8], rax
	mov byte ptr [rip + c_runtime_byte_3e36b0], 1
	jmp .Lee07e
	.size _wgetcwd, . - _wgetcwd
.endif

// Copies a wide path into the given or a new buffer.
.ifndef FROM_C_return_path_as_wide
	.section .text.return_path_as_wide,"ax",@progbits
	.globl return_path_as_wide
	.type return_path_as_wide,@function
return_path_as_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rcx
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	xor edx, edx
	xor ecx, ecx
	call inside_a80b3
	mov r12, rax
	inc r12
	test rbx, rbx
	je .Lee10b
	cmp r12, r13
	jbe .Lee10b
	mov edi, 34
	call set_errno_value
.Lee107:
	xor ebx, ebx
	jmp .Lee13b
.Lee10b:
	test rbx, rbx
	jne .Lee12a
	cmp r12, r13
	cmova r13, r12
	add r13, r13
	mov rdi, r13
	call malloc_a8935
	mov rbx, rax
	test rax, rax
	je .Lee107
.Lee12a:
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	mov rcx, r12
	call inside_a80b3
.Lee13b:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size return_path_as_wide, . - return_path_as_wide
.endif

// Changes the current folder, narrow path.
.ifndef FROM_C__chdir
	.section .text._chdir,"ax",@progbits
	.globl _chdir
	.type _chdir,@function
_chdir:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e36c0], 1
	jne .Lee1c5
	mov r14, qword ptr [rip + c_runtime_long_3e36b8]
.Lee16e:
	mov word ptr [rbp - 1056], 0
	test rbx, rbx
	je .Lee1a2
	mov rsi, -1
.Lee183:
	cmp byte ptr [rbx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lee183
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, rbx
	call convert_utf8_to_utf16_a81b7
.Lee1a2:
	lea rcx, [rbp - 1056]
	call r14
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .Lee1b9
	call set_errno_from_last_error
.Lee1b9:
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Lee1c5:
	lea rdi, [rip + aSetcurrentdire]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e36b8], rax
	mov byte ptr [rip + c_runtime_byte_3e36c0], 1
	jmp .Lee16e
	.size _chdir, . - _chdir
.endif

// Changes the current folder, wide path.
.ifndef FROM_C__wchdir
	.section .text._wchdir,"ax",@progbits
	.globl _wchdir
	.type _wchdir,@function
_wchdir:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e36d0], 1
	jne .Lee25d
	mov r14, qword ptr [rip + c_runtime_long_3e36c8]
.Lee205:
	mov word ptr [rbp - 1056], 0
	test rbx, rbx
	je .Lee23a
	mov rsi, -1
.Lee21a:
	cmp word ptr [rbx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lee21a
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, rbx
	call inside_a80b3
.Lee23a:
	lea rcx, [rbp - 1056]
	call r14
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .Lee251
	call set_errno_from_last_error
.Lee251:
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Lee25d:
	lea rdi, [rip + aSetcurrentdire]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e36c8], rax
	mov byte ptr [rip + c_runtime_byte_3e36d0], 1
	jmp .Lee205
	.size _wchdir, . - _wchdir
.endif

// Returns the full form of a narrow path.
.ifndef FROM_C__fullpath
	.section .text._fullpath,"ax",@progbits
	.globl _fullpath
	.type _fullpath,@function
_fullpath:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 2112
	mov rbx, rdx
	mov r12, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e36e0], 1
	jne .Lee32a
	mov r15, qword ptr [rip + c_runtime_long_3e36d8]
.Lee2ab:
	mov word ptr [rbp - 1072], 0
	test r12, r12
	je .Lee2e0
	mov rsi, -1
.Lee2c0:
	cmp byte ptr [r12 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lee2c0
	lea rdx, [rbp - 1072]
	mov ecx, 520
	mov rdi, r12
	call convert_utf8_to_utf16_a81b7
.Lee2e0:
	lea rcx, [rbp - 1072]
	lea r8, [rbp - 2112]
	mov edx, 520
	xor r9d, r9d
	call r15
	test eax, eax
	je .Lee313
	mov esi, eax
	lea rdi, [rbp - 2112]
	mov rdx, r14
	mov rcx, rbx
	call return_path_as_narrow
	jmp .Lee31a
.Lee313:
	call set_errno_from_last_error
	xor eax, eax
.Lee31a:
	add rsp, 2112
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lee32a:
	lea rdi, [rip + aGetfullpathnam]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + c_runtime_long_3e36d8], rax
	mov byte ptr [rip + c_runtime_byte_3e36e0], 1
	jmp .Lee2ab
	.size _fullpath, . - _fullpath
.endif

// Returns the full form of a wide path.
.ifndef FROM_C__wfullpath
	.section .text._wfullpath,"ax",@progbits
	.globl _wfullpath
	.type _wfullpath,@function
_wfullpath:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 2112
	mov rbx, rdx
	mov r12, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e36f0], 1
	jne .Lee3fb
	mov r15, qword ptr [rip + c_runtime_long_3e36e8]
.Lee37b:
	mov word ptr [rbp - 1072], 0
	test r12, r12
	je .Lee3b1
	mov rsi, -1
.Lee390:
	cmp word ptr [r12 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lee390
	lea rdx, [rbp - 1072]
	mov ecx, 520
	mov rdi, r12
	call inside_a80b3
.Lee3b1:
	lea rcx, [rbp - 1072]
	lea r8, [rbp - 2112]
	mov edx, 520
	xor r9d, r9d
	call r15
	test eax, eax
	je .Lee3e4
	mov esi, eax
	lea rdi, [rbp - 2112]
	mov rdx, r14
	mov rcx, rbx
	call return_path_as_wide
	jmp .Lee3eb
.Lee3e4:
	call set_errno_from_last_error
	xor eax, eax
.Lee3eb:
	add rsp, 2112
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lee3fb:
	lea rdi, [rip + aGetfullpathnam]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + c_runtime_long_3e36e8], rax
	mov byte ptr [rip + c_runtime_byte_3e36f0], 1
	jmp .Lee37b
	.size _wfullpath, . - _wfullpath
.endif

// Starts a narrow file search with 64 bit times and size.
.ifndef FROM_C__findfirst64
	.section .text._findfirst64,"ax",@progbits
	.globl _findfirst64
	.type _findfirst64,@function
_findfirst64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1672
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3700], 1
	jne .Lee4c0
	mov r15, qword ptr [rip + c_runtime_long_3e36f8]
.Lee447:
	mov word ptr [rbp - 1656], 0
	test r14, r14
	je .Lee47c
	mov rsi, -1
.Lee45c:
	cmp byte ptr [r14 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lee45c
	lea rdx, [rbp - 1656]
	mov ecx, 520
	mov rdi, r14
	call convert_utf8_to_utf16_a81b7
.Lee47c:
	lea rcx, [rbp - 1656]
	lea rdx, [rbp - 616]
	call r15
	cmp rax, -1
	je .Lee4a7
	mov r14, rax
	lea rdi, [rbp - 616]
	mov rsi, rbx
	call fill_find_data_64
	jmp .Lee4af
.Lee4a7:
	call set_errno_from_last_error
	movsxd r14, eax
.Lee4af:
	mov rax, r14
	add rsp, 1672
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lee4c0:
	lea rdi, [rip + aFindfirstfilew]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + c_runtime_long_3e36f8], rax
	mov byte ptr [rip + c_runtime_byte_3e3700], 1
	jmp .Lee447
	.size _findfirst64, . - _findfirst64
.endif

// Converts a found file into the 64 bit narrow record.
.ifndef FROM_C_fill_find_data_64
	.section .text.fill_find_data_64,"ax",@progbits
	.globl fill_find_data_64
	.type fill_find_data_64,@function
fill_find_data_64:
	push rbp
	mov rbp, rsp
	mov r8, rsi
	mov eax, dword ptr [rdi]
	mov dword ptr [rsi], eax
	mov eax, dword ptr [rdi + 28]
	mov ecx, dword ptr [rdi + 32]
	shl rax, 32
	or rcx, rax
	mov qword ptr [rsi + 32], rcx
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rdi + 4]
	shr rdx, 23
	movabs rsi, -11644473600
	add rdx, rsi
	mov qword ptr [r8 + 8], rdx
	mov rax, rcx
	mul qword ptr [rdi + 12]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [r8 + 16], rdx
	mov rax, rcx
	mul qword ptr [rdi + 20]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [r8 + 24], rdx
	add rdi, 44
	mov rsi, -1
.Lee553:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lee553
	add r8, 40
	mov ecx, 260
	mov rdx, r8
	pop rbp
	jmp convert_utf16_to_utf8_a7116
	.size fill_find_data_64, . - fill_find_data_64
.endif

// Starts a wide file search with 64 bit times and size.
.ifndef FROM_C__wfindfirst64
	.section .text._wfindfirst64,"ax",@progbits
	.globl _wfindfirst64
	.type _wfindfirst64,@function
_wfindfirst64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1672
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3710], 1
	jne .Lee615
	mov r15, qword ptr [rip + c_runtime_long_3e3708]
.Lee59b:
	mov word ptr [rbp - 1656], 0
	test r14, r14
	je .Lee5d1
	mov rsi, -1
.Lee5b0:
	cmp word ptr [r14 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lee5b0
	lea rdx, [rbp - 1656]
	mov ecx, 520
	mov rdi, r14
	call inside_a80b3
.Lee5d1:
	lea rcx, [rbp - 1656]
	lea rdx, [rbp - 616]
	call r15
	cmp rax, -1
	je .Lee5fc
	mov r14, rax
	lea rdi, [rbp - 616]
	mov rsi, rbx
	call fill_wide_find_data_64
	jmp .Lee604
.Lee5fc:
	call set_errno_from_last_error
	movsxd r14, eax
.Lee604:
	mov rax, r14
	add rsp, 1672
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lee615:
	lea rdi, [rip + aFindfirstfilew]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + c_runtime_long_3e3708], rax
	mov byte ptr [rip + c_runtime_byte_3e3710], 1
	jmp .Lee59b
	.size _wfindfirst64, . - _wfindfirst64
.endif

// Converts a found file into the 64 bit wide record.
.ifndef FROM_C_fill_wide_find_data_64
	.section .text.fill_wide_find_data_64,"ax",@progbits
	.globl fill_wide_find_data_64
	.type fill_wide_find_data_64,@function
fill_wide_find_data_64:
	push rbp
	mov rbp, rsp
	mov r8, rsi
	mov eax, dword ptr [rdi]
	mov dword ptr [rsi], eax
	mov eax, dword ptr [rdi + 28]
	mov ecx, dword ptr [rdi + 32]
	shl rax, 32
	or rcx, rax
	mov qword ptr [rsi + 32], rcx
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rdi + 4]
	shr rdx, 23
	movabs rsi, -11644473600
	add rdx, rsi
	mov qword ptr [r8 + 8], rdx
	mov rax, rcx
	mul qword ptr [rdi + 12]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [r8 + 16], rdx
	mov rax, rcx
	mul qword ptr [rdi + 20]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [r8 + 24], rdx
	add rdi, 44
	mov rsi, -1
.Lee6a8:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lee6a8
	add r8, 40
	mov ecx, 260
	mov rdx, r8
	pop rbp
	jmp inside_a80b3
	.size fill_wide_find_data_64, . - fill_wide_find_data_64
.endif

// Starts a narrow search with 64 bit times and 32 bit size.
.ifndef FROM_C__findfirst64i32
	.section .text._findfirst64i32,"ax",@progbits
	.globl _findfirst64i32
	.type _findfirst64i32,@function
_findfirst64i32:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1672
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3720], 1
	jne .Lee769
	mov r15, qword ptr [rip + c_runtime_long_3e3718]
.Lee6f0:
	mov word ptr [rbp - 1656], 0
	test r14, r14
	je .Lee725
	mov rsi, -1
.Lee705:
	cmp byte ptr [r14 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lee705
	lea rdx, [rbp - 1656]
	mov ecx, 520
	mov rdi, r14
	call convert_utf8_to_utf16_a81b7
.Lee725:
	lea rcx, [rbp - 1656]
	lea rdx, [rbp - 616]
	call r15
	cmp rax, -1
	je .Lee750
	mov r14, rax
	lea rdi, [rbp - 616]
	mov rsi, rbx
	call fill_find_data_64i32
	jmp .Lee758
.Lee750:
	call set_errno_from_last_error
	movsxd r14, eax
.Lee758:
	mov rax, r14
	add rsp, 1672
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lee769:
	lea rdi, [rip + aFindfirstfilew]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + c_runtime_long_3e3718], rax
	mov byte ptr [rip + c_runtime_byte_3e3720], 1
	jmp .Lee6f0
	.size _findfirst64i32, . - _findfirst64i32
.endif

// Fills the narrow record with 64 bit times and 32 bit size.
.ifndef FROM_C_fill_find_data_64i32
	.section .text.fill_find_data_64i32,"ax",@progbits
	.globl fill_find_data_64i32
	.type fill_find_data_64i32,@function
fill_find_data_64i32:
	push rbp
	mov rbp, rsp
	mov r8, rsi
	mov eax, dword ptr [rdi]
	mov dword ptr [rsi], eax
	mov eax, dword ptr [rdi + 32]
	mov dword ptr [rsi + 32], eax
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rdi + 4]
	shr rdx, 23
	movabs rsi, -11644473600
	add rdx, rsi
	mov qword ptr [r8 + 8], rdx
	mov rax, rcx
	mul qword ptr [rdi + 12]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [r8 + 16], rdx
	mov rax, rcx
	mul qword ptr [rdi + 20]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [r8 + 24], rdx
	add rdi, 44
	mov rsi, -1
.Lee7f1:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lee7f1
	add r8, 36
	mov ecx, 260
	mov rdx, r8
	pop rbp
	jmp convert_utf16_to_utf8_a7116
	.size fill_find_data_64i32, . - fill_find_data_64i32
.endif

// Starts a wide search with 64 bit times and 32 bit size.
.ifndef FROM_C__wfindfirst64i32
	.section .text._wfindfirst64i32,"ax",@progbits
	.globl _wfindfirst64i32
	.type _wfindfirst64i32,@function
_wfindfirst64i32:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1672
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3730], 1
	jne .Lee8b3
	mov r15, qword ptr [rip + c_runtime_long_3e3728]
.Lee839:
	mov word ptr [rbp - 1656], 0
	test r14, r14
	je .Lee86f
	mov rsi, -1
.Lee84e:
	cmp word ptr [r14 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lee84e
	lea rdx, [rbp - 1656]
	mov ecx, 520
	mov rdi, r14
	call inside_a80b3
.Lee86f:
	lea rcx, [rbp - 1656]
	lea rdx, [rbp - 616]
	call r15
	cmp rax, -1
	je .Lee89a
	mov r14, rax
	lea rdi, [rbp - 616]
	mov rsi, rbx
	call fill_wide_find_data_64i32
	jmp .Lee8a2
.Lee89a:
	call set_errno_from_last_error
	movsxd r14, eax
.Lee8a2:
	mov rax, r14
	add rsp, 1672
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lee8b3:
	lea rdi, [rip + aFindfirstfilew]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + c_runtime_long_3e3728], rax
	mov byte ptr [rip + c_runtime_byte_3e3730], 1
	jmp .Lee839
	.size _wfindfirst64i32, . - _wfindfirst64i32
.endif

// Fills the wide record with 64 bit times and 32 bit size.
.ifndef FROM_C_fill_wide_find_data_64i32
	.section .text.fill_wide_find_data_64i32,"ax",@progbits
	.globl fill_wide_find_data_64i32
	.type fill_wide_find_data_64i32,@function
fill_wide_find_data_64i32:
	push rbp
	mov rbp, rsp
	mov r8, rsi
	mov eax, dword ptr [rdi]
	mov dword ptr [rsi], eax
	mov eax, dword ptr [rdi + 32]
	mov dword ptr [rsi + 32], eax
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rdi + 4]
	shr rdx, 23
	movabs rsi, -11644473600
	add rdx, rsi
	mov qword ptr [r8 + 8], rdx
	mov rax, rcx
	mul qword ptr [rdi + 12]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [r8 + 16], rdx
	mov rax, rcx
	mul qword ptr [rdi + 20]
	shr rdx, 23
	add rdx, rsi
	mov qword ptr [r8 + 24], rdx
	add rdi, 44
	mov rsi, -1
.Lee93b:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lee93b
	add r8, 36
	mov ecx, 260
	mov rdx, r8
	pop rbp
	jmp inside_a80b3
	.size fill_wide_find_data_64i32, . - fill_wide_find_data_64i32
.endif

// Starts a narrow search with 32 bit times and size.
.ifndef FROM_C__findfirst32
	.section .text._findfirst32,"ax",@progbits
	.globl _findfirst32
	.type _findfirst32,@function
_findfirst32:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1672
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3740], 1
	jne .Lee9fc
	mov r15, qword ptr [rip + c_runtime_long_3e3738]
.Lee983:
	mov word ptr [rbp - 1656], 0
	test r14, r14
	je .Lee9b8
	mov rsi, -1
.Lee998:
	cmp byte ptr [r14 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lee998
	lea rdx, [rbp - 1656]
	mov ecx, 520
	mov rdi, r14
	call convert_utf8_to_utf16_a81b7
.Lee9b8:
	lea rcx, [rbp - 1656]
	lea rdx, [rbp - 616]
	call r15
	cmp rax, -1
	je .Lee9e3
	mov r14, rax
	lea rdi, [rbp - 616]
	mov rsi, rbx
	call fill_find_data_32
	jmp .Lee9eb
.Lee9e3:
	call set_errno_from_last_error
	movsxd r14, eax
.Lee9eb:
	mov rax, r14
	add rsp, 1672
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lee9fc:
	lea rdi, [rip + aFindfirstfilew]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + c_runtime_long_3e3738], rax
	mov byte ptr [rip + c_runtime_byte_3e3740], 1
	jmp .Lee983
	.size _findfirst32, . - _findfirst32
.endif

// Fills the 32 bit narrow find record.
.ifndef FROM_C_fill_find_data_32
	.section .text.fill_find_data_32,"ax",@progbits
	.globl fill_find_data_32
	.type fill_find_data_32,@function
fill_find_data_32:
	push rbp
	mov rbp, rsp
	mov r8, rsi
	mov eax, dword ptr [rdi]
	mov dword ptr [rsi], eax
	mov eax, dword ptr [rdi + 32]
	mov dword ptr [rsi + 16], eax
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rdi + 4]
	shr rdx, 23
	mov esi, 1240428288
	add edx, esi
	mov dword ptr [r8 + 4], edx
	mov rax, rcx
	mul qword ptr [rdi + 12]
	shr rdx, 23
	add edx, esi
	mov dword ptr [r8 + 8], edx
	mov rax, rcx
	mul qword ptr [rdi + 20]
	shr rdx, 23
	add edx, esi
	mov dword ptr [r8 + 12], edx
	add rdi, 44
	mov rsi, -1
.Leea7c:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Leea7c
	add r8, 20
	mov ecx, 260
	mov rdx, r8
	pop rbp
	jmp convert_utf16_to_utf8_a7116
	.size fill_find_data_32, . - fill_find_data_32
.endif

// Starts a wide search with 32 bit times and size.
.ifndef FROM_C__wfindfirst32
	.section .text._wfindfirst32,"ax",@progbits
	.globl _wfindfirst32
	.type _wfindfirst32,@function
_wfindfirst32:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1672
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3750], 1
	jne .Leeb3e
	mov r15, qword ptr [rip + c_runtime_long_3e3748]
.Leeac4:
	mov word ptr [rbp - 1656], 0
	test r14, r14
	je .Leeafa
	mov rsi, -1
.Leead9:
	cmp word ptr [r14 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Leead9
	lea rdx, [rbp - 1656]
	mov ecx, 520
	mov rdi, r14
	call inside_a80b3
.Leeafa:
	lea rcx, [rbp - 1656]
	lea rdx, [rbp - 616]
	call r15
	cmp rax, -1
	je .Leeb25
	mov r14, rax
	lea rdi, [rbp - 616]
	mov rsi, rbx
	call fill_wide_find_data_32
	jmp .Leeb2d
.Leeb25:
	call set_errno_from_last_error
	movsxd r14, eax
.Leeb2d:
	mov rax, r14
	add rsp, 1672
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Leeb3e:
	lea rdi, [rip + aFindfirstfilew]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + c_runtime_long_3e3748], rax
	mov byte ptr [rip + c_runtime_byte_3e3750], 1
	jmp .Leeac4
	.size _wfindfirst32, . - _wfindfirst32
.endif

// Fills the 32 bit wide find record.
.ifndef FROM_C_fill_wide_find_data_32
	.section .text.fill_wide_find_data_32,"ax",@progbits
	.globl fill_wide_find_data_32
	.type fill_wide_find_data_32,@function
fill_wide_find_data_32:
	push rbp
	mov rbp, rsp
	mov r8, rsi
	mov eax, dword ptr [rdi]
	mov dword ptr [rsi], eax
	mov eax, dword ptr [rdi + 32]
	mov dword ptr [rsi + 16], eax
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rdi + 4]
	shr rdx, 23
	mov esi, 1240428288
	add edx, esi
	mov dword ptr [r8 + 4], edx
	mov rax, rcx
	mul qword ptr [rdi + 12]
	shr rdx, 23
	add edx, esi
	mov dword ptr [r8 + 8], edx
	mov rax, rcx
	mul qword ptr [rdi + 20]
	shr rdx, 23
	add edx, esi
	mov dword ptr [r8 + 12], edx
	add rdi, 44
	mov rsi, -1
.Leebbe:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Leebbe
	add r8, 20
	mov ecx, 260
	mov rdx, r8
	pop rbp
	jmp inside_a80b3
	.size fill_wide_find_data_32, . - fill_wide_find_data_32
.endif

// Starts a narrow search with 32 bit times and 64 bit size.
.ifndef FROM_C__findfirst32i64
	.section .text._findfirst32i64,"ax",@progbits
	.globl _findfirst32i64
	.type _findfirst32i64,@function
_findfirst32i64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1672
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3760], 1
	jne .Leec7f
	mov r15, qword ptr [rip + c_runtime_long_3e3758]
.Leec06:
	mov word ptr [rbp - 1656], 0
	test r14, r14
	je .Leec3b
	mov rsi, -1
.Leec1b:
	cmp byte ptr [r14 + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Leec1b
	lea rdx, [rbp - 1656]
	mov ecx, 520
	mov rdi, r14
	call convert_utf8_to_utf16_a81b7
.Leec3b:
	lea rcx, [rbp - 1656]
	lea rdx, [rbp - 616]
	call r15
	cmp rax, -1
	je .Leec66
	mov r14, rax
	lea rdi, [rbp - 616]
	mov rsi, rbx
	call fill_find_data_32i64
	jmp .Leec6e
.Leec66:
	call set_errno_from_last_error
	movsxd r14, eax
.Leec6e:
	mov rax, r14
	add rsp, 1672
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Leec7f:
	lea rdi, [rip + aFindfirstfilew]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + c_runtime_long_3e3758], rax
	mov byte ptr [rip + c_runtime_byte_3e3760], 1
	jmp .Leec06
	.size _findfirst32i64, . - _findfirst32i64
.endif

// Fills the narrow record with 32 bit times and 64 bit size.
.ifndef FROM_C_fill_find_data_32i64
	.section .text.fill_find_data_32i64,"ax",@progbits
	.globl fill_find_data_32i64
	.type fill_find_data_32i64,@function
fill_find_data_32i64:
	push rbp
	mov rbp, rsp
	mov r8, rsi
	mov eax, dword ptr [rdi]
	mov dword ptr [rsi], eax
	mov eax, dword ptr [rdi + 28]
	mov ecx, dword ptr [rdi + 32]
	shl rax, 32
	or rcx, rax
	mov qword ptr [rsi + 16], rcx
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rdi + 4]
	shr rdx, 23
	mov esi, 1240428288
	add edx, esi
	mov dword ptr [r8 + 4], edx
	mov rax, rcx
	mul qword ptr [rdi + 12]
	shr rdx, 23
	add edx, esi
	mov dword ptr [r8 + 8], edx
	mov rax, rcx
	mul qword ptr [rdi + 20]
	shr rdx, 23
	add edx, esi
	mov dword ptr [r8 + 12], edx
	add rdi, 44
	mov rsi, -1
.Leed0a:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Leed0a
	add r8, 24
	mov ecx, 260
	mov rdx, r8
	pop rbp
	jmp convert_utf16_to_utf8_a7116
	.size fill_find_data_32i64, . - fill_find_data_32i64
.endif

// Starts a wide search with 32 bit times and 64 bit size.
.ifndef FROM_C__wfindfirst32i64
	.section .text._wfindfirst32i64,"ax",@progbits
	.globl _wfindfirst32i64
	.type _wfindfirst32i64,@function
_wfindfirst32i64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1672
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3770], 1
	jne .Leedcc
	mov r15, qword ptr [rip + c_runtime_long_3e3768]
.Leed52:
	mov word ptr [rbp - 1656], 0
	test r14, r14
	je .Leed88
	mov rsi, -1
.Leed67:
	cmp word ptr [r14 + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Leed67
	lea rdx, [rbp - 1656]
	mov ecx, 520
	mov rdi, r14
	call inside_a80b3
.Leed88:
	lea rcx, [rbp - 1656]
	lea rdx, [rbp - 616]
	call r15
	cmp rax, -1
	je .Leedb3
	mov r14, rax
	lea rdi, [rbp - 616]
	mov rsi, rbx
	call fill_wide_find_data_32i64
	jmp .Leedbb
.Leedb3:
	call set_errno_from_last_error
	movsxd r14, eax
.Leedbb:
	mov rax, r14
	add rsp, 1672
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Leedcc:
	lea rdi, [rip + aFindfirstfilew]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + c_runtime_long_3e3768], rax
	mov byte ptr [rip + c_runtime_byte_3e3770], 1
	jmp .Leed52
	.size _wfindfirst32i64, . - _wfindfirst32i64
.endif

// Fills the wide record with 32 bit times and 64 bit size.
.ifndef FROM_C_fill_wide_find_data_32i64
	.section .text.fill_wide_find_data_32i64,"ax",@progbits
	.globl fill_wide_find_data_32i64
	.type fill_wide_find_data_32i64,@function
fill_wide_find_data_32i64:
	push rbp
	mov rbp, rsp
	mov r8, rsi
	mov eax, dword ptr [rdi]
	mov dword ptr [rsi], eax
	mov eax, dword ptr [rdi + 28]
	mov ecx, dword ptr [rdi + 32]
	shl rax, 32
	or rcx, rax
	mov qword ptr [rsi + 16], rcx
	movabs rcx, -2972493582642298179
	mov rax, rcx
	mul qword ptr [rdi + 4]
	shr rdx, 23
	mov esi, 1240428288
	add edx, esi
	mov dword ptr [r8 + 4], edx
	mov rax, rcx
	mul qword ptr [rdi + 12]
	shr rdx, 23
	add edx, esi
	mov dword ptr [r8 + 8], edx
	mov rax, rcx
	mul qword ptr [rdi + 20]
	shr rdx, 23
	add edx, esi
	mov dword ptr [r8 + 12], edx
	add rdi, 44
	mov rsi, -1
.Leee57:
	cmp word ptr [rdi + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Leee57
	add r8, 24
	mov ecx, 260
	mov rdx, r8
	pop rbp
	jmp inside_a80b3
	.size fill_wide_find_data_32i64, . - fill_wide_find_data_32i64
.endif

// Gets the next narrow 64 bit find result.
.ifndef FROM_C__findnext64
	.section .text._findnext64,"ax",@progbits
	.globl _findnext64
	.type _findnext64,@function
_findnext64:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 624
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3780], 1
	jne .Leeecd
	mov rax, qword ptr [rip + c_runtime_long_3e3778]
.Leee99:
	lea rdx, [rbp - 608]
	mov rcx, r14
	call rax
	test eax, eax
	je .Leeebc
	lea rdi, [rbp - 608]
	mov rsi, rbx
	call fill_find_data_64
	xor eax, eax
	jmp .Leeec1
.Leeebc:
	call set_errno_from_last_error
.Leeec1:
	add rsp, 624
	pop rbx
	pop r14
	pop rbp
	ret
.Leeecd:
	lea rdi, [rip + aFindnextfilew]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3778], rax
	mov byte ptr [rip + c_runtime_byte_3e3780], 1
	jmp .Leee99
	.size _findnext64, . - _findnext64
.endif

// Gets the next wide 64 bit find result.
.ifndef FROM_C__wfindnext64
	.section .text._wfindnext64,"ax",@progbits
	.globl _wfindnext64
	.type _wfindnext64,@function
_wfindnext64:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 624
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3790], 1
	jne .Leef41
	mov rax, qword ptr [rip + c_runtime_long_3e3788]
.Leef0d:
	lea rdx, [rbp - 608]
	mov rcx, r14
	call rax
	test eax, eax
	je .Leef30
	lea rdi, [rbp - 608]
	mov rsi, rbx
	call fill_wide_find_data_64
	xor eax, eax
	jmp .Leef35
.Leef30:
	call set_errno_from_last_error
.Leef35:
	add rsp, 624
	pop rbx
	pop r14
	pop rbp
	ret
.Leef41:
	lea rdi, [rip + aFindnextfilew]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3788], rax
	mov byte ptr [rip + c_runtime_byte_3e3790], 1
	jmp .Leef0d
	.size _wfindnext64, . - _wfindnext64
.endif

// Gets the next narrow 64i32 find result.
.ifndef FROM_C__findnext64i32
	.section .text._findnext64i32,"ax",@progbits
	.globl _findnext64i32
	.type _findnext64i32,@function
_findnext64i32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 624
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e37a0], 1
	jne .Leefb5
	mov rax, qword ptr [rip + c_runtime_long_3e3798]
.Leef81:
	lea rdx, [rbp - 608]
	mov rcx, r14
	call rax
	test eax, eax
	je .Leefa4
	lea rdi, [rbp - 608]
	mov rsi, rbx
	call fill_find_data_64i32
	xor eax, eax
	jmp .Leefa9
.Leefa4:
	call set_errno_from_last_error
.Leefa9:
	add rsp, 624
	pop rbx
	pop r14
	pop rbp
	ret
.Leefb5:
	lea rdi, [rip + aFindnextfilew]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3798], rax
	mov byte ptr [rip + c_runtime_byte_3e37a0], 1
	jmp .Leef81
	.size _findnext64i32, . - _findnext64i32
.endif

// Gets the next wide 64i32 find result.
.ifndef FROM_C__wfindnext64i32
	.section .text._wfindnext64i32,"ax",@progbits
	.globl _wfindnext64i32
	.type _wfindnext64i32,@function
_wfindnext64i32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 624
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e37b0], 1
	jne .Lef029
	mov rax, qword ptr [rip + c_runtime_long_3e37a8]
.Leeff5:
	lea rdx, [rbp - 608]
	mov rcx, r14
	call rax
	test eax, eax
	je .Lef018
	lea rdi, [rbp - 608]
	mov rsi, rbx
	call fill_wide_find_data_64i32
	xor eax, eax
	jmp .Lef01d
.Lef018:
	call set_errno_from_last_error
.Lef01d:
	add rsp, 624
	pop rbx
	pop r14
	pop rbp
	ret
.Lef029:
	lea rdi, [rip + aFindnextfilew]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e37a8], rax
	mov byte ptr [rip + c_runtime_byte_3e37b0], 1
	jmp .Leeff5
	.size _wfindnext64i32, . - _wfindnext64i32
.endif

// Gets the next narrow 32 bit find result.
.ifndef FROM_C__findnext32
	.section .text._findnext32,"ax",@progbits
	.globl _findnext32
	.type _findnext32,@function
_findnext32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 624
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e37c0], 1
	jne .Lef09d
	mov rax, qword ptr [rip + c_runtime_long_3e37b8]
.Lef069:
	lea rdx, [rbp - 608]
	mov rcx, r14
	call rax
	test eax, eax
	je .Lef08c
	lea rdi, [rbp - 608]
	mov rsi, rbx
	call fill_find_data_32
	xor eax, eax
	jmp .Lef091
.Lef08c:
	call set_errno_from_last_error
.Lef091:
	add rsp, 624
	pop rbx
	pop r14
	pop rbp
	ret
.Lef09d:
	lea rdi, [rip + aFindnextfilew]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e37b8], rax
	mov byte ptr [rip + c_runtime_byte_3e37c0], 1
	jmp .Lef069
	.size _findnext32, . - _findnext32
.endif

// Gets the next wide 32 bit find result.
.ifndef FROM_C__wfindnext32
	.section .text._wfindnext32,"ax",@progbits
	.globl _wfindnext32
	.type _wfindnext32,@function
_wfindnext32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 624
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e37d0], 1
	jne .Lef111
	mov rax, qword ptr [rip + c_runtime_long_3e37c8]
.Lef0dd:
	lea rdx, [rbp - 608]
	mov rcx, r14
	call rax
	test eax, eax
	je .Lef100
	lea rdi, [rbp - 608]
	mov rsi, rbx
	call fill_wide_find_data_32
	xor eax, eax
	jmp .Lef105
.Lef100:
	call set_errno_from_last_error
.Lef105:
	add rsp, 624
	pop rbx
	pop r14
	pop rbp
	ret
.Lef111:
	lea rdi, [rip + aFindnextfilew]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e37c8], rax
	mov byte ptr [rip + c_runtime_byte_3e37d0], 1
	jmp .Lef0dd
	.size _wfindnext32, . - _wfindnext32
.endif

// Gets the next narrow 32i64 find result.
.ifndef FROM_C__findnext32i64
	.section .text._findnext32i64,"ax",@progbits
	.globl _findnext32i64
	.type _findnext32i64,@function
_findnext32i64:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 624
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e37e0], 1
	jne .Lef185
	mov rax, qword ptr [rip + c_runtime_long_3e37d8]
.Lef151:
	lea rdx, [rbp - 608]
	mov rcx, r14
	call rax
	test eax, eax
	je .Lef174
	lea rdi, [rbp - 608]
	mov rsi, rbx
	call fill_find_data_32i64
	xor eax, eax
	jmp .Lef179
.Lef174:
	call set_errno_from_last_error
.Lef179:
	add rsp, 624
	pop rbx
	pop r14
	pop rbp
	ret
.Lef185:
	lea rdi, [rip + aFindnextfilew]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e37d8], rax
	mov byte ptr [rip + c_runtime_byte_3e37e0], 1
	jmp .Lef151
	.size _findnext32i64, . - _findnext32i64
.endif

// Gets the next wide 32i64 find result.
.ifndef FROM_C__wfindnext32i64
	.section .text._wfindnext32i64,"ax",@progbits
	.globl _wfindnext32i64
	.type _wfindnext32i64,@function
_wfindnext32i64:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 624
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + c_runtime_byte_3e37f0], 1
	jne .Lef1f9
	mov rax, qword ptr [rip + c_runtime_long_3e37e8]
.Lef1c5:
	lea rdx, [rbp - 608]
	mov rcx, r14
	call rax
	test eax, eax
	je .Lef1e8
	lea rdi, [rbp - 608]
	mov rsi, rbx
	call fill_wide_find_data_32i64
	xor eax, eax
	jmp .Lef1ed
.Lef1e8:
	call set_errno_from_last_error
.Lef1ed:
	add rsp, 624
	pop rbx
	pop r14
	pop rbp
	ret
.Lef1f9:
	lea rdi, [rip + aFindnextfilew]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e37e8], rax
	mov byte ptr [rip + c_runtime_byte_3e37f0], 1
	jmp .Lef1c5
	.size _wfindnext32i64, . - _wfindnext32i64
.endif

// Returns the array of standard streams.
.ifndef FROM_C___iob_func
	.section .text.__iob_func,"ax",@progbits
	.globl __iob_func
	.type __iob_func,@function
__iob_func:
	push rbp
	mov rbp, rsp
	lea rax, [rip + c_runtime_data_1f7e40]
	pop rbp
	ret
	.size __iob_func, . - __iob_func
.endif

// Closes a file search.
.ifndef FROM_C__findclose
	.section .text._findclose,"ax",@progbits
	.globl _findclose
	.type _findclose,@function
_findclose:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3800], 1
	jne .Lef25b
	mov rax, qword ptr [rip + c_runtime_long_3e37f8]
.Lef23e:
	mov rcx, rbx
	call rax
	test eax, eax
	je .Lef250
	xor eax, eax
	add rsp, 40
	pop rbx
	pop rbp
	ret
.Lef250:
	add rsp, 40
	pop rbx
	pop rbp
	jmp set_errno_from_last_error
.Lef25b:
	lea rdi, [rip + aFindclose]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e37f8], rax
	mov byte ptr [rip + c_runtime_byte_3e3800], 1
	jmp .Lef23e
	.size _findclose, . - _findclose
.endif

// Opens a narrow path and sets its file times.
.ifndef FROM_C__utime64
	.section .text._utime64,"ax",@progbits
	.globl _utime64
	.type _utime64,@function
_utime64:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov esi, 2
	call open_descriptor_narrow
	test eax, eax
	js .Lef2aa
	mov r14d, eax
	mov edi, eax
	mov rsi, rbx
	call set_file_times_from_64bit
	mov ebx, eax
	mov edi, r14d
	call close_descriptor
	mov eax, ebx
	jmp .Lef2af
.Lef2aa:
	mov eax, 4294967295
.Lef2af:
	pop rbx
	pop r14
	pop rbp
	ret
	.size _utime64, . - _utime64
.endif

// Unsure: sets the times of a descriptor, apparently from 64 bit values.
.ifndef FROM_C_set_file_times_from_64bit
	.section .text.set_file_times_from_64bit,"ax",@progbits
	.globl set_file_times_from_64bit
	.type set_file_times_from_64bit,@function
set_file_times_from_64bit:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rbx, rsi
	mov r14d, edi
	cmp byte ptr [rip + c_runtime_byte_3e3810], 0
	je .Lef378
.Lef2d2:
	cmp r14d, 127
	ja .Lef2f2
	mov eax, r14d
	shl rax, 4
	lea r14, [rip + c_runtime_long_3e2880]
	cmp qword ptr [rax + r14], 0
	je .Lef2f2
	add r14, rax
	jmp .Lef2ff
.Lef2f2:
	mov edi, 9
	call set_errno_value
	xor r14d, r14d
.Lef2ff:
	test rbx, rbx
	je .Lef30a
	mov rdx, qword ptr [rbx + 8]
	jmp .Lef32a
.Lef30a:
	call return_zero_heap_status
	movabs rcx, 4835703278458516699
	imul rcx
	mov rax, rdx
	shr rax, 63
	sar rdx, 18
	add rdx, rax
.Lef32a:
	imul rax, rdx, 10000000
	movabs rcx, 116444736000000000
	add rcx, rax
	mov qword ptr [rbp - 24], rcx
	test r14, r14
	je .Lef368
	mov rcx, qword ptr [r14]
	xor esi, esi
	lea r8, [rbp - 24]
	xor edx, edx
	mov r9, r8
	call qword ptr [rip + c_runtime_long_3e3808]
	test eax, eax
	jne .Lef36d
	call set_errno_from_last_error
	mov esi, eax
	jmp .Lef36d
.Lef368:
	mov esi, 4294967295
.Lef36d:
	mov eax, esi
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
.Lef378:
	lea rdi, [rip + aSetfiletime]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3808], rax
	mov byte ptr [rip + c_runtime_byte_3e3810], 1
	jmp .Lef2d2
	.size set_file_times_from_64bit, . - set_file_times_from_64bit
.endif

// Opens a wide path and sets its file times.
.ifndef FROM_C__wutime64
	.section .text._wutime64,"ax",@progbits
	.globl _wutime64
	.type _wutime64,@function
_wutime64:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov esi, 2
	call open_descriptor_wide
	test eax, eax
	js .Lef3ca
	mov r14d, eax
	mov edi, eax
	mov rsi, rbx
	call set_file_times_from_64bit
	mov ebx, eax
	mov edi, r14d
	call close_descriptor
	mov eax, ebx
	jmp .Lef3cf
.Lef3ca:
	mov eax, 4294967295
.Lef3cf:
	pop rbx
	pop r14
	pop rbp
	ret
	.size _wutime64, . - _wutime64
.endif

// Unsure: opens a narrow path and sets times from the second time layout.
.ifndef FROM_C__utime32
	.section .text._utime32,"ax",@progbits
	.globl _utime32
	.type _utime32,@function
_utime32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov esi, 2
	call open_descriptor_narrow
	test eax, eax
	js .Lef407
	mov r14d, eax
	mov edi, eax
	mov rsi, rbx
	call set_file_times_from_32bit
	mov ebx, eax
	mov edi, r14d
	call close_descriptor
	mov eax, ebx
	jmp .Lef40c
.Lef407:
	mov eax, 4294967295
.Lef40c:
	pop rbx
	pop r14
	pop rbp
	ret
	.size _utime32, . - _utime32
.endif

// Unsure: sets the times of a descriptor, apparently from 32 bit values.
.ifndef FROM_C_set_file_times_from_32bit
	.section .text.set_file_times_from_32bit,"ax",@progbits
	.globl set_file_times_from_32bit
	.type set_file_times_from_32bit,@function
set_file_times_from_32bit:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rbx, rsi
	mov r14d, edi
	cmp byte ptr [rip + c_runtime_byte_3e3820], 0
	je .Lef4d5
.Lef42f:
	cmp r14d, 127
	ja .Lef44f
	mov eax, r14d
	shl rax, 4
	lea r14, [rip + c_runtime_long_3e2880]
	cmp qword ptr [rax + r14], 0
	je .Lef44f
	add r14, rax
	jmp .Lef45c
.Lef44f:
	mov edi, 9
	call set_errno_value
	xor r14d, r14d
.Lef45c:
	test rbx, rbx
	je .Lef467
	movsxd rdx, dword ptr [rbx + 4]
	jmp .Lef487
.Lef467:
	call return_zero_heap_status
	movabs rcx, 4835703278458516699
	imul rcx
	mov rax, rdx
	shr rax, 63
	sar rdx, 18
	add rdx, rax
.Lef487:
	imul rax, rdx, 10000000
	movabs rcx, 116444736000000000
	add rcx, rax
	mov qword ptr [rbp - 24], rcx
	test r14, r14
	je .Lef4c5
	mov rcx, qword ptr [r14]
	xor esi, esi
	lea r8, [rbp - 24]
	xor edx, edx
	mov r9, r8
	call qword ptr [rip + c_runtime_long_3e3818]
	test eax, eax
	jne .Lef4ca
	call set_errno_from_last_error
	mov esi, eax
	jmp .Lef4ca
.Lef4c5:
	mov esi, 4294967295
.Lef4ca:
	mov eax, esi
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
.Lef4d5:
	lea rdi, [rip + aSetfiletime]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3818], rax
	mov byte ptr [rip + c_runtime_byte_3e3820], 1
	jmp .Lef42f
	.size set_file_times_from_32bit, . - set_file_times_from_32bit
.endif

// Unsure: opens a wide path and sets times from the second time layout.
.ifndef FROM_C__wutime32
	.section .text._wutime32,"ax",@progbits
	.globl _wutime32
	.type _wutime32,@function
_wutime32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov esi, 2
	call open_descriptor_wide
	test eax, eax
	js .Lef527
	mov r14d, eax
	mov edi, eax
	mov rsi, rbx
	call set_file_times_from_32bit
	mov ebx, eax
	mov edi, r14d
	call close_descriptor
	mov eax, ebx
	jmp .Lef52c
.Lef527:
	mov eax, 4294967295
.Lef52c:
	pop rbx
	pop r14
	pop rbp
	ret
	.size _wutime32, . - _wutime32
.endif

// Checks that a narrow path exists and reports success.
.ifndef FROM_C__chmod
	.section .text._chmod,"ax",@progbits
	.globl _chmod
	.type _chmod,@function
_chmod:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3830], 1
	jne .Lef5aa
	mov r14, qword ptr [rip + c_runtime_long_3e3828]
.Lef552:
	mov word ptr [rbp - 1056], 0
	test rbx, rbx
	je .Lef586
	mov rsi, -1
.Lef567:
	cmp byte ptr [rbx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lef567
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, rbx
	call convert_utf8_to_utf16_a81b7
.Lef586:
	lea rcx, [rbp - 1056]
	call r14
	mov ecx, eax
	xor eax, eax
	cmp ecx, -1
	jne .Lef59e
	call set_errno_from_last_error
.Lef59e:
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Lef5aa:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3828], rax
	mov byte ptr [rip + c_runtime_byte_3e3830], 1
	jmp .Lef552
	.size _chmod, . - _chmod
.endif

// Checks that a wide path exists and reports success.
.ifndef FROM_C__wchmod
	.section .text._wchmod,"ax",@progbits
	.globl _wchmod
	.type _wchmod,@function
_wchmod:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1072
	mov rbx, rdi
	cmp byte ptr [rip + c_runtime_byte_3e3840], 1
	jne .Lef643
	mov r14, qword ptr [rip + c_runtime_long_3e3838]
.Lef5ea:
	mov word ptr [rbp - 1056], 0
	test rbx, rbx
	je .Lef61f
	mov rsi, -1
.Lef5ff:
	cmp word ptr [rbx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lef5ff
	lea rdx, [rbp - 1056]
	mov ecx, 520
	mov rdi, rbx
	call inside_a80b3
.Lef61f:
	lea rcx, [rbp - 1056]
	call r14
	mov ecx, eax
	xor eax, eax
	cmp ecx, -1
	jne .Lef637
	call set_errno_from_last_error
.Lef637:
	add rsp, 1072
	pop rbx
	pop r14
	pop rbp
	ret
.Lef643:
	lea rdi, [rip + aGetfileattribu]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + c_runtime_long_3e3838], rax
	mov byte ptr [rip + c_runtime_byte_3e3840], 1
	jmp .Lef5ea
	.size _wchmod, . - _wchmod
.endif

// Swaps the stored permission mask.
.ifndef FROM_C__umask
	.section .text._umask,"ax",@progbits
	.globl _umask
	.type _umask,@function
_umask:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + c_runtime_int_3e3844]
	mov dword ptr [rip + c_runtime_int_3e3844], edi
	pop rbp
	ret
	.size _umask, . - _umask
.endif

// Checked swap of the permission mask.
.ifndef FROM_C__umask_s
	.section .text._umask_s,"ax",@progbits
	.globl _umask_s
	.type _umask_s,@function
_umask_s:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .Lef68f
	mov eax, dword ptr [rip + c_runtime_int_3e3844]
	mov dword ptr [rip + c_runtime_int_3e3844], edi
	mov dword ptr [rsi], eax
	xor eax, eax
	pop rbp
	ret
.Lef68f:
	mov edi, 22
	pop rbp
	jmp set_errno_value
	.size _umask_s, . - _umask_s
.endif

// Accepts only the current drive or C.
.ifndef FROM_C__chdrive
	.section .text._chdrive,"ax",@progbits
	.globl _chdrive
	.type _chdrive,@function
_chdrive:
	xor eax, eax
	test edi, edi
	.byte 0x74,0x19
	cmp edi, 3
	.byte 0x74,0x14
	.size _chdrive, . - _chdrive
.endif

// Returns minus one.
.ifndef FROM_C_report_unknown_drive
	.section .text.report_unknown_drive,"ax",@progbits
	.globl report_unknown_drive
	.type report_unknown_drive,@function
report_unknown_drive:
	push rbp
	mov rbp, rsp
	mov edi, 13
	call set_errno_value
	mov eax, 4294967295
	pop rbp
	.globl inside_ef6b9
inside_ef6b9:
	ret
	.size report_unknown_drive, . - report_unknown_drive
.endif

// Returns drive number three, C.
.ifndef FROM_C__getdrive
	.section .text._getdrive,"ax",@progbits
	.globl _getdrive
	.type _getdrive,@function
_getdrive:
	push rbp
	mov rbp, rsp
	mov eax, 3
	pop rbp
	ret
	.size _getdrive, . - _getdrive
.endif

// Returns the bit mask with only drive C.
.ifndef FROM_C__getdrives
	.section .text._getdrives,"ax",@progbits
	.globl _getdrives
	.type _getdrives,@function
_getdrives:
	push rbp
	mov rbp, rsp
	mov eax, 4
	pop rbp
	ret
	.size _getdrives, . - _getdrives
.endif

// Returns free space figures for drive C.
.ifndef FROM_C__getdiskfree
	.section .text._getdiskfree,"ax",@progbits
	.globl _getdiskfree
	.type _getdiskfree,@function
_getdiskfree:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rbx, rsi
	mov r14d, edi
	cmp byte ptr [rip + c_runtime_byte_3e3850], 0
	je .Lef73d
.Lef6ea:
	test rbx, rbx
	je .Lef72b
	cmp r14d, 3
	je .Lef6ff
	mov eax, 15
	test r14d, r14d
	jne .Lef722
.Lef6ff:
	lea rdx, [rbx + 8]
	lea r8, [rbx + 12]
	mov qword ptr [rsp + 32], rbx
	add rbx, 4
	lea rcx, [rip + aC_1]
	mov r9, rbx
	call qword ptr [rip + c_runtime_long_3e3848]
	xor eax, eax
.Lef722:
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
.Lef72b:
	mov edi, 22
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	jmp set_errno_value
.Lef73d:
	lea rdi, [rip + aGetdiskfreespa_1]
	call find_builtin_windows_function
	mov qword ptr [rip + c_runtime_long_3e3848], rax
	mov byte ptr [rip + c_runtime_byte_3e3850], 1
	jmp .Lef6ea
	.size _getdiskfree, . - _getdiskfree
.endif

// Returns the current folder of drive C, narrow.
.ifndef FROM_C__getdcwd
	.section .text._getdcwd,"ax",@progbits
	.globl _getdcwd
	.type _getdcwd,@function
_getdcwd:
	test edi, edi
	je .Lef762
	cmp edi, 3
	.byte 0x75,0x0a
.Lef762:
	mov rdi, rsi
	mov esi, edx
	jmp _getcwd
	.size _getdcwd, . - _getdcwd
.endif

// Returns null for another drive.
.ifndef FROM_C_report_no_folder_narrow
	.section .text.report_no_folder_narrow,"ax",@progbits
	.globl report_no_folder_narrow
	.type report_no_folder_narrow,@function
report_no_folder_narrow:
	push rbp
	mov rbp, rsp
	mov edi, 13
	call set_errno_value
	xor eax, eax
	pop rbp
	ret
	.size report_no_folder_narrow, . - report_no_folder_narrow
.endif

// Returns the current folder of drive C, wide.
.ifndef FROM_C__wgetdcwd
	.section .text._wgetdcwd,"ax",@progbits
	.globl _wgetdcwd
	.type _wgetdcwd,@function
_wgetdcwd:
	test edi, edi
	je .Lef787
	cmp edi, 3
	.byte 0x75,0x0a
.Lef787:
	mov rdi, rsi
	mov esi, edx
	jmp _wgetcwd
	.size _wgetdcwd, . - _wgetdcwd
.endif

// Returns null for another drive.
.ifndef FROM_C_report_no_folder_wide
	.section .text.report_no_folder_wide,"ax",@progbits
	.globl report_no_folder_wide
	.type report_no_folder_wide,@function
report_no_folder_wide:
	push rbp
	mov rbp, rsp
	mov edi, 13
	call set_errno_value
	xor eax, eax
	pop rbp
	ret
	.size report_no_folder_wide, . - report_no_folder_wide
.endif

// Returns the id of this thread.
.ifndef FROM_C___threadid
	.section .text.__threadid,"ax",@progbits
	.globl __threadid
	.type __threadid,@function
__threadid:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	pop rbp
	ret
	.size __threadid, . - __threadid
.endif

// Returns the current thread handle.
.ifndef FROM_C___threadhandle
	.section .text.__threadhandle,"ax",@progbits
	.globl __threadhandle
	.type __threadhandle,@function
__threadhandle:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	lea rdi, [rip + aGetcurrentthre_0]
	call find_builtin_windows_function
	call rax
	add rsp, 32
	pop rbp
	ret
	.size __threadhandle, . - __threadhandle
.endif
