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

  # Waybar's Hyprland workspace taskbar looks up the window class as a desktop
  # file ID and reads that entry's Icon. No active XDG entry matches RuneLite's
  # class, so this alias supplies the mapping. NoDisplay prevents a duplicate
  # launcher item; its Exec fallback opens the Jagex Launcher.
  xdg.dataFile."applications/net-runelite-client-RuneLite.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=RuneLite
    Exec=jagex-launcher
    Icon=runelite
    NoDisplay=true
    StartupWMClass=net-runelite-client-RuneLite
  '';

  # Flatpak's Path of Building desktop entry has a different filename from this
  # window class, so Waybar's direct class lookup misses it. This alias maps the
  # class to the exported icon while NoDisplay preserves the existing launcher
  # entry as the only visible app entry.
  xdg.dataFile."applications/rusty-path-of-building-1.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Path of Building
    Exec=flatpak run --branch=stable --arch=x86_64 --command=rusty-path-of-building --file-forwarding community.pathofbuilding.PathOfBuilding poe1 @@u %U @@
    Icon=community.pathofbuilding.PathOfBuilding
    NoDisplay=true
    StartupWMClass=rusty-path-of-building-1
  '';

  # xdg.desktopEntries.jagex-launcher = {
  #   name = "Jagex Launcher";
  #   genericName = "Jagex";
  #   exec = "flatpak run com.jagexlauncher.JagexLauncher";
  #   terminal = false;
  # };
}
