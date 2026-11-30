-- Mason's clangd is built for Linux x86_64 only, so on Linux arm64 (e.g. a container on Apple silicon) the clangd
-- on PATH is used instead.
local uname = vim.uv.os_uname()
local system_clangd = uname.sysname == "Linux" and uname.machine == "aarch64"

return {
  -- LSP configurations
  {
    "neovim/nvim-lspconfig",
    config = function()
      if system_clangd and vim.fn.executable("clangd") == 1 then
        vim.lsp.enable("clangd")
      end

      -- Analyze with the activated venv's interpreter. Without this,
      -- basedpyright prefers <project root>/.venv over $VIRTUAL_ENV.
      local venv = vim.env.VIRTUAL_ENV
      if venv then
        vim.lsp.config("basedpyright", {
          settings = { python = { pythonPath = venv .. "/bin/python" } },
        })
      end
    end,
  },

  -- Language Server manager
  {
    "mason-org/mason.nvim",
    opts = {},
  },

  -- Install and enable language servers
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = vim.list_extend(system_clangd and {} or {
        "clangd",           -- C/C++
      }, {
        "rust_analyzer",    -- Rust
        "lua_ls",           -- lua
        "basedpyright",     -- Python
        "bashls",           -- Bash
        "neocmake",         -- cmake (neocmakelsp)
      }),
      automatic_enable = true,
    },
  },

  -- IntelliSense-like completion
  {
    "saghen/blink.cmp",
    version = "1.*",
    dependencies = {
      "rafamadriz/friendly-snippets",
    },
    opts = {
      keymap = { preset = "super-tab" },

      completion = {
        documentation = {
          auto_show = true,
        },
      },

      sources = {
        default = {
          "lsp",
          "path",
          "snippets",
          "buffer",
        },
      },
    },
  },
}

