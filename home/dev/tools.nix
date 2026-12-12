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
    bc
    unzip
    github-cli
    actionlint
    git-cliff
    oha
    ghz
    shellcheck
    awscli2
    cosign
    google-cloud-sdk
    zip
    powershell
    osslsigncode
    pkg-config
    logrotate
    opensc
    softhsm
    # luciole
  ];

  programs.jq = {
    enable = true;
  };
}
