{
  config,
  pkgs,
  lib,
  username,
  homeDirectory,
  pkgs-unstable,
  ...
}:

let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
in
{
  home.username = username;
  home.homeDirectory = homeDirectory;
  home.stateVersion = "26.05";

  nixpkgs.config.allowUnfree = true;

  catppuccin.autoEnable = true;

  home.packages = with pkgs; [
    fish
    eza
    sccache
    bat
    curlie
    zoxide
    cloc
    fzf
    yazi
    cowsay
    fd
    github-cli
    ripgrep
    broot
    skim
    wget
    sd
    xcp
    lazygit
    htop
    #(pkgs.python313.withPackages (ps: [
    #  ps.libtmux
    #  ps.hidapi
    #  ps.pip
    #]))
    #pkgs-unstable.tmux
    zellij
    nixfmt
    fastfetch
    watchexec
    chezmoi
    bash-language-server
    pkgs.dwt1-shell-color-scripts
  ];

  programs.direnv = {
    enable = true;
    enableZshIntegration = false;
    enableFishIntegration = false;
    nix-direnv.enable = true;
    config = {
      global.hide_env_diff = true;
      global.log_filter = "^$";
    };
  };
  programs.direnv-instant.enable = true;
  programs.direnv-instant.enableFishIntegration = false;

  programs.starship = {
    enable = true;
  };

  programs.zellij = {
    enable = true;
    settings = {
      theme = "catppuccin-mocha";
      default_shell = "${pkgs.fish}/bin/fish";
      env.fish_trace = "";
    };
    extraConfig = ''
      keybinds preset="default" primary="Alt" secondary="Alt Shift" {
          normal {
              bind "Alt Left" { MoveFocus "Left"; }
              bind "Alt Down" { MoveFocus "Down"; }
              bind "Alt Up" { MoveFocus "Up"; }
              bind "Alt Right" { MoveFocus "Right"; }
              bind "Alt Tab" { GoToNextTab; }
              bind "Alt Shift Tab" { GoToPreviousTab; }
              bind "Alt 1" { GoToTab 1; }
              bind "Alt 2" { GoToTab 2; }
              bind "Alt 3" { GoToTab 3; }
              bind "Alt 4" { GoToTab 4; }
              bind "Alt 5" { GoToTab 5; }
              bind "Alt 6" { GoToTab 6; }
              bind "Alt 7" { GoToTab 7; }
              bind "Alt 8" { GoToTab 8; }
              bind "Alt 9" { GoToTab 9; }
              bind "Alt 0" { GoToTab 10; }
              bind "Alt f" { ToggleFocusFullscreen; }
              bind "Alt w" { SwitchToMode "Pane"; }
              bind "Alt r" { SwitchToMode "Resize"; }
          }
          pane {
              bind "Left" { NewPane "Left"; SwitchToMode "Normal"; }
              bind "Down" { NewPane "Down"; SwitchToMode "Normal"; }
              bind "Up" { NewPane "Up"; SwitchToMode "Normal"; }
              bind "Right" { NewPane "Right"; SwitchToMode "Normal"; }
              bind "Enter" { NewPane; SwitchToMode "Normal"; }
              bind "t" { BreakPane; SwitchToMode "Normal"; }
          }
          scroll {
              unbind "Ctrl c";
              unbind "Ctrl f";
              unbind "Ctrl b";
              bind "Alt c" { ScrollToBottom; SwitchToMode "Normal"; }
              bind "Alt f" { PageScrollDown; }
              bind "Alt Shift b" { PageScrollUp; }
          }
          search {
              unbind "Ctrl c";
              unbind "Ctrl f";
              unbind "Ctrl b";
              bind "Alt c" { ScrollToBottom; SwitchToMode "Normal"; }
              bind "Alt f" { PageScrollDown; }
              bind "Alt Shift b" { PageScrollUp; }
          }
          entersearch {
              unbind "Ctrl c";
              bind "Alt c" { SwitchToMode "Scroll"; }
          }
          renametab {
              unbind "Ctrl c";
              bind "Alt c" { SwitchToMode "Normal"; }
          }
          renamepane {
              unbind "Ctrl c";
              bind "Alt c" { SwitchToMode "Normal"; }
          }
          renamesession {
              unbind "Ctrl c";
              bind "Alt c" { SwitchToMode "Normal"; }
          }
          resize {
              bind "h" { Resize "Increase Left"; }
              bind "j" { Resize "Increase Down"; }
              bind "k" { Resize "Increase Up"; }
              bind "l" { Resize "Increase Right"; }
              bind "Enter" "Esc" { SwitchToMode "Normal"; }
          }
      }
    '';
  };

  programs.home-manager.enable = true;

  home.sessionVariables = {
    EDITOR = "nvim";
    ISNIXSHELL = "yes";
    # attempted copypaste fix
    NIXOS_OZONE_WL = "1";
  };
}
