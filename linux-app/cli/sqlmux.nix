{ config, pkgs, ... }:
let
  sqlmux = pkgs.callPackage ../../pkgs/sqlmux.nix { };
  colors = config.lib.stylix.colors.withHashtag;
in
{
  # libsecret — secret-tool, которым sqlmux сохраняет пароли в keyring.
  home.packages = [
    sqlmux
    pkgs.libsecret
  ];

  # config.toml — sops-секрет; ссылка создаётся home-manager, а не root.
  xdg.configFile."sqlmux/config.toml".source =
    config.lib.file.mkOutOfStoreSymlink "/run/secrets/sqlmux_config";

  # Тема повторяет системную палитру Stylix (catppuccin-latte).
  xdg.configFile."sqlmux/themes/catppuccin-latte.toml".text = ''
    # Generated from the Stylix base16 palette (catppuccin-latte).
    bg            = "${colors.base00}"
    pane_bg       = "${colors.base00}"
    fg            = "${colors.base05}"
    fg_muted      = "${colors.base04}"
    dim           = "${colors.base03}"
    border        = "${colors.base02}"
    focus         = "${colors.base0D}"
    warn          = "${colors.base0A}"
    zoom          = "${colors.base0D}"
    match         = "${colors.base0A}"
    cursor        = "${colors.base02}"
    cursor_blur   = "${colors.base01}"
    select        = "${colors.base01}"
    row           = "${colors.base01}"
    row_alt       = "${colors.base00}"
    visual        = "${colors.base02}"
    selected      = "${colors.base02}"
    search        = "${colors.base0A}"
    search_current = "${colors.base09}"
    yank          = "${colors.base0A}"
    edited_bg     = "${colors.base06}"
    error         = "${colors.base08}"
    error_bg      = "${colors.base0F}"
    info          = "${colors.base0C}"
    bar           = "${colors.base01}"
    sep           = "${colors.base02}"
    production    = "${colors.base08}"

    keyword       = "${colors.base0E}"
    sql_string    = "${colors.base0B}"
    comment       = "${colors.base03}"
    sql_table     = "${colors.base0C}"
    sql_column    = "${colors.base09}"
    sql_operator  = "${colors.base04}"

    number        = "${colors.base0E}"
    string        = "${colors.base0B}"
    time          = "${colors.base09}"
    bool          = "${colors.base08}"
    json          = "${colors.base0C}"
    pk            = "${colors.base09}"
    func          = "${colors.base0C}"
  '';
}
