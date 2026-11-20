{
  nixvim,
  grammar,
  on-nixos,
  at-epita,
  debug,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    nixvim.homeModules.nixvim
  ];

  home.packages = [
    pkgs.wakatime-cli
  ];

  programs.ripgrep.enable = true;

  programs.nixvim = {
    enable = true;
    nixpkgs.source = inputs.nixpkgs;

    colorschemes.catppuccin = {
      enable = true;
      settings.flavor = "mocha";
    };

    plugins = {
      colorizer.enable = true;
      lz-n.enable = true;

      which-key = {
        enable = true;
        lazyLoad.settings.event = "DeferredUIEnter";
      };
      telescope = {
        enable = true;
        extensions.fzf-native.enable = true;
        lazyLoad.settings = {
          cmd = [
            "Telescope"
          ];
        };
      };

      wakatime.enable = true;
      neo-tree.enable = true;

      web-devicons.enable = true;
      notify.enable = true;
      lualine.enable = false;
      mini-statusline = {
          enable = true;
          settings.use_icons = true;
      };

      fugitive = {
        enable = true;
      };
      gitsigns.enable = true;

      vimtex.enable = false;

      nvim-autopairs = {
        enable = true;
        lazyLoad.settings.event = "BufEnter";
      };

      treesitter = {
        enable = true;

        grammarPackages = with grammar; [
          rust
          lua
          nix
          latex
          python
          java
          c
          sql
          javascript
          ocaml
          typespec
        ];

        settings = {
          highlight.enable = true;
        };
      };

      lspconfig.enable = true;
      no-neck-pain.enable = true;
      csvview.enable = false;

      blink-cmp = {
        enable = true;
        settings = {
          # Inspired from documentation example
          completion = {
            accept = {
              auto_brackets = {
                enabled = true;
                semantic_token_resolution = {
                  enabled = false;
                };
              };
            };
            documentation = {
              auto_show = true;
            };
            ghost_text.enabled = true;
          };
          keymap = {
            preset = "super-tab";
          };
          signature = {
            enabled = true;
          };
        };
      };
    };

    opts = {
      autoindent = true;
      smartindent = true;
      expandtab = true;
      shiftwidth = 4;
      tabstop = 4;

      scrolloff = 6;
      colorcolumn = "80";
      signcolumn = "yes";
      cursorline = true;
      ruler = true;
      relativenumber = true;
      number = true;

      ignorecase = true;
      smartcase = true;

      conceallevel = 2;

      list = true;
      listchars = {
        tab = ">~";
        trail = "~";
      };

      splitbelow = true;
      splitright = true;

      mouse = "";
    };

    lsp = {
      inlayHints.enable = true;

      servers = {
        nixd = {
          enable = true;
          config.settings.nixd.formatting = {
            command = "nixfmt --width 80";
          };
        };
        clangd.enable = false;
        rust_analyzer.enable = true;

        # Testing python
        pyright.enable = true;

        jdtls.enable = false;

        eslint.enable = false;
        ts_ls.enable = false;
        html.enable = false;
        ocamllsp.enable = false;

        spectral.enable = false;
      };

      # Some of them are directly from the documentation
      keymaps = [
        {
          key = "gd";
          lspBufAction = "definition";
        }
        {
          key = "gD";
          action =
            nixvim.lib.nixvim.mkRaw
              # lua
              ''
                require('telescope.builtin').lsp_references
              '';
        }
        {
          key = "gF";
          lspBufAction = "format";
        }
        {
          key = "gt";
          lspBufAction = "type_definition";
        }
        {
          key = "gi";
          lspBufAction = "implementation";
        }
        {
          key = "gK";
          lspBufAction = "hover";
        }
        {
          action =
            nixvim.lib.nixvim.mkRaw
              # lua
              ''
                function() vim.diagnostic.jump({ count=-1, float=true }) end
              '';
          key = "<leader>k";
        }
        {
          action =
            nixvim.lib.nixvim.mkRaw
              # lua
              ''
                function() vim.diagnostic.jump({ count=1, float=true }) end
              '';
          key = "<leader>j";
        }
      ];
    };

    diagnostic.settings = {
      virtual_lines = false;
      virtual_text = true;
    };

    performance = {
      byteCompileLua.enable = debug;
      combinePlugins.enable = true;
      combinePlugins.standalonePlugins = [
        "friendly-snippets"
        "blink.cmp"
      ];
    };

    globals.mapleader = " ";

    keymaps = [
      {
        action = ":Telescope find_files<CR>";
        key = "<leader><leader>";
      }
      {
        action = ":Telescope live_grep<CR>";
        key = "<leader>g";
      }
      {
        action = ":make";
        key = "<leader>m";
      }
      {
        action = ":!clang-format -i %";
        key = "<leader>c";
      }
      {
        action = ":Git status";
        key = "gst";
      }
    ]
    ++
      map
        (str: {
          action = "<nop>";
          key = str;
          mode = [ "n" ];
        })
        [
          "<Left>"
          "<Right>"
          "<Up>"
          "<Down>"
        ];

    clipboard.providers.wl-copy.enable = on-nixos;
    clipboard.providers.xclip.enable = at-epita;

    extraConfigLua = /* lua */ ''
      -- There might be a better way to do it
      vim.cmd("packadd termdebug");
    '';
  };
}
