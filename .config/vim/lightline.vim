" __/\\\________/\\\___________________________        
"  _\/\\\_______\/\\\___________________________       
"   _\//\\\______/\\\___/\\\_____________________      
"    __\//\\\____/\\\___\///_____/\\\\\__/\\\\\___     
"     ___\//\\\__/\\\_____/\\\__/\\\///\\\\\///\\\_    
"      ____\//\\\/\\\_____\/\\\_\/\\\_\//\\\__\/\\\_   
"       _____\//\\\\\______\/\\\_\/\\\__\/\\\__\/\\\_  
"        ______\//\\\_______\/\\\_\/\\\__\/\\\__\/\\\_ 
"         _______\///________\///__\///___\///___\///__

set laststatus=2
let g:lightline = {
      \ 'colorscheme' : 'tokyonight',
      \ 'active': {
      \   'left': [ [ 'mode', 'paste' ],
      \             [ 'gitbranch', 'readonly', 'filename', 'modified' ] ],
      \   'right': [ [ 'lineinfo' ], [ 'fileformat', 'fileencoding', 'filetype' ] ]
      \ },
      \ 'component_function': {
      \   'gitbranch': 'FugitiveHead',
      \   'filename': 'LightlineFilename'
      \ }
      \ }

function! LightlineFilename()
  return expand('%:t') !=# '' ? expand('%:t') : '[No Name]'
endfunction
