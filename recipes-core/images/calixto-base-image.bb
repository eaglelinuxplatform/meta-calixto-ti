SUMMARY = "Calixto Custom Base Image"
DESCRIPTION = "Custom image for Calixto SOMs based on Arago TI SDK"

# Pull in everything from the TI base image
require recipes-core/images/tisdk-base-image.bb

# Override the image name (This changes the .tar.xz / .wic filename)
export IMAGE_BASENAME = "calixto-base-image"

# Optional: Add specific packages only for your custom image
IMAGE_INSTALL:append = " kernel-modules htop bash util-linux-lsblk coreutils usbutils i2c-tools parted tftp-hpa wayland-utils weston weston-init-arago"

# Start Weston at boot, same as the default image
SYSTEMD_DEFAULT_TARGET = "graphical.target"
