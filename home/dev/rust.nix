{
  pkgs,
  inputs,
  ...
}: let
  fenix = inputs.fenix.packages.${pkgs.stdenv.hostPlatform.system};

  stable = fenix.combine [
    fenix.stable.toolchain
    fenix.stable.rust-analyzer
    fenix.stable.rust-src
    fenix.stable.llvm-tools
  ];

  nightly = fenix.complete.withComponents [
    "cargo"
    "rustc"
    "rust-std"
    "rust-src"
    "llvm-tools"
  ];

  cargo-nightly = pkgs.writeShellScriptBin "cargo-nightly" ''
    export PATH=${nightly}/bin:$PATH
    exec cargo "$@"
  '';
in {
  home.packages = with pkgs; [
    stable
    cargo-nightly
    cargo-deny
    cargo-fuzz
    cargo-about
    cargo-outdated
    cargo-edit
    cargo-llvm-cov
    release-plz
    sqlx-cli
  ];

  home.sessionPath = ["$HOME/.cargo/bin"];

  home.sessionVariables.PKG_CONFIG_PATH = "${pkgs.openssl_4_1.dev}/lib/pkgconfig";
}
