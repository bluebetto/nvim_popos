return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      filtered_items = {
        visible = false, -- mostra os arquivos filtrados (como dotfiles) de forma visível
        hide_dotfiles = false, -- não esconde arquivos ocultos
        hide_gitignored = true, -- opcional, esconde arquivos ignorados pelo Git
        hide_by_name = {
          -- não colocar "node_modules" aqui para que apareça
          ".git",
          ".DS_Store",
          "thumbs.db",
          "node_modules",
        },
        never_show = {}, -- lista vazia para não esconder nada explicitamente
      },
    },
  },
}
