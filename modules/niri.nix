{inputs, ...}: {
  flake.modules.homeManager.niri = {pkgs, ...}: let
    niri = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri-unstable;
  in {
    home.packages = [
      # Desktop Env
      ## Wayland
      pkgs.wl-clipboard
      pkgs.wlsunset
      pkgs.swayidle
      pkgs.sway-contrib.grimshot
      pkgs.grim
      ## icons & themes
      pkgs.viu
      pkgs.adw-gtk3
      pkgs.nwg-look
    ];

    wayland.windowManager.niri = {
      enable = true;
      package = niri;
    };
    services.gnome-keyring.enable = true;

    programs.noctalia = {
      enable = true;
    };

    # Ref: https://wiki.nixos.org/wiki/Swayidle
    services.swayidle = let
      lock = "if ${pkgs.procps}/bin/pidof noctalia; then ${niri}/bin/niri msg action spawn -- noctalia msg session lock; else pidof hyprlock || ${niri}/bin/niri msg action spawn -- hyprlock; fi";
      # TODO: modify "display" function based on your window manager
      # Sway
      # display = status: "${pkgs.sway}/bin/swaymsg 'output * power ${status}'";
      # Hyprland
      # display = status: "hyprctl dispatch dpms ${status}";
      # Niri
      display = status: "${niri}/bin/niri msg action power-${status}-monitors";
    in {
      enable = true;
      timeouts = [
        {
          timeout = 595; # in seconds
          command = "${pkgs.libnotify}/bin/notify-send 'Locking in 5 seconds' -t 5000";
        }
        {
          timeout = 600;
          command = lock;
        }
        {
          timeout = 1200;
          command = display "off";
          resumeCommand = display "on";
        }
        {
          timeout = 1500;
          command = "${pkgs.systemd}/bin/systemctl suspend";
        }
      ];
      events = {
        # adding duplicated entries for the same event may not work
        before-sleep = (display "off") + "; " + lock;
        after-resume = display "on";
        lock = (display "off") + "; " + lock;
        unlock = display "on";
      };
    };

    programs.wlogout.enable = true;

    programs.tofi = {
      enable = true;
      settings = {
        background-color = "#000A";
        border-width = 0;
        font = "monospace";
        height = "100%";
        num-results = 5;
        outline-width = 0;
        padding-left = "35%";
        padding-top = "35%";
        result-spacing = 25;
        width = "100%";
      };
    };

    xsession.windowManager.i3.enable = true;

    xresources.properties = {
      "Xft.dpi" = 192;
    };

    xdg.portal = {
      enable = true;
      config.niri = {
        default = [
          "gnome"
          "gtk"
        ];
        "org.freedesktop.impl.portal.Access" = "gtk";
        "org.freedesktop.impl.portal.Notification" = "gtk";
        "org.freedesktop.impl.portal.ScreenCast" = "gnome";
        "org.freedesktop.impl.portal.Screenshot" = "gnome";
      };
      extraPortals = [
        pkgs.xdg-desktop-portal-gtk
        pkgs.xdg-desktop-portal-gnome
      ];
    };
  };
}
