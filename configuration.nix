{ pkgs, antigravity-nix, ... }:

let
  # Toggle remote builder usage. Default is remote-first.
  useRemoteBuilder = true;
in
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

  boot.kernelPackages = pkgs.linuxPackages_latest;
  programs.nix-ld.enable = true;
  boot.initrd.systemd.enable = true;
  security.sudo.wheelNeedsPassword = true;
  boot.loader.systemd-boot.consoleMode = "max";
  services.locate.enable = true;
  documentation.man.enable = true;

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
    "kernel.unprivileged_userns_clone" = 0;
  };

  system.stateVersion = "23.11";

  nixpkgs.overlays = [
    antigravity-nix.overlays.default
  ];
  programs.ssh.knownHosts."100.73.170.69".publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINBS7uPu/oW2PLyrtC6bUmVMN/0qr5ntRIA9BV7bii3m";

  system.autoUpgrade.enable = true;
  system.autoUpgrade.allowReboot = false;

  nix.distributedBuilds = useRemoteBuilder;
  nix.buildMachines = if useRemoteBuilder then [
    {
      hostName = "100.73.170.69";
      protocol = "ssh-ng";
      sshUser = "website";
      sshKey = "/etc/nixos/builder-key";
      system = "x86_64-linux";
      # 32 vCPUs but only ~15 GiB RAM: keep parallelism moderate to avoid OOM.
      maxJobs = 12;
      speedFactor = 40;
      supportedFeatures = [ "nixos-test" "benchmark" "big-parallel" ];
      mandatoryFeatures = [ ];
    }
  ] else [ ];
}