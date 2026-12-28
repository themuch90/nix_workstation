{ config, lib, pkgs, ... }:
{
  options.my.apps.kicad.enable = lib.mkEnableOption "KiCad (schematics and PCB design)";

  config = lib.mkIf config.my.apps.kicad.enable {
    environment.systemPackages = [ pkgs.kicad ];
  };
}
