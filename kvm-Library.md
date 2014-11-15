Names from kvm_file.c:
 * _filehead
 * _nfiles

Names from kvm_getloadavg.c:
 * _averunnable
 * _fscale

Names from kvm_proc.c:
 * _nprocs
 * _allproc
 * _zombproc

Names from kvm_mips.c:
 * Sysmap
 * Sysmapsize

Names from bin/ps/nlist.c:
 * _fscale
 * _ccpu
 * _avail_start
 * _avail_end

sbin/dmesg/dmesg.c:     
 * _msgbufp

usr.bin/netstat/main.c: 
 * tp
 * cltp
 * clnp
 * esis

usr.bin/nfsstat/nfsstat.c:              
 * _nfsstats

usr.bin/systat/disks.c: 
 * _dk_ndrive
 * _dk_wpms
 * _scsi_dinit

usr.bin/systat/iostat.c:                
 * _dk_busy
 * _dk_time
 * _dk_xfer
 * _dk_wds
 * _dk_seek
 * _cp_time

usr.bin/systat/main.c:  
 * _hz
 * _stathz

usr.bin/systat/mbufs.c:         
 * _mbstat

usr.bin/systat/netstat.c:       
 * _tcb
 * _udb

usr.bin/systat/pigs.c:          
 * _cp_time
 * _ccpu
 * _fscale

usr.bin/systat/swap.c:  
 * _swapmap
 * _nswapmap
 * _swdevt
 * _nswap
 * _nswdev
 * _dmmax

usr.bin/systat/vmstat.c:                
 * _cp_time
 * _cnt
 * _total
 * _dk_busy
 * _dk_time
 * _dk_xfer
 * _dk_wds
 * _dk_seek
 * _nchstats
 * _intrnames
 * _eintrnames
 * _intrcnt
 * _eintrcnt

usr.bin/vmstat/vmstat.c:        
 * _cp_time
 * _dk_ndrive
 * _cnt
 * _boottime
 * _dk_xfer
 * _hz
 * _stathz
 * _nchstats
 * _intrnames
 * _eintrnames
 * _intrcnt
 * _eintrcnt
 * _kmemstats
 * _bucket
 * _scsi_dinit

usr.sbin/iostat/iostat.c:       
 * _dk_time
 * _dk_xfer
 * _dk_wds
 * _tk_nin
 * _tk_nout
 * _dk_seek
 * _cp_time
 * _dk_wpms
 * _hz
 * _stathz
 * _dk_ndrive
 * _scsi_dinit

usr.sbin/kgmon/kgmon.c: 
 * __gmonparam
 * _profhz

usr.sbin/pstat/pstat.c:
 * _swapmap
 * _nswapmap
 * _swdevt
 * _nswap
 * _nswdev
 * _dmmax
 * _mountlist
 * _numvnodes
 * _nfiles
 * _maxfiles
 * _niswap
 * _niswdev
 * _cons
 * _pt_tty
 * _npty
 * _dca_tty
 * _ndca
 * _dcm_tty
 * _ndcm
 * _dcl_tty
 * _ndcl
 * _ite_tty
 * _nite
 * _dc_tty
 * _dc_cnt


Source file                 | Kernel symbols
----------------------------|---------------------------------
lib/libkvm/kvm_file.c       | _filehead <br> _nfiles
lib/libkvm/kvm_getloadavg.c | _averunnable <br> _fscale
lib/libkvm/kvm_proc.c       | _nprocs <br> _allproc <br> _zombproc
lib/libkvm/kvm_mips.c       | Sysmap <br> Sysmapsize
lib/libkvm/bin/ps/nlist.c   | _fscale <br> _ccpu <br> _avail_start <br> _avail_end
sbin/dmesg/dmesg.c          | _msgbufp
usr.bin/netstat/main.c      | tp <br> cltp <br> clnp <br> esis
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