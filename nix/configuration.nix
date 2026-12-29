{
  config,
  lib,
  pkgs,
  ...
}:
{
  boot = {
    consoleLogLevel = 3;
    kernel = {
      sysctl = {
        "kernel.sysrq" = 16;
        "net.ipv4.ip_forward" = 1;
        "vm.page-cluster" = 3;
        "vm.swappiness" = 100;
        "vm.vfs_cache_pressure" = 100;
      };
    };
    kernelModules = [
      "coretemp"
      "nct6775"
    ];
    kernelPackages = pkgs.linuxPackages_latest;
    loader = {
      efi = {
        canTouchEfiVariables = true;
      };
      systemd-boot = {
        enable = true;
      };
    };
    zswap = {
      enable = true;
    };
  };
  environment = {
    etc = {
      "environment.d/00-custom-path.conf" = {
        text = "PATH=\"\${PATH}:/lua2nix\"\nLUA_PATH=\"\${LUA_PATH}:/lua2nix/lua/?.lua;/lua2nix/lua/?/init.lua;;\"";
      };
    };
    systemPackages = lib.unique [
      pkgs.autoconf
      pkgs.automake
      pkgs.binutils
      pkgs.bison
      pkgs.flex
      pkgs.gcc
      pkgs.gettext
      pkgs.gnumake
      pkgs.libtool
      pkgs.m4
      pkgs.patch
      pkgs.pkg-config
      pkgs.aria2
      pkgs.arp-scan
      pkgs.bc
      pkgs.btop
      pkgs.calc
      pkgs.cloc
      pkgs.cmatrix
      pkgs.cowsay
      pkgs.ctags
      pkgs.dysk
      pkgs.eza
      pkgs.fastfetch
      pkgs.fatsort
      pkgs.foremost
      pkgs.fzf
      pkgs.git
      pkgs.github-cli
      pkgs.go
      pkgs.helix
      pkgs.htop
      pkgs.inetutils
      pkgs.iotop-c
      pkgs.jq
      pkgs.lazygit
      pkgs.man-db
      pkgs.nano
      pkgs.nload
      pkgs.nmap
      pkgs.onefetch
      pkgs.pstoedit
      pkgs.sccache
      pkgs.smartmontools
      pkgs.sysstat
      pkgs.tree
      pkgs.uv
      pkgs.vim
      pkgs.wget
      pkgs.zip
      pkgs.zsh
      pkgs.bluez
      pkgs.bluez-tools
      config.boot.kernelPackages.cpupower
      pkgs.cups
      pkgs.cups-pk-helper
      pkgs.dnsmasq
      pkgs.dosfstools
      pkgs.efibootmgr
      pkgs.ethtool
      pkgs.evtest
      pkgs.exfatprogs
      pkgs.iw
      pkgs.level-zero
      pkgs.lvm2
      pkgs.netcat-openbsd
      pkgs.ntfs3g
      pkgs.perf
      pkgs.powertop
      pkgs.radvd
      pkgs.samba
      pkgs.sof-firmware
      pkgs.speedtest-go
      pkgs.testdisk
      pkgs.usb-modeswitch
      pkgs.wirelesstools
      pkgs.wl-clipboard
      pkgs.wtype
      pkgs.xdg-utils
      pkgs.xhost
      pkgs.xinit
      pkgs.xvfb
      pkgs.yt-dlp
      pkgs.fcitx5
      pkgs.qt6Packages.fcitx5-configtool
      pkgs.kdePackages.ark
      pkgs.kdePackages.dolphin
      pkgs.kdePackages.fcitx5-qt
      pkgs.kdePackages.filelight
      pkgs.kdePackages.gwenview
      pkgs.kdePackages.kalgebra
      pkgs.kdePackages.kalk
      pkgs.kdePackages.kate
      pkgs.kdePackages.kcalc
      pkgs.kdePackages.kdeconnect-kde
      pkgs.kdePackages.kdenlive
      pkgs.kdePackages.kdialog
      pkgs.kdePackages.kget
      pkgs.kdePackages.konsole
      pkgs.kdePackages.krfb
      pkgs.kdePackages.okular
      pkgs.kdePackages.partitionmanager
      pkgs.kdePackages.skanlite
      pkgs.kdePackages.skanpage
      pkgs.kdePackages.spectacle
      pkgs.kitty
      pkgs.konsave
      pkgs.networkmanagerapplet
      pkgs.qpwgraph
      pkgs.wireplumber
      pkgs.nerd-fonts.fira-code
      pkgs.noto-fonts-cjk-sans
      pkgs.noto-fonts-cjk-serif
      pkgs.scheherazade-new
      pkgs.gst_all_1.gst-libav
      pkgs.gst_all_1.gst-plugins-bad
      pkgs.gst_all_1.gst-plugins-base
      pkgs.gst_all_1.gst-plugins-good
      pkgs.gst_all_1.gst-plugins-ugly
      pkgs.libgphoto2
      pkgs.libmms
      pkgs.libwpg
      pkgs.movit
      pkgs.mpv
      pkgs.rnnoise-plugin
      pkgs.rtaudio
      pkgs.sox
      pkgs.vips
      pkgs.vlc
      pkgs.discord
      pkgs.firefox
      pkgs.localsend
      pkgs.qbittorrent
      pkgs.rquickshare
      pkgs.scrcpy
      pkgs.syncthing
      pkgs.telegram-desktop
      pkgs.thunderbird
      pkgs.vesktop
      pkgs.lld
      pkgs.mesa
      pkgs.meson
      pkgs.odin
      pkgs.ols
      pkgs.opencode
      pkgs.php
      pkgs.vscodium
      pkgs.wayland-protocols
      pkgs.zed-editor
      pkgs.biber
      pkgs.libreoffice
      pkgs.texliveFull
      pkgs.distrobox
      pkgs.docker-compose
      pkgs.guestfs-tools
      pkgs.libguestfs
      pkgs.podman
      pkgs.podman-desktop
      pkgs.qemu
      pkgs.swtpm
      pkgs.virt-manager
      pkgs.foomatic-db
      pkgs.foomatic-db-engine
      pkgs.foomatic-db-ppds
      pkgs.ghostscript
      pkgs.gutenprint
      pkgs.sane-airscan
      pkgs.simple-scan
      pkgs.system-config-printer
      pkgs.gamescope
      pkgs.gamemode
      pkgs.heroic
      pkgs.mangohud
      pkgs.mangojuice
      pkgs.moonlight-qt
      pkgs.parsec-bin
      pkgs.protontricks
      pkgs.steam
      pkgs.sunshine
      pkgs.vkd3d
      pkgs.wineWow64Packages.stable
      pkgs.winetricks
      pkgs.cudaPackages.cuda_cudart
      pkgs.cudaPackages.cuda_nvcc
      pkgs.cudaPackages.cudatoolkit
      pkgs.intel-compute-runtime
      pkgs.intel-media-driver
      pkgs.lact
      pkgs.libva-utils
      pkgs.openblas
      pkgs.renderdoc
      pkgs.vulkan-loader
      pkgs.vulkan-tools
      pkgs.vulkan-utility-libraries
      pkgs.vulkan-validation-layers
      pkgs.vulkan-headers
      pkgs.ggml
      pkgs.gobject-introspection
      pkgs.librepods
      pkgs.xwayland
      pkgs.pciutils
      pkgs.lua
      (pkgs.python3.withPackages (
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
      ))
    ];
  };
  hardware = {
    bluetooth = {
      enable = true;
    };
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = [
        pkgs.intel-media-driver
        pkgs.intel-compute-runtime
        pkgs.libva-utils
      ];
    };
    i2c = {
      enable = true;
    };
    nvidia = {
      modesetting = {
        enable = true;
      };
      nvidiaSettings = true;
      open = false;
      package = config.boot.kernelPackages.nvidiaPackages.latest;
    };
    sane = {
      enable = true;
      extraBackends = [
        pkgs.sane-airscan
      ];
    };
    steam-hardware = {
      enable = true;
    };
    uinput = {
      enable = true;
    };
  };
  i18n = {
    defaultLocale = "en_GB.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "en_GB.UTF-8";
      LC_IDENTIFICATION = "en_GB.UTF-8";
      LC_MEASUREMENT = "fr_FR.UTF-8";
      LC_MONETARY = "ar_DZ.UTF-8";
      LC_NAME = "en_GB.UTF-8";
      LC_NUMERIC = "en_GB.UTF-8";
      LC_PAPER = "en_GB.UTF-8";
      LC_TELEPHONE = "ar_DZ.UTF-8";
      LC_TIME = "en_GB.UTF-8";
    };
    inputMethod = {
      enable = true;
      fcitx5 = {
        waylandFrontend = true;
      };
      type = "fcitx5";
    };
  };
  imports = [
    ./hardware-configuration.nix.tower
  ];
  networking = {
    firewall = {
      enable = false;
    };
    hostName = "NixOS";
    networkmanager = {
      enable = true;
      wifi = {
        backend = "iwd";
        powersave = false;
      };
    };
  };
  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
  };
  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };
  programs = {
    firefox = {
      enable = true;
    };
    gamemode = {
      enable = true;
    };
    kdeconnect = {
      enable = true;
      openFirewall = true;
    };
    nix-ld = {
      enable = true;
    };
    ssh = {
      hosts = {
        "*" = {
          ServerAliveInterval = 60;
          order = 300;
        };
        laptop = {
          HostName = "192.168.100.5";
          User = "pigeon";
          order = 100;
        };
      };
    };
    steam = {
      dedicatedServer = {
        openFirewall = true;
      };
      enable = true;
      localNetworkGameTransfers = {
        openFirewall = true;
      };
      remotePlay = {
        openFirewall = true;
      };
    };
    zsh = {
      enable = true;
      interactiveShellInit = "source ${/dotfiles/zsh}/.zshrc";
    };
  };
  security = {
    rtkit = {
      enable = true;
    };
  };
  services = {
    desktopManager = {
      plasma6 = {
        enable = true;
      };
    };
    displayManager = {
      sddm = {
        enable = true;
      };
    };
    flatpak = {
      enable = true;
    };
    libinput = {
      enable = true;
    };
    openssh = {
      enable = true;
      openFirewall = false;
      settings = {
        KbdInteractiveAuthentication = false;
        PasswordAuthentication = true;
        PrintMotd = false;
        PubkeyAuthentication = true;
        UsePAM = true;
      };
    };
    pipewire = {
      alsa = {
        enable = true;
        support32Bit = true;
      };
      enable = true;
      pulse = {
        enable = true;
      };
    };
    printing = {
      browsing = true;
      drivers = [
        pkgs.canon-cups-ufr2
        pkgs.gutenprint
        pkgs.foomatic-db-ppds
        pkgs.foomatic-db-engine
        pkgs.ghostscript
      ];
      enable = true;
      webInterface = true;
    };
    resolved = {
      enable = true;
      settings = {
        Resolve = {
          DNS = [
            "1.1.1.1#cloudflare-dns.com"
            "1.0.0.1#cloudflare-dns.com"
            "2606:4700:4700::1111#cloudflare-dns.com"
            "2606:4700:4700::1001#cloudflare-dns.com"
          ];
        };
      };
    };
    timesyncd = {
      enable = true;
    };
    xserver = {
      enable = true;
      videoDrivers = [
        "nvidia"
      ];
      xkb = {
        layout = "us";
        model = "pc105+inet";
        options = "terminate:ctrl_alt_bksp";
      };
    };
    zram-generator = {
      enable = true;
      settings = {
        zram0 = {
          compression-algorithm = "zstd";
          zram-size = 7875;
        };
      };
    };
  };
  system = {
    stateVersion = "26.11";
  };
  systemd = {
    tmpfiles = {
      rules = [
        "L+ ${config.users.users.pigeon.home}/.config/helix - - - - ${/dotfiles/helix}"
        "L+ ${config.users.users.pigeon.home}/.config/kitty - - - - ${/dotfiles/kitty}"
        "L+ ${config.users.users.pigeon.home}/.config/konsave - - - - ${/dotfiles/konsave}"
      ];
    };
  };
  time = {
    timeZone = "Africa/Algiers";
  };
  users = {
    users = {
      papa = {
        extraGroups = [
          "wheel"
        ];
        home = "/home/papa";
        isNormalUser = true;
        shell = pkgs.bash;
      };
      pigeon = {
        description = "pigeon";
        extraGroups = [
          "networkmanager"
          "wheel"
          "video"
          "render"
          "docker"
          "libvirtd"
          "lp"
          "i2c"
          "uucp"
          "cups"
        ];
        home = "/home/pigeon";
        isNormalUser = true;
        packages = [
          pkgs.kdePackages.kate
          pkgs.thunderbird
        ];
        shell = pkgs.zsh;
      };
    };
  };
}
