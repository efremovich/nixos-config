{ pkgs, ... }:
{
  programs.mpv = {
    # Без enable модуль home-manager ничего не пишет: скрипты и конфиг ниже мертвы.
    enable = true;

    scripts = [
      pkgs.mpvScripts.mpris # MPRIS: playerctl, медиа-клавиши, виджет Waybar
      pkgs.mpvScripts.uosc # OSC, меню, плейлист, спидбар
      pkgs.mpvScripts.thumbfast # превью кадра на таймлайне (рисует uosc)
      pkgs.mpvScripts.sponsorblock # пропуск sponsor/intro/outro на YouTube
      pkgs.mpvScripts.quality-menu # смена видео/аудио формата yt-dlp на лету
    ];

    config = {
      # Интерфейс рисует uosc — встроенный OSC и его полоса не нужны
      osc = false;
      osd-bar = false;

      # AMD (Mesa/VAAPI): аппаратное декодирование с откатом на софт
      hwdec = "auto-safe";

      # yt-dlp: лучший видео+аудио поток, при отсутствии — лучший общий
      ytdl-format = "bv*+ba/b";

      # Продолжать с последней позиции при повторном открытии файла
      save-position-on-quit = true;

      # Туда же, куда сохраняет niri (screenshot-path в config.kdl)
      screenshot-directory = "~/Pictures/Screenshots";
    };

    bindings = {
      # quality-menu сам биндингов не создаёт
      "F" = "script-binding quality_menu/video_formats_toggle";
      "Alt+f" = "script-binding quality_menu/audio_formats_toggle";
    };

    scriptOpts = {
      # Не сообщать на sponsor.ajay.app о просмотренном спонсорском сегменте
      sponsorblock = {
        report_views = false;
      };
    };
  };
}
