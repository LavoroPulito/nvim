return {
  "lervag/vimtex",
  lazy = false,
  init = function()
    vim.g.vimtex_view_method = "general"
    vim.g.vimtex_view_general_viewer = "open"
    vim.g.vimtex_view_general_options = "-b com.apple.Safari @pdf"
    vim.g.vimtex_compiler_method = "latexmk"
    vim.g.vimtex_fold_enabled = 1 -- fold sections, subsections and environments
end,}
