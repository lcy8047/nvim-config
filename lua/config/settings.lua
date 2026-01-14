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
vim.keymap.set('n', '<C-B>', ':NvimTreeToggle<CR>')
