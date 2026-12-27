/*
 * Runs once inside the game, in the place of the function that reads the controller (memory.inc): asks for three blocks
 * of memory with the game's own mmap, locks them in, then goes on to the real function.  Copied as it is, so nothing
 * in it may depend on where it stands.  Same numbers as `struct memory_mail` in memory.inc.
 */
	.section .rodata
	.balign 16
	.globl memory_stub, memory_stub_mail, memory_stub_end
memory_stub:
	push %rbp
	mov %rsp, %rbp
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	push %rbx
	push %r12
	xor %eax, %eax
	mov $1, %ecx
	lock cmpxchg %ecx, state(%rip)  /* 0 -> 1 only once; any other thread, then or later, goes straight on */
	jnz 3f
	lea blocks(%rip), %rbx
	mov $3, %r12d
1:	mov (%rbx), %rdi
	mov 8(%rbx), %rsi
	mov $3, %edx                    /* read, write */
	mov $0x1002, %ecx               /* private, anonymous */
	mov $-1, %r8
	xor %r9d, %r9d
	call *fn_mmap(%rip)
	mov %rax, 16(%rbx)
	cmp $-1, %rax
	je 2f
	mov %rax, %rdi
	mov 8(%rbx), %rsi
	call *fn_mlock(%rip)
2:	add $24, %rbx
	dec %r12d
	jnz 1b
	movl $2, state(%rip)
3:	pop %r12
	pop %rbx
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	pop %rbp
	jmp *go_on(%rip)
	.balign 8
memory_stub_mail:
state:	.quad 0
go_on:	.quad 0
fn_mmap: .quad 0
fn_mlock: .quad 0
blocks:	.fill 9, 8, 0
memory_stub_end:
	.section .note.GNU-stack,"",@progbits
