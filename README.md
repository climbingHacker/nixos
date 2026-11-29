# NixOS configuration — `mattisburg`

Personal flake-based NixOS configuration for the host `mattisburg`.

## Repository structure

```none
/etc/nixos
├── flake.nix                   # Flake inputs and nixosConfigurations.mattisburg
├── configuration.nix           # Core system, network, Bluetooth, and user settings
├── hardware-configuration.nix  # Generated hardware, disk, boot, and Wi-Fi setup
├── packages.nix                # System packages
├── services.nix                # Services, firewall, and libinput
├── user-env.nix                # Kernel modules, portals, desktop, fonts, and aliases
├── os-prober-btrfs.nix         # Overlay patching os-prober for Btrfs
└── README.md
```

## What is in each file

### `flake.nix`

- `niri` = `epireyn/niri-flake`
- `slick` = `3kh0/slick`
- `ytm-player` = `peternaame-boop/ytm-player`
- `os-prober-btrfs`  AUR source `os-prober-btrfs.nix`
- `configuration.nix`

### `configuration.nix`

Core system settings:

- DNS servers `192.168.188.77`(pi-hole) and `1.1.1.1`
- NetworkManager
- Time zone, locale `en`, keymap `de`
- Bluetooth
- Flakes and `nix-command` enabled
- Zsh as default shell;
- User `mika` in `wheel`
- Passwordless sudo for `mika`
- `system.stateVersion = "26.05"`

Desktop, fonts, portals, and session settings live in `user-env.nix`.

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

- System packages, grouped by purpose
- `nixpkgs.config.allowUnfree = true`.

### `services.nix`

- OpenSSH and `locate`
- go2rtc with GoPro
- Syncthing user service  `mika`
- Disable firewall
- Enables Blueman and touchpad support
  
### `user-env.nix`

- `v4l2loopback` for OBS
- polkit
- `NIXOS_OZONE_WL` and `ELECTRON_OZONE_PLATFORM_HINT` for electro
- XDG desktop portals (KDE and GTK), with GTK handling the file chooser
  under niri
- niri 
- Plasma 6 `kde-plasma.nix`
- Font config imported from arch 
- Shell aliases

### `os-prober-btrfs.nix`

AUR `os-prober-btrfs` patches applied on nix,
to detect Btrfs installations.
