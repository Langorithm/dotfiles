#!/bin/bash

# Define the dotfiles directory
DOTFILES_DIR=$HOME/dotfiles

echo "🔗 Creating symlinks..."

# Link the zshrc
ln -sf $DOTFILES_DIR/zshrc $HOME/.zshrc

echo "✅ Personal configs linked!"
echo "Note: Create a ~/.workrc file manually for work-specific aliases."
