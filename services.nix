 { config, lib, pkgs, ... }:
{
  # List services that you want to enable:
  services.rpcbind.enable = true;

  services.nordvpn.enable = true;

  services.resolved.enable = lib.mkForce false;

    services.printing = {
    enable = true;
  };

  virtualisation.waydroid.enable = true;
  virtualisation.waydroid.package = pkgs.waydroid-nftables;


  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
  services.locate.enable = true;
    services.go2rtc = {
    enable = true;
    settings = {
      streams = {
        hero9usb = "gopro://172.21.150.51";
      };
      api.listen = ":1984";
      rtsp.listen = ":8554";
      webrtc.listen = ":8555";
    };
  };
  systemd.services.go2rtc.serviceConfig = {
    SupplementaryGroups = [ "video" "render" ];
    DeviceAllow = [ "/dev/dri/renderD128 rw" ];
  };
  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    systemService = false;
  };
  systemd.targets.multi-user.wants = [ "syncthing@mika.service" ];
  
  networking.firewall.enable = false;

    boot.extraModulePackages = with config.boot.kernelPackages; [
    v4l2loopback
  ];

  
  services.blueman.enable = true;
  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;
}
