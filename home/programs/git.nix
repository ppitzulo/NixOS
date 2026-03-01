{ ... }:

{
  programs.git = {
    enable = true;
    extraConfig = {
      user = {
        name = "Peter Pitzulo";
        email = "ppitzulo@protonmail.com";
      };
      init.defaultBranch = "main";
    };
  };
}
