{ lib, ... }:

{
  documentation.enable = false;
  documentation.doc.enable = false;
  documentation.info.enable = false;
  documentation.man.enable = false;
  documentation.nixos.enable = false;
  environment.defaultPackages = [ ];
  i18n.supportedLocales = [ "en_US.UTF-8/UTF-8" ];
  programs.command-not-found.enable = false;
  programs.less.lessopen = null;
  boot.enableContainers = false;
  services.logrotate.enable = false;
  services.udisks2.enable = false;
  services.speechd.enable = false;
  xdg.autostart.enable = lib.mkForce false;
  xdg.icons.enable = true;
  xdg.mime.enable = lib.mkForce false;
  xdg.sounds.enable = lib.mkForce false;

  environment.stub-ld.enable = false;
  systemd.coredump.enable = false;
  services.journald.extraConfig = "SystemMaxUse=100M";

  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
    persistent = true;
  };
}
