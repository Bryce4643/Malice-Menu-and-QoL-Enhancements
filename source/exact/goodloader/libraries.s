// The code of the libraries (alignment), as the original has it.
	.section .text.libraries,"ax",@progbits
libraries_begin:
	.incbin "assets/goodloader/libraries.bin"
	.globl library_a2010
.set library_a2010, libraries_begin + 0xa
