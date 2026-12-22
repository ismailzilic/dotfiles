" __/\\\________/\\\___________________________        
"  _\/\\\_______\/\\\___________________________       
"   _\//\\\______/\\\___/\\\_____________________      
"    __\//\\\____/\\\___\///_____/\\\\\__/\\\\\___     
"     ___\//\\\__/\\\_____/\\\__/\\\///\\\\\///\\\_    
"      ____\//\\\/\\\_____\/\\\_\/\\\_\//\\\__\/\\\_   
"       _____\//\\\\\______\/\\\_\/\\\__\/\\\__\/\\\_  
"        ______\//\\\_______\/\\\_\/\\\__\/\\\__\/\\\_ 
"         _______\///________\///__\///___\///___\///__

let s:plugin_dir = expand('~/dotfiles/.config/vim/installed_plugins')

function! s:ensure(repo)
  let name = split(a:repo, '/')[-1]
  let path = s:plugin_dir . '/' . name

  if !isdirectory(path)
    if !isdirectory(s:plugin_dir)
      call mkdir(s:plugin_dir, 'p')
    endif
    execute '!git clone --depth=1 https://github.com/' . a:repo . ' ' . shellescape(path)
  endif

  execute 'set runtimepath+=' . fnameescape(path)
endfunction

call s:ensure('junegunn/fzf')
call s:ensure('junegunn/fzf.vim')
call s:ensure('ghifarit53/tokyonight-vim')
call s:ensure('yegappan/lsp')
call s:ensure('ojroques/vim-oscyank')
call s:ensure('tpope/vim-commentary')
call s:ensure('itchyny/lightline.vim')
