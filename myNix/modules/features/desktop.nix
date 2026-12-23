{ self, inputs, ... }:
{
  flake.nixosModules.desktop =
    { pkgs, lib, ... }: let
    selfpkgs = self.packages."${pkgs.stdenv.hostPlatform.system}";
    in {
      imports = [
        self.nixosModules.firefox
        self.nixosModules.chromium
        self.nixosModules.noctalia
        inputs.umbriel.nixosModules.default
      ];

      fonts.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
        ubuntu-sans
        cm_unicode
        corefonts
        unifont
      ];
      
      fonts.fontconfig.defaultFonts = {
        serif = ["Ubuntu Sans"];
        sansSerif = ["Ubuntu Sans"];
        monospace = ["JetBrainsMono Nerd Font"];
      };

      programs.niri.enable = true;
      programs.umbriel.enable = true;
      programs.niri.package = selfpkgs.niri;

      services.upower.enable = true;
      services.power-profiles-daemon.enable = true;
      security.polkit.enable = true;
      services.udisks2.enable = true;
      services.gvfs.enable = true;
      hardware = {
        enableAllFirmware = true;
        bluetooth.enable = true;
        bluetooth.powerOnBoot = true;
      };

      time.timeZone = "Europe/Helsinki";
      i18n.defaultLocale = "en_US.UTF-8";
      i18n.extraLocaleSettings = {
        LC_ADDRESS = "fi_FI.UTF-8";
        LC_IDENTIFICATION = "fi_FI.UTF-8";
        LC_MEASUREMENT = "fi_FI.UTF-8";
        LC_MONETARY = "fi_FI.UTF-8";
        LC_NAME = "fi_FI.UTF-8";
        LC_NUMERIC = "fi_FI.UTF-8";
        LC_PAPER = "fi_FI.UTF-8";
        LC_TELEPHONE = "fi_FI.UTF-8";
        LC_TIME = "fi_FI.UTF-8";
      };

      services.xserver.xkb = {
        layout = "fi";
        variant = "nodeadkeys";
      };

      console.keyMap = "fi";
      
      environment.systemPackages = [
        pkgs.vim
        pkgs.git
        pkgs.nautilus
        pkgs.wl-clipboard
        pkgs.mpv
        pkgs.bibata-cursors
        selfpkgs.kitty
      ];

      environment.sessionVariables = {
        XCURSOR_THEME = "Bibata-Modern-Classic";
        XCURSOR_SIZE = "24";
      };

      programs.yazi = {
        enable = true;
      };
    };
}
