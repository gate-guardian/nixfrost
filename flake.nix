{
  description = "Nixfrost — A NixOS-inspired dual-palette Oh My Posh v4 theme";

  outputs = { self }: {
    themes = {
      default = ./nixfrost.omp.json;
      nixfrost = ./nixfrost.omp.json;
    };

    homeManagerModules = {
      default = { lib, ... }: {
        programs.oh-my-posh = {
          enable = lib.mkDefault true;
          settings = lib.mkDefault (builtins.fromJSON (builtins.readFile ./nixfrost.omp.json));
        };
      };
      nixfrost = self.homeManagerModules.default;
    };
  };
}
