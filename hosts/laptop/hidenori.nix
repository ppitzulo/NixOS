{ config, pkgs, ... }:

{
  imports = [
    ../../home/programs/fzf.nix
    ../../home/programs/tmux.nix
    ../../home/programs/zsh.nix
    ../../home/programs/nvim.nix
    ../../home/programs/git.nix
    ./programs.nix
  ];

    home.username = "hidenori";
    home.homeDirectory = "/home/hidenori";

    home.packages = with pkgs; [
    wget
    tmux
    fzf
    ripgrep
    lsd
    lazygit
    fd
    vim
    zsh
    python3
    fastfetch
    tree-sitter
    nodejs
    htop
    gcc
    binutils
    cmake
    nixfmt-rfc-style
    tree
  ];
  home.stateVersion = "25.05";

}
