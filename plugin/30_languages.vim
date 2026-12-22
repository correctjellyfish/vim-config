
" #############
" ### Tags ####
" #############
" Tag generation
" Use vcs to list files to generate tags for
let g:gutentags_file_list_command = {
            \ 'markers': {
            \ '.git': 'git ls-files',
            \ '.hg': 'hg files',
            \ },
            \ }
let g:gutentags_ctags_exclude = ['.venv', '.pixi', '.tox']

" ############
" ### LSP ####
" ############
" Configuration
let g:lsp_diagnostics_enabled = 1 " Enable diagnostics to be shown
let g:lsp_diagnostics_virtual_text_enabled = 1 " Enable virtual text diagnostics
let g:lsp_diagnostics_virtual_text_insert_mode_enabled = 1 " Enable virtual text diagnostics in insert mode
let g:lsp_diagnostics_virtual_text_align = "after" " Show diagnostic after end of text on line
let g:lsp_diagnostics_virtual_text_wrap = "truncate" " Don't try to wrap to nextline
let g:lsp_diagnostics_virtual_text_tidy = 1 " Show only most important diagnostic

" Performance settings
let g:lsp_use_native_client = 1
let g:lsp_semantic_enabled = 1

" Server defitions
" C/C++
if executable('clangd')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'clangd',
                \ 'cmd': {server_info->['clangd', '-background-index']},
                \ 'whitelist': ['c', 'cpp', 'objc', 'objcpp'],
                \ })
endif

" Go
if executable('gopls')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'gopls',
                \ 'cmd': {server_info->['gopls', '-remote=auto']},
                \ 'allowlist': ['go', 'gomod', 'gohtmltmpl', 'gotexttmpl'],
                \ })
    autocmd BufWritePre *.go
                \ call execute('LspDocumentFormatSync') |
                \ call execute('LspCodeActionSync source.organizeImports')
endif

" Hare
if executable('ctags-lsp')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'ctags_lsp',
                \ 'cmd': {server_info->['ctags-lsp']},
                \ 'allowlist': ['hare'],
                \ })
endif

" Markdown
if executable('marksman')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'marksman',
                \ 'cmd': {server_info->['marksman', 'server']},
                \ 'allowlist': ['markdown'],
                \ })
endif


" Python
let s:python_root_markers = ['.venv/', 'pyproject.toml', 'pixi.toml', '.git/']
if executable('ty')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'ty',
                \ 'cmd': {server_info->['ty', 'server']},
                \ 'root_uri':{server_info->lsp#utils#path_to_uri(
                \ lsp#utils#find_nearest_parent_file_directory(
                \   lsp#utils#get_buffer_path(),
                \   s:python_root_markers
                \ ))},
                \ 'allowlist': ['python'],
                \ })
endif

if executable('ruff')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'ruff',
                \ 'cmd': {server_info->['ruff', 'server']},
                \ 'root_uri':{server_info->lsp#utils#path_to_uri(
                \ lsp#utils#find_nearest_parent_file_directory(
                \   lsp#utils#get_buffer_path(),
                \   s:python_root_markers
                \ ))},
                \ 'allowlist': ['python'],
                \ })
endif

" Rust
if executable('rust-analyzer')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'rust-analyzer',
                \ 'cmd': {server_info->['rust-analyzer']},
                \ 'allowlist': ['rust'],
                \ })
endif

" Typst
if executable('harper-ls')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'harper',
                \ 'cmd': {server_info->['harper-ls', '--stdio']},
                \ 'allowlist': ['typst', 'markdown']
                \ })
endif
if executable('tinymist')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'tinymist',
                \ 'cmd': {server_info->['tinymist']},
                \ 'allowlist': ['typst']
                \ })
endif

" Zig
if executable('zls')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'zig-language-server',
                \ 'cmd': {server_info->['zls']},
                \ 'root_uri':{server_info->lsp#utils#path_to_uri(
                \ lsp#utils#find_nearest_parent_file_directory(
                \   lsp#utils#get_buffer_path(),
                \   ['build.zig', '.git/']
                \ ))},
                \ 'allowlist': ['zig'],
                \ })
endif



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
