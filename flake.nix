{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    nvf.url = "github:notashelf/nvf";
  };

  outputs = { nixpkgs, home-manager, nvf, ... }: {
    homeConfigurations."jzahm" = home-manager.lib.homeManagerConfiguration {
      packages.x86_64-linux.neovim =
      (nvf.lib.neovimConfiguration {
        pkgs = import nixpkgs { system = "x86_64-linux"; };
        modules = [ ./nvf-config.nix ];
      }).neovim;
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      modules = [
        nvf.homeManagerModules.default #homd.nix <- this imports the home-manager module that provides the options
        ./home.nix # <- your home entrypoint, `programs.nvf.*` may be defined here
      ];
    };
  };
} 
