{
  modulesPath,
  pkgs,
  ...
}: let
  brscan4EtcFiles = pkgs.callPackage "${modulesPath}/services/hardware/sane_extra_backends/brscan4_etc_files.nix" {
    netDevices = [
      {
        name = "dcp1610w";
        model = "DCP-1610W";
        ip = "10.0.0.239";
        nodename = null;
      }
    ];
  };
in {
  hardware.sane = {
    enable = true;
    extraBackends = [
      (pkgs.brscan4 // {saneBackendNames = ["brother4"];})
    ];
  };

  environment.etc."opt/brother/scanner/brscan4".source = "${brscan4EtcFiles}/etc/opt/brother/scanner/brscan4";
}
