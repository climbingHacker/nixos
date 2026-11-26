 { config, lib, pkgs, ... }:
{
  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
  services.locate.enable = true;
  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  networking.firewall.enable = false;

  
  services.blueman.enable = true;
  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;
}
