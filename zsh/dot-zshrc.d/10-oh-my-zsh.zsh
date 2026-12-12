# Oh My Zsh configuration

# Theme (see https://github.com/ohmyzsh/ohmyzsh/wiki/Themes)
# ZSH_THEME="mortalscumbag"
ZSH_THEME="powerlevel10k/powerlevel10k"

# History timestamp format
HIST_STAMPS="yyyy-mm-dd"

# Add custom completions directory before Oh My Zsh runs compinit
fpath=("${HOME}/.zfunc" $fpath)

# Plugins (standard plugins in $ZSH/plugins/, custom in $ZSH_CUSTOM/plugins/)
plugins=(git gh)
plugins+=(docker kubectl kubectx)

# ZSH vi Mode
# See https://github.com/jeffreytse/zsh-vi-mode
plugins+=(zsh-vi-mode)

# Interactive ZSH nice-to-haves. Keep this line last for plugins.
plugins+=(zsh-autosuggestions zsh-syntax-highlighting)

VI_MODE_SET_CURSOR=true

if [ -f "$ZSH/oh-my-zsh.sh" ]; then
  source "$ZSH/oh-my-zsh.sh"
else
  autoload -Uz compinit && compinit
fi
