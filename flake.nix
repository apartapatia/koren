{
  description = "development environment for koren, a microservice root cause analysis project";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      koren = pkgs.callPackage ./nix/package.nix {};
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfreePredicate = pkg: nixpkgs.lib.getName pkg == "corefonts";
      };
    in {
      devShells.${system} = {
        default = pkgs.callPackage ./nix/devShell.nix {};
        docs = import ./nix/docs.nix { inherit pkgs; };
        infra = import ./nix/infra.nix { inherit pkgs; };
      };

      packages.${system}.default = koren;
      checks.${system}.koren = pkgs.runCommand "koren-smoke" {} ''
        ${koren}/bin/koren > "$out"
        grep -Fx 'Hello Koren Project!' "$out"
      '';
    };
}
