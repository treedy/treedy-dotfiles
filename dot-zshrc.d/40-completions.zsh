# CLI completions
# Loaded after Oh My Zsh (which runs compinit).

# Enable bash-style completions
autoload -U +X bashcompinit && bashcompinit

# Google Cloud SDK
if [ -f "${HOME}/google-cloud-sdk/completion.zsh.inc" ]; then
  source "${HOME}/google-cloud-sdk/completion.zsh.inc"
fi

# AWS CLI
if executable_exists aws_completer; then
  complete -C "$(command -v aws_completer)" aws
fi

# Azure CLI (macOS / Homebrew)
if isDarwin && executable_exists az; then
  source "$(brew --prefix)/etc/bash_completion.d/az"
fi

# Terraform
if executable_exists terraform; then
  complete -o nospace -C "$(command -v terraform)" terraform
fi

# Pipenv
if executable_exists pipenv; then
  eval "$(_PIPENV_COMPLETE=zsh_source pipenv)"
fi

# MinIO Client (mc)
if [ -x "${HOME}/bin/mc" ]; then
  complete -o nospace -C "${HOME}/bin/mc" mc
fi

# GitButler
if executable_exists but; then
  eval "$(but completions zsh)"
fi
