MIPS_TOOLCHAIN_ROOT = /mips/arch/overflow/codesourcery/mips-sde-elf/lite/release/2013.11-37/Linux

CFLAGS          = -EL -mips32r2 -Wall -Werror -O
LDFLAGS         = -EL -mips32r2 -nostdlib
CC              = $(MIPS_TOOLCHAIN_ROOT)/bin/mips-sde-elf-gcc
LD              = $(MIPS_TOOLCHAIN_ROOT)/bin/mips-sde-elf-ld
OBJDUMP         = $(MIPS_TOOLCHAIN_ROOT)/bin/mips-sde-elf-objdump

all:            test.elf

test.elf:       start.o exit.o linker-script.ld
		$(LD) $(LDFLAGS) -Tlinker-script.ld start.o exit.o $(LIBS) -o $@
		$(OBJDUMP) -S $@ > test.dis

%.o:            %.c
		$(CC) $(CFLAGS) -c $< -o $@

%.o:            %.s
		$(CC) $(CFLAGS) -c $< -o $@

clean:
		rm -f *.elf *.o *.dis
