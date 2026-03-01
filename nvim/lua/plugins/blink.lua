-- local function has_words_before()
--   local line, col = unpack(vim.api.nvim_win_get_cursor(0))
--   return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match "%s" == nil
-- end

local function copilot_action(action)
  local copilot = require "copilot.suggestion"
  return function()
    if copilot.is_visible() then
      copilot[action]()
      return true -- doesn't run the next command
    end
  end
end

return {
  "saghen/blink.cmp",
  version = "*",
  optional = false,
  config = function()
    require("blink.cmp").setup {
      signature = { enabled = true, window = { show_documentation = true, treesitter_highlighting = true } },
      completion = { documentation = { auto_show = true, auto_show_delay_ms = 1000 } },
      fuzzy = { implementation = "prefer_rust_with_warning" },
      snippets = { preset = "luasnip" },
      sources = {
        default = { "lsp", "easy-dotnet", "path", "snippets" },
        providers = {
          ["easy-dotnet"] = {
            name = "easy-dotnet",
            enabled = true,
            module = "easy-dotnet.completion.blink",
            score_offset = 10000,
            async = true,
          },
        },
      },
      keymap = {
        -- ["<Tab>"] = {
        --   copilot_action "accept",
        --   "snippet_forward",
        --   "fallback",
        --   function(cmp)
        --     if has_words_before() or vim.api.nvim_get_mode().mode == "c" then return cmp.show() end
        --   end,
        -- },
        ["<S-Tab>"] = { "snippet_backward", "fallback" },
        ["<C-n>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_prev", "fallback" },
        ["<CR>"] = { "accept", "fallback" },
        ["<C-x"] = { copilot_action "next", "fallback" },
        ["<C-z"] = { copilot_action "prev", "fallback" },
        ["<C-l"] = { copilot_action "accept_word", "fallback" },
        ["<C-e"] = { copilot_action "dismiss", "fallback" },
        -- Add more custom mappings as needed
        -- Example: A custom mapping to close the completion menu
        ["<C-e>"] = { "hide", "fallback" },
      },
    }

    vim.api.nvim_create_autocmd("User", {
      pattern = "BlinkCmpMenuOpen",
      callback = function() vim.b.copilot_suggestion_hidden = true end,
    })

    vim.api.nvim_create_autocmd("User", {
      pattern = "BlinkCmpMenuClose",
      callback = function() vim.b.copilot_suggestion_hidden = false end,
    })

    vim.keymap.set("i", "<Tab>", function()
      local copilot = require "copilot.suggestion"
      local blink = require "blink.cmp"
      if copilot.is_visible() then
        copilot.accept()
        return
      end
      if blink.is_visible() then
        blink.accept()
        return
      end
      vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Tab>", true, false, true), "n", true)
    end, { noremap = true, silent = true })

    -- vim.api.nvim_notify("[Blink] Shortcut enabled", vim.log.levels.INFO, {})
  end,
}
-- return {
--   "saghen/blink.nvim",
--   version = "*",
--   opts = {
--     fuzzy = { implementation = "prefer_rust_with_warning" },
--     sources = {
--       default = { "lsp", "easy-dotnet", "path", "snippets", "buffer", "laravel" },
--       providers = {
--         ["easy-dotnet"] = {
--           name = "easy-dotnet",
--           enabled = true,
--           module = "easy-dotnet.completion.blink",
--           score_offset = 10000,
--           async = true,
--         },
--         ["laravel"] = {
--           name = "laravel",
--           module = "laravel.blink_source",
--         },
--       },
--     },
--   },
-- }
