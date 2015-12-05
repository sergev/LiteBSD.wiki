OUTPUT_FORMAT("elf32-tradbigmips", "elf32-tradbigmips", "elf32-tradlittlemips")
OUTPUT_ARCH(mips)
ENTRY(start)
SECTIONS {
    .text       0x9d000000  : AT(0x9d000000)    { *(.text)      }
    .rdata      ALIGN(4096) :                   { *(.rdata)     }
    .rodata     ALIGN(4096) :                   { *(.rodata)    }
    .data       ALIGN(4096) :                   { *(.data)      }
    .bss        ALIGN(4096) :                   { *(.bss)       }
}
