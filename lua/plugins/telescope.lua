return {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
        require('telescope').setup({
            -- 여기에는 순수 telescope 설정만 유지하세요
        })

        local builtin = require('telescope.builtin')
        local keymap = vim.keymap

        -- Which-key는 아래와 같이 desc 옵션이 있는 keymap을 자동으로 수집합니다.
        keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope Find Files' })
        keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope Live Grep' })
        keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope Buffers' })
        keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope Help Tags' })
    end
}
