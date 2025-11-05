# Meus Dotfiles

Este repositório contém minhas configurações de dotfiles para o ambiente GNOME.

## Como usar

1.  **Clone o repositório:**
    ```bash
    git clone https://github.com/joashneves/dotfiles-gnome.git ~/.dotfiles-gnome
    ```

2.  **Execute o script de instalação:**
    ```bash
    cd ~/.dotfiles-gnome
    ./gnome-script.sh
    ```

## Estrutura

*   `gnome-script.sh`: Script para aplicar as configurações.
*   `gnome/`: Contém os arquivos de configuração do GNOME.
    *   `dconf-settings.ini`: Configurações do dconf.
    *   `gnome-extensions.txt`: Lista de extensões do GNOME.
*   `wallpaper/`: Contém os wallpapers.
*   `docs/`: Contém a documentação e imagens.

## Zsh

Eu uso o [Oh My Zsh](https://ohmyz.sh/) para gerenciar minha configuração do Zsh. Para usar minha configuração, você precisará ter o Oh My Zsh instalado.

O script `gnome-script.sh` irá automaticamente:

*   Instalar o Oh My Zsh se ele não estiver instalado.
*   Fazer backup do seu arquivo `.zshrc` existente para `~/.zshrc.bak`.
*   Copiar a configuração do `zshrc` para `~/.zshrc`.

*   `zshrc`: Contém a configuração do Zsh com o Oh My Zsh.

## Screenshot

![Screenshot do meu ambiente](./docs/bafkreicvejjqrex7zcsjfeutyis5g6ewtmizl76dfvrd6hnvi5ddpriiga.jpg)
