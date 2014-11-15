Utilities like ps or vmstat use kvm library to get data from kernel. Traditionally, the library scanned /vmunix binary file for a list of kernel symbols and their addresses in memory. In case of embedded system, the kernel resides in flash memory, and is not present in the filesystem anymore. A solution is to modify the kvm library and kernel, to get symbol addresses from the kernel itself by utilizing sysctl() interface.

Here is a list of all utilities and kernel symbols to be exported via sysctl() call.

Source file                 | Kernel symbols
----------------------------|---------------------------------
lib/libkvm/kvm_file.c       | _filehead <br> _nfiles
lib/libkvm/kvm_getloadavg.c | _averunnable <br> _fscale
lib/libkvm/kvm_proc.c       | _nprocs <br> _allproc <br> _zombproc
lib/libkvm/kvm_mips.c       | Sysmap <br> Sysmapsize
lib/libkvm/bin/ps/nlist.c   | _fscale <br> _ccpu <br> _avail_start <br> _avail_end
sbin/dmesg/dmesg.c          | _msgbufp
usr.bin/netstat/main.c      | _clnp_stat <br> _cltb <br> _cltpstat <br> _esis_stat <br> _file <br> _icmpstat <br> _idpstat <br> _ifnet <br> _igmpstat <br> _imp_softc <br> _ip_mrtproto <br> _ipstat <br> _mbstat <br> _mrtstat <br> _mrttable <br> _nfile <br> _nimp <br> _ns_errstat <br> _nspcb <br> _rtstat <br> _rt_tables <br> _spp_istat <br> _tcb <br> _tcpstat <br> _tp_inpcb <br> _tp_refinfo <br> _tp_stat <br> _udb <br> _udpstat <br> _unixsw <br> _viftable
usr.bin/nfsstat/nfsstat.c   | _nfsstats
usr.bin/systat/disks.c      | _dk_ndrive <br> _dk_wpms <br> _scsi_dinit
usr.bin/systat/iostat.c     | _dk_busy <br> _dk_time <br> _dk_xfer <br> _dk_wds <br> _dk_seek <br> _cp_time
usr.bin/systat/main.c       | _hz <br> _stathz
usr.bin/systat/mbufs.c      | _mbstat
usr.bin/systat/netstat.c    | _tcb <br> _udb
usr.bin/systat/pigs.c       | _cp_time <br> _ccpu <br> _fscale
usr.bin/systat/swap.c       | _swapmap <br> _nswapmap <br> _swdevt <br> _nswap <br> _nswdev <br> _dmmax
usr.bin/systat/vmstat.c     | _cp_time <br> _cnt <br> _total <br> _dk_busy <br> _dk_time <br> _dk_xfer <br> _dk_wds <br> _dk_seek <br> _nchstats <br> _intrnames <br> _eintrnames <br> _intrcnt <br> _eintrcnt
usr.bin/vmstat/vmstat.c     | _cp_time <br> _dk_ndrive <br> _cnt <br> _boottime <br> _dk_xfer <br> _hz <br> _stathz <br> _nchstats <br> _intrnames <br> _eintrnames <br> _intrcnt <br> _eintrcnt <br> _kmemstats <br> _bucket <br> _scsi_dinit
usr.sbin/iostat/iostat.c    | _dk_time <br> _dk_xfer <br> _dk_wds <br> _tk_nin <br> _tk_nout <br> _dk_seek <br> _cp_time <br> _dk_wpms <br> _hz <br> _stathz <br> _dk_ndrive <br> _scsi_dinit <br>
usr.sbin/kgmon/kgmon.c      | __gmonparam <br> _profhz
usr.sbin/pstat/pstat.c      | _swapmap <br> _nswapmap <br> _swdevt <br> _nswap <br> _nswdev <br> _dmmax <br> _mountlist <br> _numvnodes <br> _nfiles <br> _maxfiles <br> _niswap <br> _niswdev <br> _cons <br> _pt_tty <br> _npty <br> _dca_tty <br> _ndca <br> _dcm_tty <br> _ndcm <br> _dcl_tty <br> _ndcl <br> _ite_tty <br> _nite <br> _dc_tty <br> _dc_cnt