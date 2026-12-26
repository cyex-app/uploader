{
  lib,
  rustPlatform,
  pkg-config,
  zstd,
}:
rustPlatform.buildRustPackage {
  pname = "uploader";
  version = (lib.importTOML ../Cargo.toml).package.version;
  src = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.unions [
      ../Cargo.toml
      ../Cargo.lock
      ../src
      ../templates
    ];
  };

  cargoLock.lockFile = ../Cargo.lock;
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ zstd ];
  env.UPLOADER_STATIC_DIR = "${../static}";

  meta.mainProgram = "uploader";
}
