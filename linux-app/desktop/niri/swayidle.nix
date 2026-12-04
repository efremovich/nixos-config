# Ref: https://github.com/hallettj/home.nix/blob/main/home-manager/features/niri/swayidle.nix
{ pkgs, lib, ... }:
let
  niri-bin = "${pkgs.niri}/bin/niri";
in
{
  home.packages = with pkgs; [ swaylock ];
  services.swayidle =
    let
      seconds = 1;
      minutes = 60 * seconds;
      screen-blank-timeout = 10 * minutes;
      lock-after-blank-timeout = 15 * minutes;
      sleep-timeout = 25 * minutes;

      loginctl = "${pkgs.systemd}/bin/loginctl";
      systemctl = "${pkgs.systemd}/bin/systemctl";
      swaylock = "${pkgs.swaylock}/bin/swaylock";

      lock-session = pkgs.writeShellScript "lock-session" ''
        ${swaylock} -f
        ${niri-bin} msg action power-off-monitors
      '';

      ac-online = pkgs.writeShellScript "ac-online" ''
        for p in /sys/class/power_supply/*; do
          [ "$(cat "$p/type" 2>/dev/null)" = "Mains" ] || continue
          [ "$(cat "$p/online" 2>/dev/null)" = "1" ] && exit 0
        done
        exit 1
      '';

      # Автоматический сон по простою — только от батареи.
      # На десктопе без Mains-источника поведение прежнее (сон срабатывает).
      # --no-block обязателен: с -w systemctl suspend блокирует event loop
      # swayidle, и before-sleep выполнился бы только после resume.
      suspend-if-battery = pkgs.writeShellScript "suspend-if-battery" ''
        ${ac-online} || ${systemctl} --no-block suspend
      '';
    in
    {
      enable = true;
      timeouts = [
        {
          timeout = screen-blank-timeout;
          command = "${niri-bin} msg action power-off-monitors";
        }
        {
          timeout = screen-blank-timeout + lock-after-blank-timeout;
          command = "${loginctl} lock-session";
        }
        {
          timeout = sleep-timeout;
          command = suspend-if-battery.outPath;
        }
      ];
      events = {
        lock = lock-session.outPath;
        # swaylock -f возвращается только после захвата ext-session-lock,
        # поэтому -w удерживает delay-ингибитор до реальной блокировки сессии.
        before-sleep = lock-session.outPath;
        after-resume = "${pkgs.mako}/bin/makoctl reload || true";
      };
      systemdTargets = [ "niri.service" ];
    };

  systemd.user.services.swayidle.Unit.After = lib.mkForce "niri.service";
}
