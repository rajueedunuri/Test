#SRC_URI += "file://disable-signing.cfg"
#SRC_URI += "file://disable-signing.cfg"
# Disable kernel module signing and Xen drivers to fix ARM build errors

FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}-${PV}:"

do_configure_append () {
    echo "Disabling module signature verification..."
    sed -i 's/^CONFIG_MODULE_SIG=y/# CONFIG_MODULE_SIG is not set/' ${B}/.config || true
    sed -i 's/^CONFIG_MODULE_SIG_ALL=y/# CONFIG_MODULE_SIG_ALL is not set/' ${B}/.config || true
    sed -i 's/^CONFIG_SYSTEM_TRUSTED_KEYS=.*/CONFIG_SYSTEM_TRUSTED_KEYS=""/' ${B}/.config || true
    sed -i 's/^CONFIG_SYSTEM_REVOCATION_KEYS=.*/CONFIG_SYSTEM_REVOCATION_KEYS=""/' ${B}/.config || true

    echo "Disabling Xen drivers for ARM..."
    sed -i 's/^CONFIG_XEN.*/# CONFIG_XEN is not set/' ${B}/.config || true
    sed -i 's/^CONFIG_XEN_DOM0.*/# CONFIG_XEN_DOM0 is not set/' ${B}/.config || true
    sed -i 's/^CONFIG_XEN_PVH.*/# CONFIG_XEN_PVH is not set/' ${B}/.config || true
    sed -i 's/^CONFIG_XEN_PVDEVICE_BACKEND.*/# CONFIG_XEN_PVDEVICE_BACKEND is not set/' ${B}/.config || true
    sed -i 's/^CONFIG_XEN_PRIVCMD.*/# CONFIG_XEN_PRIVCMD is not set/' ${B}/.config || true
    sed -i 's/^CONFIG_XEN_SCSI_BACKEND.*/# CONFIG_XEN_SCSI_BACKEND is not set/' ${B}/.config || true
}



