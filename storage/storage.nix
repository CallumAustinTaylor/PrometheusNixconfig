{ config, pkgs, ... }:

{
    fileSystems."/warehouse" = {
    device = "/dev/disk/by-label/warehouse";
    fsType = "btrfs";
    options = [ 
      "defaults"
      "compress=zstd"
      "noatime"
    ];
  };
}
