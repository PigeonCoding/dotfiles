{
  config,
  pkgs,
  # inputs,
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
    binutils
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
    btop-cuda
    calc
    cloc
    cmatrix
    cowsay
    dysk
    eza
    fastfetch
    fetch
    fatsort
    fzf
    git
    github-cli
    htop
    inetutils
    usbutils
    iotop-c
    jq
    lazygit
    man-db
    man-pages
    man-pages-posix
    nano
    nload
    # nmap
    onefetch
    pstoedit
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
    kdePackages.kalk
    kdePackages.kate
    kdePackages.kcalc
    kdePackages.kdeconnect-kde
    kdePackages.kdenlive
    kdePackages.kdialog
    kdePackages.konsole
    kdePackages.krfb
    kdePackages.okular
    kdePackages.partitionmanager
    kdePackages.spectacle
    networkmanagerapplet
    qpwgraph
    wireplumber
    krita

    nerd-fonts.fira-code
    nerd-fonts.fira-mono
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

    discord
    firefox
    localsend
    qbittorrent
    scrcpy
    syncthing
    telegram-desktop
    thunderbird
    vesktop

    lld
    mesa
    meson
    opencode
    vscodium
    wayland-protocols
    zed-editor

    biber
    libreoffice
    texliveFull

    gamescope
    gamemode
    heroic
    mangohud
    mangojuice
    moonlight-qt
    protontricks
    steam
    sunshine
    vkd3d
    wineWow64Packages.stable
    winetricks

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
    morphe-desktop
    vkbasalt
    man-pages
    rar
    proton-vpn
    mister-download-manager
    fuse
    appimage-run
    helium-browser
    onlinefix-launcher-installer
    ofme-launcher
    zoom-us
    unsloth-desktop
    lmstudio
    rlwrap
    freesmlauncher
    unzip
  ]);
}
