{ ... }: 

{
  # I prefer podman to docker, I am so used from silverblue.
  # I also always use rootless podman.
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    #defaultNetwork.settings.dns_enabled = true;
  };
}
