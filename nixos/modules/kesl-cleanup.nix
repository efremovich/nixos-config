# KESL was removed from the configuration. Its module used to convert
# /etc/systemd/system from a symlink into a real directory and copy units there.
# Those stale units stay enabled in later generations and make
# switch-to-configuration fail on kesl-postconfigure.service, so remove them.
{ ... }:
{
  config = {
    system.activationScripts.removeKeslUnits = {
      deps = [ "etc" ];
      text = ''
        units="kesl.service kesl-postconfigure.service kesl-fix-perms.service kesl-fix-perms.timer"

        # On a clean NixOS system this path is a symlink into /etc/static.
        # Never remove files through it.
        if [ -d /etc/systemd/system ] && [ ! -L /etc/systemd/system ]; then
          for u in $units; do
            rm -f "/etc/systemd/system/$u"
            for d in /etc/systemd/system/*.wants /etc/systemd/system/*.requires; do
              [ -d "$d" ] || continue
              rm -f "$d/$u"
            done
          done
          rm -rf /etc/systemd/system/kesl.service.d
        fi

        # Unit copy placed in a systemd search path by the old module.
        rm -f /usr/lib/systemd/system/kesl.service
      '';
    };
  };
}
