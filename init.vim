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
	Plug 'nvim-lua/plenary.nvim'
	Plug 'nvim-neo-tree/neo-tree.nvim'
	Plug 'MunifTanjim/nui.nvim'
	Plug 'nvim-telescope/telescope.nvim', { 'tag': '0.1.8' }
	Plug 'nvim-lualine/lualine.nvim'
	Plug 'nvim-tree/nvim-web-devicons'
	Plug 'neovim/nvim-lspconfig'
	" === Autocompletion: nvim-cmp & dependencies ===
	Plug 'hrsh7th/nvim-cmp'                " Completion engine
	Plug 'hrsh7th/cmp-nvim-lsp'            " LSP source
	Plug 'hrsh7th/cmp-buffer'              " Buffer completions
	Plug 'hrsh7th/cmp-path'                " Path completions
	Plug 'hrsh7th/cmp-cmdline'             " Cmdline completions
	Plug 'L3MON4D3/LuaSnip'                " Snippet engine (krävs av cmp)
	Plug 'saadparwaiz1/cmp_luasnip'        " Snippets source for cmp

call plug#end()
set tabstop=2
set shiftwidth=2
set clipboard=unnamedplus
colorscheme lunaperche

" LSP setup
lua << EOF
require('lspconfig').julials.setup{
  on_attach = function(client, bufnr)
    -- valfria keybinds här
  end,
  cmd = { "julia", "--startup-file=no", "--history-file=no", "-e",
    [[
      using LanguageServer; using SymbolServer;
      depot_path = get(ENV, "JULIA_DEPOT_PATH", "")
      project_path = dirname(something(Base.current_project(pwd()), Base.load_path_expand(LOAD_PATH[2])))
      server = LanguageServer.LanguageServerInstance(stdin, stdout, project_path, depot_path, "");
      server.runlinter = true;
      run(server);
    ]]
  },
  filetypes = { "julia" },
}
EOF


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
END

" autocompletion
lua << EOF
local cmp = require'cmp'
local luasnip = require'luasnip'

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body) -- För snippet expansion
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }), -- enter för att välja
    ['<Tab>'] = cmp.mapping.select_next_item(),
    ['<S-Tab>'] = cmp.mapping.select_prev_item(),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
  })
})
EOF

" Koppla ihop nvim-cmp med Julia LSP
lua << EOF
local capabilities = require('cmp_nvim_lsp').default_capabilities()

require('lspconfig').julials.setup({
  capabilities = capabilities,
})
EOF


