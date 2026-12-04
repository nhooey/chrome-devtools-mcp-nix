{
  description = "chrome-devtools-mcp-nix dev-shell skill set — an isolated sub-flake invoked at runtime by the root dev shell, never a root input, so skill sources live only in this flake's lock.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    systems.url = "github:nix-systems/default";

    # The builder library; it carries no skill inputs.
    agent-skills-nix = {
      url = "github:nhooey/agent-skills-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Skill sources. They follow `nixpkgs` but not `agent-skills-nix`, so
    # each keeps its own compatible builder.
    #
    # agent-skills-nixpkgs' family combinations, through their own subdir
    # flake; this repository takes the `applications` family's set.
    agent-skills-nixpkgs-combinations = {
      url = "github:nhooey/agent-skills-nixpkgs?dir=sources/combinations";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Nix language packaging for Node.js and prebundled npm tarball work.
    nix-skills = {
      url = "github:nhooey/nix-skills";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      agent-skills-nix,
      ...
    }@inputs:
    agent-skills-nix.lib.mkDevshellSkillsFlake {
      inherit nixpkgs;
      systems = import inputs.systems;
      name = "chrome-devtools-mcp-nix-skills";
      sources = [
        # The base set, shipped defaults, and changelog skill.
        { source = inputs.agent-skills-nixpkgs-combinations.combinations.applications; }
        # Language packaging guidance for Node.js and npm tarball packaging.
        {
          source = inputs.nix-skills;
          skills = [ "nix-language-packaging" ];
        }
      ];
    };
}
