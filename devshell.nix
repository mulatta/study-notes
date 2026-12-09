{ pkgs }:
pkgs.mkShellNoCC {
  packages = [
    (pkgs.python3.withPackages (ps: [
      ps.marimo
      ps.marimo-learn
    ]))
    pkgs.formatter
  ];
}
