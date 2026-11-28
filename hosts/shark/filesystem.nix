{
  fileSystems = {
    "/mnt/disk1" = {
      device = "/dev/disk/by-uuid/b8f799ca-3484-4b26-9a65-04a2fd1b9c99";
      fsType = "ext4";
      options = [
        "noatime"
        "nofail"
        "x-gvfs-show"
      ];
    };

    "/mnt/disk2" = {
      device = "/dev/disk/by-uuid/9a87ed7c-672a-4f36-8f7b-70807fffbe73";
      fsType = "btrfs";
      options = [
        "compress=zstd:3"
        "autodefrag"
        "noatime"
        "nofail"
        "x-gvfs-show"
      ];
    };
  };
}
