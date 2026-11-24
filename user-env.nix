  { config, lib, pkgs, ... }:
{

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
  };
  environment.systemPackages = with pkgs; [
    kdePackages.breeze kdePackages.knewstuff kdePackages.plasma-workspace
  ];
  systemd.user.services.niri = {
    overrideStrategy = "asDropin";
    enableDefaultPath = false;
  };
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

  # shell aliases
  environment.shellAliases = {
  locate = "plocate";
  rebuild = "sudo nixos-rebuild switch --flake /etc/nixos/";
};

}
