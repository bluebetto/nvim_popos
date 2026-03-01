return {
  { import = "astrocommunity.pack.php" },
  { import = "astrocommunity.pack.html-css" },
  {
    "adalessa/laravel.nvim",
    cmd = { "Sail", "Artisan", "Composer", "Npm", "Yarn", "Laravel" },
    dependencies = {
      "tpope/vim-dotenv",
      "MunifTanjim/nui.nvim",
      "nvim-lua/plenary.nvim",
      "nvim-neotest/nvim-nio",
      {
        "AstroNvim/astrocore",
        ---@param opts AstroCoreOpts
        opts = function(_, opts)
          local maps = assert(opts.mappings)
          local prefix = "<Leader>L"
          maps.n[prefix] = { desc = require("astroui").get_icon("Laravel", 1, true) .. "Laravel" }
          maps.n[prefix .. "l"] = { function() Laravel.pickers.laravel() end, desc = "Laravel: Open Laravel Picker" }
          maps.n["<c-g>"] = { function() Laravel.commands.run "view:finder" end, desc = "Laravel: Open View Finder" }
          maps.n[prefix .. "a"] = { function() Laravel.pickers.artisan() end, desc = "Laravel: Open Artisan Picker" }
          maps.n[prefix .. "t"] =
            { function() Laravel.commands.run "actions" end, desc = "Laravel: Open Actions Picker" }
          maps.n[prefix .. "r"] = { function() Laravel.pickers.routes() end, desc = "Laravel: Open Routes Picker" }
          maps.n[prefix .. "h"] = { function() Laravel.run "artisan docs" end, desc = "Laravel: Open Documentation" }
          maps.n[prefix .. "m"] = { function() Laravel.pickers.make() end, desc = "Laravel: Open Make Picker" }
          maps.n[prefix .. "c"] = { function() Laravel.pickers.commands() end, desc = "Laravel: Open Commands Picker" }
          maps.n[prefix .. "o"] =
            { function() Laravel.pickers.resources() end, desc = "Laravel: Open Resources Picker" }
          maps.n[prefix .. "p"] =
            { function() Laravel.commands.run "command_center" end, desc = "Laravel: Open Command Center" }
        end,
      },
      { "AstroNvim/astroui", opts = { icons = { Laravel = "󰫐" } } },
    },
    event = { "VeryLazy" },
    opts = function(_, opts)
      local is_available = require("astrocore").is_available
      opts.lsp_server = "intelephense"
      opts.features = {
        pickers = {
          enable = true,
          provider = (is_available "telescope.nvim" and "telescope")
            or (is_available "fzf-lua" and "fzf-lua")
            or (is_available "snacks.nvim" and "snacks")
            or "ui.select",
        },
      }
    end,
  },
  {
    "Bleksak/laravel-ide-helper.nvim",
    dependencies = {
      {
        "AstroNvim/astrocore",
        ---@param opts AstroCoreOpts
        opts = function(_, opts)
          local maps = assert(opts.mappings)
          local prefix = "<Leader>Li"
          maps.n[prefix] = { desc = require("astroui").get_icon("IdeHelper", 1, true) .. "Laravel Ide Helper" }

          maps.n[prefix .. "m"] = {
            function() require("laravel-ide-helper").generate_models(vim.fn.expand "%") end,
            desc = "Generate Model Info for current model",
          }
          maps.n[prefix .. "M"] = {
            function() require("laravel-ide-helper").generate_models() end,
            desc = "Generate Model Info for all models",
          }
        end,
      },
      { "AstroNvim/astroui", opts = { icons = { IdeHelper = "󱚌" } } },
    },
  },
  {
    "ricardoramirezr/blade-nav.nvim",
    dependencies = {
      { "hrsh7th/nvim-cmp", optional = true },
    },
    ft = { "blade", "php" },
  },
}
