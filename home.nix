{ config, pkgs, ... }: {
  # Home Manager configuration
  home.username = "jzahm";
  home.homeDirectory = "/home/jzahm";
  home.stateVersion = "26.05"; # or your current version

  # nvf configuration
  programs.nvf = {
    enable = true;
    settings = {
      vim = {
        viAlias = false;
        vimAlias = true;
        withNodeJs = true;
        withPython3 = true;
        
        # Leader key configuration
        globals = {
          mapleader = " ";
          maplocalleader = ",";
        };
        
        # Which-key for keybinding assistance
        binds.whichKey.enable = true;
        
        # Control vendored keymaps (nvf's built-in keymaps)
        vendoredKeymaps.enable = true;
        
        # Lualine statusline
        statusline.lualine = {
          enable = true;
          theme = "dracula";
          disabledFiletypes = {
            statusline = ["alpha"];
          };
          globalStatus = true;
        };
        
        # Custom plugins
        extraPlugins = {
          nvim-web-devicons = {
            package = pkgs.vimPlugins.nvim-web-devicons;
            setup = ''
                require('nvim-web-devicons').setup()
            '';
          };
          alpha = {
            package = pkgs.vimPlugins.alpha-nvim;
            setup = ''
              require('alpha').setup(require('alpha.themes.dashboard').config)
            '';
            after = ["nvim-web-devicons"];
          };
        };
        
        # Enable treesitter with all grammars
        treesitter = {
          enable = true;
          grammars = pkgs.vimPlugins.nvim-treesitter.allGrammars;
        };
        
        # Colorscheme
        theme = {
          enable = true;
          name = "dracula";
          transparent = false;
        };
        
        # Language settings
        languages = {
          enableFormat = true;
          enableTreesitter = true;
          enableExtraDiagnostics = true;
          
          # Python
          python = {
            enable = true;
            lsp = {
              enable = true;
            };
            format = {
              enable = true;
              type = ["black" "isort"];
            };
          };
          
          # Bash
          bash = {
            enable = true;
            lsp = {
              enable = true;
            };
            format = {
              enable = true;
              type = ["shfmt"];
            };
          };
          
          # Nix
          nix = {
            enable = true;
            lsp = {
              enable = true;
            };
            format = {
              enable = true;
              type = ["alejandra"];
            };
          };
          
          # YAML
          yaml = {
            enable = true;
            lsp = {
              enable = true;
            };
            format = {
              enable = true;
              type = ["prettier"];
            };
          };
          
          # JSON
          json = {
            enable = true;
            lsp = {
              enable = true;
            };
            format = {
              enable = true;
              type = ["prettier"];
            };
          };
        };
        
        # Formatter settings (conform-nvim)
        formatter = {
          conform-nvim = {
            enable = true;
          };
        };
      };
    };
  };
}
