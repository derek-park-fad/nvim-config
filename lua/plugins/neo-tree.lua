return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- 아이콘 표시용
    "MunifTanjim/nui.nvim",
    "folke/which-key.nvim",        -- which-key 의존성 추가
  },
  config = function()
    local neotree = require("neo-tree")
    local wk = require("which-key")

    -- 단축키 등록 (v3 이상 권장 방식인 .add 사용)
    wk.add({
      { "<leader>v", "<cmd>Neotree float toggle<cr>", desc = "Show file explorer" },
    })

    neotree.setup({
      close_if_last_window = true,
      default_component_configs = {
        name = {
          trailing_slash = true,
          use_git_status_colors = true,
          highlight = "NeoTreeFileName",
        },
      },
      window = {
        width = 50,
        mappings = {
          ["l"] = "open",
          ["h"] = "close_node",
        }
      },
      filesystem = {
        follow_current_file = {
          enabled = true
        },
      },
    })
  end
}
