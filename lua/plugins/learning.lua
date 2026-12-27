return {
  -- Show which motion keys lead where (off by default)
  {
    "tris203/precognition.nvim",
    event = "VeryLazy",
    opts = {
      startVisible = false, -- hidden until you press Space u v
      targetedMotionHints = { enabled = false }, -- the f/t hints add a lot of clutter
    },
    keys = {
      { "<leader>uv", function() require("precognition").toggle() end, desc = "Toggle Vim Motion Hints" },
    },
  },

  -- Open guide/vim.md in a floating window
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>v",
        function()
          Snacks.win({
            file = vim.fn.stdpath("config") .. "/guide/vim.md",
            width = 0.7,
            height = 0.8,
            border = "rounded",
            title = " Vim guide (q to close) ",
            title_pos = "center",
            wo = { wrap = true, spell = false },
          })
        end,
        desc = "Vim Guide",
      },
    },
  },
}
