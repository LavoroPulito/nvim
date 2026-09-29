return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  config = function()
    require("catppuccin").setup({
      flavour = "auto",
      background = { light = "latte", dark = "mocha" },
    })
    vim.cmd.colorscheme("catppuccin")

    vim.keymap.set("n", "<leader>ub", function()
      vim.o.background = vim.o.background == "dark" and "light" or "dark"
      vim.cmd.colorscheme("catppuccin")
    end, { desc = "Toggle tema chiaro/scuro" })
  end,
}
