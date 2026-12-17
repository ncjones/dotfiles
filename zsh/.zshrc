export ZSH=$HOME/.oh-my-zsh
ZSH_THEME="gnzh"
plugins=(aws git z)
type dircolor &> /dev/null && eval `dircolors`
source $ZSH/oh-my-zsh.sh
source ~/.path
source ~/.aliases
bindkey '^R' history-incremental-pattern-search-backward
export EDITOR=nvim
export TERM=xterm-256color
export NVM_DIR="$HOME/.nvm"
# Put the default Node on PATH now and load nvm.sh on first use of nvm; fall
# back to loading it now if the default alias doesn't match an installed version.
nvm_default_bin=( $NVM_DIR/versions/node/v${$(<$NVM_DIR/alias/default)#v}*/bin(Nn[-1]) )
if (( $#nvm_default_bin )); then
  path=($nvm_default_bin $path)
  nvm() { unfunction nvm; . "$NVM_DIR/nvm.sh"; nvm "$@" }
else
  . "${NVM_DIR}/nvm.sh"
fi
unset nvm_default_bin
[[ -s "$HOME/.avn/bin/avn.sh" ]] && source "$HOME/.avn/bin/avn.sh" # load avn

# If rbenv exists, init shims autocompletion
if which rbenv > /dev/null; then
  eval "$(rbenv init -)";
fi
