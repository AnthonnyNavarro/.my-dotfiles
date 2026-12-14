# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# quality of life aliases for ls
alias ls='ls --color=auto'
alias ll='ls -lah'

# primary bash prompt in Arch
PS1='[\u@\h \W]\$ '

# quality of life aliases for pacman
alias paci="sudo pacman -Sy"
alias pacu="sudo pacman -Syu"
alias pacr="sudo pacman -Rns"
alias pacq="pacman -Qs"

# quality of life aliases for xbps
# alias xi="sudo xbps-install"
# alias xr="sudo xbps-remove"
# alias xq="xbps-query"

# quality of life alias for lazygit
alias lgit="lazygit"

# quality of life alias for python
alias py='python'

# run neovim without plugins
alias cvim="nvim --clean"

# Quality of life aliases for tmux
alias xn="tmux new -s"
alias xa="tmux attach -t"

# Quality of life alias for valgrind
alias memcheck="valgrind --leak-check=full --show-leak-kinds=all --track-origins=yes -s"

# cd to a directory then launch neovim
cdvim() {
  cd "$1" && nvim .
}

# local install folder so npm doesn't cry
export PATH="$HOME/.npm-global/bin:$PATH"

# added ~/.local/bin to the PATH so locally built programs can be called
export PATH="$HOME/.local/bin/:$PATH"

# options for a longer an tidier history
HISTSIZE=2000
HISTFILESIZE=2000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend

# fzf on <C-r>
eval "$(fzf --bash)"

# starship custom prompt
eval "$(starship init bash)"

# vim mode, will try it later
# set editing-mode vi
