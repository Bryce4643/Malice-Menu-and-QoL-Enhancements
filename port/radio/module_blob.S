	.section .rodata
	.balign 16
	.globl module_start, module_end
module_start:
	.incbin "build/module.bin"
module_end:
	.balign 16
	.globl plugins_elf_start
plugins_elf_start:
	.incbin "../plugins/build/plugins.elf"
	.section .note.GNU-stack,"",@progbits
