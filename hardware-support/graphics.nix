{ config, pkgs, ... }:

{
  # Enable OpenGL
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      nvidia-vaapi-driver
    ];
  };

  # ADD THIS - Tell X11 to use NVIDIA driver
  services.xserver.videoDrivers = ["nvidia"];

  # Your existing X11 config
  services.xserver = {
    deviceSection = ''
      Driver "nvidia"
      Option "NoLogo" "true"
    '';
    screenSection = ''
      DefaultDepth 24
    '';
  };

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
  };

  # ADD THIS - Force kernel module loading
  boot.kernelModules = [ "nvidia" "nvidia-drm" "nvidia-modeset" ];
  boot.extraModulePackages = [ config.boot.kernelPackages.nvidiaPackages.legacy_470 ];

  boot.kernelParams = [
    "nvidia-drm.modeset=1"
  ];

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    WLR_NO_HARDWARE_CURSORS = "1";
    GDK_SCALE = "1";
    QT_AUTO_SCREEN_SCALE_FACTOR = "1";
  };
}
