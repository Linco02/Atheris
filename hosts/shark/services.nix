{ pkgs, ... }:

{
  services = {
    flatpak.enable = true;
    upower.enable = true;

    # Керування підсвіткою
    hardware = {
      openrgb = {
        enable = true;
        package = pkgs.openrgb-with-all-plugins;
      };
    };

    udev.extraRules = ''
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="0db0", ATTRS{idProduct}=="0076", MODE="0666", GROUP="users"
    '';

    ollama = {
      enable = true;
      package = pkgs.ollama-rocm;
      models = "/mnt/disk1/ollama/models";
      user = "ollama";
      group = "ollama";
      loadModels = ["qwen2.5-coder:14b" "gpt-oss:20b" "gemma4:12b" "qwen3-coder:30b"];
    };

    xserver.videoDrivers = [ "amdgpu" ];
    
    open-webui.enable = true;
  };
}