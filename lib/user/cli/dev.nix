{ pkgs, ... }:

{
  imports = [
    ./git.nix
    ./nvim.nix
    ./zsh.nix
  ];

  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
      settings.global.hide_env_diff = true;
    };
    nix-index.enableZshIntegration = true;
    nix-index-database.comma.enable = true;
  };

  documentation.dev.enable = true;

  environment.systemPackages = with pkgs; [
    man-pages-posix
    man-pages
  ];
}
