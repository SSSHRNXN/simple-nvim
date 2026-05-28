set number
set relativenumber

set cursorline
set cursorcolumn

set termguicolors

set showcmd
set title

set hlsearch
set incsearch
set ignorecase
set smartcase

set clipboard+=unnamedplus

" set spell
" set spelllang=en,ru

set undofile
set undodir=~/.nvim/undo
set backupdir=~/.nvim/backup
set directory=~/.nvim/swap
set hidden
" set confirm

set mouse=a

set scrolloff=8

set wildmenu
set wildmode=longest:full,full
set completeopt=menuone,noselect
set pumheight=10

set showtabline=2

set wrap
set linebreak
set breakindent
set showbreak=!>

cnoreabbrev qqq qa!

call plug#begin()

Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

Plug 'nvim-lua/plenary.nvim'
Plug 'MunifTanjim/nui.nvim'

"plug 'https://github.com/ryanoasis/vim-devicons'
Plug 'https://github.com/vim-airline/vim-airline'
Plug 'https://github.com/WolfgangMehner/bash-support.git'
Plug 'https://github.com/folke/todo-comments.nvim.git'

Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'L3MON4D3/LuaSnip'
Plug 'neovim/nvim-lspconfig'
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-tree/nvim-web-devicons'

Plug 'bluz71/vim-moonfly-colors', { 'as': 'moonfly' }

Plug 'windwp/nvim-autopairs'
Plug 'kylechui/nvim-surround'

call plug#end()

lua << EOF
	require("nvim-autopairs").setup()
	require("nvim-surround").setup()
EOF

colorscheme moonfly

" LSP for bash && python
lua << EOF
	require("nvim-treesitter.config").setup({
		ensure_installed = { "python", "bash", "lua", "vim", "vimdoc" },
		auto_install = true,
		highlight = { enable = true, additional_vim_regex_highlighting = false },
		indent = { enable = true },
	})
EOF

lua << EOF
	require("mason").setup()
EOF

lua << EOF
	vim.lsp.enable({
		"pyright",
		"bashls",
	})
EOF

lua << EOF
	local cmp = require("cmp")
	cmp.setup({
		snippet = {
			expand = function(args) require("luasnip").lsp_expand(args.body) end,
		},
		mapping = cmp.mapping.preset.insert({
			["<Tab>"] = cmp.mapping.select_next_item(),
			["<S-Tab>"] = cmp.mapping.select_prev_item(),
			["<CR>"] = cmp.mapping.confirm({ select = true }),
		}),
		sources = {
			{ name = "nvim_lsp" },
			{ name = "buffer" },
			{ name = "path" },
		},
	})
EOF
