{ pkgs, ... }:

{

  programs.tmux = {
    enable = true;
    clock24 = true;
    mouse = true;
    baseIndex = 1;
    keyMode = "vi";

    # Declarative tmux plugin installation
    plugins = with pkgs.tmuxPlugins; [
      catppuccin
      battery
      cpu
      yank
      resurrect
      continuum
      fzf-tmux-url
      fingers
      extrakto
    ];

    # the big part: your config
    extraConfig = ''
                  unbind r
                  bind r source-file ~/.tmux.conf

                  set -g prefix C-Space
                  setw -g mouse on

                  setw -g mode-style bg=colour18,fg=yellow,bold

                  set -g history-limit 100000
                  set-option -g status-position top
                  set-option -g repeat-time 200
                  setw -g mode-keys vi

                  # Pane movement (vim style)
                  bind-key -r h select-pane -L
                  bind-key -r j select-pane -D
                  bind-key -r k select-pane -U
                  bind-key -r l select-pane -R

                  # Resize panes with Alt + hjkl
                  bind -n M-k resize-pane -U 2
      	    bind -n M-j resize-pane -D 2
                  bind -n M-h resize-pane -L 2
                  bind -n M-l resize-pane -R 2

                  bind-key '|' split-window -h

                  bind-key -r b run-shell "~/.dotfiles/ubin/bpcs.sh"
                  bind-key ! run-shell "tmux select-pane -D; tmux break-pane -d -n _hidden_pane; tmux last-pane"
                  bind-key @ join-pane -s _hidden_pane

                  # Catppuccin theme variables
                  set -g @catppuccin_flavor "mocha"
                  set -g @catppuccin_window_status_style "rounded"
                  set -g @catppuccin_window_number_position "right"
                  set -g @catppuccin_status_modules_right "host session"
                  set -g @catppuccin_status_connect_separator "no"
                  set -g @catppuccin_directory_text "#{pane_current_path}"
                  set -g @catppuccin_window_default_text "#W"
                  set -g @catppuccin_window_current_text "#W"

                  set -g status-left ""
                  set -g status-right "#{E:@catppuccin_status_application}"
                  set -agF status-right "#{E:@catppuccin_status_cpu}"
                  set -ag status-right "#{E:@catppuccin_status_session}"
                  set -ag status-right "#{E:@catppuccin_status_uptime}"

                  run ~/.tmux/plugins/tmux-cpu/cpu.tmux

    '';
  };

}
