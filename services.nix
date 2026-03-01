{ ... }:

{
services.xserver.enable = false;
services.vscode-server.enable = true;
services.openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = true;
        PermitRootLogin = "no";
      };
};
}
