{pkgs, ...}: {
  home.packages = with pkgs; [
    datagrip
  ];
}
