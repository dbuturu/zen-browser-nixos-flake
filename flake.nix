{
  description = "NixOS flake for wrapped Zen Browser with extensions and privacy prefs";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, zen-browser }:
    let
      supportedSystems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          zenWrapped = pkgs.callPackage ./zen-wrapped.nix {
            zenPkg = zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.zen-browser-unwrapped;
          };
        in
        {
          zen-browser = zenWrapped;
          default = zenWrapped;
        }
      );

      apps = forAllSystems (system: {
        default = {
          type = "app";
          program = "${self.packages.${system}.default}/bin/zen";
        };
      });

      overlays.default = final: prev: {
        zen-browser = final.callPackage ./zen-wrapped.nix {
          zenPkg = zen-browser.packages.${final.stdenv.hostPlatform.system}.zen-browser-unwrapped;
        };
      };

      nixosModules.default = { pkgs, ... }: {
        environment.systemPackages = [
          self.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
      };

      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.mkShell {
            packages = [ pkgs.nixfmt-rfc-style ];
          };
        }
      );
    };
}
