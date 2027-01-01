ENTRY(menu_entry)
PHDRS
{
  text PT_LOAD FLAGS(7);
  constants PT_LOAD FLAGS(6); /* and the data: both can be written, and a page of its own cost up to 16 KB */
  dynamic PT_DYNAMIC FLAGS(4);
}
SECTIONS
{
  . = 0;
  .text : { *(.text .text.*) } :text
  . = ALIGN(16);
  .data.rel.ro : { *(.data.rel.ro .data.rel.ro.*) *(.got .got.*) } :constants
  .rodata : { *(.rodata .rodata.*) } :constants
  . = ALIGN(16); /* no page of its own: it is in the same segment, and a second rounding can cost 16 KB */
  .dynamic : { *(.dynamic) } :constants :dynamic
  .dynsym : { *(.dynsym) } :constants
  .gnu.hash : { *(.gnu.hash) } :constants
  .hash : { *(.hash) } :constants
  .dynstr : { *(.dynstr) } :constants
  .rela.dyn : { *(.rela.dyn) } :constants
  .relr.dyn : { *(.relr.dyn) } :constants
  . = ALIGN(64);
  .data : { *(.data .data.*) } :constants
  .bss : { *(.bss .bss.* COMMON) } :constants
  /* the loader's SLOT_SIZE less its EXT_SIZE: the game has no more memory to spare, and the loader refuses a bigger one */
  ASSERT(. <= 0x180000, "the menu is too big for the game's memory")
  /DISCARD/ : { *(.comment) *(.eh_frame*) *(.note*) }
}
VERSION
{
  { global: memset; memcpy; local: *; };
}
