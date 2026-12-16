# Common settings for the Calixto AM62L Stamp SOMs. Each machine sets STAMP_DTB, UBOOT_MACHINE and TFA_BOARD.

require conf/machine/include/am62lxx.inc

IMAGE_FSTYPES += "ubifs ubi"
MKUBIFS_ARGS ?= "-F -m 4096 -e 258048 -c 8500"
UBINIZE_ARGS ?= "-m 4096 -p 256KiB -s 1024 -O 1024"

KERNEL_DEVICETREE_PREFIX = "ti/k3-am62l-calixto-stamp"
KERNEL_DEVICETREE = " \
    ti/${STAMP_DTB} \
    ti/k3-am62l-calixto-stamp-dsi-rpi-7inch-panel.dtbo \
    ti/k3-am62l-calixto-stamp-dsi-waveshare-4inch-panel.dtbo \
    ti/k3-am62l-calixto-stamp-parallel-RGB-panel.dtbo \
"

FIT_CONF_DEFAULT_DTB = "${STAMP_DTB}"
UBOOT_LOADADDRESS = "0x82400000"
UBOOT_ENTRYPOINT = "0x82400000"
UBOOT_RD_LOADADDRESS = "0x84000000"
UBOOT_RD_ENTRYPOINT = "0x84000000"
UBOOT_DTB_LOADADDRESS = "0x84f00000"
UBOOT_DTBO_LOADADDRESS = "0x84f80000"

# These TI packages need sources that can no longer be downloaded
UTILS:remove:pn-packagegroup-arago-addons = "statcol"
TI_TEST_TI_TOOLS:remove:pn-ti-test = "openssl-perf"
