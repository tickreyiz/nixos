{
  description = "My NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";  # or release-25.05
      inputs.nixpkgs.follows = "nixpkgs";
    };
    quickshell = {
      url = "github:quickshell-mirror/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dms = {
      url = "github:AvengeMedia/DankMaterialShell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    anifetch = {
      url = "github:tickreyiz/anifetch";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/?ref=latest";
    };
    stylix = {
      url = "github:nix-community/stylix/pull/2337/head";
    };
  };

  outputs = { self, nixpkgs, anifetch, home-manager, nix-flatpak, dms, stylix, ... }@inputs:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in
  {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
        # 1. Import the Home Manager NixOS extension module
        home-manager.nixosModules.home-manager
	nix-flatpak.nixosModules.nix-flatpak
	inputs.dms.nixosModules.greeter
	inputs.stylix.nixosModules.stylix

        # 2. Tell Home Manager to load your home.nix file for your user
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.yusuf = import ./modules/home.nix;
        }
      ];
    };
  };
}
