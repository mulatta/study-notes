{ pkgs, mkShell }:
mkShell {
  python = _ps: [ ];
  packages = with pkgs; [ ];
}
