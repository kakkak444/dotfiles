{ rootPath, ... }:

{
  home.file.".vimrc".text = ''
    syntax on
    set mouse=
    set autoindent
    set hlsearch
    set ignorecase
    set smartcase
  '';

  programs.bash = {
    enable = true;
    profileExtra = ''
      if [ -d "$HOME/.local/bin" ]; then
        export PATH="$HOME/.local/bin:$PATH"
      fi
    '';
    shellAliases = {
      ls   = "ls --color=auto";
      la   = "ls -a";
      ll   = "ls -l";
      l    = "ls";
      grep = "grep --color=auto";
    };
    initExtra = ''
      PS1='[\u@\h \w]\$ '
    '';
  };

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };
}