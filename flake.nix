{
  description = "Modular NixOS + Home Manager configuration for Niri and the Noctalia ecosystem";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia.url = "github:noctalia-dev/noctalia";

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    luciole.url = "github:noctalia-dev/luciole";
  };

  outputs = inputs@{ nixpkgs, home-manager, noctalia-greeter, ... }:
    let
      mkHost = hostDir:
        let
          hostVars = import (hostDir + "/vars.nix");
        in
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs hostVars; };
          modules = [
            (hostDir + "/default.nix")
            noctalia-greeter.nixosModules.default
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.backupFileExtension = "backup";
              home-manager.extraSpecialArgs = { inherit inputs hostVars; };
              home-manager.users.${hostVars.username} = import ./modules/home;
            }
          ];
        };
    in
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt;

      nixosConfigurations = {
        nixos = mkHost ./hosts/nixos;
      };
    };
}
