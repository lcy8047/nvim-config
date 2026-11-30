vim.opt.nu = true
vim.opt.showmode = true
vim.opt.ts = 4
vim.opt.sw = 4
vim.opt.expandtab = true
vim.opt.showmatch = true
vim.opt.smartindent = true

-- share system clipboard
-- vim.opt.clipboard = "unnamedplus"
vim.opt.clipboard:append { 'unnamed', 'unnamedplus' }

-- vim.g.clipboard = {
--   name = 'win32yank',
--   copy = {
--     ['+'] = 'win32yank.exe -i --crlf',
--     ['*'] = 'win32yank.exe -i --crlf',
--   },
--   paste = {
--     ['+'] = 'win32yank.exe -o --lf',
--     ['*'] = 'win32yank.exe -o --lf',
--   },
--   cache_enabled = 0,
-- }
-- Copy to clipboard
-- vim.keymap.set('v', '<leader>y', '"+y')
-- vim.keymap.set('n', '<leader>Y', '"+yg_')
-- vim.keymap.set('n', '<leader>y', '"+y')
-- -- vim.keymap.set('n', '<leader>yy', '"+yy')
-- 
-- -- Paste from clipboard
-- vim.keymap.set('n', '<leader>p', '"+p')
-- vim.keymap.set('n', '<leader>P', '"+P')
-- vim.keymap.set('v', '<leader>p', '"+p')
-- vim.keymap.set('v', '<leader>P', '"+P')

-- sync with system clipboard on focus
-- vim.api.nvim_create_autocmd({ "FocusGained" }, {
--   pattern = { "*" },
--   command = [[call setreg("@", getreg("+"))]],
-- })
-- 
-- 
-- -- sync with system clipboard on focus
-- vim.api.nvim_create_autocmd({ "FocusLost" }, {
--   pattern = { "*" },
--   command = [[call setreg("+", getreg("@"))]], 
-- })
-- vim.g.clipboard = {
--   name = "WslClipboard",
--   copy = {
--     ["+"] = { "clip.exe" },
--     ["*"] = { "clip.exe" },
--   },
--   paste = {
--     ["+"] = {
--       "/mnt/c/Windows/System32/WindowsPowerShell/v1.0///powershell.exe",
--       "-c",
--       '[Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
--     },
--     ["*"] = {
--       "/mnt/c/Windows/System32/WindowsPowerShell/v1.0///powershell.exe",
--       "-c",
--       '[Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
--     },
--   },
--   cache_enabled = false,
-- }

-- nvim-tree
vim.keymap.set('n', '<C-N>', ':NvimTreeToggle<CR>')

-- diagnostic: 다른 줄은 줄 끝에 짧게, 커서 줄은 아래에 전체 메시지
-- virtual_lines는 메시지를 '\n' 단위로 나눠 그리므로, 창 너비에 맞춰 '\n'을 넣어 줄바꿈한다.
local function wrap_diagnostic(diagnostic)
  local msg = diagnostic.code and (diagnostic.code .. ": " .. diagnostic.message) or diagnostic.message
  local win = vim.api.nvim_get_current_win()
  local textoff = vim.fn.getwininfo(win)[1].textoff -- sign/number column 너비
  -- 6: virtual_lines가 메시지 앞에 붙이는 "└──── " 너비
  local width = vim.api.nvim_win_get_width(win) - textoff - diagnostic.col - 6 - 1
  width = math.max(width, 30)

  local out = {}
  for para in (msg .. "\n"):gmatch("(.-)\n") do
    local line = ""
    for word in para:gmatch("%S+") do
      if line ~= "" and vim.fn.strdisplaywidth(line .. " " .. word) > width then
        table.insert(out, line)
        line = word
      else
        line = (line == "") and word or (line .. " " .. word)
      end
    end
    table.insert(out, line)
  end
  return table.concat(out, "\n")
end

vim.diagnostic.config({
  virtual_text = { current_line = false },
  virtual_lines = { current_line = true, format = wrap_diagnostic },
})

-- LSP: definition을 제공하는 server가 붙은 buffer에서만 gd를 LSP definition으로 바꾼다.
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/definition") then
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = args.buf, desc = "LSP definition" })
    end
  end,
})
