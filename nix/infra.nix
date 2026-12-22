{ pkgs }:

pkgs.mkShellNoCC {
  packages = with pkgs; [ ansible openssh gnumake ];
}
