{ pkgs, ... }:

{

  # UDEV rules for fixing suspend instant wakeup
  services.udev.extraRules =  ''
    ACTION=="add", SUBSYSTEM=="pci", DRIVER=="pcieport", ATTR{power/wakeup}="disabled"
  '';

  # Suspend most of the time works pretty bad, therefore will disable it
  systemd.targets.suspend.enable = false;
}
