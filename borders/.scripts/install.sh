#!/bin/sh

install_borders() {
  ensure_brew_tap felixkratz/formulae
  brew_install_formulas borders
  brew services restart borders
}

register_installer install_borders
