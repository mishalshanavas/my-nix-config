# Main NixOS configuration — imports modular components.
# Edit individual modules under ./modules/ for specific concerns.

{ pkgs, antigravity-nix, ... }:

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

  # ── Compressed RAM swap (tuned for 8 GB) ─────────────────
  zramSwap = {
    enable = true;
    memoryPercent = 50;    # 4 GB compressed swap
    algorithm = "zstd";    # Best compression ratio
  };

  # ── OOM protection ───────────────────────────────────────
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;  # Trigger at 5% free RAM
    freeSwapThreshold = 10;
  };

  # ── Kernel tuning for low-RAM ────────────────────────────
  boot.kernel.sysctl = {
    "vm.swappiness" = 100;            # Aggressively use zram
    "vm.vfs_cache_pressure" = 50;     # Keep dentries/inodes in cache
    "vm.dirty_ratio" = 10;
    "vm.dirty_background_ratio" = 5;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "23.11"; # Did you read the comment?

  nixpkgs.overlays = [
    antigravity-nix.overlays.default
  ];

  # ── SSH Known Hosts ──────────────────────────────────────
  programs.ssh.knownHosts."100.73.170.69".publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINBS7uPu/oW2PLyrtC6bUmVMN/0qr5ntRIA9BV7bii3m";

  system.autoUpgrade.enable = true;
  system.autoUpgrade.allowReboot = false;

  # ── Remote build offloading ──────────────────────────────
  nix.distributedBuilds = true;
  nix.buildMachines = [
    {
      hostName = "100.73.170.69";
      protocol = "ssh-ng";
      sshUser = "website";
      sshKey = "/etc/nixos/builder-key";
      system = "x86_64-linux";
      maxJobs = 8;
      speedFactor = 20;
      supportedFeatures = [ "nixos-test" "benchmark" "big-parallel" "kvm" ];
      mandatoryFeatures = [ ];
    }
  ];
}