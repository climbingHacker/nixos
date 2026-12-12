 { config, lib, pkgs, nixpkgs-master, ... }:
{
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
  programs.firefox = {
    enable = true;
    autoConfig = ''
      lockPref("browser.nova.enabled", false);
      lockPref("browser.newtabpage.activity-stream.nova.enabled", false);
    '';
  };
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    wget curl
    # shell utilities
    zsh hyfetch fastfetch fzf direnv sshfs
    # Desktop Environment
    kdePackages.kwallet kdePackages.systemsettings kdePackages.plasma-login-manager kdePackages.xdg-desktop-portal-kde cliphist
    waybar wl-clipboard hyprlock grim swappy rofi xwayland-satellite waypipe fnott
    # Basic utilities
    alacritty kdePackages.dolphin chromium kdePackages.kate keepassxc libreoffice-qt go2rtc htop pavucontrol cups
    # Communication
    element-desktop fluffychat thunderbird slack wireguard-tools

    # other stuff
    obs-studio calibre waydroid krita
    ######################t
    # Development/Making #
    ######################

    # Coding
    vscodium emacs
    # Python
    python314 python314Packages.flask python314Packages.ipython
    # Hardware/CAD/3D-Printing
    #     (pkgs.appimageTools.wrapType2 {
    #   pname = "freecad";
    #   version = "26.3";
    #   src = pkgs.fetchurl {
    #     url = "https://github.com/FreeCAD/FreeCAD/releases/download/26.3/FreeCAD_26.3-Linux-x86_64.AppImage";
    #     hash = "sha256-4gKAkbHkFoznX2L0nppmlJMveGWRGnEu/tE2julsObI=";
    #   };
    # })

    freecad kicad nixpkgs-master.orca-slicer jq openscad
    # other stuff
    nixfmt ripgrep git gh wakatime-cli
    # deployment
    podman podman-compose
    # latex
    texliveMedium
  ];
  nixpkgs.config.allowUnfree = true;

}