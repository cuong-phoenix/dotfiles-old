#!/bin/bash

# @author: Cuong Vuong Chi
# @email: cuongvuong.phoenix@gmail.com
# @github: https://github.com/cuongvuong-phoenix/
# @repo: https://github.com/cuongvuong-phoenix/dotfiles
#   Feel free to open issues on my github repo.
#
#
# This is the main setup for Linux distributions.
#
# Tested on:
#           - Arch Linux
#           - EndeavourOS
#           - Manjaro
#           - Debian
#           - Ubuntu
#           - Fedora
#           - openSUSE
#           - MX Linux
#           - Kali Linux
#           - Pop!_OS
# Untested (but still have support):
#           - macOS
#           - FreeBSD
#           - Solus
#           - Slackware
#           - Gentoo
#           - CentOS
#           - Mandriva
#           - Void Linux



#---------------------------------------- ENVIROMENT ----------------------------------------
CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "${CURRENT_DIR}/framework.sh"

#---------------------------------------- MAIN ----------------------------------------
# git
install_and_config "git" git git ".gitignore_global"
install_and_config "" delta git-delta
install_and_config "" lazygit lazygit
link_dir "$CURRENT_DIR/.config/lazygit" "$HOME/.config/lazygit"

execute_quietly "command -v git"
if [ $? -eq 0 ]; then
  # Auto coloring
  git config --global color.diff auto
  git config --global color.status auto
  git config --global color.branch auto
  # Auto change into CRLF
  git config --global core.autocrlf input
  # Excluse files globally
  git config --global core.excludesfile "$HOME/.gitignore_global"
  # Nvim as default edittor
  git config --global core.editor "nvim"
  # Disable warning when have 'whitespace'
  git config --global apply.whitespace nowarn
  # 'git pull' command now always use '--rebase' strategy
  git config --global branch.autosetuprebase always
  # 'log' Aliases
  git config --global alias.lg "lg2"
  git config --global alias.lg1 "lg1-specific --all"
  git config --global alias.lg2 "lg2-specific --all"
  git config --global alias.lg1-specific "log --color --graph --decorate --abbrev-commit --pretty=format:'%C(auto)%h%C(reset) -%C(auto)%d%C(reset) %C(white)%s%C(reset) %C(dim cyan)- (%cr) %C(dim white)<%ae>%C(reset)%n'"
  git config --global alias.lg2-specific "log --color --graph --decorate --abbrev-commit --pretty=format:'%C(auto)%h%C(reset) - %C(magenta)%cD%C(reset) %C(dim cyan)(%cr)%C(reset) %C(auto)%d%C(reset)%n''          %C(white)%s%C(reset) %C(dim white)- <%ae>%C(reset)%n'"
  # Pager
  git config --global include.path "$CURRENT_DIR/git/delta--one-dark-pro.gitconfig"
  git config --global core.pager delta
  git config --global interactive.diffFilter 'delta --color-only'
  git config --global delta.features one-dark-pro
  git config --global delta.navigate true
  git config --global delta.side-by-side true
  git config --global merge.conflictStyle zdiff3
fi
echo $DIVIDER

# curl
install_and_config "" curl curl
echo $DIVIDER

# wget
install_and_config "" wget wget
echo $DIVIDER

# unzip
install_and_config "" unzip unzip
echo $DIVIDER

# fzf
install_and_config "" fzf fzf
echo $DIVIDER

# ripgrep
install_and_config "" rg ripgrep
echo $DIVIDER

# fd
install_and_config "" fd fd
echo $DIVIDER

# bat
install_and_config "" bat bat
link_file "$CURRENT_DIR/.config/bat" "config" "$HOME/.config/bat" "config"
echo $DIVIDER

# jq
install_and_config "" jq jq
echo $DIVIDER

# sysstat
install_and_config "" mpstat sysstat
echo $DIVIDER

# kitty
install_and_config "" kitty kitty
link_dir "$CURRENT_DIR/.config/kitty" "$HOME/.config/kitty"
echo $DIVIDER

# tmux
install_and_config "terminal" tmux tmux .tmux.conf
echo $DIVIDER

# neovim
install_and_config "" nvim neovim
echo $DIVIDER

# bash
install_and_config "shell" bash bash .bash_profile .bashrc
echo $DIVIDER

# zsh + sheldon
install_and_config "" sheldon sheldon
link_file "$CURRENT_DIR/.config/sheldon" "plugins.toml" "$HOME/.config/sheldon" "plugins.toml"
install_and_config "shell" zsh zsh .zprofile .zshrc .zshenv .dir_colors
echo $DIVIDER

# fish
install_and_config "" fish fish
link_dir "$CURRENT_DIR/.config/fish" "$HOME/.config/fish"
echo $DIVIDER

# zed
install_and_config "" zed zed
link_dir "$CURRENT_DIR/.config/zed" "$HOME/.config/zed"
echo $DIVIDER

# openssh
install_and_config "" ssh-keygen openssh
compgen -G "$HOME/.ssh/*.pub" > /dev/null
if [ $? -eq 1 ]; then
    ssh-keygen -t ecdsa -b 521
    eval "$(ssh-agent -s)"
    ssh-add $HOME/.ssh/id_ecdsa
fi
echo $DIVIDER

# mise
link_file "$CURRENT_DIR/.config/mise" "config.toml" "$HOME/.config/mise" "config.toml"
echo $DIVIDER

# Install development tools using `mise`.
mise install
echo $DIVIDER

#---------------------------------------- END ----------------------------------------
printf "${BOLD}${GREEN}COMPLETED dotfiles installation.\n"
printf "${NORMAL}"
printf "${BOLD}${LIME_YELLOW}You should check for any packages/configs ${RED}FAILED${LIME_YELLOW} and then you might need to manually install it again.\n"
printf "${NORMAL}"
