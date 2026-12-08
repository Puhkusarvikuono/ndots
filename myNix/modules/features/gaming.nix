{
  flake.nixosModules.gaming = 
    { pkgs, ... }:
    {
    programs = {
      gamemode.enable = true;
      gamescope.enable = true;
      steam.enable = true;
    };
      
    environment.systemPackages = with pkgs; [
      retroarch-free
    ];
  };
}
