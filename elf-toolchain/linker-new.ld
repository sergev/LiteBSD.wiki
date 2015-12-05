OUTPUT_FORMAT("elf32-littlemips")
ENTRY(start)
SECTIONS {
    .text       : { *(.text)      }
    .rdata      : { *(.rdata)     }
    .rodata     : { *(.rodata)    }
    .data       : { *(.data)      }
    .bss        : { *(.bss)       }
}
