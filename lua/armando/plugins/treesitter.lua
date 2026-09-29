return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install({ "c", "cpp", "python", "lua", "javascript", "typescript", "tsx", "html", "css", "svelte", "latex", "typst", "markdown", "markdown_inline" })
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(ev)
        -- vimtex handles LaTeX syntax itself; treesitter highlighting breaks its features
        if ev.match == "tex" then return end
        if pcall(vim.treesitter.start, ev.buf) then
          vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.wo.foldmethod = "expr"
        end
      end,
    })
  end,
}
