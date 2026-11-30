{ pkgs, hostname, lib, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;
    systemd = {
      enable = true;
      variables = ["--all"];
    };
    settings = {
      # ============================================================
      # STARTUP & THEMING
      # ============================================================
      
      # Load color scheme from wallpaper
      source = "/tmp/atheris/hypr.conf";

      # Monitor configuration
      monitor = 
        if hostname == "shark" then ["DP-2, 2560x1440@179.84, 0x0, 1"]
        else [", preferred, auto, 1"];

      env = [
        "HYPRLAND_NO_WARNINGS,1"
      ];

      # Startup commands executed on Hyprland launch
      exec-once = [
        "${pkgs.dbus}/bin/dbus-update-activation-environment --systemd DISPLAY HYPRLAND_INSTANCE_SIGNATURE WAYLAND_DISPLAY XDG_CURRENT_DESKTOP && systemctl --user stop hyprland-session.target && systemctl --user start hyprland-session.target"
        "dbus-update-activation-environment --systemd --all"
        "QT_QPA_PLATFORMTHEME=qt6ct quickshell -p ~/Atheris-shell/shell.qml"
      ];

      # ============================================================
      # VARIABLE DEFINITIONS (used throughout config)
      # ============================================================
      "$mainMod" = "SUPER";
      "$terminal" = "kitty";
      "$browser" = "firefox";
      "$fileManager" = "thunar";
      "$menu" = "rofi -show drun";

      # ============================================================
      # INPUT SETTINGS
      # ============================================================
      input = {
        # kb_layout = "us,ua,cz";
        kb_layout = "us,ua";
        kb_options = "grp:alt_shift_toggle";
        follow_mouse = 1;
        sensitivity = 0;

        touchpad = {
          natural_scroll = true;
        };
      };

      # ============================================================
      # GENERAL WINDOW & LAYOUT SETTINGS
      # ============================================================
      general = {
        gaps_in = 5;
        gaps_out = 10;
        border_size = 2;
        "col.active_border" = "$active";
        "col.inactive_border" = "$outline";
        resize_on_border = false;
        allow_tearing = false;
        layout = "dwindle";
      };

      # Dwindle layout configuration
      dwindle = {
        # pseudotile = true;
        preserve_split = true;
      };

      # Master layout configuration
      master = {
        new_status = "master";
      };

      # ============================================================
      # VISUAL EFFECTS & DECORATION
      # ============================================================
      decoration = {
        rounding = 20;
        active_opacity = 0.99;
        inactive_opacity = 0.8;
        dim_inactive = false;
        dim_strength = 0.3;

        # Shadow configuration
        shadow = {
          enabled = true;
          range = 6;
          render_power = 4;
          color = "$surface";
        };

        # Blur effect
        blur = {
          enabled = true;
          size = 2;
          passes = 3;
          vibrancy = 0.2;
          noise = 0.0117;
          brightness = 0.8;
          popups = true;
          popups_ignorealpha = 0.1;
        };
      };

      # ============================================================
      # ANIMATIONS & TRANSITIONS
      # ============================================================
      animations = {
        enabled = true;

        # Bezier curves for animation easing
        bezier = [
          "liner, 0, 0, 1, 1"
          "ease-out, 0, 0, 0.58, 1"
          "ease-in, 0.42, 0, 1, 1"
          "smoth, 0.25, 1.0, 0.25, 1.0"
          "fast, 0.15, 0.85, 0.25, 1.0"
        ];

        # Animation definitions (property, duration, delay, curve, style)
        animation = [
          "windows, 1, 4, fast, gnomed"
          "windowsOut, 1, 6, smoth, slide"
          "windowsMove, 1, 6, smoth, popin"
          "layersIn, 1, 2, fast, slide left"
          "layersOut, 1, 2, fast, slide right"
          "fadeIn, 1, 4, ease-in"
          "fadeOut, 1, 4, liner"
          "fadeSwitch, 1, 2, ease-in"
          "fadeShadow, 1, 10, smoth"
          "fadeDim, 1, 6, smoth"
          "fadeLayersIn, 1, 10, smoth"
          "fadeLayersOut, 1, 10, smoth"
          "border, 1, 10, smoth"
          # "workspacesIn, 1, 2, ease-out, slide"
          # "workspacesOut, 1, 2, ease-out, slide"
          "workspacesIn, 1, 2, ease-out, slidevert"
          "workspacesOut, 1, 2, ease-out, slidevert"
          "specialWorkspaceIn, 1, 2, ease-out, slidevert"
          "specialWorkspaceOut, 1, 2, ease-out, slidevert"
        ];
      };

      # ============================================================
      # MISCELLANEOUS SETTINGS
      # ============================================================
      misc = {
        force_default_wallpaper = -1;
        disable_hyprland_logo = true;
      };

      layerrule = [
        # "no_anim on, match:namespace selection"
        # "animation popin, match:namespace selection"

        "blur on, match:class quickshell"
        "blur_popups on, match:class quickshell"
        "ignore_alpha 0.1, match:class quickshell"
      ];

      windowrule = [
        "float on, match:class org.openrgb.OpenRGB"
        
        "workspace 5, match:class com.github.th_ch.youtube_music"

        "opacity 1.0 override 1.0 override, match:class ^(steam_app_.*)$"

        "float on, match:class org.quickshell"
        "workspace 2 silent, match:class org.quickshell"

        "opacity 1.0 override 1.0 override, match:class ^(Minecraft.*)$"
      ];

      # ============================================================
      # KEYBINDINGS - Regular (bind)
      # ============================================================
      bind = [
        # Window resizing
        "$mainMod SHIFT, H, resizeactive, -100 0"
        "$mainMod SHIFT, L, resizeactive, 60 0"
        "$mainMod SHIFT, K, resizeactive, 0 -60"
        "$mainMod SHIFT, J, resizeactive, 0 100"

        # Application shortcuts
        "$mainMod, Q, exec, $terminal"
        "$mainMod, E, exec, $fileManager"
        "$mainMod, R, exec, $menu"
        "$mainMod, F, exec, $browser"
        ", Print, exec, grim -g \"$(slurp)\" - | tee ~/Pictures/Screenshots/$(date +%Y-%m-%d-%H%M%S).png | wl-copy"

        # Quickshell shortcuts
        "$mainMod, D, global, quickshell:dashboard_menu"
        "$mainMod, W, global, quickshell:wallpaper_selector"
        "$mainMod, Y, global, quickshell:programs_selector"
        # "$mainMod, L, global, quickshell:lock_session"

        # Window management
        "$mainMod, C, killactive,"
        "$mainMod, V, togglefloating,"
        "$mainMod, B, fullscreen, 0"
        "$mainMod, P, pseudo,"
        # "$mainMod, J, layoutmsg, togglesplit,"
        "$mainMod, M, exit,"

        # Window focus navigation (arrow keys)
        # "$mainMod, left, movefocus, l"
        # "$mainMod, right, movefocus, r"
        # "$mainMod, up, movefocus, u"
        # "$mainMod, down, movefocus, d"
        "$mainMod, H, movefocus, l"
        "$mainMod, L, movefocus, r"
        "$mainMod, K, movefocus, u"
        "$mainMod, J, movefocus, d"

        # Workspace switching (1-10)
        "$mainMod, 1, workspace, 1"
        "$mainMod, 2, workspace, 2"
        "$mainMod, 3, workspace, 3"
        "$mainMod, 4, workspace, 4"
        "$mainMod, 5, workspace, 5"
        "$mainMod, 6, workspace, 6"
        "$mainMod, 7, workspace, 7"
        "$mainMod, 8, workspace, 8"
        "$mainMod, 9, workspace, 9"
        "$mainMod, 0, workspace, 10"

        # Move window to workspace (Shift + number)
        "$mainMod SHIFT, 1, movetoworkspace, 1"
        "$mainMod SHIFT, 2, movetoworkspace, 2"
        "$mainMod SHIFT, 3, movetoworkspace, 3"
        "$mainMod SHIFT, 4, movetoworkspace, 4"
        "$mainMod SHIFT, 5, movetoworkspace, 5"
        "$mainMod SHIFT, 6, movetoworkspace, 6"
        "$mainMod SHIFT, 7, movetoworkspace, 7"
        "$mainMod SHIFT, 8, movetoworkspace, 8"
        "$mainMod SHIFT, 9, movetoworkspace, 9"
        "$mainMod SHIFT, 0, movetoworkspace, 10"

        # Special workspace (scratchpad)
        "$mainMod, S, togglespecialworkspace, magic"
        "$mainMod SHIFT, S, movetoworkspace, special:magic"

        # Mouse-based workspace switching
        "$mainMod, mouse_down, workspace, e+1"
        "$mainMod, mouse_up, workspace, e-1"
      ];

      # ============================================================
      # KEYBINDINGS - Mouse (bindm)
      # ============================================================
      bindm = [
        # Move window with mouse (Super + LMB)
        "$mainMod, mouse:272, movewindow"
        # Resize window with mouse (Super + RMB)
        "$mainMod, mouse:273, resizewindow"
      ];

      # ============================================================
      # KEYBINDINGS - Repeat (bindel) - Volume & Brightness
      # ============================================================
      bindel = [
        # Audio controls (repeat-enabled)
        ",XF86AudioRaiseVolume, exec, wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
        ",XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
        ",XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
        ",XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"

        # Brightness controls (repeat-enabled)
        ",XF86MonBrightnessUp, exec, brightnessctl -e4 -n2 set 5%+"
        ",XF86MonBrightnessDown, exec, brightnessctl -e4 -n2 set 5%-"
      ];

      # ============================================================
      # KEYBINDINGS - Lock (bindl) - Media Controls
      # ============================================================
      bindl = [
        # Music player controls (locked - work even when typing)
        ", XF86AudioNext, exec, playerctl next"
        ", XF86AudioPrev, exec, playerctl previous"
        ", XF86AudioPlay, exec, playerctl play-pause"
        ", XF86AudioPause, exec, playerctl play-pause"
      ];
    };
  };
}
