# Neovim flake

A standalone Neovim with a bundled Lua configuration. Uses the stable Neovim
package from `nixpkgs-unstable`, pinned by `flake.lock` (currently **0.12.6**).
No Home Manager or NixOS integration is required.

## Run

```sh
nix run .                  # Default app
nix run .#nvim -- file.lua  # Same app, with arguments
nix build .#nvim            # Produces ./result/bin/nvim
nix develop                # Configured nvim on PATH
nix flake check            # Headless startup/config smoke test
```

The existing `.envrc` loads the default development shell through direnv.

## Configure

- Edit `config/init.lua` for options and keymaps.
- Add Lua modules under `config/lua/`, then load them with `require("module")`.
  The bundled `config/` directory is added to Neovim's runtimepath.
- Add plugins to `configure.packages.default.start` in `flake.nix` using
  packages from `pkgs.vimPlugins`, then configure them in Lua.
- Python, Node.js, and Ruby plugin providers are disabled initially; enable
  them in the wrapper if a plugin needs them.

The configuration is copied into the Nix store, not symlinked to your checkout.
Run `nix run .` again after changes to use the rebuilt configuration, or
`direnv reload` to refresh the development shell.

The wrapper supplies the bundled init via `VIMINIT` instead of your usual
user init. An already-set `VIMINIT` or explicit `-u` argument can override it.
This is not a fully isolated Neovim profile: normal user data and runtime
directories are still available.

## Update Neovim

```sh
nix flake update nixpkgs
nix run . -- --version
nix flake check
```

This updates Neovim and other packages from nixpkgs together. It follows the
stable release packaged in nixpkgs, not nightly builds; a new upstream release
may take time to arrive there. Keep `flake.lock` in version control for
reproducible builds.

Once this directory is a Git repository, remember to `git add` new config
files: Git-backed flakes do not include untracked files.
