{ ... }:

{
  services.zram-generator = {
    enable = true;
    settings.zram0 = {
      zram-size = 7875;
      compression-algorithm = "zstd";
    };
  };
}
