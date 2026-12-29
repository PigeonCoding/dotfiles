local nix = require("lua2nix")

local config = nix.arg("config")
local lib = nix.arg("lib")
local pkgs = nix.arg("pkgs")

-- Resolve a dotted Nix attribute path below pkgs at generation time.
local function p(path)
  local value = pkgs
  for segment in path:gmatch("[^%.]+") do
    value = value[segment]
  end
  return value
end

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
  p("autoconf"),
  p("automake"),
  p("binutils"),
  p("bison"),
  p("flex"),
  p("gcc"),
  p("gettext"),
  p("gnumake"),
  p("libtool"),
  p("m4"),
  p("patch"),
  p("pkg-config"),

  -- CLI and system tools
  p("aria2"),
  p("arp-scan"),
  p("bc"),
  p("btop"),
  p("calc"),
  p("cloc"),
  p("cmatrix"),
  p("cowsay"),
  p("ctags"),
  p("dysk"),
  p("eza"),
  p("fastfetch"),
  p("fatsort"),
  p("foremost"),
  p("fzf"),
  p("git"),
  p("github-cli"),
  p("go"),
  p("helix"),
  p("htop"),
  p("inetutils"),
  p("iotop-c"),
  p("jq"),
  p("lazygit"),
  p("man-db"),
  p("nano"),
  p("nload"),
  p("nmap"),
  p("onefetch"),
  p("pstoedit"),
  p("sccache"),
  p("smartmontools"),
  p("sysstat"),
  p("tree"),
  p("uv"),
  p("vim"),
  p("wget"),
  p("zip"),
  p("zsh"),

  -- Hardware, disks, network and firmware tools
  p("bluez"),
  p("bluez-tools"),
  config.boot.kernelPackages.cpupower,
  p("cups"),
  p("cups-pk-helper"),
  p("dnsmasq"),
  p("dosfstools"),
  p("efibootmgr"),
  p("ethtool"),
  p("evtest"),
  p("exfatprogs"),
  p("iw"),
  p("level-zero"),
  p("lvm2"),
  p("netcat-openbsd"),
  p("ntfs3g"),
  p("perf"),
  p("powertop"),
  p("radvd"),
  p("samba"),
  p("sof-firmware"),
  p("speedtest-go"),
  p("testdisk"),
  p("usb-modeswitch"),
  p("wirelesstools"),
  p("wl-clipboard"),
  p("wtype"),
  p("xdg-utils"),
  p("xhost"),
  p("xinit"),
  p("xvfb"),
  p("yt-dlp"),

  -- KDE applications and desktop extras
  p("fcitx5"),
  p("qt6Packages.fcitx5-configtool"),
  p("kdePackages.ark"),
  p("kdePackages.dolphin"),
  p("kdePackages.fcitx5-qt"),
  p("kdePackages.filelight"),
  p("kdePackages.gwenview"),
  p("kdePackages.kalgebra"),
  p("kdePackages.kalk"),
  p("kdePackages.kate"),
  p("kdePackages.kcalc"),
  p("kdePackages.kdeconnect-kde"),
  p("kdePackages.kdenlive"),
  p("kdePackages.kdialog"),
  p("kdePackages.kget"),
  p("kdePackages.konsole"),
  p("kdePackages.krfb"),
  p("kdePackages.okular"),
  p("kdePackages.partitionmanager"),
  p("kdePackages.skanlite"),
  p("kdePackages.skanpage"),
  p("kdePackages.spectacle"),
  p("kitty"),
  p("konsave"),
  p("networkmanagerapplet"),
  p("qpwgraph"),
  p("wireplumber"),

  -- Fonts
  p("nerd-fonts.fira-code"),
  p("noto-fonts-cjk-sans"),
  p("noto-fonts-cjk-serif"),
  p("scheherazade-new"),

  -- Audio, video and media
  p("gst_all_1.gst-libav"),
  p("gst_all_1.gst-plugins-bad"),
  p("gst_all_1.gst-plugins-base"),
  p("gst_all_1.gst-plugins-good"),
  p("gst_all_1.gst-plugins-ugly"),
  p("libgphoto2"),
  p("libmms"),
  p("libwpg"),
  p("movit"),
  p("mpv"),
  p("rnnoise-plugin"),
  p("rtaudio"),
  p("sox"),
  p("vips"),
  p("vlc"),

  -- Browsers, communication and downloads
  p("discord"),
  p("firefox"),
  p("localsend"),
  p("qbittorrent"),
  p("rquickshare"),
  p("scrcpy"),
  p("syncthing"),
  p("telegram-desktop"),
  p("thunderbird"),
  p("vesktop"),

  -- Development, editors and runtimes
  p("lld"),
  p("mesa"),
  p("meson"),
  p("odin"),
  p("ols"),
  p("opencode"),
  p("php"),
  p("vscodium"),
  p("wayland-protocols"),
  p("zed-editor"),

  -- CAD, graphics, office and TeX
  p("biber"),
  p("libreoffice"),
  p("texliveFull"),

  -- Virtualisation and containers
  p("distrobox"),
  p("docker-compose"),
  p("guestfs-tools"),
  p("libguestfs"),
  p("podman"),
  p("podman-desktop"),
  p("qemu"),
  p("swtpm"),
  p("virt-manager"),

  -- Printing and scanning
  p("foomatic-db"),
  p("foomatic-db-engine"),
  p("foomatic-db-ppds"),
  p("ghostscript"),
  p("gutenprint"),
  p("sane-airscan"),
  p("simple-scan"),
  p("system-config-printer"),

  -- Gaming
  p("gamescope"),
  p("gamemode"),
  p("heroic"),
  p("mangohud"),
  p("mangojuice"),
  p("moonlight-qt"),
  p("parsec-bin"),
  p("protontricks"),
  p("steam"),
  p("sunshine"),
  p("vkd3d"),
  p("wineWow64Packages.stable"),
  p("winetricks"),

  -- Graphics, NVIDIA and compute
  p("cudaPackages.cuda_cudart"),
  p("cudaPackages.cuda_nvcc"),
  p("cudaPackages.cudatoolkit"),
  p("intel-compute-runtime"),
  p("intel-media-driver"),
  p("lact"),
  p("libva-utils"),
  p("openblas"),
  p("renderdoc"),
  p("vulkan-loader"),
  p("vulkan-tools"),
  p("vulkan-utility-libraries"),
  p("vulkan-validation-layers"),
  p("vulkan-headers"),

  -- Libs / misc from Arch list
  p("ggml"),
  p("gobject-introspection"),
  p("librepods"),
  p("xwayland"),
  p("pciutils"),
  p("lua")
}

packages[#packages + 1] = pythonEnv

local cfg = nix.config()
cfg.environment.systemPackages = lib.unique(nix.list(packages))

return cfg
