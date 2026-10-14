-- set leader key to space
vim.g.mapleader = " "

local keymap = vim.keymap -- for conciseness

---------------------
-- General Keymaps -------------------

-- use jk to exit insert mode
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })

-- clear search highlights
keymap.set("n", "<leader>nh", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })
keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR><Esc>", { desc = "Clear search highlights" })

-- delete single character without copying into register
-- keymap.set("n", "x", '"_x')

-- increment/decrement numbers
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" }) -- increment
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" }) -- decrement

-- window management
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window

keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab


-- navigation

-- to keep the cursor in the center

-- vim.api.nvim_command("noremap j jzz")
-- vim.api.nvim_command("noremap k kzz")
-- vim.api.nvim_command("noremap { {zz")
-- vim.api.nvim_command("noremap } }zz")
-- vim.api.nvim_command("noremap p pzz")
-- vim.api.nvim_command("noremap P Pzz")
-- vim.api.nvim_command("noremap dd ddzz")
-- vim.api.nvim_command("noremap gg ggzz")
-- vim.api.nvim_command("noremap G Gzz")
-- vim.api.nvim_command("noremap o zzo")
-- vim.api.nvim_command("noremap O zzO")


-- to move among windows
keymap.set("n", "<leader>h", "<C-w>h", { desc = "Finestra a sinistra" })
keymap.set("n", "<leader>j", "<C-w>j", { desc = "Finestra sotto" })
keymap.set("n", "<leader>k", "<C-w>k", { desc = "Finestra sopra" })
keymap.set("n", "<leader>l", "<C-w>l", { desc = "Finestra a destra" })

keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find open buffers" })

-- cheatsheet: open/close comandi_vim.md in a vertical split
local cheatsheet = vim.fn.stdpath("config") .. "/comandi_vim.md"
local function toggle_cheatsheet()
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(win)) == cheatsheet then
      vim.api.nvim_win_close(win, false)
      return
    end
  end
  vim.cmd("botright vsplit " .. vim.fn.fnameescape(cheatsheet))
end
vim.api.nvim_create_user_command("Comandi", toggle_cheatsheet, { desc = "Apri/chiudi i comandi vim" })
keymap.set("n", "<leader>?", toggle_cheatsheet, { desc = "Apri/chiudi i comandi vim" })
