#!/bin/sh
set -x

/home/vak/Project/elftoolchain/ld/ld start.o exit.o -o test1.elf

#mips-sde-elf-objdump -S test1.elf > test1.dis

/home/vak/Project/elftoolchain/readelf/readelf -a test1.elf > test1.readelf
$MIPS_GCC_ROOT/bin/mips-sde-elf-objdump -EL -mmips:isa32r2 -S test1.elf > test1.dis
