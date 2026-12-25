#!/system/bin/sh
# yaris_xl: copy the factory Wi-Fi MAC from PRO_INFO (offset 0x13b) into the NVRAM Wi-Fi file.
# nvram_daemon restores that file at every boot with the placeholder aa:bb:cc:dd:ee:ff.
F=/data/nvram/APCFG/APRDEB/WIFI
P=/dev/pro_info
[ -f "$F" ] || exit 0
[ -e "$P" ] || exit 0
mac=$(dd if=$P bs=1 skip=315 count=6 2>/dev/null | od -A n -t x1 | tr -d ' \n')
case "$mac" in
  ""|000000000000|ffffffffffff) log -t yaris_wifimac "no MAC in pro_info ($mac)"; exit 0 ;;
esac
T=/data/nvram/APCFG/APRDEB/.wifi.tmp
dd if=$F bs=4 count=1 2>/dev/null > $T
dd if=$P bs=1 skip=315 count=6 2>/dev/null >> $T
dd if=$F bs=1 skip=10 2>/dev/null >> $T
if [ "$(stat -c %s $T)" = "$(stat -c %s $F)" ]; then cat $T > $F; else log -t yaris_wifimac "size mismatch, not written"; rm -f $T; exit 1; fi
rm -f $T
log -t yaris_wifimac "Wi-Fi MAC set from pro_info: $mac"
