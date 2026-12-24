{ config, pkgs, lib, llmAgentPkgs, ... }:

{
  home.packages = (with pkgs; [
    # CLI tools
    ripgrep
    fd
    bat
    eza
    jq
    fzf
    delta
    difftastic
    ast-grep
    tokei
    (runCommand "vale-3.33.1" { } ''
      mkdir -p $out/bin
      tar -xzf ${fetchurl {
        url = "https://github.com/vale-cli/vale/releases/download/v3.33.1/vale_3.33.1_Linux_64-bit.tar.gz";
        sha256 = "72ea3b5b3fd73a06c036e30327feba0d0f90b76bb0921164be389f3feeea6bf1";
      }} -C $out/bin vale
    '')
    dust
    hyperfine
    gh
    git-lfs
    unzip
    zip
    curl
    wget

    # Languages (global defaults)
    python312
    uv
    nodejs_24
    bun

    # Neovim deps
    gcc
    tree-sitter

    # Kubernetes
    kubectl

    # Other
    tailscale
    ffmpeg
    typst
    libnotify
    xclip
    xdotool
    openscad

    # Fonts
    nerd-fonts.hack
  ]) ++ [
    llmAgentPkgs.claude-code
    llmAgentPkgs.ccusage
    llmAgentPkgs.codex
    llmAgentPkgs.opencode2
    llmAgentPkgs.orca
  ];
}
