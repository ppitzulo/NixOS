{ config, pkgs, ... }:

{
  imports = [
    ./programs/fzf.nix
    ./programs/tmux.nix
    ./programs/zsh.nix
    ./programs/nvim.nix
    ./programs/git.nix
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
