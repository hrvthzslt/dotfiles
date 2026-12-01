case $- in
  *i*) ;; # interactive
  *) return ;;
esac

set -o vi

# export env variables
export EDITOR="nvim"
export CHTSH_CONF="$HOME/.config/cht.sh/cht.sh.conf"
export LOCALE_ARCHIVE="/lib/locale/locale-archive"
export HISTCONTROL=ignoreboth
export HISTSIZE=
export HISTFILESIZE=
export LC_ALL="en_US.UTF-8"

# export path
pathremove() {
  local path=":$PATH:"
  while [[ $path == *":$1:"* ]]; do
    path=${path//":$1:"/:}
  done
  path=${path#:}
  PATH=${path%:}
}
export pathremove

pathprepend() {
  local arg
  for arg in "$@"; do
    test -d "$arg" || continue
    pathremove "$arg"
    export PATH="$arg${PATH:+":${PATH}"}"
  done
}
export pathprepend

pathprepend \
  "$HOME"/.opencode/bin \
  "$HOME"/.cargo/bin \
  "/usr/local/go/bin" \
  "/var/lib/flatpak/exports/bin" \
  "$HOME/go/bin" \
  "$HOME/.local/share/nvim/mason/bin" \
  "$HOME/.local/bin/npm_packages/bin" \
  "$HOME/.local/bin/toolbox" \
  "$HOME/.local/bin" \
  "$HOME/.local/share/flatpak/exports/bin" \
  "$HOME/bin" \
  "$HOME/.nix-profile/bin"

# start ssh-agent
eval "$(ssh-agent -s)" >/dev/null

# read aliases
if [ -f ~/.aliases ]; then
  # shellcheck disable=1090
  . ~/.aliases
fi

# read optional rc
if [ -f ~/.localrc ]; then
  # shellcheck disable=1090
  . ~/.localrc
fi

# shellcheck disable=1091
[ -f ~/.cargo/env ] && source "$HOME/.cargo/env"

# nvm
export NVM_DIR="$HOME/.nvm"
if test -d "$NVM_DIR"; then
  # shellcheck disable=SC1091
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm
  # shellcheck disable=SC1091
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion" # This loads nvm bash_completion
fi

eval "$(fzf --bash)"

# starhip
eval "$(starship init bash)"
