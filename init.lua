local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- color scheme
  { "folke/tokyonight.nvim", config = function() vim.cmd("colorscheme tokyonight") end },

  -- fuzzy finder
  { "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" } },

  -- syntax highlighting
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

  -- file tree
  { "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },  -- file type icons
  config = function()
    require("nvim-tree").setup({
      view = { width = 30 },
      renderer = { group_empty = true },
      filters = { dotfiles = false },  -- set true to hide dotfiles
    })
  end
  },

  -- statusline
  { "nvim-lualine/lualine.nvim" },
}, {
  performance = {
    cache = { enabled = false },
  },
})


vim.g.mapleader = " "              -- spacebar as leader key (for custom shortcuts)

local opt = vim.opt

-- Line numbers
opt.number = true                  -- absolute line numbers
opt.relativenumber = true          -- relative numbers (jump with 5j, 3k, etc.)

-- Indentation
opt.tabstop = 4                    -- a tab = 4 spaces visually
opt.shiftwidth = 4                 -- auto-indent uses 4 spaces
opt.expandtab = true               -- convert tabs to spaces
opt.smartindent = true             -- smart auto-indent on new lines

-- Search
opt.ignorecase = true              -- case-insensitive search...
opt.smartcase = true               -- ...unless you type a capital letter
opt.hlsearch = true                -- highlight all matches
opt.incsearch = true               -- highlight as you type

-- UI
opt.wrap = false                   -- don't wrap long lines
opt.cursorline = true              -- highlight current line
opt.scrolloff = 8                  -- keep 8 lines visible above/below cursor
opt.signcolumn = "yes"             -- always show gutter (avoids text shifting)
opt.termguicolors = true           -- enable 24-bit color

-- Behavior
opt.clipboard = "unnamedplus"      -- use system clipboard for yank/paste
opt.undofile = true                -- persistent undo across sessions
opt.swapfile = false               -- disable swap files
opt.updatetime = 250               -- faster response (default 4000ms)

local map = vim.keymap.set

map("n", "<leader>w", ":w<CR>")           -- space+w to save
map("n", "<leader>q", ":q<CR>")           -- space+q to quit
map("n", "<Esc>", ":nohlsearch<CR>")      -- Esc clears search highlight

-- Window navigation (Ctrl + h/j/k/l)
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

map("n", "<leader>e", ":NvimTreeToggle<CR>")  -- space+e opens/closes tree
map("n", "<leader>ff", function()
  require("telescope.builtin").find_files({ hidden = true })
end, { desc = "Find files" })
map("n", "<leader>fg", function()
  require("telescope.builtin").live_grep()
end, { desc = "Find text" })
