{
  "description" = "A browser extension for re-tinting webpages based on a base16/24 colorscheme.";

  "inputs" = {
    "nixpkgs"."url" = "github:NixOS/nixpkgs/nixos-unstable";
    "flake-utils"."url" = "github:numtide/flake-utils";
  };

  "outputs" = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system: {
      "devShell" = nixpkgs.legacyPackages.${system}.mkShell {
        "buildInputs" = with nixpkgs.legacyPackages.${system}; [
          nodejs
          git
        ];
      };

      homeManagerModules.default = import ./nix/hm-module.nix;
    });
}
