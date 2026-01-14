set nocompatible
filetype plugin indent on

" suntax highlighting
syntax on
":syntax on

set mouse=a
set hidden

" tab width
set tabstop=2
set shiftwidth=2
set softtabstop=2
set expandtab
set smarttab
set autoindent
set smartindent

" relative line numbers
set number
set relativenumber
set cursorline
set showmatch
set scrolloff=3
set sidescrolloff=5

" better UI and status line
set laststatus=2
set ruler
set wildmenu
set wildmode=longest:list,full " or: set wildmode=longest,full,full
set title
set noerrorbells

set splitbelow splitright

" spell cheking
"set spell

" set auto read

" flash screen instead of beep sound
"set visualbell
" change how vim represents characters on the screen
set encoding=utf-8
" set the encoding of files written
set fileencoding=utf-8

autocmd BufWritePre * %s/\s\+$//e

set undofile " maintain undo history between sessions
set undodir=~/.vim/undodir
"set undodir=~/.vim/undo//

set nobackup
set nowritebackup
set noswapfile
set undofile

set backspace=indent,eol,start

"let g:go_fmt_command = "goimports"
"let g:go_auto_type_info = 1

set autowrite

" clipboard copy/paste
set clipboard=unnamedplus
nnoremap <leader>y "+y
nnoremap <leader>p "+p
if has('wsl')
  nnoremap <leader>y :w !clip.exe<CR><CR>
endif

" set arabic " this one command equals all 5 below
"set keymap=arabic " remapping your keyboard to a standard Arabic layout
"set delcombine " deleting composing characters (like diacritics) individually
"set rightleft " (set rl) Switches the window orientation to right-to-left
"set rightleftcmd " (set rlc) Enables right-to-left editing on the command
"line (e.g., for search commands)
"set arabicshape " visual character alternations (shaping, composing, combining) for Arabic

set termbidi

" sane search
set ignorecase
set smartcase
set incsearch
set hlsearch
set showcmd

" key mapping
let mapleader=","	" or space
" Faster escape in insert
inoremap jk <Esc>
" Better window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" handle large/huge text files better
augroup LargeFileOptimizations
	autocmd!
	autocmd BufReadPre, FileReadPre * if getfsize(expand("<afile>")) > 1024 * 1024 * 1024 | call SetLargeFileOptions() | endif
augroup END

function! SetLargeFileOptions()
	echo "Large file detected, optimizing Vim settings..."
	set syntax=off
	set ft=
	set nowrap
	set noundofile
	set undolevels=-1
	set noswapfile
	set nofoldenable
endfunction

