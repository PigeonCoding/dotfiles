# NixOS configuration migrated from Arch Linux

NixOS configuration for the desktop, kept in the `nix/` directory of the
dotfiles repository. On the NixOS system the dotfiles repository is expected at
`/dotfiles`; user dotfiles are referenced from there via absolute paths
(`/dotfiles/zsh`, `/dotfiles/helix`, `/dotfiles/kitty`, `/dotfiles/konsave`).
The generated `configuration.nix` and `hardware-configuration.nix` are still
copied or linked into `/etc/nixos` for rebuilds.

## Files

- `configuration.lua` — lua2nix source configuration; edit this file for system
  changes. It merges the Lua modules in `modules/*.lua` directly into the
  generated `configuration.nix`.
- `configuration.nix` — generated NixOS module (imports
  `./hardware-configuration.nix`); do not edit directly.
- `modules/*.lua` — Lua config fragments merged into `configuration.nix` at
  generation time; no separate `modules/*.nix` compilation is needed.
- `hardware-configuration.nix` — disks/filesystems, swapfile, Intel microcode and
  kernel modules; no iGPU VFIO bindings.

Copy `configuration.nix` and `hardware-configuration.nix` into `/etc/nixos/` on
the NixOS install. On a fresh install, back up the installer-generated
`hardware-configuration.nix` first if you want to compare it against these UUIDs.

## Editing the configuration

Edit `configuration.lua`, then regenerate `configuration.nix` with lua2nix:

```sh
lua2nix configuration.lua
```

Check that the generated file is up to date without writing:

```sh
lua2nix configuration.lua --check
```

## Usage

```sh
sudo cp configuration.nix hardware-configuration.nix /etc/nixos/
sudo nixos-rebuild switch
```

During a fresh `nixos-install` from the installer:

```sh
sudo cp configuration.nix hardware-configuration.nix /mnt/etc/nixos/
sudo nixos-install
```

## Important migration notes

`users.mutableUsers = true`, so changing passwords later is expected to work
normally. `pigeon` keeps UID/GID 1000 and `papa` UID 1001/GID 1002; existing home
directories and their contents are expected to be preserved.

### NVIDIA and Intel iGPU policy

The RTX 3050 OEM (`10de:2508`) remains the display GPU using NVIDIA's open kernel
modules (`hardware.nvidia.open = true`, modesetting, `nvidia-settings`); `nouveau`
is blacklisted.

The Intel iGPU (`8086:4692`) is **not** bound to VFIO. No `vfio-pci` binding,
no `i915`/`xe` module blacklist, and no iGPU passthrough config was carried over.
The iGPU remains available to the native `i915`/`xe` drivers, and Intel media/
compute userspace is installed through `hardware.graphics.extraPackages`.

### Printing and scanning

CUPS, SANE, Gutenprint, Foomatic and common scanning tools are enabled. The Arch
Canon MF3010 setup used the AUR/driver package `cnrdrvcups-lb-bin`, which is not
available in nixpkgs. Re-add/configure the Canon printer after the NixOS install
(local PPD files can be copied from the old Arch `/etc/cups/ppd/` if needed).
Bluetooth, printing and SANE services are enabled accordingly.

### Flatpak applications

Flatpak support is enabled system-wide, but individual Flatpak apps are user/
system data and are not installed declaratively. Reinstall the existing set
manually if desired:

```sh
flatpak install flathub \
  cc.arduino.IDE2 \
  com.dec05eba.gpu_screen_recorder \
  com.obsproject.Studio \
  com.usebottles.bottles \
  io.github.electronstudio.WeylusCommunityEdition \
  me.timschneeberger.jdsp4linux \
  net.davidotek.pupgui2 \
  net.lutris.Lutris \
  org.keepassxc.KeePassXC
```

### Local/AUR software and custom services

The following Arch software is local (`/opt`, `/usr/local/bin`) or AUR-only and
cannot be reproduced declaratively from the inspected system:

- Local directories/software: `/opt/{android-studio,claude-code,cuda,furmark,godot-manager,helium-browser-bin,lampp,logmein-hamachi,sunshine-vd,vesktop,vscodium-bin,webkvm,zen-browser-bin,zoom}`, and `/usr/local/bin/{sunshine-nat.sh,vuinputd,webkvm}`.
  Native nixpkgs replacements are installed where available (`android-studio`,
  `claude-code`, `codex`, `opencode`, `vesktop`, `vscodium`, `zoom-us`,
  `unsloth-desktop`, `parsec-bin`, etc.).
- Custom systemd units from Arch: `sunshineVD.service` (runs
  `/opt/sunshine-vd/src/daemon/daemon.py`), `vuinputd.service` (runs
  `/usr/local/bin/vuinputd`), `sunshine-nat.service` (not enabled in Arch;
  `/usr/local/bin/sunshine-nat.sh` has nft DNAT rules), and `webkvm.service` (not
  enabled in Arch; runs `/usr/local/bin/webkvm` from `/opt/webkvm`). These require
  manually rebuilding/installing the local apps; they are not fabricated here.
  `virbr0-docker-fix.service` is recreated declaratively in `configuration.nix`.
- AUR/foreign packages not included or replaced by a nixpkgs equivalent:
  `bigsh0t`, `cnrdrvcups-lb-bin`, `debtap`, `furmark`, `godot-manager-bin`,
  `haguichi`, `konsave`, `kuickshare`, `libjpeg6-turbo`, `libsoup`,
  `logmein-hamachi`, `misterdownloadmanager-bin`, `morphe-desktop`,
  `onlinefix-linux-launcher-bin`, `orbiscreen`, `rar` (mapped to native `rar`),
  `sdl2-jstest`, `spice-gstreamer`, `unsloth-desktop-bin` (native
  `unsloth-desktop`), `vkbasalt`, `xampp`, `zerotier-qt`, `zen-browser-bin`
  (and local `helium-browser-bin`), plus `jre8` mapped to `jdk8`.
- nixpkgs attributes absent/unmapped and therefore omitted: `coin-or-mp`,
  `flatseal` (install as Flatpak), `foomatic-db-gutenprint-ppds`,
  `gst-plugin-pipewire`, `kicad-demos`, `kicad-library`, `libmythes`,
  `libva-intel-driver`, `libva-nvidia-driver`, `man-pages-utils`,
  `mingw-w64-binutils`, `mingw-w64-gcc`, `nvm`, `offload`, `python-vosk`/`vosk`,
  `vulkan-intel`, `vulkan-profiles` and `lib32-*` duplicates (32-bit graphics/
  Steam support is handled by NixOS).
- `proton.VPN.service` from Arch is left to be configured once `proton-vpn` is
  first run; its daemon/service wiring is package/user-specific.
- Syncthing is installed as a package, but the Arch user service/configuration is
  left to the later Home Manager/user-dotfiles migration.
- `lm_sensors` hardware monitoring modules (`coretemp`, `nct6775`) are loaded via
  `boot.kernelModules`; custom udev rules for controllers, Bluetooth autosuspend
  and RAPL permissions are included in `configuration.nix`.

### Other preserved settings

- Timezone `Africa/Algiers`; locale `en_GB.UTF-8`; keymap/XKB `us` with
  `pc105+inet` and `terminate:ctrl_alt_bksp`.
- NetworkManager with iwd backend and Wi-Fi power saving off; `iwd` settings match
  Arch's `/etc/iwd/main.conf`; systemd-resolved uses Cloudflare DNS entries.
- SSH daemon has public-key authentication enabled, password and keyboard-
  interactive authentication disabled; no private keys are included.
- ZeroTier joins network `b103a835d260b8fb`.
- Docker uses socket activation (matches Arch `docker.socket` enabled, service
  inactive) and retains the NVIDIA runtime configuration; libvirt has swtpm
  enabled and a 10s stop timeout; LXC uses `/home/pigeon/SSD/LXC` and bridge
  `lxcbr0`/`10.0.3.1/24` with the existing DHCP reservation.
- `vm.page-cluster=3`, `vm.swappiness=100`, `vm.vfs_cache_pressure=100`,
  `kernel.sysrq=16`, `net.ipv4.ip_forward=1`.
