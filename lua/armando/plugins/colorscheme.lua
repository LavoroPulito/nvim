return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  config = function()
    require("catppuccin").setup({
      flavour = "auto",
      background = { light = "latte", dark = "mocha" },
      custom_highlights = function(colors)
        return {
          -- higher-contrast cursor line: darker bg in dark mode, white in light mode
          CursorLine = { bg = vim.o.background == "dark" and colors.crust or "#ffffff", style = { "bold" } },
          CursorLineNr = { fg = colors.peach, style = { "bold" } },
          LineNr = { fg = colors.surface1 },
        }
      end,
    })
    vim.cmd.colorscheme("catppuccin")

    vim.keymap.set("n", "<leader>ub", function()
      vim.o.background = vim.o.background == "dark" and "light" or "dark"
      vim.cmd.colorscheme("catppuccin")
    end, { desc = "Toggle tema chiaro/scuro" })
  end,
}
