// The exact code of modhost/memory.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Passes a size request to the host allocator.
.ifndef FROM_C_allocate_host_memory
	.section .text.allocate_host_memory,"ax",@progbits
	.globl allocate_host_memory
	.type allocate_host_memory,@function
allocate_host_memory:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp malloc
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size allocate_host_memory, . - allocate_host_memory
.endif

// Stores the description of a double-buffered shared block and a callback.
.ifndef FROM_C_set_frame_data_source
	.section .text.set_frame_data_source,"ax",@progbits
	.globl set_frame_data_source
	.type set_frame_data_source,@function
set_frame_data_source:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rip + memory_long_20d1d0], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rip + memory_block_20d1c0], xmm0
	mov qword ptr [rip + memory_long_20d1d8], rsi
	lea rdi, [rip + memory_data_20d1e0]
	mov edx, 88
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_frame_data_source, . - set_frame_data_source
.endif

// Reads the value of the current buffer half of the shared block.
.ifndef FROM_C_get_current_frame_value
	.section .text.get_current_frame_value,"ax",@progbits
	.globl get_current_frame_value
	.type get_current_frame_value,@function
get_current_frame_value:
	mov rax, qword ptr [rip + memory_block_20d1c0]
	test rax, rax
	je .Lb692
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rip + memory_data_20d1c8]
	mov ecx, dword ptr [rcx]
	and ecx, 1
	neg ecx
	and ecx, dword ptr [rip + memory_long_20d1d0]
	mov edx, dword ptr [rip + memory_data_20d1d4]
	add rax, rdx
	mov eax, dword ptr [rcx + rax]
	pop rbp
	ret
.Lb692:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_current_frame_value, . - get_current_frame_value
.endif

// Checks whether the current buffer still has room compared with saved marks.
.ifndef FROM_C_is_frame_budget_left
	.section .text.is_frame_budget_left,"ax",@progbits
	.globl is_frame_budget_left
	.type is_frame_budget_left,@function
is_frame_budget_left:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, qword ptr [rip + memory_block_20d1c0]
	test rax, rax
	je .Lb6c4
	mov rcx, qword ptr [rip + memory_data_20d1c8]
	mov ebx, dword ptr [rcx]
	and ebx, 1
	jmp .Lb6c6
.Lb6c4:
	xor ebx, ebx
.Lb6c6:
	imul r14, rbx, 44
	lea r15, [rip + memory_data_20d1e0]
	cmp byte ptr [r14 + r15], 0
	je .Lb76d
	mov ecx, dword ptr [rip + memory_long_20d1d0]
	imul rcx, rbx
	add rcx, rax
	mov eax, dword ptr [rip + memory_data_20d1d4]
	mov edx, dword ptr [rax + rcx]
	mov eax, dword ptr [r14 + r15 + 24]
	cmp edx, eax
	jbe .Lb76d
	lea rax, [rax + 4*rax]
	shl rax, 4
	lea rdi, [rax + rcx]
	add rdi, 12
	lea rsi, [r14 + r15]
	add rsi, 28
	mov edx, 16
	call memcmp
	test eax, eax
	jne .Lb76d
	mov eax, dword ptr [rip + memory_long_20d1d0]
	imul rbx, rax
	add rbx, qword ptr [rip + memory_block_20d1c0]
	mov eax, dword ptr [rip + memory_data_20d1d4]
	mov ecx, dword ptr [rax + rbx]
	mov eax, dword ptr [r14 + r15 + 4]
	cmp ecx, eax
	jbe .Lb76d
	lea rax, [rax + 4*rax]
	shl rax, 4
	lea rdi, [rax + rbx]
	add rdi, 12
	lea rsi, [r14 + r15]
	add rsi, 8
	mov edx, 16
	call memcmp
	test eax, eax
	sete al
	jmp .Lb76f
.Lb76d:
	xor eax, eax
.Lb76f:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size is_frame_budget_left, . - is_frame_budget_left
.endif

// Saves the current usage mark of the frame buffer if it is within limits.
.ifndef FROM_C_save_frame_usage_mark
	.section .text.save_frame_usage_mark,"ax",@progbits
	.globl save_frame_usage_mark
	.type save_frame_usage_mark,@function
save_frame_usage_mark:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rcx, qword ptr [rip + memory_block_20d1c0]
	test rcx, rcx
	je .Lb854
	mov rax, qword ptr [rip + memory_data_20d1c8]
	mov ebx, dword ptr [rax]
	and ebx, 1
	mov edx, dword ptr [rip + memory_long_20d1d0]
	imul edx, ebx
	lea rax, [rcx + rdx]
	mov esi, dword ptr [rip + memory_data_20d1d4]
	mov r14d, dword ptr [rsi + rax]
	cmp r14d, edi
	seta al
	cmp r14d, 401
	setb sil
	imul r15, rbx, 44
	lea r12, [rip + memory_data_20d1e0]
	and sil, al
	mov byte ptr [r15 + r12], sil
	je .Lb854
	mov dword ptr [r15 + r12 + 4], edi
	lea rax, [r15 + r12]
	add rax, 8
	mov esi, edi
	lea rsi, [rsi + 4*rsi]
	shl rsi, 4
	add rcx, rsi
	lea rsi, [rdx + rcx]
	add rsi, 12
	mov edx, 16
	mov rdi, rax
	call memcpy_import
	dec r14d
	mov dword ptr [r15 + r12 + 24], r14d
	lea rdi, [r15 + r12]
	add rdi, 28
	mov eax, dword ptr [rip + memory_long_20d1d0]
	imul eax, ebx
	lea rcx, [r14 + 4*r14]
	shl rcx, 4
	add rcx, qword ptr [rip + memory_block_20d1c0]
	lea rsi, [rax + rcx]
	add rsi, 12
	mov edx, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp memcpy_import
.Lb854:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	nop dword ptr [rax]
	.size save_frame_usage_mark, . - save_frame_usage_mark
.endif

// Returns the frame buffer to an earlier mark, clearing the entries added since.
.ifndef FROM_C_restore_frame_usage_mark
	.section .text.restore_frame_usage_mark,"ax",@progbits
	.globl restore_frame_usage_mark
	.type restore_frame_usage_mark,@function
restore_frame_usage_mark:
	mov rax, qword ptr [rip + memory_block_20d1c0]
	test rax, rax
	je .Lb95f
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rcx, qword ptr [rip + memory_data_20d1c8]
	mov ecx, dword ptr [rcx]
	and ecx, 1
	neg ecx
	and ecx, dword ptr [rip + memory_long_20d1d0]
	mov edx, dword ptr [rip + memory_data_20d1d4]
	add rax, rdx
	mov r14d, dword ptr [rcx + rax]
	cmp r14d, edi
	jbe .Lb955
	cmp r14d, 400
	ja .Lb955
	mov ebx, edi
	call qword ptr [rip + memory_long_20d1d8]
	test al, al
	je .Lb955
	mov ecx, ebx
	mov eax, ebx
	sub r14, rax
	shl rax, 4
	lea r15, [rax + 4*rax]
	lea rbx, [rbp - 28]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8e0:
	mov rax, qword ptr [rip + memory_data_20d1c8]
	mov eax, dword ptr [rax]
	and eax, 1
	neg eax
	and eax, dword ptr [rip + memory_long_20d1d0]
	add rax, qword ptr [rip + memory_block_20d1c0]
	lea rsi, [r15 + rax]
	add rsi, 52
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	mov eax, dword ptr [rbp - 28]
	and eax, 32
	or eax, 2
	mov dword ptr [rbp - 28], eax
	mov rax, qword ptr [rip + memory_data_20d1c8]
	mov eax, dword ptr [rax]
	and eax, 1
	neg eax
	and eax, dword ptr [rip + memory_long_20d1d0]
	add rax, qword ptr [rip + memory_block_20d1c0]
	lea rdi, [r15 + rax]
	add rdi, 52
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	add r15, 80
	dec r14
	jne .Lb8e0
.Lb955:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
.Lb95f:
	ret
	.size restore_frame_usage_mark, . - restore_frame_usage_mark
.endif

// Unsure: import thunk used to ask about a memory region.
.ifndef FROM_C_query_memory_region_import
	.section .text.query_memory_region_import,"ax",@progbits
	.globl query_memory_region_import
	.type query_memory_region_import,@function
query_memory_region_import:
	movabs r11, GAME_A7EA9C0
	jmp qword ptr [r11]
	.size query_memory_region_import, . - query_memory_region_import
.endif

// Tells whether an address range is mapped, using a cached table of regions.
.ifndef FROM_C_is_memory_readable
	.section .text.is_memory_readable,"ax",@progbits
	.globl is_memory_readable
	.type is_memory_readable,@function
is_memory_readable:
	push rbp
	mov rbp, rsp
	mov edx, 1
	pop rbp
	jmp .L3c0b0
	.byte 0x0f,0x1f,0x40,0x00
	.globl inside_3c0b0
inside_3c0b0:
.L3c0b0:
	test rsi, rsi
	je .L3c16f
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rsi
	mov r14, rdi
	add rbx, rdi
	jb .L3c486
	mov dword ptr [rbp - 48], edx
	mov eax, 40000
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3c0f0:
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	sete r13b
	je .L3c172
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	sete r13b
	je .L3c172
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	sete r13b
	je .L3c172
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	sete r13b
	je .L3c172
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	sete r13b
	je .L3c172
	pause
	add eax, -5
	jne .L3c0f0
	mov dword ptr [rbp - 44], 0
	cmp rbx, r14
	ja .L3c1e9
	jmp .L3c3f9
.L3c16f:
	xor eax, eax
	ret
.L3c172:
	call refresh_memory_table
	inc dword ptr [rip + memory_int_2985f8]
	cmp dword ptr [rip + memory_int_2585d4], 0
	je .L3c1be
	cmp qword ptr [rip + memory_long_2985e8], 0
	je .L3c1d2
.L3c190:
	mov rax, qword ptr [rip + memory_long_298918]
	mov rcx, qword ptr [rip + memory_long_2986d0]
	mov rdx, rcx
	sub rdx, rax
	cmp rdx, 1501
	setge dl
	sub rax, rcx
	cmp rax, 1501
	setge al
	or al, dl
	jmp .L3c1d4
.L3c1be:
	mov dword ptr [rip + memory_int_2585d4], 1
	cmp qword ptr [rip + memory_long_2985e8], 0
	jne .L3c190
.L3c1d2:
	xor eax, eax
.L3c1d4:
	mov dword ptr [rbp - 44], eax
	movzx eax, al
	add dword ptr [rip + memory_int_2985f0], eax
	cmp rbx, r14
	jbe .L3c3f9
.L3c1e9:
	lea r15, [rip + memory_data_2986e0]
	mov r12, r14
.L3c1f3:
	test r13b, r13b
	je .L3c2e0
	lea rdi, [rbp - 104]
	lea rsi, [rip + memory_data_2585d8]
	mov rdx, r12
	call lookup_region_in_table
	mov rcx, qword ptr [rip + memory_long_298918]
	mov rax, qword ptr [rip + memory_long_2986d0]
	mov rdx, rax
	sub rdx, rcx
	cmp rdx, 1501
	setl dl
	sub rcx, rax
	cmp rcx, 1501
	setl cl
	test dl, cl
	jne .L3c2ba
	cmp qword ptr [rip + memory_long_2985e8], 0
	jne .L3c2ba
	cmp dword ptr [rip + memory_int_298864], 1
	jg .L3c2ad
	mov ecx, dword ptr [rip + memory_int_298910]
	mov rdx, rcx
	mov esi, 3435973837
	imul rdx, rsi
	shr rdx, 36
	shl edx, 2
	lea edx, [rdx + 4*rdx]
	sub ecx, edx
	lea rdx, [rip + memory_data_298870]
	mov rcx, qword ptr [rdx + 8*rcx]
	mov rdx, rax
	sub rdx, rcx
	cmp rdx, 999
	jg .L3c295
	sub rcx, rax
	cmp rcx, 1000
	jl .L3c2ad
.L3c295:
	lea rdi, [rbp - 80]
	mov rsi, r12
	mov edx, 1
	call query_and_cache_region
	cmp qword ptr [rbp - 80], -1
	jne .L3c2ca
.L3c2ad:
	cmp qword ptr [rbp - 104], r12
	ja .L3c2ba
	mov dword ptr [rbp - 88], 0
.L3c2ba:
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 64], rax
	movups xmm0, xmmword ptr [rbp - 104]
	movaps xmmword ptr [rbp - 80], xmm0
.L3c2ca:
	cmp qword ptr [rbp - 80], r12
	jbe .L3c2f7
	jmp .L3c305
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3c2e0:
	lea rdi, [rbp - 80]
	mov rsi, r12
	mov edx, 2
	call query_region_from_system
	cmp qword ptr [rbp - 80], r12
	ja .L3c305
.L3c2f7:
	mov eax, dword ptr [rbp - 64]
	not eax
	test dword ptr [rbp - 48], eax
	je .L3c3ec
.L3c305:
	test r13b, r13b
	je .L3c486
	mov eax, 40
	mov ecx, dword ptr [rip + memory_int_2986dc]
	jmp .L3c32c
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L3c320:
	add rax, 48
	cmp rax, 424
	je .L3c370
.L3c32c:
	cmp qword ptr [rax + r15 - 40], r12
	ja .L3c34a
	cmp qword ptr [rax + r15 - 32], r12
	jbe .L3c34a
	mov edx, ecx
	sub edx, dword ptr [rax + r15 - 24]
	cmp edx, 16
	jb .L3c47c
.L3c34a:
	cmp qword ptr [rax + r15 - 16], r12
	ja .L3c320
	cmp qword ptr [rax + r15 - 8], r12
	jbe .L3c320
	mov edx, ecx
	sub edx, dword ptr [rax + r15]
	cmp edx, 16
	jae .L3c320
	jmp .L3c47c
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3c370:
	cmp dword ptr [rip + memory_int_298864], 1
	jg .L3c47c
	mov eax, dword ptr [rip + memory_int_298910]
	mov rcx, rax
	mov edx, 3435973837
	imul rcx, rdx
	shr rcx, 36
	shl ecx, 2
	lea ecx, [rcx + 4*rcx]
	sub eax, ecx
	lea rcx, [rip + memory_data_298870]
	mov rax, qword ptr [rcx + 8*rax]
	mov rcx, qword ptr [rip + memory_long_2986d0]
	mov rdx, rcx
	sub rdx, rax
	cmp rdx, 999
	jg .L3c3cb
	sub rax, rcx
	cmp rax, 1000
	jl .L3c47c
.L3c3cb:
	lea rdi, [rbp - 80]
	mov rsi, r12
	xor edx, edx
	call query_and_cache_region
	mov rax, qword ptr [rbp - 80]
	cmp rax, r12
	ja .L3c449
	mov ecx, dword ptr [rbp - 64]
	not ecx
	test dword ptr [rbp - 48], ecx
	jne .L3c449
.L3c3ec:
	mov r12, qword ptr [rbp - 72]
	cmp r12, rbx
	jb .L3c1f3
.L3c3f9:
	test r13b, r13b
	je .L3c408
	mov dword ptr [rip + memory_int_298914], 0
.L3c408:
	cmp rbx, r14
	setbe cl
	mov edx, dword ptr [rbp - 44]
	xor dl, 1
	mov al, 1
	or dl, cl
	jne .L3c488
	lea r15, [rbp - 104]
	.byte 0x66,0x90
.L3c420:
	mov edx, 1
	mov rdi, r15
	mov rsi, r14
	call qword ptr [rip + memory_long_2985e8]
	test eax, eax
	setne al
	je .L3c488
	or r14, 16383
	inc r14
	cmp r14, rbx
	jb .L3c420
	jmp .L3c488
.L3c449:
	cmp rax, r12
	ja .L3c452
	mov rax, qword ptr [rbp - 72]
.L3c452:
	mov ecx, dword ptr [rip + memory_int_2986dc]
	mov edx, dword ptr [rip + memory_int_298860]
	lea esi, [rdx + 1]
	mov dword ptr [rip + memory_int_298860], esi
	and edx, 15
	lea rdx, [rdx + 2*rdx]
	mov qword ptr [r15 + 8*rdx], r12
	mov qword ptr [r15 + 8*rdx + 8], rax
	mov dword ptr [r15 + 8*rdx + 16], ecx
.L3c47c:
	mov dword ptr [rip + memory_int_298914], 0
.L3c486:
	xor eax, eax
.L3c488:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_memory_readable, . - is_memory_readable
.endif

// Unsure: short forwarder used by many callers to check a memory range.
.ifndef FROM_C_is_memory_writable
	.section .text.is_memory_writable,"ax",@progbits
	.globl is_memory_writable
	.type is_memory_writable,@function
is_memory_writable:
	push rbp
	mov rbp, rsp
	mov edx, 2
	pop rbp
	jmp inside_3c0b0
	nop
	.size is_memory_writable, . - is_memory_writable
.endif

// Returns the start, end and protection of the region around an address, with a cache.
.ifndef FROM_C_find_memory_region
	.section .text.find_memory_region,"ax",@progbits
	.globl find_memory_region
	.type find_memory_region,@function
find_memory_region:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, rsi
	mov rbx, rdi
	mov eax, 40000
	.byte 0x0f,0x1f,0x40,0x00
.L3c4d0:
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3c5b7
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3c5b7
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3c5b7
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3c5b7
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3c5b7
	pause
	add eax, -5
	jne .L3c4d0
	lea rdi, [rbp - 64]
	mov rsi, r14
	mov edx, 2
	call query_region_from_system
	mov r13, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov r12d, dword ptr [rbp - 48]
	mov r15b, 1
	cmp r13, r14
	ja .L3c717
.L3c567:
	test r12b, 1
	sete al
	or r15b, al
	jne .L3c743
	mov r15, rcx
	lea rdi, [rbp - 88]
	mov edx, 1
	mov rsi, r14
	call qword ptr [rip + memory_long_2985e8]
	test eax, eax
	je .L3c72a
	lea rsi, [r15 - 1]
	lea rdi, [rbp - 88]
	mov edx, 1
	call qword ptr [rip + memory_long_2985e8]
	test eax, eax
	je .L3c732
	mov rcx, r15
	jmp .L3c743
.L3c5b7:
	call refresh_memory_table
	inc dword ptr [rip + memory_int_2985f8]
	cmp dword ptr [rip + memory_int_2585d4], 0
	je .L3c605
	cmp qword ptr [rip + memory_long_2985e8], 0
	je .L3c619
.L3c5d5:
	mov rax, qword ptr [rip + memory_long_298918]
	mov rcx, qword ptr [rip + memory_long_2986d0]
	mov rdx, rcx
	sub rdx, rax
	cmp rdx, 1501
	setge dl
	sub rax, rcx
	cmp rax, 1501
	setge r15b
	or r15b, dl
	jmp .L3c61c
.L3c605:
	mov dword ptr [rip + memory_int_2585d4], 1
	cmp qword ptr [rip + memory_long_2985e8], 0
	jne .L3c5d5
.L3c619:
	xor r15d, r15d
.L3c61c:
	movzx eax, r15b
	add dword ptr [rip + memory_int_2985f0], eax
	lea rsi, [rip + memory_data_2585d8]
	lea rdi, [rbp - 88]
	mov rdx, r14
	call lookup_region_in_table
	mov rcx, qword ptr [rip + memory_long_298918]
	mov rax, qword ptr [rip + memory_long_2986d0]
	mov rdx, rax
	sub rdx, rcx
	cmp rdx, 1501
	setl dl
	sub rcx, rax
	cmp rcx, 1501
	setl cl
	test dl, cl
	jne .L3c6e4
	cmp qword ptr [rip + memory_long_2985e8], 0
	jne .L3c6e4
	cmp dword ptr [rip + memory_int_298864], 1
	jg .L3c6d7
	mov ecx, dword ptr [rip + memory_int_298910]
	mov edx, 3435973837
	imul rdx, rcx
	shr rdx, 36
	shl edx, 2
	lea edx, [rdx + 4*rdx]
	sub ecx, edx
	lea rdx, [rip + memory_data_298870]
	mov rcx, qword ptr [rdx + 8*rcx]
	mov rdx, rax
	sub rdx, rcx
	cmp rdx, 999
	jg .L3c6bc
	sub rcx, rax
	cmp rcx, 1000
	jl .L3c6d7
.L3c6bc:
	lea rdi, [rbp - 64]
	mov rsi, r14
	mov edx, 1
	call query_and_cache_region
	mov r13, qword ptr [rbp - 64]
	cmp r13, -1
	jne .L3c6f8
.L3c6d7:
	cmp qword ptr [rbp - 88], r14
	ja .L3c6e4
	mov dword ptr [rbp - 72], 0
.L3c6e4:
	movups xmm0, xmmword ptr [rbp - 88]
	movaps xmmword ptr [rbp - 64], xmm0
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 48], rax
	mov r13, qword ptr [rbp - 64]
.L3c6f8:
	mov rcx, qword ptr [rbp - 56]
	mov r12d, dword ptr [rbp - 48]
	mov dword ptr [rip + memory_int_298914], 0
	xor r15b, 1
	cmp r13, r14
	jbe .L3c567
.L3c717:
	mov qword ptr [rbx], r14
	mov qword ptr [rbx + 8], r13
	mov word ptr [rbx + 16], 0
	mov byte ptr [rbx + 18], 0
	jmp .L3c761
.L3c72a:
	xor r12d, r12d
	mov rcx, r15
	jmp .L3c743
.L3c732:
	and r14, -16384
	lea rcx, [r14 + 16384]
	mov r13, r14
.L3c743:
	mov qword ptr [rbx], r13
	mov qword ptr [rbx + 8], rcx
	mov byte ptr [rbx + 16], 1
	mov eax, r12d
	and al, 1
	mov byte ptr [rbx + 17], al
	shr r12b
	and r12b, 1
	mov byte ptr [rbx + 18], r12b
.L3c761:
	mov rax, rbx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_memory_region, . - find_memory_region
.endif

// Asks the system for the region containing an address and counts the time spent.
.ifndef FROM_C_query_region_from_system
	.section .text.query_region_from_system,"ax",@progbits
	.globl query_region_from_system
	.type query_region_from_system,@function
query_region_from_system:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r12d, edx
	mov r15, rsi
	mov rbx, rdi
	rdtsc
	mov r14, rax
	shl rdx, 32
	movups xmm0, xmmword ptr [rip + memory_block_186c68]
	movaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 48], 0
	cmp byte ptr [rip + memory_byte_298921], 0
	je .L3c8f5
	movzx eax, byte ptr [rip + memory_byte_298920]
.L3c7ca:
	or r14, rdx
	mov ecx, r12d
	lea rdx, [rip + memory_int_2985fc]
	lock
	inc dword ptr [rdx + 4*rcx]
	test al, al
	jne .L3c838
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 80], 0
	lea rdx, [rbp - 144]
	mov ecx, 72
	mov rdi, r15
	xor esi, esi
	call query_memory_region_import
	test eax, eax
	jne .L3c838
	mov rax, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 136]
	mov edx, dword ptr [rbp - 120]
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], rcx
	mov dword ptr [rbp - 48], edx
	cmp rcx, r15
	ja .L3c894
.L3c838:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 80], 0
	lea rdx, [rbp - 144]
	mov ecx, 72
	mov rdi, r15
	mov esi, 1
	call query_memory_region_import
	test eax, eax
	jne .L3c8ad
	mov rax, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 136]
	mov edx, dword ptr [rbp - 120]
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], rcx
	mov dword ptr [rbp - 48], edx
	cmp rcx, r15
	jbe .L3c8ad
.L3c894:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 16], rax
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbx + 8], rax
	jmp .L3c8c3
.L3c8ad:
	mov qword ptr [rbx], -1
	mov qword ptr [rbx + 8], -1
	mov dword ptr [rbx + 16], 0
.L3c8c3:
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, r14
	add qword ptr [rip + block_226870], rdx
	inc dword ptr [rip + data_226878]
	add qword ptr [rip + memory_long_299948], rdx
	mov rax, rbx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L3c8f5:
	lea rdi, [rip + memory_data_2685dc]
	lea rax, [rbp - 64]
	mov esi, 1
	mov r13, rdx
	mov rdx, rax
	call query_virtual_region
	mov rdx, r13
	lea rsi, [rip + memory_data_2685dc]
	cmp qword ptr [rbp - 64], rsi
	setbe cl
	and cl, al
	cmp qword ptr [rbp - 56], rsi
	seta al
	and al, cl
	mov byte ptr [rip + memory_byte_298920], al
	mov byte ptr [rip + memory_byte_298921], 1
	jmp .L3c7ca
	.byte 0x66,0x90
	.size query_region_from_system, . - query_region_from_system
.endif

// Stores a value used by the memory table.
.ifndef FROM_C_set_memory_loader_context
	.section .text.set_memory_loader_context,"ax",@progbits
	.globl set_memory_loader_context
	.type set_memory_loader_context,@function
set_memory_loader_context:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + memory_long_2985e8], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_memory_loader_context, . - set_memory_loader_context
.endif

// Logs counts of the memory table and resets them.
.ifndef FROM_C_report_memory_table_stats
	.section .text.report_memory_table_stats,"ax",@progbits
	.globl report_memory_table_stats
	.type report_memory_table_stats,@function
report_memory_table_stats:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	mov eax, 40000
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L3c970:
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3c9cf
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3c9cf
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3c9cf
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3c9cf
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3c9cf
	pause
	add eax, -5
	jne .L3c970
	jmp .L3cae8
.L3c9cf:
	call refresh_memory_table
	mov eax, dword ptr [rip + memory_int_2985f4]
	inc eax
	mov dword ptr [rip + memory_int_2985f4], eax
	imul eax, eax, 2519714147
	ror eax, 2
	cmp eax, 14316557
	ja .L3cade
	mov r8d, dword ptr [rip + memory_int_2985f8]
	test r8d, r8d
	je .L3cade
	mov ecx, dword ptr [rip + memory_int_2785d8]
	mov r9d, dword ptr [rip + memory_int_298608]
	mov rax, qword ptr [rip + memory_long_298918]
	mov rdx, qword ptr [rip + memory_long_2986d0]
	mov rsi, rdx
	sub rsi, rax
	sub rax, rdx
	cmp rax, 1501
	lea r10, [rip + data_15b0c2]
	lea rax, [rip + aTheLastOneIsOl]
	cmovge r10, rax
	cmp rsi, 1501
	cmovge r10, rax
	mov r11d, dword ptr [rip + memory_int_2985fc]
	mov r15d, dword ptr [rip + memory_int_298600]
	mov r12d, dword ptr [rip + memory_int_298604]
	mov r13d, dword ptr [rip + memory_int_2985f0]
	mov ebx, dword ptr [rip + memory_int_29860c]
	lea rdx, [rip + aMemoryTableDMa]
	lea r14, [rbp - 448]
	mov esi, 400
	mov rdi, r14
	xor eax, eax
	push rbx
	push r13
	push r12
	push r15
	push r11
	push r10
	call measure_text_length_import
	add rsp, 48
	mov rdi, r14
	call write_log_line_39870
	mov edx, 12
	lea rdi, [rip + memory_int_2985fc]
	xor esi, esi
	call memset
	mov dword ptr [rip + memory_int_2985f0], 0
	mov dword ptr [rip + memory_int_29860c], 0
	mov dword ptr [rip + memory_int_298608], 0
	mov dword ptr [rip + memory_int_2985f8], 0
.L3cade:
	mov dword ptr [rip + memory_int_298914], 0
.L3cae8:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size report_memory_table_stats, . - report_memory_table_stats
.endif

// Periodically rechecks the cached memory mappings and updates changed ones.
.ifndef FROM_C_refresh_memory_table
	.section .text.refresh_memory_table,"ax",@progbits
	.globl refresh_memory_table
	.type refresh_memory_table,@function
refresh_memory_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	rdtsc
	mov rbx, rdx
	shl rbx, 32
	or rbx, rax
	shr rbx, 24
	call get_frame_count
	mov ecx, dword ptr [rip + int_203d58]
	add rcx, rax
	cmp rcx, qword ptr [rip + memory_long_299930]
	je .L3cb4f
	mov qword ptr [rip + memory_long_299930], rcx
	inc dword ptr [rip + memory_int_2986dc]
	mov dword ptr [rip + memory_int_298864], 0
.L3cb4f:
	cmp rbx, qword ptr [rip + memory_long_299938]
	je .L3cb91
	mov qword ptr [rip + memory_long_299938], rbx
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	lea rdi, [rbp - 80]
	xor esi, esi
	call snprintf_import
	imul rax, qword ptr [rbp - 80], 1000
	mov ecx, dword ptr [rbp - 72]
	imul rcx, rcx, 274877907
	shr rcx, 38
	add rcx, rax
	mov qword ptr [rip + memory_long_2986d0], rcx
.L3cb91:
	mov r14d, dword ptr [rip + memory_int_2545cc]
	cmp r14d, dword ptr [rip + memory_int_2585d0]
	je .L3cd00
	lea rdi, [rip + memory_data_2785e0]
	lea rbx, [rip + memory_data_2585d8]
	mov edx, 131080
	mov rsi, rbx
	call memcpy_import
	lea rsi, [rip + data_2345c0]
	mov eax, dword ptr [rip + memory_int_2545c8]
	cmp eax, 8192
	mov edx, 8192
	cmovb edx, eax
	mov dword ptr [rip + memory_int_2785d8], edx
	shl edx, 4
	mov rdi, rbx
	call memcpy_import
	mov rax, qword ptr [rip + memory_long_2545c0]
	mov qword ptr [rip + memory_long_298918], rax
	inc dword ptr [rip + memory_int_298608]
	mov dword ptr [rip + memory_int_2585d0], r14d
	mov eax, dword ptr [rip + memory_int_298924]
	xor ecx, ecx
	mov r12d, eax
	sub r12d, 128
	cmovb r12d, ecx
	cmp r12d, eax
	jae .L3cd00
	lea r15, [rip + memory_data_298930]
	jmp .L3cc6e
.L3cc2e:
	lea r15, [rip + memory_data_298930]
.L3cc35:
	lea rax, [r15 + r13]
	add rax, 20
	mov rsi, qword ptr [rbx]
	shl r14d, 5
	mov rdx, qword ptr [r14 + r15 + 8]
	mov ecx, dword ptr [r14 + r15 + 16]
	movzx r8d, byte ptr [rax]
	lea rdi, [rip + memory_data_2585d8]
	call insert_region_into_table
.L3cc5e:
	inc r12d
	cmp r12d, dword ptr [rip + memory_int_298924]
	jae .L3cd00
.L3cc6e:
	mov r14d, r12d
	and r14d, 127
	mov ebx, r14d
	shl ebx, 5
	mov rax, qword ptr [rip + memory_long_298918]
	add rax, -50
	cmp qword ptr [rbx + r15 + 24], rax
	jl .L3cc5e
	add rbx, r15
	mov r13d, r14d
	shl r13d, 5
	cmp byte ptr [r13 + r15 + 20], 0
	je .L3cc35
	mov rcx, r15
	mov r15, qword ptr [rbx]
	mov eax, r14d
	shl eax, 5
	mov rdx, qword ptr [rax + rcx + 8]
	mov qword ptr [rbp - 88], rdx
	mov eax, dword ptr [rax + rcx + 16]
	mov dword ptr [rbp - 44], eax
	lea rdi, [rbp - 80]
	lea rsi, [rip + memory_data_2585d8]
	mov rdx, r15
	call lookup_region_in_table
	cmp qword ptr [rbp - 80], r15
	ja .L3cc2e
	mov rax, qword ptr [rbp - 88]
	cmp qword ptr [rbp - 72], rax
	jb .L3cc2e
	mov eax, dword ptr [rbp - 64]
	not eax
	test dword ptr [rbp - 44], eax
	lea r15, [rip + memory_data_298930]
	jne .L3cc35
	jmp .L3cc5e
.L3cd00:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size refresh_memory_table, . - refresh_memory_table
.endif

// Makes sure a given range is recorded as readable and writable in the table.
.ifndef FROM_C_note_memory_range_mapped
	.section .text.note_memory_range_mapped,"ax",@progbits
	.globl note_memory_range_mapped
	.type note_memory_range_mapped,@function
note_memory_range_mapped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rbx, rsi
	mov r14, rdi
	mov eax, 40000
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3cd30:
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3cd8c
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3cd8c
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3cd8c
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3cd8c
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3cd8c
	pause
	add eax, -5
	jne .L3cd30
	jmp .L3cdf6
.L3cd8c:
	call refresh_memory_table
	add rbx, r14
	lea rsi, [rip + memory_data_2585d8]
	lea rdi, [rbp - 40]
	mov rdx, r14
	call lookup_region_in_table
	cmp qword ptr [rbp - 40], r14
	ja .L3cdbc
	cmp qword ptr [rbp - 32], rbx
	jb .L3cdbc
	mov eax, dword ptr [rbp - 24]
	not eax
	test al, 3
	je .L3cdec
.L3cdbc:
	inc dword ptr [rip + memory_int_29860c]
	and r14, -16384
	add rbx, 16383
	and rbx, -16384
	mov rdi, r14
	mov rsi, rbx
	mov edx, 3
	mov ecx, 1
	call set_region_in_table
.L3cdec:
	mov dword ptr [rip + memory_int_298914], 0
.L3cdf6:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	nop
	.size note_memory_range_mapped, . - note_memory_range_mapped
.endif

// Records a memory range with its protection in the table and recent list.
.ifndef FROM_C_set_region_in_table
	.section .text.set_region_in_table,"ax",@progbits
	.globl set_region_in_table
	.type set_region_in_table,@function
set_region_in_table:
	cmp rdi, rsi
	jae .L3cf0e
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r12d, ecx
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	lea rsi, [rip + memory_data_2585d8]
	lea rdi, [rbp - 56]
	mov rdx, r15
	call lookup_region_in_table
	mov rax, qword ptr [rbp - 56]
	test r12b, r12b
	je .L3ce55
	cmp rax, r15
	jne .L3ce5e
	cmp qword ptr [rbp - 48], r14
	jne .L3ce5e
	cmp dword ptr [rbp - 40], ebx
	je .L3cf02
	jmp .L3ce5e
.L3ce55:
	cmp rax, r14
	jae .L3cf02
.L3ce5e:
	movzx r8d, r12b
	lea rdi, [rip + memory_data_2585d8]
	mov rsi, r15
	mov rdx, r14
	mov ecx, ebx
	call insert_region_into_table
	mov ecx, dword ptr [rip + memory_int_298924]
	lea rax, [rip + memory_data_298930]
	test rcx, rcx
	je .L3cecd
	test r12b, r12b
	je .L3cecd
	lea edx, [rcx - 1]
	and edx, 127
	mov esi, edx
	shl esi, 5
	cmp byte ptr [rsi + rax + 20], 0
	je .L3cecd
	mov edi, edx
	shl edi, 5
	cmp dword ptr [rdi + rax + 16], ebx
	jne .L3cecd
	mov r10d, edx
	shl r10d, 5
	mov r8, qword ptr [r10 + rax + 8]
	cmp r8, r15
	jb .L3cecd
	mov r9d, edx
	shl r9d, 5
	add r9, rax
	mov r11, qword ptr [r9]
	cmp r11, r14
	jbe .L3cf0f
.L3cecd:
	mov rsi, qword ptr [rip + memory_long_2986d0]
	lea edx, [rcx + 1]
	mov dword ptr [rip + memory_int_298924], edx
	and ecx, 127
	mov edx, ecx
	shl edx, 5
	mov qword ptr [rdx + rax], r15
	mov qword ptr [rdx + rax + 8], r14
	mov dword ptr [rdx + rax + 16], ebx
	mov byte ptr [rdx + rax + 20], r12b
	mov rdx, rcx
.L3cefa:
	shl edx, 5
	mov qword ptr [rdx + rax + 24], rsi
.L3cf02:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L3cf0e:
	ret
.L3cf0f:
	lea rcx, [rsi + rax]
	add rcx, 20
	add rdi, rax
	add rdi, 16
	add r10, rax
	add r10, 8
	cmp r11, r15
	cmovb r15, r11
	cmp r8, r14
	cmova r14, r8
	mov rsi, qword ptr [rip + memory_long_2986d0]
	mov qword ptr [r9], r15
	mov qword ptr [r10], r14
	mov dword ptr [rdi], ebx
	mov byte ptr [rcx], 1
	jmp .L3cefa
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_region_in_table, . - set_region_in_table
.endif

// Marks a memory range as no longer mapped in the table.
.ifndef FROM_C_remove_region_from_table
	.section .text.remove_region_from_table,"ax",@progbits
	.globl remove_region_from_table
	.type remove_region_from_table,@function
remove_region_from_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14, rdi
	mov eax, 40000
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3cf70:
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3cfcf
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3cfcf
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3cfcf
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3cfcf
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3cfcf
	pause
	add eax, -5
	jne .L3cf70
	jmp .L3d06f
.L3cfcf:
	call refresh_memory_table
	inc dword ptr [rip + memory_int_29860c]
	lea r15, [r14 + 16383]
	and r15, -16384
	add rbx, r14
	and rbx, -16384
	cmp r15, rbx
	jae .L3d065
	lea rsi, [rip + memory_data_2585d8]
	lea rdi, [rbp - 48]
	mov rdx, r15
	call lookup_region_in_table
	cmp qword ptr [rbp - 48], rbx
	jae .L3d065
	lea rdi, [rip + memory_data_2585d8]
	mov rsi, r15
	mov rdx, rbx
	xor ecx, ecx
	xor r8d, r8d
	call insert_region_into_table
	mov eax, dword ptr [rip + memory_int_298924]
	mov rcx, qword ptr [rip + memory_long_2986d0]
	lea edx, [rax + 1]
	mov dword ptr [rip + memory_int_298924], edx
	and eax, 127
	shl eax, 5
	lea rdx, [rip + memory_data_298930]
	mov qword ptr [rax + rdx], r15
	mov qword ptr [rax + rdx + 8], rbx
	mov dword ptr [rax + rdx + 16], 0
	mov byte ptr [rax + rdx + 20], 0
	mov qword ptr [rax + rdx + 24], rcx
.L3d065:
	mov dword ptr [rip + memory_int_298914], 0
.L3d06f:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size remove_region_from_table, . - remove_region_from_table
.endif

// Unsure: under a lock, checks whether an address lies in a known or executable region.
.ifndef FROM_C_is_address_in_heap_region
	.section .text.is_address_in_heap_region,"ax",@progbits
	.globl is_address_in_heap_region
	.type is_address_in_heap_region,@function
is_address_in_heap_region:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	mov r14d, esi
	mov rbx, rdi
	mov eax, 400000
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3d0a0:
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3d101
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3d101
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3d101
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3d101
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3d101
	pause
	add eax, -5
	jne .L3d0a0
	xor eax, eax
	jmp .L3d3d4
.L3d101:
	call refresh_memory_table
	lea rsi, [rip + memory_data_2585d8]
	lea rdi, [rbp - 48]
	mov rdx, rbx
	call lookup_region_in_table
	mov rax, qword ptr [rbp - 48]
	cmp rax, rbx
	ja .L3d162
	movzx ecx, r14b
	lea esi, [rcx + 1]
	mov edx, dword ptr [rbp - 32]
	test edx, esi
	je .L3d162
	mov rdi, rbx
	and rdi, -16384
	inc dword ptr [rip + memory_int_29860c]
	cmp rdi, rax
	cmovbe rdi, rax
	test cl, cl
	cmovne rdi, rax
	mov rsi, qword ptr [rbp - 40]
	and edx, -3
	call set_region_in_table
	mov cl, 1
	test r14b, r14b
	jne .L3d169
	jmp .L3d170
.L3d162:
	xor ecx, ecx
	test r14b, r14b
	je .L3d170
.L3d169:
	xor eax, eax
	jmp .L3d3ca
.L3d170:
	mov rax, qword ptr [rip + memory_long_2986d0]
	cmp qword ptr [rip + memory_long_298610], rbx
	ja .L3d1bb
	cmp qword ptr [rip + memory_long_298618], rbx
	jbe .L3d1bb
	mov rdx, qword ptr [rip + memory_long_298620]
	mov rsi, rax
	sub rsi, rdx
	cmp rsi, 1500
	jg .L3d1bb
	sub rdx, rax
	cmp rdx, 1500
	jg .L3d1bb
	lea rcx, [rip + memory_long_298610]
	mov qword ptr [rcx + 16], rax
	jmp .L3d3c8
.L3d1bb:
	cmp qword ptr [rip + memory_long_298628], rbx
	ja .L3d1ff
	cmp qword ptr [rip + memory_long_298630], rbx
	jbe .L3d1ff
	mov rdx, qword ptr [rip + memory_long_298638]
	mov rsi, rax
	sub rsi, rdx
	cmp rsi, 1500
	jg .L3d1ff
	sub rdx, rax
	cmp rdx, 1501
	jge .L3d1ff
	lea rcx, [rip + memory_long_298628]
	mov qword ptr [rcx + 16], rax
	jmp .L3d3c8
.L3d1ff:
	cmp qword ptr [rip + memory_long_298640], rbx
	ja .L3d243
	cmp qword ptr [rip + memory_long_298648], rbx
	jbe .L3d243
	mov rdx, qword ptr [rip + memory_long_298650]
	mov rsi, rax
	sub rsi, rdx
	cmp rsi, 1500
	jg .L3d243
	sub rdx, rax
	cmp rdx, 1501
	jge .L3d243
	lea rcx, [rip + memory_long_298640]
	mov qword ptr [rcx + 16], rax
	jmp .L3d3c8
.L3d243:
	cmp qword ptr [rip + memory_long_298658], rbx
	ja .L3d287
	cmp qword ptr [rip + memory_long_298660], rbx
	jbe .L3d287
	mov rdx, qword ptr [rip + memory_long_298668]
	mov rsi, rax
	sub rsi, rdx
	cmp rsi, 1500
	jg .L3d287
	sub rdx, rax
	cmp rdx, 1501
	jge .L3d287
	lea rcx, [rip + memory_long_298658]
	mov qword ptr [rcx + 16], rax
	jmp .L3d3c8
.L3d287:
	cmp qword ptr [rip + memory_long_298670], rbx
	ja .L3d2cb
	cmp qword ptr [rip + memory_long_298678], rbx
	jbe .L3d2cb
	mov rdx, qword ptr [rip + memory_long_298680]
	mov rsi, rax
	sub rsi, rdx
	cmp rsi, 1500
	jg .L3d2cb
	sub rdx, rax
	cmp rdx, 1501
	jge .L3d2cb
	lea rcx, [rip + memory_long_298670]
	mov qword ptr [rcx + 16], rax
	jmp .L3d3c8
.L3d2cb:
	cmp qword ptr [rip + memory_long_298688], rbx
	ja .L3d30f
	cmp qword ptr [rip + memory_long_298690], rbx
	jbe .L3d30f
	mov rdx, qword ptr [rip + memory_long_298698]
	mov rsi, rax
	sub rsi, rdx
	cmp rsi, 1500
	jg .L3d30f
	sub rdx, rax
	cmp rdx, 1501
	jge .L3d30f
	lea rcx, [rip + memory_long_298688]
	mov qword ptr [rcx + 16], rax
	jmp .L3d3c8
.L3d30f:
	cmp qword ptr [rip + memory_long_2986a0], rbx
	ja .L3d350
	cmp qword ptr [rip + memory_long_2986a8], rbx
	jbe .L3d350
	mov rdx, qword ptr [rip + memory_long_2986b0]
	mov rsi, rax
	sub rsi, rdx
	cmp rsi, 1500
	jg .L3d350
	sub rdx, rax
	cmp rdx, 1501
	jge .L3d350
	lea rcx, [rip + memory_long_2986a0]
	mov qword ptr [rcx + 16], rax
	jmp .L3d3c8
.L3d350:
	cmp qword ptr [rip + memory_long_2986b8], rbx
	ja .L3d391
	cmp qword ptr [rip + memory_long_2986c0], rbx
	jbe .L3d391
	mov rdx, qword ptr [rip + memory_long_2986c8]
	mov rsi, rax
	sub rsi, rdx
	cmp rsi, 1500
	jg .L3d391
	sub rdx, rax
	cmp rdx, 1501
	jge .L3d391
	lea rcx, [rip + memory_long_2986b8]
	mov qword ptr [rcx + 16], rax
	jmp .L3d3c8
.L3d391:
	test cl, cl
	je .L3d3dd
	mov rcx, qword ptr [rbp - 48]
.L3d399:
	mov rdx, qword ptr [rbp - 40]
	mov esi, dword ptr [rip + memory_int_2986d8]
	lea edi, [rsi + 1]
	mov dword ptr [rip + memory_int_2986d8], edi
	and esi, 7
	lea rsi, [rsi + 2*rsi]
	lea rdi, [rip + memory_long_298610]
	mov qword ptr [rdi + 8*rsi], rcx
	mov qword ptr [rdi + 8*rsi + 8], rdx
	mov qword ptr [rdi + 8*rsi + 16], rax
.L3d3c8:
	mov al, 1
.L3d3ca:
	mov dword ptr [rip + memory_int_298914], 0
.L3d3d4:
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
.L3d3dd:
	lea rsi, [rip + memory_data_2785e0]
	lea rdi, [rbp - 72]
	mov rdx, rbx
	call lookup_region_in_table
	movups xmm0, xmmword ptr [rbp - 72]
	movaps xmmword ptr [rbp - 48], xmm0
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 32], rax
	mov rcx, qword ptr [rbp - 48]
	cmp rcx, rbx
	ja .L3d169
	test byte ptr [rbp - 32], 1
	je .L3d169
	mov rax, qword ptr [rip + memory_long_2986d0]
	jmp .L3d399
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_address_in_heap_region, . - is_address_in_heap_region
.endif

// Allocates memory and records the returned block in the memory table.
.ifndef FROM_C_malloc
	.section .text.malloc,"ax",@progbits
	.globl malloc
	.type malloc,@function
malloc:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14, rdi
	call call_libc_memalign_slot
	mov rbx, rax
	test rax, rax
	je .L3d526
	cmp r14, 1
	adc r14, 0
	mov eax, 40000
	.byte 0x0f,0x1f,0x40,0x00
.L3d460:
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3d4bc
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3d4bc
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3d4bc
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3d4bc
	pause
	mov ecx, 1
	xchg dword ptr [rip + memory_int_298914], ecx
	test ecx, ecx
	je .L3d4bc
	pause
	add eax, -5
	jne .L3d460
	jmp .L3d526
.L3d4bc:
	call refresh_memory_table
	add r14, rbx
	lea rsi, [rip + memory_data_2585d8]
	lea rdi, [rbp - 40]
	mov rdx, rbx
	call lookup_region_in_table
	cmp qword ptr [rbp - 40], rbx
	ja .L3d4ec
	cmp qword ptr [rbp - 32], r14
	jb .L3d4ec
	mov eax, dword ptr [rbp - 24]
	not eax
	test al, 3
	je .L3d51c
.L3d4ec:
	inc dword ptr [rip + memory_int_29860c]
	mov rdi, rbx
	and rdi, -16384
	add r14, 16383
	and r14, -16384
	mov rsi, r14
	mov edx, 3
	mov ecx, 1
	call set_region_in_table
.L3d51c:
	mov dword ptr [rip + memory_int_298914], 0
.L3d526:
	mov rax, rbx
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size malloc, . - malloc
.endif

// Queries a region from the system and merges it into the table and history.
.ifndef FROM_C_query_and_cache_region
	.section .text.query_and_cache_region,"ax",@progbits
	.globl query_and_cache_region
	.type query_and_cache_region,@function
query_and_cache_region:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r14, rsi
	mov rbx, rdi
	lea rdi, [rbp - 48]
	call query_region_from_system
	inc dword ptr [rip + memory_int_298864]
	mov rax, qword ptr [rip + memory_long_2986d0]
	mov ecx, dword ptr [rip + memory_int_298910]
	lea edx, [rcx + 1]
	mov dword ptr [rip + memory_int_298910], edx
	mov edx, 3435973837
	imul rdx, rcx
	shr rdx, 36
	shl edx, 2
	lea edx, [rdx + 4*rdx]
	sub ecx, edx
	lea rdx, [rip + memory_data_298870]
	mov qword ptr [rdx + 8*rcx], rax
	mov r15, qword ptr [rbp - 48]
	cmp r15, -1
	je .L3d634
	and r14, -4096
	cmp r14, r15
	jae .L3d620
	lea rsi, [rip + memory_data_2585d8]
	lea rdi, [rbp - 72]
	mov rdx, r14
	call lookup_region_in_table
	cmp qword ptr [rbp - 72], r15
	jae .L3d620
	lea rdi, [rip + memory_data_2585d8]
	mov rsi, r14
	mov rdx, r15
	xor ecx, ecx
	xor r8d, r8d
	call insert_region_into_table
	mov eax, dword ptr [rip + memory_int_298924]
	mov rcx, qword ptr [rip + memory_long_2986d0]
	lea edx, [rax + 1]
	mov dword ptr [rip + memory_int_298924], edx
	and eax, 127
	shl eax, 5
	lea rdx, [rip + memory_data_298930]
	mov qword ptr [rax + rdx], r14
	mov qword ptr [rax + rdx + 8], r15
	mov dword ptr [rax + rdx + 16], 0
	mov byte ptr [rax + rdx + 20], 0
	mov qword ptr [rax + rdx + 24], rcx
.L3d620:
	mov rsi, qword ptr [rbp - 40]
	mov edx, dword ptr [rbp - 32]
	mov rdi, r15
	mov ecx, 1
	call set_region_in_table
.L3d634:
	mov rax, qword ptr [rbp - 32]
	mov qword ptr [rbx + 16], rax
	movups xmm0, xmmword ptr [rbp - 48]
	movups xmmword ptr [rbx], xmm0
	mov rax, rbx
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size query_and_cache_region, . - query_and_cache_region
.endif

// Calls the system region query and clears the output when it fails.
.ifndef FROM_C_query_virtual_region
	.section .text.query_virtual_region,"ax",@progbits
	.globl query_virtual_region
	.type query_virtual_region,@function
query_virtual_region:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	mov rbx, rdx
	mov r14, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 32], 0
	lea rdx, [rbp - 96]
	mov ecx, 72
	call query_memory_region_import
	test eax, eax
	je .L3d6a2
	xor eax, eax
	jmp .L3d6bd
.L3d6a2:
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	mov edx, dword ptr [rbp - 72]
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], rcx
	mov dword ptr [rbx + 16], edx
	cmp rcx, r14
	seta al
.L3d6bd:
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
	int3
	.size query_virtual_region, . - query_virtual_region
.endif

// Binary searches the region table for an address and returns its bounds and flags.
.ifndef FROM_C_lookup_region_in_table
	.section .text.lookup_region_in_table,"ax",@progbits
	.globl lookup_region_in_table
	.type lookup_region_in_table,@function
lookup_region_in_table:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov ecx, dword ptr [rsi + 131072]
	mov r8d, dword ptr [rsi + 131076]
	cmp r8d, -1
	jl .L3d75d
	cmp ecx, r8d
	jle .L3d71a
	mov edi, r8d
	inc edi
	je .L3d704
	mov r9, r8
	shl r9, 4
	cmp qword ptr [rsi + r9 + 8], rdx
	ja .L3d720
.L3d704:
	cmp ecx, edi
	je .L3d741
	mov r9d, edi
	shl r9, 4
	cmp qword ptr [rsi + r9 + 8], rdx
	ja .L3d7a2
.L3d71a:
	cmp r8d, -1
	je .L3d75d
.L3d720:
	cmp ecx, r8d
	jl .L3d75d
	test r8d, r8d
	je .L3d739
	lea edi, [r8 - 1]
	shl rdi, 4
	cmp qword ptr [rsi + rdi + 8], rdx
	ja .L3d75d
.L3d739:
	cmp ecx, r8d
	jne .L3d74c
	mov edi, r8d
.L3d741:
	mov dword ptr [rsi + 131076], edi
	jmp .L3d7ce
.L3d74c:
	mov r9, r8
	shl r9, 4
	mov edi, r8d
	cmp qword ptr [rsi + r9 + 8], rdx
	ja .L3d7a2
.L3d75d:
	xor edi, edi
	test ecx, ecx
	jle .L3d7a2
	mov r8d, ecx
	jmp .L3d77b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3d770:
	inc r9d
	mov edi, r9d
	cmp edi, r8d
	jge .L3d7a2
.L3d77b:
	lea r10d, [rdi + r8]
	mov r9d, r10d
	shr r9d, 31
	add r9d, r10d
	sar r9d
	movsxd r10, r9d
	shl r10, 4
	cmp qword ptr [rsi + r10 + 8], rdx
	jbe .L3d770
	mov r8d, r9d
	cmp edi, r8d
	jl .L3d77b
.L3d7a2:
	mov dword ptr [rsi + 131076], edi
	cmp edi, ecx
	jge .L3d7ce
	movsxd rdx, edi
	shl rdx, 4
	mov rcx, qword ptr [rsi + rdx]
	mov rsi, qword ptr [rsi + rdx + 8]
	mov rdx, rcx
	and rdx, -4096
	and ecx, 4095
	jmp .L3d7de
.L3d7ce:
	xor ecx, ecx
	mov rdx, -1
	mov rsi, -1
.L3d7de:
	mov qword ptr [rax], rdx
	mov qword ptr [rax + 8], rsi
	mov dword ptr [rax + 16], ecx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size lookup_region_in_table, . - lookup_region_in_table
.endif

// Inserts a range into the sorted region table, splitting and merging neighbours.
.ifndef FROM_C_insert_region_into_table
	.section .text.insert_region_into_table,"ax",@progbits
	.globl insert_region_into_table
	.type insert_region_into_table,@function
insert_region_into_table:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r9d, dword ptr [rdi + 131072]
	mov eax, dword ptr [rdi + 131076]
	cmp eax, -1
	jl .L3d87f
	cmp r9d, eax
	jle .L3d843
	mov ebx, eax
	inc ebx
	je .L3d82c
	mov r10, rax
	shl r10, 4
	cmp qword ptr [rdi + r10 + 8], rsi
	ja .L3d848
.L3d82c:
	cmp r9d, ebx
	je .L3d867
	mov r10d, ebx
	shl r10, 4
	cmp qword ptr [rdi + r10 + 8], rsi
	.byte 0x0f,0x87,0x7d,0x00,0x00,0x00
.L3d843:
	cmp eax, -1
	je .L3d87f
.L3d848:
	cmp r9d, eax
	jl .L3d87f
	test eax, eax
	je .L3d860
	lea r10d, [rax - 1]
	shl r10, 4
	cmp qword ptr [rdi + r10 + 8], rsi
	ja .L3d87f
.L3d860:
	cmp r9d, eax
	jne .L3d86f
	mov ebx, eax
.L3d867:
	mov r9d, ebx
	jmp .L3d90c
.L3d86f:
	mov r10, rax
	shl r10, 4
	mov ebx, eax
	cmp qword ptr [rdi + r10 + 8], rsi
	ja .L3d8c0
.L3d87f:
	xor ebx, ebx
	test r9d, r9d
	jle .L3d8c0
	mov eax, r9d
	jmp .L3d89a
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L3d890:
	inc r10d
	mov ebx, r10d
	cmp ebx, eax
	jge .L3d8c0
.L3d89a:
	lea r11d, [rbx + rax]
	mov r10d, r11d
	shr r10d, 31
	add r10d, r11d
	sar r10d
	movsxd r11, r10d
	shl r11, 4
	cmp qword ptr [rdi + r11 + 8], rsi
	jbe .L3d890
	mov eax, r10d
	cmp ebx, eax
	jl .L3d89a
.L3d8c0:
	cmp ebx, r9d
	jge .L3d90c
	movsxd r14, r9d
	mov eax, ebx
	movsxd r10, ebx
	mov r11, r10
	shl r11, 4
	lea r15, [rdi + r11]
	sub r10, r14
	xor r14d, r14d
	mov r12, -4096
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3d8f0:
	mov r13, qword ptr [r15]
	and r13, r12
	cmp r13, rdx
	jae .L3d916
	dec r14
	add r15, 16
	cmp r10, r14
	jne .L3d8f0
	mov r10d, r9d
	jmp .L3d91c
.L3d90c:
	xor eax, eax
	mov r10d, ebx
	xor r14d, r14d
	jmp .L3d94b
.L3d916:
	mov r10d, ebx
	sub r10d, r14d
.L3d91c:
	xor r14d, r14d
	cmp eax, r10d
	jge .L3d949
	mov r11, qword ptr [rdi + r11]
	mov r15, r11
	and r15, -4096
	mov al, 1
	cmp r15, rsi
	jae .L3d94b
	mov qword ptr [rbp - 96], r11
	mov qword ptr [rbp - 88], rsi
	mov r14d, 1
	jmp .L3d94b
.L3d949:
	xor eax, eax
.L3d94b:
	test r8b, r8b
	je .L3d96e
	and ecx, 4095
	or rcx, rsi
	lea esi, [r14 + 1]
	shl r14d, 4
	mov qword ptr [rbp + r14 - 96], rcx
	mov qword ptr [rbp + r14 - 88], rdx
	mov r14d, esi
.L3d96e:
	movsxd rsi, r10d
	test al, al
	je .L3d9a9
	lea rcx, [rsi - 1]
	shl rcx, 4
	mov rax, qword ptr [rdi + rcx + 8]
	cmp rax, rdx
	jbe .L3d9a9
	mov rcx, qword ptr [rdi + rcx]
	and ecx, 4095
	or rcx, rdx
	lea edx, [r14 + 1]
	shl r14d, 4
	mov qword ptr [rbp + r14 - 96], rcx
	mov qword ptr [rbp + r14 - 88], rax
	mov r14d, edx
.L3d9a9:
	mov r15d, ebx
	sub r15d, r10d
	lea eax, [r9 + r14]
	add eax, r15d
	cmp eax, 8192
	jg .L3da0a
	lea eax, [r14 + rbx]
	cdqe
	shl rax, 4
	add rax, rdi
	shl rsi, 4
	add rsi, rdi
	sub r9d, r10d
	movsxd rdx, r9d
	shl rdx, 4
	mov r12, rdi
	mov rdi, rax
	call memmove
	movsxd rdi, ebx
	shl rdi, 4
	add rdi, r12
	mov edx, r14d
	shl edx, 4
	lea rsi, [rbp - 96]
	call memcpy_import
	add r15d, r14d
	add dword ptr [r12 + 131072], r15d
.L3da0a:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size insert_region_into_table, . - insert_region_into_table
.endif

// Copies a block and returns success.
.ifndef FROM_C_copy_bytes_and_succeed
	.section .text.copy_bytes_and_succeed,"ax",@progbits
	.globl copy_bytes_and_succeed
	.type copy_bytes_and_succeed,@function
copy_bytes_and_succeed:
	mov rcx, rdx
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	.globl inside_44afe
inside_44afe:
	mov eax, 1
	ret
	.size copy_bytes_and_succeed, . - copy_bytes_and_succeed
.endif

// Rejects odd sizes before allocating from the reserved page area.
.ifndef FROM_C_allocate_near_game_if_small
	.section .text.allocate_near_game_if_small,"ax",@progbits
	.globl allocate_near_game_if_small
	.type allocate_near_game_if_small,@function
allocate_near_game_if_small:
	lea rcx, [rsi - 65537]
	xor eax, eax
	cmp rcx, -65536
	jb inside_5b72f
	mov rdx, qword ptr [rip + long_2d4a40]
	test rdx, rdx
	je inside_5b72f
	.size allocate_near_game_if_small, . - allocate_near_game_if_small
.endif

// Takes a run of free 4 KB pages out of a 16-page area.
.ifndef FROM_C_allocate_reserved_pages
	.section .text.allocate_reserved_pages,"ax",@progbits
	.globl allocate_reserved_pages
	.type allocate_reserved_pages,@function
allocate_reserved_pages:
	push rbp
	mov rbp, rsp
	add rsi, 4095
	shr rsi, 12
	mov r8d, 1
	sub r8d, esi
	xor eax, eax
	lea r9, [rip + memory_data_2d5250]
	xor ecx, ecx
	xor r10d, r10d
.L5b6a3:
	inc r10d
	cmp dword ptr [r9], 0
	cmovne r10d, eax
	cmp r10d, esi
	jae .L5b6c2
	dec rcx
	add r9, 4
	cmp rcx, -16
	jne .L5b6a3
	jmp .L5b72e
.L5b6c2:
	mov r8d, r8d
	sub r8, rcx
	mov eax, r8d
	shl rax, 12
	add rax, rdx
	add rax, 185024512
	test rdi, rdi
	je .L5b6fa
	mov rdx, rdi
	sub rdx, rax
	neg rdx
	sub rdi, rax
	cmovb rdi, rdx
	cmp rdi, 2147418112
	jbe .L5b6fa
	xor eax, eax
	jmp .L5b72e
.L5b6fa:
	mov rdx, rcx
	neg rdx
	cmp r8d, edx
	ja .L5b72e
	mov edx, 2
	sub edx, esi
	sub rdx, rcx
	mov ecx, r8d
	shl rcx, 2
	xor edi, edi
	lea r8, [rip + memory_data_2d5250]
.L5b71f:
	lea r9, [rcx + 4*rdi]
	mov dword ptr [r8 + r9], edx
	inc rdi
	cmp esi, edi
	jne .L5b71f
.L5b72e:
	pop rbp
	.globl inside_5b72f
inside_5b72f:
	ret
	.size allocate_reserved_pages, . - allocate_reserved_pages
.endif

// Frees a run of pages given its start address.
.ifndef FROM_C_free_reserved_pages
	.section .text.free_reserved_pages,"ax",@progbits
	.globl free_reserved_pages
	.type free_reserved_pages,@function
free_reserved_pages:
	mov rcx, qword ptr [rip + long_2d4a40]
	xor eax, eax
	test rcx, rcx
	je .L5b799
	sub rdi, rcx
	add rdi, -185024512
	mov rcx, rdi
	and rcx, -61441
	jne .L5b799
	mov rcx, rdi
	shr rcx, 12
	shr rdi, 10
	lea rdx, [rip + memory_data_2d5250]
	mov esi, dword ptr [rdi + rdx]
	lea eax, [rcx + 1]
	cmp esi, eax
	jne .L5b79a
	push rbp
	mov rbp, rsp
	add rdx, rdi
	inc rcx
.L5b77a:
	mov al, 1
	cmp dword ptr [rdx], esi
	jne .L5b798
	mov dword ptr [rdx], 0
	add rdx, 4
	mov rdi, rcx
	inc rdi
	cmp ecx, 16
	mov rcx, rdi
	jne .L5b77a
.L5b798:
	pop rbp
.L5b799:
	ret
.L5b79a:
	xor eax, eax
	ret
	.size free_reserved_pages, . - free_reserved_pages
.endif

// Tells whether an address range lies in allocated pages of the area.
.ifndef FROM_C_is_range_in_reserved_pages
	.section .text.is_range_in_reserved_pages,"ax",@progbits
	.globl is_range_in_reserved_pages
	.type is_range_in_reserved_pages,@function
is_range_in_reserved_pages:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rip + long_2d4a40]
	xor eax, eax
	test rcx, rcx
	je .L5b816
	sub rdi, rcx
	lea r8, [rdi - 185024512]
	cmp r8, 65535
	ja .L5b816
	mov ecx, 185090048
	sub rcx, rdi
	cmp rcx, rsi
	jb .L5b816
	mov rcx, r8
	shr rcx, 12
	xor edx, edx
	sub rsi, 1
	cmovae rdx, rsi
	add rdx, r8
	shr rdx, 12
	mov al, 1
	sub rdx, rcx
	jb .L5b816
	shl rcx, 2
	xor esi, esi
	lea rdi, [rip + memory_data_2d5250]
.L5b7fb:
	lea rax, [rcx + 4*rsi]
	mov r8d, dword ptr [rdi + rax]
	test r8d, r8d
	setne al
	cmp rdx, rsi
	je .L5b816
	inc rsi
	test r8d, r8d
	jne .L5b7fb
.L5b816:
	pop rbp
	ret
	.size is_range_in_reserved_pages, . - is_range_in_reserved_pages
.endif

// Swaps one pointer for another in copied memory that came from the game's data.
.ifndef FROM_C_replace_person_pointers_in_copy
	.section .text.replace_person_pointers_in_copy,"ax",@progbits
	.globl replace_person_pointers_in_copy
	.type replace_person_pointers_in_copy,@function
replace_person_pointers_in_copy:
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
	call get_game_heap_start
	mov r12, rax
	call get_game_class_marker
	mov qword ptr [rbp - 48], rax
	lea rax, [r12 - 1]
	cmp rax, r15
	jae .L5c0e4
	mov r13, qword ptr [rip + long_2d96b8]
	test r13, r13
	je .L5c0e4
	call get_game_heap_length
	add rax, r12
	cmp rax, r15
	jbe .L5c0e4
	neg r15d
	and r15d, 7
	lea rax, [r15 + 8]
	cmp rax, rbx
	ja .L5c0e4
	add r13, 180111184
	add r14, r15
.L5c0cb:
	mov rcx, qword ptr [r14]
	cmp rcx, qword ptr [rbp - 48]
	jne .L5c0d7
	mov qword ptr [r14], r13
.L5c0d7:
	add rax, 8
	add r14, 8
	cmp rax, rbx
	jbe .L5c0cb
.L5c0e4:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size replace_person_pointers_in_copy, . - replace_person_pointers_in_copy
.endif

// Copies the fault context off the spare signal stack and fixes its pointers.
.ifndef FROM_C_move_fault_context_off_stack
	.section .text.move_fault_context_off_stack,"ax",@progbits
	.globl move_fault_context_off_stack
	.type move_fault_context_off_stack,@function
move_fault_context_off_stack:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov r13d, 16
	lea r12, [rip + memory_block_31ccf0]
.L64a9e:
	mov r15, qword ptr [r13 + r12 - 8]
	mov r14, qword ptr [r13 + r12]
	mov rax, rbx
	sub rax, r15
	cmp rax, r14
	jb .L64ace
	add r13, 24
	cmp r13, 112
	jne .L64a9e
	mov qword ptr [rbx + 24], 0
	mov byte ptr [rbx + 32], 0
	jmp .L64b7c
.L64ace:
	mov qword ptr [rbx + 24], 0
	mov byte ptr [rbx + 32], 0
	cmp dword ptr [rip + int_31cca0], 0
	je .L64b7c
	mov byte ptr [rip + memory_byte_31cce8], 1
	mov rax, qword ptr [rbx + 16]
	mov ecx, dword ptr [rip + memory_int_31cc70]
	mov rcx, qword ptr [rax + rcx]
	mov rax, rcx
	sub rax, r15
	cmp rax, r14
	jb .L64b7c
	mov rax, qword ptr [rbx + 8]
	mov rax, qword ptr [rax + 24]
	mov qword ptr [rbp - 48], rax
	mov rdi, rcx
	mov qword ptr [rbp - 56], rcx
	call find_mod_stack_top
	test rax, rax
	je .L64b51
	mov rdi, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	call find_mod_stack_top
	cmp rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	jne .L64b8e
	mov rdi, qword ptr [rbp - 48]
	call skip_stack_guard_start
	mov rcx, qword ptr [rbp - 56]
	cmp rax, qword ptr [rbp - 48]
	setne al
	jmp .L64b6b
.L64b51:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	sub rax, rcx
	add rax, 49152
	cmp rax, 65536
	setb al
.L64b6b:
	cmp byte ptr [rip + memory_byte_31cce4], 0
	je .L64b8e
	test al, al
	je .L64b8e
	mov byte ptr [rbx + 32], 1
.L64b7c:
	mov rax, rbx
.L64b7f:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L64b8e:
	sub r15, rbx
	add r15, r14
	sub rcx, r15
	add rcx, -128
	and rcx, -64
	mov qword ptr [rbx + 24], r15
	mov r14, rcx
	mov rdi, rcx
	mov rsi, rbx
	mov rdx, r15
	call memcpy_import
	mov rax, r14
	mov rdx, qword ptr [rbx + 8]
	mov rdi, qword ptr [r13 + r12 - 8]
	mov rcx, qword ptr [r13 + r12]
	mov rsi, rdx
	sub rsi, rdi
	cmp rsi, rcx
	jae .L64bdd
	mov rsi, rax
	sub rsi, rbx
	add rsi, rdx
	mov qword ptr [rax + 8], rsi
.L64bdd:
	mov rdx, qword ptr [rbx + 16]
	mov rsi, rdx
	sub rsi, rdi
	cmp rsi, rcx
	jae .L64b7f
	mov rcx, rax
	sub rcx, rbx
	add rcx, rdx
	mov qword ptr [rax + 16], rcx
	jmp .L64b7f
	.size move_fault_context_off_stack, . - move_fault_context_off_stack
.endif

// Finds the register layout once and redirects a faulting thread to its handler.
.ifndef FROM_C_handle_memory_fault_signal
	.section .text.handle_memory_fault_signal,"ax",@progbits
	.globl handle_memory_fault_signal
	.type handle_memory_fault_signal,@function
handle_memory_fault_signal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	mov r12, qword ptr [rdi + 8]
	mov rbx, qword ptr [rdi + 16]
	mov eax, dword ptr [rip + int_35ce10]
	cmp eax, 1
	je .L64cff
	mov r15d, dword ptr [rdi]
	mov r14b, byte ptr [rdi + 32]
	cmp eax, 3
	je .L64c5e
	cmp eax, 2
	je .L64d30
	movzx ecx, r14b
	mov edi, r15d
	mov rsi, r12
	mov rdx, rbx
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp call_previous_signal_handler
.L64c5e:
	lea rax, [rbp - 304]
	xor ecx, ecx
	lea r13, [rip + data_31cc60]
.L64c6e:
	mov edx, dword ptr [rcx + r13]
	mov esi, dword ptr [rcx + r13 + 68]
	mov rdx, qword ptr [rbx + rdx]
	mov qword ptr [rbp + 2*rcx - 448], rdx
	movups xmm0, xmmword ptr [rbx + rsi]
	movups xmmword ptr [rax + 4*rcx], xmm0
	add rcx, 4
	cmp rcx, 64
	jne .L64c6e
	mov qword ptr [rbp - 48], r12
	mov ecx, dword ptr [rip + int_31cca0]
	mov rax, qword ptr [rbx + rcx]
	mov qword ptr [rbp - 320], rax
	mov rdx, qword ptr [rbx + rcx + 16]
	mov qword ptr [rbp - 312], rdx
	cmp r15d, 5
	jne .L64cc6
	dec rax
	mov qword ptr [rbp - 320], rax
.L64cc6:
	rdtsc
	mov r12, rax
	shl rdx, 32
	mov edi, 3221225725
	test r14b, r14b
	je .L64e8a
.L64cdd:
	mov rax, qword ptr [rbx + rcx - 8]
	or r12, rdx
	cmp byte ptr [rip + memory_byte_31cce4], 0
	je .L64ea8
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rcx + 24]
	jmp .L64eaa
.L64cff:
	lea rdi, [rbp - 448]
	xor r14d, r14d
	mov edx, 136
	xor esi, esi
	call memset
	lea rax, [rip + inside_44bc8]
.L64d1c:
	cmp qword ptr [rbx + r14 + 8], rax
	je .L64d47
	add r14, 8
	cmp r14, 2039
	jbe .L64d1c
.L64d30:
	mov rbp, qword ptr [rip + memory_long_35ce20]
	mov rax, qword ptr [rip + memory_long_35ce28]
	mov rsp, qword ptr [rip + memory_long_35ce30]
	jmp rax
.L64d47:
	lea rax, [r14 + 8]
	mov dword ptr [rbp - 384], eax
	mov r15, qword ptr [r14 + rbx + 32]
	cmp r15, qword ptr [rip + memory_long_35ce48]
	jne .L64d30
	add r14, 32
	xor eax, eax
	lea rcx, [rip + memory_data_35cfe0]
.L64d6c:
	cmp rax, 4
	jne .L64d77
	mov edx, r14d
	jmp .L64d98
.L64d77:
	mov rsi, qword ptr [rcx + 8*rax]
	mov edx, 8
.L64d80:
	cmp qword ptr [rbx + rdx], rsi
	je .L64d98
	lea rdi, [rdx + 8]
	cmp rdx, 2039
	mov rdx, rdi
	jbe .L64d80
	xor edx, edx
.L64d98:
	mov dword ptr [rbp + 4*rax - 448], edx
	mov rsi, rax
	shl rsi, 4
	mov r8, qword ptr [rsi + rcx + 144]
	xor edi, edi
.L64db0:
	cmp qword ptr [rbx + rdi + 8], r8
	je .L64dc9
	add rdi, 8
	cmp rdi, 2039
	jbe .L64db0
	jmp .L64d30
.L64dc9:
	lea r8d, [rdi + 8]
	mov dword ptr [rbp + 4*rax - 380], r8d
	test edx, edx
	je .L64d30
	mov rdx, qword ptr [rbx + rdi + 16]
	cmp rdx, qword ptr [rsi + rcx + 152]
	jne .L64d30
	inc rax
	cmp rax, 16
	jne .L64d6c
	cmp qword ptr [r12 + 24], 16
	lea rsi, [rbp - 448]
	sete byte ptr [rsi + 132]
	lea r14, [rip + data_31cc60]
	mov edx, 136
	mov rdi, r14
	call memcpy_import
	mov dword ptr [rip + int_35ce10], 2
	mov qword ptr [rip + memory_long_35ce70], r15
	lea rax, [rip + inside_44bd1]
	mov qword ptr [rip + memory_long_35ced0], rax
	xor eax, eax
	lea rcx, [rip + memory_data_35ce50]
.L64e4d:
	mov edx, dword ptr [r14]
	mov rsi, qword ptr [rax + rcx]
	mov qword ptr [rbx + rdx], rsi
	mov edx, dword ptr [r14 + 68]
	movups xmm0, xmmword ptr [rcx + 2*rax + 144]
	movups xmmword ptr [rbx + rdx], xmm0
	add rax, 8
	add r14, 4
	cmp rax, 128
	jne .L64e4d
	mov eax, dword ptr [rip + int_31cca0]
	mov rcx, qword ptr [rip + memory_long_35ced0]
	jmp .L64f21
.L64e8a:
	cmp r15d, 4
	je .L64f4c
	cmp r15d, 8
	jne .L64f56
	mov edi, 3221225620
	jmp .L64cdd
.L64ea8:
	xor esi, esi
.L64eaa:
	and eax, 2
	shr eax
	lea rcx, [rbp - 448]
	mov edx, eax
	call handle_mod_crash
	mov ecx, eax
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, r12
	add qword ptr [rip + block_226880], rdx
	inc dword ptr [rip + data_226888]
	add qword ptr [rip + memory_long_299950], rdx
	test cl, cl
	je .L64f27
	mov eax, 18
.L64ee8:
	mov ecx, dword ptr [r13 + 2*rax - 36]
	mov rdx, qword ptr [rbp + 4*rax - 520]
	mov qword ptr [rbx + rcx], rdx
	mov ecx, dword ptr [r13 + 2*rax + 32]
	movups xmm0, xmmword ptr [rbp + 8*rax - 448]
	movups xmmword ptr [rbx + rcx], xmm0
	add rax, 2
	cmp rax, 50
	jne .L64ee8
	mov eax, dword ptr [rip + int_31cca0]
	mov rcx, qword ptr [rbp - 320]
.L64f21:
	mov qword ptr [rbx + rax], rcx
	jmp .L64f3a
.L64f27:
	movzx ecx, r14b
	mov edi, r15d
	mov rsi, qword ptr [rbp - 48]
	mov rdx, rbx
	call call_previous_signal_handler
.L64f3a:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L64f4c:
	mov edi, 3221225501
	jmp .L64cdd
.L64f56:
	cmp r15d, 5
	mov eax, 2147483651
	mov edi, 3221225477
	cmove edi, eax
	jmp .L64cdd
	.size handle_memory_fault_signal, . - handle_memory_fault_signal
.endif

// Continues the saved context if one was prepared.
.ifndef FROM_C_resume_faulted_thread
	.section .text.resume_faulted_thread,"ax",@progbits
	.globl resume_faulted_thread
	.type resume_faulted_thread,@function
resume_faulted_thread:
	push rbp
	mov rbp, rsp
	mov rdx, qword ptr [rdi + 24]
	test rdx, rdx
	je .L64f88
	mov rax, rdi
	mov rdi, rsi
	mov rsi, rax
	pop rbp
	jmp memcpy_import
.L64f88:
	pop rbp
	ret
	.size resume_faulted_thread, . - resume_faulted_thread
.endif

// Gives the current thread one of four spare stacks for fault signals.
.ifndef FROM_C_give_thread_signal_stack
	.section .text.give_thread_signal_stack,"ax",@progbits
	.globl give_thread_signal_stack
	.type give_thread_signal_stack,@function
give_thread_signal_stack:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	xor r14d, r14d
	call get_thread_block_pointer
	lea rbx, [rip + memory_block_31ccf0]
.L64fa6:
	cmp qword ptr [r14 + rbx], rax
	je .L65084
	add r14, 24
	cmp r14, 96
	jne .L64fa6
	cmp qword ptr [rip + memory_long_31cd50], 0
	je .L65084
	cmp dword ptr [rip + memory_int_31cd58], 4
	je .L65084
	mov ecx, 1
	lock
	xadd dword ptr [rip + memory_int_31cd58], ecx
	cmp ecx, 4
	jl .L64ff6
	mov dword ptr [rip + memory_int_31cd58], 4
	jmp .L65084
.L64ff6:
	movsxd r15, ecx
	lea r14, [r15 + 2*r15]
	mov qword ptr [rbx + 8*r14], rax
	xorps xmm0, xmm0
	lea rsi, [rbp - 80]
	movaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 0
	xor edi, edi
	call qword ptr [rip + memory_long_31cd50]
	test eax, eax
	jne .L65084
	shl r15, 16
	lea rax, [rip + memory_data_31cd60]
	add rax, r15
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 40], 65536
	mov dword ptr [rbp - 32], 0
	test byte ptr [rbp - 64], 4
	jne .L65062
	cmp qword ptr [rbp - 72], 49152
	jb .L65062
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 32], rax
	movaps xmm0, xmmword ptr [rbp - 80]
	movaps xmmword ptr [rbp - 48], xmm0
	jmp .L65072
.L65062:
	lea rdi, [rbp - 48]
	xor esi, esi
	call qword ptr [rip + memory_long_31cd50]
	test eax, eax
	jne .L65084
.L65072:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 8*r14 + 8], rax
	mov rax, qword ptr [rbp - 40]
	mov qword ptr [rbx + 8*r14 + 16], rax
.L65084:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size give_thread_signal_stack, . - give_thread_signal_stack
.endif

// True if the current stack lies inside a spare signal stack.
.ifndef FROM_C_is_running_on_signal_stack
	.section .text.is_running_on_signal_stack,"ax",@progbits
	.globl is_running_on_signal_stack
	.type is_running_on_signal_stack,@function
is_running_on_signal_stack:
	push rbp
	mov rbp, rsp
	mov ecx, 16
	lea rax, [rip + memory_block_31ccf0]
	lea rdx, [rbp - 1]
.L650a3:
	mov rsi, rdx
	sub rsi, qword ptr [rcx + rax - 8]
	mov rdi, qword ptr [rcx + rax]
	cmp rsi, rdi
	jb .L650c1
	lea r8, [rcx + 24]
	cmp rcx, 88
	mov rcx, r8
	jne .L650a3
.L650c1:
	cmp rsi, rdi
	setb al
	pop rbp
	ret
	.size is_running_on_signal_stack, . - is_running_on_signal_stack
.endif

// Installs handlers for memory faults and tests that they work.
.ifndef FROM_C_install_memory_fault_handlers
	.section .text.install_memory_fault_handlers,"ax",@progbits
	.globl install_memory_fault_handlers
	.type install_memory_fault_handlers,@function
install_memory_fault_handlers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	test rdi, rdi
	je .L6513e
	mov r14, rsi
	mov rbx, rdi
	mov qword ptr [rip + memory_long_35cd60], rdi
	movups xmm0, xmmword ptr [rip + memory_block_1ea6c0]
	lea rsi, [rbp - 112]
	movaps xmmword ptr [rsi + 16], xmm0
	movups xmm0, xmmword ptr [rip + memory_block_1ea6b0]
	movaps xmmword ptr [rsi], xmm0
	movups xmm0, xmmword ptr [rip + memory_block_1ea6e0]
	movaps xmmword ptr [rbp - 64], xmm0
	movups xmm0, xmmword ptr [rip + memory_block_1ea6d0]
	movaps xmmword ptr [rbp - 80], xmm0
	lea r13, [rip + memory_data_35cd70]
	mov edi, 4
	mov rdx, r13
	call rbx
	test eax, eax
	je .L65154
	mov r12b, 1
	xor r14d, r14d
	jmp .L65235
.L6513e:
	lea rdi, [rip + aNoSigactionAMe]
	xor r15d, r15d
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L652b2
.L65154:
	mov qword ptr [rbp - 48], r14
	lea r12, [rip + memory_data_35cd90]
	xor r14d, r14d
	lea r15, [rip + memory_data_19e480]
	lea r13, [rbp - 112]
.L6516d:
	cmp r14, 3
	je .L651a3
	mov edi, dword ptr [r15 + 4*r14 + 4]
	mov rsi, r13
	mov rdx, r12
	call rbx
	add r12, 32
	inc r14
	test eax, eax
	je .L6516d
	lea rax, [r14 - 1]
	cmp rax, 3
	setb r12b
	lea r13, [rip + memory_data_35cd70]
	jmp .L65235
.L651a3:
	setb r12b
	mov r14d, 4
	call test_fault_register_access
	test al, al
	lea r13, [rip + memory_data_35cd70]
	je .L65235
	lea rsi, [rip + data_31cc60]
	lea rdi, [rbp - 248]
	mov edx, 136
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rip + memory_long_31cd50], rax
	call give_thread_signal_stack
	cmp qword ptr [rip + memory_block_31cd00], 0
	je .L652c7
	xor r12d, r12d
	lea r14, [rbp - 80]
.L651fa:
	mov edi, dword ptr [r12 + r15]
	mov rsi, r14
	xor edx, edx
	call rbx
	add r12, 4
	cmp r12, 16
	jne .L651fa
	call test_fault_register_access
	test al, al
	je .L652c7
	test byte ptr [rip + memory_byte_31cce8], 1
	je .L652c7
	lea r15, [rip + aAlsoWhenTheSta]
	jmp .L6532c
.L65235:
	cmp dword ptr [rip + int_35ce10], 1
	lea rax, [rip + aTheRegistersAr]
	lea rcx, [rip + aTheWayBackDoes]
	cmove rcx, rax
	lea rsi, [rip + aTheHandlersAre]
	test r12b, r12b
	cmove rsi, rcx
	lea rdi, [rip + aMemoryFaultsSL]
	xor r15d, r15d
	xor eax, eax
	call write_log_line_cc1cc
	mov dword ptr [rip + int_35ce10], 0
	test r14d, r14d
	jle .L652b2
	mov eax, r14d
	lea r12, [rax + 1]
	shl rax, 5
	lea r14, [rax + r13]
	add r14, -32
	lea r13, [rip + memory_data_19e480]
.L65296:
	mov edi, dword ptr [r13 + 4*r12 - 8]
	xor r15d, r15d
	mov rsi, r14
	xor edx, edx
	call rbx
	dec r12
	add r14, -32
	cmp r12, 1
	ja .L65296
.L652b2:
	mov eax, r15d
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L652c7:
	xor r12d, r12d
	lea r14, [rbp - 112]
.L652ce:
	mov edi, dword ptr [r12 + r15]
	mov rsi, r14
	xor edx, edx
	call rbx
	add r12, 4
	cmp r12, 16
	jne .L652ce
	mov qword ptr [rip + memory_long_31cd50], 0
	mov dword ptr [rip + memory_int_31cd58], 0
	xorps xmm0, xmm0
	movaps xmmword ptr [rip + memory_block_31ccf0], xmm0
	movaps xmmword ptr [rip + memory_block_31cd00], xmm0
	movaps xmmword ptr [rip + memory_block_31cd10], xmm0
	movaps xmmword ptr [rip + memory_block_31cd20], xmm0
	movaps xmmword ptr [rip + memory_block_31cd30], xmm0
	movaps xmmword ptr [rip + memory_block_31cd40], xmm0
	lea r15, [rip + aAUsedUpStackCl]
.L6532c:
	lea rdi, [rip + data_31cc60]
	lea rsi, [rbp - 248]
	mov edx, 136
	call memcpy_import
	mov dword ptr [rip + int_35ce10], 3
	lea rdi, [rip + copy_bytes_and_succeed]
	call set_memory_loader_context
	lea rdx, [rip + memory_data_35cdf0]
	mov edi, 5
	mov rsi, r14
	call rbx
	mov esi, dword ptr [rip + int_31cca0]
	mov edx, dword ptr [rip + memory_int_31cca4]
	cmp byte ptr [rip + memory_byte_31cce4], 0
	lea rax, [rip + aNoAddress]
	lea rcx, [rip + data_15b0c2]
	cmove rcx, rax
	lea rdi, [rip + aMemoryFaultsHa]
	mov r8, r15
	xor eax, eax
	call write_log_line_cc1cc
	mov r15b, 1
	jmp .L652b2
	.size install_memory_fault_handlers, . - install_memory_fault_handlers
.endif

// Fills registers with patterns and checks what the handler reads and writes.
.ifndef FROM_C_test_fault_register_access
	.section .text.test_fault_register_access,"ax",@progbits
	.globl test_fault_register_access
	.type test_fault_register_access,@function
test_fault_register_access:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 808
	movabs rbx, 6219648801544798464
	lea rdi, [rbp - 848]
	xor r14d, r14d
	mov edx, 400
	xor esi, esi
	call memset
	lea rax, [rbp - 696]
.L653e4:
	lea rcx, [r14 + rbx]
	lea rdx, [r14 + rbx]
	add rdx, -256
	mov qword ptr [rbp + 8*r14 - 848], rdx
	lea rdx, [r14 + rbx]
	add rdx, 256
	mov qword ptr [rax - 8], rcx
	mov qword ptr [rax], rdx
	inc r14
	add rax, 16
	cmp r14, 16
	jne .L653e4
	movabs rbx, 6219667566543241472
	lea rdi, [rip + memory_data_35cfe0]
	lea rsi, [rbp - 848]
	mov edx, 400
	call memcpy_import
	lea rdi, [rbp - 448]
	xor r14d, r14d
	mov edx, 400
	xor esi, esi
	call memset
	lea rax, [rbp - 296]
.L65459:
	lea rcx, [r14 + rbx]
	lea rdx, [r14 + rbx]
	add rdx, -256
	mov qword ptr [rbp + 8*r14 - 448], rdx
	lea rdx, [r14 + rbx]
	add rdx, 256
	mov qword ptr [rax - 8], rcx
	mov qword ptr [rax], rdx
	inc r14
	add rax, 16
	cmp r14, 16
	jne .L65459
	lea rdi, [rip + memory_data_35ce50]
	lea rsi, [rbp - 448]
	mov edx, 400
	call memcpy_import
	mov dword ptr [rip + int_35ce10], 1
	mov qword ptr [rip + memory_long_35ce20], rbp
	mov qword ptr [rip + memory_long_35ce30], rsp
	lea rax, [rip + inside_654d1]
	mov qword ptr [rip + memory_long_35ce28], rax
	xor eax, eax
	jmp .L654d6
	.globl inside_654d1
inside_654d1:
	mov eax, 1
.L654d6:
	test eax, eax
	jne .L6555f
	lea rdi, [rip + memory_data_35cfe0]
	lea rbx, [rip + memory_data_35d180]
	lea rdx, [rip + memory_long_35ce48]
	mov rsi, rbx
	call save_full_cpu_context
	cmp dword ptr [rip + int_35ce10], 2
	jne .L6555f
	xor ecx, ecx
	xor edx, edx
	xor esi, esi
	xor eax, eax
	lea r8, [rip + memory_data_35ce50]
.L65513:
	cmp rdx, 64
	je .L65523
	mov rdi, qword ptr [rcx + rbx]
	cmp rdi, qword ptr [rcx + r8]
	jne .L65561
.L65523:
	movdqu xmm0, xmmword ptr [rdx + rbx + 144]
	movdqu xmm1, xmmword ptr [rdx + r8 + 144]
	pxor xmm1, xmm0
	ptest xmm1, xmm1
	jne .L65561
	cmp rsi, 15
	lea rsi, [rsi + 1]
	setae al
	add rdx, 16
	add rcx, 8
	cmp rdx, 256
	jne .L65513
	jmp .L65561
.L6555f:
	xor eax, eax
.L65561:
	and al, 1
	add rsp, 808
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size test_fault_register_access, . - test_fault_register_access
.endif

// Passes a signal on to the handler that was there before.
.ifndef FROM_C_call_previous_signal_handler
	.section .text.call_previous_signal_handler,"ax",@progbits
	.globl call_previous_signal_handler
	.type call_previous_signal_handler,@function
call_previous_signal_handler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdx
	mov r12, rsi
	mov ebx, edi
	lea r14, [rip + memory_data_35cd50]
	lea rax, [rip + memory_data_19e480]
.L65599:
	add r14, 32
	lea rdx, [rax + 4]
	cmp dword ptr [rax], ebx
	mov rax, rdx
	jne .L65599
	cmp qword ptr [r14], 2
	jb .L655e1
	mov r13b, byte ptr [r14 + 8]
	xor eax, eax
	test r13b, 64
	sete al
	movzx r8d, cl
	mov edi, ebx
	mov rsi, r12
	mov rdx, r15
	mov ecx, eax
	call start_crash_report_check
	test r13b, 64
	je .L655f7
	mov rax, qword ptr [r14]
	mov edi, ebx
	mov rsi, r12
	mov rdx, r15
	jmp .L65605
.L655e1:
	movzx r8d, cl
	mov edi, ebx
	mov rsi, r12
	mov rdx, r15
	mov ecx, 1
	call start_crash_report_check
.L655f7:
	mov rax, qword ptr [rip + memory_long_35cd60]
	mov edi, ebx
	mov rsi, r14
	xor edx, edx
.L65605:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
	.size call_previous_signal_handler, . - call_previous_signal_handler
.endif

// Signal entry that relocates the context and then resumes it.
.ifndef FROM_C_receive_fault_signal
	.section .text.receive_fault_signal,"ax",@progbits
	.globl receive_fault_signal
	.type receive_fault_signal,@function
receive_fault_signal:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov qword ptr [rsp], rdi
	mov qword ptr [rsp + 8], rsi
	mov qword ptr [rsp + 16], rdx
	mov rbx, rsp
	mov rdi, rsp
	call move_fault_context_off_stack
	mov rsp, rax
	mov rdi, rax
	call handle_memory_fault_signal
	mov rdi, rsp
	mov rsi, rbx
	call resume_faulted_thread
	mov rsp, rbx
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size receive_fault_signal, . - receive_fault_signal
.endif

// Stores a function pointer for later use.
.ifndef FROM_C_set_fault_stack_callback
	.section .text.set_fault_stack_callback,"ax",@progbits
	.globl set_fault_stack_callback
	.type set_fault_stack_callback,@function
set_fault_stack_callback:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + memory_long_35d310], rdi
	pop rbp
	ret
	.size set_fault_stack_callback, . - set_fault_stack_callback
.endif

// Gets a mod stack with a closed page below it, reusing free ones.
.ifndef FROM_C_allocate_guarded_mod_stack
	.section .text.allocate_guarded_mod_stack,"ax",@progbits
	.globl allocate_guarded_mod_stack
	.type allocate_guarded_mod_stack,@function
allocate_guarded_mod_stack:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rdi
	mov rax, qword ptr [rip + memory_long_35d318]
.L65e2f:
	test rax, rax
	je .L65e55
	cmp byte ptr [rax + 16], 0
	jne .L65e4f
	mov rcx, qword ptr [rax + 8]
	cmp rcx, r15
	jb .L65e4f
	shr rcx
	cmp rcx, r15
	jbe .L65ef2
.L65e4f:
	mov rax, qword ptr [rax + 24]
	jmp .L65e2f
.L65e55:
	mov edi, 1
	mov esi, 32
	call calloc
	mov rbx, rax
	test rax, rax
	je .L65ee5
	lea rdi, [r15 + 16384]
	call malloc
	test rax, rax
	je .L65ee5
	mov r14, rax
	add r14, 16383
	and r14, -16384
	mov qword ptr [rbx], r14
	mov qword ptr [rbx + 8], r15
	mov byte ptr [rbx + 16], 1
	mov rax, qword ptr [rip + memory_long_35d310]
	test rax, rax
	je .L65efb
	mov esi, 16384
	mov rdi, r14
	xor edx, edx
	call rax
	test eax, eax
	jne .L65f00
	mov esi, 16384
	mov rdi, r14
	call remove_region_from_table
	mov r15b, 1
	cmp byte ptr [rip + memory_byte_35d320], 0
	jne .L65f28
	mov byte ptr [rip + memory_byte_35d320], 1
	lea rdi, [rip + aAClosedPageLie]
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L65f28
.L65ee5:
	mov rdi, rbx
	call free
	xor r14d, r14d
	jmp .L65f3e
.L65ef2:
	mov byte ptr [rax + 16], 1
	mov r14, qword ptr [rax]
	jmp .L65f3e
.L65efb:
	mov eax, 4294967295
.L65f00:
	cmp byte ptr [rip + memory_byte_35d320], 0
	je .L65f0e
	xor r15d, r15d
	jmp .L65f28
.L65f0e:
	mov byte ptr [rip + memory_byte_35d320], 1
	lea rdi, [rip + aNoPageCanBeClo]
	xor r15d, r15d
	mov esi, eax
	xor eax, eax
	call write_log_line_cc1cc
.L65f28:
	mov byte ptr [rbx + 17], r15b
	mov rax, qword ptr [rip + memory_long_35d318]
	mov qword ptr [rbx + 24], rax
	mov qword ptr [rip + memory_long_35d318], rbx
.L65f3e:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size allocate_guarded_mod_stack, . - allocate_guarded_mod_stack
.endif

// Returns when no stacks exist, else frees the matching one.
.ifndef FROM_C_release_mod_stack_start
	.section .text.release_mod_stack_start,"ax",@progbits
	.globl release_mod_stack_start
	.type release_mod_stack_start,@function
release_mod_stack_start:
	mov rax, qword ptr [rip + memory_long_35d318]
	test rax, rax
	.byte 0x74,0x17
	.size release_mod_stack_start, . - release_mod_stack_start
.endif

// Marks the stack with this address as unused.
.ifndef FROM_C_mark_mod_stack_free
	.section .text.mark_mod_stack_free,"ax",@progbits
	.globl mark_mod_stack_free
	.type mark_mod_stack_free,@function
mark_mod_stack_free:
	push rbp
	mov rbp, rsp
.L65f5c:
	cmp qword ptr [rax], rdi
	jne .L65f65
	mov byte ptr [rax + 16], 0
.L65f65:
	mov rax, qword ptr [rax + 24]
	test rax, rax
	jne .L65f5c
	pop rbp
	.globl inside_65f6f
inside_65f6f:
	ret
	.size mark_mod_stack_free, . - mark_mod_stack_free
.endif

// Returns the top of the mod stack that holds an address.
.ifndef FROM_C_find_mod_stack_top
	.section .text.find_mod_stack_top,"ax",@progbits
	.globl find_mod_stack_top
	.type find_mod_stack_top,@function
find_mod_stack_top:
	mov rcx, qword ptr [rip + memory_long_35d318]
	test rcx, rcx
	je .L65f9f
	push rbp
	mov rbp, rsp
	xor eax, eax
.L65f82:
	mov rdx, qword ptr [rcx]
	mov rsi, qword ptr [rcx + 8]
	mov r8, rdi
	sub r8, rdx
	cmp r8, rsi
	jb .L65fa2
	mov rcx, qword ptr [rcx + 24]
	test rcx, rcx
	jne .L65f82
	jmp .L65fa8
.L65f9f:
	xor eax, eax
	ret
.L65fa2:
	add rsi, rdx
	mov rax, rsi
.L65fa8:
	pop rbp
	ret
	.size find_mod_stack_top, . - find_mod_stack_top
.endif

// Returns when no stacks exist, else skips the guard page.
.ifndef FROM_C_skip_stack_guard_start
	.section .text.skip_stack_guard_start,"ax",@progbits
	.globl skip_stack_guard_start
	.type skip_stack_guard_start,@function
skip_stack_guard_start:
	mov rax, rdi
	mov rdx, qword ptr [rip + memory_long_35d318]
	test rdx, rdx
	.byte 0x74,0x20
	.size skip_stack_guard_start, . - skip_stack_guard_start
.endif

// Moves an address above the guard page of its mod stack.
.ifndef FROM_C_raise_address_above_guard
	.section .text.raise_address_above_guard,"ax",@progbits
	.globl raise_address_above_guard
	.type raise_address_above_guard,@function
raise_address_above_guard:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
.L65fbf:
	mov rsi, qword ptr [rdx]
	mov rdi, rax
	sub rdi, rsi
	cmp rdi, qword ptr [rdx + 8]
	jb .L65fdd
	mov rdx, qword ptr [rdx + 24]
	test rdx, rdx
	jne .L65fbf
	jmp .L65fee
	.globl inside_65fd9
inside_65fd9:
	xor ecx, ecx
	jmp .L65fef
.L65fdd:
	add rsi, 16384
	xor ecx, ecx
	cmp byte ptr [rdx + 17], 0
	cmovne rcx, rsi
.L65fee:
	pop rbp
.L65fef:
	cmp rcx, rax
	cmova rax, rcx
	ret
	int3
	.size raise_address_above_guard, . - raise_address_above_guard
.endif

// Unsure: returns a value behind a stored address used as a memory range start.
.ifndef FROM_C_get_game_heap_start
	.section .text.get_game_heap_start,"ax",@progbits
	.globl get_game_heap_start
	.type get_game_heap_start,@function
get_game_heap_start:
	mov rsi, qword ptr [rip + memory_long_489260]
	test rsi, rsi
	je .L120a6c
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rdi, [rbp - 8]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 8]
	add rsp, 16
	pop rbp
	ret
.L120a6c:
	xor eax, eax
	ret
	nop
	.size get_game_heap_start, . - get_game_heap_start
.endif

// Unsure: returns a stored value used as the length of that range.
.ifndef FROM_C_get_game_heap_length
	.section .text.get_game_heap_length,"ax",@progbits
	.globl get_game_heap_length
	.type get_game_heap_length,@function
get_game_heap_length:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + memory_long_489270]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_game_heap_length, . - get_game_heap_length
.endif

// Unsure: returns a stored value compared against objects in that range.
.ifndef FROM_C_get_game_class_marker
	.section .text.get_game_class_marker,"ax",@progbits
	.globl get_game_class_marker
	.type get_game_class_marker,@function
get_game_class_marker:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + memory_long_489268]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_game_class_marker, . - get_game_class_marker
.endif
