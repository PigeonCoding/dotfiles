local nix = require("lua2nix")

local config = nix.arg("config")
local pkgs = nix.arg("pkgs")

local cfg = nix.config()

cfg.programs.firefox.enable = true
cfg.programs["nix-ld"].enable = true

cfg.programs.steam.enable = true
cfg.programs.steam.remotePlay.openFirewall = true
cfg.programs.steam.dedicatedServer.openFirewall = true
cfg.programs.steam.localNetworkGameTransfers.openFirewall = true

cfg.programs.kdeconnect.enable = true
cfg.programs.kdeconnect.openFirewall = true
cfg.programs.gamemode.enable = true

local pythonEnv = pkgs.python3.withPackages(nix.fn("ps", function(ps)
  return nix.with(ps, nix.list {
    nix.var("bottleneck"),
    nix.var("datasets"),
    nix.var("gguf"),
    nix.var("hidapi"),
    nix.var("huggingface-hub"),
    nix.var("lxml"),
    nix.var("mutagen"),
    nix.var("numexpr"),
    nix.var("pandas"),
    nix.var("pandas-datareader"),
    nix.var("pip"),
    nix.var("pyarrow"),
    nix.var("pyqt6"),
    nix.var("zstandard"),
  })
end))

local packages = {
  -- Base development tools (Arch base-devel)
  "autoconf",
  "automake",
  "binutils",
  "bison",
  "flex",
  "gcc",
  "gettext",
  "gnumake",
  "libtool",
  "m4",
  "patch",
  "pkg-config",

  -- CLI and system tools
  "aria2",
  "arp-scan",
  "bc",
  "btop",
  "calc",
  "cloc",
  "cmatrix",
  "cowsay",
  "ctags",
  "dysk",
  "eza",
  "fastfetch",
  "fatsort",
  "foremost",
  "fzf",
  "git",
  "github-cli",
  "go",
  "htop",
  "inetutils",
  "iotop-c",
  "jq",
  "lazygit",
  "man-db",
  "nano",
  "nload",
  -- "nmap",
  "onefetch",
  "pstoedit",
  "sccache",
  "smartmontools",
  "sysstat",
  "tree",
  "uv",
  "vim",
  "wget",
  "zip",

  -- Hardware, disks, network and firmware tools
  "bluez",
  "bluez-tools",
  config.boot.kernelPackages.cpupower,
  "dosfstools",
  "efibootmgr",
  "ethtool",
  "evtest",
  "exfatprogs",
  "iw",
  "level-zero",
  "lvm2",
  "netcat-openbsd",
  "ntfs3g",
  "perf",
  "powertop",
  "radvd",
  "samba",
  "sof-firmware",
  "speedtest-go",
  "testdisk",
  "usb-modeswitch",
  "wirelesstools",
  "wl-clipboard",
  "wtype",
  "xdg-utils",
  "xhost",
  "xinit",
  "xvfb",
  "yt-dlp",

  -- KDE applications and desktop extras
  "fcitx5",
  "qt6Packages.fcitx5-configtool",
  "kdePackages.ark",
  "kdePackages.dolphin",
  "kdePackages.fcitx5-qt",
  "kdePackages.filelight",
  "kdePackages.gwenview",
  -- "kdePackages.kalgebra",
  "kdePackages.kalk",
  "kdePackages.kate",
  "kdePackages.kcalc",
  "kdePackages.kdeconnect-kde",
  -- "kdePackages.kdenlive",
  "kdePackages.kdialog",
  "kdePackages.konsole",
  "kdePackages.krfb",
  "kdePackages.okular",
  "kdePackages.partitionmanager",
  "kdePackages.spectacle",
  "networkmanagerapplet",
  "qpwgraph",
  "wireplumber",

  -- Fonts
  "nerd-fonts.fira-code",
  "noto-fonts-cjk-sans",
  "noto-fonts-cjk-serif",
  "scheherazade-new",

  -- Audio, video and media
  "gst_all_1.gst-libav",
  "gst_all_1.gst-plugins-bad",
  "gst_all_1.gst-plugins-base",
  "gst_all_1.gst-plugins-good",
  "gst_all_1.gst-plugins-ugly",
  "libgphoto2",
  "libmms",
  "libwpg",
  "movit",
  "mpv",
  "rnnoise-plugin",
  "rtaudio",
  "sox",
  "vips",
  "vlc",

  -- Browsers, communication and downloads
  "discord",
  "firefox",
  "localsend",
  "qbittorrent",
  "rquickshare",
  "scrcpy",
  "syncthing",
  "telegram-desktop",
  "thunderbird",
  "vesktop",

  -- Development, editors and runtimes
  "lld",
  "mesa",
  "meson",
  "odin",
  "ols",
  "opencode",
  "php",
  "vscodium",
  "wayland-protocols",
  "zed-editor",

  -- CAD, graphics, office and TeX
  "biber",
  "libreoffice",
  "texliveFull",

  -- Virtualisation and containers
  "distrobox",
  "docker-compose",
  -- "guestfs-tools",
  "libguestfs",
  -- "podman",
  -- "podman-desktop",
  "qemu",
  "swtpm",
  "virt-manager",

  -- Gaming
  "gamescope",
  "gamemode",
  "heroic",
  "mangohud",
  "mangojuice",
  "moonlight-qt",
  "parsec-bin",
  "protontricks",
  "steam",
  "sunshine",
  "vkd3d",
  "wineWow64Packages.stable",
  "winetricks",

  "intel-compute-runtime",
  "intel-media-driver",
  "lact",
  "libva-utils",
  "openblas",
  "renderdoc",
  "vulkan-loader",
  "vulkan-tools",
  "vulkan-utility-libraries",
  "vulkan-validation-layers",
  "vulkan-headers",

  "ggml",
  "gobject-introspection",
  "librepods",
  "xwayland",
  "pciutils",
  "lua",
  "luafilesystem",
}

packages[#packages + 1] = pythonEnv

local cfg = nix.config()
cfg.environment.systemPackages = nix.pkgs_list(pkgs, packages)



return cfg
