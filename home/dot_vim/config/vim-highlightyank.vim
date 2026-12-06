if !exists('##TextYankPost')
  nmap y <Plug>(highlightedyank)
  xmap y <Plug>(highlightedyank)
  omap y <Plug>(highlightedyank)
endif


let g:highlightedyank_highlight_duration = 10
let g:highlightedyank_highlight_in_visual = 0
