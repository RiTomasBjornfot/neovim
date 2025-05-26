set number
set mouse=
nmap <c-s> :w<CR>
noremap 9 k+
noremap 0 $
nmap <c-t> <cmd>Telescope live_grep<cr>

imap <c-s> <Esc>:w<CR>a
call plug#begin()
  	Plug 'JuliaEditorSupport/julia-vim'
  	Plug 'folke/tokyonight.nvim'
  	Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
		Plug 'nvim-lua/plenary.nvim'
		Plug 'nvim-neo-tree/neo-tree.nvim'
		Plug 'MunifTanjim/nui.nvim'
		Plug 'nvim-telescope/telescope.nvim'
		Plug 'nvim-lualine/lualine.nvim'
		Plug 'nvim-tree/nvim-web-devicons'
call plug#end()

set tabstop=2
set shiftwidth=2
set clipboard=unnamedplus
colorscheme lunaperche


" lualine setup
lua << END
require('lualine').setup {
  options = {
    icons_enabled = true,
    theme = 'auto',
    component_separators = { left = '', right = ''},
    section_separators = { left = '', right = ''},
    disabled_filetypes = {
      statusline = {},
      winbar = {},
    },
    ignore_focus = {},
    always_divide_middle = true,
    always_show_tabline = true,
    globalstatus = false,
    refresh = {
      statusline = 100,
      tabline = 100,
      winbar = 100,
    }
  },
  sections = {
    lualine_a = {'mode'},
    lualine_b = {'branch', 'diff', 'diagnostics'},
    lualine_c = {'filename'},
    lualine_x = {'encoding', 'fileformat', 'filetype'},
    lualine_y = {'progress'},
    lualine_z = {'location'}
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = {'filename'},
    lualine_x = {'location'},
    lualine_y = {},
    lualine_z = {}
  },
  tabline = {},
  winbar = {},
  inactive_winbar = {},
  extensions = {}
}
