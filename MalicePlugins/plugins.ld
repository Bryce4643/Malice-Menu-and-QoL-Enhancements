ENTRY(host_entry)
PHDRS { all PT_LOAD FLAGS(7); dynamic PT_DYNAMIC FLAGS(4); }
SECTIONS
{
  . = 0;
  .text : { *(.text .text.*) } :all
  .rodata : { *(.rodata .rodata.*) } :all
  . = ALIGN(16);
  .data.rel.ro : { *(.data.rel.ro .data.rel.ro.*) *(.got .got.*) } :all
  .dynamic : { *(.dynamic) } :all :dynamic
  .dynsym : { *(.dynsym) } :all
  .gnu.hash : { *(.gnu.hash) } :all
  .hash : { *(.hash) } :all
  .dynstr : { *(.dynstr) } :all
  .rela.dyn : { *(.rela.dyn) } :all
  .relr.dyn : { *(.relr.dyn) } :all
  .data : { *(.data .data.*) } :all
  .bss : { *(.bss .bss.* COMMON) } :all
  /* it shares the second menu slot with the radio's ring; the rest is the plugins' memory */
  ASSERT(. <= 0x50000, "the plugin host is too big")
  /DISCARD/ : { *(.comment) *(.eh_frame*) *(.note*) }
}
