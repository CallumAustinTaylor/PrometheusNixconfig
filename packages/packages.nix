{ pkgs, ... }:

# Packages I need to remove:
## Calendar, contacts, weather, clocks, files, settings, calc, camera, console, connections, some more...

{
  # Accept Nvidia license:
  nixpkgs.config.nvidia.acceptLicense = true;

  # Enable non-free:
  nixpkgs.config.allowUnfree = true;

  # Install Firefox:
  programs.firefox.enable = true;

  # Install and enable Steam:
  programs.steam = {
    enable = true; 
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # Enable ZSH package: 
  programs = {
    zsh = {
      enable = true;
      ohMyZsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = [
          "sudo"
          "terraform"
          "systemadmin"
          "vi-mode"
        ];
      };
    };
  };

  # Enable Nvim and make it my default editor:
  programs.neovim = {
      enable = true;
      defaultEditor = true;
  };
  # Select Java version:
  programs.java = {
    enable = true;
    package = pkgs.jdk21_headless;
  };
  
  # Allow Insecure Packages:
  nixpkgs.config.permittedInsecurePackages = [
        "python-2.7.18.8"
  ];

  # Installed programs:
  environment.systemPackages = with pkgs; [                                                  
        # School
	obsidian

	# Gnome customization:
	gnomeExtensions.pop-shell
	gnome-control-center
	gnome-tweaks
        gtk4                                                                                 

	# Fun!!!
	fastfetch
        steam                                                                                
	vesktop

	# Compatability
	wine
	bridge-utils
        protontricks                                                                         

	# Diagnostic Tools:
	pciutils
	mesa-demos
	nmap

	# Media
	miniplayer
	mpv
	ncmpcpp
	cmus
	ffmpeg

	# Networks
        openssh                                                                              
        rsync                                                                                
        ngrok                                                                                

	# Tools
        kitty                                                                                
        unzip                                                                                
        gcc                                                                                  
        git                                                                                  
	gh
        file                                                                                 
        firefox                                                                              
        virt-manager
	fzf
	btop
	claude-code
	newsboat
	freshrss

        # Utilities
	doas
	home-manager
	tmux
	tldr
	oh-my-zsh
	wl-clipboard-rs
	pywal

	# Dependancies
	python2
  ];

  # Virtualization: 
  programs.virt-manager.enable = true;

  users.groups.libvirtd.members = ["callum"];

  virtualisation.libvirtd.enable = true;

  virtualisation.spiceUSBRedirection.enable = true;
  
  # Run dynamically linked exectutables intented for generic linux environments:
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
  /* 
  Add any missing dynamic libraries for unpackaged
  programs here, not in environment.systemPackages
  */
  ];
  
  environment.gnome.excludePackages = with pkgs; [
      nautilus
      gnome-tour
      xterm
      gnome-text-editor
      yelp
      gnome-user-docs
      gnome-console
      decibels
      mpv
      snapshot
      totem
      cheese
      epiphany
      geary
      gnome-music
      gnome-photos
      gnome-calendar
      gnome-contacts
      gnome-weather
      gnome-clocks
      gnome-maps
      gnome-calculator
      simple-scan
      gnome-characters
      gnome-font-viewer
      gnome-disk-utility
      gnome-system-monitor
      atomix
      hitori
      iagno
      tali
      gnome-music
      gnome-terminal
  ];

 }
