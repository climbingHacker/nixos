{
  description = "NixOS configuration for mattisburg (nixos-unstable)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";
    # maintained fork of sodiboo/niri-flake: libdisplay-info assert fixed,
    # tracks github:niri-wm/niri main, own binary cache
    niri = {
      url = "github:epireyn/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    slick = {
      url = "github:3kh0/slick";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ytm-player.url = "github:peternaame-boop/ytm-player";
    os-prober-btrfs = {
      url = "git+https://aur.archlinux.org/os-prober-btrfs?ref=HEAD";
      flake = false;
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, nixpkgs-master, niri, slick, ytm-player, os-prober-btrfs, home-manager, ... }:
    {
      nixosConfigurations.mattisburg = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          nixpkgs-master = nixpkgs-master.legacyPackages.x86_64-linux;
        };

        modules = [
          niri.nixosModules.niri
          ({ pkgs, ... }: {
            nixpkgs.overlays = [
              niri.overlays.niri
              ytm-player.overlays.default
              (import ./os-prober-btrfs.nix os-prober-btrfs)
            ];
            programs.niri = {
              enable = true;
              package = pkgs.niri-unstable;   # main
            };
            environment.systemPackages = [
              (slick.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
                electronPackage = pkgs.electron_45;
              })
              pkgs.ytm-player
            ];
           })

          ./configuration.nix
          home-manager.nixosModules.default
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              # extraSpecialArgs = { inherit inputs; }; #If you want access to inputs in your home.nix
              users.mika = ./user-cfg/home.nix; # replace <USERNAME> with your actual username
            };
          }
        ];
      };
    };
}
