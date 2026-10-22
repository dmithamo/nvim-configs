---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "bearded-arc",
  transparency = true,

  hl_override = {
    Comment = { italic = true },
    ["@comment"] = { italic = true },

    -- Focused file in tabufline
    TbBufOn = {
      fg = "white",
      bg = "one_bg",
      bold = true,
    },

    TbBufOff = {
      fg = "grey_fg",
      bg = "NONE",
    },

    TbBufOnClose = {
      fg = "red",
      bg = "one_bg",
    },

    TbBufOffClose = {
      fg = "grey_fg",
      bg = "NONE",
    },

    -- Focused entry in nvim-tree
    NvimTreeCursorLine = {
      bg = "one_bg2",
      bold = true,
    },

    NvimTreeCursorLineNr = {
      fg = "white",
      bg = "one_bg2",
      bold = true,
    },

    -- Keep the tree itself clean
    NvimTreeNormal = {
      bg = "NONE",
    },

    NvimTreeNormalNC = {
      bg = "NONE",
    },
  },

  integrations = {
    "render-markdown",
    "nvimtree",
  },
}

M.nvdash = {
  load_on_startup = true,
}

M.ui = {
  tabufline = {
    lazyload = false,
  },

  statusline = {
    modules = {
      file = function()
        local bufnr = vim.g.statusline_winid and vim.api.nvim_win_get_buf(vim.g.statusline_winid) or 0

        local path = vim.api.nvim_buf_get_name(bufnr)

        if path == "" then
          return "󰈚 Empty "
        end

        local name = vim.fs.basename(path)

        local icon = "󰈚"
        local devicons_present, devicons = pcall(require, "nvim-web-devicons")

        if devicons_present then
          local ft_icon = devicons.get_icon(name)
          icon = ft_icon or icon
        end

        local root = vim.fs.root(bufnr, ".git")
        local relative_path

        if root then
          relative_path = vim.fs.relpath(root, path) or name
        else
          relative_path = name
        end

        return icon .. " " .. relative_path
      end,
    },
  },
}

return M
