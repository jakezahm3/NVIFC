{
  config,
  pkgs,
  ...
}: {
  # Home Manager configuration
  home.username = "jzahm";
  home.homeDirectory = "/home/jzahm";
  home.stateVersion = "26.05"; # or your current version

  # Packages from nixpkgs
  home.packages = with pkgs; [
    # Development tools
    git
    gh
    tmux
    htop
    ripgrep
    fd
    fzf
    bat
    eza
    yazi 
    # System utilities
    curl
    wget
    unzip
    zip

    # Other useful tools
    tree
    jq
  ];

  # nvf configuration
  programs.nvf = {
    enable = true;
    settings = {
      vim = {
        viAlias = true;
        vimAlias = true;
        withNodeJs = true;
        withPython3 = true;
        lazy.enable = true;
        lazy.enableLznAutoRequire = true;


        utility.oil-nvim = {
          enable = true;
        };

        utility.yazi-nvim = {
          enable = true;
          mappings.openYazi = "<leader>-";
          setupOpts = {};
        };

        # Leader key configuration
        globals = {
          mapleader = " ";
          maplocalleader = ",";
        };

        assistant.supermaven-nvim = { 
          enable = true;
        };

        autocomplete.blink-cmp = {
          enable = true;
          setupOpts = {
            keymap = {
              # Accept ghost text with Tab when visible
              "<Tab>" = ["snippet_forward" "fallback"];
            };
            sources = {
              default = ["lsp" "path" "snippets" "supermaven"];
              providers = {
                supermaven = {
                  name = "supermaven";
                  module = "blink.cmp.sources.supermaven";
                };
              };
            };
          };
        };

        # Which-key for keybinding assistance
        binds.whichKey.enable = true;

        # Control vendored keymaps (nvf's built-in keymaps)
        vendoredKeymaps.enable = true;

        # Custom keymaps (these will show up in which-key)
        keymaps = [
          {
            key = "<leader>w";
            mode = "n";
            silent = true;
            action = ":w<CR>";
            desc = "Save";
          }
          {
            key = "<leader>q";
            mode = "n";
            silent = true;
            action = ":q<CR>";
            desc = "Quit";
          }
          {
            key = "<leader><space>";
            mode = "n";
            silent = true;
            action = ":WhichKey<CR>";
            desc = "Which-key menu";
          }
          {
            key = "<leader>f";
            mode = "n";
            silent = true;
            lua = true;
            action = ''
              function()
                require('conform').format()
              end
            '';
            desc = "Format buffer";
          }
          {
            key = "<leader>f";
            mode = "v";
            silent = true;
            lua = true;
            action = ''
              function()
                require('conform').format()
              end
            '';
            desc = "Format selection";
          }
        ];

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
