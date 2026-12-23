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
    "elm"
    "html"
    "css"
    "swift"
    "tsx"
    "typescript"
    "toml"
    "yaml"
    "vim"
    "vimdoc"
    "markdown"
    "markdown_inline"
  ];
  treesitter = pkgs.vimPlugins.nvim-treesitter.withPlugins (
    parsers: map (language: parsers.${language}) treesitter-languages
  );
  pluginEntry = plugin: {
    key = plugin.outPath;
    inherit plugin;
  };
  treesitter-runtime = pkgs.symlinkJoin {
    name = "nvim-treesitter-runtime";
    paths = map (entry: entry.plugin) (
      builtins.genericClosure {
        startSet = [ (pluginEntry treesitter) ];
        operator = entry: map pluginEntry (entry.plugin.dependencies or [ ]);
      }
    );
  };

  neovim-unwrapped = pkgs.neovim-unwrapped.overrideAttrs (
    _:
    {
      # Nixpkgs 26.11's Tree-sitter Markdown tests expect a node shape no longer emitted by its pinned grammar.
      doCheck = false;
    }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
      dontFixup = true;
    }
  );
  treesitter-wrapper-args = [
    "--set"
    "NVIM_TREESITTER_RUNTIME"
    "${treesitter-runtime}"
  ];
  nvim-package =
    if pkgs.stdenv.hostPlatform.isDarwin then
      pkgs.symlinkJoin {
        name = "neovim-${neovim-unwrapped.version}";
        paths = [ neovim-unwrapped ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          wrapProgram "$out/bin/nvim" ${lib.escapeShellArgs treesitter-wrapper-args}
        '';
      }
    else
      pkgs.wrapNeovim neovim-unwrapped { wrapperArgs = treesitter-wrapper-args; };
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
