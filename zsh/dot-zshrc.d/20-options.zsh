# Interactive shell options and keybindings
# Loaded after Oh My Zsh so these override OMZ defaults.

# Do not share history across prompts
unsetopt sharehistory

# Command line keybindings
bindkey '^P' history-beginning-search-backward
bindkey '^N' history-beginning-search-forward
bindkey '^[b' backward-word
bindkey '^[f' forward-word
