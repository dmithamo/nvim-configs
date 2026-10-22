local nvlsp = require "nvchad.configs.lspconfig"

nvlsp.defaults()

local servers = {
  "html",
  "cssls",
  "pyright",
  "ruff",
  "dockerls",
  "bashls",
  "elixirls",
  "jsonls",
}

for _, lsp in ipairs(servers) do
  vim.lsp.config[lsp] = vim.tbl_deep_extend("force", vim.lsp.config[lsp] or {}, {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  })
end

vim.lsp.enable(servers)

vim.lsp.config["gopls"] = vim.tbl_deep_extend("force", vim.lsp.config["gopls"] or {}, {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
      },
      staticcheck = true,
      completeUnimported = true,
      usePlaceholders = true,
    },
  },
})

vim.lsp.enable { "gopls" }

vim.lsp.config["clangd"] = vim.tbl_deep_extend("force", vim.lsp.config["clangd"] or {}, {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  cmd = {
    "/opt/homebrew/opt/llvm/bin/clangd",
    "--background-index",
  },
  init_options = {
    fallbackFlags = { "-std=c23" },
  },
})

vim.lsp.enable { "clangd" }

vim.lsp.config["ts_ls"] = vim.tbl_deep_extend("force", vim.lsp.config["ts_ls"] or {}, {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local deno_root = vim.fs.root(fname, { "deno.json", "deno.jsonc" })
    if deno_root then
      return
    end
    local node_root = vim.fs.root(fname, { "package.json", "tsconfig.json", ".git" })
    if node_root then
      on_dir(node_root)
    end
  end,
  single_file_support = false,
})

vim.lsp.config["denols"] = vim.tbl_deep_extend("force", vim.lsp.config["denols"] or {}, {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local deno_root = vim.fs.root(fname, { "deno.json", "deno.jsonc" })
    if deno_root then
      on_dir(deno_root)
    end
  end,
})

vim.lsp.config["angularls"] = vim.tbl_deep_extend("force", vim.lsp.config["angularls"] or {}, {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local angular_root = vim.fs.root(fname, { "angular.json", "nx.json" })
    if angular_root then
      on_dir(angular_root)
    end
  end,
})

vim.lsp.enable { "ts_ls", "denols", "angularls" }

vim.lsp.config["rust_analyzer"] = vim.tbl_deep_extend("force", vim.lsp.config["rust_analyzer"] or {}, {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  settings = {
    ["rust-analyzer"] = {
      checkOnSave = true,
      check = {
        command = "clippy",
      },
      diagnostics = {
        enable = true,
      },
      rust = { "rustfmt" },
      cargo = {
        allFeatures = true,
      },
    },
  },
})

vim.lsp.enable { "rust_analyzer" }
