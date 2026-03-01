# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../../services.nix
    ../../home
    ../../system/networking.nix
    ../../system/virtualisation.nix
  ];

  environment.variables.EDITOR = "nvim";

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  nix.settings.experimental-features = [ "nix-command" "flakes"];

  services.xserver.enable = true;

  services.displayManager.sddm.enable = true;
  services.displayManager.plasma6.enable = true;

  services.displayManager.sddm.wayland.enable = true;

  services.displayManager.defaultSession = "plasma";
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  }


  users.users.hidenori = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "video"
      "audio"
      "networkmanager"
      "docker"
    ];
    shell = pkgs.zsh;
    home = "/home/hidenori";
  };
  time.timeZone = "America/New_York";

  # Configure keymap in X11
  services.xserver.xkb.layout = "us";

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    restic
    smartmontools
    lm_sensors
    hdparm
    kitty.terminfo
    home-manager
  ];

  programs.zsh.enable = true;

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
	stdenv.cc.cc
	  zlib
	  fuse3
	  icu
	  nss
	  openssl
	  curl
	  expat
	  # Add other libraries here if specific extensions fail
	];

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "25.05"; # Did you read the comment?

}
