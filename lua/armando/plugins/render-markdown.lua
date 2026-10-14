return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown", "ipynb" },
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
  opts = {
    file_types = { "markdown", "ipynb" },
    overrides = {
      filetype = {
        -- keep markdown cells rendered even under the cursor
        ipynb = { anti_conceal = { enabled = false } },
      },
    },
  },
}
