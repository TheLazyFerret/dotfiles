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

    # Default shell.
    shell = pkgs.zsh;
  };

}
