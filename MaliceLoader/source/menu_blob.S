/* The menu image (MaliceMenu.elf) embedded verbatim in .rodata, as in the original loader. */
	.section .rodata
	.balign 16
	.globl menu_elf_start
menu_elf_start:
	.incbin MENU_ELF
	.globl menu_elf_end
menu_elf_end:
/* The plugin host (MalicePlugins/plugins.elf). */
	.balign 16
	.globl plugins_elf_start
plugins_elf_start:
	.incbin PLUGINS_ELF
