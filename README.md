# My Dotfiles

Configuration files for customising my terminal across macOS and Linux machines.

Includes config for:
- `.zshrc` - Zsh with oh-my-zsh and powerlevel10k theme
- `.bashrc` - Bash aliases and shell config
- `.gitconfig` - Git configuration and aliases
- `.tmux.conf` - Tmux configuration
- `.p10k.zsh` - Powerlevel10k theme configuration

## Requirements

- git
- zsh (optional — bash-only setup works without it)
- curl or wget (for oh-my-zsh installation)

## Usage

1. Clone this repo:
   ```bash
   git clone git@github.com:donegaci/dotfiles.git ~/dotfiles
   ```
2. Run the install script:
   ```bash
   cd ~/dotfiles
   ./install.sh
   ```
3. Restart your terminal or run `exec zsh`
