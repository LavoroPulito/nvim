-- focus mode: dims every visible line except the one under the cursor
local M = {}

local ns = vim.api.nvim_create_namespace("focus_line")
local alpha = 0.4 -- brightness of dimmed lines (0 = invisible, 1 = normal)
M.enabled = false

local function blend(fg, bg, a)
  local function channel(shift)
    local f = bit.band(bit.rshift(fg, shift), 0xff)
    local b = bit.band(bit.rshift(bg, shift), 0xff)
    return bit.lshift(math.floor(f * a + b * (1 - a) + 0.5), shift)
  end
  return channel(16) + channel(8) + channel(0)
end

local function set_hl()
  local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
  local fg = normal.fg or 0xcdd6f4
  local bg = normal.bg or 0x1e1e2e
  vim.api.nvim_set_hl(0, "FocusDim", { fg = blend(fg, bg, alpha) })
end

local function clear(buf)
  if vim.api.nvim_buf_is_valid(buf) then
    vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
  end
end

local function dim(buf, from, to)
  if from < to then
    vim.api.nvim_buf_set_extmark(buf, ns, from, 0, {
      end_row = to,
      hl_group = "FocusDim",
      hl_eol = true,
      priority = 10000, -- above treesitter/LSP highlights
      strict = false,
    })
  end
end

local function update()
  local buf = vim.api.nvim_get_current_buf()
  clear(buf)
  if not M.enabled or vim.bo[buf].buftype ~= "" then
    return
  end
  local top = vim.fn.line("w0") - 1
  local bottom = math.min(vim.fn.line("w$"), vim.api.nvim_buf_line_count(buf))
  local cur = vim.fn.line(".") - 1
  dim(buf, top, cur)
  dim(buf, cur + 1, bottom)
end

function M.toggle()
  M.enabled = not M.enabled
  update()
end

local group = vim.api.nvim_create_augroup("FocusLine", {})
vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "WinScrolled", "WinEnter", "BufEnter", "TextChanged", "TextChangedI" }, {
  group = group,
  callback = update,
})
vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
  group = group,
  callback = function(ev)
    clear(ev.buf)
  end,
})
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_hl })
set_hl()

vim.keymap.set("n", "<leader>ut", M.toggle, { desc = "Toggle attenua le righe tranne quella del cursore" })

return M
