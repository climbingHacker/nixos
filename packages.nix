 { config, lib, pkgs, nixpkgs-master, ... }:
{
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    wget curl
    # shell utilities
    zsh hyfetch fastfetch fzf direnv sshfs
    # Desktop Environment
    kdePackages.kwallet kdePackages.systemsettings kdePackages.plasma-login-manager kdePackages.xdg-desktop-portal-kde cliphist
    waybar wl-clipboard hyprlock grim swappy rofi xwayland-satellite
    # Basic utilities
    alacritty kdePackages.dolphin firefox kdePackages.kate keepassxc libreoffice-qt go2rtc htop pavucontrol 
    # Communication
    element-desktop thunderbird slack wireguard-tools

    # other stuff
    obs-studio calibre waydroid
    ######################
    # Development/Making #
    ######################

    # Coding
    vscodium emacs
    # Python
    python314 python314Packages.flask python314Packages.ipython
    # Hardware/CAD/3D-Printing
    freecad kicad nixpkgs-master.orca-slicer jq openscad
    # other stuff
    nixfmt ripgrep git wakatime-cli
    # latex
    texliveMedium
  ];
  nixpkgs.config.allowUnfree = true;

}