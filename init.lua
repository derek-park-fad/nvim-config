--[[
  File: init.lua
  Description: Entry point file for neovim
]]
-- netrw(기본 파일 브라우저) 비활성화 (Neo-tree 사용 시 권장)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- 0. Leader 키 설정 (반드시 다른 설정보다 상단에 위치해야 함)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- 1. Bootsraping plugin manager
require "lazy-bootstrap"

-- 3. 플러그인 설치 및 설정
require("lazy").setup(("plugins"))

-- General settings
require "settings"
vim.cmd[[color lunaperche]]

vim.keymap.set('n', '<leader>n', ':Neotree toggle<CR>', { desc = 'Neo-tree Toggle' })
-- Ctags 설정: 현재 디렉토리부터 상위로 올라가며 'tags' 파일 검색
vim.opt.tags = "./tags;,tags"

-- 단축키 설정 (주요 기능)
-- {{{
local opts = { noremap = true, silent = true }

-- Ctags: 정의로 이동 (Ctrl + ]) / 복귀 (Ctrl + t)는 기본 지원됨
-- 파일을 열 때 foldlevel을 높게 설정해서 모두 펼쳐진 상태로 시작
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
-- <leader> + s를 누르면 현재 설정 파일 즉시 적용
vim.keymap.set('n', '<leader>s', ':source %<CR>', { desc = 'Reload config' })

-- <C-g>를 누르면 현재 파일의 절대 경로를 출력합니다.
vim.keymap.set('n', '<C-g>', function()
    local path = vim.fn.expand('%:p')
    if path == "" then
        print("파일이 없는 버퍼입니다.")
    else
        print("Path: " .. path)
        -- 클립보드에 경로 복사 (원치 않으면 아래 줄 삭제)
        vim.fn.setreg('+', path)
    end
end, { desc = "Print and copy absolute file path" })

-- }}}

vim.opt.mouse = ""

-- OSC52 방식 사용 (SSH 환경에서 동작):

vim.opt.clipboard = 'unnamedplus'

if vim.env.SSH_TTY then
    vim.g.clipboard = {
        name = 'OSC52',
        copy = {
            ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
            ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
        },
        paste = {
            ['+'] = require('vim.ui.clipboard.osc52').paste('+'),
            ['*'] = require('vim.ui.clipboard.osc52').paste('*'),
        },
    }
end
