" .sml and .fun are always Standard ML.
autocmd BufNewFile,BufRead *.sml,*.fun if &filetype !=# 'sml' | set filetype=sml | endif
" .sig is shared with LambdaProlog; keep the built-in content check, default to SML.
autocmd BufNewFile,BufRead *.sig setfiletype sml
