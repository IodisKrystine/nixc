{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./trim.nix
  ];

  # ── Boot ────────────────────────────────────────────────
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.loader.efi.canTouchEfiVariables = true;

  # ── Base ────────────────────────────────────────────────
  networking.hostName = "nixos";
  time.timeZone = "Asia/Ho_Chi_Minh";

  # ── User ────────────────────────────────────────────────
  users.users.iodis = {
    isNormalUser = true;
    extraGroups = [ "wheel" "audio" "video" ];
    initialPassword = "1";
  };
  services.getty.autologinUser = "iodis";

  # ── X11 ─────────────────────────────────────────────────
  services.xserver.enable = true;
  services.xserver.displayManager.startx.enable = true;
  services.libinput.enable = true;
  
  hardware.graphics.enable = true;
  fonts.packages = [ pkgs.liberation_ttf ];
  fonts.fontconfig.defaultFonts.monospace = [ "Liberation Mono" ];

  # ── Packages ────────────────────────────────────────────
  environment.systemPackages = with pkgs; [
    dwm
    st
    dmenu
    git
    luakit
  ];
  environment.variables.EDITOR = "nano";

  system.stateVersion = "26.05";
}
