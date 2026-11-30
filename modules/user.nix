{ pkgs, ... }:

{
  # My personal user profile.
  users.users."lazyferret" = {
    isNormalUser = true;
    description = "LazyFerret";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];

    # packages = with pkgs; [];

    shell = pkgs.zsh;
  };

}
