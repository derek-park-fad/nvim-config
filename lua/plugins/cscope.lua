return {
  "dhananjaylatkar/cscope_maps.nvim",
  dependencies = {
    "nvim-telescope/telescope.nvim", -- 결과 창을 Telescope로 예쁘게 보고 싶을 때
  },
  config = function()
    -- 플러그인 기본 설정
    require("cscope_maps").setup({
      disable_navigation_mappings = true, -- 플러그인 자체 기본 단축키와 충돌 방지 위해 true 설정
      db_build_cmd_args = { "-bqkv" },    -- DB 빌드 옵션
      statusline_indicator = nil,         -- 상태바 표시 여부
    })

    -- 단축키 및 명령어 설정
    local opts = { noremap = true, silent = true }

    -- 1. 심볼 검색 (s)
    vim.keymap.set('n', '<leader>cs', ':Cscope find s <C-R>=expand("<cword>")<CR><CR>', 
      { desc = "Cscope Find Symbol", unpack(opts) })
    
    -- 2. 정의 검색 (g)
    vim.keymap.set('n', '<leader>cg', ':Cscope find g <C-R>=expand("<cword>")<CR><CR>', 
      { desc = "Cscope Find Definition", unpack(opts) })
    
    -- 3. 이 함수를 호출하는 곳 검색 (c)
    vim.keymap.set('n', '<leader>cc', ':Cscope find c <C-R>=expand("<cword>")<CR><CR>', 
      { desc = "Cscope Find Callees", unpack(opts) })
    
    -- 4. 파일 검색 (f)
    vim.keymap.set('n', '<leader>cf', ':Cscope find f <C-R>=expand("<cfile>")<CR><CR>', 
      { desc = "Cscope Find File", unpack(opts) })

    -- 사용자 명령어 :Cs 추가
    -- 사용법: :Cs [단어]
    vim.api.nvim_create_user_command('Cs', 'Cscope find s <args>', { nargs = 1 })
  end
}
