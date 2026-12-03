function! configure#quint#hooks()
  return #{
  \ hook_add: 'call configure#quint#hook_add()',
  \}
endfunction

function! configure#quint#hook_add()
  augroup configure_quint
    autocmd!
    autocmd BufRead,BufNewFile *.qnt setfiletype quint
    autocmd FileType quint call configure#quint#register_syntax()
  augroup END
endfunction

function! configure#quint#register_syntax()
  augroup configure_quint_syntax
    autocmd! Syntax quint
    autocmd Syntax quint runtime quint.vim
  augroup END
endfunction
