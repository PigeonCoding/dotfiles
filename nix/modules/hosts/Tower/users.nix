{ pkgs, ... }:

{
  users = {
    mutableUsers = true;
    users = {
      pigeon = {
        isNormalUser = true;
        description = "pigeon";
        home = "/home/pigeon";
        shell = pkgs.zsh;
        extraGroups = [
          "networkmanager"
          "wheel"
          "video"
          "render"
          "docker"
          "libvirtd"
          "lp"
          "i2c"
          "uucp"
          "cups"
        ];
        packages = with pkgs; [
          kdePackages.kate
          thunderbird
        ];
      };

      papa = {
        isNormalUser = true;
        home = "/home/papa";
        shell = pkgs.bash;
        extraGroups = [
          "wheel"
        ];
      };
    };
  };
}
