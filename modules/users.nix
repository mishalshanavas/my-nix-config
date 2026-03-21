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
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID7gMvStoIRL0LRXIzC3oRJNSzXQPj8dnMA0LKOwgUc3 mishal@nixos"
    ];
  };
}
