# Networking configuration
{ ... }:

{
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Cloudflare DNS (1.1.1.1) + fallback (1.0.0.1)
  networking.nameservers = [ "1.1.1.1" "1.0.0.1" ];
  networking.networkmanager.insertNameservers = [ "1.1.1.1" "1.0.0.1" ];

  # Firewall
  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [ 22 ];
  # networking.firewall.allowedUDPPorts = [ ];

  # Tailscale
  services.tailscale.enable = true;
}
