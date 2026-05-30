{ config, lib,pkgs,inputs, ... }:
 
{
  # Imports the hardware configuration
  imports =
    [ # Include the results of the hardware scan.
      ./modules/hardware-configuration.nix
      ./modules/packages.nix
      ./modules/networking.nix
      ./modules/hardware.nix
      ./modules/desktop.nix
      ./modules/virtualisation.nix
      ./modules/services.nix
    ];

  # Bootloader configuration
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit=5;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelParams = [ 
    "split_lock_detect=off" 
    "loglevel=3" # Suppresses non-critical ACPI spam during boot
  ];
  # Set timezone
  time.timeZone = "Europe/Istanbul";

  # Select internationalization properties
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "tr_TR.UTF-8";
    LC_IDENTIFICATION = "tr_TR.UTF-8";
    LC_MEASUREMENT = "tr_TR.UTF-8";
    LC_MONETARY = "tr_TR.UTF-8";
    LC_NAME = "tr_TR.UTF-8";
    LC_NUMERIC = "tr_TR.UTF-8";
    LC_PAPER = "tr_TR.UTF-8";
    LC_TELEPHONE = "tr_TR.UTF-8";
    LC_TIME = "tr_TR.UTF-8";
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Define a user account
  users.users.yusuf = {
    isNormalUser = true;
    description = "Yusuf Yigit";
    extraGroups = [ "networkmanager" "wheel" "vboxusers" "docker" "dialout"];
  };

  system.stateVersion = "25.05";

}
