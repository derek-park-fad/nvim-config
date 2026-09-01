return {
  "tpope/vim-fugitive",
  cmd = {
    "G",
    "Git",
    "Gdiffsplit",
    "Gvdiffsplit",
    "Gwrite",
    "Gread",
    "Gblame",
  },
  keys = {
    { "<leader>gs", "<cmd>Git<cr>", desc = "Git status" },
    { "<leader>gd", "<cmd>Gvdiffsplit<cr>", desc = "Git diff vertical split" }, -- Gvdiffsplit으로 변경
    { "<leader>gb", "<cmd>Git blame<cr>", desc = "Git blame" },
  },
}
