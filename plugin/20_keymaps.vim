" Set highlight on search, but clear on pressing <Esc> in normal mode
set hlsearch
nnoremap <Esc> :nohlsearch<CR>

" Exit terminal mode in the builtin terminal
tnoremap <Esc><Esc> <C-\><C-n>

" Remap for dealing with word wrap
nnoremap <expr> <silent> k v:count == 0 ? 'gk' : 'k'
nnoremap <expr> <silent> j v:count == 0 ? 'gj' : 'j'

" Keybinds to make split navigation easier.
"  Use CTRL+<hjkl> to switch between windows
nnoremap <C-h> <C-w><C-h>
nnoremap <C-l> <C-w><C-l>
nnoremap <C-j> <C-w><C-j>
nnoremap <C-k> <C-w><C-k>

" Sneak/EasyMotion Keybinds
map f <Plug>Sneak_f
map F <Plug>Sneak_F
map t <Plug>Sneak_t
map T <Plug>Sneak_T

let g:EasyMotion_do_mapping = 0
let g:EasyMotion_smartcase = 1
nmap s <Plug>(easymotion-overwin-w)
map <Leader>j <Plug>(easymotion-j)
map <Leader>k <Plug>(easymotion-k)

" Vim visual multi
let g:VM_maps = {}
let g:VM_maps['Find Under']         = '<C-a>'
let g:VM_maps['Find Subword Under'] = '<C-a>'

" NERDTree
nnoremap <C-t> :NERDTree<CR>

" Tab navigation
nnoremap <S-h> :bprev<CR>
nnoremap <S-l> :bnext<CR>

" File Explorer
nnoremap - :VimExplorer<CR>

" Lsp Keybinds
" These keybindings are default in Neovim
nnoremap [d :LspPreviousDiagnostic<CR>
nnoremap ]d :LspNextDiagnostic<CR>
" See `:help K` for why this keymap
nnoremap K  <cmd>LspHover<cr>
nnoremap grn :LspRename<CR>
nnoremap gra :LspCodeAction<CR>
nnoremap grr :LspPeekReferences<CR>
nnoremap gri :LspImplementation<CR>
nnoremap gO :LspDocumentSymbol<CR>
" Other useful functions
nnoremap grd :LspDefinition<CR>
" In C, this would take you to the header file
nnoremap grD :LspDeclaration<CR>
nnoremap grt :LspTypeDefinition<CR>
nnoremap gW <plug>(lsp-workspace-symbol-search)

" Keymap for pinning main with tinymist
function! TinymistPinMain()
  echo expand('%:p')
  call lsp#send_request('tinymist', {
        \ 'method': 'workspace/executeCommand',
        \ 'params': {
        \   'command': 'tinymist.pinMain',
        \   'arguments': [expand('%:p')],
        \  }
        \})
endfunction
function! TinymistUnpinMain()
  call lsp#send_request('tinymist', {
        \ 'method': 'workspace/executeCommand',
        \ 'params': {
        \   'command': 'tinymist.pinMain',
        \   'arguments': [v:null],
        \  }
        \})
endfunction

" ################
" ### Snippets ###
" ################
" Expand
imap <expr> <C-j>   vsnip#expandable()  ? '<Plug>(vsnip-expand)'         : '<C-j>'
smap <expr> <C-j>   vsnip#expandable()  ? '<Plug>(vsnip-expand)'         : '<C-j>'

" Expand or jump
imap <expr> <C-l>   vsnip#available(1)  ? '<Plug>(vsnip-expand-or-jump)' : '<C-l>'
smap <expr> <C-l>   vsnip#available(1)  ? '<Plug>(vsnip-expand-or-jump)' : '<C-l>'

" Jump forward or backward
imap <expr> <Tab>   vsnip#jumpable(1)   ? '<Plug>(vsnip-jump-next)'      : '<Tab>'
smap <expr> <Tab>   vsnip#jumpable(1)   ? '<Plug>(vsnip-jump-next)'      : '<Tab>'
imap <expr> <S-Tab> vsnip#jumpable(-1)  ? '<Plug>(vsnip-jump-prev)'      : '<S-Tab>'
smap <expr> <S-Tab> vsnip#jumpable(-1)  ? '<Plug>(vsnip-jump-prev)'      : '<S-Tab>'

" GitGutter Keybinds
let g:gitgutter_map_keys = 0
nmap ]h <Plug>(GitGutterNextHunk)
nmap [h <Plug>(GitGutterPrevHunk)

" Debug Keybinds
xmap <leader>di <Plug>VimspectorBalloonEval

" Running the debugger
nnoremap <down> <Plug>VimspectorStepOver
nnoremap <right> <Plug>VimspectorStepInto
nnoremap <up> <Plug>VimspectorStepOut

" Yoinky (Improved Yank/Paste)
nmap <C-p> <plug>(YoinkPostPasteSwapBack)
nmap <C-n> <plug>(YoinkPostPasteSwapForward)

nmap p <plug>(YoinkPaste_p)
nmap P <plug>(YoinkPaste_P)

" Also replace the default gp with yoink paste so we can toggle paste in this case too
nmap gp <plug>(YoinkPaste_gp)
nmap gP <plug>(YoinkPaste_gP)

" Toggle whether paste is formatted
nmap <c-=> <plug>(YoinkPostPasteToggleFormat)

" Preserve position on yanking
nmap y <plug>(YoinkYankPreserveCursorPosition)
xmap y <plug>(YoinkYankPreserveCursorPosition)

" Configure completion (Using asyncomplete)
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <cr>    pumvisible() ? asyncomplete#close_popup() : "\<cr>"

" Allow repeated indent/unindent
vnoremap > >gv
vnoremap < <gv

" Configure vim-which-key
let g:which_key_fallback_to_native_key=1
call which_key#register('<Space>', "g:which_key_map")
nnoremap <silent> <leader>      :<c-u>WhichKey '<Space>'<CR>
nnoremap <silent> <localleader> :<c-u>WhichKey  '<Space>'<CR>
nnoremap <silent> g :<c-u>WhichKey  'g'<CR>
nnoremap <silent> ] :<c-u>WhichKey  ']'<CR>
nnoremap <silent> [ :<c-u>WhichKey  '['<CR>

" Document Prefixes
let g:which_key_map =  {}
let g:which_key_map.b = {
      \ 'name' : '+[B]uffer',
      \ 'd': ['bd', '[D]elete'],
      \ 'b': 'Previous [B]uffer',
      \ 's': ['Buffer', '[S]earch'],
      \}
" Above doesn't work for this keymap for ~some~ reason
nnoremap <leader>bb :b#<CR>
let g:which_key_map.d = {
      \'name' : '+[D]ebug',
      \ 'b': ['<Plug>VimspectorToggleBreakpoint','Toggle [B]reakpoint'],
      \ 'c': ['<Plug>VimspectorContinue','[C]ontinue/Start'],
      \ 'q': ['<Plug>VimspectorStop','[Q]uit'],
      \ 'r': ['<Plug>VimspectorRestart','[R]estart'],
      \ 'B': ['<Plug>VimspectorBreakpoints','Show [B]reakpoints'],
      \ 'f': ['<Plug>VimspectorAddFunctionBreakpoint','[F]unction Breakpoint'],
      \ 'C': ['<Plug>VimspectorRunToCursor','Run to [C]ursor'],
      \ 'n': ['<Plug>VimspectorJumpToNextBreakpoint','[N]ext Breakpoint'],
      \ 'p': ['<Plug>VimspectorJumpToPreviousBreakpoint','[P]revious Breakpoint'],
      \ 'i': ['<Plug>VimspectorBalloonEval','[I]nspect Value'],
      \}
let g:which_key_map.f = {
      \'name': '+[F]ile',
      \ 't': ['NERDTree', '[T]ree'],
      \ 's': ['update', '[S]ave'],
      \ 'd': ['VimExplorer', '[D]irectory'],
      \}
let g:which_key_map.g = {
      \'name' : '+[G]it',
      \ 'g': [':Git','[G]it (fugitive)'],
      \ 'b': [':Git blame','[B]lame'],
      \ 'd': [':Git difftool','[D]iff'],
      \ 'm': [':Git mergetool','[M]erge'],
      \ 'a': [':Gwrite','[A]dd'],
      \ 'T': [':GitGutterToggle','[T]oggle Gutter'],
      \ 's': [':GitGutterStageHunk','[S]tage hunk'],
      \ 'u': [':GitGutterUndoHunk','[U]ndo hunk'],
      \ 'p': [':GitGutterPreviewHunk','[P]review'],
      \}
let g:which_key_map['l'] = {
      \ 'name': '+[L]anguage',
      \ 'a': ['LspCodeAction','[A]ction'],
      \ 'd': ['LspPeekDefinition','[D]efinition'],
      \ 'D': ['LspDeclaration','[D]eclaration'],
      \ 'f': ['LspDocumentFormat','[F]ormat'],
      \ 'F': ['LspDocumentRangeFormat','[F]ormat Range'],
      \ 'i': ['LspPeekImplementation', '[I]mplementation'],
      \ 'l': ['LspStatus', '[L]SP Status'],
      \ 'p': [':MarkdownPreview','Markdown [P]review'],
      \ 'P': [':call TinymistPinMain()', 'Tinymist [P]in Main'],
      \ 'U': [':call TinymistUnpinMain()', 'Tinymist [U]npin Main'],
      \ 'r': ['LspRename','[R]ename'],
      \ 'R': ['LspReferences','[R]eferences'],
      \ 's': ['LspDocumentSymbol','[S]ymbol'],
      \}
let g:which_key_map.m = [":make", '[M]ake']
let g:which_key_map.o = {
      \'name' : '+[O]ther',
      \'w' : ['Goyo', '[W]riting'],
      \'s' : ['StripWhitespace', '[S]trip Whitespace'],
      \}
let g:which_key_map.p = { 'name' : '+[P]aste' }
let g:which_key_map.q =[':copen', 'Open [Q]uickfix']
let g:which_key_map['s'] = {
      \ 'name' : '+[S]earch',
      \ 'b':['Buffers', '[B]uffers'],
      \ 'f':['Files', '[F]iles'],
      \ 'g':['Rg', '[G]rep'],
      \ 'h':['Helptags', '[H]elp'],
      \ 'k':['Maps', '[K]eymaps'],
      \ 't':['Tags', '[T]ags'],
      \ '.':['History', 'Recent Files'],
      \ '/': ['BLines', 'Current File'],
      \}
let g:which_key_map.t = {
      \'name' : '+[T]est/[T]ags' ,
      \ 'b': ['TagbarToggle', 'Tag [B]ar'],
      \ 't': ['TestNearest', '[T]est Nearest'],
      \ 'f': ['TestFile', 'Test [F]ile'],
      \ 'a': ['TestSuite', 'Test [A]ll'],
      \ 'l': ['TestLast', 'Test [L]ast'],
      \ 'g': ['TestVisit', '[G]oto Last Test'],
      \}
let g:which_key_map.T = {
      \'name' : '+[T]erminal',
      \ 'N': ['FloatermNew', '[N]ew'],
      \ 'T': ['FloatermToggle', '[T]oggle'],
      \ 'n': ['FloatermNext', '[N]ext'],
      \ 'p': ['FloatermPrev', '[P]revious'],
      \}
let g:which_key_map.u = ['UndotreeToggle', '[U]ndo-Tree']
let g:which_key_map['w'] = {
      \ 'name' : '+[W]indows' ,
      \ 'w' : ['<C-W>w'     , 'other-window']          ,
      \ 'd' : ['<C-W>c'     , 'delete-window']         ,
      \ '-' : ['<C-W>s'     , 'split-window-below']    ,
      \ '|' : ['<C-W>v'     , 'split-window-right']    ,
      \ '2' : ['<C-W>v'     , 'layout-double-columns'] ,
      \ 'h' : ['<C-W>h'     , 'window-left']           ,
      \ 'j' : ['<C-W>j'     , 'window-below']          ,
      \ 'l' : ['<C-W>l'     , 'window-right']          ,
      \ 'k' : ['<C-W>k'     , 'window-up']             ,
      \ 'H' : ['<C-W>5<'    , 'expand-window-left']    ,
      \ 'J' : [':resize +5'  , 'expand-window-below']   ,
      \ 'L' : ['<C-W>5>'    , 'expand-window-right']   ,
      \ 'K' : [':resize -5'  , 'expand-window-up']      ,
      \ '=' : ['<C-W>='     , 'balance-window']        ,
      \ 's' : ['<C-W>s'     , 'split-window-below']    ,
      \ 'v' : ['<C-W>v'     , 'split-window-below']    ,
      \ '?' : ['Windows'    , 'fzf-window']            ,
      \ }

