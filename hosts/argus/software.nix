{ config, lib, pkgs, ... }:
{
  services = {
    adguardhome = {
      enable = true;
      settings.http.address = "0.0.0.0:3000";
    };
    openssh.enable = true;
    xserver = {
      enable = false;
      xkb = {
        layout = "pl";
        variant = "";
      };
    };
  };

  environment.systemPackages = with pkgs; [ kubectl ];
}
