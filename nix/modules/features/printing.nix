{ pkgs, ... }:

{
  services.printing = {
    enable = true;
    browsing = true;
    webInterface = true;
    drivers = with pkgs; [
      canon-cups-ufr2
      gutenprint
      foomatic-db-ppds
      foomatic-db-engine
      ghostscript
    ];
  };

  hardware.sane = {
    enable = true;
    extraBackends = with pkgs; [
      sane-airscan
    ];
  };

  environment.systemPackages = with pkgs; [
    cups
    cups-pk-helper
    foomatic-db
    foomatic-db-engine
    foomatic-db-ppds
    ghostscript
    gutenprint
    sane-airscan
    simple-scan
    system-config-printer
  ];
}
