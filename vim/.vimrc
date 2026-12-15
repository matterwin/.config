let mapleader = " "
set belloff=all
set path+=**
set wildmenu
set scroll=5
autocmd VimResized * set scroll=5

runtime ftplugin/man.vim

" shortcuts
cabbrev fd find
cabbrev man Man
cabbrev wq wq
cabbrev W w
cabbrev Q q
cabbrev Wq wq
cabbrev Qa qa
cabbrev Wqa wqa
cabbrev noh nohlsearch
cabbrev so source %

" --- commands ---
command! Pwdc echo expand('%p') | call system('clip.exe', expand('%p'))
command! Pwd echo expand('%p')
nnoremap <leader>p :echo expand('%p')<CR>

" --------------------------------------- "
" --- settings first ---
"
" let g:WebDevIconsUnicodeDecorateFolderNodesDefaultSymbol = ''
" let g:DevIconsDefaultFolderOpenSymbol = ''

" let g:python_recommended_style = 0
let g:polyglot_disabled = ['python-indent', 'autoindent', 'powershell']

let g:cpp_class_scope_highlight = 1
let g:cpp_member_variable_highlight = 1
let g:cpp_experimental_template_highlight = 1

let g:gitgutter_map_keys = 0
let g:gitgutter_enabled = 0

" gruvbox
let g:gruvbox_italic=0
let g:gruvbox_bold=1
let g:gruvbox_underline=1
let g:gruvbox_undercurl=1
let g:gruvbox_invert_selection=0
let g:gruvbox_transparent_bg=0
let g:gruvbox_contrast_dark="dark"

" gruvbox-material
set background=dark

let g:gruvbox_material_background = 'soft'      " soft, medium, hard
let g:gruvbox_material_foreground = 'mix'  " material, mix, original
let g:gruvbox_material_enable_italic = 0
let g:gruvbox_material_transparent_background = 0
let g:gruvbox_material_better_performance = 1

" Yggdroot/indentLine
" let g:indentLine_char_list = ['|', '¦', '┆', '┊']
" let g:indentLine_char = '┊'
" let g:indentLine_enabled        = 1      " enable indent lines
" let g:indentLine_setColors      = 1      " enable colors
" let g:indentLine_showFirstIndentLevel = 1 " show first indent
let g:indentLine_setConceal = 0
" let g:indentLine_concealcursor = ''

" asyncomplete
let g:asyncomplete_auto_popup = 1

" lsp
let g:lsp_diagnostics_enabled = 0
let g:lsp_signs_enabled = 0

" --------------------------------------- "

"source ~/.vimrc

" --------------------------------------- "
" Installs

" To install Vim with GTK3 on a new machine, run these commands:
" sudo add-apt-repository ppa:jonathonf/vim
" sudo apt update
" sudo apt install vim-gtk3

" Plugins --------------------------------------- "
"
" Must have plugins
" Plug 'christoomey/vim-tmux-navigator'
" Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
" Plug 'junegunn/fzf.vim'
" Plug 'rking/ag.vim'
" Plug 'farmergreg/vim-lastplace'
" Plug 'preservim/nerdtree'

" Lsp plugins
" Plug 'prabirshrestha/vim-lsp'
" Plug 'mattn/vim-lsp-settings'
" Plug 'prabirshrestha/asyncomplete.vim'
" Plug 'prabirshrestha/asyncomplete-lsp.vim'

" PlugInstall --------------------
call plug#begin('~/.vim/plugged')
Plug 'christoomey/vim-tmux-navigator'
" Functional
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
" switched to netrw
" Plug 'preservim/nerdtree'
Plug 'justinmk/vim-sneak'
Plug 'tpope/vim-commentary'
Plug 'rking/ag.vim'
Plug 'farmergreg/vim-lastplace'
Plug 'google/vim-searchindex'
Plug 'airblade/vim-gitgutter'
Plug 'tpope/vim-fugitive'
Plug 'preservim/tagbar'
Plug 'rhysd/conflict-marker.vim'

" LLMs
" Plug 'github/copilot.vim'

" Aesthetics
Plug 'ap/vim-css-color'
Plug 'kshenoy/vim-signature'
Plug 'itchyny/lightline.vim'
Plug 'morhetz/gruvbox'
Plug 'sainnhe/gruvbox-material'
Plug 'vague-theme/vague.vim'
Plug 'itchyny/vim-gitbranch'
Plug 'crusoexia/vim-monokai'
Plug 'Yggdroot/indentLine'
Plug 'nathanaelkane/vim-indent-guides'
" Plug 'pkradiator/netrw-file-icons'
" Plug 'ryanoasis/vim-devicons'
Plug 'michaeljsmith/vim-indent-object'
Plug 'Yggdroot/hiPairs'
Plug 'sheerun/vim-polyglot'
Plug 'wellle/context.vim'

" Academic
Plug 'lervag/vimtex'
Plug 'preservim/vim-markdown'
Plug 'ThunderBoltCODMYT/gruber-darker.vim'

" Lsp plugins
Plug 'prabirshrestha/vim-lsp'
Plug 'mattn/vim-lsp-settings'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'dense-analysis/ale'
Plug 'ludovicchabant/vim-gutentags'
Plug 'skywind3000/gutentags_plus'
call plug#end()
" ---------------------------------

" --- colorscheme ---
set termguicolors
set background=dark
" set notermguicolors
"
" https://github.com/vague-theme/vague.nvim
" colorscheme vague
" colorscheme gruvbox
colorscheme gruvbox-material
" colorscheme gruber-darker

" --- Unbind Nop section ---

" disable predefined C-w, includes: splits, etc
" nnoremap <C-w> <Nop>
" vnoremap <C-w> <Nop>
" xnoremap <C-w> <Nop>
" onoremap <C-w> <Nop>
" tnoremap <C-w> <Nop>

map <C-w> <Nop>
map Q <Nop>
inoremap <C-_> <Nop>
" map <C-b> <Nop>

" -------------------------

"" Vim Lsp:
filetype plugin on
" copied (almost) directly from the vim-lsp docs:
function! s:on_lsp_buffer_enabled() abort
    setlocal omnifunc=lsp#complete
    if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif

    let g:lsp_format_sync_timeout = 1000
    autocmd! BufWritePre *.rs,*.go call execute('LspDocumentFormatSync')
endfunction

augroup lsp_install
    au!
    " call s:on_lsp_buffer_enabled (set the lsp shortcuts) when an lsp server
    " is registered for a buffer.
    autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

if executable('rust-analyzer')
	au User lsp_setup call lsp#register_server({
		\ 'name': 'rust-analyzer',
		\ 'cmd': {server_info->['rust-analyzer']},
		\ 'whitelist': ['rust'],
	\ })
endif

if executable('clangd')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'clangd',
        \ 'cmd': ['clangd',
        \         '--header-insertion=never',
        \         '--compile-commands-dir=.',
        \ ],
        \ 'allowlist': ['c', 'cpp'],
    \ })
endif

if executable('pylsp')
    " pip install python-lsp-server
    au User lsp_setup call lsp#register_server({
        \ 'name': 'pylsp',
        \ 'cmd': {server_info->['pylsp']},
        \ 'allowlist': ['python'],
        \ })
endif

if executable('pyright-langserver')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'pyright',
        \ 'cmd': {server_info->['pyright-langserver', '--stdio']},
        \ 'allowlist': ['python'],
        \ })
endif

if executable('gopls')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'gopls',
        \ 'cmd': ['gopls'],
        \ 'whitelist': ['go'],
    \ })
endif

if executable('typescript-language-server')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'tsserver',
        \ 'cmd': ['typescript-language-server', '--stdio'],
        \ 'whitelist': ['javascript', 'typescript'],
    \ })
endif

if executable('jdtls')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'jdtls',
        \ 'cmd': ['jdtls'],
        \ 'whitelist': ['java'],
    \ })
endif

" :echo executable('rust-analyzer')
" :echo executable('clangd')
" :echo executable('pylsp')
" :echo executable('gopls')
" :echo executable('typescript-language-server')
" :echo executable('jdtls')

" Keybindings for LSP features
nnoremap gd :LspDefinition<CR>
nnoremap gD :LspDeclaration<CR>
" gf		- goes to file (vim command)
" nnoremap gi <plug>(lsp-implementation)
nnoremap gh :LspHover <CR>
nnoremap gr :LspReferences<CR>
" nnoremap <leader>rn :LspRename<CR>
" nnoremap <leader>e :LspDiagnostic<CR>
" nnoremap <leader>f :LspFormat<CR>
" nnoremap ]d :LspDiagnosticNext<CR>
" nnoremap [d :LspDiagnosticPrev<CR>
nnoremap ]e :LspDiagnosticNext<CR>
nnoremap [e :LspDiagnosticPrev<CR>

set signcolumn=no
set foldcolumn=0

" let g:lsp_hover_conceal = 0


" function! ToggleLspDiagnostics()
"   if g:lsp_signs_enabled
"     " Turn off signs and diagnostics
"     let g:lsp_diagnostics_enabled = 0
"     let g:lsp_signs_enabled = 0
"     set signcolumn=no
"     set foldcolumn=0
"     echom "LSP Diagnostics OFF"
"     silent! execute('sign unplace * group=lsp')
"   else
"     " Turn on signs and diagnostics
"     let g:lsp_diagnostics_enabled = 1
"     let g:lsp_signs_enabled = 1
"     set signcolumn=yes
"     set foldcolumn=1
"     echom "LSP Diagnostics ON"
"     " Refresh signs so you see current errors/warnings
"     silent! call lsp#diagnostics#refresh()
"   endif
" endfunction
" nnoremap <leader>ld :call ToggleLspDiagnostics()<CR>

" let g:ale_linters_explicit = 1
let g:ale_enabled = 0
let g:ale_linters = {}
set signcolumn=yes

function! ToggleALEWithSigns()
  if g:ale_enabled
    let g:ale_enabled = 0
    let g:ale_linters_explicit = 1
    let g:ale_linters = {}
    call ale#engine#CleanupEveryBuffer()
    call ale#highlight#UpdateHighlights()
    for buf in range(1, bufnr('$'))
        if bufloaded(buf)
            call ale#virtualtext#Clear(buf)
        endif
    endfor
    silent! execute('sign unplace * group=ale')
    echom "ALE: Disabled"
  else
    let g:ale_enabled = 1
    let g:ale_linters_explicit = 0
    silent! ALELint
    echom "ALE: Enabled"
  endif
endfunction

nnoremap <leader>a :call ToggleALEWithSigns()<CR>

let g:ale_sign_error = 'E'
let g:ale_sign_warning = 'W'

" Aesthetics
set laststatus=2

set backspace=indent,eol,start

" VimTeX settings
let g:tex_flavor='latex'
let g:vimtex_view_method='zathura'
let g:vimtex_quickfix_mode=0
set conceallevel=0
let g:tex_conceal='abdmg'
let g:vimtex_syntax_conceal_disable = 1
let g:vimtex_mappings_enabled = 0
let g:vimtex#digestif#enabled = 0
let g:vimtex_view_automatic = 1
nnoremap \vc :VimtexCompile<CR>
nnoremap \vv :VimtexView<CR>

" sudo apt install texlive-latex-base latexmk zathura zathura-pdf-poppler
" To compile: latexmk -pdf main.tex or pdflatex main.tex
" or pdflatex <file.tex>
" To view pdf: zathura main.pdf & or explorer.exe main.pdf (this is for wsl)

set hlsearch
set incsearch

" --- gitgutter ---
"  disabled by default
let g:gitgutter_enabled = 0
nnoremap <leader>gd :Gvdiffsplit<CR>
nnoremap <leader>gt :GitGutterToggle<CR>

" :GitGutterToggle
" ]c		- next change
" [c		- prev change
" :Gdiffsplit		- full file diff against 
" :GitGutterPreviewHunk		- see a certain line/block git diff
" :GitGutterUndoHunk		- undo hunk
" :Gdiffsplit				- diff against index/HEAD
" :Gvdiffsplt				- vertical diff split
" :Git difftool				- external difftool
" --- ---
"
"  --- git fugitive ---
nnoremap <leader>gb :Git blame<CR> :tab split<CR>
nnoremap <leader>gB :!git blame %<CR>

" :GIt blame
" :!git blame %				- regular git blame no plugins for cur file
" --- ---
"
" --- rhysd/conflict-marker.vim ---
let g:conflict_marker_enable_mappings = 1
nnoremap <leader>cm :let g:conflict_marker_enable_mappings = !g:conflict_marker_enable_mappings<CR>

" disable the default highlight group
let g:conflict_marker_highlight_group = ''

" include text after begin and end markers
let g:conflict_marker_begin = '^<<<<<<<\+ .*$'
let g:conflict_marker_common_ancestors = '^|||||||\+ .*$'
let g:conlict_marker_end = '^>>>>>>>\+ .*$'

highlight ConflictMarkerBegin guibg=#2f7366
highlight ConflictMarkerOurs guibg=#2e5049
highlight ConflictMarkerTheirs guibg=#344f69
highlight ConflictMarkerEnd guibg=#2f628e
highlight ConflictMarkerCommonAncestorsHunk guibg=#754a81

" [x and ]x					- jump among conflict markers
" --- ---
"
" --- copilot ---
let g:copilot_enabled = 0
nnoremap <leader>co :Copilot toggle<CR>
" --- ---

" ------------------------------
" Statusline config (bottom bar and tabs)
" ------------------------------

let g:visual_char_count = ''

let g:lightline = {
	\ 'colorscheme': 'mytheme',
	\ 'active': {
	\   'left': [['filename', 'gitbranch', 'readonly']],
	\   'right': [ ['lineinfo'], ['percent'], ['fileformat'], ['filetype'], ['searchindex'], ['visualcount'] ]
	\ },
	\ 'component_function': {
	\   'gitbranch': 'gitbranch#name',
	\   'filename': 'LightlineFilename',
    \   'fileformat': 'LightlineFileFormat',
	\   'searchindex': 'LightlineSearchIndex',
	\   'visualcount': 'LightlineVisualCount'
	\ },
	\ }

function! UpdateVisualCount()
  if mode() =~# '[vV\<C-v>]'

    " force visual marks update
    normal! gv

    let l:start = line("'<")
    let l:end   = line("'>")

    let l:lines = getline(l:start, l:end)
    let l:text = join(l:lines, "\n")

    let g:visual_char_count = strlen(l:text)

  else
    let g:visual_char_count = ''
  endif
endfunction

function! LightlineFileFormat()
    if &fileformat ==# 'unix'
        return 'LF'
    elseif &fileformat ==# 'dos'
        return 'CRLF'
    else
        return &fileformat
endfunction

function! LightlineSearchIndex() abort
  if !v:hlsearch
    return ''
  endif

  " Get [current, total] from vim-searchindex
  let counts = searchindex#MatchCounts()
  if empty(counts) || counts[1] == 0
    return ''
  endif

  return printf('%d/%d', counts[0], counts[1])
endfunction

function! LightlineFilename()
    let l:fname = expand('%:t')
    if l:fname == ''
        let l:fname = '[No Name]'
    endif

    if &modified
        let l:fname .= ' [+]'
    endif

    return l:fname
endfunction

" === Lightline basic colors for tabline ===
let s:p = {'normal': {}, 'inactive': {}, 'insert': {}, 'replace': {}, 'visual': {}, 'tabline': {}}

" --- Statusline ---
let s:p.normal.left   = [ ['#d1d1d1', '#303030', 15, 238] ]
let s:p.normal.middle = [ ['#d1d1d1', '#303030', 15, 238] ]
let s:p.normal.right  = [ ['#d1d1d1', '#303030', 15, 238] ]

" #584961
" #3C3836
" #303030

" a way to change other colors for other modes
" let s:p.visual.left   = [ ['black', 'white', 142, 238], ['black', 'white', 15, 238] ]

let s:p.inactive.left   = [ ['#878787', '#303030', 'black', 238 ] ]
let s:p.inactive.middle = [ ['#878787', '#303030', 'black', 238 ] ]
let s:p.inactive.right  = [ ['#878787', '#303030', 'black', 238 ] ]
 
" --- Tabline ---

" Active tab
let s:p.tabline.tabsel = [ ['white', '#584961', 15, 238] ]

" Inactive tabs
let s:p.tabline.left   = [ ['#d1d1d1', 'NONE', 'grey', 'NONE'] ]
let s:p.tabline.middle = [ ['#d1d1d1', 'NONE', 'grey', 'NONE'] ]
let s:p.tabline.right  = [ ['#d1d1d1', 'NONE', 'grey', 'NONE'] ]

" Apply palette
let g:lightline#colorscheme#mytheme#palette = lightline#colorscheme#fill(s:p)
let g:lightline.colorscheme = 'mytheme'

let g:lightline.tabline_separator = { 'left': '', 'right': '' }
let g:lightline.tabline_subseparator = { 'left': '', 'right': '' }

let g:lightline.separator = { 'left': '', 'right': '' }
let g:lightline.subseparator = { 'left': '', 'right': '' }

" Always show tabline
set showtabline=2

" function! LightlineFilename()
"   return &filetype ==# 'vimfiler' ? vimfiler#get_status_string() :
"         \ &filetype ==# 'unite' ? unite#get_status_string() :
"         \ &filetype ==# 'vimshell' ? vimshell#get_status_string() :
"         \ LightlineTruncatePath(expand('%:p'))
" endfunction

function! LightlineTruncatePath(fullpath)
  if empty(a:fullpath)
    return '[No Name]'
  endif

  let trimmed = substitute(a:fullpath, '^' . $HOME . '/', '', '')
  let pathParts = split(trimmed, '/')

  return len(pathParts) > 2 ? join(pathParts[-2:], '/') : trimmed
endfunction

let g:unite_force_overwrite_statusline = 0
let g:vimfiler_force_overwrite_statusline = 0
let g:vimshell_force_overwrite_statusline = 0

" Get rid of ^M chars after pasting
" :%s/\r//g

" disable case keybinds
xnoremap u <Nop>
xnoremap U <Nop>

" fzf
" Keybinding for fuzzy file search

let g:fzf_exclude_globs = ['.git']

function! s:UpdateFzfCommand() abort
    let l:globs = ''

    for glob in g:fzf_exclude_globs
        let l:globs .= ' --glob "!' . glob . '"'
    endfor

    let $FZF_DEFAULT_COMMAND = 'rg --files --hidden' . l:globs
    " let $FZF_DEFAULT_COMMAND .= ' --preview "batcat --style=numbers --color=always --line-range=:500 {}"'
endfunction

call s:UpdateFzfCommand()

" tab			- mark files for multi-select
" enter			- open selected files as buffers
" ctrl-t		- open selected files in new Vim tabs
" ctrl-x		- open in horizontal split
" ctrl-v		- open in vertical split

nnoremap <C-p> :Files<CR>
" nnoremap <C-f> :Lines<CR>
" nnoremap <C-b> :Buffers<CR>
" Search symbols across the project
nnoremap <C-t> :Tags<CR>
" Search symbols in current buffer (file)
nnoremap <C-b> :BTags<CR>

" Search text across the project
nnoremap <leader>fg :Rg<Space>

let g:fzf_layout = { 'window': { 'width': 1.0, 'height': 1.0, 'border': 'none' } }
let g:fzf_vim = {}
let g:fzf_vim.preview_window = ['up:50%']

" command! -bang -nargs=* Tags
"     \ call fzf#vim#tags('', fzf#vim#with_preview(), <bang>0)

" ctags -R .

" vim-tmux-navigator configuration
let g:tmux_navigator_no_mappings = 1
nnoremap <C-j> :TmuxNavigateDown<CR>
nnoremap <C-h> :TmuxNavigateLeft<CR>
nnoremap <C-k> :TmuxNavigateUp<CR>
nnoremap <C-l> :TmuxNavigateRight<CR>

tnoremap <C-h> <C-\><C-n><C-w>h
tnoremap <C-j> <C-\><C-n><C-w>j
tnoremap <C-k> <C-\><C-n><C-w>k
tnoremap <C-l> <C-\><C-n><C-w>l
tnoremap <Esc> <C-\><C-n>

" tnoremap <C-n> <C-\>

" " Normal mode
" nnoremap <C-M-h> :TmuxNavigateLeft<CR>
" nnoremap <C-M-j> :TmuxNavigateDown<CR>
" nnoremap <C-M-k> :TmuxNavigateUp<CR>
" nnoremap <C-M-l> :TmuxNavigateRight<CR>

" " Visual mode
" vnoremap <C-M-h> :TmuxNavigateLeft<CR>
" vnoremap <C-M-j> :TmuxNavigateDown<CR>
" vnoremap <C-M-k> :TmuxNavigateUp<CR>
" vnoremap <C-M-l> :TmuxNavigateRight<CR>

" " Insert mode
" inoremap <C-M-h> <Esc>:TmuxNavigateLeft<CR>i
" inoremap <C-M-j> <Esc>:TmuxNavigateDown<CR>i
" inoremap <C-M-k> <Esc>:TmuxNavigateUp<CR>i
" inoremap <C-M-l> <Esc>:TmuxNavigateRight<CR>i

" " Terminal mode
" tnoremap <C-M-h> <C-\><C-n>:TmuxNavigateLeft<CR>
" tnoremap <C-M-j> <C-\><C-n>:TmuxNavigateDown<CR>
" tnoremap <C-M-k> <C-\><C-n>:TmuxNavigateUp<CR>
" tnoremap <C-M-l> <C-\><C-n>:TmuxNavigateRight<CR>

" search next/prev and center it
nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap # #zzzv
nnoremap * #zzzv

" vim-sneak
let g:sneak#s_next = 1
let g:sneak#label = 1

map s <Plug>Sneak_s
map S <Plug>Sneak_S
map f <Plug>Sneak_f
map F <Plug>Sneak_F

" nnoremap <C-f> yl:normal f<C-r>0<CR>
" nnoremap <C-F> yl:normal F<C-r>0<CR>

" f/t  → tiny movement (single char)
" s    → medium teleport (2 chars)
" /    → full search

" keep capslock as fn1 and do esc mode fn1 + w which will be ctrl+w for othernkeyboar

" ag.vim
" Used to searching for words in files fast
" Need this to ag
" brew install the_silver_searcher
" nnoremap <C-h> :Ag<CR>
"
" runs immediately over word
" nnoremap <C-g> :silent Ag<CR>
"
" prompts for pattern in cwd
" nnoremap <C-g>g :Ag<Space>

" function! AgCursorWord()
"     execute 'Ag ' . expand('<cword>')
" endfunction
" nnoremap <C-g> :call AgCursorWord()<CR>

function! RgCursorWord()
    execute 'Rg ' . expand('<cword>')
endfunction
nnoremap <C-g> :call RgCursorWord()<CR>

" MAPPINGS AND SETTINGS VIM"
set relativenumber
set number

set nopaste
" highlight Visual guifg=#FFFFFF guibg=#111111

" Tabs
nnoremap <Tab> <Nop>

" acts as C-; and C-'
" when in tmux
nnoremap <C-^> :tabnext<CR>
nnoremap <C-_> :tabprevious<CR>
" when not in tmux
nnoremap <Char-0x1e> :tabprevious<CR>
nnoremap <Char-0x1f> :tabnext<CR>

" Buffers (jump list style)
" Disable tab in normal mode (vim thinks C-I is tab)
nnoremap <C-I> <Nop>
" jump forward 
nnoremap <C-I> <C-I> 
" jump back 
nnoremap <C-O> <C-O>

" add in C-9 in insert mode to go to back of sentence
" and also C-0 to go back to front of sentence

nnoremap <leader>ve :VimtexErrors<CR>
" :VimtexErrors				- open vimtex errors
" :copen					- open quickfix window
" :cclose					- close quickfix window
" :cnext					- next error
" :cprev					- prev error
" :cc

" " LaTex General/Math
inoremap ,6 ^{}<Left>
inoremap ,- _{}<Left>

inoremap ,hm \myhrule{1em}
inoremap ,fr \frac{}{}<Left><Left><Left>
inoremap ,su \sum_{}^{}<Left><Left><Left>
inoremap ,in \int_{}^{}<Left><Left><Left><Left>
inoremap ,bm \binom{}{}<Left><Left><Left>
inoremap ,ts \times
inoremap ,ck \check{}<Left>
inoremap ,wh \widehat
inoremap ,ma \max_{}<Left>
inoremap ,mi \min_{}<Left>
"do a keybind for \tilde

inoremap ,ri \right
inoremap ,le \left
inoremap ,\| \left\|  \right\|<Left><Left><Left><Left><Left><Left>
inoremap ,( \left(  \right)<Left><Left><Left><Left><Left><Left>
inoremap ,9 \left(  \right)<Left><Left><Left><Left><Left><Left><Left><Left>
inoremap ,[ \left[  \right<Left><Left><Left><Left><Left><Left><Left><Left>
inoremap ,{ \left\{  \right\}<Left><Left><Left><Left><Left><Left><Left><Left>
" :nnoremap <Enter> o<Esc>

inoremap ,b( \Big(  \Big)<Left><Left><Left>
inoremap ,b9 \Big(  \Big)<Left><Left><Left>
inoremap ,b[ \Big[  \Big]<Left><Left><Left>
inoremap ,b{ \Big\{  \Big\}<Left><Left><Left>
inoremap ,ss \subsection*{}<Left>
inoremap ,pg \paragraph{<Left>
inoremap ,tt \text{}<Left>
inoremap ,tl \texttt{}<Left>
inoremap ,it \textit{}<Left>
inoremap ,tm \item
inoremap ,im \item
inoremap ,pb \pbreak
inoremap ,np \newpage
inoremap ,ud \underline{
inoremap ,em ---

" ) can be replaced with anything, ex: . to make a. instead of a)
inoremap ,ba \begin{enumerate}[label=\alph*)]<CR><CR>\end{enumerate}<Esc>kA
inoremap ,bA \begin{enumerate}[label=\Alph*)]<CR><CR>\end{enumerate}<Esc>kA
inoremap ,be \begin{enumerate}<CR><CR>\end{enumerate}<Esc>kA
inoremap ,bi \begin{itemize}<CR><CR>\end{itemize}<Esc>kA
inoremap ,bq \begin{quote}<CR><CR>\end{quote}<Esc>kA
inoremap ,br \begin{center}<CR><CR>\end{center}<Esc>kA
inoremap ,bv \begin{verbatim}<CR><CR>\end{verbatim}<Esc>kA
inoremap ,cb \begin{tcolorbox}<CR><CR>\end{tcolorbox}<Esc>kA
inoremap ,eq \begin{equation*}<CR><CR>\end{equation*}<Esc>kA
inoremap ,bl \begin{multicols}{1}<CR><CR>\end{multicols}<Esc>kA
inoremap ,ar \begin{array}<CR><CR>\end{array}<Esc>kA
inoremap ,an \begin{align*}<CR><CR>\end{align*}<C-o>k
inoremap ,bc \begin{inlinecode}<CR><CR>\end{inlinecode}<C-o>k
" inoremap ,tb \textbf{}<Left>
inoremap ,fx \fbox{}<Left>
inoremap <C-a> \textbf{
inoremap <C-z> {
inoremap <C-x> }
inoremap ,ub \underbrace{}_{}<Left><Left><Left><Left>
inoremap ,ob \overbrace{}^{}<Left><Left><Left><Left>
inoremap ,pa \partial
inoremap ,vp \vspace{}<Left>
inoremap ,vb \verb\|\|<Left>
inoremap ,vo \vocab{
inoremap ,tf \therefore
inoremap ,bo \boxednote{<CR><CR>}<Esc>kA
inoremap ,ce \centering

inoremap ,^Q <Esc>
"<CR> is a carriage return in vim

" ----- Lowercase -----
inoremap ,al  \alpha
inoremap ,bt  \beta
inoremap ,ga  \gamma
inoremap ,da  \delta
inoremap ,ep \epsilon
inoremap ,ve \varepsilon
inoremap ,za  \zeta
inoremap ,th  \theta
inoremap ,ia  \iota
inoremap ,ka  \kappa
inoremap ,la  \lambda
inoremap ,m  \mu
inoremap ,n  \nu
inoremap ,x  \xi
inoremap ,p  \pi
inoremap ,rh  \rho
inoremap ,sa  \sigma
inoremap ,ta \tau
inoremap ,un  \upsilon
inoremap ,ph \phi
inoremap ,ch \chi
inoremap ,ps \psi
inoremap ,oa  \omega

" ----- Variants -----
inoremap ,vf \varphi
inoremap ,vk \varkappa
inoremap ,vr \varrho
inoremap ,vs \varsigma

" ----- Capitals that exist in LaTeX -----
inoremap ,G \Gamma
inoremap ,D \Delta
inoremap ,T \Theta
inoremap ,L \Lambda
inoremap ,X \Xi
inoremap ,P \Pi
inoremap ,S \Sigma
inoremap ,U \Upsilon
inoremap ,F \Phi
inoremap ,C \Chi
inoremap ,Y \Psi
inoremap ,O \Omega

inoremap ,nb \nabla

inoremap ,bs \boldsymbol{}<Left>
inoremap ,bf \mathbf{}<Left>
inoremap ,bb \mathbb{}<Left>
inoremap ,ca \mathcal{}<Left>
inoremap ,rm \mathrm{}<Left>

inoremap ,4 $$<Left>
" inoremap ,\ \[  \]<Left><Left><Left>
inoremap ,\ \[<CR>\]<Esc>O

inoremap ,sn \sin{}<Left>
inoremap ,cs \cos{}<Left>
inoremap ,lo \log{}<Left>
inoremap ,as \arcsin{}<Left>
inoremap ,ac \arccos{}<Left>
inoremap ,at \arctan{}<Left>

inoremap ,deg ^\circ
inoremap ,cu ^\circ\mathrm{C}
inoremap ,fa ^\circ\mathrm{F}

inoremap ,lw \leftarrow
inoremap ,rw \rightarrow

" LaTex math visual
nnoremap ,im F$lvf$h
nnoremap ,am F$vf$
nnoremap ,iM F\[lvf\]h
nnoremap ,aM F\[vf\]

vnoremap ,im <Esc>F$lvf$h
vnoremap ,am <Esc>F$vf$
vnoremap ,iM <Esc>F\[lvf\]h
vnoremap ,aM <Esc>F\[vf\]

" maybe delete the % if causing problems
nnoremap ,gm F\vf{%
vnoremap ,gm F\vf{%
nnoremap gm %
vnoremap gm %

" latex refs
" \label{sec:intro}                         - create label
" \ref{sec:intro}                           - reference label number
" \hyperref[sec:intro]{words as label}      - clickable custom text
"
function! ShowWORD()
    let word = expand('<cWORD>')

    " -------- BEGIN itemize CASE --------
    if word =~ '^\\begin{itemize}'
        let depth = 0
        let lnum = line('.')

        while lnum < line('$')
            let lnum += 1
            let line = getline(lnum)

            if line =~ '\\begin{itemize}'
                let depth += 1
            elseif line =~ '\\end{itemize}'
                if depth == 0
                    let col = match(line, '\\')
                    call cursor(lnum, col + 1)
                    return
                endif
                let depth -= 1
            endif
        endwhile

        echo "No matching \\end found"
        return

    " -------- END itemize CASE --------
    elseif word =~ '^\\end{itemize}'
        let depth = 0
        let lnum = line('.')

        while lnum > 1
            let lnum -= 1
            let line = getline(lnum)

            if line =~ '\\end{itemize}'
                let depth += 1
            elseif line =~ '\\begin{itemize}'
                if depth == 0
                    let col = match(line, '\\')
                    call cursor(lnum, col + 1)
                    return
                endif
                let depth -= 1
            endif
        endwhile

        echo "No matching \\begin found"
        return
	
	" -------- BEGIN verbatim CASE --------
	elseif word =~ '^\\begin{verbatim}'
		let depth = 0
		let lnum = line('.')

		while lnum < line('$')
			let lnum += 1
			let line = getline(lnum)

			if line =~ '\\begin{verbatim}'
				let depth += 1
			elseif line =~ '\\end{verbatim}'
				if depth == 0
					let col = match(line, '\\')
					call cursor(lnum, col + 1)
					return
				endif
				let depth -= 1
			endif
		endwhile

		echo "No matching \\end found"
		return

	" -------- END verbatim CASE --------
    elseif word =~ '^\\end{verbatim}'
        let depth = 0
        let lnum = line('.')

        while lnum > 1
            let lnum -= 1
            let line = getline(lnum)

            if line =~ '\\end{verbatim}'
                let depth += 1
            elseif line =~ '\\begin{verbatim}'
                if depth == 0
                    let col = match(line, '\\')
                    call cursor(lnum, col + 1)
                    return
                endif
                let depth -= 1
            endif
        endwhile

        echo "No matching \\begin found"
        return

    endif
endfunction

nnoremap <C-f> :call ShowWORD()<CR>
vnoremap <C-f> :call ShowWORD()<CR>

nnoremap csl :set cursorline! \| echo "cursorline: " . (&cursorline ? "ON" : "OFF")<CR>
nnoremap csc :set cursorcolumn! \| echo "cursorcolumn: " . (&cursorcolumn ? "ON" : "OFF")<CR>

" \begin{itemize}
" \begin{itemize}
" \end{itemize}
" \end{itemize}

" doesnt work cause matchpairs needs asymmetric chars, so not $
" set matchpairs+=$:$

" do C-backspace to delete in insert mode and normal mode
" something like 
" " Normal mode: Ctrl+Backspace acts like d
" nnoremap <C-H> d

" " Insert mode: Ctrl+Backspace deletes previous word
" inoremap <C-H> <C-W>

" Clipboard "
set clipboard=unnamedplus
" Gets rid of blackhole copying from pasting
vnoremap p "_dP
nnoremap x "_x
nnoremap X "_X
nnoremap d "_d

" Map Ctrl+s to save the file
nnoremap <C-s> :w<CR>
nnoremap <leader>w :w<CR>

" Highlights "
" highlight Visual ctermbg=black guibg=black

" window "
set splitbelow
set splitright
set noswapfile
				
" --- marks ---
nnoremap <leader>m :marks<CR>
nnoremap <leader>M :SignatureToggle<CR>
nnoremap ' `
" nnoremap m `

function! JumpToExactMark()
  let c = nr2char(getchar())   " get the mark letter
  execute "normal! `" . c . "zz"
endfunction

nnoremap m :call JumpToExactMark()<CR>

function! SetMark()
  let c = nr2char(getchar())

  " set mark
  execute 'normal! m' . c

  " refresh vim-signature
  execute 'SignatureRefresh'
endfunction

nnoremap M :call SetMark()<CR>

" ma       Set a mark 'a' at the current cursor position (lowercase = local)
" mA       Set a mark 'A' at current position (uppercase = global, persists across files)

" 'a       Jump to the line of mark 'a' (local)
" `a       Jump to the exact cursor position of mark 'a' (line + column)
" 'A       Jump to global mark 'A' in another file
" `"       Jump to last exit position (where you left the file)

" ``       Jump to previous cursor position (two backticks)
" '.       Jump to last edit
" `^       Jump to last insert position

" terminal splits
nnoremap <leader>H :leftabove vert term<CR>
nnoremap <leader>L :rightbelow vert term<CR>
nnoremap <leader>J :belowright term<CR>
nnoremap <leader>K :aboveleft term<CR>

" Open terminal splits using Shift + H/J/K/L (rather do something else)
" nnoremap <C-S-H> :leftabove vert term<CR>
" nnoremap <C-S-L> :rightbelow vert term<CR>
" nnoremap <C-S-J> :belowright term<CR>
" nnoremap <C-S-K> :aboveleft term<CR>

inoremap <C-h> <Left>
inoremap <C-j> <Down>
inoremap <C-k> <Up>
inoremap <C-l> <Right>

" inoremap <C-w> <Esc>
" tnoremap <C-w> <C-\><C-n>
" vnoremap <C-w> <Esc>
" nnoremap <C-w> <Esc>

nnoremap <leader>v <C-q>
inoremap <C-q> <Esc>
tnoremap <C-q> <C-\><C-n>
vnoremap <C-q> <Esc>
nnoremap <C-q> <Esc>

" better
tnoremap <C-q> <Esc><C-\><C-n>

silent! nunmap <leader>h
silent! nunmap <leader>j
silent! nunmap <leader>k
silent! nunmap <leader>l

nnoremap <leader>h :topleft split<CR>
nnoremap <leader>j :botright split<CR>
nnoremap <leader>k :topleft vsplit<CR>
nnoremap <leader>l :botright vsplit<CR>

" Resize splits with Alt + Shift + Arrows
nnoremap <M-S-Up>    :resize -2<CR>
nnoremap <M-S-Down>  :resize +2<CR>
nnoremap <M-S-Right> :vertical resize +2<CR>
nnoremap <M-S-Left>  :vertical resize -2<CR>

" Tabs "
filetype on
filetype plugin indent on
set expandtab
set shiftwidth=4
set tabstop=4
set softtabstop=4

" set shiftwidth=4
" set tabstop=4
" set softtabstop=4

function! ToggleIndent()
  if &shiftwidth == 2 
    set shiftwidth=4 
    set tabstop=4
    set softtabstop=4
  else
    set shiftwidth=2
    set tabstop=2
    set softtabstop=2
  endif
  echo 'Indent width: ' . &shiftwidth
endfunction

nnoremap <leader>iw :call ToggleIndent()<CR>

set nolist
" set listchars=tab:→\ ,trail:·,eol:↲,nbsp:␣
set listchars=space:·,tab:»·,trail:·
nnoremap <leader>tt :set list!<CR>

" Shift lines up s theand down in visual mode (selected lines)
vnoremap <S-k> :move '<-2<CR>gv
vnoremap <S-j> :move '>+1<CR>gv

" Shift lines left and right in visual mode (selected lines)
vnoremap <S-h> <gv
vnoremap <S-l> >gv

nnoremap 9 $
vnoremap 9 $
onoremap 9 $

" just do d9
" nnoremap dt9 dt$

nnoremap D "_dd
nnoremap dl "_dd
nnoremap C cc
nnoremap cl cc
vnoremap d "_d
nnoremap d "_d
vnoremap d "_d

" explicit deletion
nnoremap d9 d$
nnoremap d0 d0

" nnoremap H ^
" nnoremap L $

set cursorline
" set termguicolors
syntax on

" syntax enable

" Correct :Grep command that runs silently and opens quickfix
" command! -nargs=+ Grep execute 'silent! grep! <q-args>' | execute 'copen'

" set grepprg=rg\ --vimgrep\ --smart-case
" set grepformat=%f:%l:%c:%m
" command! -nargs=+ Grep silent execute 'grep! ' . <q-args> | copen | redraw!

nnoremap <leader>uv :e ~/.vimrc<CR>
nnoremap <leader>uV :source ~/.vimrc<CR>

nnoremap <leader>uz :e ~/.config/zathura/zathurarc<CR>

nnoremap <leader>ug :e ~/.git_tips<CR>

nnoremap <leader>ut :e ~/.tmux.conf<CR>
nnoremap <leader>uT :call setreg('+', 'tmux source-file ~/.tmux.conf')<CR>

nnoremap <leader>uh :e ~/.config/hypr/<CR>
nnoremap <leader>uk :e ~/.config/kitty/kitty.conf<CR>

nnoremap <leader>ub :e ~/.bashrc<CR>
nnoremap <leader>uB :source ~/.bashrc<CR>

let g:netrw_winsize = 30

nnoremap <C-n> :call ToggleEx()<CR>
" nnoremap <C-n> :Lexplore<CR>

function! ToggleEx()
  if &filetype ==# 'netrw'
    buffer #
    return
  else
  endif

  let l:file = expand('%t')

  Ex

  call search('\V' . escape(l:file, '\'))
  normal! zz
  nohlsearch
endfunction

nnoremap cc ?/$<CR>

" turn to 0 to make it cwd
let g:netrw_keepdir = 1
let g:netrw_banner = 0

" netrw_liststyle options:
" 0 = Thin  - simple one-file-per-line list (default)
" 1 = Long  - filename + file size + date
" 2 = Wide  - multiple files per line, column layout
" 3 = Tree  - NERDTree-style expandable tree
let g:netrw_liststyle = 1

" netrw_browse_split options (where files open on Enter):
" 0 = same window (replaces netrw)
" 1 = horizontal split
" 2 = vertical split
" 3 = new tab
" 4 = previous window (most like NERDTree side panel)
let g:netrw_browse_split = 0
" let g:netrw_winsize = '50%'

autocmd FileType netrw nnoremap <buffer> <C-h> <C-w>h
autocmd FileType netrw nnoremap <buffer> <C-j> <C-w>j
autocmd FileType netrw nnoremap <buffer> <C-k> <C-w>k
autocmd FileType netrw nnoremap <buffer> <C-l> <C-w>l
autocmd FileType netrw setlocal number relativenumber

function! NetrwCollapseAll()
  if exists('g:netrw_treedict')
    unlet g:netrw_treedict
  endif
  let cwd = getcwd()
  bunload
  execute 'Explore' cwd
endfunction

augroup netrw_maps
    autocmd!
    autocmd FileType netrw nmap <buffer> cd gn
    autocmd FileType netrw nmap <buffer> cc <CR>
    autocmd FileType netrw nmap <buffer> cC  :call NetrwCollapseAll()<CR>
	autocmd FileType netrw nmap <buffer> nf %
	autocmd FileType netrw nmap <buffer> nd d
augroup END

" look at previous commands
nnoremap c; q:

cnoremap <C-q> <Esc>
" inoremap jj <Esc><Right>
inoremap <C-s> <Nop>

set grepprg=rg\ --vimgrep\ --smart-case
set grepformat=%f:%l:%c:%m
command! -nargs=+ Grep silent execute 'grep! ' . <q-args> | copen | redraw!

" --- tags ---
set tags=./tags;,tags;
" :echo tagfils()
" gen ctags rel path
nnoremap <leader>cT :!ctags -R .<CR>
" gen ctags absolute path
nnoremap <leader>ct :!ctags -R -f tags --sort=yes --tag-relative=no "$(pwd)"<CR>

nnoremap <leader>ts :tselect<Space>
" :tselect <tag_name>               - search menu for tags
" C-]                               - goto first tag
" :tag <tag>                        - to search for it

" generate ctags based on pwd
" noremap <leader>ct :!ctags -R .<CR>
nnoremap <leader>x :copen<CR>
nnoremap <leader>ff :find 
nnoremap <leader>fg :Grep 
" nnoremap <leader>cd :cd 

syntax enable

" " Optional overrides after loading the scheme
autocmd ColorScheme gruvbox hi Comment ctermfg=grey

" gets rid of bg color
highlight Normal guibg=NONE ctermbg=NONE
" highlight SignColumn guibg=NONE ctermbg=NONE
" highlight LineNr guibg=NONE ctermbg=NONE
" highlight FoldColumn guibg=NONE ctermbg=NONE
" highlight VertSplit guibg=NONE ctermbg=NONE
" highlight StatusLine guibg=NONE ctermbg=NONE
" highlight StatusLineNC guibg=NONE ctermbg=NONE

set mouse=a
" set ttymouse=

" Disable Ctrl+S in insert mode completely
" iunmap <C-s>


" set list
" set listchars=tab:▸\ ,trail:·,extends:>,precedes:<,space:·
" set list
" set listchars=eol:┊,tab:┊-,trail:·
" hi whitespacewarning guibg=orange ctermbg=red
" match whitespacewarning /\t\|\s\+$/

" tabs
nnoremap <leader>n :tabnew<CR>
nnoremap <leader>s :tab split<CR>

nnoremap <leader>1 1gt
nnoremap <leader>2 2gt
nnoremap <leader>3 3gt
nnoremap <leader>4 4gt
nnoremap <leader>5 5gt
nnoremap <leader>6 6gt
nnoremap <leader>7 7gt
nnoremap <leader>8 8gt
nnoremap <leader>9 9gt
nnoremap <leader>0 :tablast<CR>

" let g:tab_mode = 0
" let g:tab_timer = -1

" function! TabUnlock(timer)
"     let g:tab_mode = 0
" 	let g:tab_timer = -1
"     echo "Tab unlock"
" endfunction

" function! TabLock()
"     let g:tab_mode = 1
"     echo "Tab lock (3s)"

"     " reset timer if already running
"     if g:tab_timer != -1
"         call timer_stop(g:tab_timer)
"     endif

"     let g:tab_timer = timer_start(3000, function('TabUnlock'))
" endfunction

" function! GoTab(n)
"     execute a:n . "tabn"
" endfunction

" function! HandleTabKey(n)
"     call GoTab(a:n)
" endfunction

" nnoremap <Tab> :call TabLock()<CR>

" nnoremap <expr> 1 g:tab_mode ? ":call HandleTabKey(1)<CR>" : "1"
" nnoremap <expr> 2 g:tab_mode ? ":call HandleTabKey(2)<CR>" : "2"
" nnoremap <expr> 3 g:tab_mode ? ":call HandleTabKey(3)<CR>" : "3"
" nnoremap <expr> 4 g:tab_mode ? ":call HandleTabKey(4)<CR>" : "4"
" nnoremap <expr> 5 g:tab_mode ? ":call HandleTabKey(5)<CR>" : "5"
" nnoremap <expr> 6 g:tab_mode ? ":call HandleTabKey(6)" : "6"
" nnoremap <expr> 7 g:tab_mode ? ":call HandleTabKey(7)" : "7"
" nnoremap <expr> 8 g:tab_mode ? ":call HandleTabKey(8)" : "8"
" nnoremap <expr> 9 g:tab_mode ? ":call HandleTabKey(9)" : "9"

" ---------------------------

" find and replace
nnoremap <leader>r :%s/
vnoremap <leader>r :s/
" :%s/foo/bar/g       " g = replace all matches on a line
" :%s/foo/bar/c       " c = confirm each replacement
" :%s/foo/bar/gi      " g + i = replace all, ignore case
" :%s/foo/bar/gc      " g + c = replace all, confirm each
" :%s/foo/bar/gci     " g + c + i = replace all, confirm, ignore case
" :%s/foo/bar/i       " i = ignore case for first match per line
" :%s/foo/bar/I       " I = match case exactly (override ignorecase)
" :%s/foo/bar/n       " n = report number of matches only, no change
" :%s/foo/bar/e       " e = suppress errors (no 'pattern not found')
" :%s/foo/bar/p       " p = print each line after change
" :%s/foo/bar/#       " # = print each line after change (alternate)
" :%s/foo/bar/r       " r = replace one char only (rare)
" :%s/foo/bar/u       " u = undo as one block
" :%s/foo/bar/\=expr  " \=expr = use expression to compute replacement
" :%s/foo/bar/\~/     " \~ = toggle case of replaced text
"
" | Command   | Meaning               |
" | --------- | --------------------- |
" | `:%s`     | whole file            |
" | `:1,$s`   | same as `%s`          |
" | `:'<,'>s` | visual selection only |
" | `:.,$s`   | current line → bottom |
" | `:1,.s`   | top → current line    |
" ---------------------------

" sql ft (bs key to gain back C-c)
let g:ftplugin_sql_omni_key = '<C-j>'

set timeout
set ttimeoutlen=0
set timeoutlen=500 " default is 1000 ms 
" set notimeout " breaks esc 

" multiline (multi line) comment
inoremap ,/ /**/<Esc><Left>i

nnoremap zu zz14<C-e>

" -- recording --
" disable recording
" nnoremap q <Nop>
" vnoremap q <Nop>
"
" i maybe like recording
" do qa to record a seq of keys
" then ra to replay macro
" press q to record then attach it to a keybind
nnoremap r @ 

" Map qd as Esc in all modes
" " nnoremap qd <Esc>
" inoremap qd <Esc>
" vnoremap qd <Esc>
" xnoremap qd <Esc>
" snoremap qd <Esc>
" onoremap qd <Esc>

" inoremap <A-q> <Esc>
" vnoremap <A-q> <Esc>
" xnoremap <A-q> <Esc>
" snoremap <A-q> <Esc>
" onoremap <A-q> <Esc>

" enable if you want C-a or C-x to also
" increment/decrement letters instead of #s only
" set nrformats+=alpha

" I hit this a lot; begone background (fg fix)
nnoremap <C-Z> <Nop>
inoremap <C-Z> <Nop>
vnoremap <C-Z> <Nop>
cnoremap <C-Z> <Nop>
tnoremap <C-Z> <Nop>

" date and time
inoremap <C-d> <C-R>=strftime("%Y-%m-%d")<CR>
inoremap <C-t> <C-R>=strftime("%H:%M:%S")<CR>

command! Date put=strftime('%Y-%m-%d')
command! Timestamp put=strftime('%Y-%m-%d %H:%M:%S')

inoremap ,date <C-R>=strftime("%Y-%m-%d")<CR>
inoremap ,time <C-R>=strftime("%Y-%m-%d %H:%M:%S")<CR>

" toggle captilization
nnoremap <C-z> ~h
vnoremap <C-z> g~

" nnoremap <C-z> u
" inoremap <C-z> <C-o>u

nnoremap <leader>\ :noh<CR>
" nnoremap <Esc><Esc> :confirm bd<CR>
" nnoremap <Esc><Esc> :confirm tabclose<CR>
nnoremap <leader>q :confirm close<CR>

" nathanaelkane/vim-indent-guides
" let g:indent_guides_enable_on_vim_startup = 1
" let g:indent_guides_start_level = 1
" let g:indent_guides_guide_size = 1
" let g:indent_guides_draw_blank = 0
" let g:indent_guides_auto_colors = 0

" nnoremap <leader>bd :set background=dark<CR>
" nnoremap <leader>bl :set background=light<CR>

" ---------- Helpful vim shortcuts ----------

" 1. Cursor pointer control
"
" g; and g, to move forward and backward through edit locations
" Ctrl+i and Ctrl+o to move forward and backward through the jump list
" `` and '' to swap between the last jump list positions
"
" zz - to move pov in middle of screen
" zt - to move pov in top of screen
"
" :%s/old/new/g       Replace all occurrences of 'old' with 'new' in entire file
" :s/old/new/g        Replace all occurrences of 'old' with 'new' in current line
" :%s/old/new/gi      Replace all occurrences, case-insensitive, entire file
" :%s/old/new/gc      Replace all occurrences with confirmation prompt
" :10,20s/old/new/g   Replace between lines 10 and 20

" -- Confirmation in gc mode --
" y    Yes, replace this match
" n    No, skip this match
" a    Replace all remaining without asking
" q    Quit substitution
" l    Replace this and quit

" -- Visual mode replace --
" 1. Select text in visual mode (v)
" 2. Press ':'
" 3. Type s/old/new/g and Enter

" . - Repeat last substitution command

" ce - when you want to replace the rest of a word.
" cw - when editing mid-word OR editing whitespace.
"
" ciw  - change word under cursor; enter insert mode
" caW  - change around WORD; includes surrounding whitespace, enter insert mode
" ci(  - change inside parentheses
" ca(  - change around parentheses (includes the parentheses)
" cib  - change inside parentheses (balanced)
" ci{  - change inside braces
" ca{  - change around braces (includes the braces)
" ci[  - change inside brackets
" ca[  - change around brackets (includes the brackets)
" ci"  - change inside double quotes
" ca"  - change around double quotes (includes the quotes)
" ci'  - change inside single quotes
" ca'  - change around single quotes (includes the quotes)

" v/d/c + iW - highlights strictly word sep by spaces

" viW  - visually select word under cursor lhs space, rhs space
" viw  - visually select word under cursor
" vaw  - visually select a word (includes surrounding whitespace)
" diw  - delete word under cursor; stay in normal mode
" diW  - delete WORD (to surrounding whitespace)
" dw   - delete from cursor to end of word

" vii  - visually select current indent block
" cii  - change current indent block
" dii  - delete current indent block
" cai  - change around indent block (includes the surrounding indent)

" c - change (delete text, then enter insert mode)
" d - delete (delete text, stay in normal mode)
" v - visual select (highlight text)
" y - yank (copy text)
" p - paste yanked or deleted text

" c and d are basically the same, c moves you into insert mode
" i vs a - 'i' = inside the object, 'a' = around the object (includes delimiters)
" this can be used with c, d, v, y, etc.
"
" d$						- delete from cursor to end of line

" ctrl+q					- gives visual block (i.e. like duplicated cursors) 
" v + ctrl+q				- gives column block selection
"
" ctrl + d					- scroll down with key
" ctrl + u					- scroll up with key
" Shift + w					- move to next continuous word
" Shift + e					- move to next end of continuous word (basically like w/b/e but can
" just to next whitespace)
" ge						- go to prev end of word
"
" f + character				- targeted character jumps
" ;							- to go to next instance of target
" ,							- to go back to previous instance
"
" v + i + b - visual inside block
" v + i " - visual inside quotes
" v + i + [ - visual inside bracket, etc
" v + i + { - visual inside braces
"
" v + a + ... - visual around it
"
" / + word - search for word
" * - search for word in cursor
"
" ctrl + q + I + type your changes + esc + esc - gives you multiple line
" change for insertion (visual block mode)
"
" " ctrl + q + x - gives you multiple line
" change for deletion (visual block mode)
"
" " ctrl + q + I + type your changes + esc + esc - gives you multiple line
" change for insertion (visual block mode)
"
" shift + d - delete till the end of line
" shift + c to delete whole line and go into insert mode
"
" d + f + character - delets from cursor up to character inclusive
" or can do : dF, df, cf, cF, ct, cT, etc

" ylp or ylP - dup char under cursor and place
 
" f + char - jump forward to first occurence of char and jumps on char 
" F + char - jump to first occurence of char and jumps on char
" t + char - jump forward to first occurence of char and jumps on before char
" T + char - jump to first occurence of char and jumps on before char
"
" can do v + f + char, c + f + char, d + f + char, r + f + char, etc
" to go from cursor to char for whatever operation!

" d + number + hjkl -> deletes number rows
" d + hjkl -> deletes whatever hjkl from cursor 

" maybe in the future make my own plugin for jumps back n forth !!!
" nnoremap <leader>y :call JumpLatexEnv()<CR>
" function! JumpLatexEnv()
"   let l:line = getline('.')
"   if l:line =~ '\\begin{'
"     let l:env = matchstr(l:line, '\\begin{\zs[^}]*')
"     execute 'normal! /\\end{' . l:env . '}<CR>'
"   elseif l:line =~ '\\end{'
"     let l:env = matchstr(l:line, '\\end{\zs[^}]*')
"     execute 'normal! ?\\begin{' . l:env . '}<CR>'
"   endif
" endfunction

" Ctrl+a increments number under cursor
" Ctrl+x decrements number under cursor
"
" yy yanks whole line
" yl yanks 1 char 
" y$ yanks to end of line 
" yw yanks work
" yW yanks work from space to space


" Offsets for /pattern searches in Vim
" /pattern/s      -> move to start of match
" /pattern/e      -> move to end of match

" /pattern/s+1    -> 1 char after start of match
" /pattern/s-1    -> 1 char before start of match

" /pattern/e+1    -> 1 char after end of match
" /pattern/e-1    -> 1 char before end of match

" /pattern/s+N    -> N chars after start of match
" /pattern/s-N    -> N chars before start of match

" /pattern/e+N    -> N chars after end of match
" /pattern/e-N    -> N chars before end of match

" /pattern/b+1    -> same as /s+1 (b = beginning of match)
" /pattern/b-1    -> same as /s-1

" /pattern        -> default: cursor at start of match
" ?pattern/e      -> search backward, land at end of match

" Notes:
" - offsets apply when pressing n / N as well
" - prefer /e instead of manual length offsets like /s+7
" - useful for precise cursor placement in repetitive navigation
"
"/\cfoo				-> \c forces the search to ignore case
"
"dt <char>					- delete forwards to char exclusive 
"dT <char>					- delete backwards to char exclusive 
"df <char>					- delete forwards to char inclusive 
"dF <char>					- delete backwards to char inclusive 

"! sends highlighted block through external command

" :sort n      " numeric sort
" :sort u      " unique
" :sort!       " reverse"
"
" pretty print json in vim
" | Command       | Scope          |
" | ------------- | -------------- |
" | `:%!jq .`     | whole file     |
" | `:'<,'>!jq .` | selection only |

" <leader>v9A <input>		- visual block for at end of line
"
" gx						- open url under cursor into browser 
" gf						- open a file under cursor
" gv						- select previous visual

" g Ctrl-a					- increment many lines sequentially
" g Ctrl-x					- decrement many lines sequentially
"
"							captialization (can do a better custom job here)
" guw						- lowercase word
" gUw						- uppercase word
" guu						- lowercase entire line
" gUU   					- uppercase entire line
"
" gU + motion				- transform that range
" gu + motion				- transform that range
"
" g'						- go to the newer change location
" g;						- go to the previous change location
" gi						- place the cursor at the same position where it was left last time in the Insert mode
"
" visual mode + o			- switches cursor pos to top/bottom of selection

" --- future vim custom features ---
" - figure out the filetype you're in, then
"   perform certain actions for that filetype that
"   would be similar across different files but have the same keybind
"   Example: goto end of block line via idention in python, c/c++/java would
"   be maybe have a count of {} and pick the last } line... etc

nnoremap J <C-e>
nnoremap K <C-y>

" hiPairs
highlight link SignatureMarkText GruvboxBlue

" 80 for blue
hi MatchParen ctermfg=135 guifg=#87AFAF

" 80 electric blue
" #D75F5F or 167
" #87AFAF or 109
" #FBAC06 or 214
" #BF55EC or 135
"
let g:hiPairs_enable_matchParen = 1

let g:hiPairs_hl_matchPair = {
\ 'gui'     : 'bold,undercurl',
\ 'guifg'   : '#BF55EC',
\ 'guisp'   : '#BF55EC',
\ 'guibg'   : '#3C3C3C'
\ }

let g:hiPairs_hl_unmatchPair = {
\ 'gui'     : 'bold,undercurl',
\ 'guifg'   : '#D75F5F',
\ 'guisp'   : '#D75F5F',
\ 'guibg'   : '#3C3C3C'
\ }

highlight Comment cterm=NONE gui=NONE
highlight Keyword cterm=NONE gui=NONE
highlight Function cterm=NONE gui=NONE
highlight Identifier cterm=NONE gui=NONE
highlight SignColumn guifg=#87AFAF gui=bold
highlight CursorLineNr guifg=#87AFAF gui=bold
highlight Visual guifg=NONE guibg=#2a547d

set updatetime=150

" du -b file.txt
" du -k file.txt
" du -m file.txt
" du -BG file.txt
" du BT file.txt
" du -h file.txt
"
" if proj uses spaces
" :set expandtab
" :%retab
"
" if proj uses tabs
" :set noexpandtab
" :%retab
"
" eof and \n and ^M issues
setlocal nofixeol
setlocal noeol
" :w

" check with:
" :set fixeol?
" :set eol?

" set fileformats=unix,dos

" linux
" truncate -s -1 <file_name>
" to get rid of last byte
"
" git issues with ^M
" on wsl:
" git config --global core.autocrlf t rue
"
" on windows:
" git config --get core.autocrlf
"
" LF (\n) = unix/linux/macos
" CRLF (\r\n) = windows
"
" to have a newline at eof:
" :set eof
" :set fixeol
" :w
"

nnoremap L :tabn<CR>
nnoremap H :tabp<CR>

" netrw
" t -> open the file in a new tab
" v -> open in a vertical split
" o -> open in a horizontal split
" enter -> open normally

" rg "word"             - search recursively
" rg -i "word"          - case-insensitive
" rg -n "word"          - show line numbers
" rg -in "word"         - case-insensitive + show line numbers
" rg -w "word"          - whole word only
" rg -l "word"          - filenames containing matches
" rg -c "word"          - count matches per file
" rg -v "word"          - lines NOT containing word
" rg -A 3 "word"        - 3 lines after match
" rg -B 3 "word"        - 3 lines before match
" rg -C 3 "word"        - 3 lines of context
" rg -o "word"          - print only matching text
" rg -F "word"          - literal string, no regex
" rg -S "word"          - smart case
" rg --hidden "word"    - include hidden files
" rg --no-ignore "word" - ingore .gitignore rules
" rg -n "test" -g "*.cpp" - only *.cpp files
"
" grep -r "word" .      - recursive search
" grep -ri "word" .     - case-insensitive
" grep -rn "word" .     - line numbers
" grep -rin "word" .    - case-insensitive + show line numbers
" grep -rw "word" .     - whole word only
" grep -rl "word" .     - filenames containg matches
" grep -rL "word" .     - filenames without matches
" grep -rc "word" .     - count matches per file
" grep -rv "word" .     - invert match (lines NOT containing word)
" grep -rA 3 "word" .   - 3 lines after match
" grep -rB 3 "word" .   - 3 lines before match
" grep -rC 3 "word" .   - 3 lines of context around match
" grep -rn --include="*.cpp" "test" . - only *.cpp files
"
" grep -r --include="*.cpp" "word" .
" grep -r --include="*.h" "word" .
" grep -r --exclude="*.log" "word" .

" ?word\c               - the \c tells to ignore case

nnoremap <leader>gs :execute 'find ' . expand('%:t:r:r') . '.cpp'<CR>
nnoremap <leader>gh :execute 'find ' . expand('%:t:r:r') . '.h'<CR>

" fix windows errors on wsl for a file:
" find <file_path> -type f -exec sed -i 's/\r$//' {} +
" -- or --
" find ~/.vim/plugged/conflict-marker.vim -type f -exec dos2unix {} \;

" --- fzf ---
" find . -type f | fzf          - search files with fzf
" git ls-files | fzf            - search git-tracked files
" history | fzf                 - search command history
" ps aux | fzf                  - search processes
" git branch | fzf              - search branches
" --- ---
"
" --- windows ---
" mmsys.cpl for windows
" alt + enter                   - collapse windows terminal tabs
" --- ---
"
"  maybe have c-bm to bold word automatically (entails just doing B or viW
"  then B and E and then the \textbf{ then }
"  - maybe have a way that you can place a value into copy registers to use
"  them on the fly like how the mark mechanism works but for clipboard


" highlight Comment guibg=#404040

nnoremap ,bf ciw\textbf{<C-r>"}<Esc>
nnoremap ,bi ciw\textit{<C-r>"}<Esc>
nnoremap ,bu ciw\underline{<C-r>"}<Esc>
nnoremap ,bt ciw\texttt{<C-r>"}<Esc>

inoremap ,tb \begin{tabular}{c}<CR><CR>\end{tabular}<Esc>kA
nnoremap ,aa ggVGy<C-o><C-o>

nnoremap ,fb /{<CR>
nnoremap ,fe /}<CR>
nnoremap ,f9 /(<CR>
nnoremap ,f0 /)<CR>
inoremap <C-s> <Esc>:w<CR>
vnoremap <C-s> <Esc>:w<CR>

set hlsearch
set incsearch

highlight Search     guifg=#1e1e2e guibg=#404040
highlight IncSearch  guifg=#1e1e2e guibg=#a6e3a1

" #a6e3a1

set wildmenu
set wildoptions=pum
set wildmode=longest:full,full

" enable gtags module
" let g:gutentags_modules = ['ctags', 'gtags_cscope']

" config project root markers.
" let g:gutentags_project_root = ['.root', '.git']

" generate datebases in my cache directory, prevent gtags files polluting my project
" let g:gutentags_cache_dir = expand('~/.cache/tags')

" change focus to quickfix window after search (optional).
" let g:gutentags_plus_switch = 1

" <leader>cs 	Find symbol (reference) under cursor
" <leader>cg 	Find symbol definition under cursor
" <leader>cd 	Functions called by this function
" <leader>cc 	Functions calling this function
" <leader>ct 	Find text string under cursor
" <leader>ce 	Find egrep pattern under cursor
" <leader>cf 	Find file name under cursor
" <leader>ci 	Find files #including the file name under cursor
" <leader>ca 	Find places where current symbol is assigned
" <leader>cz 	Find current word in ctags database
"
" noremap <silent> <leader>gs :GscopeFind s <C-R><C-W><cr>
" noremap <silent> <leader>gg :GscopeFind g <C-R><C-W><cr>
" noremap <silent> <leader>gc :GscopeFind c <C-R><C-W><cr>
" noremap <silent> <leader>gt :GscopeFind t <C-R><C-W><cr>
" noremap <silent> <leader>ge :GscopeFind e <C-R><C-W><cr>
" noremap <silent> <leader>gf :GscopeFind f <C-R>=expand("<cfile>")<cr><cr>
" noremap <silent> <leader>gi :GscopeFind i <C-R>=expand("<cfile>")<cr><cr>
" noremap <silent> <leader>gd :GscopeFind d <C-R><C-W><cr>
" noremap <silent> <leader>ga :GscopeFind a <C-R><C-W><cr>
" noremap <silent> <leader>gz :GscopeFind z <C-R><C-W><cr>

" Where is this symbol used? <leader>cs
" Where is this symbol defined? <leader>cg
" Which functions call this function? <leader>cc
" Which functions does this function call? <leader>cd
" Where is this variable assigned? <leader>ca

set cscopeprg=gtags-cscope
set cscopetag
set cscopequickfix=s-,c-,d-,i-,t-,e-,f-,a-
" if (has('cscope') && filereadable('file_path'))
"     silent! cs add file_path
" endif
autocmd QuickFixCmdPost scopen copen

" appends new results from prev results
" set cscopequickfix=s+,c+,d+,i+,t+,e+,f+,a+

" run cmd from your project root, where gtags exists
" Cscope searches

nnoremap <leader>cs :cs find s <C-R>=expand('<cword>')<CR><CR>:copen<CR>
nnoremap <leader>cg :cs find g <C-R>=expand('<cword>')<CR><CR>:copen<CR>
nnoremap <leader>cc :cs find c <C-R>=expand('<cword>')<CR><CR>:copen<CR>
nnoremap <leader>cd :cs find d <C-R>=expand('<cword>')<CR><CR>:copen<CR>
nnoremap <leader>ct :cs find t <C-R>=expand('<cword>')<CR><CR>:copen<CR>
nnoremap <leader>ce :cs find e <C-R>=expand('<cword>')<CR><CR>:copen<CR>
nnoremap <leader>cf :cs find f <C-R>=expand('<cfile>')<CR><CR>:copen<CR>
nnoremap <leader>ci :cs find i ^<C-R>=expand('<cfile>')<CR>$<CR>:copen<CR>
nnoremap <leader>ca :cs find a <C-R>=expand('<cword>')<CR><CR>:copen<CR>

" Cscope mappings:
" s = Find symbol
" g = Find global definition
" c = Find functions calling this function
" d = Find functions called by this function
" t = Find text string
" e = Find egrep pattern
" f = Find file
" i = Find files including this file
" a = Find assignments to this symbol

nnoremap ]q :cnext<CR>
nnoremap [q :cprev<CR>

function! ToggleRelativeNumber()
    if &relativenumber
        set norelativenumber
    else
        set relativenumber
    endif
endfunction

nnoremap <leader>tr :call ToggleRelativeNumber()<CR>

nnoremap <leader>tb :TagbarToggle<CR>
let g:tagbar_left = 1
let g:tagbar_width = 35

nnoremap ,del \delta

" vim -b <file>             - to open file in binary mode
"
" ::%!xxd                   - show all bytes of lines of code
" example:
" 6e 61 0a                  - 0a = \n (unix)
" 6e 61 0d 0a               - 0d = \r, 0a = \n (dos)
"
" xxd file | tail           - see last line of bytes
" cat -A file
"
" truncate -s -2 file       - truncates the last 2 bytes (ex: \r\n)
" printf '\r\n' >> file     - adds \r\n to eof
"
" ./test.exe --gtest_filter=TestSuiteName.TestName

" open cmd line history
nnoremap c; q:
" open search history for / searches
nnoremap c/ q/
" open search history for ? searches
nnoremap c? q?

" rg -l "test" -g "*.cpp"       - only *.cpp files and just show filepath
" rg --files -g '!Build/**'     - lists file cluding Build dir and its
" children

set fileformats=unix,dos
" Windows C: drive -> use CRLF
autocmd BufNewFile,BufRead /mnt/c/* setlocal fileformat=dos

" ---------------

augroup BlinkCursor
    autocmd!
    autocmd VimEnter * silent !printf '\e[?12h'
    autocmd InsertEnter * silent !printf '\e[?12h'
    autocmd InsertLeave * silent !printf '\e[?12h'
augroup END

" augroup VisualList
"     autocmd!
"     autocmd ModeChanged *:[vV\x16]* set list
"     autocmd ModeChanged [vV\x16]*:* set nolist
" augroup END

" get rid of ^M chars after pasting
" :%s/\r//g

command! Marks call s:FzfMarks()
function! s:FzfMarks()
    let entries = []
    for m in getmarklist()
        if empty(m.file)
            let file = bufname(m.pos[0])
        else
            let file = m.file
        endif

        if !empty(file)
            call add(entries, printf('%s %d %d %s %s',
                        \ m.mark[1:],
                        \ m.pos[1],
                        \ m.pos[2],
                        \ fnamemodify(file, ':t'),
                        \ fnamemodify(file, ':p')))
        endif
    endfor

    call fzf#run(fzf#wrap({
        \ 'source': entries,
        \ 'sink': function('s:JumpToMark'),
        \ 'options': [
        \   '--prompt=Marks> ',
        \   '--with-nth=1,2,3,4',
        \   '--preview-window=up:50%'
        \   '--preview', 'bash -c ''n=$1; start=$((n-10)); ((start<1)) && start=1; batcat --style=numbers --color=always --highlight-line"$n" --line-range "$start:$((n+20))" "$2"'' _ {2} {5}'
        ]
    }))
endfunction

function! s:JumpToMark(line)
    let mark = split(a:line)[0]
    execute 'normal! `' . mark
endfunction

nnoremap <leader>dm :Git difftool main...HEAD<CR>:GitGutterEnable<CR>
nnoremap <leader>ds :Git difftool master...HEAD<CR>:GitGutterEnable<CR>

nnoremap <leader>dm :Git difftool main...HEAD<CR>:GitGutterEnable<CR>

" :Git diff main..HEAD --name-only

command! GBranchFiles call setqflist(map(systemlist('git diff main...HEAD --name-only'), '{"filename": v:val, "lnum": 1}')) | copen

nnoremap <leader>gt :GitGutterToggle<CR>:echo get(g:, 'gitgutter_enabled', 0) ? 'GitGutter ON' : 'GitGutter OFF'<CR>

nnoremap ]h : GitGutterNextHunk<CR>
nnoremap [h : GitGutterPrevHunk<CR>

" + added line
" ~ modified line
" - deleted line

" see unmerged files
" git diff --name-only --diff-filter=U

" :tag Foo -> jump directly to tag Foo
" :tselect Foo -> shjow all matching atags for Foo and let you choose
" :Tags -> fzf.vim fuzzy search through tags

" find ~/.vim/plugged -type f -name '*.vim' -exec sed -i 's/\r$//' {} +
" to fix ^M inside vimrc do
" :set fileformat=unix

" Plug 'wellle/context.vim'
let g:context_enabled = 0
let g:context_max_height = 21
let g:context_max_per_indent = 5
let g:context_ellipsis_char = '·'

nnoremap <leader>vc :ContextToggle<CR>

" augroup SignatureMarkColor
"     autocmd!
"     autocmd VimEnter,ColorScheme * highlight SignatureMarkText guifg=#87AFAF gui=bold
" augroup END
highlight SignatureMarkText guifg=#87AFAF gui=bold

nnoremap <leader>ug :e ~/.git_tips<CR>
nnoremap <leader>,n :tnext<CR>
nnoremap <leader>,p :tprev<CR>
" can create shortcuts for tnext and tprev

set scroll=5
autocmd VimResized * set scroll=5