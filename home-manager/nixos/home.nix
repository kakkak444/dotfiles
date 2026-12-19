{ osConfig, config, pkgs, extraFlakes, rootPath, ... }:

let
  hostSystem = pkgs.stdenv.hostPlatform.system;
in

{
  home.stateVersion = "26.05";

  imports = [
    ../common
  ];

  home.packages = [
    extraFlakes.yaskkserv2.packages.${hostSystem}.default
    extraFlakes.conv-unicode-skkserv.packages.${hostSystem}.default
  ];

  home.file = {
    ".config" = {
      source = "${rootPath}/dot_config";
      recursive = true;
    };

    ".local/bin" = {
      source = "${rootPath}/dot_local/bin";
      executable = true;
      recursive = true;
    };
  };

  home.sessionVariables = {

  };

  programs.home-manager.enable = true;
}
