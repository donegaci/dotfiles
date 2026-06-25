#!/bin/bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v git &>/dev/null; then
  echo "Error: git is not installed."
  exit 1
fi

echo "Symlinking dotfiles from $DOTFILES_DIR"

ln -sf "$DOTFILES_DIR/.tmux.conf" "$HOME/.tmux.conf"
ln -sf "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"
ln -sf "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc"

if ! command -v zsh &>/dev/null; then
  echo "zsh is not installed — skipped zsh setup. Restart your terminal to apply bash changes."
  exit 0
fi

ln -sf "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES_DIR/.p10k.zsh" "$HOME/.p10k.zsh"

if [ ! -f "$DOTFILES_DIR/.oh-my-zsh/oh-my-zsh.sh" ]; then
  echo "Installing oh-my-zsh"
  export ZSH="$DOTFILES_DIR/.oh-my-zsh"
  if command -v curl &>/dev/null; then
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
  elif command -v wget &>/dev/null; then
    sh -c "$(wget -O- https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
  else
    echo "Error: curl or wget is required to install oh-my-zsh."
    exit 1
  fi
fi

if [ ! -d "$DOTFILES_DIR/.oh-my-zsh/custom/themes/powerlevel10k" ]; then
  echo "Downloading powerlevel10k"
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$DOTFILES_DIR/.oh-my-zsh/custom/themes/powerlevel10k"
fi

if [ ! -d "$DOTFILES_DIR/.oh-my-zsh/custom/plugins/zsh-autosuggestions" ]; then
  echo "Downloading zsh-autosuggestions"
  git clone https://github.com/zsh-users/zsh-autosuggestions.git "$DOTFILES_DIR/.oh-my-zsh/custom/plugins/zsh-autosuggestions"
fi

if [ ! -d "$DOTFILES_DIR/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting" ]; then
  echo "Downloading zsh-syntax-highlighting"
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$DOTFILES_DIR/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"
fi

echo "Done. Restart your terminal or run 'exec zsh' to apply changes."
