{
  rustPlatform,
  vaultwarden,
  dbBackend ? "postgresql",
  src ? ./.,
  ...
}:
(vaultwarden.override { inherit dbBackend; }).overrideAttrs (old: {
  inherit src;
  cargoDeps = rustPlatform.importCargoLock {
    lockFile = src + "/Cargo.lock";
    allowBuiltinFetchGit = true;
  };
})
