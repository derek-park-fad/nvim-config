return {
  "dhananjaylatkar/cscope_maps.nvim",
  dependencies = {
    "nvim-telescope/telescope.nvim", -- telescope가 먼저 준비되어야 함
  },
  config = function()
    require("cscope_maps").setup({
      disable_navigation_mappings = true,
      -- skip_confirm_menu = true,
      -- Set telescope as the default picker
      cscope = {
        picker = "telescope", -- Options: "quickfix", "telescope", "fzf-lua", etc.
      },
    })
    local cm = require("cscope_maps")
    local keymap = vim.keymap

    keymap.set('n', '<leader>cs', function() cm.cscope_find('s', vim.fn.expand('<cword>')) end, { desc = 'Cscope Find Symbol' })
    keymap.set('n', '<leader>cg', function() cm.cscope_find('g', vim.fn.expand('<cword>')) end, { desc = 'Cscope Find Definition' })
  end
}
