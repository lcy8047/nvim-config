return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup {}

    -- <leader>는 정의 시점의 mapleader로 바뀌므로, lazy.lua에서 mapleader를 설정한 뒤 실행되는 이곳에 둔다.
    vim.keymap.set("n", "<leader>e", ":NvimTreeFocus<CR>", { desc = "nvim-tree: Focus" })
  end,
}
