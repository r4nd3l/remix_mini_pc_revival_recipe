#!/bin/bash
# Remix Mini PC: wired Ethernet (AC200, overlay v6) + the recipe's system tweaks.
set -e
O=/tmp/overlay/remix
mkdir -p /boot/overlay-user /etc/systemd/network /etc/systemd/journald.conf.d
install -m644 $O/ac200-eth.dtbo /boot/overlay-user/
install -m644 $O/05-cs-eth0.network /etc/systemd/network/
install -m644 $O/cpu-governor.tmpfiles.conf /etc/tmpfiles.d/cpu-governor.conf
install -m644 $O/journald-persistent.conf /etc/systemd/journald.conf.d/persistent.conf
install -m644 $O/r8723bs.conf /etc/modprobe.d/r8723bs.conf
E=/boot/armbianEnv.txt
sed -i '/^fdtfile=/d;/^overlay_prefix=/d;/^user_overlays=/d' $E
printf 'fdtfile=allwinner/sun50i-h64-remix-mini-pc.dtb\noverlay_prefix=sun50i-a64\nuser_overlays=ac200-eth\n' >> $E
# the kernel carries the dwmac-sun8i probe-reset patch; keep apt from swapping in a stock one
apt-mark hold linux-image-current-sunxi64 linux-dtb-current-sunxi64
