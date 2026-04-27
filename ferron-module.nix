{
  config,
  lib,
  pkgs,
  ...
}:

with lib;

let
  cfg = config.services.ferron;
in
{
  options.services.ferron = {
    enable = mkEnableOption "Ferron web server";

    package = mkOption {
      type = types.package;
      default = pkgs.ferron;
      description = "Ferron package to use";
    };

    config = mkOption {
      type = types.lines;
      default = "";
      description = "KDL configuration content for Ferron";
      example = ''
        example.com {
          root "/var/www/html"
          compressed #true
        }
      '';
    };
  };

  config = mkIf cfg.enable (
    let
      configFile = pkgs.writeText "ferron.kdl" cfg.config;
    in
    {
      systemd.services.ferron = {
        description = "Ferron web server";
        wantedBy = [ "multi-user.target" ];

        serviceConfig = {
          ExecStart = "${cfg.package}/bin/ferron server -c ${configFile}";
          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
          Restart = "on-failure";
          RestartSec = "5s";
        };
      };
    }
  );
}
