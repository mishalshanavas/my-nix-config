{ lib, ... }:

{
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    connect-timeout = 5;
    builders-use-substitutes = true;
    substituters = lib.mkForce [
      "https://cache.nixos.org/"
      "https://niri.cachix.org"
    ];
    fallback = true;
    max-jobs = 1;
    cores = 2;
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  nixpkgs.config.allowUnfree = true;
}
