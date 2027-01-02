	.section .rodata
	.balign 16
	.globl menu_start, menu_end, radio_start, radio_end
menu_start:
	.incbin "../out/malice-menu.elf"
menu_end:
	.balign 16
radio_start:
	.incbin "../radio/MaliceRadio.elf"
radio_end:
	.section .note.GNU-stack,"",@progbits
