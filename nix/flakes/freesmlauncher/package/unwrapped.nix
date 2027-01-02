{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  ninja,
  pkg-config,
  jdk17,
  stripJavaArchivesHook,
  scdoc,
  cmark,
  gamemode,
  extra-cmake-modules,
  qtbase,
  qtnetworkauth,
  libarchive,
  qrencode,
  tomlplusplus,
  vulkan-headers,
  zlib,
  libnbtplusplus,
  msaClientID ? null,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "freesmlauncher-unwrapped";
  version = "3.1.0";

  src = fetchFromGitHub {
    owner = "FreesmTeam";
    repo = "FreesmLauncher";
    tag = finalAttrs.version;
    hash = "sha256-kwWeIj0bAyuXjfbtqnAONVYwPTrQlR6lOcu+Jb4F8f0=";
  };

  postUnpack = ''
    rm -rf source/libraries/libnbtplusplus
    ln -s ${libnbtplusplus} source/libraries/libnbtplusplus
  '';

  postPatch = ''
            substituteInPlace launcher/minecraft/ShortcutUtils.cpp \
              --replace-fail '#include <QFileDialog>' \
                '#include <QFileDialog>
    #include <QProcessEnvironment>' \
              --replace-fail 'QApplication::applicationFilePath()' \
                'QProcessEnvironment::systemEnvironment().value("NIX_LAUNCHER_WRAPPER", "${placeholder "out"}/bin/freesmlauncher")'
  '';

  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
    jdk17
    stripJavaArchivesHook
    scdoc
  ];

  buildInputs =
    [
      cmark
      extra-cmake-modules
      qtbase
      qtnetworkauth
      libarchive
      qrencode
      tomlplusplus
      vulkan-headers
      zlib
    ]
    ++ lib.optional stdenv.hostPlatform.isLinux gamemode;

  dontWrapQtApps = true;
  doCheck = true;
  cmakeFlags =
    [
      (lib.cmakeFeature "Launcher_BUILD_PLATFORM" "nix")
    ]
    ++ lib.optionals (msaClientID != null) [
      (lib.cmakeFeature "Launcher_MSA_CLIENT_ID" msaClientID)
    ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      (lib.cmakeFeature "INSTALL_BUNDLE" "nodeps")
      (lib.cmakeFeature "MACOSX_SPARKLE_UPDATE_FEED_URL" "''")
      (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/Applications/")
    ];

  meta = with lib; {
    mainProgram = "freesmlauncher";
    maintainers = with maintainers; [kaeeraa];
    platforms = platforms.linux ++ platforms.darwin;
    description = "Prism Launcher fork aimed to provide a free way to play Minecraft";
    license = licenses.gpl3Only;
    homepage = "https://freesmlauncher.org";
    downloadPage = "https://github.com/FreesmTeam/FreesmLauncher/releases/tag/${finalAttrs.version}";
    changelog = "https://github.com/FreesmTeam/FreesmLauncher/releases/tag/${finalAttrs.version}";
    longDescription = ''
      Freesm Launcher is a custom launcher for Minecraft that allows you
      to easily manage multiple installations of Minecraft at once and login
      with offline account without any restrictions.
    '';
  };
})
