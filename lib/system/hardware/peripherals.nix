{ pkgs, ... }:

{
  services.udev.packages = [
    (pkgs.runCommand "hidraw-uaccess" { } ''
      mkdir -p $out/lib/udev/rules.d
      echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", TAG+="uaccess"' > $out/lib/udev/rules.d/70-hidraw.rules
    '')
  ];
}
