return {
  "chomosuke/typst-preview.nvim",
  -- si carica solo quando apri un file .typ, così non rallenta l'avvio
  ft = "typst",
  version = "1.*",
  -- scarica tinymist e websocat all'installazione/aggiornamento
  build = function()
    require("typst-preview").update()
  end,
  keys = {
    { "<leader>p", "<cmd>TypstPreviewToggle<cr>", ft = "typst", desc = "Toggle anteprima Typst" },
  },
  opts = {
    open_cmd = "open -a Firefox %s",
  },
}
