{
  lib,
  stdenv,
  fetchurl,
  patchelf,
  glibc,
  libgcc,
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
  version,
  hash,
}:

let
  arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64";
  loader = "${glibc.out}/lib/${
    if stdenv.hostPlatform.isAarch64 then "ld-linux-aarch64.so.1" else "ld-linux-x86-64.so.2"
  }";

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
  libraryPath = lib.makeLibraryPath runtimeLibs;

  tarballName = "MisterDownloadManager-${version}-linux-${arch}.tar.gz";
  dirName = "MisterDownloadManager-${version}-linux-${arch}";
in
stdenv.mkDerivation {
  pname = "misterdownloadmanager";
  inherit version;

  src = fetchurl {
    url = "https://github.com/anefzaoui/misterdownloadmanager/releases/download/v${version}/${tarballName}";
    inherit hash;
  };

  sourceRoot = dirName;
  dontConfigure = true;
  dontBuild = true;
  nativeBuildInputs = [ patchelf ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/applications \
      $out/share/icons/hicolor/256x256/apps \
      $out/share/icons/hicolor/scalable/apps

    # Patch all helper binaries as before
    for name in misterdownloadmanager-cli \
                misterdownloadmanager-mcp misterdownloadmanager-nmhost; do
      patchelf --set-interpreter "${loader}" --set-rpath "${libraryPath}" "$name"
      install -m 755 "$name" "$out/bin/$name"
    done

    # Main binary: install under a private name, then wrap it
    patchelf --set-interpreter "${loader}" --set-rpath "${libraryPath}" \
      misterdownloadmanager
    install -m 755 misterdownloadmanager "$out/bin/.misterdownloadmanager-real"

    cat > "$out/bin/misterdownloadmanager" <<EOF
    #!/bin/sh
    export LD_LIBRARY_PATH="${libraryPath}\''${LD_LIBRARY_PATH:+:\$LD_LIBRARY_PATH}"
    exec "$out/bin/.misterdownloadmanager-real" "\$@"
    EOF
    chmod +x "$out/bin/misterdownloadmanager"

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

  passthru.updateScript = [
    "nix-update"
    "--flake"
    "--version=stable"
    "misterdownloadmanager"
  ];
}
