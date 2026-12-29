# NixOS configuration migrated from the Arch Linux desktop.
# Copy this file and hardware-configuration.nix into /etc/nixos/ on the NixOS install.
{ config, lib, pkgs, ... }:

let
  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
    bottleneck
    datasets
    gguf
    hidapi
    huggingface-hub
    lxml
    mutagen
    numexpr
    pandas
    pandas-datareader
    pip
    pyarrow
    pyqt6
    zstandard
  ]);
in
{
  imports = [
    ./hardware-configuration.nix
  ];

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.11";

  networking.hostName = "NixOS";

  time.timeZone = "Africa/Algiers";
  i18n.defaultLocale = "en_GB.UTF-8";
  console.keyMap = "us";

  # UEFI removable/fallback GRUB, matching the existing /boot setup.
  boot.loader = {
    efi.canTouchEfiVariables = false;
    timeout = 3;
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      efiInstallAsRemovable = true;
      useOSProber = true;
      timeoutStyle = "menu";
    };
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.consoleLogLevel = 3;
  boot.kernelParams = [
    "nvidia_drm.modeset=1"
    "rootfstype=ext4"
  ];
  boot.blacklistedKernelModules = [ "nouveau" ];
  boot.extraModprobeConfig = ''
    options iwlwifi power_save=0 d0i3_disable=1
    options mt7601u v_reset=0
    options rtl8188gu rtw_power_mgnt=0 rtw_enusbss=0
    options rtw88_core disable_lps_deep=y
    options rtw88_pci disable_aspm=y
    options rtw88_8821cu disable_lps_deep=y
  '';

  # zram-generator settings from /etc/systemd/zram-generator.conf.
  services.zram-generator = {
    enable = true;
    settings."zram0" = {
      "zram-size" = 7875;
      "compression-algorithm" = "zstd";
    };
  };

  # Enable zswap.
  boot.zswap.enable = true;

  boot.kernel.sysctl = {
    "vm.page-cluster" = 3;
    "vm.swappiness" = 100;
    "vm.vfs_cache_pressure" = 100;
    "kernel.sysrq" = 16;
    "net.ipv4.ip_forward" = 1;
  };

  boot.kernelModules = [ "coretemp" "nct6775" ];

  services.timesyncd.enable = true;

  # Users and groups from Arch.
  users.mutableUsers = true;

  users.groups = {
    pigeon.gid = 1000;
    papa.gid = 1002;

    # Arch-side groups that NixOS does not create by default.
    cups = { };
    lpadmin = { };
    sys = { };
    libvirt = { };
  };

  users.users.pigeon = {
    isNormalUser = true;
    uid = 1000;
    group = "pigeon";
    home = "/home/pigeon";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "video"
      "render"
      "docker"
      "libvirt"
      "libvirtd"
      "lp"
      "i2c"
      "uucp"
      "cups"
      "lpadmin"
      "sys"
    ];
    # Temporary placeholder: run `passwd pigeon` after first boot.
  };

  users.users.papa = {
    isNormalUser = true;
    uid = 1001;
    group = "papa";
    home = "/home/papa";
    shell = pkgs.bash;
    extraGroups = [ "wheel" ];
    # Temporary placeholder: run `passwd papa` after first boot.
  };

  programs.zsh.enable = true;

  # Networking.
  networking.networkmanager = {
    enable = true;
    wifi = {
      backend = "iwd";
      # Arch config: /etc/NetworkManager/conf.d/default-wifi-powersave-on.conf
      powersave = false;
    };
  };

  # Arch config: /etc/iwd/main.conf
  networking.wireless.iwd = {
    enable = true;
    settings = {
      General.EnableNetworkConfiguration = true;
      Scan.DisableAnqp = true;
      Network.EnableIPv6 = false;
      Settings.AutoConnect = true;
    };
  };

  # Arch config: /etc/systemd/resolved.conf
  services.resolved = {
    enable = true;
    settings.Resolve.DNS = [
      "1.1.1.1#cloudflare-dns.com"
      "1.0.0.1#cloudflare-dns.com"
      "2606:4700:4700::1111#cloudflare-dns.com"
      "2606:4700:4700::1001#cloudflare-dns.com"
    ];
  };

  services.openssh = {
    enable = true;
    openFirewall = false;
    settings = {
      PubkeyAuthentication = true;
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      UsePAM = true;
      PrintMotd = false;
    };
  };

  services.zerotierone = {
    enable = true;
    joinNetworks = [ "b103a835d260b8fb" ];
  };

  services.vnstat.enable = true;

  # Keep the Arch machine's absence of a host firewall. Add allowed ports or
  # enable the firewall later if this machine is exposed to untrusted networks.
  networking.firewall.enable = false;

  # Desktop: Plasma 6, Plasma Login Manager, NVIDIA open driver and audio.
  services.xserver = {
    enable = true;
    xkb = {
      layout = "us";
      model = "pc105+inet";
      options = "terminate:ctrl_alt_bksp";
    };
    videoDrivers = [ "nvidia" ];
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-compute-runtime
      libva-utils
    ];
  };

  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
    nvidiaSettings = true;
  };

  hardware.nvidia-container-toolkit.enable = true;
  hardware.steam-hardware.enable = true;
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = false;
    dedicatedServer.openFirewall = false;
    localNetworkGameTransfers.openFirewall = false;
  };

  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;

  programs.kdeconnect = {
    enable = true;
    openFirewall = false;
  };

  hardware.bluetooth.enable = true;
  services.libinput.enable = true;
  hardware.i2c.enable = true;
  hardware.uinput.enable = true;

  services.flatpak.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };
  security.rtkit.enable = true;

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.waylandFrontend = true;
  };

  # Virtualisation and containers.
  virtualisation.docker = {
    enable = true;
    # Arch has docker.socket enabled and docker.service disabled (socket activation).
    enableOnBoot = false;
    extraPackages = [ config.hardware.nvidia-container-toolkit.package ];
    daemon.settings = {
      runtimes.nvidia = {
        args = [ ];
        path = "${lib.getOutput "tools" config.hardware.nvidia-container-toolkit.package}/bin/nvidia-container-runtime";
      };
    };
  };

  virtualisation.libvirtd = {
    enable = true;
    qemu.swtpm.enable = true;
  };

  systemd.services.libvirtd.serviceConfig.TimeoutStopSec = 10;

  # Arch has a privileged LXC setup using lxcbr0 and a custom container path.
  virtualisation.lxc = {
    enable = true;
    systemConfig = ''
      lxc.lxcpath = /home/pigeon/SSD/LXC
    '';
    defaultConfig = ''
      lxc.net.0.type = veth
      lxc.net.0.link = lxcbr0
      lxc.net.0.flags = up
      lxc.net.0.hwaddr = 10:66:6a:xx:xx:xx
    '';
    bridgeConfig = ''
      USE_LXC_BRIDGE="true"
      LXC_DHCP_CONFILE=/etc/lxc/dnsmasq-subgame.conf
    '';
  };

  # The lxc NixOS module only wires the packaged systemd units when
  # unprivilegedContainers is enabled; Arch runs privileged containers.
  systemd.packages = [ pkgs.lxc ];
  systemd.services.lxc.wantedBy = [ "multi-user.target" ];

  environment.etc."lxc/dnsmasq-subgame.conf".text = ''
    dhcp-host=10:66:6a:fd:5b:26,10.0.3.10
  '';

  # Preserve Docker's virbr0 forwarding fix from Arch.
  systemd.services.virbr0-docker-fix = {
    description = "Allow libvirt virbr0 through Docker FORWARD DROP";
    after = [ "network.target" ];
    wants = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      ${pkgs.iptables}/bin/iptables -C DOCKER-USER -i virbr0 -j ACCEPT 2>/dev/null || \
        ${pkgs.iptables}/bin/iptables -I DOCKER-USER -i virbr0 -j ACCEPT
      ${pkgs.iptables}/bin/iptables -C DOCKER-USER -o virbr0 -j ACCEPT 2>/dev/null || \
        ${pkgs.iptables}/bin/iptables -I DOCKER-USER -o virbr0 -j ACCEPT
      ${pkgs.iptables}/bin/iptables -L DOCKER-USER -n -v --line-numbers
    '';
  };

  systemd.services.docker.serviceConfig.ExecStartPost = [
    "${pkgs.systemd}/bin/systemctl start --no-block virbr0-docker-fix.service"
  ];

  # Printing and scanning.
  services.printing = {
    enable = true;
    browsing = true;
    webInterface = true;
    drivers = with pkgs; [
      gutenprint
      foomatic-db-ppds
      foomatic-db-engine
      ghostscript
    ];
  };

  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.sane-airscan ];
  };

  # Gaming.
  programs.gamemode.enable = true;

  security.pam.loginLimits = [
    {
      domain = "@gamemode";
      type = "-";
      item = "nice";
      value = "-10";
    }
  ];

  # Custom udev rules from Arch.
  services.udev.extraRules = ''
    # SC Controller / Steam, Sony and uinput access from Arch 69-sc-controller.rules
    SUBSYSTEM=="usb", ATTRS{idVendor}=="28de", MODE="0666", TAG+="uaccess"
    KERNEL=="hidraw*", KERNELS=="*28DE:*", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="usb", ATTRS{idVendor}=="054c", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="input", KERNELS=="*054C:05C4*", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="input", KERNELS=="*054C:09CC*", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="input", KERNELS=="*054C:0CE6*", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="input", KERNELS=="*054C:0DF2*", MODE="0666", TAG+="uaccess"
    KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput", MODE="0666"

    # CSR Bluetooth dongle: disable USB autosuspend
    ACTION=="add|change", SUBSYSTEM=="usb", ATTR{idVendor}=="0a12", ATTR{idProduct}=="0001", TEST=="power/control", ATTR{power/control}="on"

    # Make Intel RAPL energy counters readable
    SUBSYSTEM=="powercap", KERNEL=="intel-rapl*", RUN+="${pkgs.coreutils}/bin/chmod a+r /sys/%p/energy_uj"
  '';

  # System packages mapped from Arch's explicit package list.
  environment.systemPackages = lib.unique ((with pkgs; [
    # Base development tools (Arch base-devel)
    autoconf
    automake
    binutils
    bison
    flex
    gcc
    gettext
    gnumake
    libtool
    m4
    patch
    pkg-config

    # CLI and system tools
    aria2
    arp-scan
    bc
    btop
    bun
    calc
    cloc
    cmatrix
    cowsay
    ctags
    deno
    drawy
    dysk
    eza
    fastfetch
    fatsort
    foremost
    fzf
    git
    github-cli
    go
    htop
    inetutils
    iotop-c
    jq
    lazygit
    llmfit
    man-db
    nano
    nload
    nmap
    nodejs
    onefetch
    pnpm
    pstoedit
    rustup
    sccache
    smartmontools
    sysstat
    tree
    uv
    vim
    wget
    zip
    zsh

    # Hardware, disks, network and firmware tools
    bluez
    bluez-tools
    config.boot.kernelPackages.cpupower
    cups
    cups-pk-helper
    dnsmasq
    dosfstools
    efibootmgr
    ethtool
    evtest
    exfatprogs
    iw
    level-zero
    lvm2
    netcat-openbsd
    ntfs3g
    perf
    powertop
    radvd
    samba
    sof-firmware
    speedtest-go
    testdisk
    usb-modeswitch
    wirelesstools
    wl-clipboard
    wtype
    xdg-utils
    xhost
    xinit
    xvfb
    yt-dlp

    # KDE applications and desktop extras
    fcitx5
    qt6Packages.fcitx5-configtool
    kdePackages.ark
    kdePackages.dolphin
    kdePackages.fcitx5-qt
    kdePackages.filelight
    kdePackages.gwenview
    kdePackages.kalgebra
    kdePackages.kalk
    kdePackages.kate
    kdePackages.kcalc
    kdePackages.kdeconnect-kde
    kdePackages.kdenlive
    kdePackages.kdialog
    kdePackages.kget
    kdePackages.konsole
    kdePackages.krfb
    kdePackages.okular
    kdePackages.partitionmanager
    kdePackages.skanlite
    kdePackages.skanpage
    kdePackages.spectacle
    kitty
    networkmanagerapplet
    qpwgraph
    wireplumber

    # Fonts
    nerd-fonts.fira-code
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    scheherazade-new

    # Audio, video and media
    gst_all_1.gst-libav
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-ugly
    libgphoto2
    libmms
    libwpg
    movit
    mpv
    rnnoise-plugin
    rtaudio
    sox
    vips
    vlc

    # Browsers, communication and downloads
    discord
    firefox
    localsend
    qbittorrent
    rquickshare
    scrcpy
    syncthing
    telegram-desktop
    thunderbird
    unsloth-desktop
    vesktop
    zoom-us

    # Development, editors and runtimes
    android-studio
    claude-code
    codex
    jdk8
    jdk17
    jdk21
    jdk25
    kwi
    lld
    mesa
    meson
    mono
    nasm
    odin
    ols
    opencode
    php
    spirv-headers
    tinycc
    vscodium
    wayland-protocols
    zed-editor

    # CAD, graphics, office and TeX
    biber
    freecad
    kicad
    krita
    libreoffice
    texliveFull

    # Virtualisation and containers
    distrobox
    docker-compose
    guestfs-tools
    libguestfs
    podman
    podman-desktop
    qemu
    swtpm
    virt-manager

    # Printing and scanning
    foomatic-db
    foomatic-db-engine
    foomatic-db-ppds
    ghostscript
    gutenprint
    sane-airscan
    simple-scan
    system-config-printer

    # Gaming
    gamescope
    gamemode
    heroic
    mangohud
    mangojuice
    moonlight-qt
    parsec-bin
    protontricks
    steam
    sunshine
    vkd3d
    wineWow64Packages.stable
    winetricks

    # Graphics, NVIDIA and compute
    cudaPackages.cuda_cudart
    cudaPackages.cuda_nvcc
    cudaPackages.cudatoolkit
    intel-compute-runtime
    intel-media-driver
    lact
    libva-utils
    openblas
    renderdoc
    vulkan-loader
    vulkan-tools
    vulkan-utility-libraries
    vulkan-validation-layers
    vulkan-headers

    # Libs / misc from Arch list
    ggml
    gobject-introspection
    librepods
  ]) ++ [
    pythonEnv
  ]);
}
