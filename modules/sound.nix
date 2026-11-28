{ pkgs, ... }: 

{
  # Ensure pulseaudio is disabled.
  services.pulseaudio.enable = false;

  # Allows pipewire to use realtime scheduler
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
