{
  rustPlatform,
  vaultwarden,
  dbBackend ? "postgresql",
  ...
}:
(vaultwarden.override { inherit dbBackend; }).overrideAttrs (old: {
  src = ./.;
  cargoDeps = rustPlatform.importCargoLock {
    lockFile = ./Cargo.lock;
    allowBuiltinFetchGit = true;
  };
})
