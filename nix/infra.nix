{pkgs}:
pkgs.mkShellNoCC {
  packages = with pkgs; [ansible ansible-lint docker-client openssh];
}
