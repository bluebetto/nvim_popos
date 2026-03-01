if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE
return {
  "phpactor/phpactor",
  config = function()
    require("lspconfig").phpactor.setup {
      cmd = { "docker", "exec", "-i", "phpactor-docker", "phpactor", "language-server" },
      root_dir = function() return vim.fn.getcwd() end,
      init_options = {
        ["indexer.exclude_patterns"] = {
          "/vendor/**/Tests",
          "vendor/fakerphp/faker/src/Faker/Provider/**",
          "/vendor/**/tests/**/*",
          "/vendor/composer/**/*",
          "/generated/**/*",
          "/pub/static/**/*",
          "/var/**/*",
          "/dev/**/*",
        },
        ["language_server.diagnostics_on_update"] = true,
        ["language_server.diagnostics_on_open"] = true,
        ["language_server.diagnostics_on_save"] = true,
        ["language_server_phpstan.enabled"] = false,
        ["language_server_psalm.enabled"] = false,
      },
    }
  end,
}
