/*
 * Runs once inside the game, in the place of the function that reads the controller (memory.inc): asks for three blocks
 * of memory (the menu's from the system, the rest with the game's own mmap, locked in), then goes on to the real function.  Copied as it is, so nothing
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
	movq $-1, system_result(%rip)   /* nothing from the system, until it says so */
	cmpq $0, fn_system(%rip)        /* first the system's memory, which is not short as the game's is */
	je 4f
	lea system_got(%rip), %rdi      /* holds the address asked for, gets the one given */
	mov system_size(%rip), %rsi
	mov $3, %edx                    /* read, write */
	xor %ecx, %ecx
	lea name(%rip), %r8
	call *fn_system(%rip)
	mov %eax, %eax                  /* the whole of the number */
	mov %rax, system_result(%rip)
4:	lea blocks(%rip), %rbx
	mov $3, %r12d
1:	cmp $3, %r12d                   /* the first block is the menu's: given by the system, if it did */
	jne 5f
	cmpq $0, system_result(%rip)
	jne 5f
	mov system_got(%rip), %rax
	mov %rax, 16(%rbx)
	jmp 2f
5:	mov (%rbx), %rdi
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
name:	.asciz "MaliceMenu"
	.balign 8
memory_stub_mail:
state:	.quad 0
go_on:	.quad 0
fn_mmap: .quad 0
fn_mlock: .quad 0
blocks:	.fill 9, 8, 0
fn_system: .quad 0
system_size: .quad 0
system_got: .quad 0
system_result: .quad -1
memory_stub_end:
	.section .note.GNU-stack,"",@progbits
