# chrome-devtools-mcp-nix

Standalone Nix flake for packaging Google's prebundled `chrome-devtools-mcp` npm tarball with Node.js 22 and a refusing `npx` shim.

## Layout

- **`flake.nix`:** root flake routing development-only outputs (`checks`, `devShells`, `formatter`) to the `dev` partition.
- **`dev/`:** `flake-parts` `dev` partition holding development inputs, formatting, plan checks, and the default dev shell.
- **`.agents/skills.yaml`:** project skill manifest reconciled against the `agent-skills-nixpkgs` catalog.

## Development

Enter the development shell with `nix develop` or `direnv`.

```sh
nix fmt
nix flake check
```

## License

MIT — see [`LICENSE`](LICENSE).
