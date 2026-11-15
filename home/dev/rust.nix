{pkgs, ...}: {
  home.packages = with pkgs; [
    rustup
    pkgsCross.mingwW64.buildPackages.gcc
    cargo-deny
    cargo-fuzz
    cargo-about
    cargo-outdated
    cargo-edit
    # cargo-zigbuild
    cargo-llvm-cov
    release-plz
    sqlx-cli
  ];

  home.sessionPath = ["$HOME/.cargo/bin"];
}
