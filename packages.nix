 { config, lib, pkgs, ... }:
{
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    wget curl
    # shell utilities
    zsh hyfetch fastfetch fzf direnv
    # Desktop Environment
    kdePackages.kwallet kdePackages.systemsettings kdePackages.plasma-login-manager kdePackages.xdg-desktop-portal-kde cliphist
    waybar wl-clipboard hyprlock grim swappy rofi
    # Basic utilities
    alacritty kdePackages.dolphin firefox kdePackages.kate keepassxc calibre obs-studio
    # Communication
    element-desktop thunderbird slack

    ######################
    # Development/Making #
    ######################

    # Coding
    vscodium emacs -cli 
    # Python
    python314 python314Packages.flask python314Packages.ipython
    # Hardware/CAD/3D-Printing
    freecad kicad orca-slicer
    # other stuff
    nixfmt ripgrep git wakatime
  ];
  nixpkgs.config.allowUnfree = true;

}