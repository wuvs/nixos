{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rust-skills = {
      url = "github:leonardomso/rust-skills";
      flake = false;
    };

    apollo-skills = {
      url = "github:apollographql/skills";
      flake = false;
    };

    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    umbriel.url = "github:noctalia-dev/umbriel/cachix";

    luciole.url = "github:noctalia-dev/luciole/cachix";

    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter/cachix";

    noctalia.url = "github:noctalia-dev/noctalia/cachix";

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    ...
  } @ inputs: let
    mkHost = hostName: let
      host = import ./hosts/${hostName}/variables.nix // {inherit hostName;};
    in
      nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit inputs host;};
        modules = [
          ./hosts/${hostName}/configuration.nix

          {nixpkgs.overlays = [(import ./overlays)];}

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = {inherit inputs host;};
            home-manager.users.${host.username} = import ./home;
          }
        ];
      };
  in {
    nixosConfigurations.laptop = mkHost "laptop";
    nixosConfigurations.desktop = mkHost "desktop";
  };
}
