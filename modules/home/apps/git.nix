{ hostVars, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = hostVars.gitName;
        email = hostVars.gitEmail;
      };
      init.defaultBranch = "main";
      pull.rebase = true;
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
}
