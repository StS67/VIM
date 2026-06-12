"_vimrc ---- source $VIM/USER/_vimrc
--------------
"USER\_vimrc

"# Stef 2026
"# my _vimrc in $VIM (mein VIM-Hauptordner)
"# Stand 18:41 20.04.2026
"11:44 24.04.2026
"15:23 09.06.2026
"09:23 10.06.2026
"15:23 11.06.2026

"------------------
"======================= INFOs ================================
"# "------------------
"# 
"#  BEISPIEL Output:
"# "  runtimepath=~/vimfiles,C:\Progs\VIM/vimfiles,C:\Progs\VIM\vim92,C:\Progs\VIM\vim92\pack\dist\opt\netrw,~/vimfiles/after,C:\Progs\VIM/vimfiles/after
"#     --
"# own: Das ist die vimRC in VIM-Ordner (I put it there)
"# own: $ HOME         C:\Users\UserName
"# own: $ VIM          C:\Progs\VIM
"# own:                C:\Progs\VIM\USER\_own_vimrc
"# own: $ VIMruntime   C:\Progs\VIM\vim92
"# own: $ MYVIMRC      C:\Progs\VIM\_vimrc (source $VIM/USER/_own_vimrc)
"# own: $ MYGVIMRC     
"# own: viminfo:       '100,f1,:100,/100,%,!,n$VIMtmp/_viminfo
"# own: expand ~       C:\Users\UserName
"# 
"# "------------------

function MenuMenuMenu()
:menu 80 own.xxx :zz<cr>
:amenu 81 Text.xxx NoMoCo
:amenu 82 Templates.xxx NoMoCo
:imenu 83 Insert.xxx NoMoCmd
:vmenu 84 Selection.xxx :zz<cr>
endfunction "MenuMenuMenu()

":let save_option = &option         " Speichert den aktuellen Wert der Option 'ignorecase'
":set option=x                     " Ändert die Option (z. B. auf 'aus')
"" ... Aktionen ausführen ...
":let &option = save_option        " Stellt den ursprünglichen Wert wieder her


"let &option="value" is the same as set option=value


"======================= DEFAULTS ================================

"# Als Erstes setzen!
set nocompatible
"------------------

"#mapleader "By default mapleader is a \ backslash. Or comma, or space key
let mapleader = ","
"------------------

" Relocate #backup files, #swap files, and #undo files (written after the file is saved).

let $VIMtmp=$VIM . '/USER/tmp'

" Swap-Dateien:
set directory=$VIMtmp//

" Backup-Dateien: of the edited file:
set backupdir=$VIMtmp//
set backup

" Undo-Dateien 
set undodir=$VIMtmp//
set undofile

"On save, you will get two files: orig.txt - saved with new content. AND Old content in orig.txt.bak.
" patchmode ?
":h patchmode
:set patchmode=.bakold


"TODO   Session  " mks mkview  "nach $VIMtmp


"set history=100 -> use 'viminfo with :' instead.

"#viminfo vi (shada) (written after vim is closed)
" set this AFTER 'nocompatible' ! 
" used to store: command, search, search/substitute pattern, input-line, registers, Marks, buffer list, Global variables.
" '=marked files. f1=store uppercase mark. :=command-line history. /=search patterns. %=. !=Globale Variablen.
set viminfo='100,f1,:100,/100,%,!,n$VIMtmp/_viminfo

"------------------



" When the "unnamed" string is included in the 'clipboard' option, the unnamed register is the same.  
" Thus you can yank to and paste from the clipboard without prepending "* to commands.
set clipboard=unnamed         " setze 'unnamed' als aktives clipboard / d.h.: stdmäßig  das System-Clipboard verwenden, dann funkt. y+d+p auch ohne "+ vorher.


" :help 'langmenu'
" This option must be set before loading menus, switching on filetype detection or syntax highlighting." 
set helplang=de   " Sprache der Hilfetexte (de = deutsch) einstellen
set langmenu=de   " sets the language of the menu (gvim)
language de       " sets the language of the messages / ui (vim)

"------------------
"------------------

"======================= USER SETTINGS ================================
"#guifont #font
"set guifont? "- Show the Font-Auswahldialog
"set guifont=Courier\ New\ Bold\ 24
set guifont=Courier_New:h18:cANSI
"set guifont=Consolas:h14
"set gfw=Consolas:h14

"Font size:
"leader_-
map <leader>- :silent! let &guifont = substitute(&guifont, ':h\zs\d\+', '\=eval(submatch(0)-1)', '')<CR>
"leader_=
map <leader>= :silent! let &guifont = substitute(&guifont, ':h\zs\d\+', '\=eval(submatch(0)+1)', '')<CR>

"Do not wrap long lines #Wrap
set nowrap
"leader_w
nnoremap <leader>w :set wrap!<CR>   " Toggle wrap long lines  ,w
:menu 80 own.wrap!  :set wrap!<CR>

":set linebreak " - wrap the lines at characters in 'breakat'

set textwidth=72

"colorscheme morning  
"colorscheme desert
"colorscheme delek
colorscheme silent "milanaleksic/vim-colorschemes / https://github.com/milanaleksic/vim-colorschemes/tree/master/scripts


"set colorcolumn=80  "- Spalte 80 einfärben

"set fileencoding=utf-8
"set encoding=cp936

"------------------


"------------------

"CursorLine Based On Mode:
"CursorLineColorMode:


function CursorLineBasedOnMode()
    " Enable CursorLine
    set cursorline
    "
    " Default Colors for CursorLine
    highlight  CursorLine guibg=Yellow guifg=black
    "
    " Change Color when entering Insert Mode
    autocmd InsertEnter * highlight  CursorLine guibg=white guifg=black
    "
    " Revert Color to default when leaving Insert Mode
    autocmd InsertLeave * highlight  CursorLine guibg=Yellow guifg=black
endfunction
"call CursorLineBasedOnMode()


"---

"CursorLine only if in Insert Mode:
set cursorline
autocmd InsertEnter * set cursorline
autocmd InsertLeave * set nocursorline

"---

"set cursorline
"autocmd InsertEnter * highlight CursorLine guifg=black guibg=yellow ctermfg=white ctermbg=blue
"autocmd InsertLeave * highlight CursorLine guifg=white guibg=darkblue ctermfg=white ctermbg=darkblue
"---
"autocmd InsertEnter * colorscheme blue
"autocmd InsertLeave * colorscheme delek
"---
"autocmd InsertEnter * highlight Normal guibg=black
"autocmd InsertLeave * highlight Normal guibg=White

"------------------


"-------------------------
"Find me: #EOLWhitespace #EOLspace #ExtraWhitespace #trailingspaces  #spaces
"note that it is important to place those lines behind your colorscheme ... command
"

"https://vi.stackexchange.com/questions/8563/toggle-highlighting-of-trailing-whitespace
"
    let g:toggleHighlightWhitespace = 1    
    function! ToggleHighlightWhitespace()    
      let g:toggleHighlightWhitespace = 1 - g:toggleHighlightWhitespace     
      call RefreshHighlightWhitespace()    
    endfunction    
"
    function! RefreshHighlightWhitespace()    
      if g:toggleHighlightWhitespace == 1 " normal action, do the hi    
        highlight ExtraWhitespace ctermbg=red guibg=red    
        match ExtraWhitespace /\s\+$/    
        augroup HighLightWhitespace    
          autocmd BufWinEnter * match ExtraWhitespace /\s\+$/    
          autocmd InsertEnter * match ExtraWhitespace /\s\+\%#\@<!$/    
          autocmd InsertLeave * match ExtraWhitespace /\s\+$/    
          autocmd BufWinLeave * call clearmatches()    
        augroup END    
      else " clear whitespace highlighting    
        call clearmatches()    
        autocmd! HighLightWhitespace BufWinEnter    
        autocmd! HighLightWhitespace InsertEnter    
        autocmd! HighLightWhitespace InsertLeave    
        autocmd! HighLightWhitespace BufWinLeave    
      endif    
    endfunction    
"
autocmd BufWinEnter * call RefreshHighlightWhitespace()    
autocmd BufWinLeave * call RefreshHighlightWhitespace()    
nnoremap <leader>e :call ToggleHighlightWhitespace()<cr>
:menu 80 own.EOLWhitespace!  :call ToggleHighlightWhitespace()<cr>


"------------------
"Trim TRAILING WhiteSpace
function! TrimWhiteSpace()
  let l:cursor = getpos(".")
  %s/\s\+$//e
  call setpos('.', l:cursor)
endfunction

"autocmd BufWritePre * :call TrimWhiteSpace()
"autocmd FileWritePre * :call TrimWhiteSpace()
"------------------

"------------------
"#Spell Checking "set spell  "set nospell
"set spell
"cnoremap ,spe :set spell!
"leader_C
nnoremap <leader>c :set spell!<CR>   " Toggle Spell Checking   ,C
:menu 80 own.spell!  :set spell!<CR>

set spelllang=en_us     ",de_de   "en_us de_de en_gb
"https://github.com/AlxHnr/vim-spell-files/tree/master/spell
"set spell spelllang=en_us   "alles in einer Zeile
"setlocal spell spelllang=en_us "only in the local buffer

" z=   - suggest a list of alternative words
" zg   - add word to the dictionary
" zw   - mark words as incorrect
" ]s   – Jump to the next misspelled word
" [s   – Jump to the previous misspelled word
"------------------


"#tabs TabSettings  #Indent  #shift  #tabstop

"# Indentation settings for using 4 spaces instead of tabs.
"# Do not change 'tabstop' from its default value of 8 with this setup.
set shiftwidth=4   " one INDENT is shown as x spaces.
set softtabstop=4  " a TAB is shown as x spaces.
"softtabstop "tab key insert a combination of tabs and spaces.
set expandtab      " don't insert TABs, insert spaces.

"# Indentation settings for using hard tabs for indent. Display tabs as four characters wide.
"set shiftwidth=4
"set tabstop=4     " Vim SHOWS a TAB as x spaces.

"smarttab "at SOL, go to the next indent (as set by 'shiftwidth') instead of the next tab stop (or soft tabstop), 

"------------------
"Display invisible characters: #Whitespave, #Tabs and #EOL  #Linebreaks

"set listchars=tab:|-,trail:·,extends:»,precedes:«,nbsp:×
"set listchars=space:·,tab:>-,trail:~,eol:$,extends:»,precedes:«
"set listchars=space:·,tab:|-,trail:~,eol:$,extends:»,precedes:«
set listchars=space:·,tab:\|-,trail:~,eol:$,extends:»,precedes:«
"tab:>- insert a TAB as > followed with as many spaces'-' as needed.

"set list 

" Map to toggle to visualize all the Tabs and Linebreaks:
"leader_l  (L)
nnoremap <leader>l :set list!<CR>   " Toggle visible Whitespace, Tabs and EOL  ,l  (L)
:menu 80 own.List!  :set list!<CR>



"I used middle dot · for white spaces
"Type <C-K>.M in vim for ·. See :h digraph for details.

":help listchars
":digraph for a list of digraphs


"------------------
"#Formatoptions:
" gq{motion}		Format the lines that {motion} moves over
" gqq   Format the current line.
" gqap  Format the current paragraph
" The 'formatoptions' option controls the type of formatting |fo-table|.
" formatoptions:
" c - autowrap COMMENTS using textwidth
" r - insert comment leader (?) on <enter>
" o - insert comment leader on 'o' or 'O'
" q - gq formats comments (?)
" n - recon numbered lists
" v - wrap on blanks
" t - autowrap TEXT using textwidth
"set fo=croqnvt
"------------------




"======================= EXAMPLE SETTINGS ================================

"# URL: https://vim.wikia.com/wiki/Example_vimrc

"# Determine the type of a file based on its name and possibly its contents. #filetype
if has('filetype')
  filetype indent plugin on
endif

"# Enable syntax highlighting  #syntax
if has('syntax')
  syntax on
endif

"# allow switching away from UNsaved buffer   #hidden
set hidden

"# Better command-line completion
set wildmenu

"# Show partial commands in the last line of the screen
set showcmd

"-------------------------
"# Highlight searches (:noh to disable)  #search
set hlsearch
"leader_h
nnoremap <leader>h :set hls!<CR>   " Toggle search Highlight searches  ,h
:menu 80 own.hls!  :nohls<CR>

"cursor move and Highlight on typping
set incsearch

"# Use case insensitive search, 
set ignorecase
"except when searching with capital letters
set smartcase
"-------------------------

"# Modelines have historically been a source of security vulnerabilities.
set nomodeline

"# Allow backspacing over autoindent, line breaks and start of insert action  #backspacing
set backspace=indent,eol,start

"# When opening a new line and no filetype-specific indenting is enabled, 
" keep the same indent as the line you're currently on. Useful for READMEs, etc. #autoindent #indent
set autoindent

"# Stop certain movements from always going to the first character of a line.
" While this behaviour deviates from that of Vi, 
" it does what most users coming from other editors would expect.
set nostartofline

"# Display line numbers on the left  nu/non rnu/nornu  #numbers #relativenumber
set number
"set relativenumber

"# Display the cursor position on the last line of the screen or in the status line of a window  #ruler
set ruler

"# Always display the status line, even if only one window is displayed
set laststatus=2


"# Instead of failing a command because of unsaved changes, 
"# instead raise a dialogue asking if you wish to save changed files.  #confirm
set confirm

"# Use visual bell instead of beeping when doing something wrong
set visualbell

"# And reset the terminal code for the visual bell. 
"  If visualbell is set, no flash nor beep is used. 
"  If visualbell is unset, this does nothing.
"set t_vb=

"# Enable use of the mouse for all modes  #mouse
if has('mouse')
  set mouse=a
endif

"# Set the command window height to 2 lines, 
"# to avoid many cases of having to """press <Enter> to continue"""
set cmdheight=2



"# Use <F11> to toggle between 'paste' and 'nopaste'
"set pastetoggle=<F11>


" Show matching brackets when text indicator is over them
set showmatch
" How many tenths of a second to blink when matching brackets
set mat=2

"showmode =messages such as --INSERT

" Don't redraw while executing macros (good performance config) #macro #redraw
set lazyredraw

"Keep the cursor 4 lines away from the top or bottom:
set scrolloff=4




"------------------


"------------------

"======================= TEXT FORMATINGs ================================

"# Useful #mappings

":map, :vmap, :nmap, :omap, etc. // :unmap <key>
":verbose map
"<mode><trigger><sign><action>
"  <sign> * not remappable
"  <sign> & only script-local mappings are re-mappable
"  <sign> @ buffer-local mapping
":h map-listing
"Best DON't use trailing comments! Could be bad.


"# #mappings timeoutlen
"timeoutlen=1000
":h timeoutlen
":h map-<nowait>
"# Quickly time out on keycodes, but never time out on mappings
"set notimeout ttimeout ttimeoutlen=200



"# Map Y to act like D and C, i.e. to yank until EOL, rather than act as yy, which is the default
"map Y y$

"# Map <C-L> (redraw screen) to also turn off search highlighting until the  next search (nohls)
nnoremap <C-L> :nohl<CR><C-L>



"-----------------------

"command! -range -bar ReFormLines '<,'> call ReFormatParagraph(weite)
command! -range -bar -nargs=1 ReFormLines '<,'> call ReFormatParagraph(<args>)

function ReFormatParagraph(weite)
  let oldTW = &textwidth
  let oldFO = &formatoptions
  set formatoptions-=q
  "echo "Just the varname: " .. weite >> ERROR
  "echo "With a:varname " .. a:weite
  "echo "Before textwidth= " .. &tw
  execute "set textwidth=" .. a:weite
  "echo "After textwidth= " .. &tw
  ":normal gqip
  :normal gqq
  let &textwidth = oldTW 
  let &formatoptions = oldFO 
endfunction


"#re-Format Text with gq in inner paragraph
"#Wrap #SplitLines #BreakLongLines "set textwidth=72
"map <f8> gqip
":amenu 81 Text.reFormat_Paragraph gqip
:menu 81 Text.reFormat_45 :ReFormLines(weite)<cr>
:menu 81 Text.reFormat_72 :call ReFormatParagraph(72)<cr>




"------------------
"#Formatoptions:
" gq{motion}		Format the lines that {motion} moves over
" gqq   Format the current line.
" gqap  Format the current paragraph
" The 'formatoptions' option controls the type of formatting |fo-table|.
" formatoptions:
" c - autowrap COMMENTS using textwidth
" r - insert comment leader (?) on <enter>
" o - insert comment leader on 'o' or 'O'
" q - gq formats comments (?)
" n - recon numbered lists
" v - wrap on blanks
" t - autowrap TEXT using textwidth
"set fo=croqnvt
"------------------

"#wrapööö
"---
"#Wrap #SplitLines #BreakLongLines #wrapööö
"set textwidth=72
"gw
":g/^/norm gww                                    "reformat lines longer than textwidth
":g/\%>60v/norm gww                               "only lines longer than e.g. 60 char
"I am using v for "virtual column" instead of c for "column",
":help \%<
":help :norm
":help gww
"---
"#Wrap #SplitLines
":s/.\{-70,\}  */&\r/g
cnoremap ,sl s/\(^\s*\n\)\{2,}/r                  "Split Lines
"---
"split lines at #dot #Punkt #Fragezeichen #Ausrufezeichen #ExcamationMark #Question
"s/\(\w*\. \)/\1\r/g
"s/\v(.{,300}[.?!] )/\1\r\r/g
"cnoremap ,slad s/\(\w*\. \)/\1\r/g               "Split Lines at dot
"cnoremap ,slas s/\v(.{,300}[.?!] )/\1\r\r/g      "Split Lines at signs ./?/! after 300 signs
:vmenu 84 Selection.SplitLinesAtSigns,,, :s/\v(.{,300}[.?!] )/\1\r\r/g

"---
"command! ShortLines :%s/.\{71}/&?\r/g | 1
"command! ShortLinesAtSpace :%s/.\{70,79} /&?\r/g | 1
"command! LongLines :%s/?\n// | 1
"---

function MenuMenuMenuMenuxgtsf()
:menu 80 own.xxx :zz<cr>
:amenu 81 Text.xxx NoMoCo
:amenu 82 Templates.xxx NoMoCo
:imenu 83 Insert.xxx NoMoCmd
:vmenu 84 Selection.xxx :zz<cr>
endfunction "Menu()

"-----------------------

"#Duplicate line and change to _____ #Überschrift #Unterstreichen 
"map <f9> YpVr=   C-V,esc o
:amenu 81.900 Text.Unterstreichen= yypVr=
:amenu 81.901 Text.Unterstreichen\.\.\. yypVr.

"ööö

"-----------------------
"ESC / Ctrl+C
"inoremap jj <Esc>

"#Überschrift TEST
:nnoremap h1 yypVr=o
:nnoremap h2 yypVr-o
:nnoremap h3 :s/\(.*\)/---\1---/<cr>o :nohls<cr>




"#InsertPrefix  #InsertInFrontOfLines  #PrefixLines 

"-----------------------

"-----------------------
"function to prefix a range of lines with a user-input string


"https://stackoverflow.com/questions/8763837/create-a-vim-function-to-prefix-a-range-of-lines-with-a-user-input-string
"PrefixLines() --- Prepend --- ModifyLines()
"Use the substitute-with-an-expression feature >> the replacement string to be the result of evaluating a Vimscript expression. 
"(See :help :s\= and :help s/\= for details.)
"answered Jan 7, 2012 at 3:17 by ib. --- edited Aug 1, 2020 at 3:42
"

"To have a function handle a range, append the range keyword to the definition (e.g. function Foo() range).
"When it's called with a RANGE (e.g. :1,5 call Foo()) it will be invoked ONCE, rather than once for each line. 
"You also have access to the magic arguments a:firstline and a:lastline within the function body so you can handle the range yourself.
"See :help a:firstline.   ... :help command-range

"If you want use the range of currently selected line in visual mode, you can use the below:
"command! -range PassRange '<,'> call PrintGivenRange()

"functioniert
"command! -range -bar ModifyLinesCommand <line1>,<line2>call ModifyLines()
command! -range -bar ModifyLinesCommand '<,'> call ModifyLines()
function! ModifyLines() range
    call inputsave()
    let front = input('Prefix: ')
    let tail = input('Suffix: ')
    call inputrestore()
    echo 'F: ' .. a:firstline .. '   - L: ' .. a:lastline
    exe a:firstline.','.a:lastline 's/^/\=front'
    exe a:firstline.','.a:lastline 's/$/\=tail'
endfunction
"cnoremap ,mo call ModifyLines()<cr>
:amenu 84 Selection.ModifyLines\.\.\. :ModifyLinesCommand<cr>

"-----------------------
"command! -range -bar Prepend2 <line1>,<line2>call DelnSigns()
function! DelnSigns() range
    call inputsave()
    let front = input('Del n signs from Begin: ')
    let tail = input('Del n signs from End: ')
    call inputrestore()
    exe a:firstline.','.a:lastline ':norm 0' . front . 'x'
    exe a:firstline.','.a:lastline ':norm $' . tail .'hd$'
endfunction
cnoremap ,model call DelnSigns()<cr>
"-----------------------


"-----------------------
"Insert in front of lines.txt
"
"#PrefixLines #InsertInFrontOfLines
"
vnoremap ,,c :s!^!//!<CR>
vnoremap ,,u :s!^//!!<CR>
"in visual mode, \c to comment the block and \u to uncomment it.
"
"vnoremap zzz <C-V>^I-<Space><Esc>
"
":'<,'>norm I//

"-----------------------
"-----------------------
"-----------------------
"#InsertNumbers "insert numbered list // numbering in front of lines //numbers in front of lines:

":put =range(1,12)

"inserts 150 lines, range from 0001 to 0150
":put =map(range(1,150), 'printf(''%04d'', v:val)')

":for i in range(1,10) | put ='192.168.0.'.i | endfor


"WORKS
"https://vi.stackexchange.com/questions/20677/add-line-numbers-and-remove-line-numbers-to-selected-lines
"Matt answered Jul 20, 2019 at 10:14

" F11 to add line numbers to the selected lines
"vnoremap <F11> :s/^/\=line(".").". "<CR>
:vmenu 84 AddBullets.AddLineNumbers_DOCU :s/^/\=line(".").". "<CR>

" F12 to add numbers from 1 to n
"vnoremap <F12> :s/^/\=line(".")+1-line("'<").". "<CR>
"vnoremap <F12> :s/^/\=printf("%03d",line(".")+1-line("'<")).". "<CR>
:vmenu 84 AddBullets.AddLineNumbers_003\.\ SEL :s/^/\=printf("%03d",line(".")+1-line("'<")).". "<CR>
:vmenu 84 AddBullets.AddLineNumbers_1\.\ SEL :s/^/\=printf("%d",line(".")+1-line("'<")).". "<CR>

" Shift-F12 to remove any numbers from the beginning of selected lines
"vnoremap <S-F12> :s/^\d\+\. /<CR>

:vmenu 84 AddBullets.AddBullets_[+] :s/^/[+] /<CR>
:vmenu 84 AddBullets.AddBullets_[-] :s/^/[-] /<CR>
:vmenu 84 AddBullets.AddBullets_--  :s/^/-- /<CR> 
":vmenu 84 AddBullets.AddBullets_--  :call AddBulletsReFormatParagraph(60)<CR> 
:vmenu 84 AddBullets.AddBullets_(0)  :s/^/(0) /<CR>
:vmenu 84 AddBullets.AddBullets_#  :s/^/# /<CR>
:vmenu 84 AddBullets.AddBullets_##  :s/^/## /<CR>
:vmenu 84 AddBullets.AddBullets_###  :s/^/### /<CR>
:vmenu 84 AddBullets.AddBullets_*  :s/^/* /<CR>


function AddBulletsReFormatParagraph(weite)
  :s/^/-- /
  :let save_TW = &textwidth
  let oldFO = &formatoptions
  set formatoptions-=q
  execute "set textwidth=" .. a:weite
  :normal gqip
  :let &textwidth = save_TW 
  :let &formatoptions = oldFO
endfunction



"------------------
"#Formatoptions:
" gq{motion}		Format the lines that {motion} moves over
" gqq   Format the current line.
" gqap  Format the current paragraph
" The 'formatoptions' option controls the type of formatting |fo-table|.
" formatoptions:
" c - autowrap COMMENTS using textwidth
" r - insert comment leader (?) on <enter>
" o - insert comment leader on 'o' or 'O'
" q - gq formats comments (?)
" n - recon numbered lists
" v - wrap on blanks
" t - autowrap TEXT using textwidth
"set fo=croqnvt
"------------------

function MenuMenuMenukomsd()
:menu 80 own.xxx :zz<cr>
:amenu 81 Text.xxx NoMoCo
:amenu 82 Templates.xxx NoMoCo
:imenu 83 Insert.xxx NoMoCmd
:vmenu 84 Selection.xxx :zz<cr>
endfunction "Menu()

"-----------------------

"-----------------------

"======================= xxx SETTINGS ================================

"#Menu #Menü /usr_42.html
":menu [priority number] {menu-item}   {keys}
":menu 10.340 &File.&Save<Tab>:w  :confirm w<CR>
" If you want to put a dot, space or tabs in the name, you either use the <> notation (<Space> and <Tab>,for instance) or use the backslash (\) escape.
":menu 10.305 &File.&Do\ It\.\.\. :exit<CR>
"separator>> :amenu 20.510 Edit.-sep3- :
":menu 80 own.sub1.Save  :update<CR>
":menu 80 own.sub2.Save  :update<CR>


"-----------------------






"-----------------------
"TEST
"datei.txt-2026-05-18_121912.txt
"Im User's %temp%-Ordner
"map ,sb :exe "sav $TMP/". substitute(expand("%:t"),strftime("-%Y-%m-%d_.*"),"","").strftime("-%Y-%m-%d_%H%M%S").".".expand("%:e")<CR>

"Im Vim92-Ordner
"map ,sb :exe "sav " . substitute(expand("%:t"),strftime("-%Y-%m-%d_.*"),"","").strftime("-%Y-%m-%d_%H%M%S").".".expand("%:e")<CR>

"let curpa = expand('%:p:h') 
"call input("curpa ")
"echo curpa
"cnoremap ,mm :exe "sav " . curpa ."/". substitute(expand("%:t"),strftime("-%Y-%m-%d_.*"),"","").strftime("-%Y-%m-%d_%H%M%S").".".expand("%:e")<CR>

function! BackupCurrentFileWithTimestamp()
  let curpa = expand('%:p:h') 
  "Example: datei.txt-2026-05-18_121912.txt
  let newname = substitute(expand("%:t"),strftime("-%Y-%m-%d_.*"),"","").strftime("-%Y-%m-%d_%H%M%S").".".expand("%:e")
  let newfile = curpa."\\".newname
  echo newfile
  "speichert unter neuem Namen und öffnet dieses gleich"
      ":exe "sav " . newfile
  "speichert unter neuem Namen und nix weiter"
      :exe "w "    . newfile
endfunction

"cnoremap ,bcf call BackupCurrentFileWithTimestamp()
:menu 80 own.BackupCurrentFileWithTimestamp :call BackupCurrentFileWithTimestamp()<CR>

"-----------------------


"-----------------------

"-----------------------

"-----------------------
"duplicate a whole line (no reg used):
"leader_D
map <leader>d :t.<cr>  "duplicate a whole line (no reg used)
:amenu 81 Text.DuplicateWholeLine :t.<CR>

"map <Leader>d "ayy"ap
"nmap <C-d> mzyyp`z
"nnoremap <C-d> :copy .<CR>
"nnoremap <C-D> Yp
"vnoremap <C-d> :copy '><CR>
"inoremap <C-D> <Esc> Ypi
"SublimeText Ctrl+Shift+D:
"nmap <S-C-d> <Esc>Yp
"imap <S-C-d> <Esc>Ypa
"------------------

"Commenting with #:
  "1. visually select the text rows (using V as usual) //use vip to select a whole paragraph.
  "2. :normal i#
  "or s/^/#/
"This inserts "#" at the start of each line.
-
"Commenting after the lines:
  "1. visually select (or type gv to re-select)
  "2. :norm A#
-
"Uncommenting #:
  "1. 
  "2. :norm x
  "or s/^#/
"This deletes the first character of each line. 
"If 2-char comment // then ":norm xx"
-
"If indented comments:
  "1.
  "2. :norm ^x
"which means "first non-space character, then delete 

"------------------
"Edit a column:
  "Stand on the beginning of the column
  "Ctrl+v    to mark the column (oO)
  "Shift+i   insert at beginning of the column, 
  "Shift+a   to append text, 
  "r         replace highlighted text, 
  "d         delete, 
  "c         change... etc.
  "Hit ESC when done.
"------------------
"------------------
"------------------
"------------------
"------------------
"------------------
"#Quick switch buffer:
" <c-^>/<c-6> will jump to #, the alternative buffer. 
" With a count ({count}<c-6>) it is the same as :b {count}. See :h CTRL-6
" 1<C-6> switchs to buffer number 1.

"leader_B
"pressing \b will list the available buffers and prepare :b for you.  ,B
nnoremap <Leader>b :ls<CR>:b<Space>
:menu 80 own.ls  :ls<CR>:b<Space>

"------------------


"#Skeleton #Template: 

"TEST
"https://www.youtube.com/watch?v=sOSGf6IzHzQ
inoremap kkk TheShebangHere<Return><Return>Created By:<cmd>:pu=strftime('%c')<cr>CreatedOnDate: <Esc>$ i<Return>ZeileVierProject:


"Skeleton Template: read and set curser
"nnoremap ,html :-1read SkeLETon.html<CR>3jwf>a
:amenu 82 Templates.HTML       :exe 'read '. $VIM .. '/USER/Templates/SkeLETon.html'<CR>3jwf>a
:amenu 82 Templates.JavaScript :exe 'read '. $VIM .. '/USER/Templates/Skeleton.js'<CR>



"$VIM .. '/USER/Templates\Skeleton.js
"------------------

"#ABB
"#Abbreviations

"---

"insert Date Timestamp
"                             2026-05-05 (KW:19, Di,05.Mai 26, 17:31) 
"inoreabbrev id <C-R>=strftime("%Y-%m-%d (KW:%V, %a,%d.%b %y, %H:%M)")<CR>

"                            2026-05-06 11:47 (KW:19, Mi,06.Mai 26) 
"inoreabbrev id <C-R>=strftime("%Y-%m-%d %H:%M (KW:%V, %a,%d.%b %y)")<CR>
"inoreabbrev idd <C-R>=strftime("%Y-%m-%d %H:%M (KW:%V, %a,%d.%b)")4o#######################################################<CR>

:imenu 83 Insert.i_Date_Long <C-R>=strftime("%Y-%m-%d %H:%M (KW:%V, %a,%d.%b %y)")<CR>
:imenu 83 Insert.i_Date <C-R>=strftime("%Y-%m-%d %H:%M,%a KW%V")<CR>


function MenuMenuMenuMenuMenu()
:menu 80 own.xxx :zz<cr>
:amenu 81 Text.xxx NoMoCo
:amenu 82 Templates.xxx NoMoCo
:imenu 83 Insert.xxx NoMoCmd
:vmenu 84 Selection.xxx :zz<cr>
endfunction "Menu()

"---  ööömenuööö

iabbr ### <esc>40i#<esc>3o<esc>a
iabbr --- <esc>40i-<esc>a
iabbr #b /************************************************************************
iabbr #e  ************************************************************************/



"---
"cabbrev empline g/^\s*\n\{2,}/d
"cnoremap ,RemoveEmptyLine s/\(^\s*\n\)\{2,}/r
"cnoremap ,rel s/\(^\s*\n\)\{2,}/r                 "RemoveEmptyLine
:vmenu 84 Selection.RemoveEmptyLines_ALL :s/^\s*\n\{1,}/<cr>
:vmenu 84 Selection.RemoveEmptyLines_KeepOne :s/^\s*\n\{1,}/\r<cr>
:vmenu 84 Selection.RemoveEmptyLines_\.\.\. :s/^\s*\n\{1,}/\r



":g/^\S/norm! vipJ "#join #paragraphs
cnoremap ,jp s/\(^\s*\n\)\{2,}/r                  "join paragraphs


":%s/$/\r/ "#Add #Linebreak
cnoremap ,alb s/\(^\s*\n\)\{2,}/r                 "Add Linebreak


"yypVr-  "#Unterstreiche #Überschriften
cnoremap ,unter s/\(^\s*\n\)\{2,}/r               "Unterstreiche



"Open my own help file:
cnoremap ,mh execute "sp " .$VIM.."/user/ownVimHelp.txt"<cr>
cnoremap ,mn execute "sp " .$VIM.."/user/ownVimNotes.txt"<cr>



"Align , line up columns
"1) %s/=/  {   =/
"2) %s/\%>#c *//
"Explanation:
  "= -> literal     --> sign '=' to be aligned
  "{ -> placeholder --> insert as much spaces as needed/wanted to align at column #
  "# -> placeholder --> the column # where the sign '=' should be aligned

"---------------------------------------
"Other way, Align columns, line up columns
"-- Wanted column, f.ex. 19
"-- Select visually the lines.
"-- :normal f=30i ^[19|dw 
"Explanation:
  "f=      - go to the first character =, note the column;
  "30 ^[   - insert 30 spaces, code of Escape (<C-v>,<Esc>);
  "19|     - go to the column found at step #1 of the instruction above;
  "dw      - delete all the spaces till the following word which is = in our case.

"------------------

"inoremap <leader>a G$vgg0
"inoremap <leader>a G$vgg"+y
"inoremap <leader>c "+y
"inoremap <leader>p "+p
"inoremap yy <esc> -- instead use Crtl+C

noremap xx :


",ev: öffne meine vimrc in einem neuen Tab:
"leader_ev
"exec 'map <leader>ev :tabnew ' . $VIM . '/USER/_vimrc<CR>'
exec 'cnoremap ,ave :tabnew ' .. $VIM .. '/USER/_vimrc<CR>' " vimrc edit in new tab"
:menu 80 own.Edit_Myvimrc  :tabnew ' .. $VIM .. '/USER/_vimrc<CR>'

",sv: reload my vimrc
"map <leader>sv :source $MYVIMRC<CR> : call input('vimrc sourced...')
"exec 'map <leader>sv :source '. $VIM . '/USER/_vimrc<CR>" : call input("vimrc sourced...") 
"map <expr>  <leader>sv input("vimrc sourced...") ":source $VIM . '\\USER\\_vimrc<CR>" 
cnoremap ,vs source $MYVIMRC  " vimrc source
"leader_s
nnoremap <leader>s :source $MYVIMRC  " vimrc source ,s
:menu 80 own.Source_Myvimrc  :source $MYVIMRC<CR>





"Example:
"nnoremap <expr> <F1> "oHello, " . input("Please give your name: ") . ". You have a very nice name.\<ESC>"

"source aktuelle Datei:
"map <silent> <leader>x :source %

" Open a new tab with the current buffer's path
"orig: map <leader>te :tabedit <c-r>=expand("%:p:h")<cr>/
"leader_te
map <leader>te :tabedit <c-r>=expand("%:p:h")<cr>






"------------------

"TEMPLATE:
"function UserInfo()
"endfunction
":call UserInfo()
"nnoremap <Leader>s call UserInfo()<CR>


"TEST
"function! T()
"  let curpa = expand('%:p:h') 
"  let curname = substitute(expand("%:t"),strftime("-%Y-%m-%d_.*"),"","").strftime("-%Y-%m-%d_%H%M%S").".".expand("%:e")
"  let mypath = curpa."\\".curname
"  echo mypath
"endfunction
"cnoremap ,bcf call T()


"function need for other function
"https://vim.fandom.com/wiki/Making_a_list_of_numbers
" Add argument (can be negative, default 1) to global variable i.
" Return value of i before the change.
function Inc(...)
  let result = g:i
  let g:i += a:0 > 0 ? a:1 : 1
  return result
endfunction
"Example: replace each occurrence of "abc" with "xyz_N"
":let i = 1 | %s/abc/\='xyz_' . Inc()/g


function ReFormatParagraphExampleTemplate(weite)
  let oldTW = &textwidth
  "echo "Just the varname: " .. weite >> ERROR
  "echo "With a:varname " .. a:weite
  "echo "Before textwidth= " .. &tw
  execute "set textwidth=" .. a:weite
  "echo "After textwidth= " .. &tw
  :normal gqip
  let &textwidth = oldTW 
endfunction


:function TextwidthIsTooWide()
:  if &textwidth ># 80
:    return 1
:  endif
:endfunction


"#EOF




