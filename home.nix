{ config, lib, pkgs, osConfig, ... }:

let
  hostName = osConfig.networking.hostName;
in

{
  imports =
    [ ./home/starship.nix ]
    ++ lib.optionals (hostName == "slab") [ ./home/slab.nix ]
    ++ lib.optionals (hostName == "tiny-slab-delta") [ ./home/tiny-slab-delta.nix ];

  # Home Manager configuration options go here
  home = {
    username = "whatever";
    homeDirectory = "/home/whatever";
    stateVersion = "25.11";
    packages = with pkgs; [ ];
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autocd = true;
    dotDir = "${config.xdg.configHome}/zsh";
    defaultKeymap = "emacs";
    enableVteIntegration = true;

    autosuggestion = {
      enable = true;
      strategy = [ "history" "completion" ];
    };
    syntaxHighlighting.enable = true;
    historySubstringSearch.enable = true;

    history = {
      size = 100000;
      save = 100000;
      path = "${config.xdg.dataHome}/zsh/zsh_history";
      extended = true;
      ignoreDups = true;
      ignoreSpace = true;
      ignoreAllDups = true;
      expireDuplicatesFirst = true;
      share = true;
      append = true;
    };

    setOptions = [
      "EXTENDED_GLOB"
      "INTERACTIVE_COMMENTS"
      "NO_BEEP"
      "COMPLETE_IN_WORD"
      "ALWAYS_TO_END"
    ];

    shellAliases = {
      ll = "ls -alhF";
      la = "ls -A";
      l = "ls -CF";
      ".." = "cd ..";
      "..." = "cd ../..";
    };

    initContent = ''
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
      zstyle ':completion:*' menu select
      zstyle ':completion:*' list-colors ''${(s.:.)LS_COLORS}
      zstyle ':completion:*:descriptions' format '[%d]'
    '';
  };
}
