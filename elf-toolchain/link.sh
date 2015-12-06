#!/bin/sh
set -x

/Users/vak/Project/elftoolchain/ld/ld start.o exit.o -o test1.elf

#mips-sde-elf-objdump -S test1.elf > test1.dis

/Users/vak/Project/elftoolchain/readelf/readelf -a test1.elf > test1.readelf
