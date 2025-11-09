FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://0001-Enable-GPIO9-Buz-10-LED-11-SW-Mux.patch"

UBOOT_SUFFIX = "img"
SPL_BINARY = "MLO"
