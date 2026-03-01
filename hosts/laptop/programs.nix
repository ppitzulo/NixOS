{ config, pkgs, ... }:

{
  imports = [
    ../../home/programs/vscode.nix
  ];


  home.packages = with pkgs; [
    yakuake
  ];

  home.stateVersion = "25.05";
}
