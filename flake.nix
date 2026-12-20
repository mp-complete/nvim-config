{
  description = "A standalone, preconfigured Neovim";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    devshell.url = "github:numtide/devshell";
    fennel-docset-nvim = {
      url = "git+https://git.sr.ht/~micampe/fennel-ls-nvim-docs";
      flake = false;
    };
    wrappers.url = "github:nix-community/nix-wrapper-modules";
  };
  outputs =
    inputs@{ self, ... }:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.wrappers.flakeModules.wrappers
        inputs.devshell.flakeModule
      ];
      systems = [ "x86_64-linux" ];
      flake.wrappers.neovim = import ./modules/neovim inputs;
      perSystem = { pkgs, system, ... }: {
        packages.nvim-config = import ./modules/config { inherit pkgs; };
        packages.default = self.packages.${system}.neovim;
        devshells.default = {
          packages = [
            self.packages.${system}.neovim
          ];
        };
      };
    };
}
