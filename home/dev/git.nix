{
  lib,
  pkgs,
  ...
}: {
  programs.git = {
    enable = true;
    settings = {
      init = {
        defaultBranch = "main";
      };
      user = {
        name = "wuvs";
        email = "wiph975@gmail.com";
      };
      gpg = {
        format = "ssh";
      };
      "gpg \"ssh\"" = {
        program = "${lib.getExe' pkgs._1password-gui "op-ssh-sign"}";
      };
      commit = {
        gpgsign = true;
      };
      user = {
        signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDXtAQqYoeQIlit4dE3zmjoivsh9ATe9/OSoGEscJXCd";
      };
    };

    includes = [
      {
        condition = "gitdir:~/Projects/rust/torus/";
        contents = {
          user = {
            name = "zrbx9803";
            email = "zrbx9803@gmail.com";
            signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAe4Yqm8Tgm/pwn6wfO2FGJGg5h7LUSO2fDGtfRnynZX";
          };
          "url \"git@github.com-zrbx9803:\"".insteadOf = "git@github.com:";
        };
      }
    ];
  };
}
