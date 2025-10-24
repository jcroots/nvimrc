" === Plugin Manager ===
"call plug#begin('~/.local/share/nvim/plugged')

" UI / Syntax
"Plug 'morhetz/gruvbox'
"Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

" File Navigation
"Plug 'preservim/nerdtree'
"Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
"Plug 'junegunn/fzf.vim'

" Autocomplete + LSP
"Plug 'neovim/nvim-lspconfig'
"Plug 'hrsh7th/nvim-cmp'
"Plug 'hrsh7th/cmp-nvim-lsp'
"Plug 'hrsh7th/cmp-buffer'
"Plug 'hrsh7th/cmp-path'

" Sessions
"Plug 'rmagatti/auto-session'

"call plug#end()

" === Basic Settings ===
syntax on
set number
set tabstop=4 shiftwidth=4 expandtab
set cursorline
set clipboard=unnamedplus
set termguicolors
set background=dark
"colorscheme gruvbox
colorscheme desert

" === Keybinds ===
"nnoremap <C-n> :NERDTreeToggle<CR>   " toggle file explorer
"nnoremap <C-p> :Files<CR>           " fuzzy file finder

" === Tab Navigation ===
nnoremap <leader>t :tabnew<CR>      " open new tab
nnoremap <leader>n :tabnext<CR>     " next tab
nnoremap <leader>p :tabprevious<CR> " previous tab

" === Auto Session ===
let g:auto_session_enabled = v:true
let g:auto_session_auto_restore_enabled = v:true

" === Autocomplete + LSP Setup ===
"lua << EOF
"local lspconfig = require('lspconfig')
"local cmp = require('cmp')
"
"cmp.setup({
"  mapping = {
"    ['<Tab>'] = cmp.mapping.select_next_item(),
"    ['<S-Tab>'] = cmp.mapping.select_prev_item(),
"    ['<CR>'] = cmp.mapping.confirm({ select = true }),
"  },
"  sources = {
"    { name = 'nvim_lsp' },
"    { name = 'buffer' },
"    { name = 'path' },
"  }
"})
"
"local servers = { 'pyright', 'ts_ls' }  -- Add more as needed
"for _, s in pairs(servers) do
"  lspconfig[s].setup {
"    capabilities = require('cmp_nvim_lsp').default_capabilities()
"  }
"end
"EOF
