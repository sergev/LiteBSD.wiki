LiteBSD has a full network support implemented, including a TCP/IP stack and NFS network filesystem, as inherited from 4.4BSD.

### Boards with Ethernet port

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

### Startup and configuration

When Ethernet interface en0 is present in the kernel, the startup script /etc/netstart activates it with predefined IP address 20.2.2.1:
```
if ifconfig en0 >/dev/null 2>&1; then
    ifconfig en0 inet 20.2.2.1
fi
```
You can modify the IP address or the whole script to match your desired configuration. By default, the following services are activated. See [file /etc/inetd.conf](https://github.com/sergev/LiteBSD/blob/master/etc/inetd.conf) for details.

Service | Port    | Application
--------|---------|--------------------
biff    | udp 512 | /usr/libexec/comsat 
exec    | tcp 512 | /usr/libexec/rexecd 
finger  | tcp 79  | /usr/libexec/fingerd
ftp     | tcp 21  | /usr/libexec/ftpd   
login   | tcp 513 | /usr/libexec/rlogind
ntalk   | udp 518 | /usr/libexec/ntalkd 
shell   | tcp 514 | /usr/libexec/rshd   
telnet  | tcp 23  | /usr/libexec/telnetd

In case your network is properly configured and Ethernet cable attached, you can test it with ping utility:
```
# ping 20.2.2.2
PING 20.2.2.2 (20.2.2.2): 56 data bytes
64 bytes from 20.2.2.2: icmp_seq=0 ttl=64 time=1.082 ms
64 bytes from 20.2.2.2: icmp_seq=1 ttl=64 time=0.554 ms
64 bytes from 20.2.2.2: icmp_seq=2 ttl=64 time=0.559 ms
^C
--- 20.2.2.2 ping statistics ---
3 packets transmitted, 3 packets received, 0% packet loss
round-trip min/avg/max = 0.554/0.731/1.082 ms
```

### Telnet service

You can make outgoing or incoming connections using Telnet protocol. An example of incoming connection from remote Linux workstation:
```
TODO
```

Outgoing connection:
```
TODO
```
