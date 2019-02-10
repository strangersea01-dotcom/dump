OUTPUT_ARCH( "riscv" )
ENTRY( _start )

SECTIONS
{ 
  . = 0x80000000;

  /* Code section: wrapper startup first, then test instructions */
  .text : {
    *(.text.init)
    *(.text)
  }

  /* Align to a 4KB page boundary and place the HTIF mailbox for Spike exit */
  . = ALIGN(0x1000);
  .tohost : {
    *(.tohost)
  }

  /*Standard data section */
  .data : { *(.data) }
  .bss  : { *(.bss) }

  _end = .;
}
