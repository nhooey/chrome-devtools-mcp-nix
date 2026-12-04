# Working on this repository

This repository holds the Nix flake for `chrome-devtools-mcp-nix`, which packages Google's prebundled `chrome-devtools-mcp` npm tarball with `pkgs.nodejs_22` and a refusing `npx` shim so Antigravity CLI `/browser` runs without downloading non-Nix Node packages at runtime.

## Layout

- **`flake.nix`:** root Nix flake providing the formatter (`treefmt-nix`) and dev shell (`agent-skills-nix`).
- **`skills-devshell/`:** isolated sub-flake invoked at runtime by the root dev shell to reconcile `.agents/skills/` without adding skill source inputs to the root `flake.lock`.

## Hygiene

- Keep public files, commits, and pull requests free of private repository names and local home-directory paths.
- Write one sentence per line in Markdown files.
- Stage new files before running Nix checks, because Nix evaluates only tracked files.

## Checks

There is no hosted CI.

- `nix fmt`: formats Nix files with `nixfmt` via `treefmt-nix`.
- `nix flake check`: verifies formatting and flake outputs.

## Dev shell

Enter the dev shell with `nix develop` (or `direnv`).
It provides `git` and reconciles the repository's skills into `.agents/skills/` from `skills-devshell/`.
