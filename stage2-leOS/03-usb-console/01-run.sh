#!/bin/bash -e

sed -i 's/^otg_mode=1$/dtoverlay=dwc2,dr_mode=peripheral/' "${ROOTFS_DIR}/boot/firmware/config.txt"
printf 'dwc2\ng_serial\n' > "${ROOTFS_DIR}/etc/modules-load.d/usb-console.conf"

on_chroot << 'EOF'
systemctl enable serial-getty@ttyGS0.service
EOF
