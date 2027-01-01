{ pkgs, ... }:

{
  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [
    # autoconf
    # automake
    # binutils
    # gcc
    # gettext
    # gnumake
    # libtool
    # m4
    # patch
    pkg-config
    aria2
    btop
    # cloc
    # cmatrix
    # cowsay
    dysk
    fastfetch
    inetutils
    pciutils
    usbutils
    lazygit
    nano
    man-db
    tree
    # xdg-utils
    # wireplumber
    ntfs3g
    # networkmanagerapplet
    nerd-fonts.fira-code
    zip
    # wl-clipboard
    vim
    usb-modeswitch
    exfatprogs
    speedtest-go
    samba
    wget
    # libgphoto2
    # libmms
    # libwpg
    # movit
    mpv
    # rtaudio
    # sox
    # vips
    # firefox
    # localsend
    lld
    opencode
    # vscodium
    # wayland-protocols
    # libreoffice
    # xwayland
    # pciutils
    # lua
  ];
}
