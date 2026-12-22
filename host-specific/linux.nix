{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  xdg.enable = true;

  xdg.systemDirs.data = [
    "${config.home.profileDirectory}/share"
    "${config.home.homeDirectory}/.local/share/flatpak/exports/share"
    "/var/lib/flatpak/exports/share"
  ];

  wayland.systemd.target = "hyprland-session.target";

  services = {
    hyprpaper = {
      enable = true;
      systemdTarget = "hyprland-session.target";
    };
    hyprsunset = {
      enable = true;
      systemdTarget = "hyprland-session.target";
    };
    swaync.enable = true;
    udiskie = {
      enable = true;
      automount = true;
      notify = true;
      settings = {
        # workaround for
        # https://github.com/nix-community/home-manager/issues/632
        program_options = {
          # replace with your favorite file manager
          file_manager = "${pkgs.nautilus}/bin/nautilus";
        };
      };
    };
  };

  home.sessionVariables = {
    ANKI_WAYLAND = 1;
    QT_QUICK_CONTROLS_STYLE = "Fusion";
    QT_QPA_PLATFORMTHEME = "qt6ct";
  };

  # hack, associates bitwarden with discord's webauthn discovery
  home.file.".config/discord/NativeMessagingHosts/com.8bit.bitwarden.json".text =
    builtins.toJSON {
      name = "com.8bit.bitwarden";
      description = "Bitwarden desktop <-> browser bridge";
      path = "${pkgs.bitwarden-desktop}/libexec/desktop_proxy";
      type = "stdio";
      allowed_origins = [
        "chrome-extension://nngceckbapebfimnlniiiahkandclblb/"
      ];
    };

  home.packages =
    (with pkgs; [
      pkgs.kdePackages.kdeconnect-kde
      brightnessctl
      dua
      xclip
      nautilus
      autotiling
      bazelisk
      bitwarden-menu
      bitwarden-cli
      bitwarden-desktop
      cifs-utils
      samba4Full
      cliphist
      playerctl
      dconf-editor
      dpkg
      dunst
      evince
      file-roller
      flameshot
      baobab
      fuzzel
      gamescope
      gammastep
      grim
      inetutils
      libnotify
      lutris
      lxappearance
      mangohud
      mimeo
      neomutt
      networkmanager
      networkmanagerapplet
      perf
      nushell
      nwg-bar
      nwg-displays
      nwg-wrapper
      orca
      pamixer
      pavucontrol
      waybar
      wireplumber
      proton-vpn
      qmk
      qemu
      rofi
      ruby
      python3
      slurp
      wlsunset
      wofi
      xdg-desktop-portal
      xdg-desktop-portal-wlr
      xdg-terminal-exec
      waypaper
      udiskie
      grimblast
      wl-clipboard
      wtype
      go
      wiper
    ])
    ++ (with pkgs-unstable; [
      papirus-icon-theme
    ]);
}
