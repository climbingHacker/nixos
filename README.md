# NixOS configuration — `mattisburg`

Personal flake-based NixOS configuration for the host `mattisburg`.

## Repository structure

```
/etc/nixos
├── flake.nix                   # Flake inputs and nixosConfigurations.mattisburg
├── flake.lock                  # Pinned input revisions
├── configuration.nix           # Main system configuration
├── hardware-configuration.nix  # Generated hardware, disk, and boot setup
├── packages.nix                # System packages
├── services.nix                # Enabled services and firewall
├── user-env.nix                # User session environment and fonts
└── README.md
```

## What is in each file

### `flake.nix`

Defines the `mattisburg` configuration for `x86_64-linux` and its inputs:

- `nixpkgs` — `nixos-unstable`
- `niri` — `epireyn/niri-flake`, with `programs.niri.package` set to
  `pkgs.niri-unstable`
- `slick` — `3kh0/slick`, installed as a system package

`./configuration.nix` is the only local module imported here; it in turn
imports the other files.

### `configuration.nix`

General system settings:

- Imports `hardware-configuration.nix`, `packages.nix`, `user-env.nix`, and
  `services.nix`
- Hostname `mattisburg`, time zone `Europe/Berlin`, locale `en_US.UTF-8`,
  console keymap `de`
- NetworkManager
- Flakes and `nix-command`
- niri and Plasma Login Manager
- Fontconfig defaults (sans-serif, serif, monospace, emoji)
- libinput
- Zsh as default shell; user `mika` in `wheel`
- `system.stateVersion = "26.05"`

### `hardware-configuration.nix`

Generated machine-specific setup:

- GRUB with EFI and `useOSProber`
- Kernel modules (`xhci_pci`, `nvme`, `usbhid`, `rtsx_pci_sdmmc`,
  `kvm-intel`)
- Btrfs `/` on subvolume `@` with `noatime` and `zstd` compression
- FAT32 `/boot`
- `/home` on a LUKS volume unlocked via FIDO2 (`fido2-device=auto`)
- Wi-Fi profile `gfb-guests`
- No swap
- Intel microcode updates

### `packages.nix`

System packages, grouped by purpose:

- Shell utilities: Zsh, fastfetch, fzf, direnv
- Desktop: KDE wallet/settings/login manager, xdg-desktop-portal-kde,
  cliphist, Waybar, wl-clipboard, hyprlock, grim, swappy, Rofi
- Applications: Alacritty, Dolphin, Firefox, Kate, KeePassXC, Calibre,
  opencode
- Development/creation: VS Codium, Emacs, OBS Studio, OrcaSlicer, Git,
  nixfmt, ripgrep
- Communication: Element, Slack, Thunderbird

Also sets `nixpkgs.config.allowUnfree = true`.

### `services.nix`

- Enables OpenSSH
- Disables the firewall

### `user-env.nix`

- Session variables `NIXOS_OZONE_WL` and `ELECTRON_OZONE_PLATFORM_HINT`
- niri systemd user service drop-in
- Font packages (Noto, DejaVu, Liberation, Fira Code, JetBrains Mono Nerd
  Font, Font Awesome, and others)
