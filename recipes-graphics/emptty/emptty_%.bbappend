# emptty starts Weston at boot. The AM64x has no display, so keep it off there
SYSTEMD_AUTO_ENABLE:${PN}:am64xx = "disable"
