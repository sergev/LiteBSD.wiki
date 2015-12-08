#!/bin/sh
set -x

/Users/vak/Project/elftoolchain/ld/ld start.o exit.o -o test1.elf

#mips-sde-elf-objdump -S test1.elf > test1.dis

/Users/vak/Project/elftoolchain/readelf/readelf -a test1.elf > test1.readelf
/usr/local/mips-gcc-4.8.1/bin/mips-elf-objdump -EL -mmips:isa32r2 -S test1.elf > test1.dis
