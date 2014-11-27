### How to build a kernel

**(1)** Get the Tilden sources.

    $ cd $HOME
    $ git clone https://github.com/sergev/Tilden.git

**(2)** Download and install GCC toolkit for MIPS. You can use [Mentor Sourcery CodeBench Lite toolchain](https://sourcery.mentor.com/GNUToolchain/release2774) (Linux, Win32). 

    wget https://sourcery.mentor.com/GNUToolchain/package12725/public/mips-sde-elf/mips-2014.05-24-mips-sde-elf-i686-pc-linux-gnu.tar.bz2
    tar xvjf mips-2014.05-24-mips-sde-elf-i686-pc-linux-gnu.tar.bz2 -C /usr/local

**(3)** Setup shell environment.

    export BSDSRC=$HOME/Tilden
    export MIPS_GCC_PREFIX=/usr/local/mips-2014.05/bin/mips-sde-elf-
    export DESTDIR=$BSDSRC/DESTDIR
    export MAKESYSPATH=$BSDSRC/share/mk-pic32

BSDSRC is a path to Tilden source directory. MIPS_GCC_PREFIX contains a full prefix of the installed GCC toolkit. DESTDIR is a place for the resulting target root filesystem. MAKESYSPATH selects a PIC32-specific set of mk files for BSD make utility.

**(4)** Install a BSD make utility. For Ubuntu Linux, use:

    $ sudo apt-get install pmake
    $ alias bmake="pmake -B"

For Mac OS X:

    $ sudo port install bmake

BSD make can have a different name on your system. Use bmake alias for compatibility.

**(5)** Compile the kernel. Don't forget to run "bmake depend".

    $ cd $BSDSRC
    $ bmake kernel
    
A binary file vminux will be created:

    /usr/local/mips-2014.05/bin/mips-sde-elf-size sys/compile/WIFIRE.pic32/vmunix
       text	   data	    bss	    dec	    hex	filename
     496208	  13816	  18472	 528496	  81070	sys/compile/WIFIRE.pic32/vmunix

HEX file for programming into the board is located as sys/compile/WIFIRE.pic32/vmunix.hex .

**(6)** Build the SD card image.

    $ cd $BSDSRC
    $ bmake fs

The resulting file is sdcard.img .