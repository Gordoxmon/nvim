-- LazyVim's file finder/explorer here is snacks.picker, not telescope
-- (no picker extra enabled -> <leader>ff/<leader>e both run through Snacks)
return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          files = { hidden = true, ignored = true },
          explorer = { hidden = true, ignored = true },
          grep = { hidden = true, ignored = true },
        },
      },
    },
  },
}
