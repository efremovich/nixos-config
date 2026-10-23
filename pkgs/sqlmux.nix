{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
let
  version = "0.6.1";
in
buildGoModule {
  pname = "sqlmux";
  inherit version;

  src = fetchFromGitHub {
    owner = "kackerx";
    repo = "sqlmux";
    rev = "v${version}";
    hash = "sha256-bwENK8KsE6lV03Xv0/96ZuQaVXnw2BW3cXtuBWLqrhs=";
  };

  subPackages = [ "cmd/sqlmux" ];

  ldflags = [
    "-s"
    "-w"
    "-X main.version=v${version}"
  ];

  vendorHash = "sha256-pOsM3Azu7rBRBSQUbmlNtYRAGpB+GkwObioKrfm54aw=";

  meta = {
    description = "tmux-style terminal database client with Vim keybindings";
    homepage = "https://github.com/kackerx/sqlmux";
    license = lib.licenses.mit;
    mainProgram = "sqlmux";
  };
}
