local nvlsp = require "nvchad.configs.lspconfig"

nvlsp.defaults()

-- Filetype detection
vim.filetype.add {
  extension = {
    cypher = "cypher",
    dj = "djot",
  },
}

-- Helper function to apply NvChad defaults, custom settings, and enable the server
local function configure(name, opts)
  opts = opts or {}
  vim.lsp.config[name] = vim.tbl_deep_extend("force", vim.lsp.config[name] or {}, {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  }, opts)
  vim.lsp.enable { name }
end

-- 1. Standard Language Servers (including cypher_ls)
for _, lsp in ipairs {
  "html",
  "cssls",
  "pyright",
  "ruff",
  "dockerls",
  "bashls",
  "elixirls",
  "jsonls",
  "cypher_ls",
  "djot_lsp",
} do
  configure(lsp)
end

-- 2. Servers with Custom Configurations

configure("gopls", {
  settings = {
    gopls = {
      analyses = { unusedparams = true },
      staticcheck = true,
      completeUnimported = true,
      usePlaceholders = true,
    },
  },
})

configure("clangd", {
  cmd = { "/opt/homebrew/opt/llvm/bin/clangd", "--background-index" },
  init_options = { fallbackFlags = { "-std=c23" } },
})

configure("ts_ls", {
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    if vim.fs.root(fname, { "deno.json", "deno.jsonc" }) then
      return
    end
    local node_root = vim.fs.root(fname, { "package.json", "tsconfig.json", ".git" })
    if node_root then
      on_dir(node_root)
    end
  end,
  single_file_support = false,
})

configure("denols", {
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local deno_root = vim.fs.root(fname, { "deno.json", "deno.jsonc" })
    if deno_root then
      on_dir(deno_root)
    end
  end,
})

configure("angularls", {
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local angular_root = vim.fs.root(fname, { "angular.json", "nx.json" })
    if angular_root then
      on_dir(angular_root)
    end
  end,
})

configure("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      checkOnSave = true,
      check = { command = "clippy" },
      diagnostics = { enable = true },
      rust = { "rustfmt" },
      cargo = { allFeatures = true },
      procMacro = {
        ignored = {
          leptos_macro = { "server", "component" },
        },
      },
    },
  },
})

configure("astro", {
  before_init = function(_, config)
    local root_dir = config.root_dir
    if not root_dir then
      return
    end
    local tsdk = vim.fs.joinpath(root_dir, "node_modules", "typescript", "lib")
    if vim.fn.isdirectory(tsdk) == 1 then
      config.init_options = config.init_options or {}
      config.init_options.typescript = config.init_options.typescript or {}
      config.init_options.typescript.tsdk = tsdk
    end
  end,
})
