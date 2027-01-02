SECTIONS {
  .image 0x9201000000 : { KEEP(*(.head)) *(.text .text.*) *(.rodata .rodata.*) *(.data .data.* .data.rel.ro*) *(.got*) *(.table.*) }
  .bss (NOLOAD) : ALIGN(64) { *(.bss .bss.*) *(COMMON) _module_end = .; }
  /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame) *(.llvm*) }
}
