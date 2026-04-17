--[[
  File: settings.lua
  Description: Base settings for neovim
  Info: Use <zo> and <zc> to open and close foldings
]]

require "helpers/globals"

-- Set associating between turned on plugins and filetype
cmd[[filetype plugin on]]

-- Disable comments on pressing Enter
cmd[[autocmd FileType * setlocal formatoptions-=cro]]

-- Tabs {{{
opt.expandtab = true                -- Use spaces by default
opt.shiftwidth = 4                  -- Set amount of space characters, when we press "<" or ">"
opt.tabstop = 4                     -- 1 tab equal 2 spaces
opt.smartindent = true              -- Turn on smart indentation. See in the docs for more info
-- }}}

-- Clipboard {{{
opt.clipboard = 'unnamedplus' -- Use system clipboard
opt.fixeol = false -- Turn off appending new line in the end of a file
-- }}}

-- Folding {{{
opt.foldmethod = 'syntax'
-- }}}

-- Search {{{
opt.ignorecase = true               -- Ignore case if all characters in lower case
opt.joinspaces = false              -- Join multiple spaces in search
opt.smartcase = true                -- When there is a one capital letter search for exact match
opt.showmatch = true                -- Highlight search instances
-- }}}

-- Window {{{
opt.splitbelow = true               -- Put new windows below current
opt.splitright = true               -- Put new vertical splits to right
vim.opt.wrap = false
-- Sign Column을 항상 표시하도록 설정 (표시할 내용이 없어도 한 칸 유지)
vim.opt.signcolumn = "yes"
-- }}}

-- Buffer {{{
-- Tab + l 조합으로 다음 버퍼(:bnext) 이동
vim.keymap.set('n', '<Tab>l', ':bn<CR>', { noremap = true, silent = true })
-- (참고) 반대로 Tab + h 조합으로 이전 버퍼(:bprevious) 이동 설정
vim.keymap.set('n', '<Tab>h', ':bp<CR>', { noremap = true, silent = true })
-- }}}

-- Wild Menu {{{
opt.wildmenu = true
opt.wildmode = "longest:full,full"
-- }}}

-- 모든 모드(Normal, Insert, Visual 등)에서 커서를 블록 모양으로 고정
vim.opt.guicursor = "a:block"
vim.opt.number = false

-- 현재 커서가 있는 행(Row) 강조
vim.opt.cursorline = true
vim.api.nvim_set_hl(0, "CursorLine", { ctermbg = 236, bg = "#303030" })

-- 80번째 열에 세로줄 표시
vim.opt.colorcolumn = "80"
vim.api.nvim_set_hl(0, "ColorColumn", { ctermbg = 236, bg = "#303030" })

-- Default Plugins {{{
local disabled_built_ins = {
    "netrw",
    "netrwPlugin",
    "netrwSettings",
    "netrwFileHandlers",
    "gzip",
    "zip",
    "zipPlugin",
    "tar",
    "tarPlugin",
    "getscript",
    "getscriptPlugin",
    "vimball",
    "vimballPlugin",
    "2html_plugin",
    "logipat",
    "rrhelper",
    "spellfile_plugin",
    "matchit"
}

for _, plugin in pairs(disabled_built_ins) do
    g["loaded_" .. plugin] = 1
end
-- }}}

-- vim: tabstop=2 shiftwidth=2 expandtab syntax=lua foldmethod=marker foldlevelstart=1
