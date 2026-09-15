local statefile = vim.fn.stdpath("state") .. "/colorscheme"

local function save_colorscheme(name)
  vim.fn.writefile({ name }, statefile)
end

local function load_colorscheme()
  if vim.fn.filereadable(statefile) == 1 then
    return vim.fn.readfile(statefile)[1]
  end
end

return {
  { "ellisonleao/gruvbox.nvim" },
  { "catppuccin/nvim", name = "catppuccin" },
  { "Shatur/neovim-ayu" },

  -- persist whatever colorscheme is active on startup
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = load_colorscheme() or "tokyonight",
    },
  },

  -- browse/preview all installed colorschemes live, save pick for next session
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>uC",
        function()
          Snacks.picker.colorschemes({
            confirm = function(picker, item)
              picker:close()
              if item then
                picker.preview.state.colorscheme = nil
                vim.schedule(function()
                  vim.cmd("colorscheme " .. item.text)
                  save_colorscheme(item.text)
                end)
              end
            end,
          })
        end,
        desc = "Colorschemes",
      },
    },
  },
}
