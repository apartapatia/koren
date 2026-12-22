{
  description = "Development environment for koren, a microservice root cause analysis project";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfreePredicate = pkg: nixpkgs.lib.getName pkg == "corefonts";
      };
      docs = import ./nix/docs.nix { inherit pkgs; };
    in {
      devShells.${system} = {
        inherit docs;
        default = docs;
      };
    };
}
