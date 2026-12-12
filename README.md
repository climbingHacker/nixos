# NixOS configurations

These are my(climbingHackers) personal nix configs.

## Repository structure

```none
/etc/nixos
├── flake.nix                   # Flake inputs and nixosConfigurations.mattisburg
├── configuration.nix           # everything else
├── hardware-configuration.nix  # Hardware specific config
├── packages.nix                # System packages
├── services.nix                # Services, firewall, and libinput
├── user-env.nix                # user enviroment like DEs and stuff
├── os-prober-btrfs.nix         # os prober patching from AUR
└── README.md
```
## Screenshots
![First  demo screenshot](demo/screenshot-1.png)
![Second demo screenshot](demo/screenshot-2.png)


## What is in each file

### `flake.nix`

- `niri` = `epireyn/niri-flake`
- `slick` = `3kh0/slick`
- `ytm-player` = `peternaame-boop/ytm-player`
- `os-prober-btrfs`  AUR source `os-prober-btrfs.nix`
- `configuration.nix`

### `configuration.nix`

- DNS servers `192.168.188.77`(pi-hole) and `1.1.1.1`
- NetworkManager
- Time zone, locale `en`, keymap `de`
- Bluetooth
- Flakes and `nix-command` enabled
- Zsh as default shell;
- User `mika` with sudo `NOPASSWD`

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
- XDG desktop portals (KDE and GTK)
- niri
- Plasma 6 `kde-plasma.nix`
- Font config imported from arch
- Shell aliases

### `os-prober-btrfs.nix`

AUR `os-prober-btrfs` patches applied on nix,
to detect Btrfs installations.

## Usage

Once booted up and logged in run either `niri-session`(WIP) or `startplasma-wayland`

### if running nixos

Copy the files to `/etc/nixos/` and change `system.stateVersion` accordingly. Then run `sudo nixos-rebuild switch --flake /etc/nixos` as root to apply the config future rebuilds can be done using the rebuild alias.

### if running another linux distribution

- use a vm
- checkout the vm branch and run `nix-build '<nixpkgs/nixos>' -A vm -I nixpkgs=channel:nixos-24.05 -I nixos-config=./configuration.nix` and then `./result/bin/run-mattisburg-vm`
- install nixos
