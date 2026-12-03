{
  config,
  pkgs,
  lib,
  username,
  homeDirectory,
  pkgs-unstable,
  inputs,
  ...
}:

let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin or pkgs.stdenv.isDarwin;
in
{
  programs.rex.enable = true;

  home.packages =
    with pkgs;
    [
      imagemagick
      sesh
      hyperfine
      pastel
      watchexec
      lua51Packages.luarocks
      jq
      nodejs
      yt-dlp
      ytarchive
    ]
    ++ lib.optionals isDarwin [
      # MARK: Macos only
    ];
}
