{ lib, ... }:

{
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    connect-timeout = 5;
    builders-use-substitutes = true;
    substituters = lib.mkForce [
      "https://cache.nixos.org/"
    ];
    fallback = true;
    max-jobs = "auto";
    cores = 2;
    warn-dirty = false;
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  nixpkgs.config.allowUnfree = true;
}
