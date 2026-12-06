{pkgs, ...}: {
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  environment.systemPackages = [
    (pkgs.lutris.override {
      steamSupport = false;
      extraPkgs = p: [
        p.wineWow64Packages.stable
        p.winetricks
        p.umu-launcher
      ];
    })
    (pkgs.buildFHSEnv {
      name = "game-run";
      targetPkgs = p:
        with p; [
          libsm
          libice
          libx11
          libxext
          libxrandr
          libxcursor
          libxi
          libxxf86vm
          libxinerama
          openal
          libpulseaudio
          alsa-lib
          libGL
          vulkan-loader
          zlib
          stdenv.cc.cc.lib
          openssl
          curl
          freetype
          fontconfig
          udev
        ];
      multiPkgs = p: [p.libGL p.vulkan-loader];
      runScript = "bash";
    })
    pkgs.protonup-qt
    pkgs.vulkan-tools
  ];
}
