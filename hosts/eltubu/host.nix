# eltubu — рабочая станция (1С / HASP, VPN, docker).
{ user, ... }:
{

  # Крышка: сон только от батареи; от сети и в доке/с внешним монитором — не спать.
  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  virtualisation.docker.enable = true;
  services = {
    getty.autologinUser = user;
    wireguard-wg0.enable = true;
    v2raya.enable = true;
    hasp.enable = true;
    ideco.enable = true;
    kesl = {
      enable = true;
      adminUser = "efremov";
    };
  };
}
