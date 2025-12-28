{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # NixOS
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
    ];

  nixpkgs.config.allowUnfree = true;

  # Services
  services.flatpak.enable = true;
  services.dbus.enable = true;
  services.displayManager.ly.enable = true;
  programs.steam.enable = true;
  programs.fish.enable = true;

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    };

  # Bootloader
  boot.loader.grub = {
    enable = true;
    device = "nodev";
    };

  # Kernel
  boot.kernelPackages = pkgs.linuxPackages;
  hardware.enableAllFirmware = true;

  # Networking
  networking.hostName = "home";
  networking.wireless.iwd.enable = true;
  networking.networkmanager.enable = true;
  let
    secrets = import ./secrets.nix;
  in {
    networking.wireless.networks.Parker.psk = secrets.wifiPassword;
  };

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings.General = {
      Privacy = "device";
      Class = "0x00100";
      FastConnectable = "true";
      };
    };

  # Localization
  time.timeZone = "America/Chicago";
  i18n.defaultLocale = "en_US.UTF-8";

  # Desktop environment
  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" "amdgpu" ];
    xkb.layout = "us";
    };

  # Audio
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    };
  security.rtkit.enable = true;

  # XDG
    xdg.portal.enable = true;
    xdg.mime = {
    enable = true;
    defaultApplications = {"x-scheme-handler/roblox-player" = [ "sober.desktop" ];};
    };
    xdg.portal.extraPortals = [pkgs.xdg-desktop-portal-wlr];

  # Users
  users.users.trent = {
    isNormalUser = true;
    description = "Trent Parker";
    extraGroups = [ "networkmanager" "wheel" "cdrom" ];
    shell = pkgs.fish;
    };

  # GPU / NVIDIA
  hardware.nvidia = {
    open = true;
    nvidiaSettings = true;
    powerManagement = {
      enable = true;
      finegrained = true;
      };
    prime = {
      offload.enable = true;
      offload.enableOffloadCmd = true;
      amdgpuBusId = "PCI:13:0:0";
      nvidiaBusId = "PCI:1:0:0";
      };
    };

  # Security
  security.polkit.enable = true;


  # System state version
  system.stateVersion = "25.11";
}
