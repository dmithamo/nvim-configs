local web_formatter = { "prettierd", "prettier", stop_after_first = true }

local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    toml = { "taplo" },
    elixir = { "mix" },
    eelixir = { "mix" },
    heex = { "mix" },
    go = { "gofumpt", "goimports-reviser", "goimports" },
    rust = { "rustfmt" },

    -- JavaScript, TypeScript, and React variants
    javascript = web_formatter,
    typescript = web_formatter,
    javascriptreact = web_formatter,
    typescriptreact = web_formatter,

    css = web_formatter,
    astro = web_formatter,
    html = web_formatter,
    scss = web_formatter,
    htmlangular = web_formatter,
    json = { "prettier" },
    markdown = web_formatter,
  },

  formatters = {},

  format_on_save = {
    timeout_ms = 3000,
    lsp_fallback = true,
  },
}

return options
