# treedy-dotfiles

Personal dotfiles organized as [GNU Stow](https://www.gnu.org/software/stow/) packages.

## Packages

- `aliases` — `~/.alias` and `~/.alias.d/` (Docker, GCP, Terraform aliases)
- `bash` — `~/.bashrc`
- `cloudshell` — GCP Cloud Shell `~/.bashrc` and `~/.zshrc` (replaces `bash` and `zsh`)
- `tmux` — `~/.tmux.conf`
- `vim` — `~/.vimrc`
- `zsh` — `~/.zshrc`, `~/.zshrc.d/`, `~/.zprofile`, `~/.zshenv`, and `~/.p10k.zsh`

## Usage

This repository includes a `.stowrc` that sets `--dotfiles` and `--target=~`, so you can stow packages directly from the repository root:

```sh
# Standard setup
stow aliases bash tmux vim zsh

# GCP Cloud Shell setup (mutually exclusive with bash and zsh)
stow aliases cloudshell tmux vim
```

To stow a single package:

```sh
stow zsh
```

To remove symlinks for a package:

```sh
stow -D zsh
```
