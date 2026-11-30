{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
let
  version = "0.7.0-unstable-2026-11-28";
in
buildGoModule {
  pname = "sqlmux";
  inherit version;

  src = fetchFromGitHub {
    owner = "efremovich";
    repo = "sqlmux";
    rev = "58edd6623c7ebc49780a2286e0e616fc709e87c9";
    hash = "sha256-g+Ug4ksjTAfLhF4PvvNxrN3E5TdBVMhSQxMfE0NtV7I=";
  };

  subPackages = [ "cmd/sqlmux" ];

  ldflags = [
    "-s"
    "-w"
    "-X main.version=v${version}"
  ];

  vendorHash = "sha256-myRwEdvsGiwz/RtcRXAFdbkYAzZ1Egi9pwJYRsyfn8g=";

  meta = {
    description = "tmux-style terminal database client with Vim keybindings";
    homepage = "https://github.com/efremovich/sqlmux";
    license = lib.licenses.mit;
    mainProgram = "sqlmux";
  };
}
