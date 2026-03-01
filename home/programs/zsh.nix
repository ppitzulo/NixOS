{ ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [ "git" ];
    };

    shellAliases = {
      ji = "myougiden";
      update = "sudo apt update && sudo apt upgrade";
      vpnc = "sudo wg-quick up peer2";
      vpnd = "sudo wg-quick down peer2";
      vpns = "sudo wg show";
      cdr = "cd ~/Programming/React";
      upgrade = "sudo pacman -Syu";
      cleancache = "sudo pacman -Sc";
      deleteorphans = "pacman -Qtdq | pacman -Rns -";
      enablenow = "sudo systemctl enable --now";
      status = "sudo systemctl status";
      disablenow = "sudo systemctl disable";
      stop = "sudo systemctl stop";
      start = "sudo systemctl start";
      packettracer = ''XDG_CURRENT_DESKTOP=GNOME /opt/packettracer/packettracer %f'';
      ls = "lsd";
      killkde = "login terminate-session";
      listsesh = "loginctl list-sessions";
      nvimk = ''NVIM_APPNAME="nvim-kickstart" nvim'';
    };

    initContent = ''
      # WSL Configs
      if [[ "$HOSTNAME" == "Bocchi" ]]; then
        alias xclip="clip.exe"
        alias windir="cd /mnt/c/Users/pongo"
        alias vlc="/mnt/c/Program\ Files/VideoLAN/VLC/vlc.exe"
      fi

      # PATH additions
      export PATH="$PATH:/home/hidenori/.local/bin"
      export PATH="$PATH:/home/hidenori/.local/ubin"

      # Tilix fix (if you use Tilix)
      if [ $TILIX_ID ] || [ $VTE_VERSION ]; then
        source /etc/profile.d/vte.sh
      fi
    '';
  };

}
