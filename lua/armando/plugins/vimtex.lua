return {
  "lervag/vimtex",
  lazy = false,
  init = function()
    -- shared config between macOS (laptop) and Linux (desktop): pick the PDF viewer per OS
    if vim.fn.has("mac") == 1 then
      vim.g.vimtex_view_method = "general"
      vim.g.vimtex_view_general_viewer = "open"
      vim.g.vimtex_view_general_options = "-b com.apple.Safari @pdf"
    elseif vim.fn.executable("zathura") == 1 then
      vim.g.vimtex_view_method = "zathura" -- auto-reload + forward/inverse search
    else
      vim.g.vimtex_view_method = "general"
      vim.g.vimtex_view_general_viewer = "xdg-open" -- default PDF app
    end
    vim.g.vimtex_compiler_method = "latexmk"
    vim.g.vimtex_fold_enabled = 1 -- fold sections, subsections and environments
  end,
}
