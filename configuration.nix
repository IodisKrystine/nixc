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

  # ── Network ─────────────────────────────────────────────
  networking.hostName = "nixos";
  time.timeZone = "Asia/Ho_Chi_Minh";

  # ── User ────────────────────────────────────────────────
  users.users.iodis = {
    isNormalUser = true;
    extraGroups = [ "wheel" "video" "audio" ];
    initialPassword = "1";
  };
  services.getty.autologinUser = "iodis";

  # ── X11 ─────────────────────────────────────────────────
  services.xserver.enable = true;
  services.xserver.desktopManager.lxqt.enable = true;
  services.xserver.displayManager.startx.enable = true;
  services.libinput.enable = true;
  hardware.graphics.enable = true;

  # ── Packages ────────────────────────────────────────────
  environment.systemPackages = with pkgs; [
    firefox
    git
  ];
  environment.variables.EDITOR = "nano";

  system.stateVersion = "26.11";
}
