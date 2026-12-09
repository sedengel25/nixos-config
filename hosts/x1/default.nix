{ ... }:

{
  imports = [
    # Per-machine hardware — generated ON this machine, see the placeholder file.
    ./hardware-configuration.nix

    # Shared, reusable modules (toggle per host by including/excluding them).
    ../../modules/common.nix
    ../../modules/desktop.nix
    ../../modules/audio.nix
    ../../modules/bluetooth.nix
    ../../modules/eduvpn.nix
    ../../modules/ausweisapp.nix
    ../../modules/tailscale.nix
    ../../modules/syncthing.nix
    ../../modules/monitoring.nix

    # System-level user account.
    ../../users/sebi.nix
  ];

  # --- Host identity ---
  networking.hostName = "nixos-x1";

  # --- Bootloader (Dual-Boot mit Windows) ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 3;

  # --- WICHTIG: pro Host, nicht ändern nach Erstinstallation ---
  system.stateVersion = "26.05";
}
