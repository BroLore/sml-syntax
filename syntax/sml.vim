" Vim syntax file
" Language:   Standard ML (SML '97)
" Filenames:  *.sml *.sig *.fun
" Works in Neovim and Vim 8.2+.

if exists("b:current_syntax")
  finish
endif

let s:cpo_save = &cpo
set cpo&vim

syn case match
" Identifiers may contain primes: x', foldl', 'a
syn iskeyword @,48-57,_,192-255,'

" Priority note: when several match/region items start at the same column,
" the one defined LAST wins; keywords beat all of them. So general rules come
" first and more specific ones later.

" ---------------------------------------------------------------- operators
syn match smlOperator "[!%&$#+\-/:<=>?@\\~`^|*]\+"

" ---------------------------------------------------------------- misc
syn match smlWildcard "\%([[:alnum:]_']\)\@<!_[[:alnum:]_']\@!"
syn match smlTyVar    "\%([[:alnum:]_']\)\@<!'[[:alnum:]_'][[:alnum:]_']*"

" Capitalised identifiers are constructors by convention
syn match smlConstructor "\%([[:alnum:]_']\)\@<!\u[[:alnum:]_']*"
" The Structure in Structure.name
syn match smlModPath "\%([[:alnum:]_']\)\@<!\a[[:alnum:]_']*\ze\.\%(\a\|[!%&$#+\-/:<=>?@\\~`^|*]\)"

" ---------------------------------------------------------------- numbers
syn match smlNumber "\%([[:alnum:]_']\)\@<!\~\=\d\+[[:alnum:]_']\@!"
syn match smlNumber "\%([[:alnum:]_']\)\@<!\~\=0x\x\+[[:alnum:]_']\@!"
syn match smlNumber "\%([[:alnum:]_']\)\@<!0w\d\+[[:alnum:]_']\@!"
syn match smlNumber "\%([[:alnum:]_']\)\@<!0wx\x\+[[:alnum:]_']\@!"
syn match smlFloat  "\%([[:alnum:]_']\)\@<!\~\=\d\+\%(\.\d\+\%([eE]\~\=\d\+\)\=\|[eE]\~\=\d\+\)[[:alnum:]_']\@!"

" ---------------------------------------------------------------- #label / #1
syn match smlSelector "#\s*\%(\a[[:alnum:]_']*\|[1-9]\d*\)[[:alnum:]_']\@!"

" ---------------------------------------------------------------- declared names
syn match smlFunName  "\%(\%([[:alnum:]_']\)\@<!fun\s\+\%(\%('[[:alnum:]_'][[:alnum:]_']*\|(\s*'[^)]*)\)\s\+\)\=\%(op\s\+\)\=\)\@<=\%(\%(op\|rec\)[[:alnum:]_']\@!\)\@!\a[[:alnum:]_']*"
syn match smlValName  "\%(\%([[:alnum:]_']\)\@<!val\s\+\%(\%('[[:alnum:]_'][[:alnum:]_']*\|(\s*'[^)]*)\)\s\+\)\=\%(rec\s\+\)\=\%(op\s\+\)\=\)\@<=\%(\%(op\|rec\)[[:alnum:]_']\@!\)\@!\a[[:alnum:]_']*\ze\s*[:=][!%&$#+\-/:<=>?@\\~`^|*]\@!"
syn match smlTypeName "\%(\%([[:alnum:]_']\)\@<!\%(type\|datatype\|eqtype\|abstype\|withtype\)\s\+\%(\%('[[:alnum:]_'][[:alnum:]_']*\|(\s*'[^)]*)\)\s\+\)\=\)\@<=\a[[:alnum:]_']*[[:alnum:]_'.]\@!"
syn match smlModName  "\%(\%([[:alnum:]_']\)\@<!\%(structure\|signature\|functor\)\s\+\)\@<=\a[[:alnum:]_']*"
syn match smlExnName  "\%(\%([[:alnum:]_']\)\@<!exception\s\+\%(op\s\+\)\=\)\@<=\%(op[[:alnum:]_']\@!\)\@!\a[[:alnum:]_']*"

" ---------------------------------------------------------------- keywords
syn keyword smlConditional  if then else case of
syn keyword smlRepeat       while do
syn keyword smlException    raise handle
syn keyword smlDecl         val fun and datatype type abstype eqtype withtype exception rec infix infixr nonfix local
syn keyword smlModule       structure signature functor struct sig sharing where
syn keyword smlInclude      open include
syn keyword smlKeyword      fn let in end as op with
syn keyword smlOperatorWord andalso orelse div mod o
syn keyword smlType         int real string char bool unit list option ref exn word array vector order substring
syn keyword smlBoolean      true false
syn keyword smlConstant     nil NONE SOME LESS EQUAL GREATER

" ---------------------------------------------------------------- strings / chars
syn match  smlEscapeError contained +\\.+
syn match  smlEscape      contained +\\\%([abtnvfr"\\]\|\^[@-_]\|\d\{3}\|u\x\{4}\)+
syn match  smlGapError    contained +[^ \t\\"]\++
" Formatting gap: backslash, whitespace (possibly newlines), backslash
syn region smlStringGap   contained start=+\\\%(\s\|$\)\@=+ end=+\\+ end=+"\@=+ contains=smlGapError
syn region smlString start=+"+  skip=+\\\\\|\\"+ end=+"+ contains=smlEscapeError,smlEscape,smlStringGap,@Spell
syn region smlChar   start=+#"+ skip=+\\\\\|\\"+ end=+"+ oneline contains=smlEscapeError,smlEscape

" ---------------------------------------------------------------- comments
syn keyword smlTodo    contained TODO FIXME XXX NOTE
syn region  smlComment start="(\*" end="\*)" contains=smlComment,smlTodo,@Spell extend

syn spell notoplevel
" Nested comments and multi-line strings need full context to be correct.
syn sync fromstart

" ---------------------------------------------------------------- highlighting
hi def link smlComment      Comment
hi def link smlTodo         Todo
hi def link smlString       String
hi def link smlChar         Character
hi def link smlEscape       SpecialChar
hi def link smlStringGap    SpecialChar
hi def link smlEscapeError  Error
hi def link smlGapError     Error
hi def link smlNumber       Number
hi def link smlFloat        Float
hi def link smlConditional  Conditional
hi def link smlRepeat       Repeat
hi def link smlException    Exception
hi def link smlDecl         Keyword
hi def link smlModule       Structure
hi def link smlInclude      Include
hi def link smlKeyword      Keyword
hi def link smlOperatorWord Operator
hi def link smlOperator     Operator
hi def link smlType         Type
hi def link smlTyVar        Special
hi def link smlBoolean      Boolean
hi def link smlConstant     Constant
hi def link smlConstructor  Constant
hi def link smlModPath      Structure
hi def link smlSelector     Identifier
hi def link smlWildcard     Special
hi def link smlFunName      Function
hi def link smlValName      Identifier
hi def link smlTypeName     Typedef
hi def link smlModName      Structure
hi def link smlExnName      Constant

let b:current_syntax = "sml"

let &cpo = s:cpo_save
unlet s:cpo_save
