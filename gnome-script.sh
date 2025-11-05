#!/usr/bin/env bash
echo "🔧 Restaurando extensões GNOME..."
while read ext; do
  gnome-extensions enable "$ext" 2>/dev/null || echo "⚠️ Extensão $ext não encontrada"
done < ./gnome/gnome-extensions.txt

echo "🎨 Restaurando configurações..."
dconf load / < ./gnome/dconf-settings.ini

echo "🖼️ Aplicando wallpaper..."
gsettings set org.gnome.desktop.background picture-uri "file://$PWD/gnome/wallpapers/my_wallpaper.jpg"

echo "✅ Configuração GNOME restaurada!"

echo "Setting up Zsh..."
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "Installing Oh My Zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

if [ -f "$HOME/.zshrc" ]; then
  echo "Backing up existing .zshrc to .zshrc.bak"
  mv "$HOME/.zshrc" "$HOME/.zshrc.bak"
fi

echo "Copying zshrc to ~/.zshrc"
cp "$PWD/zshrc" "$HOME/.zshrc"

echo "Zsh setup complete!"
