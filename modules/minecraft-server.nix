{ config, pkgs, ... }:

{
  system.stateVersion = "25.11";

  services.minecraft-server = {
    enable = true;
    eula = true;          
    openFirewall = true;
    serverProperties = {
      gamemode = "survival";
      difficulty = "normal";
      max-players = 10;
    };
    jvmOpts = "-Xms2G -Xmx8G";
  };

  networking.firewall.allowedTCPPorts = [ 25565 ];
}
