#!/usr/bin/env bash

##############################################################################
# PHILCO PHN14001 RETRO PERFORMANCE SETUP
# Target:
# - Arch Linux x86_64
# - 2GB RAM
# - Celeron M560
# - IceWM Retro Desktop
##############################################################################

set -Eeuo pipefail

LOGFILE="/tmp/philco-setup.log"

exec > >(tee -a "$LOGFILE")
exec 2>&1

echo "================================================="
echo "PHILCO RETRO PERFORMANCE INSTALLER"
echo "================================================="

########################################
# Root Check
########################################

if [ "$EUID" -ne 0 ]; then
    echo
    echo "[ERROR] Execute as root."
    echo
    echo "Example:"
    echo "sudo bash philco-retro.sh"
    exit 1
fi

########################################
# Detect Original User
########################################

REAL_USER="${SUDO_USER:-}"

if [ -z "$REAL_USER" ]; then
    echo
    echo "[WARNING] Script launched directly as root."
    echo "User configs will be created under /root"
    echo
    REAL_USER="root"
fi

USER_HOME=$(eval echo "~$REAL_USER")

########################################
# Check Arch
########################################

if [ ! -f /etc/arch-release ]; then
    echo "[ERROR] This script only supports Arch Linux."
    exit 1
fi

########################################
# Internet Test
########################################

echo
echo "[INFO] Testing internet..."

if ! ping -c 1 archlinux.org >/dev/null 2>&1; then
    echo "[ERROR] Internet unavailable."
    exit 1
fi

########################################
# Pacman Fixes
########################################

echo
echo "[INFO] Refreshing pacman..."

rm -f /var/lib/pacman/db.lck

pacman -Sy --noconfirm archlinux-keyring

pacman-key --init || true
pacman-key --populate archlinux || true

########################################
# Update System
########################################

echo
echo "[INFO] Updating system..."

pacman -Syu --noconfirm

########################################
# Packages
########################################

PACKAGES=(
xorg-server
xorg-xinit
icewm
icewm-themes
pcmanfm
xterm
lxappearance
ttf-liberation
networkmanager
pipewire
pipewire-alsa
wireplumber
alsa-utils
feh
htop
nano
wget
curl
git
zram-generator
)

echo
echo "[INFO] Installing packages..."

pacman -S --needed --noconfirm "${PACKAGES[@]}"

########################################
# Services
########################################

echo
echo "[INFO] Enabling services..."

systemctl enable NetworkManager

########################################
# ZRAM
########################################

echo
echo "[INFO] Configuring ZRAM..."

mkdir -p /etc/systemd

cat > /etc/systemd/zram-generator.conf <<EOF
[zram0]
zram-size = ram * 2
compression-algorithm = zstd
EOF

systemctl daemon-reload || true

########################################
# Sysctl Tweaks
########################################

echo
echo "[INFO] Applying memory optimizations..."

cat > /etc/sysctl.d/99-philco-performance.conf <<EOF
vm.swappiness=180
vm.vfs_cache_pressure=50
vm.dirty_background_ratio=5
vm.dirty_ratio=10
EOF

########################################
# User Desktop Config
########################################

echo
echo "[INFO] Creating IceWM config..."

mkdir -p "$USER_HOME/.icewm"

cat > "$USER_HOME/.xinitrc" <<EOF
exec icewm-session
EOF

cat > "$USER_HOME/.icewm/preferences" <<EOF
TaskBarShowClock=1
TaskBarShowCPUStatus=1
TaskBarShowMEMStatus=1
AutoReloadMenus=1
EOF

cat > "$USER_HOME/.icewm/startup" <<EOF
#!/bin/sh
feh --bg-fill \$HOME/.icewm/wallpaper.jpg &
EOF

chmod +x "$USER_HOME/.icewm/startup"

########################################
# Wallpaper
########################################

echo
echo "[INFO] Downloading wallpaper..."

mkdir -p "$USER_HOME/.icewm"

wget \
-q \
-O "$USER_HOME/.icewm/wallpaper.jpg" \
"https://picsum.photos/1280/800" \
|| true

########################################
# Ownership
########################################

chown -R "$REAL_USER":"$REAL_USER" "$USER_HOME/.icewm" || true
chown "$REAL_USER":"$REAL_USER" "$USER_HOME/.xinitrc" || true

########################################
# Finish
########################################

echo
echo "================================================="
echo "INSTALLATION COMPLETE"
echo "================================================="
echo
echo "Log:"
echo "$LOGFILE"
echo
echo "Login as:"
echo "$REAL_USER"
echo
echo "Start desktop:"
echo "startx"
echo
echo "Expected RAM idle:"
echo "180MB - 250MB"
echo
echo "Retro desktop ready."