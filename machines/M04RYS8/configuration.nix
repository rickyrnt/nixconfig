{
  config,
  pkgs,
  inputs,
  lib,
  lit,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ./laptop.nix
  ];

  # virtualization
  programs.virt-manager.enable = true;
  users.groups.livirtd.members = ["rickyrnt"];
  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
  
  boot.binfmt.emulatedSystems = [ "aarch64-linux" "x86_64-windows" ];

  services.openssh.authorizedKeysFiles = [ 
    "/home/rickyrnt/nixos/secrets/aola-morris.pub" 
    "/home/rickyrnt/nixos/secrets/jegra-morris.pub" 
  ];
  
  services.onedrive.enable = false;
  
  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [ "*" ];
        settings.main = {
          home = "play";
          pageup = "nextsong";
          pagedown = "previoussong";
        };
      };
    };
  };
  
  services.sunshine = {
    enable = true;
    package = pkgs.sunshine.override { 
      cudaSupport = true; 
      cudaPackages = pkgs.cudaPackages;
    };
    # openFirewall = true;
  };
  systemd.user.services.sunshine.environment.CUDA_VISIBLE_DEVICES = "0";
  
  systemd.user.timers."wakelights" = {
    wantedBy = lib.mkForce [ "timers.target" ];
    timerConfig = {
      OnCalendar = "*-*-* 10:10:00";
    };
  };
  systemd.user.services."wakelights" = {
    script = ''
      ${lit}/bin/lit w
    '';
    serviceConfig = {
      Type = "oneshot";
    };
  };

  environment.systemPackages = with pkgs; [
    virtio-win
    libvirt-glib
    virtiofsd
    
    archipelago
  ];
  
  networking.firewall.allowedTCPPorts = [
    27015
    27016
  ];
  networking.firewall.allowedUDPPorts = [
    27015
    27016
  ];

  programs.wireshark.enable = true;

  services.flatpak.enable = true;

  system.stateVersion = "24.11"; # Did you read the comment?
}
