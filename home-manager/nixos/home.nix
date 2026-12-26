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

    ".config/waybar/config.jsonc" = {
      source = "${rootPath}/dot_config/waybar/config.nixos.jsonc";
    };

    ".config/waybar/style.css" = {
      source = "${rootPath}/dot_config/waybar/style.nixos.css";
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

  xdg.dataFile."fcitx5/skk/dictionary_list".text = ''
    encoding=UTF-8,host=localhost,port=1179,type=server
    encoding=UTF-8,file=$FCITX_CONFIG_DIR/skk/user.dict,mode=readwrite,type=file
    host=localhost,port=1178,type=server
  '';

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
