{ config, lib, pkgs, ... }:

{
  networking.hostName = "nixos";

  networking.networkmanager.enable = true;
  networking.networkmanager.dns = "systemd-resolved";
  networking.networkmanager.insertNameservers = ["1.1.1.1" "8.8.8.8"];

  networking.firewall = {
    enable = true;
    trustedInterfaces = [ "tailscale0" ];
    allowedTCPPorts = [ 53317 22 11434 ];
    allowedTCPPortRanges = [
      { from = 1714; to = 1764; }
    ];
    allowedUDPPorts = [ 53317 11434 config.services.tailscale.port ];
    allowedUDPPortRanges = [
      { from = 1714; to = 1764; }
    ];
  };

  services.resolved = {
    enable = true;
    settings = {
      Resolve = {
        DNS = "1.1.1.1#cloudflare-dns.com 8.8.8.8#dns.google";
        DNSOverTLS = lib.mkForce "opportunistic";
        DNSSEC = "false";
	DNSStubListener = "yes";
      };
    };
  };

  environment.etc."NetworkManager/conf.d/no-dns-push.conf".text = ''
    [main]
    ignore-auto-dns=true
  '';

  services.tailscale.enable = true;

  programs.proxychains = {
    enable = true;
    proxies = {
      myproxy = {
        type = "socks5";
        host = "127.0.0.1";
        port = 1080;
      };
    };
  };

  services.zapret = {
    enable = true;
    configureFirewall = true;
    package = pkgs.zapret;
    whitelist = [
      # Roblox
      "roblox.com"
      "www.roblox.com"
      "assetdelivery.roblox.com"
      "apis.roblox.com"
      "rbxcdn.com"
      "roblox-player.com"
      "robloxcdn.net"
      "vinegarhq.org"
      "sober.vinegarhq.org"

      # Discord
      "discord.com"
      "www.discord.com"
      "cdn.discordapp.com"
      "media.discordapp.net"
      "discordapp.com"
      "discordapp.net"
      "discord.gg"
      "discord.media"
      "gateway.discord.gg"
      "status.discordapp.com"
    ];
    params = [
      "--dpi-desync=fake,multisplit"
      "--dpi-desync-ttl=3"
      "--dpi-desync-split-pos=2"
    ];
  };

  services.tor = {
    enable = false;
    client.enable = false;
  };

  system.activationScripts.networkmanager-dns = {
    text = ''
      ${pkgs.networkmanager}/bin/nmcli connection modify "Wi-Fi connection 2" ipv4.ignore-auto-dns yes || true
      ${pkgs.networkmanager}/bin/nmcli connection modify "Wi-Fi connection 2" ipv6.ignore-auto-dns yes || true
    '';
    deps = [];
  };
}


