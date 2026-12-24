{ pkgs, hostVars, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      c = "clear";
      test = "nh os test";
      switch = "nh os switch";
      update = ''nix flake update --flake "path:${hostVars.flakeDir}"'';
      gc = "nh clean all --keep-since 4d --keep 3";
    };

    history = {
      size = 10000;
      path = "$HOME/.zsh_history";
      ignoreAllDups = true;
    };
    oh-my-zsh = {
      enable = true;
      custom = "${pkgs.spaceship-prompt}/share/zsh";
      theme = "spaceship";
      plugins = [
        "git"
      ];
    };
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };
}
