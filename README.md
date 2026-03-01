# nixos-configs

My personal NixOS configuration files. Currently a work in progress expect this to change wildly as I try to migrate different things from my typical Arch setup. There are currently two hosts supported, a server, and a laptop.

## Structure

```
.
├── hosts/        # Per-machine configurations
├── modules/      # Reusable NixOS modules
└── home/         # Home Manager configurations
```

> ⚠️ Structure may not reflect actual layout — update as needed.

## Usage
I currently have my config stored in my .config folder and just symlink it to /etc/nixos

```bash
# Rebuild and switch
sudo nixos-rebuild switch --flake ~/.config/nixos/#<hostname>
```

## Notes

- These configs are personal and opinionated
- Things may be broken at any given time
- Use at your own risk

## TODO

- [ ] Clean up and document modules
- [ ] Add more hosts
- [ ] Make the laptop host more like a laptop host and less like a desktop host
