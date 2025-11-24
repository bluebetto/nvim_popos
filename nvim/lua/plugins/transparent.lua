-- no seu arquivo de configuração dos plugins (ex: lua/plugins.lua)
return {
  -- outros plugins...

  {
    "xiyaowong/transparent.nvim",
    config = function()
      require("transparent").setup {
        groups = {
          "Normal",
          "NormalNC",
          "Comment",
          "Constant",
          "Special",
          "Identifier",
          "Statement",
          "PreProc",
          "Type",
          "Underlined",
          "Todo",
          "String",
          "Function",
          "Conditional",
          "Repeat",
          "Operator",
          "Structure",
          "LineNr",
          "NonText",
          "SignColumn",
          "CursorLine",
          "CursorLineNr",
          "StatusLine",
          "StatusLineNC",
          "EndOfBuffer",
        },
        extra_groups = {
          "NeoTreeNormal",
          "NeoTreeNormalNC",
          "NeoTreeFloatBorder",
          "NeoTreeFloatBackground",
          "NormalFloat", -- plugins which have float panel such as Lazy, Mason, LspInfo
          "NvimTreeNormal", -- NvimTree,
        },
        exclude_groups = {},
      }
    end,
  },

  -- outros plugins...
}
