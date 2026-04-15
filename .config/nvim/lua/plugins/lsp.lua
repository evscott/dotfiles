return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "stylua",
        "shellcheck",
        "shfmt",
        "flake8",
        "pyright",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          settings = {
            python = {
              pythonPath = "./bin/python",
              analysis = {
                extraPaths = {
                  "./parts/",
                  "./eggs/",
                  "./downloads/",
                },
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "openFilesOnly",
              },
            },
          },
          root_dir = require("lspconfig").util.root_pattern("buildout.cfg", "setup.py", "manage.py", ".git"),
          -- Disable LSP-based formatting for Python
          handlers = {
            ["textDocument/formatting"] = function() end,
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        ["python"] = { "black" },
      },
    },
  },
}
