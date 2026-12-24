{ pkgs, hostVars, ... }:

{
  users.users.${hostVars.username} = {
    isNormalUser = true;
    description = hostVars.userDescription;
    shell = pkgs.zsh;
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      vim
    ];
  };
}
