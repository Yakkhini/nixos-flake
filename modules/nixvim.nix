{inputs, ...}: {
  flake.modules.homeManager.nixvim = {
    imports = [
      inputs.nixvim.homeModules.nixvim
    ];

    programs.nixvim = {
      enable = true;
      nixpkgs.useGlobalPackages = true;
      globals = {
        neovide_opacity = 0.9;
        neovide_normal_opacity = 0.9;

        neovide_input_ime = false; # Work with neovide-ime auto groups
      };
      opts = {
        number = true;
        relativenumber = true;
        signcolumn = "yes";

        cursorline = true;
        smoothscroll = true;
        wrap = false;

        tabstop = 2;
        shiftwidth = 2;
        expandtab = true;
        smartindent = true;

        ignorecase = true;
        smartcase = true;

        termguicolors = true;

        showmode = false; # We already have a statusline
      };
      clipboard = {
        register = "unnamedplus"; # Use the system clipboard
        providers.wl-copy.enable = true;
      };
      colorscheme = "github_light_default";
      colorschemes = {
        cyberdream.enable = true;
        catppuccin = {
          enable = true;
          settings = {
            styles = {
              conditionals = ["standout"];
            };
            flavour = "mocha";
            term_colors = true;
            default_integrations = true;
          };
        };
        github-theme.enable = true;
        kanagawa.enable = true;
        modus.enable = true;
        monokai-pro.enable = true;
        nightfox.enable = true;
        onedark.enable = true;
        oxocarbon.enable = true;
      };
      lsp = {
        inlayHints.enable = true;
        servers.clangd.enable = true;
        servers.hls = {
          enable = true;
          package = null;
        };
        servers.metals = {
          enable = true;
          config = {
            init_options.inlayHints.inferredTypes.enable = true;
            root_markers = [
              "build.sbt"
              "build.sc"
              "build.mill"
              "build.gradle"
              "pom.xml"
              "settings.gradle"
              "settings.gradle.kts"
            ];
          };
        };
        servers.nixd.enable = true;
        servers.pylsp.enable = true;
        servers.ruff.enable = true;
        servers.rust_analyzer.enable = true;
        servers.solargraph.enable = true;
        servers.tinymist = {
          enable = true;
          config = {
            exportPdf = "onSave";
            compileStatus = "enable";
            formatterMode = "typstyle";
          };
        };
        servers.ty.enable = true;
        servers.verible.enable = true;
        servers.zls.enable = true;
      };
      plugins = {
        alpha = {
          enable = true;
          theme = "dashboard";
        };
        auto-session = {
          enable = true;
          settings.auto_restore_last_session = true;
        };
        blink-cmp = {
          enable = true;
          settings.keymap.preset = "enter";
          settings.sources.default = [
            "lsp"
            "path"
            "snippets"
            "buffer"
            "copilot"
            "supermaven"
          ];
          settings.completion = {
            menu.auto_show = true;
            documentation.auto_show = true;
            ghost_text.enabled = false;
            list.selection.auto_insert = false;
          };
          settings.signature.enabled = true;
          settings.sources.providers = {
            supermaven = {
              name = "supermaven";
              module = "blink.compat.source";
              score_offset = 50;
              timeout_ms = 1000;

              transform_items.__raw = ''
                function(ctx, items)
                  for _, item in ipairs(items) do
                    item.kind_icon = ""
                  end
                  return items
                end
              '';
              override.get_completions.__raw = ''
                function(source, ctx, callback)
                  return source:get_completions(ctx, function(response)
                    if response ~= nil then
                      response.is_incomplete_forward = true
                      response.is_incomplete_backward = true
                    end
                    callback(response)
                  end)
                end
              '';
            };
            copilot = {
              async = true;
              module = "blink-copilot";
              name = "copilot";
              score_offset = 80;
              # Optional configurations
              opts = {
                max_completions = 3;
                max_attempts = 4;
                kind = "Copilot";
                debounce = 750;
                auto_refresh = {
                  backward = true;
                  forward = true;
                };
              };
            };
          };
        };
        blink-compat.enable = true;
        blink-copilot.enable = true;
        bufferline = {
          enable = true;
          settings.options = {
            always_show_bufferline = true;
            offsets = [
              {
                filetype = "neo-tree";
                text = "Explorer";
                highlight = "Directory";
                text_align = "left";
              }
              {
                filetype = "snacks_layout_box";
              }
              {
                filetype = "toggleterm";
              }
            ];
          };
        };
        copilot-lua = {
          enable = true;
          settings = {
            panel.enabled = false;
            suggestion.enabled = false;
          };
        };
        comment.enable = true;
        conform-nvim = {
          enable = true;
          settings.formatters_by_ft = {
            haskell = ["ormolu"];
            nix = ["alejandra"];
            c = ["clang-format"];
            scala = ["scalafmt"];
            markdown = ["autocorrect"];
          };
        };
        diffview.enable = true;
        direnv.enable = true;
        gitsigns = {
          enable = true;
          settings.current_line_blame = true;
        };
        indent-blankline.enable = true;
        lazygit.enable = true;
        lsp.servers.julials.enable = true;
        lspconfig.enable = true;
        lspsaga.enable = true;
        lualine.enable = true;
        luasnip = {
          enable = true;
          settings = {
            enable_autosnippets = true;
            store_selection_keys = "<Tab>";
          };
        };
        markdown-preview.enable = true;
        opencode = {
          enable = true;
          settings = {};
        };
        # neorg.enable = true;
        noice = {
          enable = true;
          settings.routes = [
            {
              view = "mini";
              filter = {event = "msg_showmode";};
            }
          ];
        };
        notify = {
          enable = true;
          settings = {
            max_height = 10;
            max_width = 50;
          };
        };
        nvim-autopairs.enable = true;
        snacks = {
          enable = true;
          settings = {
            explore.enable = true;
          };
        };
        supermaven = {
          enable = true;
          settings = {
            disable_inline_completion = false;
            disable_keymaps = false;
            keymaps = {
              accept_word = "<C-l>";
            };
          };
        };
        telescope = {
          enable = true;
          keymaps = {
            "<leader>ff" = {
              action = "find_files";
              options.desc = "Telescope find files";
            };
            "<leader>fF" = {
              action = "find_files no_ignore=true";
              options.desc = "Telescope find files without ignore";
            };
            "<leader>fg" = {
              action = "live_grep";
              options.desc = "Telescope live grep";
            };
            "<leader>fb" = {
              action = "buffers";
              options.desc = "Telescope buffers";
            };
            "<leader>fh" = {
              action = "help_tags";
              options.desc = "Telescope help tags";
            };
          };
        };
        toggleterm = {
          enable = true;
          settings = {
            direction = "tab";
            open_mapping = "[[<C-/>]]";
          };
        };
        treesitter = {
          enable = true;
          settings = {
            highlight.enable = true;
          };
        };
        wakatime.enable = true;
        web-devicons.enable = true;
        which-key.enable = true;
      };

      globals.mapleader = " ";

      keymaps = [
        {
          mode = "v";
          action = "\"*ygv";
          key = "<LeftRelease>";
          options.desc = "Yank selection to clipboard in visual mode with mouse";
        }
        {
          mode = [
            "n"
            "v"
          ];
          action = "<cmd>lua if vim.g.neovide then vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1 end<CR>";
          key = "<C-=>";
          options.desc = "Increase Neovide scale";
        }
        {
          mode = [
            "n"
            "v"
          ];
          action = "<cmd>lua if vim.g.neovide then vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1 end<CR>";
          key = "<C-->";
          options.desc = "Decrease Neovide scale";
        }
        {
          mode = [
            "n"
            "v"
          ];
          action = "<cmd>lua if vim.g.neovide then vim.g.neovide_scale_factor = 1 end<CR>";
          key = "<C-0>";
          options.desc = "Reset Neovide scale";
        }
        {
          mode = "i";
          key = "<C-Right>";
          action = "<cmd>lua require('supermaven-nvim.completion_preview').on_accept_suggestion_word()<CR>";
          options.desc = "Supermaven accept word";
        }
        {
          mode = "n";
          action = "<C-w>h";
          key = "<C-h>";
          options.desc = "Go to the left window";
        }
        {
          mode = "n";
          action = "<C-w>j";
          key = "<C-j>";
          options.desc = "Go to the bottom window";
        }
        {
          mode = "n";
          action = "<C-w>k";
          key = "<C-k>";
          options.desc = "Go to the top window";
        }
        {
          mode = "n";
          action = "<C-w>l";
          key = "<C-l>";
          options.desc = "Go to the right window";
        }
        {
          mode = "n";
          action = "<cmd>BufferLineCyclePrev<CR>";
          key = "<S-h>";
          options.desc = "Go to the previous buffer";
        }
        {
          mode = "n";
          action = "<cmd>BufferLineCycleNext<CR>";
          key = "<S-l>";
          options.desc = "Go to the next buffer";
        }
        {
          mode = "n";
          action = "<cmd>BufferLinePick<CR>";
          key = "<S-b>";
          options.desc = "Pick a buffer";
        }
        {
          mode = "n";
          action = "<cmd>bdelete<CR>";
          key = "<S-d>";
          options.desc = "Close the current buffer";
        }
        {
          mode = "n";
          action = "<cmd>BufferLineCloseOthers<CR>";
          key = "<leader>bo";
          options.desc = "Close all other buffers";
        }
        {
          mode = "n";
          action = "<cmd>BufferLineTogglePin<CR>";
          key = "<leader>bp";
          options.desc = "Toggle pin the current buffer";
        }
        {
          mode = "n";
          action = "<cmd>BufferLineGroupClose ungrouped<CR>";
          key = "<leader>bP";
          options.desc = "Close all unpin buffers";
        }
        {
          mode = ["n" "v"];
          action = "<cmd>lua require('conform').format({lsp_fallback=true})<CR>";
          key = "<leader>cf";
          options.desc = "Format the current buffer";
        }
        {
          mode = "n";
          action = "<cmd>Lspsaga hover_doc<CR>";
          key = "<leader>k";
          options.desc = "Show hover documentation";
        }
        {
          mode = "n";
          action = "<cmd>Lspsaga peek_definition<CR>";
          key = "gd";
          options.desc = "Peek definition";
        }
        {
          mode = "n";
          action = "<cmd>Lspsaga diagnostic_jump_next<CR>";
          key = "<leader>cd";
        }
        {
          mode = "n";
          action = "<cmd>Lspsaga diagnostic_jump_next<CR>";
          key = "]d";
        }
        {
          mode = "n";
          action = "<cmd>Lspsaga diagnostic_jump_prev<CR>";
          key = "[d";
        }
        {
          mode = "n";
          action = "<cmd>Gitsigns next_hunk<CR>";
          key = "]g";
        }
        {
          mode = "n";
          action = "<cmd>Gitsigns prev_hunk<CR>";
          key = "[g";
        }
        {
          mode = "n";
          action = "<cmd>Lspsaga code_action<CR>";
          key = "<leader>ca";
          options.desc = "Show code actions";
        }
        {
          mode = "n";
          action = "<cmd>Telescope session-lens<CR>";
          key = "<leader>fs";
          options.desc = "Search for a session";
        }
        {
          action = "<cmd>lua Snacks.picker.explorer()<CR>";
          key = "<leader>e";
          options.desc = "File Explorer";
        }
        {
          action = "<cmd>LazyGit<CR>";
          key = "<leader>gg";
          options.desc = "Open LazyGit";
        }
        {
          action = "<cmd>Gitsigns preview_hunk_inline<CR>";
          key = "<leader>gp";
          options.desc = "Preview git hunk";
        }
        {
          mode = [
            "n"
            "x"
          ];
          action = "<cmd>lua require('opencode').ask('@this: ', { submit = true })<CR>";
          key = "<leader>oa";
          options.desc = "Ask OpenCode";
        }
        {
          mode = [
            "n"
            "x"
          ];
          action = "<cmd>lua require('opencode').select()<CR>";
          key = "<leader>ox";
          options.desc = "OpenCode action picker";
        }
        {
          mode = [
            "n"
            "t"
          ];
          action = "<cmd>lua require('opencode').toggle()<CR>";
          key = "<C-o>";
          options.desc = "Toggle OpenCode terminal";
        }
      ];

      autoGroups.neovide_ime.clear = true;

      autoCmd = [
        {
          event = ["InsertEnter" "TermEnter"];
          pattern = "*";
          group = "neovide_ime";
          desc = "Enable Neovide IME for text input";
          command = "if exists('g:neovide') | let g:neovide_input_ime = v:true | endif";
        }
        {
          event = "CmdlineEnter";
          pattern = "[/?]";
          group = "neovide_ime";
          desc = "Enable Neovide IME for searching";
          command = "if exists('g:neovide') | let g:neovide_input_ime = v:true | endif";
        }
        {
          event = ["InsertLeave" "TermLeave" "CmdlineLeave"];
          pattern = "*";
          group = "neovide_ime";
          desc = "Disable Neovide IME after text input";
          command = "if exists('g:neovide') | let g:neovide_input_ime = v:false | endif";
        }
      ];
    };
  };
}
