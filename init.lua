-- Set leader keys early
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Line numbers
vim.opt.number = true

-- Use system clipboard for yanks/pastes
vim.opt.clipboard = "unnamedplus"

-- Search feedback: highlight, incremental, and show match counts
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.shortmess:remove("S")

-- Bootstrap lazy.nvim if it is not already installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Save with Ctrl-S in normal/insert/visual modes
vim.keymap.set({ "n", "i", "v" }, "<C-s>", "<cmd>w<CR>", { silent = true, desc = "Save file" })

require("lazy").setup({
  -- Treesitter for better syntax highlighting (no LSP)
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "python",
          "julia",
          "rust",
          "lua",
          "vim",
          "vimdoc",
          "query",
        },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },

  -- Color schemes (Tokyonight set as default; others available)
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("tokyonight")
    end,
  },
  { "ellisonleao/gruvbox.nvim", priority = 999 },
  { "catppuccin/nvim", name = "catppuccin", priority = 999 },

  -- Julia syntax/ftplugin
  "JuliaEditorSupport/julia-vim",

  -- NerdTree file explorer
  {
    "preservim/nerdtree",
    config = function()
      vim.g.NERDTreeQuitOnOpen = 1
      vim.keymap.set("n", "<leader>e", ":NERDTreeToggle<CR>", { silent = true, desc = "Toggle NerdTree" })
    end,
  },

  -- Telescope fuzzy finder
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({})
      pcall(telescope.load_extension, "fzf")
      local map = vim.keymap.set
      map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
      map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep" })
      map("n", "<leader>t", "<cmd>Telescope live_grep<CR>", { desc = "Live grep" })
      map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Buffers" })
      map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Help tags" })
    end,
  },

  -- Statusline with icons (icons are optional)
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          icons_enabled = false,
          section_separators = "",
          component_separators = "",
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch" },
          lualine_c = { { "filename", path = 1 } },
          lualine_x = {},
          lualine_y = {},
          lualine_z = {
            function()
              return vim.fn.fnamemodify(vim.fn.getcwd(), ":~")
            end,
          },
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = { { "filename", path = 1 } },
          lualine_x = {},
          lualine_y = {},
          lualine_z = {},
        },
      })
    end,
  },
}, {
  ui = { border = "rounded" },
})

-- Native Rust LSP (rust-analyzer) without completion plugin
local function rust_attach(_, bufnr)
  local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
  end
  map("n", "K", vim.lsp.buf.hover, "Hover")
  map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
  map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
  map("n", "gd", vim.lsp.buf.definition, "Go to definition")
  map("n", "gr", vim.lsp.buf.references, "References")
  map("n", "gI", vim.lsp.buf.implementation, "Go to implementation")
  map("n", "<leader>f", function()
    vim.lsp.buf.format({ async = true })
  end, "Format")
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "rust",
  callback = function(ev)
    if #vim.lsp.get_clients({ bufnr = ev.buf, name = "rust-analyzer" }) > 0 then
      return
    end
    local root = vim.fs.find({ "Cargo.toml", "rust-project.json", ".git" }, { path = vim.api.nvim_buf_get_name(ev.buf), upward = true })[1]
    if not root then
      return
    end
    root = vim.fs.dirname(root)
    vim.lsp.start({
      name = "rust-analyzer",
      cmd = { "rust-analyzer" },
      root_dir = root,
      on_attach = rust_attach,
      settings = {
        ["rust-analyzer"] = {
          completion = {
            autoself = false,
            autoimport = { enable = false },
          },
        },
      },
    })
  end,
})
