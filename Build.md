### How to build a kernel and SD card image

**(1)** Get the LiteBSD sources.

    $ cd $HOME
    $ git clone https://github.com/sergev/LiteBSD.git

**(2)** Download and install GCC toolkit for MIPS. You can use [Mentor Sourcery CodeBench Lite toolchain](https://sourcery.mentor.com/GNUToolchain/release2774) (Linux, Win32).

    wget https://sourcery.mentor.com/GNUToolchain/package12725/public/mips-sde-elf/mips-2014.05-24-mips-sde-elf-i686-pc-linux-gnu.tar.bz2
    tar xvjf mips-2014.05-24-mips-sde-elf-i686-pc-linux-gnu.tar.bz2 -C /usr/local

For Mac OS, use a precompiled package [gcc-4.8.1-mips-macosx.tgz](https://github.com/sergev/LiteBSD/releases/download/tools/gcc-4.8.1-mips-macosx.tgz). 

    wget https://github.com/sergev/LiteBSD/releases/download/tools/gcc-4.8.1-mips-macosx.tgz
    tar xvjf gcc-4.8.1-mips-macosx.tgz -C /usr/local

As an alternative, you can build GCC from sources, following these instructions: [Installation of GCC toolchain for MIPS architecture](http://retrobsd.org/wiki/doku.php/doc/toolchain-mips).

**(3)** Setup shell environment.

    export BSDSRC=$HOME/LiteBSD
    export MIPS_GCC_ROOT=/usr/local/mips-2014.05
    export MAKESYSPATH=$BSDSRC/share/mk-pic32

BSDSRC is a path to LiteBSD source directory. MIPS_GCC_ROOT contains the installation root of the installed GCC toolkit. MAKESYSPATH selects a PIC32-specific set of mk files for BSD make utility.

**(4)** Install a BSD make, and some other required utilities. For Ubuntu or Debian Linux, use:

    $ sudo apt-get install bmake gcc-multilib exuberant-ctags bison byacc flex libfuse-dev

For Mac OS X:

    $ sudo port install bmake

BSD make can have a different name on your system. Use bmake alias for compatibility.

**(5)** Compile the kernel.

    $ cd $BSDSRC
    $ bmake kernel

A binary file vmunix will be created:

    /usr/local/mips-2014.05/bin/mips-sde-elf-size sys/compile/WIFIRE.pic32/vmunix
       text	   data	    bss	    dec	    hex	filename
     496208	  13816	  18472	 528496	  81070	sys/compile/WIFIRE.pic32/vmunix

HEX file for programming into the board is located as sys/compile/WIFIRE.pic32/vmunix.hex .

**(6)** Build the SD card image.

    $ cd $BSDSRC
    $ bmake fs

The resulting file is sdcard.img .
