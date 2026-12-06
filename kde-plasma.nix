# SPDX-License-Identifier: GPL-3.0-or-later AND MIT
#
# Adapted from NixOS/nixpkgs:
#   nixos/modules/services/desktop-managers/plasma6.nix
# Original Copyright (c) 2003-2026 Eelco Dolstra and the Nixpkgs/NixOS contributors
# Licensed under the MIT License (see ../THIRD_PARTY_NOTICES.txt).
#
# Modified by Mika Woittennek on 2026-11-28
{
  config,
  lib,
  pkgs,
  utils,
  ...
}:
let
  inherit (pkgs) kdePackages;
  inherit (lib)
    literalExpression
    mkDefault
    mkIf
    mkOption
    mkPackageOption
    types
    ;
in
{
  #   services.desktopManager.plasma6 = {
  #     enable = mkOption {
  #       type = types.bool;
  #       default = false;
  #       description = "Enable the Plasma 6 (KDE 6) desktop environment.";
  #     };
  # };

  qt.enable = true;
  programs.xwayland.enable = true;
  environment.systemPackages =
    with kdePackages;
    let
      requiredPackages = [
        qtwayland # Hack? To make everything run on Wayland
        qtsvg # Needed to render SVG icons
        qt6ct

        # Frameworks with globally loadable bits
        frameworkintegration # provides Qt plugin
        kauth # provides helper service
        kcoreaddons # provides extra mime type info
        kded # provides helper service
        kfilemetadata # provides Qt plugins
        kguiaddons # provides geo URL handlers
        kiconthemes # provides Qt plugins
        kimageformats # provides Qt plugins
        qtimageformats # provides optional image formats such as .webp and .avif
        kio # provides helper service + a bunch of other stuff
        kio-admin # managing files as admin
        kio-extras # stuff for MTP, AFC, etc
        kio-fuse # fuse interface for KIO
        knighttime # night mode switching daemon
        kpackage # provides kpackagetool tool
        kservice # provides kbuildsycoca6 tool
        kunifiedpush # provides a background service and a KCM
        kwallet # provides helper service
        kwallet-pam # provides helper service
        kwalletmanager # provides KCMs and stuff
        plasma-activities # provides plasma-activities-cli tool
        solid # provides solid-hardware6 tool
        phonon-vlc # provides Phonon plugin

        # Core Plasma parts
        kwin
        kscreen
        libkscreen
        kscreenlocker
        kactivitymanagerd
        kde-cli-tools
        kglobalacceld # keyboard shortcut daemon
        kwrited # wall message proxy, not to be confused with kwrite
        kdegraphics-thumbnailers # pdf etc thumbnailer
        polkit-kde-agent-1 # polkit auth ui
        plasma-desktop
        plasma-workspace
        drkonqi # crash handler
        kde-inotify-survey # warns the user on low inotifywatch limits

        # Application integration
        libplasma # provides Kirigami platform theme
        plasma-integration # provides Qt platform theme
        kde-gtk-config # syncs KDE settings to GTK

        # Artwork + themes
        breeze
        breeze-icons
        breeze-gtk
        ocean-sound-theme
        pkgs.hicolor-icon-theme # fallback icons
        qqc2-breeze-style
        qqc2-desktop-style

        # misc Plasma extras
        kdeplasma-addons
        pkgs.xdg-user-dirs # recommended upstream

        # Plasma utilities
        kmenuedit
        libksysguard
        systemsettings
        kcmutils
        knewstuff
      ];
      optionalPackages =
        [
          aurorae
          (lib.getBin qttools)
          dolphin-plugins
          kconfig # required for xdg-terminal from xdg-utils
          qtbase # for qtpaths which is required for xdg-mime from xdg-utils
          breeze.qt5
          #qt5
          plasma-integration.qt5
          kwayland-integration
          kio-extras-kf5
          ]
        ++ lib.optionals config.hardware.sensor.iio.enable [
          # This is required for autorotation in Plasma 6
          qtsensors
        ];
    in
    requiredPackages
    ++ lib.optionals true [
      breeze.qt5
      plasma-integration.qt5
      kwayland-integration
      (
        # Only symlink the KIO plugins, so we don't accidentally pull any services
        # like KCMs or kcookiejar
        let
          kioPluginPath = "${pkgs.libsForQt5.qtbase.qtPluginPrefix}/kf5/kio";
          inherit (pkgs.libsForQt5.__internalKF5) kio;
        in
        pkgs.runCommand "kio5-plugins-only" { } ''
          mkdir -p $out/${kioPluginPath}
          ln -s ${kio}/${kioPluginPath}/* $out/${kioPluginPath}
        ''
      )
      kio-extras-kf5
    ]
    # Optional and hardware support features
    ++ lib.optionals config.hardware.bluetooth.enable [
      bluedevil
      bluez-qt
      pkgs.openobex
      pkgs.obexftp
    ]
    ++ lib.optional config.networking.networkmanager.enable plasma-nm
    ++ lib.optional config.services.pulseaudio.enable plasma-pa
    ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
    ++ lib.optional config.powerManagement.enable powerdevil
    ++ lib.optional config.services.printing.enable print-manager
    ++ lib.optional config.services.colord.enable colord-kde
    ++ lib.optional config.services.hardware.bolt.enable plasma-thunderbolt
    ++ lib.optional config.services.samba.enable kdenetwork-filesharing
    ++ lib.optional config.services.xserver.wacom.enable wacomtablet
    ++ lib.optional config.services.flatpak.enable flatpak-kcm;

  environment.pathsToLink = [
    # FIXME: modules should link subdirs of `/share` rather than relying on this
    "/share"
    "/libexec" # for drkonqi
  ];

  # Add ~/.config/kdedefaults to XDG_CONFIG_DIRS for shells, since Plasma sets that.
  # FIXME: maybe we should append to XDG_CONFIG_DIRS in /etc/set-environment instead?
  environment.sessionVariables.XDG_CONFIG_DIRS = [ "$HOME/.config/kdedefaults" ];

  # Needed for things that depend on other store.kde.org packages to install correctly,
  # notably Plasma look-and-feel packages (a.k.a. Global Themes)
  #
  # FIXME: this is annoyingly impure and should really be fixed at source level somehow,
  # but kpackage is a library so we can't just wrap the one thing invoking it and be done.
  # This also means things won't work for people not on Plasma, but at least this way it
  # works for SOME people.
  environment.sessionVariables.KPACKAGE_DEP_RESOLVERS_PATH = "${kdePackages.frameworkintegration.out}/libexec/kf6/kpackagehandlers";

  # Enable GTK applications to load SVG icons
  programs.gdk-pixbuf.modulePackages = [ pkgs.librsvg ];

  programs.gnupg.agent.pinentryPackage = mkDefault pkgs.pinentry-qt;
  programs.kde-pim.enable = mkDefault true;
  programs.ssh.askPassword = mkDefault "${kdePackages.ksshaskpass.out}/bin/ksshaskpass";

  # Enable helpful DBus services.
  services.accounts-daemon.enable = true;
  # when changing an account picture the accounts-daemon reads a temporary file containing the image which systemsettings5 may place under /tmp
  systemd.services.accounts-daemon.serviceConfig.PrivateTmp = false;

  services.power-profiles-daemon.enable = mkDefault true;
  services.system-config-printer.enable = mkIf config.services.printing.enable (mkDefault true);
  services.udisks2.enable = true;
  services.upower.enable = config.powerManagement.enable;
  services.libinput.enable = mkDefault true;
  services.geoclue2.enable = mkDefault true;
  services.fwupd.enable = mkDefault true;

  # Extra UDEV rules used by Solid
  services.udev.packages = [
    # libmtp has "bin", "dev", "out" outputs. UDEV rules file is in "out".
    pkgs.libmtp.out
    pkgs.media-player-info
  ];

  xdg.icons.enable = true;
  xdg.icons.fallbackCursorThemes = mkDefault [ "breeze_cursors" ];

  xdg.portal.enable = true;
  xdg.portal.extraPortals = [
    kdePackages.kwallet
    kdePackages.xdg-desktop-portal-kde
    pkgs.xdg-desktop-portal-gtk
  ];
  xdg.portal.configPackages = mkDefault [ kdePackages.plasma-workspace ];
  services.pipewire.enable = true;

  services.displayManager = {
    defaultSession = mkDefault "niri";
  };

  security.wrappers = {
    kwin_wayland = {
      owner = "root";
      group = "root";
      capabilities = "cap_sys_nice+ep";
      source = "${lib.getBin pkgs.kdePackages.kwin}/bin/kwin_wayland";
    };

    ksystemstats_intel_helper = {
      owner = "root";
      group = "root";
      capabilities = "cap_perfmon+ep";
      source = "${pkgs.kdePackages.ksystemstats}/libexec/ksystemstats_intel_helper";
    };

    ksgrd_network_helper = {
      owner = "root";
      group = "root";
      capabilities = "cap_net_raw+ep";
      source = "${pkgs.kdePackages.libksysguard}/libexec/ksysguard/ksgrd_network_helper";
    };
  };

  # Upstream recommends allowing set-timezone and set-ntp so that the KCM and
  # the automatic timezone logic work without user interruption.
  # However, on NixOS NTP cannot be overwritten via dbus, and timezone
  # can only be set if `time.timeZone` is set to `null`. So, we only allow
  # set-timezone, and we only allow it when the timezone can actually be set.
  security.polkit.extraConfig = lib.mkIf (config.time.timeZone != null) ''
    polkit.addRule(function(action, subject) {
      if (action.id == "org.freedesktop.timedate1.set-timezone" && subject.active) {
        return polkit.Result.YES;
      }
    });
  '';

  programs.dconf.enable = true;

  programs.partition-manager.package = kdePackages.partitionmanager;

  # FIXME: ugly hack. See #292632 for details.
  # system.userActivationScripts.rebuildSycoca = activationScript;
  # systemd.user.services.nixos-rebuild-sycoca = {
  #   description = "Rebuild KDE system configuration cache";
  #   wantedBy = [ "graphical-session-pre.target" ];
  #   serviceConfig.Type = "oneshot";
  #   script = activationScript;
  # };
}
