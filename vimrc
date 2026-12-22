" #######
" Plugins
" #######

" Install `vim-plug` plugin manager
"    See https://github.com/junegunn/vim-plug/ for more info
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif
call plug#begin()

" ------
" Editor
" ------
" Sensible defaults
Plug 'tpope/vim-sensible'
" Detect tabstop and shiftwidth automatically
Plug 'tpope/vim-sleuth'
" "gc" to comment visual regions/lines
Plug 'tpope/vim-commentary'
" Helpful plugin for working with paired delimeters
Plug 'tpope/vim-surround'
" Paired actions
Plug 'tpope/vim-unimpaired'
" Make repeat work with plugins
Plug 'tpope/vim-repeat'
" Readline bindings for vim
Plug 'tpope/vim-rsi'
" Fuzzy Finder
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
" Add multiple cursors for easy editing
" Keymaps
" Ctrl-a - Select words
" Ctrl-up/down - Create cursors vertically
" Shift-Arrow - Select one character
" n/N - Next/previous occurence
" [/] - Next/previous cursor
" q - Skip over
" Q - remove current
Plug 'mg979/vim-visual-multi', {'branch': 'master'}
" Undotree
Plug 'mbbill/undotree'
" Expand region
" + - Expand
" _ - Shrink
Plug 'terryma/vim-expand-region'
" Move region
" S-h - Move left
" S-j - Move down
" S-k - Move up
" S-l - Move right
Plug 'matze/vim-move'
" Easy jumping to different locations on screen
Plug 'justinmk/vim-sneak'
Plug 'easymotion/vim-easymotion'
" Better yank/paste
Plug 'svermeulen/vim-yoink'
" Highlight on yank
Plug 'machakann/vim-highlightedyank'
" Highlight trailing whitespace
Plug 'ntpeters/vim-better-whitespace'
" Autopair
Plug 'tmsvg/pear-tree'

" -----
" Files
" -----
" File tree
Plug 'preservim/nerdtree'
" File Explorer
Plug 'Ashik80/VimExplorer'

" --
" UI
" --
" Useful plugin to show you pending keybinds.
Plug 'liuchengxu/vim-which-key'
" Colorscheme
Plug 'catppuccin/vim', { 'as': 'catppuccin' }
Plug 'chriskempson/base16-vim'
" Set airline as statusline
Plug 'vim-airline/vim-airline'
" For writing
Plug 'junegunn/goyo.vim'
Plug 'junegunn/limelight.vim'
" Start screen
Plug 'mhinz/vim-startify'
" Preview Markdown
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npx --yes yarn install' }

" ---------
" Languages
" ---------
" " Enable LSP
Plug 'prabirshrestha/vim-lsp' " Client
Plug 'prabirshrestha/asyncomplete.vim' " Completion
Plug 'prabirshrestha/asyncomplete-lsp.vim' " Connects LSP to completion
Plug 'prabirshrestha/asyncomplete-file.vim' " Completions for filenames
Plug 'prabirshrestha/asyncomplete-buffer.vim' " Completions for filenames
Plug 'Shougo/neco-vim' " For vimscript completion
Plug 'prabirshrestha/asyncomplete-necovim.vim' " Hooks neco-vim into asyncomplete

" Snippets
Plug 'hrsh7th/vim-vsnip'
Plug 'hrsh7th/vim-vsnip-integ'
Plug 'rafamadriz/friendly-snippets'

" Hare
Plug 'https://git.sr.ht/~sircmpwn/hare.vim'
" Testing
Plug 'vim-test/vim-test'
" Debugging
Plug 'puremourning/vimspector'
" Typst
Plug 'kaarmu/typst.vim'

" --------
" Terminal
" --------
" Navigate Tmux
Plug 'christoomey/vim-tmux-navigator'
" Paste text from buffer into another target (shell/python/etc.)
Plug 'jpalardy/vim-slime'
" Floating terminal
Plug 'voldikss/vim-floaterm'

" ----
" Tags
" ----
Plug 'ludovicchabant/vim-gutentags'
Plug 'preservim/tagbar'

" ----
"  Git
" ----
" Adds git related signs to the gutter
Plug 'airblade/vim-gitgutter'
" Improved git integration
Plug 'tpope/vim-fugitive'
" Commit viewer
Plug 'junegunn/gv.vim'

call plug#end()
