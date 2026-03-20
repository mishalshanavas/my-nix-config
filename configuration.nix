# Main NixOS configuration — imports modular components.
# Edit individual modules under ./modules/ for specific concerns.

{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/nix-settings.nix
    ./modules/networking.nix
    ./modules/desktop.nix
    ./modules/audio.nix
    ./modules/users.nix
    ./modules/home/mishal.nix
  ];

  # ── Boot ─────────────────────────────────────────────────
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 6;
  boot.loader.systemd-boot.editor = false;  # Prevent kernel cmdline edits at boot
  boot.loader.efi.canTouchEfiVariables = true;
  boot.tmp.cleanOnBoot = true;

  # ── Locale & Timezone ────────────────────────────────────
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_IN";

  # ── System packages ─────────────────────────────
  environment.systemPackages = with pkgs; [
    curl
    wget
    unzip
  ];

  # ── Services ─────────────────────────────────────────────
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  # ── Hardware services (Intel) ────────────────────────────
  services.fstrim.enable = true;   # SSD/NVMe TRIM
  services.fwupd.enable = true;    # Firmware updates
  services.thermald.enable = true; # Intel thermal management
  zramSwap.enable = true;          # Compressed RAM swap

  system.stateVersion = "25.11";
}