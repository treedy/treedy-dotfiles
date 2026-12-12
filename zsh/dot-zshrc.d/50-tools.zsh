# Interactive developer tools and shell integrations

# Python virtualenvwrapper
if executable_exists virtualenvwrapper.sh; then
  export WORKON_HOME="${HOME}/.virtualenv"
  export PROJECT_HOME="${HOME}/workspace"
  export VIRTUALENVWRAPPER_PYTHON="$(command -v python3)"
  export VIRTUALENVWRAPPER_WORKON_CD=1
  source virtualenvwrapper.sh
fi

# NVM (Node Version Manager)
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && source "$NVM_DIR/bash_completion"

# fzf shell integration
if executable_exists fzf; then
  source <(fzf --zsh)
fi

# zoxide (smarter cd)
if executable_exists zoxide; then
  eval "$(zoxide init zsh)"
fi

# thefuck
if executable_exists thefuck; then
  eval "$(thefuck --alias f)"
fi

# mise (mise-en-place)
if executable_exists mise; then
  eval "$(mise activate zsh)"
fi

# VSCode shell integration
if [[ "$TERM_PROGRAM" == "vscode" ]] && executable_exists code; then
  source "$(code --locate-shell-integration-path zsh)"
fi
