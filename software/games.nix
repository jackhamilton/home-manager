{
  config,
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:
{
  home.packages =
    (with pkgs; [
      cockatrice
      lutris
      piper
      appimage-run
      rusty-path-of-building
    ])
    ++ [ inputs.jagex-launcher.packages.${pkgs.stdenv.hostPlatform.system}.default ]
    ++ (with pkgs-unstable; [ ]);

  xdg.desktopEntries.awakened-poe-trade = {
    name = "Awakened POE Trade";
    genericName = "POE Trade";
    exec = "${pkgs.appimage-run}/bin/appimage-run /home/jack/Games/awakened-poe-trade.AppImage --enable-features=UseOzonePlatform --ozone-platform=x11";
    terminal = false;
  };

  # xdg.desktopEntries.jagex-launcher = {
  #   name = "Jagex Launcher";
  #   genericName = "Jagex";
  #   exec = "flatpak run com.jagexlauncher.JagexLauncher";
  #   terminal = false;
  # };
}
