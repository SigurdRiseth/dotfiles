" Vim Language Server Protocol (LSP) file

" Enable diagnostics highlighting
let lspOpts = #{autoHighlightDiags: v:true}
autocmd User LspSetup call LspOptionsSet(lspOpts)
let lspServers = [
    \ #{
    \   name: 'basedpyright',
    \   filetype: ['python'],
    \   path: 'basedpyright-langserver',
    \   args: ['--stdio']
    \ },
    \ #{
    \   name: 'ruff',
    \   filetype: ['python'],
    \   path: 'ruff',
    \   args: ['server']
    \  }
    \ ]

autocmd User LspSetup call LspAddServer(lspServers)

" Key mappings
nnoremap gd :LspGotoDefinition<CR>
nnoremap gr :LspShowReferences<CR>
nnoremap K  :LspHover<CR>
nnoremap gl :LspDiag current<CR>
nnoremap <leader>nd :LspDiag next \| LspDiag current<CR>
nnoremap <leader>pd :LspDiag prev \| LspDiag current<CR>
inoremap <silent> <C-Space> <C-x><C-o>

nnoremap <leader>lf :LspFormat<CR>
nnoremap <leader>ca :LspCodeAction<CR>
nnoremap <leader>rn :LspRename<CR>

" Set omnifunc for completion
autocmd FileType python setlocal omnifunc=lsp#complete

" Custom diagnostic sign characters
autocmd User LspSetup call LspOptionsSet(#{
    \   diagSignErrorText: '✘',
    \   diagSignWarningText: '▲',
    \   diagSignInfoText: '»',
    \   diagSignHintText: '⚑',
    \ })

autocmd BufWritePre *.py LspFormat

