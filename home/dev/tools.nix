{pkgs, ...}: {
  home.packages = with pkgs; [
    binutils
    gdb
    gcc
    gnumake
    llvm
    lld
    wget
    curl
    yq
    libosinfo
    osinfo-db
    cloud-utils
    inotify-tools
    bruno
    scanmem
    protobuf
    postgresql
    buf
    openssl_4_1
    ventoy
    bc
    unzip
    github-cli
    actionlint
    cargo-deny
    cargo-fuzz
    git-cliff
    oha
    ghz
    shellcheck
    awscli2
    cosign
  ];

  programs.jq = {
    enable = true;
  };
}
