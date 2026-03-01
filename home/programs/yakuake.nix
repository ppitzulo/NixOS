systemd.user.services.yakuake = {
    Unit = {
      Description = "Yakuake Drop-down Terminal";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.kdePackages.yakuake}/bin/yakuake";
      Restart = "on-failure";
    };
  };