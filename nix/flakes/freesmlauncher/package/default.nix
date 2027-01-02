{
  lib,
  stdenv,
  pname ? "freesmlauncher",
  unwrapped,
  addDriverRunpath,
  alsa-lib,
  flite,
  gamemode,
  glfw3-minecraft,
  jdk8,
  jdk17,
  jdk21,
  jdk25,
  qtbase,
  qtimageformats,
  qtsvg,
  qtwayland,
  wrapGAppsHook3,
  wrapQtAppsHook,
  libGL,
  libjack2,
  libpulseaudio,
  libusb1,
  libx11,
  libxcursor,
  libxext,
  libxrandr,
  libxxf86vm,
  openal,
  pciutils,
  pipewire,
  udev,
  vulkan-loader,
  wayland,
  xrandr,
  jdks ? [
    jdk25
    jdk21
    jdk17
    jdk8
  ],
  controllerSupport ? stdenv.hostPlatform.isLinux,
  gamemodeSupport ? stdenv.hostPlatform.isLinux,
  textToSpeechSupport ? stdenv.hostPlatform.isLinux,
}:
assert lib.assertMsg (
  controllerSupport -> stdenv.hostPlatform.isLinux
) "controllerSupport only has an effect on Linux.";
assert lib.assertMsg (
  textToSpeechSupport -> stdenv.hostPlatform.isLinux
) "textToSpeechSupport only has an effect on Linux."; let
  runtimeLibs =
    [
      (lib.getLib stdenv.cc.cc)
      glfw3-minecraft
      openal
      alsa-lib
      libjack2
      libpulseaudio
      pipewire
      libGL
      libx11
      libxcursor
      libxext
      libxrandr
      libxxf86vm
      wayland
      udev # OSHI
      vulkan-loader # LWJGL/VulkanMod
    ]
    ++ lib.optional textToSpeechSupport flite
    ++ lib.optional gamemodeSupport gamemode.lib
    ++ lib.optional controllerSupport libusb1;

  # lspci is used for hardware detection, xrandr by LWJGL 2/3.
  runtimePrograms = [
    pciutils
    xrandr
  ];
in
  stdenv.mkDerivation (finalAttrs: {
    inherit pname unwrapped;
    inherit (unwrapped) version meta;

    nativeBuildInputs = [
      wrapQtAppsHook
      wrapGAppsHook3
    ];
    buildInputs =
      [
        qtbase
        qtimageformats
        qtsvg
      ]
      ++ lib.optional stdenv.hostPlatform.isLinux qtwayland;

    dontUnpack = true;
    installPhase = ''
      runHook preInstall
      cp -r "$unwrapped" "$out"
      runHook postInstall
    '';

    preFixup = ''
      gappsWrapperArgsHook
      qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
    '';

    postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
      mkdir -p $out/bin
      ln -s $out/Applications/FreesmLauncher.app/Contents/MacOS/freesmlauncher $out/bin/freesmlauncher
    '';

    qtWrapperArgs =
      [
        "--set"
        "NIX_LAUNCHER_WRAPPER"
        "${placeholder "out"}/bin/freesmlauncher"
        "--prefix"
        "FREESMLAUNCHER_JAVA_PATHS"
        ":"
        "${lib.makeSearchPath "bin/java" jdks}"
      ]
      ++ lib.optionals stdenv.hostPlatform.isLinux [
        "--set"
        "LD_LIBRARY_PATH"
        "${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
        "--prefix"
        "PATH"
        ":"
        "${lib.makeBinPath runtimePrograms}"
      ];
  })
