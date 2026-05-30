{ config, pkgs, ... }:
let
  custom-sddm-astronaut = pkgs.sddm-astronaut.override {
    embeddedTheme = "black_hole";
    #themeConfig = {
    #  Background = "path/to/background.jpg";
    #  Font = "M+1 Nerd Font";
    #};
  };

in
{
  # ── Display Manager ───────────────────────────────────────────────────────
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "sddm-astronaut-theme";
    extraPackages = with pkgs; [
      custom-sddm-astronaut
    ];
  };

  environment.systemPackages = with pkgs; [
    custom-sddm-astronaut
    kdePackages.qtmultimedia
    kdePackages.breeze
  ];

  # ── Cursor ────────────────────────────────────────────────────────────────

  environment.variables = {
    XCURSOR_THEME = "breeze_cursors";
    XCURSOR_SIZE = "24";
  };

  services.displayManager.sddm.settings = {
    Theme = {
      CursorTheme = "Breeze";
      CursorSize = "24";
    };
  };


  # ── Niri ──────────────────────────────────────────────────────────────────
  programs.niri.enable = true;

  # ── Sway (fallback / secondary) ───────────────────────────────────────────
  programs.sway = {
    enable = true;
    extraOptions = [ "--unsupported-gpu" ];
  };

  # ── i3 (fallback / secondary) ─────────────────────────────────────────────
  services.xserver = {
    enable = true;
    xkb.layout = "tr";
    windowManager.i3.enable = true;
  };

  # ── XDG Portals ───────────────────────────────────────────────────────────
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
  };

  # ── Keyring ───────────────────────────────────────────────────────────────
  services.gnome.gnome-keyring.enable = true;

  # ── Misc display services ─────────────────────────────────────────────────
  services.tumbler.enable = true;


  console.keyMap = "trq";

  # ── Lid switch (ignore so external monitor keeps working) ─────────────────
  services.logind = {
    lidSwitch = "ignore";
    lidSwitchDocked = "ignore";
    lidSwitchExternalPower = "ignore";
  };
}




