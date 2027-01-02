# called from the middle of the menu's pad read with the pad data in rcx; keeps every register that may be in use
	.text
	.globl malice_pad_thunk
malice_pad_thunk:
	push rbp
	mov rbp, rsp
	push rcx
	push rdx
	push rsi
	push rdi
	push r8
	push r9
	push r10
	push r11
	mov rdi, rcx
	call malice_pad
	pop r11
	pop r10
	pop r9
	pop r8
	pop rdi
	pop rsi
	pop rdx
	pop rcx
	pop rbp
	ret

# in place of the call that draws the menu: draws it, then Malice's part, with the same pointer
	.globl malice_draw_thunk
malice_draw_thunk:
	push rbp
	mov rbp, rsp
	push rdi
	push rax
	call draw_menu_with_flash
	mov rdi, qword ptr [rbp - 8]
	call malice_draw
	mov rdi, qword ptr [rbp - 8]
	call malice_grid
	mov rdi, [rbp - 8]
	call malice_bar
	leave
	ret

# the menu's two row functions, entered past the six bytes our jump replaces
	.globl orig_count_page_options
orig_count_page_options:
	push rbp
	mov rbp, rsp
	push r15
	jmp count_page_options + 6
	.globl orig_get_page_row
orig_get_page_row:
	push rbp
	mov rbp, rsp
	push r15
	jmp get_page_row + 6
# the menu's pad read, entered the same way (a float in xmm0 goes through untouched)
	.globl orig_pad_main
orig_pad_main:
	push rbp
	mov rbp, rsp
	push r15
	jmp hook_pad_read_main_tick + 6
