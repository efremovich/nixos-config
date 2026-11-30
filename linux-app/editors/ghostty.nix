{ _, ... }:
{
  programs.ghostty = {
    enable = true;

    enableFishIntegration = true;

    systemd.enable = true;

    settings = {
      # --- window (как alacritty window.*) ---
      window-decoration = "none"; # decorations = "NONE"
      window-padding-x = 10; # padding.x
      window-padding-y = 10; # padding.y
      window-padding-balance = true; # симметричные отступы

      # background-opacity / font-family / font-size / theme / цвета задаёт stylix

      # --- cursor ---
      cursor-style = "block"; # shape = "Block"
      cursor-style-blink = true; # blinking = "On"
      shell-integration-features = "no-cursor"; # иначе bar в промпте

      # --- поведение: паритет с alacritty + удобства ---
      confirm-close-surface = false;
      copy-on-select = false;
      mouse-hide-while-typing = true;
    };
  };
}
