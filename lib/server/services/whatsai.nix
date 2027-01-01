{
  inputs,
  hostname,
  config,
  ...
}:

let
  lanBlock = {
    IPAddressDeny = [
      "10.0.0.0/8"
      "172.16.0.0/12"
      "192.168.0.0/16"
      "169.254.0.0/16"
      "fc00::/7"
      "fe80::/10"
    ];
    IPAddressAllow = [
      "localhost"
      "10.0.0.0/32"
    ];
  };
in
{
  imports = [
    ../sites.nix
    inputs.whatsai.nixosModules.default
  ];

  sops.secrets.whatsai-env = { };

  systemd.services = {
    whatsai.serviceConfig = lanBlock;
    whatsai-aria2.serviceConfig = lanBlock;
    whatsai-pot.serviceConfig = lanBlock;
  };

  boot.kernelModules = [ "overlay" ];

  services.whatsai = {
    sandboxPorts = [ config.server.sites."boo.sprk.foo".port ];
    nixStore.enable = true;
    enable = true;
    environmentFile = config.sops.secrets.whatsai-env.path;
    environment = {
      TZ = "Australia/Sydney";
      WHATSAI_PUBLIC_URL = "https://what.sprk.foo";
    };
  };

  microvm = {
    volumes = [
      {
        image = "/var/lib/microvms/${hostname}/whatsai.img";
        size = 102400; # 100 GiB
        mountPoint = "/var/lib/whatsai";
        label = "whatsai";
      }
    ];
  };
}
