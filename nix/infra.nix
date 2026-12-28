{pkgs}:
pkgs.mkShellNoCC {
  packages = with pkgs; [ansible ansible-lint openssh];
}
