# GNOME Desktop Environment, display manager, fonts, and bloatware removal
{ pkgs, ... }:

{
  # Enable the X11 windowing system (needed for XWayland)
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver.xkb.layout = "us";

  # Enable CUPS to print documents
  services.printing.enable = true;
  services.printing.browsed.enable = false;  # CVE hardening

  # Flatpak support
  services.flatpak.enable = true;

  # GNOME system packages
  environment.systemPackages = with pkgs; [
    gnome-tweaks
  ];

  # Remove GNOME bloatware
  environment.gnome.excludePackages = with pkgs; [
    epiphany
    geary
    gnome-music
    gnome-photos
    gnome-contacts
    gnome-maps
    gnome-weather
    gnome-tour
    gnome-clocks
    gnome-calendar
    gnome-calculator
    gnome-console
    gnome-terminal
    gnome-text-editor
    simple-scan
    totem
    yelp
    cheese
    rhythmbox
    gnome-logs
    gnome-system-monitor
  ];

  # Fonts
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
    inter
  ];
}
