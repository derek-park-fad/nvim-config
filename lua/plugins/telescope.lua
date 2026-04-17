return {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8', -- 구체적인 최신 패치 버전을 적거나 '0.1.x' 유지
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
        -- 1. 플러그인 초기화
        require('telescope').setup({
            defaults = {
                -- 필요한 경우 여기에 기본 설정을 추가하세요
            }
        })

        -- 2. 모듈 로드 (설치가 완료된 이 시점에 불러와야 안전합니다)
        local builtin = require('telescope.builtin')

        -- 3. 단축키 설정
        local keymap = vim.keymap
        keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
        keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
        keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
        keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
    end
}
