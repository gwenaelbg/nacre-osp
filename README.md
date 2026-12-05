# Nacre OS 1.6 — Édition Bureautique (HP ProBook 6570b)

Système d'exploitation 64 bits bootable sur clé USB (hybride **Legacy BIOS + UEFI `/EFI/BOOT/BOOTX64.EFI`**), conçu pour un **HP ProBook 6570b (16 Go DDR3)** :

- **Google Chrome préinstallé** (cache en RAM `/tmp`, DNS-over-HTTPS automatique et mise à niveau HTTPS).
- **Comptes Google au lancement (`nacre-google` + OOBE)** : ajout d'un ou plusieurs comptes Google, sélecteur au démarrage et choix précis des éléments transférés (Chrome, Google Drive monté en RAM, documents hors ligne, raccourcis Gmail/Docs/Agenda).
- **Liaison PC Windows 10 HP Pavilion (`nacre-winlink`)** : transfert direct par navigateur avec code PIN (zéro logiciel sur Windows 10), accès aux dossiers partagés SMB dans Thunar et Bureau à distance RDP.
- **Connexion Microsoft OneDrive native (`nacre-onedrive`)** : authentification officielle Microsoft via Chrome, montage direct dans `~/OneDrive` (visible dans la barre latérale de Fichiers/Thunar et dans LibreOffice), cache VFS en RAM sur les 16 Go DDR3.
- **Protection Wi-Fi Public (`Nacre Shield`)** : détection automatique des Wi-Fi publics ouverts (0 % CPU au repos via NetworkManager dispatcher), DNS chiffré **DoT** (Quad9/Cloudflare), adresse **MAC aléatoire**, mode furtif (blocage ping + mDNS/NetBIOS/SMB), bouton *Pause 2 min pour portail captif* (hôtel/gare) et import **VPN WireGuard (`.conf`)**.
- **Antivirus multicouche (`Nacre Shield`)** : moteur **ClamAV** préchargé hors ligne, surveillance temps réel des téléchargements Chrome (`inotify`), **USB Guard** automatique, détection heuristique, quarantaine et pare-feu **UFW**.
- **Fiche unique de Mises à jour (`nacre-updates`)** : inclut désormais l'installation en 1 clic des **mises à jour Nacre OS (`.zip`)** avec sauvegarde/rollback automatique, ainsi que réunit sur une seule page les mises à jour **Système/Chrome/Antivirus**, **Pilotes/Noyau/Microcode Intel** et **BIOS/UEFI (`fwupd` + accès BIOS HP ProBook 6570b)**.
- **Assistant de 1re configuration (OOBE)** en 6 étapes inspiré de Windows 11 / macOS.
- **Finition bureautique & Recherche Spotlight (`Alt+Espace` / `Super+Espace`)** : lanceur instantané (apps, documents, calculatrice rapide), écran de connexion et Dock translucide style Apple (clair/sombre), rejet de paume sur le touchpad, affichage sans déchirement (`TearFree`), lecteur PDF léger (`Atril`), archives ZIP et captures d'écran (`Impr. écran`).
- **Économie d'énergie maximale 6570b** : TLP (Turbo Boost coupé, `powersave`, Wi-Fi Power Save, veille SATA DIPM, audio HDA power-save, cache RAM 16 Go).

---

## Méthode 1 : Obtenir `nacre-os-1.6-amd64.iso` gratuitement via GitHub Actions

1. Crée un dépôt gratuit sur GitHub (ex. `nacre-os`) et envoie tout le contenu du dossier `nacre-os/` (y compris `.github/workflows/build-nacre-iso.yml`).
2. Ouvre l'onglet **Actions** -> **Build & Verify Nacre OS ISO**.
3. En ~15 min, GitHub compile, vérifie la structure hybride BIOS/UEFI et teste le démarrage dans QEMU.
4. Télécharge **`nacre-os-1.6-amd64-iso`** dans la section *Artifacts*.

## Méthode 2 : Compiler localement sur Linux ou WSL2 Ubuntu

```bash
sudo apt update
sudo apt install -y live-build debootstrap xorriso isolinux syslinux syslinux-common \
  grub-efi-amd64-bin grub-pc-bin mtools dosfstools squashfs-tools curl python3
sudo ./build.sh
```
