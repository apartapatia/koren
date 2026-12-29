{
  lib,
  buildGoModule,
}:
buildGoModule {
  pname = "koren";
  version = "0.1.0";
  src = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.unions [../go.mod ../cmd ../internal ../examples];
  };
  vendorHash = null;
  env.CGO_ENABLED = "0";
}
