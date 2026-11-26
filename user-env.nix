  { config, lib, pkgs, ... }:
{

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
  };
  environment.systemPackages = with pkgs; [
    kdePackages.breeze kdePackages.knewstuff kdePackages.plasma-workspace
  ];
  xdg.portal = {
  enable = true;
  extraPortals = [ pkgs.kdePackages.xdg-desktop-portal-kde pkgs.xdg-desktop-portal-gtk ];
  config.niri = {
    "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
  };
};

  systemd.user.services.niri = {
    overrideStrategy = "asDropin";
    enableDefaultPath = false;
  };

  # Enable plasma and niri
  programs.niri.enable = true;
  services.displayManager.plasma-login-manager.enable = true;
  services.desktopManager.plasma6.enable = true;
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
              aurorae
          plasma-browser-integration
          plasma-workspace-wallpapers
          konsole
          (lib.getBin qttools) # Expose qdbus in PATH
          ark
          elisa
          gwenview
          okular
          kate
          ktexteditor # provides elevated actions for kate
          khelpcenter
          baloo-widgets # baloo information in Dolphin
          spectacle
          ffmpegthumbs
          krdp
  ];
  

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
    locate = "plocate";
    rebuild = "sudo nixos-rebuild switch --flake /etc/nixos/";
  };

}
