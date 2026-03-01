{ config, pkgs, ... }:

{
  # Docker is technically under the 'virtualisation' tree, not 'services'
  virtualisation.docker = {
    enable = true;
    
    # Good for homelabs: auto-cleanup old images
    autoPrune = {
      enable = true;
      dates = "weekly";
    };
  };

  # You can also add Docker Compose here since it's related
  environment.systemPackages = with pkgs; [
    docker-compose
  ];
}
