#!/bin/sh
set -x

/local/BSD/elftoolchain/ld/ld start.o exit.o -o test1.elf

#mips-sde-elf-objdump -S test1.elf > test1.dis

/local/BSD/elftoolchain/readelf/readelf -a test1.elf > test1.readelf
