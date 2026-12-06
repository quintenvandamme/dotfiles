return {
  {
    "uloco/bluloco.nvim",
    lazy = false,
    priority = 1000,
    dependencies = { "rktjmp/lush.nvim" },

    config = function()
      require("bluloco").setup({
        style = "light", -- "auto", "dark", or "light"
        transparent = true,
        italics = false,
        terminal = vim.fn.has("gui_running") == 1,
        guicursor = true,
        float_window = "default", -- "default" or "transparent"
      })

      vim.opt.termguicolors = true
      vim.cmd.colorscheme("bluloco")
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
	"nvim-tree/nvim-web-devicons",
    },
    opts = {
	theme = "onelight",
    }
  },
}
