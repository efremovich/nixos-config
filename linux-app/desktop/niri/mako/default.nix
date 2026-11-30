{ pkgs, ... }: {
  services.mako = {
    enable = true;
    settings = {
      # Внешний вид
      border-radius = 4;
      background-color = "#eff1f5";
      text-color = "#4c4f69";
      border-color = "#8839ef";
      progress-color = "#ccd0da";
      font = "CaskaydiaCoveNerdFontPropo 13";

      # Позиция и размеры
      anchor = "top-right"; # Фиксированная позиция
      layer = "overlay";
      margin = 10;
      height = 500;
      width = 600;

      # Поведение
      default-timeout = 15000; # 15 секунд для обычных
      ignore-timeout = false; # Не игнорировать таймаут при наведении
      sort = "-time";

      # Иконки
      icons = true;
      max-icon-size = 64;

    };
    extraConfig = "
    [urgency=low]
      border-color=#fe640b
    [category=mpd]
      default-timeout=2000
      group-by=category
      ";
  };

  # mako должен работать постоянно, а не через D-Bus активацию: иначе
  # dbus-broker выставляет OOMScoreAdjust=200 и systemd-oomd убивает его
  # при давлении по памяти (чаще всего после suspend/resume). Firefox после
  # перезапуска mako держит «протухшее» D-Bus-соединение и молча перестаёт
  # слать уведомления (Telegram/blueman переподключаются — поэтому работают).
  systemd.user.services.mako = {
    Unit = {
      Description = "mako notification daemon";
      Documentation = [ "man:mako(1)" ];
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
      ConditionEnvironment = "WAYLAND_DISPLAY";
    };
    Service = {
      Type = "dbus";
      BusName = "org.freedesktop.Notifications";
      ExecStart = "${pkgs.mako}/bin/mako";
      ExecReload = "${pkgs.mako}/bin/makoctl reload";
      Restart = "always";
      RestartSec = 2;
      OOMScoreAdjust = -500;
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
