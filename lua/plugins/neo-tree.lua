return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- 의존성은 유지하되 사용하지 않음
    "MunifTanjim/nui.nvim",
  },
  config = function()
    require("neo-tree").setup({
      -- 1. 아이콘 컴포넌트 설정 초기화
      default_component_configs = {
        icon = {
          folder_closed = "▸",
          folder_open = "▾",
          folder_empty = "",
          default = "",
        },
        git_status = {
          symbols = {
            added     = "[A]",
            modified  = "[M]",
            deleted   = "[D]",
            renamed   = "[R]",
            untracked = "[U]",
            ignored   = "[I]",
            unstaged  = "[!]",
            staged    = "[S]",
            conflict  = "[C]",
          }
        },
      },
      -- 2. 렌더러에서 'icon' 항목을 아예 제거 (핵심)
      renderers = {
        directory = {
          { "indent" },
          { "icon" }, -- 이 줄을 주석 처리하거나 삭제합니다.
          { "name", use_git_status_colors = true },
          { "diagnostics" },
        },
        file = {
          { "indent" },
          -- { "icon" }, -- 이 줄을 주석 처리하거나 삭제합니다.
          { "name", use_git_status_colors = true },
          { "diagnostics" },
          { "git_status" },
        },
      },
      window = {
        width = 40,
        mappings = {
          ["l"] = "open",
          ["h"] = "close_node",
        }
      }
    })

    -- Neo-tree가 열리면 빈 버퍼([No Name])를 자동으로 삭제하는 자동화 명령
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "neo-tree",
      callback = function()
        -- 버퍼 번호가 1번이고 이름이 없는 버퍼라면 삭제
        local bufnr = vim.fn.bufnr("#")
        if bufnr > 0 and vim.fn.bufname(bufnr) == "" then
          vim.cmd("bd " .. bufnr)
        end
      end,
    })

  end
}
