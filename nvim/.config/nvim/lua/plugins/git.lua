return {
  "tpope/vim-fugitive",
  {
    "nvim-mini/mini.diff",
    version = "*",
    config = function()
      local miniDiff = require("mini.diff")

      miniDiff.setup({
        view = {
          style = "sign",
          signs = {
            add = "┃",
            change = "┃",
            delete = "_",
          },
          -- Matches base diagnostic sign priority so that
          -- error diagnostics take precedence over diff signs.
          priority = 10,
        },
      })

      vim.keymap.set("n", "<leader>gdo", function()
        miniDiff.toggle_overlay(0)
      end, { desc = "Toggle git diff overlay" })
    end,
  },
}
