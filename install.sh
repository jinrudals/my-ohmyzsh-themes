#!/usr/bin/env sh

set -eu

THEME_NAME="${1:-mycandy}"

REPO_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
THEME_SRC="$REPO_DIR/themes/$THEME_NAME.zsh-theme"

OH_MY_ZSH="${OH_MY_ZSH:-$HOME/.oh-my-zsh}"
THEME_DEST_DIR="$OH_MY_ZSH/custom/themes"
THEME_DEST="$THEME_DEST_DIR/$THEME_NAME.zsh-theme"

ZSHRC="$HOME/.zshrc"

replace_zsh_theme() {
  if sed --version >/dev/null 2>&1; then
    sed -i "s|^ZSH_THEME=.*|ZSH_THEME=\"$THEME_NAME\"|" "$ZSHRC"
  else
    sed -i '' "s|^ZSH_THEME=.*|ZSH_THEME=\"$THEME_NAME\"|" "$ZSHRC"
  fi
}

if [ ! -f "$THEME_SRC" ]; then
  echo "Theme file not found: $THEME_SRC"
  echo ""
  echo "Usage:"
  echo "  ./install.sh [theme_name]"
  echo ""
  echo "Example:"
  echo "  ./install.sh"
  echo "  ./install.sh other-theme"
  exit 1
fi

if [ ! -d "$OH_MY_ZSH" ]; then
  echo "Oh My Zsh directory not found: $OH_MY_ZSH"
  echo ""
  echo "Set OH_MY_ZSH manually if needed:"
  echo "  OH_MY_ZSH=\$HOME/.ohmyzsh ./install.sh $THEME_NAME"
  exit 1
fi

mkdir -p "$THEME_DEST_DIR"
cp "$THEME_SRC" "$THEME_DEST"

echo "Installed theme:"
echo "  $THEME_DEST"

if [ -f "$ZSHRC" ]; then
  cp "$ZSHRC" "$ZSHRC.bak"

  if grep -q '^ZSH_THEME=' "$ZSHRC"; then
    replace_zsh_theme
  else
    {
      echo ""
      echo "ZSH_THEME=\"$THEME_NAME\""
    } >> "$ZSHRC"
  fi
else
  echo "ZSH_THEME=\"$THEME_NAME\"" > "$ZSHRC"
fi

echo ""
echo "Updated:"
echo "  $ZSHRC"
echo ""
echo "Backup:"
echo "  $ZSHRC.bak"
echo ""
echo "Run:"
echo "  source ~/.zshrc"
