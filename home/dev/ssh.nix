{
  config,
  pkgs,
  ...
}: let
  onePassPath =
    if pkgs.stdenv.hostPlatform.isDarwin
    then "${config.home.homeDirectory}/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
    else "${config.home.homeDirectory}/.1password/agent.sock";
in {
  home.sessionVariables.SSH_AUTH_SOCK = onePassPath;

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        IdentityAgent = onePassPath;
      };
      "github.com" = {
        IdentityFile = "${config.home.homeDirectory}/.ssh/wuvs.pub";
        IdentitiesOnly = true;
      };
      "github.com-zrbx9803" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = "${config.home.homeDirectory}/.ssh/zrbx9803.pub";
        IdentitiesOnly = true;
      };
    };
  };

  home.file.".ssh/wuvs.pub".text = ''
    ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDXtAQqYoeQIlit4dE3zmjoivsh9ATe9/OSoGEscJXCd
  '';

  home.file.".ssh/zrbx9803.pub".text = ''
    ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAe4Yqm8Tgm/pwn6wfO2FGJGg5h7LUSO2fDGtfRnynZX
  '';
}
