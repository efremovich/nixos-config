# Тяжёлые CAD-пакеты. kicad.nix подключается отдельно в apps/default.nix.
{ pkgs, lib, ... }:
let
  enable = true;
in
{
  config = lib.mkIf enable {
    home.packages = with pkgs; [
      freecad
      (pkgs.callPackage ../../pkgs/orca-slicer.nix { })
    ];
  };
}
