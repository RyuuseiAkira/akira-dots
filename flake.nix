{
  description = "Akira's NixOS and Home Manager configuration";

  inputs = {
    noctalia.url = "github:noctalia-dev/noctalia";
    luciole.url = "github:noctalia-dev/luciole";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.akira = import ./home.nix;
        }
      ];
    };
  };
}
