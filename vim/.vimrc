" Set Vi incomtatible mode
set nocompatible

" Show cursor
set ruler

" Show incomplete commands in the status bar
set showcmd

" Фолдинг по отсупам
" set foldmethod=indent

" Incremental search
set incsearch

" Теперь нет необходимости передвигать курсор к краю экрана,
" чтобы подняться в режиме редактирования
set scrolljump=1

" Теперь нет необходимости передвигать курсор к краю экрана,
" чтобы опуститься в режиме редактирования
set scrolloff=7

" Выключаем надоедливый "звонок"
set novisualbell
set t_vb=

" Поддержка мыши
set mouse=a
set mousemodel=popup

" Не выгружать буфер, когда переключаемся на другой
" Это позволяет редактировать несколько файлов в один и тот же момент без
" необходимости сохранения каждый раз когда переключаешься между ними
set hidden

" Сделать строку команд высотой в одну строку
set ch=1

" Скрывать указатель мыши, когда печатаем
set mousehide

" Влючить подстветку синтаксиса
" syntax on
syntax off

" Размер табулации по умолчанию
set shiftwidth=4
set softtabstop=4
set tabstop=4

" Формат строки состояния
set statusline=%<%f%h%m%r\ %b\ %{&encoding}\ 0x\ \ %l,%c%V\ %P
set laststatus=2

" Включаем "умные" отспупы ( например, автоотступ после {)
set autoindent
set smartindent

" Fix <Enter> for comment
set fo+=cr

" Опции сесссий
set sessionoptions=curdir,buffers,tabpages


"-------------------------
"" Горячие клавишы
"-------------------------

" Пробел в нормальном режиме перелистывает страницы
nmap <Space> <PageDown>

" CTRL-F для omni completion
map <C-F> <C-X><C-O>

" C-c and C-v - Copy/Paste в "глобальный клипборд"
vmap <C-C> "+yi
imap <C-V> <esc>"+gPi

" Заставляем shift-insert работать как в Xterm
map <S-Insert> <MiddleMouse>

" C-y - удаление текущей строки
nmap <C-y> dd
imap <C-y> <esc>ddi

" C-d - дублирование текущей строки
imap <C-d> <esc>yypi

" F2 - быстрое сохранение
nmap <F2> :w<cr>
vmap <F2> <esc>:w<cr>i
imap <F2> <esc>:w<cr>i

" F3 - просмотр ошибок
nmap <F3> :copen<cr>
vmap <F3> <esc>:copen<cr>
imap <F3> <esc>:copen<cr>

" F5 - просмотр списка буферов
nmap <F5> <Esc>:BufExplorer<cr>
vmap <F5> <esc>:BufExplorer<cr>
imap <F5> <esc><esc>:BufExplorer<cr>

" F6 - предыдущий буфер
map <F6> :bp<cr>
vmap <F6> <esc>:bp<cr>i
imap <F6> <esc>:bp<cr>i

" F7 - следующий буфер
map <F7> :bn<cr>
vmap <F7> <esc>:bn<cr>i
imap <F7> <esc>:bn<cr>i

" F8 - список закладок
"map <F8> :MarksBrowser<cr>
"vmap <F8> <esc>:MarksBrowser<cr>
"imap <F8> <esc>:MarksBrowser<cr>

" F8 -  Encodings menu
set wildmenu
set wcm=<Tab>
menu Encoding.koi8-r   :e ++enc=koi8-r<CR>
menu Encoding.windows-1251 :e ++enc=cp1251<CR>
menu Encoding.ibm-866      :e ++enc=ibm866<CR>
menu Encoding.utf-8		   :e ++enc=utf-8 <CR>
menu Encoding.utf-16	   :e ++enc=utf-16 <CR>
menu Encoding.ucs-4		   :e ++enc=ucs-4 <CR>
map <F8> :emenu Encoding.<TAB>


" F9 - "make" команда
" map <F9> :make<cr>
" vmap <F9> <esc>:make<cr>i
" imap <F9> <esc>:make<cr>i

" F10 - удалить буфер
map <F10> :bd<cr>
vmap <F10> <esc>:bd<cr>
imap <F10> <esc>:bd<cr>

" F11 - показать окно Taglist
map <F11> :TlistToggle<cr>
vmap <F11> <esc>:TlistToggle<cr>
imap <F11> <esc>:TlistToggle<cr>

" F12 - обозреватель файлов
map <F12> :Ex<cr>
vmap <F12> <esc>:Ex<cr>i
imap <F12> <esc>:Ex<cr>i

" < & > - делаем отступы для блоков
vmap < <gv
vmap > >gv


"set wildmenu
"set wcm=<Tab>
"menu Encoding.koi8-r :e ++enc=koi8-r<CR>
"menu Encoding.windows-1251 :e ++enc=cp1251<CR>
"menu Encoding.cp866 :e ++enc=cp866<CR>
"menu Encoding.utf-8 :e ++enc=utf8 <CR>




" Редко когда надо [ без пары =)
" imap [ []<LEFT>
" Аналогично и для {
imap {<CR> {<CR>}<Esc>O

" С-q - выход из Vim
map <C-Q> <Esc>:qa<cr>


" My favorite color theme :)
" colorscheme torte
" colorscheme zellner
highlight LineNr ctermfg=grey

" I don't remember what this command does. Not a fucking clue...
set vb t_vb=".

" Set Search highlighting
set hlsearch

" \\ now jumps to previous buffer
map \\ :b#

" Set line numbers
set number

" Set python smart indent
autocmd BufRead *.py set et smartindent cinwords=if,elif,else,for,while,try,except,finally,def,class


" Highlight unwanted spaces

" :highlight ExtraWhitespace ctermbg=red guibg=red
" The following alternative may be less obtrusive.
" highlight ExtraWhitespace ctermbg=darkgreen guibg=lightgreen
" Try the following if your GUI uses a dark background.
highlight ExtraWhitespace ctermbg=darkgreen guibg=darkgreen

menu UWSpace.TurnOff      :match<CR>
menu UWSpace.TabsMode     :match ExtraWhitespace /^\t*\zs \+/<CR>
menu UWSpace.SpacesMode   :match ExtraWhitespace /^\s*\t\+/<CR>
"menu UWSpace.ExtraSpace   :match ExtraWhitespace /\s\+\%#\@<!$/<CR>
menu UWSpace.ExtraSpace   :match ExtraWhitespace /\s\+$/<CR>
map <F9> :emenu UWSpace.<TAB>

" Show trailing whitespace:
" match ExtraWhitespace /\s\+$/

" Show trailing whitepace and spaces before a tab:
" match ExtraWhitespace /\s\+$\| \+\ze\t/

" Show tabs that are not at the start of a line:
" match ExtraWhitespace /[^\t]\zs\t\+/

" Show spaces used for indenting (so you use only tabs for indenting).
" match ExtraWhitespace /^\t*\zs \+/

" Show tabs used for indenting (so you use only spaces for indenting).
" match ExtraWhitespace /^\t*\zs \+/

" match ExtraWhitespace /\s\+\%#\@<!$/
"autocmd InsertLeave * redraw!

" Show leading whitespace that includes spaces, and trailing whitespace.
" autocmd BufWinEnter * match ExtraWhitespace /^\s* \s*\|\s\+$/

" Switch off :match highlighting.
" match

set paste
