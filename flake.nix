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
          xcodegen
        ];
      };

      homeManagerModules.default = import ./nix/hm-module.nix;

      packages.xcodegen = nixpkgs.legacyPackages.${system}.writeShellApplication { 
        name = "xcodegen";
        runtimeInputs = [ nixpkgs.legacyPackages.${system}.xcodegen ];
        text = ''
          set -e
          xcodegen
          echo "✅ Generated TintedBrowse.xcodeproj in the repository root."
        '';
      };

    });
}
