{
  pkgs,
  rustPlatform,
  vaultwarden,
  dbBackend ? "postgresql",
  ...
}:
(vaultwarden.override { inherit dbBackend; }).overrideAttrs (old: {
  src = pkgs.lib.cleanSource ./.;
  cargoDeps = rustPlatform.importCargoLock {
    lockFile = ./Cargo.lock;
    allowBuiltinFetchGit = true;
  };
})
