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

    ".local/share" = {
      source = "${rootPath}/dot_local/share";
      recursive = true;
    };
  };

  home.sessionVariables = {

  };

  home.language = {
    base = "en_US.UTF-8";
    ctype = "C.UTF-8";
    measurement = "C.UTF-8";
    monetary = "ja_JP.UTF-8";
    numeric = "C.UTF-8";
  };

  programs.home-manager.enable = true;
}
