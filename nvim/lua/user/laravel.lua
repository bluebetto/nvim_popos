return {
  { import = "astrocommunity.pack.php", ft = { "blade", "php" } },
  { import = "astrocommunity.pack.html-css" },
  {
    {
      "adibhanna/laravel.nvim",
      ft = { "blade", "php" },
      dependencies = {
        "MunifTanjim/nui.nvim",
        "nvim-lua/plenary.nvim",
      },
      -- keys = {
      --   { "<leader>la", ":Artisan<cr>", desc = "Laravel Artisan" },
      --   { "<leader>lc", ":Composer<cr>", desc = "Composer" },
      --   { "<leader>lr", ":LaravelRoute<cr>", desc = "Laravel Routes" },
      --   { "<leader>lm", ":LaravelMake<cr>", desc = "Laravel Make" },
      --   { "<leader>lg", ":LaravelIdeHelper all<cr>", desc = "Laravel IDE Helper generate all" },
      -- },
      config = function()
        require("laravel").setup()

        -- Registra keymaps apenas em buffers PHP/Blade
        local function setup_laravel_keymaps()
          local map = vim.keymap.set
          local opts = { buffer = true, silent = true }

          map("n", "<lerder>lA", ":Artisan<cr>", vim.tbl_extend("force", opts, { desc = "Laravel Artisan" }))
          map("n", "<leader>lc", ":Composer<cr>", vim.tbl_extend("force", opts, { desc = "Composer" }))
          map("n", "<leader>lr", ":LaravelRoute<cr>", vim.tbl_extend("force", opts, { desc = "Laravel Routes" }))
          map("n", "<leader>lm", ":LaravelMake<cr>", vim.tbl_extend("force", opts, { desc = "Laravel Make" }))
          map(
            "n",
            "<leader>lg",
            ":LaravelIdeHelper all<cr>",
            vim.tbl_extend("force", opts, { desc = "Laravel IDE Helper generate all" })
          )
        end

        vim.api.nvim_create_autocmd("FileType", {
          pattern = { "php", "blade" },
          callback = setup_laravel_keymaps,
        })
      end,
    },
    "Bleksak/laravel-ide-helper.nvim",
    ft = { "blade", "php" },
    dependencies = {
      {
        "AstroNvim/astrocore",
        ft = { "blade", "php" },
        ---@param opts AstroCoreOpts
        opts = function(_, opts)
          local maps = assert(opts.mappings)
          local prefix = "<leader>l"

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
