{
  lib,
  stdenv,
  writeShellScriptBin,
  glibc,
  libgcc,
  gnutar,
  gzip,
  curl,
  coreutils,
  findutils,
  patchelf,
  gtk3,
  libGL,
  libxkbcommon,
  wayland,
  libX11,
  libXcursor,
  libXrandr,
  libXi,
  libXext,
  libXrender,
  libXfixes,
  libxcb,
  fontconfig,
  freetype,
  vulkan-loader,
  ...
}:

let
  arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64";
  loader = "${glibc.out}/lib/${if stdenv.hostPlatform.isAarch64 then "ld-linux-aarch64.so.1" else "ld-linux-x86-64.so.2"}";

  # The release binary needs GTK/GL/Wayland/X11/xkbcommon and friends at
  # runtime (most are dlopen'd), plus the newer glibc/libstdc++ from nixpkgs.
  runtimeLibs = [
    glibc.out
    libgcc
    stdenv.cc.cc.lib
    gtk3
    libGL
    libxkbcommon
    wayland
    libX11
    libXcursor
    libXrandr
    libXi
    libXext
    libXrender
    libXfixes
    libxcb
    fontconfig
    freetype
    vulkan-loader
  ];
  libraryPath = "${lib.makeLibraryPath runtimeLibs}:/run/opengl-driver/lib";

  # No version is pinned: every launch asks GitHub for the latest release tag
  # (via the releases/latest redirect, so no API rate limit), downloads and
  # extracts it into the user's cache if not already there, and runs it.
  # If GitHub can't be reached, the newest cached version is used.
  launcher = writeShellScriptBin "misterdownloadmanager" ''
    set -euo pipefail
    export PATH="${lib.makeBinPath [ curl gnutar gzip coreutils findutils patchelf ]}:$PATH"

    cache_root="''${XDG_CACHE_HOME:-''${HOME:-/tmp}/.cache}/misterdownloadmanager"
    mkdir -p "$cache_root"

    release_url=$(curl -fsSL --silent --show-error --connect-timeout 10 --max-time 30 \
      -o /dev/null -w '%{url_effective}' \
      https://github.com/anefzaoui/misterdownloadmanager/releases/latest 2>/dev/null || true)

    tag=""
    case "$release_url" in
      */tag/v*) tag="''${release_url##*/}" ;;
    esac

    bin=""
    if [ -n "$tag" ]; then
      version="''${tag#v}"
      dir="$cache_root/$version"
      target="$dir/MisterDownloadManager-$version-linux-${arch}"
      bin="$target/misterdownloadmanager"

      if [ ! -x "$bin" ]; then
        tmp=$(mktemp -d "$cache_root/.tmp.XXXXXX")
        cleanup() { rm -rf "$tmp"; }
        trap cleanup EXIT

        base="https://github.com/anefzaoui/misterdownloadmanager/releases/download/$tag"
        tarball="MisterDownloadManager-$version-linux-${arch}.tar.gz"

        echo "misterdownloadmanager: downloading $version..." >&2
        curl -fsSL --retry 3 --connect-timeout 15 -o "$tmp/$tarball" "$base/$tarball"
        if curl -fsSL -o "$tmp/SHA256SUMS.txt" "$base/SHA256SUMS.txt"; then
          (cd "$tmp" && grep "  $tarball\$" SHA256SUMS.txt | sha256sum -c - >/dev/null)
        fi

        tar -xzf "$tmp/$tarball" -C "$tmp"

        # Make the downloaded ELF binaries runnable with NixOS's dynamic loader
        # and library paths (and keep /proc/self/exe pointing at the real
        # binary, so MDM can still find its sibling helper programs).
        for name in misterdownloadmanager misterdownloadmanager-cli \
          misterdownloadmanager-mcp misterdownloadmanager-nmhost; do
          patchelf \
            --set-interpreter "${loader}" \
            --set-rpath "${libraryPath}" \
            "$tmp/MisterDownloadManager-$version-linux-${arch}/$name"
        done

        mkdir -p "$dir"
        rm -rf "$target"
        mv "$tmp/MisterDownloadManager-$version-linux-${arch}" "$target"
        rm -rf "$tmp"
        trap - EXIT
      fi
    else
      # Offline: fall back to the newest cached release.
      bin=$(find "$cache_root" -type f -name misterdownloadmanager \
        -path "*/MisterDownloadManager-*-linux-${arch}/misterdownloadmanager" \
        2>/dev/null | sort -V | tail -n 1 || true)
    fi

    if [ -z "$bin" ] || [ ! -x "$bin" ]; then
      echo "misterdownloadmanager: could not reach GitHub and no cached release was found" >&2
      exit 1
    fi

    # MDM asks package managers whether they own its executable, and otherwise
    # assumes a plain .tar.gz that it may try to overwrite. Present it as a
    # system-managed copy so it only reports new versions.
    shim_dir="$cache_root/.bin"
    mkdir -p "$shim_dir"
    printf '#!/bin/sh\nexit 0\n' > "$shim_dir/pacman"
    chmod +x "$shim_dir/pacman"
    export PATH="$shim_dir:$PATH"

    exec "$bin" "$@"
  '';
in
stdenv.mkDerivation {
  pname = "misterdownloadmanager";
  version = "latest";

  dontUnpack = true;
  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/applications \
      $out/share/icons/hicolor/256x256/apps \
      $out/share/icons/hicolor/scalable/apps

    install -m 755 ${launcher}/bin/misterdownloadmanager $out/bin/misterdownloadmanager

    install -m 644 ${./misterdownloadmanager.desktop} \
      $out/share/applications/misterdownloadmanager.desktop
    install -m 644 ${./misterdownloadmanager.png} \
      $out/share/icons/hicolor/256x256/apps/misterdownloadmanager.png
    install -m 644 ${./misterdownloadmanager-symbolic.svg} \
      $out/share/icons/hicolor/scalable/apps/misterdownloadmanager-symbolic.svg

    runHook postInstall
  '';

  meta = {
    description = "Mister Download Manager: open-source download manager written in Rust";
    homepage = "https://github.com/anefzaoui/misterdownloadmanager";
    license = lib.licenses.gpl3Plus;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
    mainProgram = "misterdownloadmanager";
  };
}
