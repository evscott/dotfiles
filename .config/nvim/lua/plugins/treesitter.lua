return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      -- Remove jsonc from ensure_installed (it has a 403 download error)
      if opts.ensure_installed then
        opts.ensure_installed = vim.tbl_filter(function(lang)
          return lang ~= "jsonc"
        end, opts.ensure_installed)
      end
      
      -- Also ignore installing it if somehow it's requested
      opts.ignore_install = opts.ignore_install or {}
      table.insert(opts.ignore_install, "jsonc")
      
      return opts
    end,
  },
}

