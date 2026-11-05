{
  description = "insanity nix flake :3";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      # fixed: the old `inputs.home-manager.follows = "home-manager"` was a
      # self-reference, so home-manager kept its own nixpkgs instead of ours.
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    ...
  } @ inputs: let
    systems = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];

    forAllSystems = f:
      nixpkgs.lib.genAttrs systems (
        system: f nixpkgs.legacyPackages.${system}
      );
  in {
    formatter = forAllSystems (pkgs: pkgs.alejandra);

    # development shell: `nix develop`
    devShells = forAllSystems (pkgs: {
      default = pkgs.mkShell {
        name = "insanity-dev";

        packages = with pkgs; [
          alejandra
          deadnix
          nil
          nixd
          nixfmt
          shellcheck
          shfmt
          statix
        ];
      };
    });

    nixosConfigurations.kinni = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ./hosts/kinni/configuration.nix

        home-manager.nixosModules.home-manager
        {
          home-manager = {
            users.naryashi = import ./hosts/kinni/home/naryashi/home.nix;
            extraSpecialArgs = {inherit inputs;};
          };
        }
      ];
    };

    homeConfigurations."naryashi@kinni" = home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages."x86_64-linux";
      modules = [./hosts/kinni/home/naryashi/home.nix];
      extraSpecialArgs = {inherit inputs;};
    };
  };

  nixConfig = {
    extra-substituters = [
      "https://cache.nixos.org/"
    ];
    extra-trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };
}
