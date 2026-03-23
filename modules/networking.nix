{ ... }:

{
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  networking.networkmanager.insertNameservers = [ "1.1.1.1" "1.0.0.1" ];

  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [ 22 ];
  networking.firewall.checkReversePath = "loose";
  networking.firewall.allowPing = false;
  # networking.firewall.allowedUDPPorts = [ ];

  services.tailscale.enable = true;
}
