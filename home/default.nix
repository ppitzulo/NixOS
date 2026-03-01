{ config, pkgs, ... }:

{
  home-manager.users.hidenori = import ./hidenori.nix;
  
  # Optional: This allows home-manager to use your system-level 
  # nixpkgs config (like allowUnfree = true)
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
}
