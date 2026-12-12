{pkgs, ...}: {
  home.packages = with pkgs; [
    luciole
  ];
}
