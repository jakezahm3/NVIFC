{ config, pkgs, ... }: {
  # Home Manager configuration
  home.username = "jakezahm3";
  home.homeDirectory = "/home/jakezahm3";
  home.stateVersion = "26.05"; # or your current version

  # nvf configuration
  programs.nvf = {
    enable = true;
    settings = {
      vim.viAlias = false;
      vim.vimAlias = true;
      vim.lsp = {
        enable = true;
      };
    };
  };

