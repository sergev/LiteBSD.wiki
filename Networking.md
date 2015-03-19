LiteBSD has a full network support implemented, including a TCP/IP stack and NFS network filesystem, as inherited from 4.4BSD.

[Microchip MEB-II board](Microchip MEB II board) can be used as a development platform for Ethernet applications. The kernel configuration file [MEBII.pic32](https://github.com/sergev/LiteBSD/blob/master/sys/mips/conf/MEBII.pic32) enables the driver for internal pic32mz Ethernet controller: 

    controller      en0                     # Ethernet controller
    pseudo-device   ether                   # generic Ethernet protocol

Supported PHY transceivers currently include SMSC LAN8720A and SMSC LAN8740A. On kernel startup, the connected PHY is automatically detected:
```
4.4BSD-Lite build 0 compiled 2015-03-18
    sergev@ubuntu-sergev:LiteBSD/sys/compile/MEBII.pic32
cpu: PIC32MZ2048ECH144 rev A4, 200 MHz
. . .
en0 at interrupt 153, MAC address 00:1e:c0:cb:28:35
en0: <SMSC LAN8740A>
. . .
starting network
en0: link up, 100Mbps, full duplex
. . .
```

When Ethernet interface en0 is present in the kernel, the startup script /etc/netstart activates it with predefined IP address 20.2.2.1:
```
if ifconfig en0 >/dev/null 2>&1; then
    ifconfig en0 inet 20.2.2.1
fi
```
You can modify the address or the script to match your desired configuration.