typeset -U path

export GOPATH=$HOME/go
export PATH=$GOPATH/bin:$PATH
export PATH=$HOME/.local/bin:$PATH

export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"
