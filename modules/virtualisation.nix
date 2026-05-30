{ config, pkgs, ... }:

{
  virtualisation.docker = {
    enable = true;
  };

  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;

  virtualisation.waydroid = {
    enable = true;
    package = pkgs.waydroid-nftables;
  };

  programs.virt-manager.enable = true;
  users.groups.libvirtd.members = [ "yusuf" ];
}
