{ pkgs, ... }:
{
  home.packages = with pkgs; [
    telegram-desktop
    dig
    kubernetes-helm
  ];
}
