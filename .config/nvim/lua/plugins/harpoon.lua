return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = {
    "folke/which-key.nvim",
  },
  config = function()
    local harpoon = require("harpoon")
    local mark = harpoon:list()
    local wk = require("which-key")

    wk.add({
      -- Group name under <leader>h
      { "<leader>h", group = "harpoon" },

      -- File navigation
      {
        "<leader>h1",
        function()
          mark:select(1)
        end,
        desc = "Go to file 1",
      },
      {
        "<leader>h2",
        function()
          mark:select(2)
        end,
        desc = "Go to file 2",
      },
      {
        "<leader>h3",
        function()
          mark:select(3)
        end,
        desc = "Go to file 3",
      },
      {
        "<leader>h4",
        function()
          mark:select(4)
        end,
        desc = "Go to file 4",
      },

      -- File management
      {
        "<leader>ha",
        function()
          mark:add()
        end,
        desc = "Add current file",
      },
      {
        "<leader>hd",
        function()
          mark:remove()
        end,
        desc = "Remove current file",
      },

      -- Toggle menu
      {
        "<leader>hh",
        function()
          harpoon.ui:toggle_quick_menu(mark)
        end,
        desc = "Toggle Harpoon Menu",
      },

      -- Remove specific files
      {
        "<leader>hr1",
        function()
          mark:remove(1)
        end,
        desc = "Remove file 1",
      },
      {
        "<leader>hr2",
        function()
          mark:remove(2)
        end,
        desc = "Remove file 2",
      },
      {
        "<leader>hr3",
        function()
          mark:remove(3)
        end,
        desc = "Remove file 3",
      },
      {
        "<leader>hr4",
        function()
          mark:remove(4)
        end,
        desc = "Remove file 4",
      },
    }, { mode = "n" }) -- register in normal mode only
  end,
}
