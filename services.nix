{ ... }:

{
services.xserver.enable = false;
services.openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = true;
        PermitRootLogin = "no";
      };
};
}
