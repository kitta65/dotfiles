#!/usr/bin/env zsh
set -euo pipefail
cd "$(dirname "$0")"

dotfile_comment='# Added by dotfiles/init.zsh'

function initialize_file() {
  touch "$1" # create file if not exists

  if [[ "$(uname)" == Darwin ]]; then
    # BSD sed requires the backup suffix as a separate argument.
    sed -i '' "\%${dotfile_comment}%d" "$1"
  else
    sed -i "\%${dotfile_comment}%d" "$1"
  fi
}

# ----- mise -----
# install (if not exists)
if command -v mise >/dev/null 2>&1; then
  mise_bin="$(command -v mise)"
else
  # see https://mise.jdx.dev/installing-mise.html#verify-the-install-script
  gpg --keyserver hkps://keys.openpgp.org --recv-keys 24853EC9F655CE80B48E6C3A8B81C9D17413A06D
  curl -fsSL -o install.sh.sig https://mise.jdx.dev/install.sh.sig
  gpg --output install.sh --decrypt install.sh.sig
  sh ./install.sh
  # cleanup
  rm ./install.sh.sig ./install.sh
  mise_bin="${HOME}/.local/bin/mise"
fi

# make symlink
rm -rf "$HOME/.config/mise"
ln -s "$(pwd)/mise" "$HOME/.config/mise"

# bootstrap
"$mise_bin" bootstrap --yes

# ----- zsh -----
initialize_file "$HOME/.zshrc"
# NOTE: since these lines include command expansions, it was difficult to declare them in mise/config.toml
echo "source $(pwd)/zshrc.zsh ${dotfile_comment}" >> "$HOME/.zshrc"
echo "export DOTFILES_DIR=$(pwd) ${dotfile_comment}" >> "$HOME/.zshrc"

# ----- vscode -----
git submodule update --init
if [[ "$(uname)" == Darwin ]]; then
  vscode_user_config_dir="$HOME/Library/Application Support/Code/User"
  rm -rf "$vscode_user_config_dir"
  mkdir -p "$(dirname "$vscode_user_config_dir")"
  ln -s "$(pwd)/vscode" "$vscode_user_config_dir"
fi

# ----- Neovim -----
rm -rf ./mise/astronvim/snippets/snippets
ln -s ../../../vscode/snippets ./mise/astronvim/snippets/snippets

# ----- wsl -----
if [[ -v WSL_DISTRO_NAME ]]; then
  if [[ -w /etc/wsl.conf ]]; then
    cp "$(pwd)/wsl/wsl.conf" /etc/wsl.conf
  else
    echo "Skip replacing /etc/wsl.conf because you do not have write permission."
  fi

  # See https://superuser.com/questions/1271205/how-to-get-the-host-user-home-directory-in-wsl-bash
  win_home="$(wslpath "$(wslvar USERPROFILE)")"
  cp "$(pwd)/wsl/.wslconfig" "$win_home/.wslconfig"
  rm -rf  "$HOME/downloads"
  ln -s "$win_home/Downloads" "$HOME/downloads"
fi
