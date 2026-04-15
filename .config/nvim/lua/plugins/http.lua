return {
  {
    "mistweaverco/kulala.nvim",
    ft = { "http", "rest" },
    opts = {
      global_keymaps = true,
    },
    keys = {
      { "<leader>Rs", "<cmd>KulalaRun<CR>", desc = "Send request" },
      { "<leader>Ra", "<cmd>KulalaRunAll<CR>", desc = "Send all requests" },
      { "<leader>Rb", "<cmd>KulalaScratchpad<CR>", desc = "Open scratchpad" },
    },
    config = function(_, opts)
      local kulala = require("kulala")
      kulala.setup(opts)

      vim.api.nvim_create_user_command("KulalaRun", kulala.run, {})
      vim.api.nvim_create_user_command("KulalaRunAll", kulala.run_all, {})
      vim.api.nvim_create_user_command("KulalaScratchpad", kulala.scratchpad, {})
    end,
  },
}
