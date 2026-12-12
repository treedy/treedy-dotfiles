# Personal aliases
# Loaded after Oh My Zsh so personal aliases override OMZ plugin/lib aliases.

if [ -r "${HOME}/.alias" ]; then
  source "${HOME}/.alias"
fi

for alias_file in "${HOME}"/.alias.d/*.alias(N); do
  source "${alias_file}"
done
unset alias_file
