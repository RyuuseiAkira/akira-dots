{ pkgs, hostVars, ... }:

{
  home.packages = [
    pkgs.zsh-completions
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    defaultKeymap = "emacs";
    autocd = true;
    autosuggestion.enable = true;
    fastSyntaxHighlighting.enable = true;

    # Rebuild completion dump at most once every 24h; skip compaudit otherwise
    completionInit = ''
      autoload -Uz compinit
      () {
        setopt localoptions extendedglob
        local zcompdump="''${ZDOTDIR:-$HOME}/.zcompdump"
        if [[ ! -f "$zcompdump" || -n "$zcompdump"(#qN.mh+24) ]]; then
          compinit -i -d "$zcompdump"
        else
          compinit -C -d "$zcompdump"
        fi
      }
    '';

    setOptions = [
      "AUTO_PUSHD"
      "PUSHD_IGNORE_DUPS"
      "INTERACTIVE_COMMENTS"
    ];

    sessionVariables = {
      MANPAGER = "sh -c 'col -bx | ${pkgs.bat}/bin/bat -l man -p'";
      MANROFFOPT = "-c";
    };

    historySubstringSearch = {
      enable = true;
      searchUpKey = [
        "^[[A"
        "^[OA"
      ];
      searchDownKey = [
        "^[[B"
        "^[OB"
      ];
    };

    plugins = [
      {
        name = "fzf-tab";
        src = pkgs.zsh-fzf-tab;
        file = "share/fzf-tab/fzf-tab.plugin.zsh";
      }
      {
        name = "zsh-autopair";
        src = pkgs.zsh-autopair;
        file = "share/zsh/zsh-autopair/autopair.zsh";
      }
      {
        name = "you-should-use";
        src = pkgs.zsh-you-should-use;
        file = "share/zsh/plugins/you-should-use/you-should-use.plugin.zsh";
      }
    ];

    shellAliases = {
      c = "clear";
      test = "nh os test";
      switch = "nh os switch";
      update = ''nix flake update --flake "path:${hostVars.flakeDir}"'';
      gc = "nh clean all --keep-since 4d --keep 3";

      # Git aliases (replaces Oh My Zsh git plugin with zero startup overhead)
      g = "git";
      ga = "git add";
      gaa = "git add --all";
      gcmsg = "git commit -m";
      gco = "git checkout";
      gcb = "git checkout -b";
      gd = "git diff";
      gds = "git diff --staged";
      gl = "git pull";
      gp = "git push";
      gpf = "git push --force-with-lease";
      gst = "git status";
      gsw = "git switch";
      glog = "git log --oneline --decorate --graph";
    };

    history = {
      size = 10000;
      path = "$HOME/.zsh_history";
      ignoreAllDups = true;
    };

    # Lazy-loaded archive extractor (replaces Oh My Zsh extract plugin at 0ms startup cost)
    siteFunctions.extract = ''
      if (( $# == 0 )); then
        print -u2 "Usage: extract <archive> [archive ...]"
        return 1
      fi
      local file
      for file in "$@"; do
        if [[ ! -f "$file" ]]; then
          print -u2 "extract: '$file' is not a valid file"
          continue
        fi
        case "$file" in
          *.tar.bz2|*.tbz2) tar xjf "$file" ;;
          *.tar.gz|*.tgz)   tar xzf "$file" ;;
          *.tar.xz|*.txz)   tar xJf "$file" ;;
          *.tar.zst|*.tzst) tar --zstd -xf "$file" ;;
          *.tar)            tar xf "$file" ;;
          *.bz2)            bunzip2 "$file" ;;
          *.gz)             gunzip "$file" ;;
          *.xz)             unxz "$file" ;;
          *.zst)            unzstd "$file" ;;
          *.zip)            unzip "$file" ;;
          *.7z)             7z x "$file" ;;
          *.rar)            unrar x "$file" ;;
          *)                print -u2 "extract: unsupported archive '$file'" ;;
        esac
      done
    '';

    initContent = ''
      # Standard terminal keybindings (Home, End, Delete, Ctrl+Left/Right)
      bindkey '^[[H' beginning-of-line
      bindkey '^[OH' beginning-of-line
      bindkey '^[[F' end-of-line
      bindkey '^[OF' end-of-line
      bindkey '^[[3~' delete-char
      bindkey '^[[1;5D' backward-word
      bindkey '^[[1;5C' forward-word

      # Double-Esc to prepend/toggle sudo (replaces Oh My Zsh sudo plugin)
      _sudo-command-line() {
        [[ -z $BUFFER ]] && LBUFFER="$(fc -ln -1)"
        local save_cursor=$CURSOR
        if [[ $BUFFER == sudo\ * ]]; then
          BUFFER="''${BUFFER#sudo }"
          CURSOR=$(( save_cursor > 5 ? save_cursor - 5 : 0 ))
        else
          BUFFER="sudo $BUFFER"
          CURSOR=$(( save_cursor + 5 ))
        fi
      }
      zle -N _sudo-command-line
      bindkey '\e\e' _sudo-command-line

      # Completion & fzf-tab configuration
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
      zstyle ':completion:*:git-checkout:*' sort false
      zstyle ':completion:*:descriptions' format '[%d]'
      zstyle ':completion:*' list-colors ''${(s.:.)LS_COLORS}
      zstyle ':completion:*' menu no
      zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
      zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'eza -1 --color=always $realpath'
      zstyle ':fzf-tab:*' switch-group '<' '>'
      zstyle ':fzf-tab:*' use-fzf-default-opts yes

      # Load Noctalia fzf theme if generated (run via bash because noctalia.sh uses bash `read -n1`)
      _noctalia_fzf_theme="''${XDG_CONFIG_HOME:-$HOME/.config}/fzf/themes/noctalia.sh"
      if [[ -f "$_noctalia_fzf_theme" ]]; then
        if _noctalia_fzf_opts="$(${pkgs.bash}/bin/bash -c 'source "$1" && printf "%s" "$FZF_DEFAULT_OPTS"' _ "$_noctalia_fzf_theme")"; then
          export FZF_DEFAULT_OPTS="$_noctalia_fzf_opts"
        fi
        unset _noctalia_fzf_opts
      fi
      unset _noctalia_fzf_theme

      # Show the website's face on startup, with the cheeks in Noctalia's accent
      if [[ -t 1 ]]; then
        _accent="$(awk '$1 == "cursor" { print $2 }' "''${XDG_CONFIG_HOME:-$HOME/.config}/kitty/themes/noctalia.conf" 2>/dev/null)"
        _cheek="%F{''${_accent:-red}}██████%f"
        print
        repeat 5 print "    ██████              ██████"
        print
        print -P "''${_cheek}      ██      ██      ''${_cheek}"
        print "              ██████"
        print
        unset _accent _cheek
      fi
    '';
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    historyWidget.command = ""; # Yield Ctrl+R to Atuin cleanly
  };

  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    flags = [ "--disable-up-arrow" ]; # Keep Up/Down for history-substring-search
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.nix-your-shell = {
    enable = true;
    enableZshIntegration = true;
  };
}
