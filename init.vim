set number
set mouse=
<<<<<<< HEAD
set encoding=utf-8
set termencoding=utf-8
set fileencoding=utf-8
noremap <c-s> :w<CR>
=======
nmap <c-s> :w<CR>
noremap 9 k+
noremap 0 $
nmap <c-t> <cmd>Telescope live_grep<cr>

>>>>>>> 632b184cc8da56f9feac19f46a86a50f5cd63200
imap <c-s> <Esc>:w<CR>a
noremap <c-m> <c-w>w
noremap 9 k+
noremap 0 $
nmap <c-t> <cmd>Telescope live_grep<cr>
call plug#begin()
<<<<<<< HEAD
  Plug 'JuliaEditorSupport/julia-vim'
  Plug 'folke/tokyonight.nvim'
	Plug 'nvim-lua/plenary.nvim'
	Plug 'nvim-neo-tree/neo-tree.nvim'
	Plug 'MunifTanjim/nui.nvim'
	Plug 'nvim-lualine/lualine.nvim'
	Plug 'nvim-tree/nvim-web-devicons'
	Plug 'nvim-telescope/telescope.nvim', { 'tag': '0.1.8' }
	Plug 'Exafunction/codeium.vim', { 'branch': 'main' }
=======
  	Plug 'JuliaEditorSupport/julia-vim'
  	Plug 'folke/tokyonight.nvim'
  	Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
		Plug 'nvim-lua/plenary.nvim'
		Plug 'nvim-neo-tree/neo-tree.nvim'
		Plug 'MunifTanjim/nui.nvim'
		Plug 'nvim-telescope/telescope.nvim'
		Plug 'nvim-lualine/lualine.nvim'
		Plug 'nvim-tree/nvim-web-devicons'
>>>>>>> 632b184cc8da56f9feac19f46a86a50f5cd63200
call plug#end()

set tabstop=2
set shiftwidth=2
set clipboard=unnamedplus
colorscheme lunaperche

<<<<<<< HEAD
let g:codeium_enabled = v:false
let g:codeium_disable_bindings = 1
imap <script><silent><nowait><expr> <C-g> codeium#Accept()
imap <c-l>   <Cmd>call codeium#CycleCompletions(1)<CR>
imap <c-h>   <Cmd>call codeium#CycleCompletions(-1)<CR>
imap <c-x>   <Cmd>call codeium#Clear()<CR>

=======

" lualine setup
>>>>>>> 632b184cc8da56f9feac19f46a86a50f5cd63200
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
