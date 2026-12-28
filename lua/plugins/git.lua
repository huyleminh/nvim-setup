return {
  -- Show who last changed the current line, like GitLens
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = { delay = 300 }, -- milliseconds after the cursor stops
      current_line_blame_formatter = "  <author>, <author_time:%R> • <summary>",
    },
    keys = {
      { "<leader>uB", function() require("gitsigns").toggle_current_line_blame() end, desc = "Toggle Git Line Info" },
    },
  },
}
