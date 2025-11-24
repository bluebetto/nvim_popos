-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE
return {
  "mfussenegger/nvim-dap",
  config = function() require("easy-dotnet.netcoredbg").register_dap_variables_viewer() end,
}
