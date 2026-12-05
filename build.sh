#!/bin/bash
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
    echo "Ce script doit être lancé avec sudo (sudo ./build.sh)." >&2
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="$SCRIPT_DIR/work"
OUT_ISO="$SCRIPT_DIR/nacre-os-1.6-amd64.iso"

chmod +x "$SCRIPT_DIR/verify.sh" "$SCRIPT_DIR"/config/hooks/live/*.hook.chroot
"$SCRIPT_DIR/verify.sh"

rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR"
cd "$WORK_DIR"

echo "[Nacre Build] Configuration live-build (Debian 12 Bookworm amd64, BIOS + UEFI)..."
lb config \
    --distribution bookworm \
    --architectures amd64 \
    --binary-images iso-hybrid \
    --bootloaders "syslinux,grub-efi" \
    --archive-areas "main contrib non-free non-free-firmware" \
    --debian-installer none \
    --iso-application "Nacre OS 1.6" \
    --iso-publisher "Nacre OS" \
    --iso-volume "NACRE_OS_1_6" \
    --bootappend-live "boot=live components locales=fr_FR.UTF-8 keyboard-layouts=fr timezone=Europe/Paris username=nacre hostname=nacre-os quiet intel_pstate=active" \
    --apt-recommends false \
    --memtest none \
    --win32-loader false \
    --checksums sha256 \
    --zsync false

cp -a "$SCRIPT_DIR/config/." "$WORK_DIR/config/"
chmod +x "$WORK_DIR"/config/hooks/live/*.hook.chroot

echo "[Nacre Build] Construction de l'image ISO (10 à 20 minutes)..."
lb build 2>&1 | tee "$SCRIPT_DIR/build.log"

ISO_GENERATED="$(find "$WORK_DIR" -maxdepth 1 \( -name '*.hybrid.iso' -o -name '*.iso' \) | head -n 1)"
if [ -z "$ISO_GENERATED" ] || [ ! -f "$ISO_GENERATED" ]; then
    echo "ERREUR : Aucun fichier ISO généré !" >&2
    exit 1
fi

mv "$ISO_GENERATED" "$OUT_ISO"
sha256sum "$OUT_ISO" > "$SCRIPT_DIR/SHA256SUMS.txt"

echo "============================================================"
echo "SUCCÈS : $OUT_ISO"
ls -lh "$OUT_ISO"
cat "$SCRIPT_DIR/SHA256SUMS.txt"
echo "============================================================"
