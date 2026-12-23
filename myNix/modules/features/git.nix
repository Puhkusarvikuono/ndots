{self, ...}: {
  flake.wrappers.git = {
    wlib,
    pkgs,
    ...
  }: {
      imports = [wlib.wrapperModules.git];
      package = pkgs.git;
      settings = {
        user = {
          name = "puhkusarvikuono";
          email = "puhkusarvikuono@proton.me";
        };
        credential.helper = [
          "!gh auth git-credential"
        ];
      };
    };
}

