 { config, lib, pkgs, ... }:
{
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    wget curl
    # shell utilities
    zsh hyfetch fastfetch fzf direnv plocate
    # Desktop Environment
    kdePackages.kwallet kdePackages.systemsettings kdePackages.plasma-login-manager kdePackages.xdg-desktop-portal-kde cliphist
    waybar wl-clipboard hyprlock grim swappy rofi
    # Basic utilities
    alacritty kdePackages.dolphin firefox kdePackages.kate keepassxc calibre
    # Development/Making
    vscodium emacs obs-studio orca-slicer git nixfmt ripgrep freecad kicad wakatime-cli
     
    # Communication
    element-desktop slack thunderbird
  ];
  nixpkgs.config.allowUnfree = true;

}