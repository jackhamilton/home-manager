{
  config,
  lib,
  pkgs,
  ...
}:
let
  swayncTheme = pkgs.substitute {
    src = "${config.catppuccin.sources.swaync}/${config.catppuccin.flavor}.css";
    substitutions = [
      "--replace-warn"
      "Ubuntu Nerd Font"
      config.catppuccin.swaync.font
    ];
  };
in
{
  services.swaync.style = lib.mkForce ''
    @import url("${swayncTheme}");

    :root {
      --notification-app-icon-size: 48px;
    }
  '';
}
