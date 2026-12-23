{
  lib,
  inputs,
  self,
  ...
}: {
  flake.wrappers.environment = {pkgs, ...}: let
    selfpkgs = self.packages."${pkgs.stdenv.hostPlatform.system}";
  in {
    imports = [self.wrapperModules.fish];
    binName = "fish";
    runtimePkgs = [
      # nix
      pkgs.nil
      pkgs.nixd
      pkgs.statix
      pkgs.alejandra
      pkgs.manix
      pkgs.nix-inspect
      pkgs.nh

      # other
      pkgs.bat
      pkgs.eza
      pkgs.gh
      pkgs.pydf
      pkgs.file
      pkgs.unzip
      pkgs.zip
      pkgs.p7zip
      pkgs.wget
      pkgs.killall
      pkgs.fzf
      pkgs.htop
      pkgs.btop
      pkgs.fd
      pkgs.zoxide
      pkgs.ripgrep
      pkgs.fastfetch
      pkgs.tree-sitter
      pkgs.imagemagick
      pkgs.imv
      pkgs.ffmpeg-full
      pkgs.yt-dlp

      # wrapped
      selfpkgs.neovim
      selfpkgs.git
      selfpkgs.starship
      selfpkgs.alacritty
      ];
      env = {
        EDITOR = lib.getExe selfpkgs.neovim;
      };
    };

    flake.wrappers.desktop = {pkgs, ...}: let
      selfpkgs = self.packages."${pkgs.stdenv.hostPlatform.system}";
    in {
      imports = [self.wrapperModules.niri];
      terminal = lib.getExe selfpkgs.terminal;
      env = {
        EDITOR = lib.getExe selfpkgs.neovim;
      };
    };
    
    flake.wrappers.terminal = {pkgs, ...}: let
      selfpkgs = self.packages."${pkgs.stdenv.hostPlatform.system}";
    in {
      imports = [self.wrapperModules.kitty];
      shell = lib.getExe selfpkgs.environment;
    };
}

