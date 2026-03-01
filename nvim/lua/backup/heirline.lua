if true then return end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE
local heirline = require "heirline"
local conditions = require "heirline.conditions"

-- Função que retorna "pasta/arquivo"
local function folder_and_file(tabnr)
  local wins = vim.api.nvim_tabpage_list_wins(tabnr)
  local bufnr = vim.api.nvim_win_get_buf(wins[1])
  local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(bufnr), ":t")
  local folder = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(bufnr), ":h:t")
  if folder == "" then
    return filename
  else
    return folder .. "/" .. filename
  end
end

local TabLabel = {
  provider = function(self) return folder_and_file(self.tabnr) end,
  hl = function(self)
    if self.is_active then
      return { fg = "yellow", bold = true }
    else
      return { fg = "white" }
    end
  end,
  left_sep = { " ", "" },
  right_sep = { " ", "" },
}

-- Define os itens das tabs
local Tabline = {
  {
    provider = function()
      return " " -- Ícone opcional
    end,
    hl = { fg = "blue" },
  },
  {
    provider = function() return "" end,
  },
  {
    -- Gera a lista de tabs com o label personalizado
    provider = function()
      local tabs = vim.api.nvim_list_tabpages()
      local labels = {}
      for _, tabnr in ipairs(tabs) do
        local is_active = (tabnr == vim.api.nvim_get_current_tabpage())
        local label = folder_and_file(tabnr)
        if is_active then label = "[ " .. label .. " ]" end
        table.insert(labels, label)
      end
      return table.concat(labels, " | ")
    end,
    hl = { fg = "white" },
  },
}

heirline.setup {
  tabline = Tabline,
}
