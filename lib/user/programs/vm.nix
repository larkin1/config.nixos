{ pkgs, username, ... }:
# thx to https://crescentro.se/posts/windows-vm-nixos/
{
  virtualisation = {
    libvirtd = {
      enable = true;
      qemu.swtpm.enable = true;
    };
    spiceUSBRedirection.enable = true;
  };

  programs.virt-manager.enable = true;

  users.groups = {
    libvirtd.members = [ username ];
    kvm.members = [ username ];
  };

  environment.systemPackages = with pkgs; [
    dnsmasq
    phodav
  ];
}
