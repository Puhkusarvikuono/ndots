{ self, 
  lib, 
  ... 
}: {
  flake.wrappers.starship = {
    wlib,
    ...
  }: {
    imports = [wlib.wrapperModules.starship];
      config = {
        preset = "pure-preset";
      };
    };
}
