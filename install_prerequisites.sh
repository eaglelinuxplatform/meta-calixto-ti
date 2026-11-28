#!/bin/bash
# Install the host packages needed to build the Calixto TI Yocto BSP.
# Tested on Ubuntu 22.04. Packages not available on the running distro are
# skipped with a warning instead of stopping the script.

set -eu -o pipefail

if ! sudo -v; then
    echo "error: you need sudo privileges to run this script" >&2
    exit 1
fi

PACKAGES="
    gawk
    wget
    git
    diffstat
    unzip
    texinfo
    gcc
    build-essential
    chrpath
    socat
    cpio
    python3
    python3-pip
    python3-pexpect
    xz-utils
    debianutils
    iputils-ping
    python3-git
    python3-jinja2
    libegl1-mesa
    libsdl1.2-dev
    pylint
    xterm
    python3-subunit
    mesa-common-dev
    zstd
    liblz4-tool
    doxygen
    dos2unix
    bison
    flex
    libssl-dev
    u-boot-tools
    mono-devel
    mono-complete
    curl
    python3-distutils
    repo
    pseudo
    python3-sphinx
    g++-multilib
    libc6-dev-i386
    jq
    git-lfs
    pigz
    file
    lz4
    locales
    libacl1
"

echo "Installing the Yocto build prerequisites."
echo "Starting in 5 seconds, press Ctrl+C to cancel..."
sleep 5

sudo apt-get update

install_list=""
skipped=""
for p in $PACKAGES; do
    if apt-cache show "$p" >/dev/null 2>&1; then
        install_list="$install_list $p"
    else
        skipped="$skipped $p"
    fi
done

sudo apt-get -f -y install $install_list

# Yocto requires a UTF-8 locale
sudo locale-gen en_US.UTF-8

if [ -n "$skipped" ]; then
    echo "warning: not available on this distro, skipped:$skipped" >&2
fi

echo "Done."
