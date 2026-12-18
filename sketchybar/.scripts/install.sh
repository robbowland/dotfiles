#!/bin/sh

install_sketchybar() {
  brew_install_formulas felixkratz/formulae/sketchybar jq

  if [ -d "$HOME/.config/sketchybar/helper" ]; then
    (cd "$HOME/.config/sketchybar/helper" && make)
  fi

  brew services restart sketchybar
}

register_installer install_sketchybar
