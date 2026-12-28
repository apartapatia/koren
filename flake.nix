{
  description = "development environment for koren, a microservice root cause analysis project";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfreePredicate = pkg: nixpkgs.lib.getName pkg == "corefonts";
    };
  in {
    devShells.${system} = {
      default = pkgs.callPackage ./nix/devShell.nix {};
      docs = import ./nix/docs.nix {inherit pkgs;};
      infra = import ./nix/infra.nix {inherit pkgs;};
    };

    packages.${system}.default = pkgs.callPackage ./nix/package.nix {};
    formatter.${system} = pkgs.alejandra;
  };
}
