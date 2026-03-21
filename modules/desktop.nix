# GNOME Desktop Environment
{ pkgs, ... }:

{
  # ── Desktop Environment ───────────────────────────────────
  services.desktopManager.gnome.enable = true;
  services.displayManager.gdm.enable = true;
  services.power-profiles-daemon.enable = false; # conflicts with auto-cpufreq

  # Strip GNOME bloat — keep only shell, settings, and essentials
  environment.gnome.excludePackages = with pkgs; [
    epiphany          # web browser
    geary             # email client
    gnome-calendar
    gnome-characters
    gnome-clocks
    gnome-contacts
    gnome-maps
    gnome-music
    gnome-photos
    gnome-tour
    gnome-weather
    gnome-connections # RDP client
    gnome-console     # terminal (we use kitty)
    gnome-text-editor # text editor (we use neovim)
    snapshot          # camera
    totem             # video player
    yelp              # help viewer
    baobab            # disk usage
    simple-scan       # scanner
    gnome-logs
    gnome-font-viewer
    gnome-system-monitor # (we use htop)
    evince            # document viewer
    loupe             # image viewer
    file-roller       # archive manager
    seahorse          # password/key manager
  ];

  # GNOME manages its own portal — only gnome portal needed
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
  };

  # ── Hardware / Power (tuned for Celeron N4020) ───────────
  services.auto-cpufreq = {
    enable = true;
    settings = {
      battery = {
        governor = "powersave";
        turbo = "never";
        energy_performance_preference = "power";
      };
      charger = {
        governor = "performance";
        turbo = "auto";
        energy_performance_preference = "performance";
      };
    };
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;
  services.printing.browsed.enable = false; # CVE hardening

  # Flatpak support
  # Note: Flatpaks are not managed by NixOS and can lead to a non-declarative system state.
  services.flatpak.enable = true;

  # Fonts
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
    inter
  ];
}
