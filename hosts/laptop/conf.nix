{ pkgs, ... }:

{
  imports = [
    ./hardware.nix
    ./home.nix

    ../../lib/system/core/locale.nix
    ../../lib/system/core/bootloader.nix
    ../../lib/system/core/base.nix

    ../../lib/system/hardware/peripherals.nix
    ../../lib/system/hardware/disk-optimisations.nix
    ../../lib/system/hardware/power_management.nix
    ../../lib/system/hardware/power_triggers.nix
    ../../lib/system/hardware/printers.nix
    ../../lib/system/hardware/logi.nix
    ../../lib/system/hardware/intel.nix

    ../../lib/system/services/bluetooth.nix
    ../../lib/system/services/pipewire.nix
    ../../lib/system/services/network.nix
    ../../lib/system/services/nordvpn.nix

    ../../lib/system/desktop/fonts.nix
    ../../lib/system/desktop/desktop.nix

    ../../lib/system/dev/nvim.nix

    ../../lib/system/security/global.nix

    ../../lib/server/remote-ssh.nix
  ];

  boot.tmp.useTmpfs = true; # Use RAM for /tmp

  boot.loader.timeout = 5;

  swapDevices = [
    {
      device = "/swapfile";
      size = 8192;
    }
  ];

  environment.systemPackages = with pkgs; [
    brightnessctl
  ];
}
