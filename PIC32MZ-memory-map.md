
Virtual memory map:

Address                    | Segment | Region
---------------------------|---------|-----------------------------
0xFFFFFFFF <br> 0xE0000000 | kseg3   | Kernel space, mapped via TLB
---------------------------|---------|-----------------------------
0xDFFFFFFF <br> 0xC0000000 | kseg2   | Kernel space, mapped via TLB
---------------------------|---------|-----------------------------
0xBFC73FFF <br> 0xBFC00000 | kseg1   | Boot Flash (not cacheable)
0xBF8FFFFF <br> 0xBF800000 | kseg1   | Special function registers (not cacheable)
0xBD1FFFFF <br> 0xBD000000 | kseg1   | Program Flash (not cacheable)
0xA007FFFF <br> 0xA0000000 | kseg1   | RAM (not cacheable)
---------------------------|---------|-----------------------------
0x9FC73FFF <br> 0x9FC00000 | kseg0   | Boot Flash (cacheable)
0x9D1FFFFF <br> 0x9D000000 | kseg0   | Program Flash (cacheable)
0x8007FFFF <br> 0x80000000 | kseg0   | RAM (cacheable)
---------------------------|---------|-----------------------------
0x7FFFFFFF <br> 0x00000000 | kuseg   | User space, mapped via TLB
---------------------------|---------|-----------------------------


Physical memory map:

Address                    | Region
---------------------------|---------------------------
0x33FFFFFF <br> 0x30000000 | External memory via SQI
0x23FFFFFF <br> 0x20000000 | External memory via EBI
0x1FC73FFF <br> 0x1FC00000 | Boot Flash area
0x1F8FFFFF <br> 0x1F800000 | Special function registers
0x1D1FFFFF <br> 0x1D000000 | 2 Mbytes of program Flash memory
0x0007FFFF <br> 0x00000000 | 512 kbytes of physical RAM
---------------------------|---------------------------
