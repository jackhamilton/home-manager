{ pkgs, ... }:
let
  graphicalService = description: command: {
    Unit = {
      Description = description;
      After = [ "graphical-session.target" ];
      PartOf = [ "hyprland-session.target" ];
    };
    Service = {
      ExecStart = command;
      Restart = "on-failure";
      RestartSec = "2s";
    };
    Install.WantedBy = [ "hyprland-session.target" ];
  };
in
{
  xdg.configFile."systemd/user/hyprland-session.target.d/xdg-autostart.conf".text = ''
    [Unit]
    Wants=xdg-desktop-autostart.target
  '';

  systemd.user.services = {
    waypaper-restore = {
      Unit = {
        Description = "Restore the selected Waypaper wallpaper";
        After = [
          "graphical-session.target"
          "hyprpaper.service"
        ];
        Requires = [ "hyprpaper.service" ];
        PartOf = [ "hyprland-session.target" ];
      };
      Service = {
        Type = "oneshot";
        ExecStart = "${pkgs.waypaper}/bin/waypaper --restore";
      };
      Install.WantedBy = [ "hyprland-session.target" ];
    };

    waybar = graphicalService "Waybar status bar" "${pkgs.waybar}/bin/waybar";
    hyprpolkitagent = graphicalService "Hyprland polkit authentication agent" "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
    wl-paste-text = graphicalService "X link clipboard watcher" "${pkgs.wl-clipboard}/bin/wl-paste --type text --watch %h/.config/clipfix.sh";
    wl-paste-text-history = graphicalService "Clipboard text history watcher" "${pkgs.wl-clipboard}/bin/wl-paste --type text --watch ${pkgs.cliphist}/bin/cliphist store";
    wl-paste-image = graphicalService "Clipboard image history watcher" "${pkgs.wl-clipboard}/bin/wl-paste --type image --watch ${pkgs.cliphist}/bin/cliphist store";
  };
}
