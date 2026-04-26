# Tinted Browse

A browser extension for re-tinting webpages based on a base16/24 colorscheme.

## Installation

Instructions for installing the extension on different browsers will be added here.

## Usage

Once installed, you can select a theme from the extension's popup to re-tint the current webpage.

## Nix Configuration

To use this extension with your NixOS or nix-darwin configuration, you can add the following to your `flake.nix`:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    tinted-browse.url = "github:aspauldingcode/tinted-browse";
  };

  outputs = { self, nixpkgs, tinted-browse, ... }:
    let
      system = "x86_64-linux"; # or "aarch64-darwin" for Apple Silicon
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      # Your configuration here
    };
}
```

Then, you can import the module in your `home-manager` configuration:

```nix
{
  imports = [ tinted-browse.homeManagerModules.default ];

  programs.tinted-browse = {
    enable = true;
    theme = "base16/dracula";
  };
}
```

## Testing

### Chrome

1.  Navigate to `chrome://extensions`.
2.  Enable "Developer mode".
3.  Click "Load unpacked" and select the `packages/chrome-extension/dist` directory.

### Firefox

1.  Navigate to `about:debugging`.
2.  Click "This Firefox" and then "Load Temporary Add-on".
3.  Select the `packages/firefox-extension/dist/manifest.json` file.

### WebKit (Safari)

1.  Run `nix run .#xcodegen` to generate the Xcode project.
2.  Open the generated `TintedBrowse.xcodeproj` file in Xcode.
3.  Build and run the project from Xcode. This will launch Safari with the extension installed and ready for debugging.
