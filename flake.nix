{
  description = "whatever Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    { self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgsUnstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
      mkNixosConfiguration = hostPath: nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit pkgsUnstable; };
        modules = [
          hostPath
          home-manager.nixosModules.home-manager
          {
            home-manager.extraSpecialArgs = { inherit pkgsUnstable; };
            _module.args.inputs = self.inputs;
          }
        ];
      };
    in
    {
      nixosConfigurations = {
        argus = mkNixosConfiguration ./hosts/argus/configuration.nix;
        tiny-slab-delta = mkNixosConfiguration ./hosts/tiny-slab-delta/configuration.nix;
        slab = mkNixosConfiguration ./hosts/slab/configuration.nix;
        tiny-slab-alpha = mkNixosConfiguration ./hosts/tiny-slab-alpha/configuration.nix;
        tiny-slab-beta = mkNixosConfiguration ./hosts/tiny-slab-beta/configuration.nix;
        virtual-slab = mkNixosConfiguration ./hosts/virtual-slab/configuration.nix;
      };
    };
}
