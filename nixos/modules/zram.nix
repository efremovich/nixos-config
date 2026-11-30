{
  zramSwap = {
    enable = true;
    algorithm = "lz4";
    memoryPercent = 100;
    priority = 999;
  };

  # zram — это сжатие в RAM, поэтому можно агрессивнее вытеснять холодные
  # страницы в zram до исчерпания реальной памяти. Это сглаживает всплески
  # memory pressure и снижает вероятность срабатывания systemd-oomd.
  boot.kernel.sysctl."vm.swappiness" = 100;
}
