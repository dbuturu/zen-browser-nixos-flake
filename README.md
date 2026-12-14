# Zen Browser NixOS Flake (Wrapped)

A standalone Nix flake wrapping [Zen Browser](https://zen-browser.app/) (via `github:youwen5/zen-browser-flake`) with declarative Firefox policies, force-installed extensions, and privacy/UI preferences.

## Quick Start

Run Zen Browser directly:

```bash
nix run .
```

Build locally:

```bash
nix build .
```

## Add to Your NixOS Configuration

In your system `flake.nix`:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    zen-wrapped.url = "github:<your-username>/<your-repo>";
  };

  outputs = { nixpkgs, zen-wrapped, ... }: {
    nixosConfigurations.<hostname> = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        zen-wrapped.nixosModules.default
      ];
    };
  };
}
```

Or add the package directly to `environment.systemPackages`:

```nix
environment.systemPackages = [
  zen-wrapped.packages.${pkgs.stdenv.hostPlatform.system}.default
];
```

## Licensing

- **This repository** (`flake.nix`, `zen-wrapped.nix`): Licensed under the [MIT License](LICENSE).
- **Zen Browser**: Licensed under **MPL-2.0**, so `nixpkgs.config.allowUnfree = true;` is **not** required. (Note: Individual extensions fetched from Mozilla Add-ons at runtime carry their own licenses.)
