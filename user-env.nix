  { config, lib, pkgs, ... }:
{
  imports = [
    ./kde-plasma.nix
    ./vscode.nix
  ];
  vscodium.user = "mika";
  vscodium.homeDir = "/home/mika";
  vscodium.extensions = with pkgs.vscode-extensions; [
    continue.continue
  ];
  nixpkgs.latestPackages = [
    "codium"
    "vscode-extensions"
  ];

  security.polkit.enable = true;

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
  };
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.kdePackages.xdg-desktop-portal-kde
      pkgs.xdg-desktop-portal-gtk
    ];
    config.niri = {
      "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
    };
  };

  systemd.user.services.niri = {
    overrideStrategy = "asDropin";
    enableDefaultPath = false;
  };

  programs.firefox = {
    enable = true;
  };

  # Enable plasma and niri
  programs.niri.enable = true;


  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      dejavu_fonts
      liberation_ttf
      ttf-bitstream-vera
      fira-code
      fira-code-symbols
      fira-sans
      nerd-fonts.fira-code
      nerd-fonts.jetbrains-mono
      open-sans
      cantarell-fonts
      font-awesome
    ];
  };
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      sansSerif = [
        "Noto Sans"
        "Noto Sans CJK JP"
        "DejaVu Sans"
        "Noto Color Emoji"
      ];

      serif = [
        "Noto Serif"
        "Noto Serif CJK JP"
        "DejaVu Serif"
        "Noto Color Emoji"
      ];

      monospace = [
        "JetBrainsMono Nerd Font"
        "FiraCode Nerd Font"
        "Noto Sans Mono CJK JP"
        "DejaVu Sans Mono"
        "Noto Color Emoji"
      ];

      emoji = [
        "Noto Color Emoji"
      ];
    };
  };

  # shell aliases
  environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake /etc/nixos?submodules=1";
  };

}
