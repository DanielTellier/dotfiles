return {
  -- Which key
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts_extend = { "spec" },
    opts = {
      defaults = {},
      ---@type false | "classic" | "modern" | "helix"
      preset = vim.g.which_key_preset or "helix", -- default is "classic"
      -- Custom helix layout
      win = vim.g.which_key_window or {
        width = { min = 30, max = 60 },
        height = { min = 4, max = 0.85 },
      },
      spec = {},
    },
    keys = {
      scroll_down = "<c-d>",
      scroll_up = "<c-u>",
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)
      if not vim.tbl_isempty(opts.defaults) then
        wk.register(opts.defaults)
      end
    end,
  },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      enable_check_bracket_line = false,
      ignored_next_char = "[%w%.]", -- will ignore alphanumeric and `.` symbol
    },
  },
  -- color schemes
  {
    "navarasu/onedark.nvim",
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      require("onedark").setup({
        style = "dark",
        highlights = {
          ["@comment.note"] = { fg = "$blue", fmt = "bold,italic" },
          ["@comment.warning"] = { fg = "$yellow", fmt = "bold,italic" },
          ["@comment.todo"] = { fg = "$orange", fmt = "bold,italic" },
          ["@comment.error"] = { fg = "$red", fmt = "bold,italic" },
          ["MatchParen"] = { fg = "$red", bg = "$bg1", fmt = "bold,underline" },
        },
      })
    end,
  },
  -- end color schemes
  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
      "TmuxNavigatorProcessList",
    },
    keys = {
      { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>" },
      { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>" },
      { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>" },
      { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>" },
      { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
    },
  },
  { "tpope/vim-fugitive" },
  {
    "sindrets/diffview.nvim",
    opts = {
      hooks = {
        -- Absolute line numbers only in the diff buffers (file panel excluded)
        diff_buf_win_enter = function(_, winid, _)
          vim.wo[winid].number = true
          vim.wo[winid].relativenumber = false
        end,
      },
    },
  },
  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {},
  },
  { "tpope/vim-repeat" },
  { "tpope/vim-surround" },
  { "ibhagwan/fzf-lua" },
  { 'numToStr/Comment.nvim' },
  {
    "DanielTellier/multi-tree.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
  },
}
