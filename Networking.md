LiteBSD has a full network support implemented, including a TCP/IP stack and NFS network filesystem, as inherited from 4.4BSD.

[Microchip MEB-II board](Microchip MEB II board) can be used as a development platform for Ethernet applications. The kernel configuration file [MEBII.pic32](https://github.com/sergev/LiteBSD/blob/master/sys/mips/conf/MEBII.pic32) enables the driver for internal pic32mz Ethernet controller: 

    controller      en0                     # Ethernet controller
    pseudo-device   ether                   # generic Ethernet protocol

Supported PHY transceivers currently include SMSC LAN8720A and SMSC LAN8740A. On kernel startup, the connected PHY is automatically detected:
```
    4.4BSD-Lite build 0 compiled 2015-03-18
        sergev@ubuntu-sergev:LiteBSD/sys/compile/MEBII.pic32
    cpu: PIC32MZ2048ECH144 rev A4, 200 MHz
    oscillator: system PLL div 1:6 mult x50
    cache: 16/4 kbytes
    real mem = 512 kbytes
    avail mem = 340 kbytes
    using 18 buffers containing 73728 bytes of memory
    spi1 at pins sdi=D14/sdo=B10/sck=D1
    spi2 at pins sdi=D7/sdo=G8/sck=G6
    spi4 at pins sdi=G7/sdo=B3/sck=D10
    __en0 at interrupt 153, MAC address 00:1e:c0:cb:28:35__
    __en0: <SMSC LAN8740A>__
    uart1 at pins rx=A14/tx=A15, interrupts 112/113/114, console
    sd0 at port spi2, pin cs=B14
    sd0: type SDHC, size 7724032 kbytes, speed 16 Mbit/sec
    sd0a: partition type b7, sector 2, size 204800 kbytes
    sd0b: partition type b8, sector 409602, size 32768 kbytes
    sd0c: partition type b7, sector 475138, size 102400 kbytes
    WARNING: preposterous clock chip time -- CHECK AND RESET THE DATE!

    starting file system checks.
    /dev/rsd0a: file system is clean; not checking
    starting network
    __en0: link up, 100Mbps, full duplex__
```
