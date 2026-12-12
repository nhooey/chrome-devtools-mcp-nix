{
  inputs,
  self,
  ...
}:
{
  imports = [
    inputs.agent-skills-nix.flakeModules.devshellSkills
    inputs.treefmt-nix.flakeModule
  ];

  # numtide/devshell installs its launcher as $DEVSHELL_DIR/bin/<name>,
  # so the name must not shadow `chrome-devtools-mcp`.
  agent-skills-nix.devshellSkills = {
    name = "chrome-devtools-mcp-nix-dev";
  };

  perSystem =
    { pkgs, system, ... }:
    let
      plansPkg = inputs.declarative-plans.packages.${system}.plans;
      markdownSentencePerLinePkg = inputs.document-skills.packages.${system}.markdown-sentence-per-line;
    in
    {
      checks = {
        plans =
          pkgs.runCommand "plans-check"
            {
              nativeBuildInputs = [
                plansPkg
                pkgs.jq
              ];
            }
            ''
              set -euo pipefail
              plan_root="plans"
              prefs="${self}/.agents/skills/software-design-declarative-plan-graph.preferences.md"
              if [ -f "$prefs" ]; then
                parsed=$(sed -nE 's/^[[:space:]]*[-*]?[[:space:]]*Plan root:[[:space:]]*`?([^`]+)`?[[:space:]]*$/\1/p' "$prefs" | head -n 1)
                if [ -n "$parsed" ]; then
                  plan_root="$parsed"
                fi
              fi
              if [ ! -d "${self}/$plan_root" ] && [ ! -d "${self}/plans" ] && [ ! -d "${self}/agents/plans" ]; then
                echo "No plans directory found in ${self}; skipping plans check."
                touch "$out"
                exit 0
              fi
              out_json=$(plans -C ${self} check --json)
              echo "$out_json"
              jq -e '.ok == true and (.errors | length == 0) and (.warnings | length == 0)' <<<"$out_json" >/dev/null
              touch "$out"
            '';
      };

      treefmt = {
        projectRootFile = "flake.nix";
        programs.nixfmt.enable = true;
        settings.formatter.markdown-sentence-per-line = {
          command = pkgs.lib.getExe markdownSentencePerLinePkg;
          includes = [ "*.md" ];
        };
        settings.global.excludes = [
          ".agents/**"
          ".claude/**"
        ];
      };

      devshells.default = {
        packages = [
          plansPkg
          markdownSentencePerLinePkg
          pkgs.babashka
          pkgs.git
        ];
      };
    };
}
