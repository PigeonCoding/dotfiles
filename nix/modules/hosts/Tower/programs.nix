{
  config,
  pkgs,
  inputs,
  ...
}:

let
  pythonEnv = pkgs.python3.withPackages (
    ps: with ps; [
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
    ]
  );
in

{
  programs = {
    firefox.enable = true;
    nix-ld.enable = true;

    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };

    kdeconnect = {
      enable = true;
      openFirewall = true;
    };

    gamemode.enable = true;
  };

  environment.systemPackages = [
    pythonEnv
  ]
  ++ (with pkgs; [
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

    aria2
    arp-scan
    bc
    btop
    calc
    cloc
    cmatrix
    cowsay
    ctags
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
    man-db
    nano
    nload
    # nmap
    onefetch
    pstoedit
    sccache
    smartmontools
    sysstat
    tree
    uv
    vim
    wget
    zip

    bluez
    bluez-tools
    config.boot.kernelPackages.cpupower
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

    fcitx5
    qt6Packages.fcitx5-configtool
    kdePackages.ark
    kdePackages.dolphin
    kdePackages.fcitx5-qt
    kdePackages.filelight
    kdePackages.gwenview
    # kdePackages.kalgebra
    kdePackages.kalk
    kdePackages.kate
    kdePackages.kcalc
    kdePackages.kdeconnect-kde
    # kdePackages.kdenlive
    kdePackages.kdialog
    kdePackages.konsole
    kdePackages.krfb
    kdePackages.okular
    kdePackages.partitionmanager
    kdePackages.spectacle
    networkmanagerapplet
    qpwgraph
    wireplumber

    nerd-fonts.fira-code
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    scheherazade-new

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
    # rquickshare
    scrcpy
    syncthing
    telegram-desktop
    thunderbird
    vesktop

    lld
    mesa
    meson
    odin
    ols
    opencode
    php
    vscodium
    wayland-protocols
    zed-editor

    biber
    libreoffice
    texliveFull

    distrobox
    docker-compose

    # Gaming
    gamescope
    gamemode
    heroic
    mangohud
    mangojuice
    moonlight-qt
    # parsec-bin
    protontricks
    steam
    sunshine
    vkd3d
    wineWow64Packages.stable
    winetricks

    # intel-compute-runtime
    # intel-media-driver
    lact
    libva-utils
    openblas
    renderdoc
    vulkan-loader
    vulkan-tools
    vulkan-utility-libraries
    vulkan-validation-layers
    vulkan-headers

    ggml
    gobject-introspection
    librepods
    xwayland
    pciutils
    lua
    sable-desktop
    kwi

    nixd
    nixfmt
    ripgrep
    codex
    furmark
    android-studio
    sunshine
    libjpeg_turbo
    libsoup_3
    morphe-desktop
    vkbasalt
    man-pages
    jdk8
    jdk17
    jdk21
    (zulu21.override { enableJavaFX = true; })
    rar
    proton-vpn
    inputs.mister-download-manager.packages.${pkgs.stdenv.hostPlatform.system}.default
    fuse
    appimage-run
    inputs.ofme-launcher.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.onlinefix-launcher-installer.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.helium-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    # pkgsCross.mingw-msvcrt-x86_64
    zoom-us
    unsloth-desktop
    lmstudio
    rlwrap
  ]);
}
