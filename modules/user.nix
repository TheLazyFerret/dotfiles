{ pkgs, username, fullname, ... }:

{
  # My personal user profile.
  users.users."${username}" = {
    isNormalUser = true;
    description = "${fullname}";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];

    shell = pkgs.zsh;
  };

}
