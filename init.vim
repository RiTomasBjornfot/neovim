set number
set mouse=
set encoding=utf-8
set fileencoding=utf-8
noremap <c-s> :w<CR>
imap <c-s> <Esc>:w<CR>a
noremap <c-m> <c-w>w
noremap 9 k+
noremap 0 $
nmap <c-t> <cmd>Telescope live_grep<cr>
call plug#begin()
  Plug 'JuliaEditorSupport/julia-vim'
  Plug 'folke/tokyonight.nvim'
	Plug 'nvim-lua/plenary.nvim'
	Plug 'nvim-neo-tree/neo-tree.nvim'
	Plug 'MunifTanjim/nui.nvim'
	Plug 'nvim-lualine/lualine.nvim'
	Plug 'nvim-tree/nvim-web-devicons'
	Plug 'nvim-telescope/telescope.nvim', { 'tag': '0.1.8' }
	Plug 'Exafunction/codeium.vim', { 'branch': 'main' }
	Plug 'rust-lang/rust.vim'
	Plug 'neoclide/coc.nvim', {'branch': 'release'}
	Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
	Plug 'simrat39/rust-tools.nvim'
	Plug 'mfussenegger/nvim-dap'
	Plug 'rcarriga/nvim-dap-ui'
	Plug 'neovim/nvim-lspconfig'

call plug#end()


" Använd <Tab> för att navigera genom förslag
inoremap <silent><expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <silent><expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<C-h>"

" Använd <CR> för att bekräfta valda förslag
inoremap <silent><expr> <CR> pumvisible() ? coc#pum#confirm() : "\<C-g>u\<CR>"

set tabstop=2
set shiftwidth=2
set clipboard=unnamedplus
colorscheme lunaperche

let g:codeium_enabled = v:false
let g:codeium_disable_bindings = 1
imap <script><silent><nowait><expr> <C-g> codeium#Accept()
imap <c-l>   <Cmd>call codeium#CycleCompletions(1)<CR>
imap <c-h>   <Cmd>call codeium#CycleCompletions(-1)<CR>
imap <c-x>   <Cmd>call codeium#Clear()<CR>

lua << END
require('lualine').setup {
  options = {
		theme = 'gruvbox_dark',
    icons_enabled = false,
    component_separators = { left = '', right = ''},
    section_separators = { left = '', right = ''},
    disabled_filetypes = {
      statusline = {},
      winbar = {},
    },
    ignore_focus = {},
    always_divide_middle = true,
    globalstatus = false,
    refresh = {
      statusline = 1000,
      tabline = 1000,
      winbar = 1000,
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


vim.api.nvim_create_autocmd("FileType", {
  pattern = "rust",
  callback = function()
		local util = require("lspconfig.util")
		vim.lsp.start({
			name = "rust_analyzer",
			cmd = { "rust-analyzer" },
			root_dir = util.root_pattern("Cargo.toml"),
			settings = {
				["rust-analyzer"] = {
					cargo = {
						allFeatures = true,
					},
				},
			},
		})
  end,
})


END

