{ config, lib, ... }:
{
  imports = [
    ../common.nix
    ./hardware.nix
  ];

  hardware.cpu.amd.updateMicrocode = true;

  # Pascal: no open kernel module, and 580 is the last driver branch for it.
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    modesetting.enable = true;
  };
  programs.sway.extraOptions = [ "--unsupported-gpu" ];

  programs.steam.enable = true;

  time.timeZone = lib.mkForce "Europe/Lisbon";
}
