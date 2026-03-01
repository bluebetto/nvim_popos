-- if true then return end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

-- vim.keymap.set("n", "F5", ":FlutterRun")
--
-- vim.keymap.set({ "n", "v" }, "<leader>ga", vim.lsp.buf.code_action, { desc = "Code Action", noremap = true })
vim.keymap.set("i", "<C-q>", '<C-o>"_dw', { noremap = true })
