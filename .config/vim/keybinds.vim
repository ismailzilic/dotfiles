" __/\\\________/\\\___________________________        
"  _\/\\\_______\/\\\___________________________       
"   _\//\\\______/\\\___/\\\_____________________      
"    __\//\\\____/\\\___\///_____/\\\\\__/\\\\\___     
"     ___\//\\\__/\\\_____/\\\__/\\\///\\\\\///\\\_    
"      ____\//\\\/\\\_____\/\\\_\/\\\_\//\\\__\/\\\_   
"       _____\//\\\\\______\/\\\_\/\\\__\/\\\__\/\\\_  
"        ______\//\\\_______\/\\\_\/\\\__\/\\\__\/\\\_ 
"         _______\///________\///__\///___\///___\///__

let mapleader = " "

" Open netrw with <leader>cd
nnoremap <leader>cd :Ex<CR>

" Move selected lines up/down (like Alt-Up/Down)
vnoremap K :m '<-2<CR>gv=gv
vnoremap J :m '>+1<CR>gv=gv

" Join lines with cursor preserved
nnoremap J mzJ`z

" Scroll half-page and center cursor
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

" Center on next/previous search result
nnoremap n nzzzv
nnoremap N Nzzzv

" Paste without overwriting clipboard
xnoremap <leader>p "_dP
nnoremap <leader>d "_d
vnoremap <leader>d "_d

" Make <C-c> behave like <Esc> in insert mode
inoremap <C-c> <Esc>

" Navigate quickfix list using Ctrl-j/k
nnoremap <C-j> :lnext<CR>
nnoremap <C-k> :lprev<CR>
nnoremap <leader>cl :lclose<CR>

" Disable Ex mode (accidental Q)
nnoremap Q <nop>

" Location list navigation
nnoremap <leader>k :lnext<CR>zz
nnoremap <leader>j :lprev<CR>zz

" Doge doc generator
nnoremap <leader>dg :DogeGenerate<CR>

" Substitute word under cursor on line
nnoremap <leader>s :s/\<<C-r><C-w>\>//gI<Left><Left><Left>

" Yank to system clipboard
nmap <leader>y <Plug>OSCYankOperator
vmap <leader>y <Plug>OSCYankVisual

" Make current file executable
nnoremap <leader>x :!chmod +x %<CR>

