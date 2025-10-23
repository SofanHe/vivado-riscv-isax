OUTPUT_ARCH( "riscv" )

ENTRY( _start )

MEMORY
{
    bootrom  : ORIGIN = 0x10000, LENGTH = 1M
}

SECTIONS
{
    .text.start : { *(.text.start) } >bootrom
    .text       : { *(.text)       } >bootrom
}
