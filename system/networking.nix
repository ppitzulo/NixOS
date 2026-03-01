{ ... }:

{
 # networking.hostName = "nixos"; # Define your hostname
        networking.networkmanager.enable = true;
        networking = {
                useDHCP = false;
                interfaces.ens18 = {
                        ipv4.addresses = [
                        { address = "192.168.0.106"; prefixLength = 24; }
                        ];
                };
                defaultGateway = "192.168.0.1";
                nameservers = [ "192.168.0.2" "8.8.8.8" ];
        };
}
