{ pkgs }:
{
  python ? (_: [ ]),
  packages ? [ ],
}:
let
  pythonEnv = pkgs.python3.withPackages (
    ps:
    [
      ps.marimo
      ps.marimo-learn
    ]
    ++ python ps
  );
in
pkgs.mkShellNoCC {
  packages =
    with pkgs;
    [
      pythonEnv
      formatter
    ]
    ++ packages;
}
