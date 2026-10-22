local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    toml = { "taplo" },
    elixir = { "mix" },
    eelixir = { "mix" },
    heex = { "mix" },
    go = { "gofumpt", "goimports-reviser", "goimports" },
    rust = { "rustfmt" },

    javascript = function(bufnr)
      if vim.fs.root(bufnr, { "deno.json", "deno.jsonc" }) then
        return { "deno_fmt" }
      end
      return { "biome" }
    end,

    typescript = function(bufnr)
      if vim.fs.root(bufnr, { "deno.json", "deno.jsonc" }) then
        return { "deno_fmt" }
      end
      return { "biome" }
    end,

    javascriptreact = function(bufnr)
      if vim.fs.root(bufnr, { "deno.json", "deno.jsonc" }) then
        return { "deno_fmt" }
      end
      return { "biome" }
    end,

    typescriptreact = function(bufnr)
      if vim.fs.root(bufnr, { "deno.json", "deno.jsonc" }) then
        return { "deno_fmt" }
      end
      return { "biome" }
    end,

    json = function(bufnr)
      if vim.fs.root(bufnr, { "deno.json", "deno.jsonc" }) then
        return { "deno_fmt" }
      end

      return { "biome" }
    end,

    jsonc = function(bufnr)
      if vim.fs.root(bufnr, { "deno.json", "deno.jsonc" }) then
        return { "deno_fmt" }
      end

      return { "biome" }
    end,

    css = { "prettierd", "prettier", stop_after_first = true },
    html = { "prettierd", "prettier", stop_after_first = true },
    scss = { "prettierd", "prettier", stop_after_first = true },
    htmlangular = { "prettierd", "prettier", stop_after_first = true },
    markdown = { "prettierd", "prettier", stop_after_first = true },
  },

  formatters = {},

  format_on_save = {
    timeout_ms = 3000,
    lsp_fallback = true,
  },
}

return options
