{ pkgs, ... }:

{
  programs = {
    fish.enable = true;
    firefox.enable = true;

    hyprland = {
      enable = true;
      withUWSM = false;
      xwayland.enable = true;
    };

    thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
        thunar-media-tags-plugin
      ];
    };

    localsend = {
      enable = true;
      openFirewall = true;   # порт 53317
    };
  };
}