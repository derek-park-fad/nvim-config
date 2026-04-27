return {
  "dhananjaylatkar/cscope_maps.nvim",
  dependencies = {
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    require("cscope_maps").setup({
      disable_navigation_mappings = true,
      skip_confirm_menu = true,
      cscope = {
        picker = "telescope",
      },
    })

    local keymap = vim.keymap

    -- 함수 호출 대신 Neovim 내부 명령어를 사용하여 nil 오류 회피
    -- 이렇게 하면 cscope_maps가 내부적으로 Telescope를 호출합니다.
    -- keymap.set('n', '<leader>cs', '<cmd>Cscope find s <cword><cr>', { desc = 'Find Symbol' })
    -- keymap.set('n', '<leader>cg', '<cmd>Cscope find g <cword><cr>', { desc = 'Find Definition' })
  end
}
