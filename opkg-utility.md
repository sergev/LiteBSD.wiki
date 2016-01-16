# opkg package managing utility

TODO

## Configuration 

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

### `option` statement

Available options to configure:

    Option             | Default 
-----------------------|--------
    cache_dir          |
    lists_dir
    lock_file
    info_dir
    status_file
    force_defaults
    force_maintainer
    ignore_maintainer
    ignore_uid
    force_depends
    force_overwrite
    force_downgrade
    force_reinstall
    force_space
    force_postinstall
    autoremove
    check_signature
    check_pkg_signature
    signature_type
    ftp_proxy
    http_proxy
    https_proxy
    no_proxy
    test
    noaction
    download_only
    nodeps
    no_install_recommends
    offline_root
    overlay_root
    proxy_passwd
    proxy_user
    query-all
    tmp_dir
    volatile_cache
    verbosity
    overwrite_no_owner
    combine
    cache_local_files

TODO