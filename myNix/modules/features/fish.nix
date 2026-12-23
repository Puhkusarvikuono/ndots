{ self, ...}: {
  flake.wrappers.fish = {
    wlib,
    pkgs,
    lib,
    ...
  }: {
    imports = [wlib.wrapperModules.fish];
    flags."--no-config" = false;
    configFile.content = let
        selfpkgs = self.packages."${pkgs.stdenv.hostPlatform.system}";
    in
      # fish
      ''
          set fish_greeting
          alias ls="eza"
          alias pf="pydf"
          alias la="eza -lah"
          alias cat="bat"
          alias ga="git add"
          alias gc="git commit -m"
          alias ff="fastfetch"

          function y
            set tmp (mktemp -t "yazi-cwd.XXXXXX")
            command yazi $argv --cwd-file="$tmp"
            if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
              builtin cd -- "$cwd"
            end
            command rm -f -- "$tmp"
          end
          
          if type -q direnv
            direnv hook fish | source
          end

          ${lib.getExe pkgs.any-nix-shell} fish --info-right | source
          ${lib.getExe selfpkgs.starship} init fish | source
          ${lib.getExe pkgs.zoxide} init fish | source
          
          complete -c sshell -a '(__fish_complete_user_at_hosts)' -d 'Remote host'

        '';
  };
}
