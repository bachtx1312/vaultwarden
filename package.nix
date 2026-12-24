{
  pkgs,
  rustPlatform,
  vaultwarden,
  dbBackend ? "postgresql",
  pkg-config,
  openssl,
  ...
}:
(vaultwarden.override { inherit dbBackend; }).overrideAttrs (old: {
  src = pkgs.lib.cleanSource ./.;
  cargoDeps = rustPlatform.importCargoLock {
    lockFile = ./Cargo.lock;
    allowBuiltinFetchGit = true;
  };
  nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkg-config ];
  buildInputs = (old.buildInputs or [ ]) ++ [ openssl ];
  OPENSSL_NO_VENDOR = 1;
})
