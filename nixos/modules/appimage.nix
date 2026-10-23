{
  # Запуск AppImage через appimage-run (FHS-окружение + FUSE)
  programs.appimage = {
    enable = true;
    binfmt = true;   # опционально: ./file.AppImage запускается напрямую, без appimage-run
  };
}
