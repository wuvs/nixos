{pkgs, ...}: {
  home.packages = with pkgs; [
    rustup
    pkgsCross.mingw-msvcrt-x86_64.buildPackages.gcc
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

  home.sessionVariables.PKG_CONFIG_PATH = "${pkgs.openssl_4_1.dev}/lib/pkgconfig";
}
