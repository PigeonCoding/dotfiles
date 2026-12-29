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
