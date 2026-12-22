" __/\\\________/\\\___________________________        
"  _\/\\\_______\/\\\___________________________       
"   _\//\\\______/\\\___/\\\_____________________      
"    __\//\\\____/\\\___\///_____/\\\\\__/\\\\\___     
"     ___\//\\\__/\\\_____/\\\__/\\\///\\\\\///\\\_    
"      ____\//\\\/\\\_____\/\\\_\/\\\_\//\\\__\/\\\_   
"       _____\//\\\\\______\/\\\_\/\\\__\/\\\__\/\\\_  
"        ______\//\\\_______\/\\\_\/\\\__\/\\\__\/\\\_ 
"         _______\///________\///__\///___\///___\///__

" Enable diagnostics highlighting
let lspOpts = #{autoHighlightDiags: v:true}
autocmd User LspSetup call LspOptionsSet(lspOpts)
let lspServers = [
      \ #{
      \   name: 'rust-analyzer',
      \   filetype: ['rust'],
      \   path: 'rust-analyzer',
      \   args: []
      \ },
      \ #{
      \   name: 'clangd',
      \   filetype: ['c, cpp'],
      \   path: 'clangd',
      \   args: []
      \ }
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

" Set omnifunc for completion
autocmd FileType php setlocal omnifunc=lsp#complete

" Custom diagnostic sign characters
autocmd User LspSetup call LspOptionsSet(#{
    \   diagSignErrorText: '✘',
    \   diagSignWarningText: '▲',
    \   diagSignInfoText: '»',
    \   diagSignHintText: '⚑',
    \ })
