{
  self,
  lib,
  ...
}:
{
  flake.wrappers.alacritty = {
    wlib,
    config,
    ...
  }: {
    imports = [wlib.wrapperModules.alacritty];
    settings = {
      general = {
        import = [ "~/.config/alacritty/theme.toml" ];
      }; 
      window = {
        opacity = 0.95;
      };
    };
  };
}
