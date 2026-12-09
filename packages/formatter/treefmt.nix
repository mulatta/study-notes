{ lib, pkgs, ... }:
let
  mdformat = pkgs.python3.withPackages (ps: [
    ps.mdformat
    ps.mdformat-gfm
    ps.mdformat-frontmatter
  ]);
in
{
  settings = {
    tree-root-file = "flake.nix";
    excludes = [
      "*.lock"
      "*.diff"
      ".gitignore"
      ".agents/skills/anywidget-generator/**"
      ".agents/skills/implement-paper/**"
      ".agents/skills/jupyter-to-marimo/**"
      ".agents/skills/marimo-notebook/**"
      ".agents/skills/marimo-pair/**"
    ];
    formatter = {
      marimo-check = {
        command = lib.getExe (
          pkgs.writeShellApplication {
            name = "marimo-check";
            runtimeInputs = [ pkgs.python3Packages.marimo ];
            text = ''
              # marimo reads sys.stdin.encoding at import, and treefmt runs it without stdin.
              marimo check --fix "$@" </dev/null
            '';
          }
        );
        includes = [
          "notes/**/*.py"
          ".agents/skills/create-learning-path/assets/notebook.py"
        ];
        priority = 1;
      };
      ruff-check = {
        command = lib.getExe pkgs.ruff;
        options = [
          "check"
          "--fix"
        ];
        includes = [ "*.py" ];
        priority = 2;
      };
      ruff-format = {
        command = lib.getExe pkgs.ruff;
        options = [ "format" ];
        includes = [ "*.py" ];
        priority = 3;
      };
      mdformat = {
        command = lib.getExe' mdformat "mdformat";
        options = [ "--number" ];
        includes = [ "*.md" ];
      };
      deadnix = {
        command = lib.getExe pkgs.deadnix;
        options = [ "--edit" ];
        includes = [ "*.nix" ];
      };
      nixfmt = {
        command = lib.getExe pkgs.nixfmt;
        includes = [ "*.nix" ];
      };
      statix = {
        command = lib.getExe (
          pkgs.writeShellApplication {
            name = "statix-fix";
            runtimeInputs = [ pkgs.statix ];
            text = ''
              for file in "$@"; do
                statix fix "$file"
              done
            '';
          }
        );
        includes = [ "*.nix" ];
      };
      shellcheck = {
        command = lib.getExe pkgs.shellcheck;
        includes = [
          "*.sh"
          "*.bash"
          "*.envrc"
          "*.envrc.*"
        ];
      };
      shfmt = {
        command = lib.getExe pkgs.shfmt;
        options = [ "-w" ];
        includes = [
          "*.sh"
          "*.bash"
          "*.envrc"
          "*.envrc.*"
        ];
      };
    };
  };
}
