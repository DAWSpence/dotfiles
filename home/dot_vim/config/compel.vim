
let s:flag = 0

function! EnableComp()
 
  if s:flag

   let s:flag = 0
   let:g acp_enableStartup = 0
   echo "Auto compl disabled"

  else

   let s:flag = 1
   let:g acp_enableStartup = 1
   echo "Auto compl enabled"

  endif

endfunction


nnoremap <C-x> :call EnableComp()<CR>
