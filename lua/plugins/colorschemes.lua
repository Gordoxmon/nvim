return {
  { "ellisonleao/gruvbox.nvim" },
  { "catppuccin/nvim", name = "catppuccin" },
  { "Shatur/neovim-ayu" },

  -- browse/preview all installed colorschemes live
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>uC", function() Snacks.picker.colorschemes() end, desc = "Colorschemes" },
    },
  },
}
