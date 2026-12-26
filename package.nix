{
  lib,
  craneLib,
  pkg-config,
  openssl,
  libpq,
  libmysqlclient,
  sqlite,
  dbBackend ? "postgresql",
  ...
}:
let
  staticOrMigrationsFilter =
    path: _type:
    (builtins.match ".*(/src/static/|/migrations/).*" path != null)
    || (builtins.match ".*(/src/static|/migrations)$" path != null);

  src = lib.cleanSourceWith {
    src = ./.;
    filter = path: type: (staticOrMigrationsFilter path type) || (craneLib.filterCargoSources path type);
  };

  commonArgs = {
    inherit src;
    pname = "vaultwarden";
    strictDeps = true;

    cargoExtraArgs = "--features ${dbBackend}";

    nativeBuildInputs = [
      pkg-config
    ];

    buildInputs =
      [
        openssl
      ]
      ++ lib.optionals (dbBackend == "postgresql") [ libpq ]
      ++ lib.optionals (dbBackend == "mysql") [ libmysqlclient ]
      ++ lib.optionals (dbBackend == "sqlite" || dbBackend == "sqlite_system") [ sqlite ];

    OPENSSL_NO_VENDOR = 1;
    VW_VERSION = "1.38.0";
  };

  cargoArtifacts = craneLib.buildDepsOnly commonArgs;
in
craneLib.buildPackage (
  commonArgs
  // {
    inherit cargoArtifacts;
    doCheck = false;

    meta = {
      description = "Unofficial Bitwarden compatible server written in Rust (custom fork)";
      mainProgram = "vaultwarden";
    };
  }
)
