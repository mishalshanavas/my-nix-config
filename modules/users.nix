# User accounts
{ pkgs, ... }:

{
  # Enable zsh system-wide (required for it to be a valid login shell)
  programs.zsh.enable = true;

  users.users.mishal = {
    isNormalUser = true;
    description = "mishal";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
  };
}
