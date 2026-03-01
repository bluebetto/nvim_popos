if true then return end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE
return {
  "David-Kunz/gen.nvim",
  config = function()
    require("gen").setup {
      model = "codellama:7b", -- The default model to use.
      quit_map = "q", -- set keymap to close the response window
      retry_map = "<c-r>", -- set keymap to re-send the current prompt
      accept_map = "<c-cr>", -- set keymap to replace the previous selection with the last result
      host = "192.168.15.22", -- The host running the Ollama service.
      port = "11434", -- The port on which the Ollama service is listening.
      display_mode = "float", -- The display mode. Can be "float" or "split" or "horizontal-split" or "vertical-split".
      show_prompt = false, -- Shows the prompt submitted to Ollama. Can be true (3 lines) or "full".
      show_model = false, -- Displays which model you are using at the beginning of your chat session.
      no_auto_close = false, -- Never closes the window automatically.
      file = false, -- Write the payload to a temporary file to keep the command short.
      hidden = false, -- Hide the generation window (if true, will implicitly set `prompt.replace = true`), requires Neovim >= 0.10
      command = function(options)
        local body = { model = options.model, stream = true }
        return "curl --silent --no-buffer -X POST http://"
          .. options.host
          .. ":"
          .. options.port
          .. "/api/chat -d $body"
      end,
      -- The command for the Ollama service. You can use placeholders $prompt, $model and $body (shellescaped).
      -- This can also be a command string.
      -- The executed command must return a JSON object with { response, context }
      -- (context property is optional).
      -- list_models = '<omitted lua function>', -- Retrieves a list of model names
      result_filetype = "markdown", -- Configure filetype of the result buffer
      debug = false,
    }
    -- require("gen").prompts["Consertar"] = {
    --   prompt = "Conserte o seguinte código. Retorne apenas o resultado do código consertado em ```$filetype\n...\n```:\n```$filetype\n$text\n```",
    --   replace = true,
    --   extract = "```$filetype\n(.-)```",
    -- }
    -- require("gen").prompts["Gerar_Metodo"] = {
    --   prompt = "Você é um programador especialista em $filetype. Observando o seguinte código: ```$filetype\n$text``` \n\nCrie um método para: $input ",
    --   replace = true,
    --   extract = "```$filetype\n(.-)```",
    -- }
  end,
}
