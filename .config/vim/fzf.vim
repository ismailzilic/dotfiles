" __/\\\________/\\\___________________________        
"  _\/\\\_______\/\\\___________________________       
"   _\//\\\______/\\\___/\\\_____________________      
"    __\//\\\____/\\\___\///_____/\\\\\__/\\\\\___     
"     ___\//\\\__/\\\_____/\\\__/\\\///\\\\\///\\\_    
"      ____\//\\\/\\\_____\/\\\_\/\\\_\//\\\__\/\\\_   
"       _____\//\\\\\______\/\\\_\/\\\__\/\\\__\/\\\_  
"        ______\//\\\_______\/\\\_\/\\\__\/\\\__\/\\\_ 
"         _______\///________\///__\///___\///___\///__

" Files
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fh :History<CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>fq :clist<CR>
nnoremap <leader>f? :Helptags<CR>

" Grep current string
nnoremap <leader>fs :Rg <C-r><C-w><CR>

" Grep input string (fzf prompt)
nnoremap <leader>fg :Rg<Space>

" Grep for current file name (without extension)
nnoremap <leader>fc :execute 'Rg ' . expand('%:t:r')<CR>

" Find files in your Vim config
nnoremap <leader>fi :Files ~/.vim<CR>
