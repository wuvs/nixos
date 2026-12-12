{
  config,
  pkgs,
  ...
}: {
  xdg.mimeApps = {
    enable = true;

    defaultApplicationPackages = [
      config.programs.firefox.finalPackage
      config.programs.vesktop.package
      pkgs.bruno
      pkgs.slack
    ];

    defaultApplications = {
      "x-scheme-handler/about" = "firefox.desktop";
      "x-scheme-handler/unknown" = "firefox.desktop";
      "application/pdf" = "firefox.desktop";
      "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
      "x-scheme-handler/jetbrains" = "jetbrainsd.desktop";
    };
  };
}
