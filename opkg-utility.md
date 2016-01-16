# opkg package managing utility

TODO

### Configuration 

A configuration is performed via a set of files `/etc/opkg/*.conf`. Typical configuration may look like this:
```
src/gz snapshots http://downloads.openwrt.org/snapshots/trunk/ar71xx/packages
dest root /
dest ram /tmp
```

The following statements are available:
* option
* dist
* dist/gz
* src
* src/gz
* dest
* arch


TODO