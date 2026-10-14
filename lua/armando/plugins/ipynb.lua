return {
  "ajbucci/ipynb.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "neovim/nvim-lspconfig",
    "nvim-tree/nvim-web-devicons",
    "folke/snacks.nvim", -- inline images (needs kitty)
  },
  opts = {
    -- notebook commands under <leader>n instead of <leader>k (used for window navigation)
    keymaps = {
      jump_to_cell = "<leader>nj",
      add_cell_above = "<leader>na",
      add_cell_below = "<leader>nb",
      make_markdown = "<leader>nm",
      make_code = "<leader>ny",
      make_raw = "<leader>nr",
      open_output = "<leader>no",
      clear_output = "<leader>nc",
      clear_all_outputs = "<leader>nC",
      menu_execute_cell = "<leader>nx",
      menu_execute_and_next = "<leader>nX",
      kernel_interrupt = "<leader>ni",
      kernel_restart = "<leader>n0",
      kernel_start = "<leader>ns",
      kernel_shutdown = "<leader>nS",
      kernel_info = "<leader>nn",
      fold_toggle = "<leader>nf",
      -- not <leader>nh: already used to clear search highlights
      variable_inspect = "<leader>nv",
      cell_variables = "<leader>nV",
      toggle_auto_hover = "<leader>nH",
    },
  },
}
