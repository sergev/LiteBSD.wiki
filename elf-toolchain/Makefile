#MIPS_TOOLCHAIN_ROOT = /mips/arch/overflow/codesourcery/mips-sde-elf/lite/release/2013.11-37/Linux

CFLAGS          = -EL -mips32r2 -Wall -Werror -O
LDFLAGS         = -EL -mips32r2 -nostdlib
CC              = $(MIPS_GCC_ROOT)/bin/mips-sde-elf-gcc
LD              = $(MIPS_GCC_ROOT)/bin/mips-sde-elf-ld
OBJDUMP         = $(MIPS_GCC_ROOT)/bin/mips-sde-elf-objdump

all:            test.elf

test.elf:       start.o exit.o elf32-mips-le.ld
		$(LD) $(LDFLAGS) -Telf32-mips-le.ld start.o exit.o $(LIBS) -o $@
		$(OBJDUMP) -S $@ > test.dis
		/home/vak/Project/elftoolchain/readelf/readelf -a $@ > test.readelf

%.o:            %.c
		$(CC) $(CFLAGS) -c $< -o $@

%.o:            %.s
		$(CC) $(CFLAGS) -c $< -o $@

clean:
		rm -f *.elf *.o *.dis
