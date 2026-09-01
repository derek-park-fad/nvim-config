return {
  "sindrets/diffview.nvim",
  cmd = {
    "DiffviewOpen",
    "DiffviewClose",
    "DiffviewToggleFiles",
    "DiffviewFocusFiles",
    "DiffviewFileHistory",
  },
  keys = {
    -- 직전 커밋(HEAD^)과 현재 커밋(HEAD) 간 모든 변경 파일 비교
    { "<leader>dv", "<cmd>DiffviewOpen HEAD^..HEAD<cr>", desc = "Diffview HEAD^..HEAD" },
    -- 현재 작업 중인 Staged/Unstaged 변경사항 전체 비교
    { "<leader>do", "<cmd>DiffviewOpen<cr>", desc = "Diffview Open (Working Tree)" },
    -- 현재 파일의 Git 히스토리 보기
    { "<leader>dh", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview File History" },
    -- Diffview 창 닫기
    { "<leader>dc", "<cmd>DiffviewClose<cr>", desc = "Diffview Close" },
  },
  opts = {
    enhanced_diff_hl = true, -- diff 하이라이팅 강화
    use_icons = true,        -- nvim-web-devicons 아이콘 사용
    view = {
      default = {
        layout = "diff2_horizontal", -- 좌/우 Side-by-Side 레이아웃
      },
    },
  },
}
