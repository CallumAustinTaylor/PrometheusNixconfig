{ config, pkgs, ... }:

{
    # Enable Flatpak:
    services.flatpak.enable = true;
    
    # Enable XDG Portals for Flatpak to work:
    xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        config.common.default = "gtk";
    };    
   
    # Set GNOME as default:
    services.displayManager.defaultSession = "gnome";

    # Enable OpenSSH:
    services.openssh.enable = true;

    # Enable X11:
    services.xserver = {
    enable = true;
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
    };

    # Configure the keymap for X11:
    services.xserver.xkb = {
      layout = "za";
      variant = "";
    };

    # Enable CUPS to print documents:
    services.printing.enable = false;

    # Enable sound with PipeWire:
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
}
