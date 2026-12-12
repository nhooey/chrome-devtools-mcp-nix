# Working on this repository

This repository holds the Nix flake for `chrome-devtools-mcp-nix`, which packages Google's prebundled `chrome-devtools-mcp` npm tarball with `pkgs.nodejs_22` and a refusing `npx` shim so Antigravity CLI `/browser` runs without downloading non-Nix Node packages at runtime.

## Layout

- **`flake.nix`:** root Nix flake routing `checks`, `devShells`, and `formatter` to the `dev` partition so root `flake.lock` stays free of development-only inputs.
- **`dev/`:** `flake-parts` `dev` partition holding development-only inputs (`agent-skills-nix`, `declarative-plans`, `document-skills`, and `treefmt-nix`) and wiring formatting, plan checks, and the default dev shell.
- **`skills-devshell/`:** isolated sub-flake invoked at runtime by the root dev shell to reconcile `.agents/skills/` without adding skill source inputs to the root `flake.lock`.

## Hygiene

- Keep public files, commits, and pull requests free of private repository names and local home-directory paths.
- Write one sentence per line in Markdown files.
- Stage new files before running Nix checks, because Nix evaluates only tracked files.

## Checks

There is no hosted CI.

- `nix fmt`: formats Nix files with `nixfmt` and Markdown files with `markdown-sentence-per-line` via `treefmt-nix`.
- `nix flake check`: verifies formatting, declarative plans (`checks.<system>.plans`), and flake outputs.

## Dev shell

Enter the dev shell with `nix develop` (or `direnv`).
It provides `git`, `plans`, `markdown-sentence-per-line`, and `bb` (`babashka`), and reconciles the repository's skills into `.agents/skills/` from `skills-devshell/`.
