{
  config,
  pkgs,
  pkgs-unstable,
  lib,
  ...
}:
let
  treesitter-languages = [
    "c"
    "cpp"
    "haskell"
    "javascript"
    "lua"
    "nix"
    "rust"
    "swift"
    "tsx"
    "typescript"
    "toml"
    "yaml"
    "vim"
    "vimdoc"
    "markdown"
  ];
  selected-treesitter-parsers = lib.getAttrs treesitter-languages pkgs.vimPlugins.nvim-treesitter.parsers;

  neovim-unwrapped-base = pkgs.neovim-unwrapped.overrideAttrs (
    _:
    {
      # Nixpkgs 26.11's Tree-sitter Markdown tests expect a node shape no longer emitted by its pinned grammar.
      doCheck = false;
    }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
      dontFixup = true;
    }
  );
  neovim-unwrapped = neovim-unwrapped-base.overrideAttrs (old: {
    treesitter-parsers =
      old.treesitter-parsers // lib.mapAttrs (_: parser: parser.origGrammar) selected-treesitter-parsers;
  });
  nvim-package =
    if pkgs.stdenv.hostPlatform.isDarwin then
      neovim-unwrapped
    else
      pkgs.wrapNeovim neovim-unwrapped { };
in
{
  home.packages = with pkgs; [
    nvim-package
    git
    pkg-config
    fd
    tree-sitter
    haskell-language-server
    rust-analyzer
    nixd
    nixfmt
    lua-language-server
    typescript-language-server
  ];
}
