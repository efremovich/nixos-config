{ pkgs, ... }:
{
  imports = [ ./mpv.nix ];

  home.packages = with pkgs; [
    imv
    # mpv ставится модулем programs.mpv (см. ./mpv.nix) — он обёрнут вместе со скриптами
    ffmpeg
    ffmpegthumbnailer
    mediainfo
    yt-dlp
    ueberzugpp
    yandex-music
    # USB Audio (XMOS UAC2 и др.): диагностика и выбор выхода
    alsa-utils
    pavucontrol
    usbutils
  ];
}
