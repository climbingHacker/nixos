{ config, pkgs, ... }:

{
  xdg.configFile = {
    "niri" = {
      source = pkgs.runCommand "niri-config-validated" {
        nativeBuildInputs = [ pkgs.niri-unstable ];
      } ''
        niri validate --config ${./niri}/config.kdl
        cp -r ${./niri} $out
      '';
      recursive = true;
      force = true;
    };

    "waybar" = {
      source = ./waybar;
      recursive = true;
      force = true;
    };
  };  home.stateVersion = "24.11";
}