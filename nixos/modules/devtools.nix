{ pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    autoconf
    automake
    cargo
    gcc
    gnumake
    libiconv
    libtool
    libxml2
    libxml2.dev
    makeWrapper
    pkg-config
    python3
    python3Packages.pip
    python3Packages.setuptools
    python3Packages.virtualenv
    rustc
    sqlite
    sqlite.dev
    inetutils
    dmidecode
  ];

  environment.variables.PKG_CONFIG_PATH =
    let
      devPkgs = [
        pkgs.sqlite.dev
        pkgs.libxml2.dev
      ];
    in
    lib.concatStringsSep ":" (map (pkg: "${pkg}/lib/pkgconfig") devPkgs);
}
