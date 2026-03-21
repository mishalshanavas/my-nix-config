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

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 6;
  boot.loader.systemd-boot.editor = false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.tmp.cleanOnBoot = true;

  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_IN";

  environment.systemPackages = with pkgs; [
    curl
    wget
    unzip
  ];

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  services.fstrim.enable = true;
  services.fwupd.enable = true;
  services.thermald.enable = true;

  zramSwap = {
    enable = true;
    memoryPercent = 50;
    algorithm = "zstd";
  };

  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;
    freeSwapThreshold = 10;
  };

  boot.kernel.sysctl = {
    "vm.swappiness" = 100;
    "vm.vfs_cache_pressure" = 50;
    "vm.dirty_ratio" = 10;
    "vm.dirty_background_ratio" = 5;
  };

  system.stateVersion = "23.11";

  nixpkgs.overlays = [
    antigravity-nix.overlays.default
  ];

  programs.ssh.knownHosts."100.73.170.69".publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINBS7uPu/oW2PLyrtC6bUmVMN/0qr5ntRIA9BV7bii3m";

  system.autoUpgrade.enable = true;
  system.autoUpgrade.allowReboot = false;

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