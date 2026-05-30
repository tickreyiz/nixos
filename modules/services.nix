{ config, pkgs, ... }:

{
  # ── Audio ─────────────────────────────────────────────────────────────────
  services.pipewire.audio.enable = true;

  # ── System services ───────────────────────────────────────────────────────
  services.upower.enable = true;
  services.flatpak.enable = true;


  # ── Programs ──────────────────────────────────────────────────────────────
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  programs.obs-studio.plugins = [ pkgs.obs-studio-plugins.droidcam-obs ];
  programs.kdeconnect.enable = true;
  programs.fuse.enable = true;
  programs.appimage.enable = true;

  # ── Systemd boot services ─────────────────────────────────────────────────
  systemd.services.set-volume = {
    description = "Set initial volume";
    after = [ "multi-user.target" ];
    serviceConfig.ExecStart = "${pkgs.pulseaudio}/bin/pactl set-sink-volume @DEFAULT_SINK@ 50%";
  };

  systemd.services.set-brightness = {
    description = "Set initial brightness";
    after = [ "multi-user.target" ];
    serviceConfig.ExecStart = "${pkgs.brightnessctl}/bin/brightnessctl s 50%";
  };
}
